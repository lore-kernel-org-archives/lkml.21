Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338328;
	b=x+/8Xk/HweR2PLuJ5zHiL/DPOwRXI11SrviIPxJ06tKrnJfAD2ZTlEaOUh2oJKL9s8Es
	 7iT+xcrpl2DPf3F+R/yXNxVgEoDp8ICJAvrP3V98PMsT1s5FRMif5fk96RANEWxF3+6vS
	 fZzPpymbAt5dkZu7gNlKXaJVIJGm1kz5q976mtAzrn0c1s3Lckck7kSFdDT1ecUsFdCvG
	 TI3mD2xNL8q9GDfLPW2BoWTqQuopFDRza0gA43EfNP3GdLP5fGiR8XFCmjbZJNuXSD2KS
	 2nC6UDesBDoOVjZDMEpbhUj/jL5zw5fTzpQ+ZwfAfsZQaSgl6SeqEAY7ZaHT2sU/F5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EyBnXjsA1IRbl+/CjFlE5s5ESRe1+dkvfK5pMAs2G38=;
	b=SDs/qTDV73PpqEqeB7QHuMG9y4692ZoYIz4O6gJvOtEks/RqIabVn0JEhp+MIkHWMz/r
	 zd/KnN32TkEJnwHmYFonw7nZsvY3nKAIyf3vIv643sFK3TqQhdX7eJcY4eKpimsPcFmr4
	 orUHwbJ6oQm3oHXP3TAivBRFSVpUDg6EJgfEdDmhzwpo+jmLbA8pbO12YFtmyEdwHoz15
	 +sG6wX/BUS7JMoihcic0YfVF3MZrtK3jtOacubtVLSSkvacK45xYsJ/cWflve0sEe/0FH
	 0jdHAgDKIZWvftl/x+fI3X66nHhvqv9Y6+MK4d2D0xXXgWSzZ2cubzol9NyRkci1zww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0gBeAqX;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D761606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 22:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D761606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c0gBeAqX
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55ade1de0b4so923521cf.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796338327; x=1796943127; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EyBnXjsA1IRbl+/CjFlE5s5ESRe1+dkvfK5pMAs2G38=;
        b=c0gBeAqX57zTNcPjPCm/68JpeRcPnqHgGAuF4EdKh07Dm3pZ5mOecpkgoamvevELKS
         JM3ud57KVtIHsuwRuHKmn7Ckb05eTcYa+WP7mnbH8JF8I832vm2NXeb/c+wl6yMZM0Xd
         3RymjL3aNWHRMWraB/YrlQWNqPHnQb3Ie3acfupNxR70jWW9bfhqHLdj1bs5fyvCVuhg
         pU+wvMyymW/EqmGFUQUaUvsIVBgfochkV2PIP1n4GhV2IqdqjaBZsI2Stym4DxxVX+JG
         08s8Z5G/gZFGOXQN9uGIZ4nnCYW3JTBPlFoaVuohhvJcLuMA1Lae/menY1RMAC550Fhk
         6x4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796338327; x=1796943127;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EyBnXjsA1IRbl+/CjFlE5s5ESRe1+dkvfK5pMAs2G38=;
        b=lm+RRIqhZ+oH4ewBbBzukzKgF6N/bOrjjkAweeTj7E3jJyMc7jpQkiD/wY7JG68zpk
         u9ajaJQ5xSFIK0o2E2yUQV481IM4xRUrQLBEvqoXxBg8Ip1hqGloORZ5hoRiOZWBKotM
         153a3cXyfLGm0X1gUaw79TaxnJs1dYQO/s0r0iOV+dYBtdzSRlBw5Pcg2CZwZ5e4yW49
         YbTVIRih7VDxXyCtbE+o3GorJ9qa33FBn/CfAtMlZH1O82hX9/Qlhgi/FfiRZPOrz4Yh
         U+DVsBl7KAtZfMj5tpERJP1ndNc7JfYdplMml3hUgTU8ZPfPjxVdaNIMgaIqAHrxJXz7
         JZrg==
X-Forwarded-Encrypted: i=1; AL+hErH+1h/jv0TkhCsnC31mXZ4c7KBTC9PlOZ1TtSrOQtibqKvMDqdlSUiL5vKGpnMnWQae/gddMnShyzM3FQc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MZvyctXD2itQTyPfaO4xmnZklgC7H0q+jxWCoJQzD9mpHmwJI
	McT/71XnBeCSlRlT2Flg1c/8sxmRrNQNmwieGyBc/B6aFYJQ/R5QcXiP
X-Gm-Gg: AZFdTZciAL58BpZkLoNReBJNuoFcwWB249i9ISs9ZD43hg/QPkReUB61A1Dy0xsfIsZ
	KU5bcBCMyXAsa54DeTNAijPqsxKD3HSrIFyU790bTqwUVkm3i20P4WjkhhkfFUOcVkMs88blc/S
	50cevqP3pto6s71a9domfVMNBsa1O2GMHGpKakVrCzD7xUEFX8ud6lR35Jyvwj+WVDW/mkX2/jF
	QTYWECC7DDBBjZtN9qExoIT3SCUK5IZYBRT9pASQoMp9VeQ4A/CkjF2YsJqZnHSLdkZ0Si19eYV
	Xq8e2ChBR7L3lX5yVRlpO/N3Ptr1RQhFDJD1PyX4/rXDJ+SKMTwlS0FdakrTN0FKAwAeDe+qCb3
	OnFIj5V2cgb7ioaw/FfoR9UYID2UKs7osC6JQt6n1ktSdYJRleitnHN4UHUEF4rjWPB/yy3neJ3
	yCgqIDrmAdHdIP45vBX81SmzvRTqmf0sED2tJkoLvuPbBaH5xj8kocag9K2mq6d4meD+ii+MlJq
	DBlr8+qMaInU5PoKMzVTcVlYpGPIpSRfJJBzBM7j5n2lHs9N2LkDQQmW73qqzumM/GyCnTftloW
	WxDgkkqaMf40rDD5tQqKw89ztWF/AO4RnmjIdaLw7zITOO0+VpqBoNIkw9JV336tmr0kIEZDoSY
	UCRcC1cLhZgyc9yqtanColPdWvXntygAjoozgvQ==
X-Received: by 2002:ac8:5cd2:0:b0:55d:846f:ca93 with SMTP id d75a77b69052e-55e38d7dc89mr1433951cf.54.1796338327399;
        Thu, 03 Dec 2026 14:52:07 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e36649c3csm3377701cf.14.2026.12.03.14.52.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 14:52:06 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>,
	"Darrick J. Wong" <djwong@kernel.org>,
	John Garry <john.garry@linux.dev>,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v2] xfs: don't reset max_atomic_write on a remount without the option
Date: Thu,  3 Dec 2026 14:52:01 -0800
Message-Id: <20261203225201.52120-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

xfs_fs_reconfigure() applies the max_atomic_write value of the remount
options whenever it differs from the mounted one, and without the
option that value is 0, the default.  So a remount that does not name
max_atomic_write resets the limit:

  # mount -o max_atomic_write=64k /dev/vda /mnt
  # findmnt -no OPTIONS /mnt
  rw,relatime,inode64,logbufs=8,logbsize=32k,noquota,max_atomic_write=64k
  # mount -o remount,noatime /dev/vda /mnt
  # findmnt -no OPTIONS /mnt
  rw,noatime,inode64,logbufs=8,logbsize=32k,noquota

Start the options of a remount from the value in use, in one block
with the inode32 setting.  A remount with max_atomic_write=0 still goes
back to the default.

Fixes: 4528b9052731 ("xfs: allow sysadmins to specify a maximum atomic write limit at mount time")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
v2: one FS_CONTEXT_FOR_RECONFIGURE block for both inherited options, as suggested by Christoph Hellwig.
v1: https://lore.kernel.org/r/20261202210828.24694-1-evanfengff@gmail.com

Applies on top of the inode32 remount patch, https://lore.kernel.org/r/20261130001917.56901-1-evanfengff@gmail.com . Tested in QEMU with mount(2), mount(8) and fspick()/fsconfig(). fstests -g quick plus 178 remount tests give the same result lists as with v1 (XFS_DEBUG, xfsprogs 6.1.0).
Found and written with the help of an AI coding assistant.

 fs/xfs/xfs_super.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/fs/xfs/xfs_super.c b/fs/xfs/xfs_super.c
index bdab50bce3c9..808be1bafe3e 100644
--- a/fs/xfs/xfs_super.c
+++ b/fs/xfs/xfs_super.c
@@ -2319,10 +2319,13 @@ xfs_init_fs_context(
 	mp->m_allocsize_log = 16; /* 64k */
 	mp->m_read_bounce = XFS_READ_BOUNCE_LAZY;
 
-	/* A remount without inode32 or inode64 keeps what is in use. */
-	if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE &&
-	    xfs_has_small_inums(XFS_M(fc->root->d_sb)))
-		mp->m_features |= XFS_FEAT_SMALL_INUMS;
+	if (fc->purpose == FS_CONTEXT_FOR_RECONFIGURE) {
+		struct xfs_mount	*cur = XFS_M(fc->root->d_sb);
+
+		if (xfs_has_small_inums(cur))
+			mp->m_features |= XFS_FEAT_SMALL_INUMS;
+		mp->m_awu_max_bytes = cur->m_awu_max_bytes;
+	}
 
 	xfs_hooks_init(&mp->m_dir_update_hooks);
 

base-commit: 822ba3a89c7896b26e4beb70e2ebffb881924dfe
prerequisite-patch-id: 93a7ebbeb52b34e90e778b08c274509b56e37733
-- 
2.39.3 (Apple Git-146)

