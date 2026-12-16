Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418340;
	b=FsbRarWpdONO1eGkmya57Xc0kod1Z1RM2/PR9n9mT8d5AWJXIIQj5Rp1zQ5cOEWr7trV
	 Tq1lxqohxMUQoj3FZ5epG8oR3Anq6MLFY6EpuKXEA5KcMjteKhUOETl84kF1P4VxdU5/z
	 o/9DUYI0lxjS6ZX4FIgXWT03niPl83dCpZV5E1DnuJxgmdoojUFNmoNvBC1bEHsvL+nWp
	 Vo7WhuLMP7h7sgzzvhQqunkAeCCwWvZhdO6l2X0xjzA0GXdYQnlFz8SQii4Rk+fKTtMol
	 ClDdnJI6+ZQDKNnmE8WW/kdf+bclwVhm7/U/lqRsZmZPAHvRXTzRIUuJnR21DIcLgxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oHTR06m/thu4M5C55sfCTUaDcUxmdcGFasRXjJeSARc=;
	b=vJ9iNSQqOR8r9m2nWT5i0rOfcumHoi+PJQY7qC6kH8U2OxSTlohqgFA97KUU602mlKwv
	 0O2LVu54LqoREpUEh9D/cnXKdzN0iJ8MPTQ1utFA+YzEL93ihA5WwOEgWZgGnbasM9pVu
	 Sb+3JMhKpyyYwpFb2k5gMoFcnNs+NZ1I/xdK6JpVjCmb6JrAkoSR9pCwbE2xIoqHACzhF
	 4eNyHu4pF8g+6MUN6mB1nsRFRqtGoYVnPZeg3vTdqF62hZN2l8rzjJcQI8c90IUScMWr0
	 r5Wu5NfQBsamzIW9ijwWaOT8Q+vb5zbcKtyAweMI8iYBhX5KRAdmI/yOrckU91/hkjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Cmsc7UyX;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11456606A681
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11456606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Cmsc7UyX
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so757264b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:52:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418339; x=1798023139; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oHTR06m/thu4M5C55sfCTUaDcUxmdcGFasRXjJeSARc=;
        b=Cmsc7UyXbRXspJ0IWnDLXdl5tfmk4O+OGgJA8+BFVH815VvIQ8n65sSk3ubZVp6OQK
         j2DqPQ3lLQbm2JaA0M83+zwgVRqPZxGre5S4gjHKO4y8Zjc7g/rDGGpqwRFPA/5986Il
         6kxSCLCeywDYNMfcVrCvcUHRsnsb2dx9iYZknPkNd5FdWgtLBLhNqH4HUedGHBKZsnJu
         P2e3RW5pcs2tTtCW/5EDOAPShfG/BsR17QoltDArse9qk7UkCb6kri4UEhL10WtfQ4+0
         tRGXMGXRb31j4vIay6IsQAjFoL92tfXeA+RSZf8PbQPHXf/UBp00LJAWfmec/DUkjVkl
         0aig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418339; x=1798023139;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oHTR06m/thu4M5C55sfCTUaDcUxmdcGFasRXjJeSARc=;
        b=feWkSrr7XqGUnU2LCT7rIUdg+2AyuR++wKrI0gZvdzoIXL5n26dvEc0xSvZKQEAdKo
         XLZflm3l8Kyhmq5abL84vUDElMAvQ0eAm69GFWan+Edp9u/XO0sEVSO7vYuhnTAwIUrV
         f6JzfkVLut1OlgZ7K6AciMvD4QnbkYZomUj8+P5+AOVkLe7h8ZGG5UK0XqE73LiwdM/O
         YGaPXm1yjXrZFxG1ckPZT0s6YaM8yakj+Ed54dWXZO+lzhUF1o4b8vaSZnxCl3sNTdPJ
         fyGNd8oIL06Snbg1RdeuBAFQKF2tjl77IXY6QMRwmALQ/GDFD3S/IuIJ5C1bgEg4gj6g
         zV2A==
X-Forwarded-Encrypted: i=1; AL+hErGvmWzCeNr8ivUDV+UoE4/FIGDk24ttwrhAjbk7yPF9+f5csmTFCoyTl0R6CvKxn59p+16Tt7jylxEICt4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUVqV/fjbdOFG1cLWqnkGGjHCsojpBGvDMlDGz6+IMVTs+RhrE
	ZN0MpAZOQ/YMchwr20hBXyoDl5LBitpe2mgiloeZ4oGhO1yPn2LTe6AruG+4CGnRZUY=
X-Gm-Gg: AZFdTZcqDsFn6P7n4tZf3knV6MzcYmm3kS5q0VoQGkFJmw4DqXpg6PPy4E/djPuZVQi
	Wu2TF+1lXs99YV6ZhCxsiYAyjgqrIBhWweJ+dxyKi4g8kORKcrWTISvANqGXNlzcXSbfWq466Xs
	h5J0gW2Nl4r6IxAirH3xP2ipa5mdoFIKxLEX3EyzpLAwn4yPXyzJcLYku+xOMP+ZqLZN9lupgaI
	J22b564vjxTgHxeuvdTogd/y7fLtuxWIX/mo8y5/Sv5tRCJephcLaiPJ11gfU4sqKIMeIWNBVxb
	nW5IyjGO/dsPqZmXvuB88/nQho97fJWbmTdN5fj/5DINzAJalTED7jf8DLwepADPy+3Sr+L+PJW
	oMDz/wqqW15HO5ZvWlYJv3VWhqU8I5FDWoZgFJYRu5afuukZb6Mda3e8cZYKlpXdPdcQUn8fcl4
	npdLs8BgntiV/pe/AokE9ixcNQoy23Qi2vVqTE1FuK6lM5FzCdRMGnLa3RmyI3rJ3VKAxcfUtRC
	p4tJN2PI4AoK9qilrFTitr/7kosCIrQ4tAmvvI1sr7v4OE4sl+t274mYhzn9yytu30PpIPFPrf8
	68ULK6V87lvwCiy2rSQwU1K+jxAd1WLutK3OFYOHK79MVqK/7OmbXpaup8UqA25AanEEyxYfIy9
	AK6Jkw/V+PE7KAXs=
X-Received: by 2002:a17:90b:51:b0:3b3:fd13:683d with SMTP id 98e67ed59e1d1-3b946061b1amr1952156a91.55.1797418339199;
        Wed, 16 Dec 2026 02:52:19 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:52:18 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Jan Kara <jack@suse.cz>,
	David Howells <dhowells@redhat.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Carlos Maiolino <cem@kernel.org>,
	Dave Chinner <david@fromorbit.com>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/5] xfs: report the project ID and PROJINHERIT in statx()
Date: Wed, 16 Dec 2026 03:47:35 -0700
Message-ID: <20261216105146.1375614-4-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216105146.1375614-1-adilger@dilger.ca>
References: <20261216105146.1375614-1-adilger@dilger.ca>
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

Return the inode project ID for STATX_PROJID, and report the
XFS_DIFLAG_PROJINHERIT inode flag as STATX_ATTR_PROJINHERIT.

All XFS inodes have a project ID, so STATX_PROJID is always returned
when it is requested.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/xfs/xfs_iops.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/xfs_iops.c b/fs/xfs/xfs_iops.c
index d307ec97fa..aef1e9bb24 100644
--- a/fs/xfs/xfs_iops.c
+++ b/fs/xfs/xfs_iops.c
@@ -734,6 +734,11 @@ xfs_vn_getattr(
 		}
 	}
 
+	if (request_mask & STATX_PROJID) {
+		stat->result_mask |= STATX_PROJID;
+		stat->projid = make_kprojid(&init_user_ns, ip->i_projid);
+	}
+
 	/*
 	 * Note: If you add another clause to set an attribute flag, please
 	 * update attributes_mask below.
@@ -744,10 +749,13 @@ xfs_vn_getattr(
 		stat->attributes |= STATX_ATTR_APPEND;
 	if (ip->i_diflags & XFS_DIFLAG_NODUMP)
 		stat->attributes |= STATX_ATTR_NODUMP;
+	if (ip->i_diflags & XFS_DIFLAG_PROJINHERIT)
+		stat->attributes |= STATX_ATTR_PROJINHERIT;
 
 	stat->attributes_mask |= (STATX_ATTR_IMMUTABLE |
 				  STATX_ATTR_APPEND |
-				  STATX_ATTR_NODUMP);
+				  STATX_ATTR_NODUMP |
+				  STATX_ATTR_PROJINHERIT);
 
 	switch (inode->i_mode & S_IFMT) {
 	case S_IFBLK:
-- 
2.43.0

