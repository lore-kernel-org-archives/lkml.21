Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797114202;
	b=s7V7ZAnPn5pexw0wFytRbhfO9accZ7y6i8apyCRbJ5aTX57GSdCOMCf9WkqSCyxDJIjf
	 uZjVO8optFPn8lAZ7q3Ds176/MwHl/coD4sSEgctU3ce5PnS5BkOyIQPkg9TT1J1Z6fQq
	 dfbNnrQ3ApbSU2LX6cq8I+1HDWFCM/JC027UdyNWGdOAQd1ZE9/K90+gVR0s64FT3drN6
	 8YTNjIoItvXL/JD1GkzFhGf5IbmiJ91eyam+gxR4jXuR7vxFeYo1eOKzQQTexqnLJhyzk
	 zwoW/Kf04AiKHKLEWipOsrrr2RkKr7THQnq/o2xZGbmXwB6cUdPZB1Ok5+XJD6vPX0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797114202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1sgPEeTx+yjDKn8QGZYK0jCHwPTLSVDw7P26bu+480U=;
	b=sZNJIPVXdRpHm1RJfHV7Cd8k7bTOXkBbDprkjM7nx9gEiLnJ2ys1SzHv9lWq6vgb7EVC
	 /bShOVCZTsoMlzvb9kd7Hq3D1p4ydeLocKcbpl186V6o4xdFWCOkSI+3BU/rK5l4k//cx
	 skJWtBL6wL4fbFhYWRlqGosq+6wUpbvNPVS/kQZjLJ35gKop6gXD3AEY5TujdZcKUU4tH
	 NjFTlUux+OFDbmFnn8oD2HvMzAIOCwG4Hbwfms65DVdLWMECtyx24GQm+AUUydHYZ0MGU
	 2SsIHChx/4mmCEY2PTaJc7jh2J8DsXF5vyxFbQnNsURvWR5qJszjAWtNDqNCX4niapQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdWl0hra;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3188606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3188606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdWl0hra
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-923f3cc84f5so7306396d6.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797114201; x=1797719001; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1sgPEeTx+yjDKn8QGZYK0jCHwPTLSVDw7P26bu+480U=;
        b=TdWl0hraQ9yz3zx3wXFY5+I0FEMNs54+Dqy0rfSYMJ9KqxL9xCLO1zImacca3iP1K2
         xjT96EWNmd7hVorxa4l1evMFVZB6ZrrVYsmd6/Cxx1GHIa5Oef14inPfun8zegKQykkL
         gwgJboJvxiJebKr1kneCNRLEwuIqtDsBjVsRSMeUSPyfSOiKQXcnCFkYShnCObJkQt7K
         vziOVjJ6VuGO2AV350LqzSzUewOf2GtBeDhm4X1SqO9nohL8p6faHZq/JtHm14Hf/aED
         30V4YyuLNfKenWpRP26cqjxhjeFaEdCUUotm7BbSjX37Oj3D0dTOkcN450uwbbeutzKm
         lE+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797114201; x=1797719001;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1sgPEeTx+yjDKn8QGZYK0jCHwPTLSVDw7P26bu+480U=;
        b=Dax4FFAegFkLtmNM3uQQLn+2N2rBr3j49DaDQDIfGBXuwI5ZNMH+b0bN9ZnN43l1i7
         xmdcUu/LUrgH5f1Sh77sExYihbvZNHIQlHAICiAwefk2KGLg3rJRt8/PfZb4vzkvwqKO
         58Gz/faprKsaGM8DIIXPXIQFFLKHslwq7HbDsZuZODpmOFBj99IooOCoFpO8TMaAnmtl
         5d/ppGOoSiPGVOSqxqDecli9X6hMmHjfQ38BwFqzaNE+JcRWI9X3GmgN8VhLQE9VeJFC
         ix3+xF/3pn0mIPvDy4H000rqGj5vsus5I+Yl61hZE1ChHuP+lgA1U8nH8WR9FYCIj5IW
         jeow==
X-Gm-Message-State: APuU4Z+03Wt9yIcpEApRgBkWnsJph5l28oN4Qrvjec9ZjqrDR5t4k9IP
	7jUErSmqDOCOIRqbw93/0KZrAizzaMBSwzJ3SdHljkhEASamYAxbiPqw
X-Gm-Gg: AZFdTZcxcGBa0/mIG2CZLwbofjKt3AlIMCNY3hz0nwIqP4fDaLgPS4OU7HKQt31pgXp
	S3u1Q4gJrsXVqlz+5o2iy71Cdq2ujkJid+bpgWqLLs+NrVzJmn42GwCPPZ5nHAi/MjnX3wBQK4S
	uXC0pX58N9u7qSGv8wLod5gD2ZPtgLN6PPUH09vc856DxPBcXiMJM1POQlJf3aM0d9BpZ7ajmy7
	FtsgjOajT4MuMbsN+FmF95hczKZFrMAZb/UG7X8EspPGhmd8klW0gwgNjrxWlgKT2VnpfizNSMG
	0LxfEEX/Bx5/tSZLKej0ewBpDQzXybFyE1FNU5qCW+jZLw2VdM3dE41e+DDBgi7jJVqNUeJd8Yt
	pVJzepFIO9NzPnVzOBrBYJX7DEudVBeX4IEVuq3zHHNyLg2BKqNqE3bKHN9aP6QHGl8AEQCDaMm
	fjLe3Hyr1MO97hTgA5c+uiIMo9YZFIm5y5OmFD7EhLuXbv/q2BVe8k8+X05kzLEfObTLiHs+dw2
	+tZNry4irQiusYjwDQB5Xp+RW+OXvf1AWsTb110zpRwUcsgecnGVIgHdk9cc/x0IWoEVWedWirA
	ki76MUuP4sHNbL+sFYa/m0U7LJ8Id4Q1Wpqn7pbzOXiQ00bkvSGjh/1r
X-Received: by 2002:a05:620a:1a21:b0:949:8bd1:15d with SMTP id af79cd13be357-94b0037ecbcmr397534385a.26.1797114201010;
        Sat, 12 Dec 2026 14:23:21 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id af79cd13be357-94c2e4c00b6sm3672185a.28.2026.12.12.14.23.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 14:23:20 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Konstantin Komarov" <almaz.alexandrovich@paragon-software.com>,
 <ntfs3@lists.linux.dev>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH 2/2] fs/ntfs3: reject shared write faults on compressed files in page_mkwrite
Date: Sat, 12 Dec 2026 17:02:33 -0500
Message-ID: <20261212220233.775546726d9332b0@gmail.com>
In-Reply-To: <20261212220135.fadc1909921cf95e@gmail.com>
References: <20261212220135.fadc1909921cf95e@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ntfs_file_mmap_prepare() rejects direct PROT_WRITE mappings of compressed
files with -EOPNOTSUPP, but a MAP_SHARED PROT_READ mapping on an O_RDWR
descriptor (or one mapped before setting FILE_ATTRIBUTE_COMPRESSED on an
empty file) keeps VMA_MAYWRITE_BIT, allowing mprotect(PROT_WRITE) to dirty
compressed folios and corrupt the file on writeback.  Reject compressed
files in ntfs_page_mkwrite() (re-checked under mapping->invalidate_lock)
with VM_FAULT_SIGBUS and -EOPNOTSUPP in ntfs_mkwrite_prepare(), leaving
VMA_MAYWRITE_BIT intact for mmap_validate().

Fixes: 099ef9ab9203 ("fs/ntfs3: implement iomap-based file operations")
Cc: stable@vger.kernel.org
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
Alternative to Abdifatah Suruur's patch flagged by syzbot CI:
<20261118132710.29751-1-suruurism@gmail.com>
Tested on compressed 512 B/4 KiB volumes with KASAN+lockdep (W=1 clean).
A minimal reproducer is available privately to maintainers on request.
 fs/ntfs3/file.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index 1eea63c77..55f2c9ca4 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -393,6 +393,9 @@ static int ntfs_mkwrite_prepare(struct file *file, struct ntfs_inode *ni,
 {
 	int err;
 
+	if (unlikely(is_compressed(ni)))
+		return -EOPNOTSUPP;
+
 	if (!is_resident(ni) && is_sparsed(ni)) {
 		struct ntfs_sb_info *sbi = ni->mi.sbi;
 		CLST vcn = pos >> sbi->cluster_bits;
@@ -426,13 +429,18 @@ static vm_fault_t ntfs_page_mkwrite(struct vm_fault *vmf)
 	bool excl = false;
 	int err;
 
-	if (unlikely(is_bad_ni(ni) || ntfs3_forced_shutdown(inode->i_sb)))
+	if (unlikely(is_bad_ni(ni) || ntfs3_forced_shutdown(inode->i_sb) ||
+		     is_compressed(ni)))
 		return VM_FAULT_SIGBUS;
 
 	sb_start_pagefault(inode->i_sb);
 	file_update_time(file);
 
 	filemap_invalidate_lock_shared(mapping);
+	if (unlikely(is_compressed(ni))) {
+		ret = VM_FAULT_SIGBUS;
+		goto out;
+	}
 	isize = i_size_read(inode);
 	pos = round_down((loff_t)vmf->pgoff << PAGE_SHIFT, folio_size(folio));
 	if (pos < isize) {
-- 
2.53.0
