Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581837;
	b=vE8+lqn1Vs/VYcTcazg9QDXOGvUyjnitSZwngD+YU44Xmk4PlRAq4NlTUYVdZO9B+bxQ
	 TzlcJoj1RU8LUId15FxayHFs0SRouMzITEXLaAoDlkQcQONDiJ57cn7hFvr+t+K+xUfku
	 vtS33FSoas5Y8JrLTqnIWZTLNX7+iTjj05UM/8zu0d3XbEje5AWPnGRah1Jy9Fc3S4Nqy
	 vEa14Yi7tX/qawPwDz3f36RepBA2ut1f3d6jtt9KiuMxZXJSIIf6vcromoOUimiexJ5ZC
	 CtuBi0D2esRq+y5j7o1YzPHjrgZkwVxtRlow+rqHR+MgMzv+WpxgU5g2PUAZv3rX0/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d50kntnI2+wWnBG/4pDdGQ+/+QhpxRbnoFk29BpwBiM=;
	b=hH45AzDjdIGSAxr+dIgXOV3fEL0/jPq5a3U7UHeXw7lPEP9N1yQtVumlTxno+p8b/hRw
	 wi3Vfs82kAOndDDd5JRiUqN83sodJcEaD48EDP+vt6JckJswTbogoSbVEZiTjkg+WZjWv
	 k4SHbZ2VYWu8iHfltXonJvrZRPu8PyDGxix5MPkGmaY0SVz4yYC22ZFAQcEfzcr4ah3c2
	 vpXDCRlnVgylhCct0okxyGh60+0sIWQuipd8WVprm+D4+FbooSXXLaagLBJwjyDEdWzPu
	 i5Dh8Ycsh9mHjIiFasvcaLIPo4QFxECOJGHeavwGPzf9HTrIlBh5vg2Tam15BeIXlbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=f+S3v2d6;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1563B606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 18:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1563B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=f+S3v2d6
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3874cf7625cso3240702eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:30:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796581836; x=1797186636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d50kntnI2+wWnBG/4pDdGQ+/+QhpxRbnoFk29BpwBiM=;
        b=f+S3v2d68w0pdCstH6T6WeqtXfLZPsUasOMFvWM7CE7VaWt/GOueaxAfTNJtwbpcCW
         6m+sCuNe6+qo7IjSy0kBnILUqEgU19ePYJxVmHE15/MlEBaG7sfeUcsxDNZd9T8v/INZ
         jVT4JuAMMICPmehFV3cJq9sN1nbSwIwWAhGYw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796581836; x=1797186636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d50kntnI2+wWnBG/4pDdGQ+/+QhpxRbnoFk29BpwBiM=;
        b=OoFkK9aWgo2VT+s3M3GkO4EmA2MEU5wtSfiaULjipmK7nzOmHvNmK2mCJdkfhWjvLa
         Q7iRQypdZTVmlRejOyzdUrIicsDe0TWzTOrkSoCqWKKdtqiBGS3UacqXLn6mclCPoLqq
         /Dhnd/gNJeDUta8JRD900yCnD9SZ9VDS8JoxnlKJLIsb9d5L1oeZhpCUREOs0U0ui7q2
         drisc4+oKDwMHTNbaz40eqi8migv/WOaxMlJ0/ilv9MPo3IbOqf8DyBMzz7xmqj6fsGW
         kO6zIFPoERPblm3y0xBcpP8F1RShpZhN4xMYkFNgDtYmngC39Gn4ixe4jFFnnu4/eiLl
         Og4Q==
X-Forwarded-Encrypted: i=1; AL+hErGvmRkREPsoDDTgy2uy3Yq7vBQjzTl/JcphSRwPZKN7pbgM2AJjaF5MhFWBHS6xEvAbgo2TUovIVj7xRFg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHivdc98BGAzWmQAQu+yNWhKmIIqGBPDytsxK/C6fgDYCA2czjz
	mNi+swwq6tEbAkRyQewTWHFR2KlmP3KFqeWkFo+yPV3M0lHkEMmBlD1ZBmK+qGDoLvE=
X-Gm-Gg: AZFdTZdSKbcomrsJPl1UhP1B/j+8gNOukaOHqTiOIet+0pQSupVwBccZo4KKSz3RSgx
	C9fRQtoj1X14EfNxx5fiy97fVCj7ANIEli2zzP6CXmTYEk8gEtFE8bD9zwgyaYtzzklVFI268Yz
	yXyhzSJbem2e8a0g0ed5tcYysVv7jcgg/rYdJCh99eivMjiYymi3GTopnI2aSnrNlI3SfwpS0Nt
	6voNqn1MUWcmxULZHk3+3tNdycuo+Kf/Sssmb8WANDt4lKHyUiyiUsEyQv7ThUdWtJCw7DDVWSa
	g7pWGfJWfBlXEP05WWy3IMaXTqZZ6p8eCWwSTmhV/ME6hKlK3+CD8aiK3AtIMt/qg5yzdFTo9O5
	2OQl/q6FRznUfeUSAJwnVGAngmn+xAC4pHAT09YOoozN/4JG2Xc/f9rjc+MJRLTqgRwccfSYhUq
	9VPUFMy5P8RNG9611nWJcwBs2AX8yvZJULvlsx0U7VS+8YGiNb/ZGpH3izNaxGGBVm461S5myeg
	auOfoC1J0UxMhyCqtIRQyNU36f/kBr2Kzto27tquMjUFr1WjDVJ75jwjUWicoAxpIg/zrABCTQd
	Ztqut8AIGCoLVZSFkXonP2LsqJrwndD6m5onPIeoM5kBUkjvbtFVgNmd30ZYcN+PkC2asEbw7ae
	5xlr56KRz3uth3i8MkFW5qUrXmV29He+TSnDwugQmujPjFTTW7ZQCNiAhQ0Lmq9WJ
X-Received: by 2002:a05:7300:c8c8:b0:376:37a2:87f3 with SMTP id 5a478bee46e88-387521b31c3mr8511913eec.31.1796581836043;
        Sun, 06 Dec 2026 10:30:36 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm31773110eec.9.2026.12.06.10.30.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 10:30:35 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: "Theodore Ts'o" <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] ext4: check a cached xattr block before comparing it for sharing
Date: Mon,  7 Dec 2026 00:00:29 +0530
Message-Id: <20261206183029.1771074-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ext4-xattr-cache-cmp.20261206@iiitd.ac.in>
References: <ext4-xattr-cache-cmp.20261206@iiitd.ac.in>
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

ext4_xattr_block_set() shares an identical xattr block if the mbcache
has one.  ext4_xattr_block_cache_find() reads each candidate with
ext4_sb_bread() and hands it to ext4_xattr_cmp(), which compares every
value at the candidate's own offset:

		if (!entry1->e_value_inum &&
		    memcmp((char *)header1 + le16_to_cpu(entry1->e_value_offs),
			   (char *)header2 + le16_to_cpu(entry2->e_value_offs),
			   le32_to_cpu(entry1->e_value_size)))

A block goes into the mbcache after ext4_xattr_check_block() has
checked it, or when ext4 has just written it, but the mbcache entry
outlives the buffer.  Once the clean buffer has been reclaimed, the
lookup reads the block from disk again and nothing checks that copy.
If the block has changed on disk meanwhile - on a crafted image, by a
write to a regular file whose extent points at the same block -
e_value_offs can be anything up to 65535, and memcmp() reads that far
past the block:

  BUG: KASAN: use-after-free in memcmp (lib/string.c:665)
  Read of size 8 at addr ffff888027cfa3c0 by task poc/9468
   memcmp (lib/string.c:665)
   ext4_xattr_cmp (fs/ext4/xattr.c:3153) [inline]
   ext4_xattr_block_cache_find (fs/ext4/xattr.c:3199) [inline]
   ext4_xattr_block_set (fs/ext4/xattr.c:2074)
   ext4_xattr_set_handle (fs/ext4/xattr.c:2518)
   ext4_xattr_set (fs/ext4/xattr.c:2622)
  The buggy address belongs to the physical page:
  page_type: f0(buddy)

A candidate that compares equal is shared without having been checked
at all.

Check the candidate with ext4_xattr_check_block() before comparing it,
as every other reader of an xattr block does, and fail the setxattr()
with its error, as the read error just above already does.  A buffer
still marked verified only gets the magic and h_blocks test, so a block
that has stayed in memory costs no more than before.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: ac27a0ec112a ("[PATCH] ext4: initial copy of files from ext3")
Closes: https://lore.kernel.org/r/ext4-xattr-cache-cmp.20261206@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/ext4 is identical to
mainline master (9437ee8b6cf6) and to ext4/dev (aceadbccd428), with
KASAN, the same config before and after.  A 1 KiB-block image in which
one file's extent points at another file's xattr block; then, through
the mounted filesystem, listxattr, a write to that file, drop_caches,
and setxattr of the same xattr on a new file:

  before   KASAN use-after-free/slab-out-of-bounds in memcmp() from
           ext4_xattr_cmp() in 6 of 7 boots (as root, as uid 65534 -
           with no root after the mount when the buffer is dropped
           through the user's own cgroup's memory.reclaim - and with
           metadata_csum); the fuzzer's way (rewriting the image file
           while mounted) in 2 of 3, once as the file's owner
  after    2 boots, 240 such setxattr()s and the fuzzer's two
           programs: no report; EUCLEAN and "corrupted xattr block
           660: e_value out of bounds" (with metadata_csum: EBADMSG,
           "invalid checksum")
  control  the block written back unchanged: shared as before, on
           both kernels

 fs/ext4/xattr.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/xattr.c b/fs/ext4/xattr.c
index 277731c424a0..cd90595acb99 100644
--- a/fs/ext4/xattr.c
+++ b/fs/ext4/xattr.c
@@ -3188,6 +3188,7 @@ ext4_xattr_block_cache_find(struct inode *inode,
 	ce = mb_cache_entry_find_first(ea_block_cache, hash);
 	while (ce) {
 		struct buffer_head *bh;
+		int error;
 
 		bh = ext4_sb_bread(inode->i_sb, ce->e_value, REQ_PRIO);
 		if (IS_ERR(bh)) {
@@ -3196,7 +3197,20 @@ ext4_xattr_block_cache_find(struct inode *inode,
 						 (unsigned long)ce->e_value);
 			mb_cache_entry_put(ea_block_cache, ce);
 			return bh;
-		} else if (ext4_xattr_cmp(header, BHDR(bh)) == 0) {
+		}
+		/*
+		 * The mbcache entry outlives the buffer: if the buffer was
+		 * dropped since the block was checked, this is a fresh read
+		 * that nothing has checked, and ext4_xattr_cmp() trusts the
+		 * value offsets.
+		 */
+		error = ext4_xattr_check_block(inode, bh);
+		if (error) {
+			brelse(bh);
+			mb_cache_entry_put(ea_block_cache, ce);
+			return ERR_PTR(error);
+		}
+		if (ext4_xattr_cmp(header, BHDR(bh)) == 0) {
 			*pce = ce;
 			return bh;
 		}
-- 
2.34.1

