Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798419587;
	b=Cd2Tyw78CIlsEkswvJEeiCKxMl0wTqBg+yhJn7ZXn0+S9UQFy9/sFOcIpreH2aZfwUgL
	 p4zZVKG3evkpFHwJMQtbL/rk9PLi6SPn7BYU6tuCgI7u73hqfFxJyT0VfdNbAeRl9a39o
	 yH7mV1KOueSk5CqjxH5V9GchtTM/GsOZ6Mrd9oaDQYsf+A+ed44/drgYQV4IaFIyYFbOP
	 wkUg964OyTIbziQweKF+ENdEV3TW4jRzyRU+C2pN1XVUx4drhl8Qnu21xVQD4YHxFSHWe
	 scsfc6iu9lUqPV+B0U7FiYVvCodP7wCXzkHxFZHLaqA4LwTfLPMRd2DiDL2g3bJnCGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798419587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3E5mWGTuVg1mhFKlZvlIEe0Zpm+pLMhvctIl0VCF/T0=;
	b=1OekRAtftahc7ue2f/gCVqbilAWAzH2S9dmNnbbR2mtONHofSnasFIaDW59ktLHcvQeQ
	 213FDK3oazRwclwPmnunclirt0hCRhxWUiV0B8jzi5dBxAg+DePYvIKmoMDRISIKCMuQt
	 bxUEnvvH8ID10i5F+vjnpVM/VjE2Pq5hzGyXuez7Qz3l78LuiAJtCYxGeOWnbNvwcnqQ3
	 tiYkOO01wI7OiULDj64HUtiYt2Z3sKHSughyAXg+NW/xvqQjJ4XGB3HBCoDiuQgVyQUBM
	 zYTt0HgQlKnOcuU6DpPg0F8BlPy+kz0wOq5r1svafYiCY9EmBmtGiXoc+kochaQQDFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dcgk2XRI;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00EC5606A32A
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00EC5606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dcgk2XRI
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33fb4680717so8518920eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 16:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798419586; x=1799024386; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3E5mWGTuVg1mhFKlZvlIEe0Zpm+pLMhvctIl0VCF/T0=;
        b=Dcgk2XRIRICZCG4+IsHMPaujy+ekHinRGsdiEFFpdGZGLBDOqHRgi6BkZSjVfvIyP3
         7+RjoO2wl9Tlly7xw/Rh9cJP5stYCd0jHob4XFu4Y2QFraIx/yPXjuR9hWUqflEBBn0Z
         68Z5Sca2a+jtLIfaP25khsIjXvmHfBCZGxtZD02fV6hUFDZtewhd585oadOo/Xd1OQ1P
         kasjZRUVMFvnl4OBC8ZdD0qPXXnZpcFu0cZ8ZjBfmLWA3QMx8neTn9wY02D8ASm0PqIo
         1LQM2W9XgoZkQUXBWpw2Ze1BKke2SRcK3k5GDKFnrXItPmCqCVtaUXIqwmXX47p1d/Ah
         2jPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798419586; x=1799024386;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3E5mWGTuVg1mhFKlZvlIEe0Zpm+pLMhvctIl0VCF/T0=;
        b=caF2KjpMyxlCd22jOZQfUrsRepq2pbkkCcp0sJzfWT20JIn7PUT1gZFsC3nD4OfZhy
         ySiit/LrPNCHiDa3GlqoCznsgeOKCRNOcGUkrQvkbAtW4aW/NS2XcFSvjpYQvDn51Oi8
         tmm1Mnqybn5h7PX11Ar3VMWiixa9RWJ7hzzmMQlM7CJyT/aSrCLIcOM5HsmJkXO0s52w
         hIQbt01MYhUD0KgqLZM2u3yKsXQYpT1jFsGhqw7EvZEWYYN0fR3rSSE38lf2gTW+mVXb
         BgF8MS1Qi+En0UezkmKBbw1f6NFP6zF9awvSXriOIY4lLJR2lJZWmqJsseA92VVjFf4C
         ISlw==
X-Forwarded-Encrypted: i=1; AL+hErEWBEinP9moML+89WPOtrVlv6J2i0hsSDMY7JIMy2MlbFsi7r4HQHtOsMpIoHf8FY2MJ87ubUy3kf2IGIs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBU3fMaIsGBeJ8GvYg9S9hOBL8cSjJizszSo4gj6hyMMqCp4k8
	gDf69O1n2l1vhfytzzeZwYlUPMkjDSTxJx8WaDXB7+wOaqWNgnrDhvcU
X-Gm-Gg: AZFdTZedBnTlZTxvF6WQSjvYYzh87u6XrwZ+/U30qohxqFIZHPzoOdSE2EzpqsIVr5c
	f0UqLGZVhVaapDYXtF2k+iBT6zuzoLtjZLkT7oUhjciiOiSnp1VbDuFKwsl5Rm7lLkMcyUlXl0h
	Nak6oyI7v4V+x3uN1dk6jC3kAV2W83GNr/OSOiKuB4XrJ4+Jl/qZKSybtmedtQpNoesvAxwHuVL
	Eku5H69a1Oys66kUEFp78qtmT7Z82FaGvvQkkxIUsthpmoGeL3wm4avglrvRc/573N3kp7dCzNa
	FVkPkASlQtVBT3MRgQ1fQe3icSQto0nJqZ3pkosLBU4XqVPn3OEeBhcQt+FHLMyYxelEQNh0DN7
	FggT4BV3usZ9JEdPJnuilUKCTY3isL6S/tSgk40EFPcqG2RGWa67sWOy0ZMDS/DrZ+JWW/6Bu5U
	W3xHNFmXpQ2oJ+nDzLcLYCd9HaY6MrWWQ+o7l5TxucMZipRoCwBPi7owktbYwPG9g11gtNAm+Dn
	4dSGb8ed/Bvx4FhATBBJf/C8E38rQ26Ajs66ZETKzpdzoY+Wa7wfO63LBcuOCMov9Exwh97wQt3
	LR5mP9Ws3j7zmjBP1LkM3Y7Uk867apVW+cl01vsGvdBxjEgZf6t8egFF0FRHs7ee1o/UULcHCVi
	lSuTr1/2hOFm2
X-Received: by 2002:a05:7300:fb85:b0:38a:c08d:78ea with SMTP id 5a478bee46e88-38b27b00436mr28681826eec.32.1798419585882;
        Sun, 27 Dec 2026 16:59:45 -0800 (PST)
Received: from anon-laptop ([2401:4900:8903:521b:2e71:6672:3c24:e06a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm37276962eec.2.2026.12.27.16.59.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 16:59:45 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: linkinjeon@kernel.org
Cc: hyc.lee@gmail.com,
	liubaolin12138@163.com,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: don't pin $DATA attribute inodes in ntfs_writepages()
Date: Mon, 28 Dec 2026 06:29:39 +0530
Message-ID: <20261228005939.1991017-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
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

ntfs_writepages() holds an extra inode reference while it submits bios,
so that the final iput() of an unlinked inode cannot wait for writeback
from inside that writeback.

A named stream inode is unhashed when the stream is removed. If that
happens while the flusher writes the stream back, the iput() in
ntfs_writepages() can be the last one. ntfs_drop_big_inode() does not
keep an unhashed inode under I_SYNC, so it is evicted, and evict() waits
for the writeback that this worker is running:

  INFO: task kworker/u16:1:48 blocked for more than 20 seconds.
  Workqueue: writeback wb_workfn (flush-7:0)
  Call Trace:
   inode_wait_for_writeback+0x219/0x320
   evict+0x2e1/0xa00
   iput+0x680/0xb20
   ntfs_writepages+0x2bf/0x350
   do_writepages+0x234/0x560
   __writeback_single_inode+0x128/0x1760
   writeback_sb_inodes+0x6ce/0x18d0
   wb_writeback+0x224/0x9c0
   wb_workfn+0x126/0xc80

The flusher never returns and later sync() calls block behind it. An
unprivileged user with write access to one file can trigger this with the
default mount options by writing a stream with NTFS_IOC_STREAM_WRITE,
calling sync() and removing it with NTFS_IOC_STREAM_REMOVE, in a loop.

Don't take the extra reference for $DATA attribute inodes. If the remover
drops the last reference, evict() now waits in the remover's context and
the flusher finishes the writeback. Base inodes and index allocation
inodes keep the reference. A stream inode holds a reference on its base
inode, so the base inode cannot lose its last one during stream writeback.

Tested on ntfs-next with KASAN and lockdep: the reproducer hangs within a
minute without the patch and ran three times for 120 seconds with it, and
once more with a 500 ms delay added after iomap_writepages(). A stress run
mixing stream removal with create, write and unlink of plain files was
clean. The hang also reproduces on v7.4.

Fixes: 77dc384207d5 ("ntfs: avoid self-deadlock during inode eviction")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 fs/ntfs/aops.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
index 9705cf18215..b03d5f647e1 100644
--- a/fs/ntfs/aops.c
+++ b/fs/ntfs/aops.c
@@ -283,8 +283,13 @@ static int ntfs_writepages(struct address_space *mapping,
 	/*
 	 * Prevent eviction in writeback to avoid deadlock in
 	 * ntfs_drop_big_inode().
+	 *
+	 * Not for a $DATA attribute inode: it can be unhashed while under
+	 * writeback, and then our iput() would evict it and wait for the
+	 * writeback we are running.
 	 */
-	if ((ni->type == AT_DATA || ni->type == AT_INDEX_ALLOCATION) &&
+	if (((ni->type == AT_DATA && !NInoAttr(ni)) ||
+	     ni->type == AT_INDEX_ALLOCATION) &&
 	    igrab(inode))
 		need_iput = true;
 
-- 
2.53.0

