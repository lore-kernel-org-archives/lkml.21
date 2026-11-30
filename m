Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.161.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796025159;
	b=xmvBcWWIMX5tHOY+34AhJN548/EnWU3t7zmd02RzbgVwxfVI6z8otiW/qoELJivEucQ2
	 uRKD4Eai7Ern+mEoXsPiZuMTSsnqGIWj6RV+186beN+KdZSIUitFp58WNUZqKyxyvkk+o
	 z0VBHYQ1jBTBeeeNQXzRVhmLlVjLhJIY2otcjrlUolgK2sCT3PHZVwrgVx1PCXZa9fW10
	 R6qIIReOwkzMWeAtCTdcD1dm3xZgSnh/ozrEubjY3XwGNzB5mFsWpYn2btD60g4HSGqCP
	 AtlgKj7LhFRQkKxK2kCwpGMAiFvFyfZAw36fU+VPEGPTb5E+XbQHFlcT7lIyMELqK1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Nod2eFSJ/0Y973i1EcIGSJyD047uYA1xKTuP+7qM2iU=;
	b=xww8XGOc6N7FaPCSAIzTbR/gBgxH4WLkDxRvjcLKBuGczObeuis4FXyUU44eH2lQHlwn
	 0fhHHuS18unB/WWOuAnlOaZztHATwEC1Wuh8yzGYCyHOU5Oef3XHmmilBBcG5sdRChx0B
	 2HSbYM8C+YzaFKIw/xqd8P8kETrDK+2kx3/eb5y0NCwU1YTJtrh0HWcwnkLQmD7EIya0Z
	 UZp5fyMFbq1ta5wmHagPCtyV+ZjiabOBGCmv4XQE2AUhT5Pa1wASrhefQ1Bxt3Km7waQA
	 TWTD6IkKkrMAbsR4iPHT06TaDD4Ug1oZenre5yGgO+ghi5C7qrjdSYWsph77h8RiH3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gDD5xiJ7;
	arc=fail smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AB6B606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AB6B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gDD5xiJ7
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-71ad5f20016so6278789eaf.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:52:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796025158; cv=none;
        d=google.com; s=arc-20260327;
        b=OUjTqQyfnGohrJFXXwN7vdPvCsv3YnV6TKcklI2hLzB6/Gx9uy8Jleebev3OZMvRvN
         d198bpzIF+sInyalg2hiUMUR+r1qfovztk5/62F6iJdodMpVX5U/8rr/pr6TQjvQp/Eo
         Llz7/r0qb5T+wZJCCUN40/Qp5YUzeNX2qX5Up4iymrbgnmzSETKRUCMq97OYqpMmcLJp
         N1HtMzqicWBSY6RmGvvkcLPTbR136ZTABuRgCVS+VImevmJPaO+0qHxTfAgGWi1XhqqB
         8UsyEiv9OktwEfRJvlomjprxOqooGfvCA2W4uLYWHPAjk0o/itGCN2xuiOGxQHWiOnTG
         37wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Nod2eFSJ/0Y973i1EcIGSJyD047uYA1xKTuP+7qM2iU=;
        fh=hD7WXuaAk7zdvSw1BXaGSqQRplRFmXHjniGVVeUWpiE=;
        b=qV2wT+jAsfhv4XjLvpAbhyo+RE5nudt/T7PKcZh0kZshpEjsLIC4v8ozJx6xw6u78F
         AbCihErhLcWO9C44KGW1tI5Www6aU4/TqCOGKQgJRehSodBi1wEa2ZyfFMCmQSblRhcr
         p7lTyGBeTyYm+59l0IJX4Ns1ugCzO4ZF5exfOfti1BoXCfyjLBBY4PtcF+pc3ZSO8OVR
         tZW3RDOd28sACYp9+lHrAYY6ea0DmOaW+QtpHLn3W1A62xw47i7EKHH3svBoPjayE2hm
         QBPUBtjU4+22Em+OAQ5GuIKc4ffnlNvSsov0411kx1JMD0sX4F5rha35Dkp0yA9eS89b
         mElA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796025158; x=1796629958; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nod2eFSJ/0Y973i1EcIGSJyD047uYA1xKTuP+7qM2iU=;
        b=gDD5xiJ7yoo0utmfQof01gb2PM7jWOW07/dLTedtfV/RaVpCt7bWtHip6HXtyq/MtT
         ojM8CWjz26OkgHdBQmNdbcY5BK7yEmO3UQLQFdBgwpWJF5MjsdNJ44ddQwLNtGxqtopx
         LLXELZp1otLELqfJivwsM+XYmXvAewFN/kuZ7/Oz3Pp5zfGbmrCY2NHSJyJsPdtHLQuB
         4w+Epv5bHg+NTwGvjxwSuVX8PeH4dw7k/lsbDczi+R/qaPTYuUpeAp3TmrfIYqGjQ4Hh
         1G3iEQvPo1jdKpSWXe5ejFMSZyNnK54fieqJRCU4npT5T9qqd8A1BJi9MiCb7iWn8k/Z
         ryWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025158; x=1796629958;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Nod2eFSJ/0Y973i1EcIGSJyD047uYA1xKTuP+7qM2iU=;
        b=q/2deRK/igu+2xEQQYWAkqOboS6n8JX1qS0IYLiPeEssFqGSGCSxMhy2xIk189Kega
         Qrf5l/lo/QDojoroNxfiBG1jQcBKhHS8HgnAnVj4jgtAWYOJmCVhYUFsHoIhDW0/hWiN
         8qqU+itBm8gHxjzWjY2/LVG7HjRg3RLXewM49R4LIuMCp6BaQAngIXrmewAVI9HxkKHh
         UbDvDWb58xkT6/SJKjAyi6plZOpeQ+vRulcOG5KcKgSuaJISd+heYYCc8bLXS67hKH7K
         Jg4rRXCCg98JQ4RD7oMp3QTyiFG7NFgFpqZfdl4QPCPB/szNyQmpFJj1DJztewu90lq1
         BWSw==
X-Forwarded-Encrypted: i=1; AL+hErEC2ULHVdP0Nqh2QSVvU6mg7NtPLx0oPIoPSs4mUNOR6gEKJXxPVdezugRMKfL7MFZb4a1uDWvrN2ZUOeU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8rHRtA8O87PHjJV35AGMEaFj5kbRo+KvgKZNfVcfJW24m8Kle
	tVwrtxOROyD49IGgcTIxGuIhtg3o6bAj/tLA5XtNbFlr/PNh8ERyhgwjdXb6vX5ur/3vt2BVM60
	0LrZj5nUoeZgPnLsJZ0uDZi9kxc1Y6KU=
X-Gm-Gg: AZFdTZdarpugOz1U5EXWjZE8wxXfjJlXaabmCxsUTdYSzzJGNZ9MXF8+f1hnw/cx53j
	r3HPOJIpwX3CBLZvsUGXadwD9RWayXjzsiNHeef3+8tbDqTp78SsbWS3Ir7jGrEZjT9gU53EXiu
	HHMWU/BPvik6KhW7vyBWe+ECpi7IZw/H079mzy4Jrh1toutb733PJL89QNVD9JqSYBhRoZ52add
	kR5DcmBZ0Gf6nCfE6cO1QYYukg7Ln9iuHf3KAkLiL+FesRljB6rYKNz+pYSkOxqF45LxVrOo6Pc
	XaP76moYoH8gyDVFjJNJBmeQC5urXwYQyrsmxJ8Cm3+kSaS31nWjhh+xAH8DcE0fvbF1ccn2Ai5
	aSZdO11GFdJmQjGAPRrjcLOEFQjVSGbqOnnauWSln4MxDy6n/AhFpawMs3sQo7w2wj6kyikKjn2
	gCDu8Tf2wKXhcpdg==
X-Received: by 2002:a05:6820:1391:b0:71b:7e03:9d2c with SMTP id
 006d021491bc7-71b7e03a149mr12817399eaf.0.1796025158257; Sun, 29 Nov 2026
 23:52:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Forest Huang <foresthuang3@gmail.com>
Date: Mon, 30 Nov 2026 15:52:05 +0800
X-Gm-Features: Aa3M54p2NHEKYQazBWmnA_KkwNgW1DI-ryF7i7xclvMvUd0Zk1yrE_israzSAFo
Message-ID: <CA+_=DuQdvpSwJSenU3RhvozevmwpPfU6R5KKzg2TKZBVOf_-wA@mail.gmail.com>
Subject: [PATCH] befs: reject empty leaf right-link cycles
To: Luis de Bethencourt <luisbg@kernel.org>, Salah Triki <salah.triki@gmail.com>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

befs_btree_read() walks leaf nodes through their on-disk right links
while key_sum + all_key_count <= key_no.  The only progress term is
key_sum += all_key_count.  A leaf with all_key_count == 0 contributes
nothing; if its right link is not BEFS_BT_INVAL, the loop re-reads a
node forever.  In the submitted image the second leaf has zero keys and
its right link points back at itself, so getdents64() spins in kernel
mode and never returns to userspace.


The trigger is a crafted BEFS image mounted read-only.  The PoC mounts
/dev/vda read-only, forks, opens the directory and calls getdents64().
A close control image differs only in the second leaf's right link,
which is the BEFS_BT_INVAL sentinel instead of a self link.

Reject an empty non-terminal leaf in befs_btree_read().  The
BEFS_BT_INVAL sentinel still returns BEFS_BT_END, and a root empty leaf
still returns BEFS_BT_EMPTY.  The same unvalidated-link class also
exists in the interior-node descents in befs_btree_find() and
befs_btree_seekleaf(), which follow overflow and value-array links.
Bound those descents by BEFS_BT_MAX_TRAVERSE_NODES (4096) and return
BEFS_ERR on exhaustion; a well-formed BeFS directory B+tree is far
shallower than this.

HEAD commit:    8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
git tree:       fe970b05333fb8e41da21e9e289f652abcc7cba7
source version: Linux 7.4.0-rc4
compiler:       gcc 11.4.0, GNU ld 2.38
QEMU:           6.2.0, x86-64 TCG

Console output:
https://gist.githubusercontent.com/ForestHYS/8e0b6094a0df9fad7250ebd7e003f594/raw/d6509c8f7b0303c1057d3e258eb45bd346d395d0/console-output.txt
Kernel config:
https://gist.githubusercontent.com/ForestHYS/8e0b6094a0df9fad7250ebd7e003f594/raw/d6509c8f7b0303c1057d3e258eb45bd346d395d0/kernel-config.txt
PoC source:
https://gist.githubusercontent.com/ForestHYS/8e0b6094a0df9fad7250ebd7e003f594/raw/d6509c8f7b0303c1057d3e258eb45bd346d395d0/poc.c
Image builder (generates both images):
https://gist.githubusercontent.com/ForestHYS/8e0b6094a0df9fad7250ebd7e003f594/raw/d6509c8f7b0303c1057d3e258eb45bd346d395d0/make_image.py
QEMU runner:
https://gist.githubusercontent.com/ForestHYS/8e0b6094a0df9fad7250ebd7e003f594/raw/d6509c8f7b0303c1057d3e258eb45bd346d395d0/run_qemu.sh
Fixed-kernel console:
https://gist.githubusercontent.com/ForestHYS/8e0b6094a0df9fad7250ebd7e003f594/raw/d6509c8f7b0303c1057d3e258eb45bd346d395d0/fixed-console-output.txt

Build the test kernel from the commit above with the attached config:

    mkdir -p build
    cp kernel-config.txt build/.config
    make O=build olddefconfig
    make O=build -j"$(nproc)" bzImage

Compile the probe as /init and create an initramfs:

    gcc -static -O2 -Wall -Wextra -o init poc.c
    mkdir -p rootfs/dev rootfs/proc rootfs/mnt
    cp init rootfs/init
    chmod 0755 rootfs/init
    (cd rootfs && find . -print0 | cpio --null -o -H newc | \
        gzip -9) > initramfs-befs.cpio.gz

Generate the cycle and control images:

    python3 make_image.py befs-cycle.img
    python3 make_image.py befs-control.img --control

Run the cycle image and the control image in fresh QEMU boots:

    KERNEL=build/arch/x86/boot/bzImage \
        sh run_qemu.sh befs-cycle.img cycle.log
    KERNEL=build/arch/x86/boot/bzImage \
        sh run_qemu.sh befs-control.img control.log

make_image.py deterministically generates both images; the rebuilt files
match the tested images byte-for-byte.

On the unmodified kernel the cycle image left the child in state R:
after SIGKILL the child was still running and SigPnd had bit 8 set;
utime advanced from 200 to 302 jiffies.  The control image returned
one 24-byte directory entry and exited 0.
With this patch both the cycle image and the control return the same
24-byte entry and
terminate; the patched kernel was booted twice for the cycle image and
twice for the control.


Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: ForestHYS <foresthuang3@gmail.com>
---

Validation: scripts/checkpatch.pl --no-tree --strict reports no errors
or warnings, and git apply --check succeeds.  The patched kernel was
built and booted in QEMU; the cycle and control images both terminated.

diff --git a/fs/befs/btree.c b/fs/befs/btree.c
index aa24f1dac..8e0728331 100644
--- a/fs/befs/btree.c
+++ b/fs/befs/btree.c
@@ -87,6 +87,13 @@ struct befs_btree_node {
 /* local constants */
 static const befs_off_t BEFS_BT_INVAL = 0xffffffffffffffffULL;

+/*
+ * Bound interior-node descents so a corrupt tree that encodes a cycle in
+ * its overflow/value-array links terminates.  A well-formed BeFS directory
+ * B+tree is far shallower than this.
+ */
+#define BEFS_BT_MAX_TRAVERSE_NODES 4096
+
 /* local functions */
 static int befs_btree_seekleaf(struct super_block *sb, const
befs_data_stream *ds,
        befs_btree_super * bt_super,
@@ -249,6 +263,7 @@ befs_btree_find(struct super_block *sb, const
befs_data_stream *ds,
  befs_btree_super bt_super;
  befs_off_t node_off;
  int res;
+ unsigned int depth = 0;

  befs_debug(sb, "---> %s Key: %s", __func__, key);

@@ -276,6 +291,13 @@ befs_btree_find(struct super_block *sb, const
befs_data_stream *ds,
  }

  while (!befs_leafnode(this_node)) {
+ if (++depth > BEFS_BT_MAX_TRAVERSE_NODES) {
+ befs_error(sb, "%s: corrupt tree: node-link cycle at %llu",
+   __func__, (unsigned long long)node_off);
+ brelse(this_node->bh);
+ this_node->bh = NULL;
+ goto error_alloc;
+ }
  res = befs_find_key(sb, this_node, key, &node_off);
  /* if no key set, try the overflow node */
  if (res == BEFS_BT_OVERFLOW)
@@ -470,6 +492,20 @@ befs_btree_read(struct super_block *sb, const
befs_data_stream *ds,
  return BEFS_BT_END;
  }

+ /*
+ * An empty non-terminal leaf cannot advance key_sum; reject it
+ * rather than loop on a corrupt right-link cycle.
+ */
+ if (this_node->head.all_key_count == 0) {
+ befs_error(sb, "%s: empty non-terminal leaf at %llu",
+   __func__, (unsigned long long)node_off);
+ *keysize = 0;
+ *value = 0;
+ brelse(this_node->bh);
+ kfree(this_node);
+ return BEFS_ERR;
+ }
+
  key_sum += this_node->head.all_key_count;
  node_off = this_node->head.right;

@@ -543,6 +582,7 @@ befs_btree_seekleaf(struct super_block *sb, const
befs_data_stream *ds,
     struct befs_btree_node *this_node,
     befs_off_t * node_off)
 {
+ unsigned int depth = 0;

  befs_debug(sb, "---> %s", __func__);

@@ -560,6 +600,14 @@ befs_btree_seekleaf(struct super_block *sb, const
befs_data_stream *ds,

  while (!befs_leafnode(this_node)) {

+ if (++depth > BEFS_BT_MAX_TRAVERSE_NODES) {
+ befs_error(sb, "%s: corrupt tree: node-link cycle at %llu",
+   __func__, (unsigned long long)*node_off);
+ brelse(this_node->bh);
+ this_node->bh = NULL;
+ goto error;
+ }
+
  if (this_node->head.all_key_count == 0) {
  befs_debug(sb, "%s encountered "
    "an empty interior node: %llu. Using Overflow "


Thanks,

Forest Huang
