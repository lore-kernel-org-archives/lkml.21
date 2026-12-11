Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025464;
	b=Zy0LU9urqmcM+WkUECwyHb1hi1v+l1596yrVgCn9YIJNChHol4/cDOmJOJjaKZ+tQVR7
	 0Tbh4ke8e8EQ1T50J/6IgK2ZUxtdHdBsH8618HCER/TPRJJD7cDvE6Vf+8kskks1dPOeG
	 KYXg1y2hws5XE5g5sxqPUSaVij7nQNHAB75g6EjSGBgRCE1uM4pcnL+v+8fCgcqP1ZlLO
	 mqHFt71jRtdLngFPjq4b5YmyNIYwT+Xqar4KTR3ss2RL9lBPPF5axhA7NveqH21O4DP5R
	 UuntwbX42r0gzkzJUJ83Krv6JzxsoW4z7ZlY1Xhxvb8UK25gGtHG+a/yFhQlXQO7IcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XW0uDJaS+5bhBiVJ1Klk6I4KOTM3Tv45dlru862slto=;
	b=WKa2mzo7Hf8n1PEjCglRvoUS0bo2qqNbxuUO9eun2r/GuzHc2ImSPhKMhpjKNBYbO75t
	 MtKw3T3TOyW19fzoCtMVtKKbmBkizeinffY2I+nhHqM1UKbqe9v+aWyMZthfJML/kFFyf
	 yYXdkxpFA/r4qYfmjDoO2yf1iIxRpbuudrfsFupexXH3bk4UhSovXcxWGs3szXPXFSo46
	 tSFtQW8K2LVa9uBbBMifmOmql5W6vPWzJLrkpkJ6icRGDoOelCy/OReWInOu8OrHxgRrR
	 2eAvkxyOg87OPQc+ylmDy1kdUiTe7kekyTdzgzwUaAveVtxw2/+CwoOhqLsNDEEeZMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=docker.com;
	spf=pass smtp.mailfrom=docker.com;
	dkim=pass header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=JJSy8ZFz;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA43606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:44:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EA43606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=docker.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=docker.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=docker.com header.i=@docker.com header.a=rsa-sha256 header.s=google header.b=JJSy8ZFz
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so624884b3a.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:44:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=docker.com; s=google; t=1797025463; x=1797630263; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XW0uDJaS+5bhBiVJ1Klk6I4KOTM3Tv45dlru862slto=;
        b=JJSy8ZFzb5sVS1wXcpNMJ5V7OzNm7uwfKyRXPOSFUHJfwVEPVFwIx9udY/+F7AWRky
         CiOC+nYMratFYooQoFNlAA6bBAXmvdKa9KLkU1RUm6Qcj4QAQ6pep/0uK3C0Q5g+jGbb
         uQFJpf9IYRFKo9qrEBKlblrHECAEYM5cMmhXqQ6BEYSZV/NbgC+dh0IO0kzcUUGwGY56
         5bWextNNUGeHmp9X1w8rrAbHlHwd4+LRaNRS1e0ySLHs6nFafA1YQFqB/jaxGzq/ySVs
         P+/3u3EdB1nkdrj3qzU18Fj9pgyRALdH2w3HTWyuHPzwQyE9oN3/3nW9BlCRwJTGhJHt
         Pugw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797025463; x=1797630263;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XW0uDJaS+5bhBiVJ1Klk6I4KOTM3Tv45dlru862slto=;
        b=soaCQMvaAvliuznn4p2XeM8OYYUZtP8x+4lrIALn1Opqic6ZKB0bpkdzfRxmVqZq/Y
         d7FI0HhEhcAoFznom02ovegSjtDCYmUZffCGXxsSdSQyNTUMeTfRbVpMjUaH+KCeqt3a
         GbXOHe8yJ2ez2b0b3JaZvRFBxQt6ktEyVYucFN9tT9ksaXHgcFRXolwVtsMg2auRLVxP
         o6QBgfFxbAAYfsMzqCE/Tw7Hburf8STd68R/wwIjTVd6rjsUEslN4OlmIzbu/67QFK2v
         sbwjXS3vG4OAKwc9I2Ya8VtatuYnAiVx2pF1mv4amghp8cmOwaq1hO5DWP5yV9lh63Ux
         in2w==
X-Gm-Message-State: AB4q+uFcl766vvfpI/5iKWX2Hz9xFmmLOp0Kaz3RVbg6cSU8N6oLGLW6
	jdHlL1RezpXnAwLrsWv14u0M0ZvDtv/9KxUGmMjwo8T8GbA6jJtJBmD9fpRqitG9yyc=
X-Gm-Gg: AZFdTZdREV5Ik1cAf0N/GSglqUdHVS39Fc65ab9f8+am7bhQCCArLjV8eXJ2hu1qW66
	3zruKSFJTRBya04GH/pF73SAL1rUn2+jySJxboIfHbMcE+xs/XVGXrSnXKVuDB0zZs6tTXLWO87
	VMJziieoI6rqDeB5ZZKM09POvZOc306FfOi717ilPSuANlzhd2RcA8aWAoVckPZdgGXcCo/vVM7
	I3qgWMjVNFBrD7UV7bN25/bx+Ikt/6mllMAuu4BC7z3c6fHxjxb1GQWs2efc7x7N7LakKVGn8or
	VsQvJQ8TUNIlww+zNF96akuT+tU3n7//+MpFavII0cmkHyfwQZ7OMECD8vLyFTUcTroPUIbeCgP
	3+CwB6QRmigp9fuSigooG5xSD7Vupe5d0iw/XywG6aZB7UJMTDoiapX+ZZ6NtkWG2fJxaHgqtgN
	A7GQhDvzP1VOcz7uqfrjraqMnNslfrCeSL0RcorLHBPWBhPMa59rA8mIsdetYuEQQ5hvCg8PL06
	jDgh53++p6u+NaFnpjtntHSwTM3siqDGRIg4n/3oKuQkgYp0Kfd8mjWNnT4eXaL7Y8MDkkA0ScO
	LzMbq1xyokaEIupszZzPDGcmKjwHFJ3aHHGy8LK8bclxlQw253AI3J0owQ0=
X-Received: by 2002:a05:6a00:9509:b0:8e2:1c28:59c2 with SMTP id d2e1a72fcca58-8e983b4c19fmr14851b3a.30.1797025463365;
        Fri, 11 Dec 2026 13:44:23 -0800 (PST)
Received: from F7R9GP321C.hsia.nevaya ([50.175.87.158])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a233csm2542905b3a.13.2026.12.11.13.44.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 13:44:23 -0800 (PST)
From: Gao Xiang <xiang.gao@docker.com>
To: linux-erofs@lists.ozlabs.org
Cc: LKML <linux-kernel@vger.kernel.org>,
	Gao Xiang <xiang.gao@docker.com>,
	Yan Song <yansong.ys@antgroup.com>
Subject: [PATCH] erofs: fall back to RWF_DONTCACHE for compressed O_DIRECT reads
Date: Fri, 11 Dec 2026 13:44:20 -0800
Message-ID: <20261211214420.61257-1-xiang.gao@docker.com>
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

Compressed EROFS files currently reject O_DIRECT which breaks some
AI inference applications. Allow applications that use O_DIRECT for
one-pass reads to read compressed files by falling back to
RWF_DONTCACHE.

This keeps our implementation much simple and lets newly cached folios
be dropped after use. One-pass buffered I/O can be more efficient than
native direct I/O when nearby reads reuse decompressed data. Native
direct I/O for compressed inodes can be evaluated later.

Keep O_DIRECT disabled for shared inodes.

Reported-by: Yan Song <yansong.ys@antgroup.com>
Signed-off-by: Gao Xiang <xiang.gao@docker.com>
---
 fs/erofs/data.c | 27 +++++++++++++++++++--------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/fs/erofs/data.c b/fs/erofs/data.c
index 239eeba72004..5b78a97b8670 100644
--- a/fs/erofs/data.c
+++ b/fs/erofs/data.c
@@ -436,6 +436,12 @@ static sector_t erofs_bmap(struct address_space *mapping, sector_t block)
 	return iomap_bmap(mapping, block, erofs_iomap_next);
 }
 
+static int erofs_file_open(struct inode *inode, struct file *file)
+{
+	file->f_mode |= FMODE_CAN_ODIRECT;
+	return 0;
+}
+
 static ssize_t erofs_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 {
 	struct inode *inode = file_inode(iocb->ki_filp);
@@ -447,13 +453,18 @@ static ssize_t erofs_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	if (IS_ENABLED(CONFIG_FS_DAX) && IS_DAX(inode))
 		return dax_iomap_rw(iocb, to, erofs_iomap_next);
 
-	if ((iocb->ki_flags & IOCB_DIRECT) && inode->i_sb->s_bdev) {
-		struct erofs_iomap_iter_ctx iter_ctx = {
-			.realinode = inode,
-		};
-
-		return iomap_dio_rw(iocb, to, erofs_iomap_next,
-				    NULL, 0, &iter_ctx, 0);
+	if (iocb->ki_flags & IOCB_DIRECT) {
+		if (erofs_inode_is_data_compressed(EROFS_I(inode)->datalayout)) {
+			iocb->ki_flags &= ~IOCB_DIRECT;
+			iocb->ki_flags |= IOCB_DONTCACHE;
+		} else if (inode->i_sb->s_bdev) {
+			struct erofs_iomap_iter_ctx iter_ctx = {
+				.realinode = inode,
+			};
+
+			return iomap_dio_rw(iocb, to, erofs_iomap_next,
+					    NULL, 0, &iter_ctx, 0);
+		}
 	}
 	return filemap_read(iocb, to, 0);
 }
@@ -462,7 +473,6 @@ const struct address_space_operations erofs_aops = {
 	.read_folio = erofs_read_folio,
 	.readahead = erofs_readahead,
 	.bmap = erofs_bmap,
-	.direct_IO = noop_direct_IO,
 	.release_folio = iomap_release_folio,
 	.invalidate_folio = iomap_invalidate_folio,
 };
@@ -524,6 +534,7 @@ loff_t erofs_file_llseek(struct file *file, loff_t offset, int whence)
 }
 
 const struct file_operations erofs_file_fops = {
+	.open		= erofs_file_open,
 	.llseek		= erofs_file_llseek,
 	.read_iter	= erofs_file_read_iter,
 	.unlocked_ioctl = erofs_ioctl,
-- 
2.54.0 (Apple Git-157)

