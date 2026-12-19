import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../theme/app_typography.dart';
import 'gl_button.dart';

/// Selected image payload compatible with both Android and Flutter Web.
class GlPickedImage {
  final Uint8List bytes;
  final String fileName;
  final ImageSource source;

  const GlPickedImage({
    required this.bytes,
    required this.fileName,
    required this.source,
  });
}

typedef GlImagePickHandler = Future<GlPickedImage?> Function(ImageSource source);

/// Reusable camera & gallery image selector with live preview, retake/replace,
/// remove, and graceful permission/platform error handling.
class GlImagePickerField extends StatefulWidget {
  final GlPickedImage? value;
  final ValueChanged<GlPickedImage?> onChanged;
  final String label;
  final String helperText;
  final bool isOptional;
  final GlImagePickHandler? pickOverride;

  const GlImagePickerField({
    super.key,
    required this.value,
    required this.onChanged,
    this.label = 'Photo',
    this.helperText = 'Take a photo or choose from gallery.',
    this.isOptional = true,
    this.pickOverride,
  });

  @override
  State<GlImagePickerField> createState() => _GlImagePickerFieldState();
}

class _GlImagePickerFieldState extends State<GlImagePickerField> {
  final ImagePicker _picker = ImagePicker();
  bool _isLoading = false;
  String? _errorMessage;

  Future<void> _pick(ImageSource source) async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      GlPickedImage? picked;
      if (widget.pickOverride != null) {
        picked = await widget.pickOverride!(source);
      } else {
        final file = await _picker.pickImage(
          source: source,
          imageQuality: 82,
          maxWidth: 1600,
        );
        if (file != null) {
          final bytes = await file.readAsBytes();
          picked = GlPickedImage(
            bytes: bytes,
            fileName: file.name,
            source: source,
          );
        }
      }

      if (!mounted) return;
      if (picked != null) {
        widget.onChanged(picked);
      }
    } on PlatformException catch (e) {
      if (!mounted) return;
      final denied = (e.code.toLowerCase().contains('denied') ||
          (e.message ?? '').toLowerCase().contains('permission'));
      setState(() {
        _errorMessage = denied
            ? (source == ImageSource.camera
                ? 'Camera permission denied. You can choose from gallery or continue without a photo.'
                : 'Gallery permission denied. You can still continue without a photo.')
            : 'Unable to access ${source == ImageSource.camera ? 'camera' : 'gallery'}. You can continue without a photo.';
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _errorMessage =
            'Could not load image from ${source == ImageSource.camera ? 'camera' : 'gallery'}. You can continue without a photo.';
      });
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final current = widget.value;

    return Container(
      key: const Key('gl_image_picker_field'),
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.ivory,
        borderRadius: BorderRadius.circular(AppTokens.radiusSm),
        border: Border.all(color: AppColors.charcoal),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 4,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                widget.isOptional
                    ? '${widget.label.toUpperCase()} (OPTIONAL)'
                    : widget.label.toUpperCase(),
                style: AppTypography.eyebrow(color: AppColors.charcoalMuted)
                    .copyWith(fontSize: 12),
              ),
              if (current != null)
                Text(
                  current.fileName,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.body(color: AppColors.charcoalMuted)
                      .copyWith(fontSize: 12),
                ),
            ],
          ),
          const SizedBox(height: 8),
          if (current != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(AppTokens.radiusSm),
              child: Container(
                width: double.infinity,
                height: 140,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  border: Border.all(color: AppColors.charcoal),
                ),
                child: Image.memory(
                  current.bytes,
                  key: const Key('gl_image_preview'),
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.image_outlined,
                            color: AppColors.charcoalMuted),
                        const SizedBox(width: 8),
                        Text(
                          current.fileName,
                          style: AppTypography.label(fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                GlButton(
                  key: const Key('gl_image_retake_btn'),
                  label: 'Retake / Camera',
                  icon: Icons.camera_alt_outlined,
                  variant: GlButtonVariant.outline,
                  onPressed: _isLoading ? null : () => _pick(ImageSource.camera),
                ),
                GlButton(
                  key: const Key('gl_image_replace_btn'),
                  label: 'Replace from Gallery',
                  icon: Icons.photo_library_outlined,
                  variant: GlButtonVariant.outline,
                  onPressed:
                      _isLoading ? null : () => _pick(ImageSource.gallery),
                ),
                GlButton(
                  key: const Key('gl_image_remove_btn'),
                  label: 'Remove',
                  icon: Icons.delete_outline,
                  variant: GlButtonVariant.outline,
                  onPressed: _isLoading ? null : () => widget.onChanged(null),
                ),
              ],
            ),
          ] else ...[
            Text(
              widget.helperText,
              style: AppTypography.body(color: AppColors.charcoalMuted)
                  .copyWith(fontSize: 13),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                GlButton(
                  key: const Key('gl_image_camera_btn'),
                  label: _isLoading ? 'Opening...' : 'Take Photo',
                  icon: Icons.camera_alt_outlined,
                  variant: GlButtonVariant.outline,
                  onPressed: _isLoading ? null : () => _pick(ImageSource.camera),
                ),
                GlButton(
                  key: const Key('gl_image_gallery_btn'),
                  label: 'Choose from Gallery',
                  icon: Icons.photo_library_outlined,
                  variant: GlButtonVariant.outline,
                  onPressed:
                      _isLoading ? null : () => _pick(ImageSource.gallery),
                ),
              ],
            ),
          ],
          if (_errorMessage != null) ...[
            const SizedBox(height: 8),
            Text(
              _errorMessage!,
              key: const Key('gl_image_error_text'),
              style: AppTypography.body(color: AppColors.vermilion)
                  .copyWith(fontSize: 13),
            ),
          ],
        ],
      ),
    );
  }
}

