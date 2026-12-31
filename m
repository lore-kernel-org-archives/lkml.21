Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798700654;
	b=X/VZujsqMTIpo75XF1rDzZqMgAJ/FKzCyzcsjWVpHETArBmLIYBiiqVCAmqEFR7dEe72
	 2HoE0IGZcVBpoeGVUkmt7Cq8GdrfTiVjr6yv00MEFeQRcaMpYD8RFkbHg6YGY7Xy6V4cf
	 EggFQTPvwQDjQCs3/fLbq0gukuFqOb6H5gd3e92XVGYpISsxj7GmRiPhershTK21hGaa4
	 CMCADVavdAjjvBQVjP+2EyPRvrksMOqxIwCLic5hTA2Q1tzrmpjB4dDQhp4AITSHHitzM
	 q7eOxqBL9E0IKhOKAMPzY5epOBT0nkRt11siMNySQDpHo1YDVn8iObv6m/uHa696H4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798700654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=G+Sp0YNlEtBhxBbOGzs8NlYrEPCQfGi1cicDH+rJedg=;
	b=eCENRWxM9eA0VmhbmR2xZ0TcC45yZ6vt/q1T9rYkDvVramqr6KSMhng2DGHN89p5n+he
	 UkKfDmjlVU1rqKF3o7lYlQDTRJ421IJ1dkCWY2AEAWrRnBrr7oNVWgNLLnVNW+4j5Pt0x
	 Tai5xbqKEmPG8Qum5d9CrLTaXAUaFUjkwWqFnfjQp6o2r9iB+ANvlx27OmiirmDTkrgeG
	 +p4rmPjXxh1hjYsDwWUQmMup4nihiv6ujhBSZ/q5vRHNhHDQJHGNgdTJESMeYNiiKdO5w
	 +xLTC/p3LzN77Hp8F493pllvDsAcNgBsuRjgn/xsoNvUhoYsYF8mCXMBWoXXARbGWrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UmAPxgo1;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48FD606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:04:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C48FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UmAPxgo1
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f2ca837d99so2491938b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 23:04:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798700653; x=1799305453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=G+Sp0YNlEtBhxBbOGzs8NlYrEPCQfGi1cicDH+rJedg=;
        b=UmAPxgo1sZZYaBWXDK2ULyqlvEFzHY4gk2Fv8jzseCuK6fg9eAeLo40GUo/Kbb2PTM
         xcyHBVIc5CxfVGFoHh2GWspnUqJk5GV+Shy7q1C1Qe6KlopGkAqvhCUCu5qEk/lYeC3U
         QQdrtzPSa0uukApV5Djbx5TVYxCx5GmDJEN3o8Jviebi7GaN8Hu2ZK5T2xTlVlAicNiA
         ey24YOxigbIaqfVOweZwZ/eCME56/JANMX82SRHsqW5nN1EF1xMiWyrqr7kXOddn+Uqq
         LnK0/gjCwhokASrlYQN1LG3t2fG5q+UHp+Ciw2Lhupg2zECz8ELnh27DiFXMIjGhoNG4
         jT6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798700653; x=1799305453;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+Sp0YNlEtBhxBbOGzs8NlYrEPCQfGi1cicDH+rJedg=;
        b=b4Htg1HfwE6wkGz01gl0IQNsNOOVP9TuHW3NQTgsMSActms9OeUM6Z7GSUwkF75TXC
         7PIYkMMJ5QJ40KdHl7nkQaHAEBdny7Lnhy5IFKj6WEZjYT0wY+20zBaAnSbbujD255sH
         b6TvC2mujEN9bQGHLQsPaWi9LtVLNmL8pstwfij9Oai01eoTLbsBypr2m24Qz+lPv32b
         s/POiLSpR0rN2S5dRydcuZdWUhnSOSwKDg2XOwijo45oRfhcPH/a4F9ABQUtenZ/G3KW
         wXq9t7P4FoWBua7mOEC+C9wUXGoESQ+fNxe8Jl/IfWDVNmwsAd+T4FPNWbwV8/5Udfy8
         poWQ==
X-Forwarded-Encrypted: i=1; AL+hErFHLYNgib2WYHzQUkKLuAIDLwRZ6Qr2nmlhTgbImKTNVn1kJROMbD4OKbODNdtqcCaMUibUoe9FoYaUKT0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxZSu8HzUZl+b9LTBPfIw09yK8M//YhHl3yM8XCz9prAM+qSQX
	WZyvUhAM/HdDpUnttgc/0q/gSL2KynNIuxwUk4bSbivQPguaDZw3E4Rt
X-Gm-Gg: AZFdTZcqCO0jFXp2qbjU0nU1UYCNdnQRCM36TeiHRW+TDQ30she9oEG7HmeTYV83Dze
	5Ztks24eo0qBVNm5FpJoZuskbyS+zbK+EluwBJiUVkoARFZ97wbK2u1lFdXCjgWJ/rBkhh5vPg0
	YejA29i4UDfJO+CXnSgj0C/CEtSUfyf4FNAnmWqGAG2X9O/hbaA+MoZezgc3rmsB5QV11L7vmno
	d6nWyZvH8bqALThkd9Laekuij+30ITja7ZzsRWoR6iRbs3/cZ8IT3GGftUyvc79+a1llcr+oLjL
	WKGqhNRwPwdE8SjJHYMptn9S5kXollGk/HxXlsTU6Fg/dJ95IxFoBjPnb8zdsnzWwJ4B99JYub9
	PiRKNspwTqHf+Wa2+qlW4rjXEsvQXxj4ZfCCF02Y6SweLF17poyfB+7t0DNm0tAVFrQT84rjNZ4
	QdeVPTZk8x7pUS3DZElb+93axMmOSWp+vJ9z+Nyjq2uU/g6UF+p3JZApI+IR+5frzS7ueANT9Fx
	/wvx3Jl3l1uBu9ibbeQcujqBBt66ZjZ1TLai8Yz/1ynqYZ3FcJiGbgD38mcxZ2U/N6cN701cHIy
	fTGbN2XS7Hfi2MZxsmypG0w2VY4hHm9yXvrL0h6BUT7m94iRC5dZoqKCLt8ksFKrMZdelBuuP/8
	CvuHdIff71YZqVuMvexLotCPV0+1Oi7im2uFIWyUDWFHvfHQn4hJTMhyrQwakXU44zyKHXkoXux
	Os29v5WfLDdAYxueCR6v6lNw==
X-Received: by 2002:a05:6a00:4144:b0:899:67fe:3c52 with SMTP id d2e1a72fcca58-8f274c6bb79mr22424550b3a.15.1798700653086;
        Wed, 30 Dec 2026 23:04:13 -0800 (PST)
Received: from smallcat ([140.116.191.65])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098215sm26360057b3a.8.2026.12.30.23.04.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:04:12 -0800 (PST)
From: Chih-Chun Tsai <noiroao@gmail.com>
To: Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	Matheus Alves de Almeida <matheus.aalmeida@inf.ufrgs.br>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ufs: refuse a superblock size that cannot hold the superblock
Date: Thu, 31 Dec 2026 15:04:07 +0800
Message-ID: <20261231070407.1549962-1-noiroao@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

ufs_fill_super() reads the superblock again if fs_sbsize or fs_fsize on
the disk differs from what it started with, and then uses all three parts
of it.  With an fs_sbsize of 512 or 1024 ubh_bread_uspi() does not read
the buffers of the last parts, they stay NULL, and mounting such an image
ends in an oops:

  BUG: kernel NULL pointer dereference, address: 0000000000000028
  RIP: 0010:ufs_fill_super (fs/ufs/super.c:973)
  Call Trace:
   get_tree_bdev_flags (fs/super.c:2111)
   vfs_get_tree (fs/super.c:2171)
   path_mount (fs/namespace.c:4521)
   __x64_sys_mount (fs/namespace.c:4738)

Check fs_sbsize before it is used, next to the checks of the block and
fragment sizes.

Found with a coverage-guided fuzzer that mounts generated images in a
virtual machine.  An AI coding assistant (Claude) traced the cause and
wrote the patch and this text.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Chih-Chun Tsai <noiroao@gmail.com>
---

Seen on mainline ec4bfec84a86; super.c is the same in linux-next as of
2026-12-29.  It needs no KASAN.

With the patch the mount fails with "superblock size 1024 is too small".
Four UFS1 images made by makefs (both byte orders, fs_sbsize 1536, 2048
and 4096) and a UFS1 and a UFS2 image made by mkfs.ufs still mount, read
back the same as their source and can be written to as before.

"ufs: validate block and fragment shifts" [1], which Al commented on in
November, touches the lines nearby and does not check fs_sbsize.

[1] https://lore.kernel.org/all/20260925043337.87879-1-matheus.aalmeida@inf.ufrgs.br/

I can send the image to the maintainers privately.

 fs/ufs/super.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ufs/super.c b/fs/ufs/super.c
index ecf422e418f8..13d9e3dd06d6 100644
--- a/fs/ufs/super.c
+++ b/fs/ufs/super.c
@@ -1061,6 +1061,12 @@ static int ufs_fill_super(struct super_block *sb, struct fs_context *fc)
 		       __func__, uspi->s_bsize / uspi->s_fsize);
 		goto failed;
 	}
+	if (uspi->s_sbsize < 2 * UFS_SECTOR_SIZE +
+			     sizeof(struct ufs_super_block_third)) {
+		pr_err("%s(): superblock size %u is too small\n",
+		       __func__, uspi->s_sbsize);
+		goto failed;
+	}
 	if (uspi->s_fsize != block_size || uspi->s_sbsize != super_block_size) {
 		ubh_brelse_uspi(uspi);
 		ubh = NULL;

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.56.1.windows.2
