Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470445;
	b=Jh+344/dKGi01SnfMLuxc+SNpgXsagPm3SVZ7R5obCygkCp+y11rDXLPs6bYhVlC7CBC
	 D/vG1QOlgbOoNOL9uMvLXocVYOFYDBXyZ52cLrq0PnQ120pGxdTe6+T4RDfAwaILY1R1C
	 3k0GqkX33Z5UCDiM55xtJsKgElWi5tmBsWCdN5J9uWUxWlXsgPQEdTFwZYHQWRGoJZjRW
	 le7MqYF06JQ8YXEaRvVBsRpA0np22Donuy65U+22ZPwnsuYz0DSE5uuO5xQalSwn+7FPd
	 sk4QX/AhO/J0UltScS5cRkvDfhqw7U1Doce9bb87sEfVxWFIDdslXQzuVtd8uaiB2DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kP0HATSc1xKA11Z2Z8BDWHJHho+EZUCjQ9H71GkzOj0=;
	b=XE4zXGVkry00ByrA2eN2VT6rSZksVo09bU8FykDQukhV5UrA8clf0OLKF2TuYgHsNeZT
	 PU+h/u7rGQteX6nDBDOgm5XvfBeJyBloKXtL97WP2qfLJ0E4nJWdAG17RbiSWuyJeKxdc
	 U9EqBTkzpXqQCaY16PhodcxtyIYWf+WZXXYut/jpkMI/xddG0b8WwileEUjVgnmcp6ha7
	 EGZ7qpq6ZZ7zvdNybyV53wEZ+6XoOCSMW/rBY9Lg0xeGQagmd+M4sHORIehKtNZVtYTVB
	 uffPd8NTFauRh5fhrOfDzLp7YK/BWa9eKjgkDj211QPgYhH2UdkJiDqq0dP73XMgc+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=docker.com;
	spf=pass smtp.mailfrom=docker.com;
	dkim=pass header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=J6fRmwwm;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B0E5606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B0E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=docker.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=J6fRmwwm
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so84760f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1797470443; x=1798075243; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kP0HATSc1xKA11Z2Z8BDWHJHho+EZUCjQ9H71GkzOj0=;
        b=J6fRmwwmPq3BWJ/9aDjKX6wmwrbgrfBmWl6wfAE1RninsHS2CcQZLxX5jOMVYZwFtI
         oheeSUDVXGo9AXq5g5EP7c+A5XAXi6J6Y53Urf07RxQwKFl0+k4JmDbQ/MxXx096p10+
         BJDZiI8SaBA75coNtmqVxrbsDKdH91T+gFsCprqAPmDD97ysEY8DfwX74toYsBPNn5eZ
         IMhVnASHNjiQtwzVMYeNY5jlREOubYaphdP2jiN7qMWUsQEktiDK1jDRa2ZSXxoGHRht
         Za2xX/gZXQ0hw3vsIOC25etxskItT4g5gTTneED+zdcn3O3rka1G9bli+01YlXbxeCx3
         LFwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470443; x=1798075243;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kP0HATSc1xKA11Z2Z8BDWHJHho+EZUCjQ9H71GkzOj0=;
        b=iRPzqjMGrUHC7RvsiPs4+bdPQGcSltOhQ7PxnpWHqnmV80gRUxZZk51pXfLAss5SHr
         m/h/T9Dr3XcjbU3YC23VTQnHOdESwSQjK1PVTE29D1Rp4Y0w6kBYxO5tyBlvOIZQdEyy
         GtgfHKNqxmP79NEy2W76bKuWNYd7QD9jNLhc1LXPsCsnELlasHxwnRyXx0ooYCQBt3Fl
         yZ35qOpXe9HM0Bblm1WdLLrl02hbIyckRlNyPkPb4r0qXV2fvvmED5G/LPUPmQilJHVF
         IooKpiwCNpPRZW4BpaSEek/JXFMrNjeZoepcxhGYN7/WcAy48pRMF/KxYuKUJvmjhgMP
         AwnA==
X-Gm-Message-State: AB4q+uEeqfA7TntbcaTJI4/jBHZjm5kTT1NOettj+atqyuBb3mGSo2gU
	LKpbXFDRSJ3RW9GabazPG+KWcRfZ5lwEGgb1ipODyO3yuS224ezArJhQe9SSncR3jKHH6aoci/5
	2pIg8W7E=
X-Gm-Gg: AZFdTZc2LPE8hkeKcsBgp1PMzAl3rl0acVAmsOAOzdB7Oc6/2zz2HH9aTpodRheTixW
	WY9JjQb0vb4pHIwmofWEuxuHbKIh7rwWkPOmPvGlokSJ0qyB2B4fs/RXMjiA/gsTOtvRmIWLMMj
	BdrdTfcZYlXSSx3WKo4a0w2/lc6BGk1wOYNsNbdptFSFr1dDjRAy+t7MALQ0tHp7gnlGbJ+IspU
	Iwp/8ofAVosdb5XgzO7chTxcIs4rIvwwXIIZeH/b8XNRHd7nLD0CvXff2jlOJPRg1TWfRokg4wU
	whJM7q0Ds0mFYP48JdXrodyktufIanHAoQBptWwjbpmiZmL/d/5bMyzSLW9Dq/kH6YetQfKZVqI
	3zbZ9nldd0NZfCA0EBOm65Ym/Dj10dDZIWbln5MxeWZBUh3TA0x5kTi4WSYs0id13ieh8VOz1Hh
	94QqCrkE1Ru3fiWQAvfIV+g8cJTgwBYRcULeNYjgzXd5Ps8s4wlrhqUMW9A22qexbDEUCe8LqsJ
	9IY+MY2uZSyLmcBWDop3/yWljDIXaPcJfmDFDsC3Pl85xWvGLmpsp8jC2aII2a8yNFY4Waswg6R
	7yjI4Oj0a/bXwdIxtWByt8/0iTS3qB8agevKPu7kMCwHo10yw/WHGibm1XH0KlOLfYfOrrR6k5d
	JxSMk2IRlTP9s+A==
X-Received: by 2002:adf:e002:0:20b0:4eb:e7ec:4119 with SMTP id ffacd0b85a97d-4ec1d0dc64bmr298194f8f.22.1797470442847;
        Wed, 16 Dec 2026 17:20:42 -0800 (PST)
Received: from F7R9GP321C.fritz.box ([2a02:8108:8388:6600:9cb4:b033:e832:a0bd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm8908332f8f.41.2026.12.16.17.20.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 17:20:41 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: LKML <linux-kernel@vger.kernel.org>,
	Gao Xiang <xiang.gao@docker.com>
Subject: [PATCH] docs: erofs: fix text style and formatting
Date: Thu, 17 Dec 2026 02:20:38 +0100
Message-ID: <20261217012038.11996-1-xiang.gao@docker.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

- Clean up the overview wording, list indentation, and line wrapping

- Fix the table headers and emphasis, and keep the shared xattr diagram
  within its list item

Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 Documentation/filesystems/erofs.rst | 299 ++++++++++++++--------------
 1 file changed, 151 insertions(+), 148 deletions(-)

diff --git a/Documentation/filesystems/erofs.rst b/Documentation/filesystems/erofs.rst
index 7f4d55077848..2fcf574e5e7b 100644
--- a/Documentation/filesystems/erofs.rst
+++ b/Documentation/filesystems/erofs.rst
@@ -7,10 +7,10 @@ EROFS - Enhanced Read-Only File System
 Overview
 ========
 
-EROFS (Enhanced Read-Only File System) is a modern, efficient, and secure
-read-only kernel filesystem designed for various use cases including immutable
-system images, container images, application sandbox images, and dataset
-distribution.
+EROFS (Enhanced Read-Only File System) is a read-only Linux kernel filesystem
+designed for immutable images. Typical uses include system and container
+images, application sandbox images, VM snapshots and templates, as well as
+dataset distribution.
 
 An immutable image filesystem can be regarded as an enhanced archive format
 which allows golden images to be built once and mounted everywhere -- images are
@@ -32,61 +32,61 @@ space efficiency while maintaining high performance.
 
 In short, EROFS aims to be a better fit for the following scenarios:
 
- - As part of a secure immutable storage solution, where it needs to be
-   immutable and bit-for-bit identical to the official golden image for
-   each individual copy, in order to meet security, data sharing, and/or
-   other requirements;
+- As part of a secure immutable storage solution, where it needs to be
+  immutable and bit-for-bit identical to the official golden image for
+  each individual copy, in order to meet security, data sharing, and/or
+  other requirements;
 
- - Minimizing storage overhead with guaranteed end-to-end performance
-   by using compact (meta)data layout, optimized transparent data compression,
-   deduplication and direct access, especially for those embedded devices with
-   limited memory and high-density hosts with numerous containers.
+- Minimizing storage overhead with guaranteed end-to-end performance
+  by using compact (meta)data layout, optimized transparent data compression,
+  deduplication and direct access, especially for those embedded devices with
+  limited memory and high-density hosts with numerous containers.
 
 Here is the list of highlights:
 
- - Little endian on-disk design with 48-bit block addressing, supporting up
-   to 1 EiB filesystem capacity with 4 KiB block size;
+- Little endian on-disk design with 48-bit block addressing, supporting up
+  to 1 EiB filesystem capacity with 4 KiB block size;
 
- - Two compact inode metadata layouts for space and performance efficiency:
+- Two inode layouts for space efficiency and fast access:
 
-   ========================  ========  ======================================
-                             compact   extended
-   ========================  ========  ======================================
-   Inode core metadata size  32 bytes  64 bytes
-   Max file size             4 GiB     16 EiB (also limited by max. vol size)
-   Max uids/gids             65536     4294967296
-   Nanosecond timestamps     no        yes
-   Max hardlinks             65536     4294967296
-   ========================  ========  ======================================
+  ========================  ========  ======================================
+  Field                     compact   extended
+  ========================  ========  ======================================
+  Inode core metadata size  32 bytes  64 bytes
+  Max file size             4 GiB     16 EiB (also limited by max. vol size)
+  Max uids/gids             65536     4294967296
+  Nanosecond timestamps     no        yes
+  Max hardlinks             65536     4294967296
+  ========================  ========  ======================================
 
- - Support tailpacking inline data for better space efficiency and reduce
-   unneeded I/O amplification;
+- Support tailpacking inline data for better space efficiency and reduce
+  unneeded I/O amplification;
 
- - Block-based and file-backed distribution are both supported;
+- Block-based and file-backed distribution are both supported;
 
- - Multiple devices to reference external data blobs: inode data can be
-   optionally placed into external blobs, which enables image layering and data
-   sharing among different filesystems;
+- Multiple devices to reference external data blobs: inode data can be
+  optionally placed into external blobs, which enables image layering and data
+  sharing among different filesystems;
 
- - Inline and shared extended attributes with an optional bloom filter that
-   speeds up negative extended attribute lookups;
+- Inline and shared extended attributes with an optional bloom filter that
+  speeds up negative extended attribute lookups;
 
- - POSIX.1e ACLs by using extended attributes;
+- POSIX.1e ACLs by using extended attributes;
 
- - Transparent data compression as an option: Supported algorithms (LZ4,
-   MicroLZMA, DEFLATE and Zstandard) can be selected on a per-inode basis.
-   Both the on-disk metadata and decompression runtime have been heavily
-   optimized to minimize the overhead for better performance.
+- Transparent data compression as an option: Supported algorithms (LZ4,
+  MicroLZMA, DEFLATE and Zstandard) can be selected on a per-inode basis.
+  Both the on-disk metadata and decompression runtime have been heavily
+  optimized to minimize the overhead for better performance.
 
- - Merging tail-end data into a special inode as fragments;
+- Merging tail-end data into a special inode as fragments;
 
- - Chunk-based deduplication and rolling-hash compressed data deduplication;
+- Chunk-based deduplication and rolling-hash compressed data deduplication;
 
- - Direct I/O and FSDAX support on uncompressed inodes for use cases such as
-   secure containers, loop devices, and ramdisks that do not need page caching;
+- Direct I/O and FSDAX support on uncompressed inodes for use cases such as
+  secure containers, loop devices, and ramdisks that do not need page caching;
 
- - Page cache sharing among inodes with identical content fingerprints on
-   the same machine.
+- Page cache sharing among inodes with identical content fingerprints on
+  the same machine.
 
 For more detailed information, please refer to our documentation site:
 
@@ -106,6 +106,8 @@ linux-erofs mailing list:
 Mount options
 =============
 
+===================    =========================================================
+Option                 Description
 ===================    =========================================================
 (no)user_xattr         Setup Extended User Attributes. Note: xattr is enabled
                        by default if CONFIG_EROFS_FS_XATTR is selected.
@@ -113,9 +115,9 @@ Mount options
                        by default if CONFIG_EROFS_FS_POSIX_ACL is selected.
 cache_strategy=%s      Select a strategy for cached decompression from now on:
 
-		       ==========  =============================================
-                         disabled  In-place I/O decompression only;
-                        readahead  Cache the last incomplete compressed physical
+                       ==========  =============================================
+                       disabled    In-place I/O decompression only;
+                       readahead   Cache the last incomplete compressed physical
                                    cluster for further reading. It still does
                                    in-place I/O decompression for the rest
                                    compressed physical clusters;
@@ -123,7 +125,7 @@ cache_strategy=%s      Select a strategy for cached decompression from now on:
                                    physical clusters for further reading.
                                    It still does in-place I/O decompression
                                    for the rest compressed physical clusters.
-		       ==========  =============================================
+                       ==========  =============================================
 dax={always,never}     Use direct access (no page cache).  See
                        Documentation/filesystems/dax.rst.
 dax                    A legacy option which is an alias for ``dax=always``.
@@ -133,15 +135,16 @@ directio               (For file-backed mounts) Use direct I/O to access backing
 domain_id=%s           Specify a trusted domain ID. Filesystems sharing the same
                        domain ID can share page cache across mounts when inode
                        page sharing is enabled. (not shown in mountinfo output)
-fsoffset=%llu          Specify block-aligned filesystem offset for the primary device.
-inode_share            Enable inode page sharing for this filesystem.  Inodes with
-                       identical content within the same domain ID can share the
-                       page cache.
-source=%s              (For file-backed mounts) Specify the backing image as a path
-                       or as an already-opened file descriptor.
-superblock_share       (For file-backed mounts) Share the superblock when the same
-                       backing file is mounted more than once with compatible
-                       options.  Remount is not allowed on shared superblocks.
+fsoffset=%llu          Set the primary device's block-aligned filesystem offset.
+inode_share            Enable inode page sharing for this filesystem.  Inodes
+                       with identical content within the same domain ID can
+                       share the page cache.
+source=%s              (For file-backed mounts) Specify the backing image as a
+                       path or as an already-opened file descriptor.
+superblock_share       (For file-backed mounts) Share the superblock when the
+                       same backing file is mounted more than once with
+                       compatible options.
+                       Remount is not allowed on shared superblocks.
 ===================    =========================================================
 
 File-backed mounts
@@ -233,97 +236,97 @@ extended attributes.  Both can also be located in a special hidden inode
 called "metabox" (v6.17+), which provides a unified way to compress inode and
 xattr metadata:
 
- 1. Inode metadata view
-
-    Each valid inode is aligned to a 32-byte inode slot, matching the
-    size of a compact inode.  Inodes can be stored either inside or outside
-    the metabox inode, with a flag in the nid indicating whether they are
-    stored inside.
-
-    For inodes not in the metabox, each inode can be located directly
-    using the following formula::
-
-         inode physical position = meta_blkaddr * block_size + 32 * nid
-
-    ::
-
-                                 |-> aligned with 8B
-                                            |-> followed closely
-     + meta_blkaddr blocks                                      |-> another slot
-       _____________________________________________________________________
-     |  ...   | inode |  xattrs  | extents  | data inline | ... | inode ...
-     |________|_______|(optional)|(optional)|__(optional)_|_____|__________
-              |-> aligned with the inode slot size
-                   .                   .
-                 .                         .
-               .                              .
-             .                                    .
-           .                                         .
-         .                                              .
-       .____________________________________________________|-> aligned with 4B
-       | xattr_ibody_header | shared xattrs | inline xattrs |
-       |____________________|_______________|_______________|
-       |->    12 bytes    <-|->x * 4 bytes<-|               .
-                           .                .                 .
-                     .                      .                   .
-                .                           .                     .
-            ._______________________________.______________________.
-            | id | id | id | id |  ... | id | ent | ... | ent| ... |
-            |____|____|____|____|______|____|_____|_____|____|_____|
-                                            |-> aligned with 4B
-                                                        |-> aligned with 4B
-
-    Inodes can be 32 or 64 bytes, distinguished by the i_format field common
-    to both formats::
-
-        __________________               __________________
-       |     i_format     |             |     i_format     |
-       |__________________|             |__________________|
-       |        ...       |             |        ...       |
-       |                  |             |                  |
-       |__________________| 32 bytes    |                  |
-                                        |                  |
-                                        |__________________| 64 bytes
-
-    Xattrs, extents, and inline data follow the corresponding inode with
-    proper alignment.  Their presence depends on the inode's datalayout.
-    Five data layouts are currently supported:
-
-    ==  ====================================================================
-     0  Flat inode data without inline data (no extents)
-     1  Encoded inode
-     2  Flat inode data with inline tail data (no extents)
-     3  Encoded inode (compact indexes)
-     4  Chunk-based file (v5.15+)
-    ==  ====================================================================
-
-    The size of the optional xattrs is indicated by i_xattr_count in the inode
-    header.  Large xattrs or xattrs shared by many files can be stored in
-    shared xattr metadata rather than inlined immediately after the inode.
-
-    For inodes in the metabox, the remaining nid bits identify the inode slot
-    within the metabox's inode address space.  This data is read through the
-    metabox inode, with decompression as needed.  The metabox inode itself is
-    located outside the metabox and is identified by metabox_nid in the
-    superblock.
-
- 2. Shared xattrs metadata view
-
-    The shared xattr metadata view is similar to the inode metadata view.
-    It starts at the block indicated by xattr_blkaddr, with entries stored
-    sequentially on 4-byte boundaries.  Shared xattrs are stored either all
-    inside or all outside the metabox; this metadata view cannot be selected
-    individually for each entry.
-
-    Each shared xattr can be located using the following formula::
-
-         xattr offset = xattr_blkaddr * block_size + 4 * xattr_id
-
-    When COMPAT_SHARED_EA_IN_METABOX feature is enabled, this offset is within
-    the metabox inode's address space.  Otherwise, it is a physical position
-    in the filesystem image.
-
-::
+1. Inode metadata view
+
+   Each valid inode is aligned to a 32-byte inode slot, matching the
+   size of a compact inode.  Inodes can be stored either inside or outside
+   the metabox inode, with a flag in the nid indicating whether they are
+   stored inside.
+
+   For inodes not in the metabox, each inode can be located directly
+   using the following formula::
+
+        inode physical position = meta_blkaddr * block_size + 32 * nid
+
+   ::
+
+                                |-> aligned with 8B
+                                           |-> followed closely
+    + meta_blkaddr blocks                                      |-> another slot
+      _____________________________________________________________________
+    |  ...   | inode |  xattrs  | extents  | data inline | ... | inode ...
+    |________|_______|(optional)|(optional)|__(optional)_|_____|__________
+             |-> aligned with the inode slot size
+                  .                   .
+                .                         .
+              .                              .
+            .                                    .
+          .                                         .
+        .                                              .
+      .____________________________________________________|-> aligned with 4B
+      | xattr_ibody_header | shared xattrs | inline xattrs |
+      |____________________|_______________|_______________|
+      |->    12 bytes    <-|->x * 4 bytes<-|               .
+                          .                .                 .
+                    .                      .                   .
+               .                           .                     .
+           ._______________________________.______________________.
+           | id | id | id | id |  ... | id | ent | ... | ent| ... |
+           |____|____|____|____|______|____|_____|_____|____|_____|
+                                           |-> aligned with 4B
+                                                       |-> aligned with 4B
+
+   Inodes can be 32 or 64 bytes, distinguished by the i_format field common
+   to both formats::
+
+       __________________               __________________
+      |     i_format     |             |     i_format     |
+      |__________________|             |__________________|
+      |        ...       |             |        ...       |
+      |                  |             |                  |
+      |__________________| 32 bytes    |                  |
+                                       |                  |
+                                       |__________________| 64 bytes
+
+   Xattrs, extents, and inline data follow the corresponding inode with
+   proper alignment.  Their presence depends on the inode's datalayout.
+   Five data layouts are currently supported:
+
+   ==  ====================================================================
+    0  Flat inode data without inline data (no extents)
+    1  Encoded inode
+    2  Flat inode data with inline tail data (no extents)
+    3  Encoded inode (compact indexes)
+    4  Chunk-based file (v5.15+)
+   ==  ====================================================================
+
+   The size of the optional xattrs is indicated by i_xattr_count in the inode
+   header.  Large xattrs or xattrs shared by many files can be stored in
+   shared xattr metadata rather than inlined immediately after the inode.
+
+   For inodes in the metabox, the remaining nid bits identify the inode slot
+   within the metabox's inode address space.  This data is read through the
+   metabox inode, with decompression as needed.  The metabox inode itself is
+   located outside the metabox and is identified by metabox_nid in the
+   superblock.
+
+2. Shared xattrs metadata view
+
+   The shared xattr metadata view is similar to the inode metadata view.
+   It starts at the block indicated by xattr_blkaddr, with entries stored
+   sequentially on 4-byte boundaries.  Shared xattrs are stored either all
+   inside or all outside the metabox; this metadata view cannot be selected
+   individually for each entry.
+
+   Each shared xattr can be located using the following formula::
+
+        xattr offset = xattr_blkaddr * block_size + 4 * xattr_id
+
+   When COMPAT_SHARED_EA_IN_METABOX feature is enabled, this offset is within
+   the metabox inode's address space.  Otherwise, it is a physical position
+   in the filesystem image.
+
+   ::
 
                            |-> aligned by  4 bytes
     + xattr_blkaddr blocks                     |-> aligned with 4 bytes
@@ -335,7 +338,7 @@ Directories
 -----------
 All directories are now organized in a compact on-disk format. Note that
 each directory block is divided into index and name areas in order to support
-random file lookup, and all directory entries are _strictly_ recorded in
+random file lookup, and all directory entries are *strictly* recorded in
 alphabetical order in order to support improved prefix binary search
 algorithm (could refer to the related source code).
 
-- 
2.54.0 (Apple Git-157)

