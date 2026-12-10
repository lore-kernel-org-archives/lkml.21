Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915606;
	b=m8QbOvcDlFmHjlSmo/9dnufzvYLLrGdyg9PiCvPTk2TXOQdEo8lMFO4xOTTB15Ey5r15
	 yphhS3nCjzh5Bo1PRE6mYrLKi4cbcFGJ4Z1x6RuFuMbQjVvCMdXt2eeU3HDO6AWDC5XTD
	 8ppI/eOQoUq7gzroR4HF9zV73hjnOwqSMVkLhJhKLt4gSsVKShJZDRrcSVUlldWnfz6LM
	 fX41B/6yKyJTi8AfXx39MXNtNvMnzfqio7bCNAGc8xZ4xrInuyYTLrbhAiwwymFdbC1A2
	 DSlkQw0ZGdxQR1JXEk0TeYg48QKRSC+bHdH4SME/gMke1ec1DYO156a33Vv/S8mF6WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915606;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=YLdadwUJMrv+88dbhnsw4iYhsPZUnvLOaWfwUlWH2tE=;
	b=IFW2q4Um1Adba1ab5lwDo0Csda7mgmKDIyeSN5qB9Q91xT5L+F9VOzzja9/0Jf7CXcMr
	 VvEJS95gRXzaBVMf946qMogQ1BaGyVvICOjYw754DKTbglH52HxF8ngxq18JxjZjxQSRZ
	 UCC7ewNeaDiCHFl5MNCCZGbg54fH04pxzLMb3LKDXVmmwo1H+732k1LsWG+pcvUS8Mnmn
	 JANumB2XfzuGgQ9V4qO4RrMoEBLJ3fmmUU9Gv1pCqvcI7sQ2+LSrtjEplBlZk7M4+7cRm
	 sUB6ilcAFwY6DsuTd+ADDfEIWKc5crhsnJHvdIpKKdKkQRUHur0sre61k9Sksli0tUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=USSe6lkM;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 725C0606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 725C0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=USSe6lkM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=YL
	dadwUJMrv+88dbhnsw4iYhsPZUnvLOaWfwUlWH2tE=; b=USSe6lkMcja3LHGTdz
	7HO4kFDYCkSfTufSfeS8IEV1A/eZ36fJIpp0KSoNAiQFCCAIaTNqr4dR8beEd0y2
	Wn38AHnxH+DyH48mhWp8BG7Y3VJ2CqrS3lICCgEYRcOHIiSxb7/fUsFTH0SlDA8O
	paMgHD/EFq9I/LhBVaEqiOSgo=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDHt6WIwRprpxhQLA--.32258S2;
	Thu, 10 Dec 2026 23:13:12 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] fat: zero the unwritten tail after an EOF-crossing write
Date: Thu, 10 Dec 2026 15:13:12 +0000
Message-Id: <20261210151312.577309-1-shawnq1@163.com>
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
X-CM-TRANSID:PygvCgDHt6WIwRprpxhQLA--.32258S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ur47XF1ktFWDtF13Jw4UXFb_yoW8uw18pr
	9Ig3Z5KrWDtw13Xr93WF1UXFyF9a4kGrW7AFyxG3y5Zas8A3s7KanagryjvFWjy3s7Jw4S
	qrs5tF97Cr4qy3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UTHqxUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0AjzAmsawYh3mAAA3+

An EOF-crossing buffered write can leave stale bytes in the rest of its last
block. A later file-size extension then makes those bytes readable. FAT's
cont_write_begin() can advance mmu_private to the block boundary, but the
current fat_write_end() only commits the bytes copied by the write.

Zero and commit the remainder of the partially written block before
generic_write_end() publishes the new file size. This preserves the
zero-fill semantics of file extension.

Fixes: d7777a25a07e ("fat: convert to new aops")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested on Linux 7.4.0-rc6 commit 07aa4b02beee4a457f4d96b3a26d1a51faa2538f.
The unpatched positive case returned 300/300 stale bytes; the same-block
control returned 0/312 nonzero bytes. With this patch, the positive case
returned 0/300 stale bytes and the control remained zero-filled. The full
x86-64 bzImage build, checkpatch, git apply --check, and git diff --check
passed.

The source reproducer and image builder are available for private review.

 fs/fat/inode.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)
diff --git a/fs/fat/inode.c b/fs/fat/inode.c
index 642e690632d83..ac62c21cc860d 100644
--- a/fs/fat/inode.c
+++ b/fs/fat/inode.c
@@ -244,7 +244,24 @@ static int fat_write_end(const struct kiocb *iocb,
 			 struct folio *folio, void *fsdata)
 {
 	struct inode *inode = mapping->host;
+	loff_t new_size = pos + copied;
 	int err;
+
+	/*
+	 * cont_write_begin() can round mmu_private up to a block boundary
+	 * when a write extends the file. Zero the rest of that block so a
+	 * later truncate extension cannot expose data beyond the write.
+	 */
+	if (copied && new_size > i_size_read(inode)) {
+		size_t tail_start = offset_in_folio(folio, new_size);
+		size_t tail_end = round_up(tail_start, i_blocksize(inode));
+
+		if (tail_end > tail_start) {
+			folio_zero_range(folio, tail_start, tail_end - tail_start);
+			block_commit_write(folio, tail_start, tail_end);
+		}
+	}
+
 	err = generic_write_end(iocb, mapping, pos, len, copied, folio, fsdata);
 	if (err < len)
 		fat_write_failed(mapping, pos + len);
-- 
2.34.1

