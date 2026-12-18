Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589009;
	b=UJswrU7tp5LCCf7VXhdm+eNNmPC6YtzNRvsJTuTjEQ/wHOX0GNbDvvUDjiCdTZLOujJZ
	 5Mkb8zwgE5Z4kCW8z4LOTyJp1nl/xldta8a4h0R3GRRzOXNErABZ10/yvxK7v7eeGFgj7
	 UC06Zai5ECSGf0RImk5RmJOLeMlFa8Y2oqV7SjuGTpBfbZBxizYR/6Q9P1Pfq2kwplhz/
	 U4RsPM+4UAFCB8fz/YfaT3tBk1Hof4TEAhN7crwsMQyjfQrpfvAtxU1dmcsrb0r2qtwcj
	 8yPFYA8bYxME/TsjU355AakcrUrKvJ7BNL/mxy49Gi96xw0qCAL1PEsDfmoFtx7Lzvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PSdvValAcH3ZgQQe7uQWSBCGVUA72dk4zn/bf/sXspI=;
	b=Tjz5enDRyGDt2JlSUNPncUqhMae/nIwws/yXFt83m4gTr7iGQIuMhcOCQQE+68B42Ftm
	 LFAlAN0UOQIGEoRRZpZSqLT4+yibvkp5x7eS64GgN6Y0gnlMje9kLqhabX8pOGjIuAO+Z
	 0wcbWy27BhjzIrlakNiKWWW+GgO+CcLWaVzm2Fd9rpo6eUDS4Lx+2ma57t9agscUXUDBN
	 v3ULbaJrdcy0EHFQswR8sCq6OY496k/EfVkozq2uTep+Kd/QYSQRd7iSCw4HG3Z02AEAV
	 J9q4w+v1TzacqA9On9YxiwiOBIVAdaioQD9TVQLIhclhGKYSCmqjhf5RqjgCiRfm7Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CDQ25/xR";
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1101606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1101606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDQ25/xR
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f09190e85fso1296445ad.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589008; x=1798193808; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PSdvValAcH3ZgQQe7uQWSBCGVUA72dk4zn/bf/sXspI=;
        b=CDQ25/xR6tZo2ad8qyd8VFnkx3rRiuvCL4vbAF/Jm9zEU1M6Ii0aAE3C79aVZdUXj9
         9qL/KjnntRe7+Ktm0ktQn7lhtKgU9x2CqyLJ7PoBSQUJat6wAIPE5myqFAdy9ba/+zcl
         smJ6zAUPTAQzz+hwB9lbjfykhv8RSQ8K0GUOLnBmzpoaE2LYN0nT8buFBp3HTRgk02Xb
         TPzBubcFmDV4smZxJiqhIlerefy72XYtFIQsG8JZaXQeUxN/5nKLvN3zBcQlfBR2D5j5
         XwalzCNT/rhToTYVqzBP3TUvpDjv3N2Q1jKzgUCQMmI9oFsQGpnw2reJXiN4rZi4WOZ0
         wCkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589008; x=1798193808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PSdvValAcH3ZgQQe7uQWSBCGVUA72dk4zn/bf/sXspI=;
        b=N8zeDa2CfUHW+MpUtsSwCU8HWpq7w92Zxq8lCUmu8r7HyWIP0g3B80vnAizt+VAMpf
         jrhr9S4615gBWpWLkB+XHZnF1lbLuz0hE9CWangZlTiRLXFWttigDgDqDps0iDCcMqm4
         QXw1k6c1VpjHE+KgQXES7Y6CpDvivhQ141mpdNi1B61k7j/6g+8d2ifdgNr31tt73wlG
         W47m+lBcdYN/AHSwC0iQBbItJkT23FGZUEKVQEoAVZ4+7wbbPDRvc+oVsd1c2AG7/kY4
         X7x0z64qRjE+PJZwXbUM9Xq2+GhAim9pzczO7MuQ+x9H1pAC5TvKxh9Lo2xwopghCvR6
         9l+Q==
X-Forwarded-Encrypted: i=1; AL+hErHGq8X49PJboD8Kwspzd8ii5WY6vOGTWD5xxODCKQhhH9Wcgxv/TSH/KRzXZL2apu+8XRKaMGyqHdTr18I=@vger.kernel.org
X-Gm-Message-State: AB4q+uG688DCM97WHFwWNKqQcy97cxL5ZGyP1orW1WUYVHiFnjvwBSWm
	Y8D0wUinaRXAKLMFuM4QhXqmbpmPIsBD2DTWl3vhG2B4xAt7xOEafNMR
X-Gm-Gg: AZFdTZe29DLZmyndb//YpHyNA9eyLAdoSJKBqqeNI0GcDZ8kOxwyyMy4aUAdlKwevLy
	p/EQg6+5gTdVnFB97rEDiaS/Ehl9vb77kkMphFNjrPyIB+JRWzUhCv2atyXPFQePellQoG0RIOw
	K74nVTrQ0OC6Kve+S4u4lrFgbvA1BzP4O1vrGCJmXOQLEpnTFkbSvnznbBAxkcalKGHa0/LnFov
	cvRuSOsHD7SH5+4B2RH2unM3yXT2GvUnOTUlCV/vnegI9fSs5Zh8LYlTHNq75VpWjA/GQzMRZjL
	6aNHVPA/LJukbvG5za1cA47/BVfsS8IZchKoCV6vx5Fcnz/MY2fRdFcR36wor9nBU9YAdVAMKRg
	5tYYvmqLrYQKr8Li+w6vMpyMsmVgd5SpZCI36nYTsPmIFfQQr+oYbVGncb0ZKraacGaG4nRHD1i
	BNnhjyAdqRwir9RkmBMxuxXas8fzAdhiAgBc+XxRCr3F6Gd0QBn9+ZlXbPDYaHDDF40h8FvjMpK
	ecBnHzt5wwAZP27kSNiNtQ6DKIDFjR0pcR2xgNiyj8kIRcYmCqfLPDhqzhdza5FH6584vSTl2oN
	gauWO+FFN74P0N7BmOimPqcE0FU32LL5OHTNKhdiPqWSfP2td1l9dX6OO9+xIaKYtcn9g+w4En2
	PN4MA4URNkofILTnc8PLjgRAiWyWfPMBh+nrayIM=
X-Received: by 2002:a17:90b:2d8e:b0:3ab:a188:b898 with SMTP id 98e67ed59e1d1-3b96f5b7220mr6649371a91.2.1797589008261;
        Fri, 18 Dec 2026 02:16:48 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:47 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>
Cc: Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 09/11] nilfs2: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:12:00 +0800
Message-ID: <20261218101202.241119-10-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218101202.241119-1-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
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

nilfs2 does direct reads with iomap to the block device it is mounted
on, and turns direct writes into buffered writes.  Add a ->getattr for
regular files that reports the alignment of the reads with
generic_fill_statx_dioalign(): the DMA alignment of the device for
memory, and its logical block size for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/nilfs2/file.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/nilfs2/file.c b/fs/nilfs2/file.c
index d1bf52b00349..9baad1b8654f 100644
--- a/fs/nilfs2/file.c
+++ b/fs/nilfs2/file.c
@@ -190,8 +190,20 @@ const struct file_operations nilfs_file_operations = {
 	.setlease	= generic_setlease,
 };
 
+static int nilfs_getattr(const struct mnt_idmap *idmap,
+			 const struct path *path, struct kstat *stat,
+			 u32 request_mask, unsigned int query_flags)
+{
+	struct inode *inode = d_inode(path->dentry);
+
+	generic_fillattr(idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
+	return 0;
+}
+
 const struct inode_operations nilfs_file_inode_operations = {
 	.setattr	= nilfs_setattr,
+	.getattr	= nilfs_getattr,
 	.permission     = nilfs_permission,
 	.fiemap		= nilfs_fiemap,
 	.fileattr_get	= nilfs_fileattr_get,
-- 
2.53.0

