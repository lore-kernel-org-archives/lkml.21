Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171033;
	b=JxGxaVU5EXE3UUu9ZOczV6pktFkSKFwwvLNTuaRnoYDJAR1H1PRSXMrHZC+FIeJ2IyUt
	 yHOAm+ZZSOPucOYBIa3SqSn3eI4A9jeKbrmgJQcMAwzJ3SpHMoYC1ruRHppWj5qKiHS08
	 LctWz1i6KNEDfuQmz9AnJjKh6LM49Lds+ktG9QiKJK/qD6UxOZhWSicxO+OfTf4E9y35b
	 3TFs1+JZdKiA6kpTKX2neuEtsIrVvq1jvqS9XvS/eIyhB03K7mDPs9uwnsrmCZNRtHAsX
	 +VBk8wGPVjPsrcMUj4Mcs8MVRpdLIhNSMq4WflpTj5cAYCXHzBOIh2NANjaL29f3UTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lqt86qvr4gHSPmFQSS3snc3HxAI2x7KZUX8um99OfvY=;
	b=1ngMwoJBt+3S0EMRJAbs8NNJZZyS2cNe83s8RdKSPCD/LFADaPCHU7nUrfyZeL2wf02v
	 a307w6mmvO10ZLlpKLbNbBa1e5bNPy51sJ9dQEavvT2UQ1Ql0lIXd5R3NJF/uNY/49GU9
	 AqLRLOtMDQtXalemHGIYx7hJ7/PN1eGfRT9kjvIKCCct3+h2/zy7HDpmburIJuE2Ix5Qp
	 HGkm5ZhWJ7lUG+RvRRZYF0HUD9K4etn8i3m+eW/qzx7Udoczs6OUN6AEXVDiA3DGTQD+t
	 BUcbrN3pCP8Dd0UhPBkXuNp2Tr9Jrj8u8DIR/GzcTclxo3rHSMyERCmzm/xUO+5Nj9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prSTHvz1;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26275606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26275606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prSTHvz1
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-92123f02faeso131862616d6.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:23:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796171032; x=1796775832; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lqt86qvr4gHSPmFQSS3snc3HxAI2x7KZUX8um99OfvY=;
        b=prSTHvz1i5XaeJdXcXb/bITWrtN+nrhCB77CVQV3HM+Gv+IvseNTFmpDpjJw0PfCVr
         TeyjU5sDNBW8RTHDb3MryZ6MNmzDZbjnHvrSDoWBrNOTeZ8j9HEPZ9rdhe+hn3gHIQHa
         /KpuVN0Nx69JpIYFKqSCC1pKkh+KTtYwPBzH/aK/uYE8TMt/Xm3XH6aIbGgr9Op6xFcl
         jckbFGu8mbgRhZoq8AOZW6d6Op3FIglsD4a5yUHIXw6DsZshy4BkoxET/GrRDEUGoSwR
         lKmWvK8xT2JkM6ywSmFh/T7xJL9xdCpPaE/8y5ZfPCyKoBVaYpAm3SYQNvI8GjCAYAA9
         EQ/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796171032; x=1796775832;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lqt86qvr4gHSPmFQSS3snc3HxAI2x7KZUX8um99OfvY=;
        b=pnoEktAGzCqBEXhcu233cqdiIMPz2avlOTLKXk3Qnz37TsSH5Fm6OOzw0MSXYnXEp/
         kWxo+J7AZF4Em8w7r7yqSGh3S+/y/QTahCXNzEYK7XbLedbzYzfWGPNkbxDrXArzCpqk
         1TCaM23kJaCvyD3r4cB7UmxHgy1xnkWWRSpQYDaUonHxVu5eVrAb5HJUbR4qQpQS0e00
         vqtwWeAWhTRkuIOp+6tIWh9mTQIZUGtWeJ8jMplkv1Dd1oiZZ98M4mfGCfbB9PPqOJMr
         N46KwYi+F+ydhgorELN+OdviOrI4yVVbzzQNqq2VHT9HXT+0/AQ4Gcf2P8JFF3bCVH9E
         DlYg==
X-Forwarded-Encrypted: i=1; AL+hErFcNNWhkqle+IP4LsUy21KH/G0YXElDa/Kzt7WBQyqewGF+08CJ/47BiIYXW94VTA7nWLBwpD6rL7uBGic=@vger.kernel.org
X-Gm-Message-State: APuU4Z81+bCOkJRUcIo9ACbe96cuaLlobV++LHBjRs7kQl9mN5xPnkV/
	l4PJObYTi4W/+iqzLHBg12N7ryWxku3wGefEak8I6sDr5h0ZpGdabblc
X-Gm-Gg: AZFdTZeAtgoqWRLeFbyBQiz1SgDD1MMKsBaqQ7XwqyKOrqINy/Xvq2nBG+/YBKykMFE
	n+zmLOcQeIuVxoWiAG2a/2n5JT6UFSE4lgCrK6A95sLRhCn3p8DGCLg8A7CG9y2CGLEtFKdn5hm
	WksWY1UmxY7cMAtlv0tBuBorfHlm9+LsKRMtulL/KvLrdHp9+mYVgOdIOijbLWdF+6xk8e24HYK
	LX1k5lR6RkV1+BVc1kdtojCfNEVIM668B5F2a/aOe3cKA/zPaxKrs92NvaSxYMlEPpd5L/YDxsg
	Q4Gf6MbcnOn4Gz/fNOGGXrzHEmF2+TDoby1EsxLycT+rrzaVbdBbnrm0bimXIOEBWG+644QCdlq
	eHJ/nykBbhTf9EMIuqVj2KPJoejpIm3hXZP/XlA2dHSu+yzVcrBFvR/ZBwtABtbpq8cSupUcDIU
	0Fv2jL8s1fATs3E184JIKcX7J6eB0M+UBOf8fZNGG9kWYNE+8roBPCKtPZfSO66pTR7eBVROHkz
	E7qW5mWtrCrILULq5dTCYnmnrH5rxm7NBqwyHQyNot418DIYkw+AGPS15Rg3MikmcnT2woOR2Mj
	86iNQfOFt1mk5bSCTNPBYVBXb6FhLnd5GNeIEC39xRPrNT0F3V6Hbn2vNtgm2WiYgZ++hb6ZYHh
	EHI868FPDAgUEgwnNsLp1NCoz9qoixsqFBucCgQ==
X-Received: by 2002:a05:6214:c6d:b0:921:c8f6:3ed0 with SMTP id 6a1803df08f44-921c8f65995mr4271856d6.34.1796171032110;
        Tue, 01 Dec 2026 16:23:52 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134bf848dsm339508896d6.44.2026.12.01.16.23.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 16:23:51 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH] btrfs: don't drop noacl on a remount without acl or noacl
Date: Tue,  1 Dec 2026 16:22:43 -0800
Message-Id: <20261202002243.72027-1-evanfengff@gmail.com>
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

btrfs_init_fs_context() sets SB_POSIXACL in every new context, and
btrfs_reconfigure() applies the flag when it differs from the mounted
one.  So a remount that names neither acl nor noacl switches a noacl
mount back to ACLs, and the ACLs stored on the files are enforced
again:

  # mount -o noacl /dev/vda /mnt
  # findmnt -no OPTIONS /mnt
  rw,relatime,discard=async,noacl,space_cache=v2,subvolid=5,subvol=/
  # mount -o remount,noatime /dev/vda /mnt
  # findmnt -no OPTIONS /mnt
  rw,noatime,discard=async,space_cache=v2,subvolid=5,subvol=/

mount(8) hides this when it is given the mount point only, because it
then passes the current options again.  Before the conversion to the
mount API the flag changed only when one of the two options was given.

For a remount, set the flag only if the mounted filesystem has it.

Fixes: ad21f15b0f79 ("btrfs: switch to the new mount API")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
Tested in QEMU with mount(2), mount(8) from util-linux 2.38.1 and fspick()/fsconfig(). fstests -g quick plus 71 acl and remount tests give the same results with and without the patch (BTRFS_DEBUG, btrfs-progs 6.2).
Found and written with the help of an AI coding assistant.

 fs/btrfs/super.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/super.c b/fs/btrfs/super.c
index b424cc836bd4..2770ad797a21 100644
--- a/fs/btrfs/super.c
+++ b/fs/btrfs/super.c
@@ -2204,7 +2204,10 @@ static int btrfs_init_fs_context(struct fs_context *fc)
 	}
 
 #ifdef CONFIG_BTRFS_FS_POSIX_ACL
-	fc->sb_flags |= SB_POSIXACL;
+	/* A remount without acl or noacl keeps what is in use. */
+	if (fc->purpose != FS_CONTEXT_FOR_RECONFIGURE ||
+	    (fc->root->d_sb->s_flags & SB_POSIXACL))
+		fc->sb_flags |= SB_POSIXACL;
 #endif
 	fc->sb_flags |= SB_I_VERSION;
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.39.3 (Apple Git-146)

