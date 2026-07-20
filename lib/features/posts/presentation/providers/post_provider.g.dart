// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(postRepository)
final postRepositoryProvider = PostRepositoryProvider._();

final class PostRepositoryProvider
    extends $FunctionalProvider<PostRepository, PostRepository, PostRepository>
    with $Provider<PostRepository> {
  PostRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'postRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$postRepositoryHash();

  @$internal
  @override
  $ProviderElement<PostRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PostRepository create(Ref ref) {
    return postRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PostRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PostRepository>(value),
    );
  }
}

String _$postRepositoryHash() => r'5004477ef50ac04ae6041e5da84673de33e61acc';

@ProviderFor(posts)
final postsProvider = PostsProvider._();

final class PostsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PostModel>>,
          List<PostModel>,
          FutureOr<List<PostModel>>
        >
    with $FutureModifier<List<PostModel>>, $FutureProvider<List<PostModel>> {
  PostsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'postsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$postsHash();

  @$internal
  @override
  $FutureProviderElement<List<PostModel>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<PostModel>> create(Ref ref) {
    return posts(ref);
  }
}

String _$postsHash() => r'f15d744be2a675c7ee0b0b66621fffaee7f13a21';

@ProviderFor(comments)
final commentsProvider = CommentsFamily._();

final class CommentsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<CommentModel>>,
          List<CommentModel>,
          FutureOr<List<CommentModel>>
        >
    with
        $FutureModifier<List<CommentModel>>,
        $FutureProvider<List<CommentModel>> {
  CommentsProvider._({
    required CommentsFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'commentsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$commentsHash();

  @override
  String toString() {
    return r'commentsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<CommentModel>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<CommentModel>> create(Ref ref) {
    final argument = this.argument as int;
    return comments(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CommentsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$commentsHash() => r'e6c2759d13fa56125f66e661efb1b705f85ea354';

final class CommentsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<CommentModel>>, int> {
  CommentsFamily._()
    : super(
        retry: null,
        name: r'commentsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CommentsProvider call(int postId) =>
      CommentsProvider._(argument: postId, from: this);

  @override
  String toString() => r'commentsProvider';
}

@ProviderFor(postsByUserId)
final postsByUserIdProvider = PostsByUserIdFamily._();

final class PostsByUserIdProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PostModel>>,
          List<PostModel>,
          FutureOr<List<PostModel>>
        >
    with $FutureModifier<List<PostModel>>, $FutureProvider<List<PostModel>> {
  PostsByUserIdProvider._({
    required PostsByUserIdFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'postsByUserIdProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$postsByUserIdHash();

  @override
  String toString() {
    return r'postsByUserIdProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<PostModel>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<PostModel>> create(Ref ref) {
    final argument = this.argument as int;
    return postsByUserId(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PostsByUserIdProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$postsByUserIdHash() => r'1290fd3d971df9c086fdaac7ddd0b144466f16f6';

final class PostsByUserIdFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<PostModel>>, int> {
  PostsByUserIdFamily._()
    : super(
        retry: null,
        name: r'postsByUserIdProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PostsByUserIdProvider call(int userId) =>
      PostsByUserIdProvider._(argument: userId, from: this);

  @override
  String toString() => r'postsByUserIdProvider';
}
