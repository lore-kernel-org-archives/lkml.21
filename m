Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589003;
	b=n0UcpTKuNkPU0X32TRHXmdaAbMJ5Ljm74uRm+ZB4HbZT8sVjfS2YIBFYV/o74DffY8eB
	 Mrv/J+RZKg9wrmWj69ObfrZMeQqavrg+PgNsYa00qIgzCnT1kMm5XMeeE7AkRTpvC+3Md
	 UHW5G+RmiKn9L6N57DbLjVvYeTVS3kM2kcjvbsw6B9KBMxVeUxQ9LBXH4CX3MRuhGO6E7
	 1jJiLp4BAc4T0oiSDKgt5anH9Yl7tpePI1bEjH8A8NqYxRwFJ18IEVbkNoWB2FTGYNPjU
	 hgtqkSFEFLR4Gq/l13mpflFQpg0jlpoXR+hMGyEAUF/JcDscN/kc2Yrjp4err86DVwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ie8UncrtSSkceAWtJjwsMLPeE88qsfGLzuhbyI+vtuo=;
	b=2gfHai9S+QuJ4aN2mcyj+QL5fJIsMZUsXTQGTPcL23Dh0CBFNSGW6kq7cDb3hbFQIkBL
	 3Rare7B8yyZO+VNJcVnVFEeLIEKoIpAeZMiaAeCzEnrHZeJVeXykhM7A20y8uKb3B3rcH
	 PscoRsQytt/xxUMA7kesBvZ97WR6w+6g8ctg5I82DbM+BLSEbsAmeF2Y6KvqNH6DhtXML
	 tvSZSIRFreLdYK7D3lLUEF6s6NQQ+1alO3HN//pTm5/73o3Ra40+/FIv8RMU96v7OOG3Z
	 3wkFM59+3yHD2vPkQnLCTOr4qve2rDCwN32oCjOB8whKSPbWopgwr3XfVu854NtQZ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LQUHYggo;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F8D5606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F8D5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LQUHYggo
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce3dcc8d9f3so68005a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589002; x=1798193802; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ie8UncrtSSkceAWtJjwsMLPeE88qsfGLzuhbyI+vtuo=;
        b=LQUHYggoCuGuqDMczpSm/pAXQnZVkdSFOh9qJTTs5UTrbEdQY+4YkTBFA1qpzokyEI
         UJrRFxa2fyOmAE8O3XkbyPmSZX4PTEEFY2UTggRD+mpXRxfn4hsOs4RX/1nNMX+ErEsK
         Q115iAi7lIh0EvrwtEQxENTfdOVk5z341RX5pQz0YWTvFCy8x5JwP0GbLhejSAqhfH0g
         81TkQTDHhNPrJUWwc3tr2G1nsGliAXMujGeXzWZYbI+PuXqvQiV0nIGffq8YMkBiCKiZ
         AUZMxovCGDm6sCgv4NjtclCSTrDHbBGS2lnTBp2C71QAN0Sfk6uTVoQRbs3Jx2D3ybiR
         nd2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589002; x=1798193802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ie8UncrtSSkceAWtJjwsMLPeE88qsfGLzuhbyI+vtuo=;
        b=r69M92EolerlokwZ7btRrjpm1I4xWrMfpOr5Ol1D7xNiJl0IcgqD47dSvfcFGDOGfK
         /eLNYMxIB4jepktHfcyDrGulZ9reH/TjbwKZRJsc16Do2t+G4psbThJ0Bt3I+1p9lvL6
         6XUm34h81KK7wOMCOtxe4bqC2Tp2p+lTMB2LM9ViNndpMI22HDvISS3HccaOLHsjCXiM
         ywA7hVfHa6HZQ3meguMwdiXn4CoFuzbxp3ox2MBWe4aqMRRSRqOKZJy76mf0n2A8cafS
         4HYYznKVYbjOL2kZi930IjoMW+4wfczW77fE6PYK+Kpkhb/N+EhW43Bp01+9AMiREczs
         E+0A==
X-Forwarded-Encrypted: i=1; AL+hErFc5GK7ysYpGm6Z+izvDSQD72vO5FJf/cukQfgn1IEQ6aotuCP4IUVcnodMIw6KCKC9/elJDmmDg6KeWjg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdy7tS2qZ3/KzWfjkjg89zdcFCOskU0rqOEU3NjadgK2rwEroY
	7G5290D1urcMn2Vc9XYN1XmAjgiE9cuwaWj0Jcu6+SdJEDoKrln21Dlx
X-Gm-Gg: AZFdTZcTceaFM3GcCoqgFLiD+j3BWorQkJ/0CL53sDGFIVo7GOKlVPjeR5n+P5GXAzh
	nElpchF0bJrGP5epFFo3Rz2zrmu3DOkf2irhLvMDYrTeZbNwRjQHeK6NSUDfKtz4AneufUqNPhs
	ofXmqDIXZiFU+dc7uPNNzOUG8zr9dqoF3SijK2le/bwp4j6lpg//NaUidzgg5p/jEMt2y23HwDb
	cqsG6nvH0nZZS1ebMtk0VmWpjp2RTvaf1t9lJqGL/J6Gpb1Ve6LXuKTReSOYkYsjb9yqK5fvOk8
	8ZKYsRCEk1S0rOrk6lLWFzlKkfnbVAp211RBJodda4oM5Hih2HnhTFeSJqfaw+aMmBV8fA/3ckJ
	LYRsCCPfGY49nEsL+3NkbAZwKNDl7EWoRukT7oyGhog3l8Zhllf9SGyFlm8Uap6cZETHa6TrmeA
	GBiBhX8vSzGTw+OtnkPIUZLROKG7gPwzccGGNNMOkLXGFFPrOlEmNO9muSQ/HHPKMJ38NcUNmEV
	fmTG/UORYsuo/QFcdCHicx9XcS39Nbv8S4sklpDdLd1yVkQVm9Y5rth4Sj1mFegSIN0BLary9XJ
	HStjuU19eSdbEb9n7BjVv3rtowdPRB4HA6Hzl5/xyVTOTyf2QkUweEtm5wcQnorRugDck7YG1DY
	5TqUPeZEPkqdCHgt/7GNtHYioAPci9rlMxPRh
X-Received: by 2002:a17:90b:1802:b0:3b0:9a3e:bf8b with SMTP id 98e67ed59e1d1-3b97013b327mr6645105a91.6.1797589001586;
        Fri, 18 Dec 2026 02:16:41 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:41 -0800 (PST)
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
Subject: [PATCH 08/11] jfs: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:59 +0800
Message-ID: <20261218101202.241119-9-zwwe1f@gmail.com>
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

jfs does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Add a ->getattr for regular files that reports the
alignment that needs with generic_fill_statx_dioalign(): the logical
block size of the device, for memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/jfs/file.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/jfs/file.c b/fs/jfs/file.c
index 2f5bb79c0591..23628e5aee38 100644
--- a/fs/jfs/file.c
+++ b/fs/jfs/file.c
@@ -131,9 +131,21 @@ int jfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	return rc;
 }
 
+static int jfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
+		       struct kstat *stat, u32 request_mask,
+		       unsigned int query_flags)
+{
+	struct inode *inode = d_inode(path->dentry);
+
+	generic_fillattr(idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
+	return 0;
+}
+
 const struct inode_operations jfs_file_inode_operations = {
 	.listxattr	= jfs_listxattr,
 	.setattr	= jfs_setattr,
+	.getattr	= jfs_getattr,
 	.fileattr_get	= jfs_fileattr_get,
 	.fileattr_set	= jfs_fileattr_set,
 #ifdef CONFIG_JFS_POSIX_ACL
-- 
2.53.0

