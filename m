Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587643;
	b=v9vU0/kQmg14bxbZ1sklSaQEf1oCrazM640UBcnE6G8dcTMSqZxZhs+6ME4VLNycJ6yR
	 Dunxpe+qkiS3bayLSeel32rYAJD/5uorJz8HQxtbiuHOUEM2xj2aM/lVHbT5ctPtZwYFR
	 zfsDgve40DLU016XULVtA2ejmP8aAlk83yZTLpXgR56CEgeQkWeZdcfxUDvF5zt5+BJaz
	 sBS5q2+OR9hri3qayyIJ0O3Y6LnJ94BeRBTIsCMfwDfzVY6lQKYTyHv1OR8GBxFk9zje7
	 yCmLWXElnj/Cr2krVyFMO8NCFKXrHcW4XuTyRBr/M7DMkqlSjWE5GWN6PcSFEMSu3DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r/A5JIS0gxUrHBPOjPstAjP1ASjM0FDaXV8DlPrW38k=;
	b=LA7yOMfvev952N8I/j26VHlP3kjC2EleIBc85hBEJ1iBjG4bE/PZIFzLjFOhSA4anjif
	 yhpnAsDVIOk4GlVDC/apF/4Dk+YMcvkBNOEw+XWpTrUPE8/uX0TByb8BepNPO5X9tPIl7
	 e5XNqIFCNO2yahbayRN819Fc6EZsLpZyKHq7ql087VXnOeIAnMUCf+x9g9ut2uRmU8hnF
	 EEXHAr1iv8l2BRvYjy4+DnHFvHVMKGpRpc3W7JpdZFMfa4W1w0bU96EfkE0ls8m/BbCQo
	 cdtkyLAkwS3q3qMzvn6sFq06U+6Iq0DLaK1rE6AqM+ATHpiCgjgV4JoHTbYyDd4gCLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ojY8ttma;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28388606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28388606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ojY8ttma
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f045b921caso9945845ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797587642; x=1798192442; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=r/A5JIS0gxUrHBPOjPstAjP1ASjM0FDaXV8DlPrW38k=;
        b=ojY8ttmaRMebl99PfpyGjY5vPqT0hG2AXNDX4JFCNV9JDKQvYj58ZHlUIPuxM+jIkr
         Y7Kj9yHS4uI9OWv5fSz9YWCGViBiXMFZTAQSQVzQTgd0CI8I7IRbbbT/7FrY2i3304PJ
         Se+qQgSu3tDEkwheJGD4nmebiZpKxf42U98GRVfEUwJmVlfKV9jcysvDh69rwMMQfBn5
         4NaDwfY2DMY0xncnYxOW8b6gGeJ4zuDFbiTASjMQtw3SZTYR8dHKDogXlz89QnmvutCk
         eomCNAWQK06jxXqREjlzvNLyEGx84Ou1O9ZMrgbmk40+vdfzXsHoJ5pUkYrqcN+Mvi2x
         4PKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587642; x=1798192442;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/A5JIS0gxUrHBPOjPstAjP1ASjM0FDaXV8DlPrW38k=;
        b=LlL8rT+kh8GwUbNHT8ye9FC+nOUh2jDPI06e7e4QB1CNog70vvktWbJS5WNQebEPgj
         Z99mHo+GA/GHEtd5ubSg14X0/biaraGjsBw8CFhAl0e3WaeZeHBiwSdcMwVbp3bYnzoF
         uyztCiDn8l5vX8vsN/ey/es/DlJqO4QSXDlOtg+knOvzJ6rqcN/sVDIrI+4anj5nWzUT
         WEm6KrH4fvWKJ3C0V/w6NrLXEKnH5lrEAUN+GwPLDUMNRSBOXYfWSSTG+bk+oGRlCfaj
         t4A1JVyNw1J/9pUkYT5lC68n0bO0MJkCFAJ30LDoSm93qEAWyXac7y8fZH4arvK+zPqg
         jVtQ==
X-Forwarded-Encrypted: i=1; AL+hErF+sqHCDB+Ur6Hu1Gp6F0WW5l41VqGA4yHaLcH7LNBqepsCWVxgtwxqRd5axXu7QZG5RMt7A5nPg40AF7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEd6CA3KrugKIweVZZdPwOWf4+7QSMCixySNSt1VGEtHTlq9qrF
	KzzoQVNVefXJNLbFXiZd1aSiG8YaRTM9E2Ex0KZDsqxK4Nbh2XC43OR2NNiAzFP/XfuwhGBpKWb
	emWW4D4s=
X-Gm-Gg: AZFdTZcDSg5lRtwQzT14QTshHZdsHYdXihMkjEodaPWA0RHQ4+QmN8vhZdhVBXrd0vZ
	ZLtbpy1miqwjMmURfVKgD0hlJO1z6MR6ImMtsmQ5VmcB2jxXmt1n+Ddeq4UE66UN5mJiQBCMMaf
	JfqOaJqE3eKuyagev/rtLvFGU01mk0syS7baXIO8J7TuOT/vGlqsuva++FZFQW3dZ+hZnGt8h9k
	QAqZxVeK8nHHWASHCD0aDpLJU4Dg3iZBUYVdro3YG6MTr6HamEzS5bTmMyUSprgxV1FpZgIeBFr
	PYn11rRv5HfA9nrQWy/BBYIH0rZINBfpQoPm/OnEIGSHZQZNVNCAZr+JGt0ytD3VWfF4r2F/eq6
	Sz54qVB87iVhBF2/ePG4eMk+Ch+EUwW082A3P6vSNJlF7Jju5st67n+urac9TaX53dB4gybN8xr
	pTmRq0IhT81HIqXCc65yFpTGz7/Sy09tNzv+8WWLP2L7cP20joEXK8ZzVG4P7kRC+lFi4pJ6SNf
	WboY2xTmOxPyWs62Ic/eI3AcABG26TqiAzybtOhEACqfj6BZQq4z0fgp8ajWg1clns08fmuXyGc
	5CEMBmQkGx6anHu3DDuQvvu6bZnGaXNH4kcmPxmmof1Mw3eOWzzTra/bHGs8wAYnf+pJrF/3wVn
	+lkRNSbR5vKO9FvLH0aReoc2llnRkQ23wwTU=
X-Received: by 2002:a17:902:fc86:b0:2f1:950d:f7d1 with SMTP id d9443c01a7336-2f548723c0fmr45656785ad.0.1797587642431;
        Fri, 18 Dec 2026 01:54:02 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5339e13e1sm55874775ad.25.2026.12.18.01.54.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:54:02 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Phillip Lougher <phillip@squashfs.org.uk>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH] squashfs: clamp readahead_expand() length to file size
Date: Fri, 18 Dec 2026 09:54:00 +0000
Message-ID: <20261218095400.4156554-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

Commit c9199de82bad ("squashfs: fix extending readahead beyond end of
file") capped max_pages passed to __readahead_batch(), but
squashfs_readahead() still passes the full block-aligned length
(len | mask) + 1 to readahead_expand().

Although read_pages() removes unconsumed past-EOF folios afterward via
filemap_remove_folio(), readahead_expand() still allocates up to
block_size - PAGE_SIZE bytes of folios past EOF (up to 63 4 KiB pages per
small file on a 256 KiB-block image), inserts them into mapping->i_pages,
and inflates ra->size and ra->async_size before read_pages() drops them.

Return early if start >= isize and clamp the length passed to
readahead_expand() to isize - start. Because readahead_expand() computes
DIV_ROUND_UP(new_len, PAGE_SIZE), a partial final page covering EOF is
still included. Reuse isize throughout squashfs_readahead().

Fixes: 8fc78b6fe24c ("squashfs: implement readahead")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Notes:
- Target tree: akpm/mm.git mm-nonmm-stable (base-commit below; sending
  as RFC for early review ahead of the v7.5 merge window). Independent
  of the separate SquashFS metadata cache Kconfig RFC.
- Runtime testing: this mm-nonmm-stable revision (using s64 expand_len)
  is compile-tested only so far. The equivalent size_t version on
  v7.4-rc7 was runtime-tested on an ARMv7 NPCM7xx board with a 256 KiB-
  block SquashFS rootfs: kprobed readahead_expand() after drop_caches=3
  during cold and warm sha256sum on files of size 0, 1255, 4309, 83468,
  and 555336 bytes, and observed new_len clamped to remaining file size
  (1255, 4309, 83468, and start=524288 new_len=31048 for the 555336-byte
  file) instead of 262144 bytes, with matching cold and warm SHA-256
  digests and no readahead_expand() call for the 0-byte file. That
  v7.4-rc7 version also booted cleanly in a subsequent validation image.
  Not exercised: exact 4096-byte or 4097-byte files, files >= 4 GiB, and
  the defensive start >= isize early return. An equivalent patch also
  ran on downstream Linux 5.15 with the upstream 5.19/6.0 squashfs
  readahead series backported.
- Build testing: compiled fs/squashfs/file.o on mm-nonmm-stable with
  ARCH=i386 W=1 KCFLAGS="-Werror" COMPILE_TEST=y under both CONFIG_PM=y
  and CONFIG_PM=n (0 warnings); the v7.4-rc7 version also cross-
  compiled/booted for ARMv7 (NPCM7xx) with 0 warnings in touched files.
  Not compiled for ARCH=x86_64 or ARCH=arm64.
- Tool-assisted preparation: Gemini assisted in porting the downstream
  change, resolving the mm-nonmm-stable s64 rebase, drafting the commit
  message, and running checkpatch.pl and the compile checks.

 fs/squashfs/file.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/fs/squashfs/file.c b/fs/squashfs/file.c
index f969d7b204d5..736267a3c699 100644
--- a/fs/squashfs/file.c
+++ b/fs/squashfs/file.c
@@ -603,10 +603,15 @@ static void squashfs_readahead(struct readahead_control *ractl)
 	unsigned int nr_pages = 0;
 	struct page **pages;
 	int i;
-	s64 file_end = i_size_read(inode) >> msblk->block_log;
+	loff_t isize = i_size_read(inode);
+	s64 file_end = isize >> msblk->block_log;
 	unsigned int max_pages = 1UL << shift;
+	s64 expand_len = (len | mask) + 1;
 
-	readahead_expand(ractl, start, (len | mask) + 1);
+	if (start >= isize)
+		return;
+	expand_len = min(expand_len, isize - start);
+	readahead_expand(ractl, start, expand_len);
 
 	pages = kmalloc_array(max_pages, sizeof(void *), GFP_KERNEL);
 	if (!pages)
@@ -619,7 +624,7 @@ static void squashfs_readahead(struct readahead_control *ractl)
 		struct page *last_page;
 
 		expected = start >> msblk->block_log == file_end ?
-			   (i_size_read(inode) & (msblk->block_size - 1)) :
+			   (isize & (msblk->block_size - 1)) :
 			    msblk->block_size;
 
 		max_pages = (expected + PAGE_SIZE - 1) >> PAGE_SHIFT;
@@ -628,7 +633,7 @@ static void squashfs_readahead(struct readahead_control *ractl)
 		if (!nr_pages)
 			break;
 
-		if (readahead_pos(ractl) >= i_size_read(inode))
+		if (readahead_pos(ractl) >= isize)
 			goto skip_pages;
 
 		if (start >> msblk->block_log == file_end &&

base-commit: a96e503e1ea8fb1f6cfce089fe1d4ea76dad4470
-- 
2.98.0.rc1.299.g237ac43ce3-goog

