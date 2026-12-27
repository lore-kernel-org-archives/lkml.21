Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798376941;
	b=VmmFOUiQHwyyxrw+L8p8y0ui8L70V8/W+4D3go0IwHkNYnPeAJ2DKqlSVjmxRuo/nzVP
	 aZt5juhQUESSUwSDoh2V/UxqbgL4bSljV2SkhpIbNZ/8vVpIChDctgbQk1GwQxhLxFbH2
	 VIcPje9Q6mAe9EJvSnNaoR3gKFrGntKxtFApnVJfDnXJMvD5tJ0gxfqKpJKw1DIFhAsnB
	 yJDRWwkLC6vvurCgi64jfGu4Fl/6XCCByDxXUW2Vf/KC7IFNP9jje8C3e+/Eu8p9525dJ
	 GhnBlrE90rff3i0wfEjjFSk/8ZkbN5Dz+BbO48TPar3VlKCmHWoGWw2N/1/C8t7vrwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798376941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HXyZpEpdz2p3Yr9XHmmZPtxTH6WlbKuig08NMXbWlq4=;
	b=ZaMw6rp8LX1qX3UwSyEPKh8+TXoxdNxahRlNf1QO7CsOM1gV7jFWpsAnX+pUsjBUhRP8
	 AIxSk9QznDLxsYj8MoDzjxVf/zdXkBtypjRfoqWWVU4Yw3SzgCVK199yu9jRnIGf/3qph
	 IDUlJefARU9dZ7m7T1kQ12fmC9QAIdEFmMtNalvJgHJ86rUthJ0tLTmJNEOKqV9RPJU7i
	 eZPQhyWWx16Ku8XdtpJhVjTu+8/X5lT1SgOlBgFTO8JxuM7F4NTMzkEsbSJxvq19ZBp3x
	 dsttUgnAxSEbtTiQcAjzPaI2xWJlNRi1P1K9I4RmF3FCNVNVg2imVtC4go3k8E9KhSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=CqocIAk1;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEC6606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 13:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAEC6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=CqocIAk1
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f156ce1844so2492067b3a.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 05:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1798376940; x=1798981740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HXyZpEpdz2p3Yr9XHmmZPtxTH6WlbKuig08NMXbWlq4=;
        b=CqocIAk1B3kqrKfZ4cQ2va3Rse/uBMHUHTzI9gYZ448019D/5sHhilYWu7YO7510w2
         XrrbML4iMnEtQF0sWNVQzob3dGsOFMOAIYNCJrd8S3J61E125zk+v0e2b3v09HpCIPTu
         5vTbXTgeclDtDf2wc1VIndFHR6W3s+R4ckeYo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798376940; x=1798981740;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HXyZpEpdz2p3Yr9XHmmZPtxTH6WlbKuig08NMXbWlq4=;
        b=Itk+6OlgkEE8fIKSrwDO1F9TEG9o7kscaennBfDjF+ZfR/w5LaL4kYoOg3P1XPHNb8
         7aY1P+7HJ9aQaf6DAVMzxIHLnxS2DOTvFtQDyi8NrwsMvEoNrHCThWsWcWzair8j0I+g
         bqx4cuo1YX4vWC8JgzrYR81DT7v/T8IZRx0HZJuhMi8aBtraa2Thn12DPQOFhK5V1DL2
         JDHjPC5thZoReLg8YEyAVvgtVBwKOd4LSxkepdsx6FLSlCABunRl4SgXQ7McSNtliA44
         1KYQ6M7VN9+BY5FRG54oHnkJEZuyCQ4MbImjXf5D9ORfviXPyzweVPCp9fCS6B9PmW1f
         AkVg==
X-Forwarded-Encrypted: i=1; AL+hErGfzOLYWTvJUb86dDtSsFYMSMCL1/i2DPSNt2l5VP+sKLF/xXuEmDhcyV/bDqDencFs7BCgrkH5z4h4e14=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9NOQoT86ZV5VCTAvm6e2T2CAc8iA2N0yhqej3dugKr2FqZM6k
	htcEnfgEJuG6LfSdymtfkElvytqLph6qIKN9oBDVlaqwYVfa7As0SN8gHXVPK4mAKRI=
X-Gm-Gg: AZFdTZefUUThsDBaWr3ImULRS3q/f9AREWZK6LUkOK06/CrrgkKJm3nwTm6srTJswd3
	rx17WMEbtaxpH5VXtJJqGNrmgnGgULCYve5soDitjEyW1mkOufujtWmoy1wDGD4Yy6SGddfdb/D
	kZlPfDXc+rapjZy/+mCh5MaEhb9uQVYYN0BajINXqqybc25ubqrikjOD0le1JRl79zULdnw3xOY
	JYlY6TfMBEdINuGmVPq8qAMQNNLZc6xSvQmzwdoPj/KWcPdktUEzmNooenXJ9nLr5R+Wfi1xpVo
	udDP9gn6xvYxpgJpV7a55omAuZ1xr5VbKIprnhvsvn2SeoQvJsGC3+i722Qnq9jpFNRNeqfN/Yt
	qhuwDeutscDIHF1F+zX6sLygzBBBlZGmBGQMp5Iu5eUkl26ErkMUsItTgtPtUEKmufiWRJ0NHpw
	/5XvcK7dbIAmW67kOnwOVekFhBjJSAGTX98fgd6Y/ec6Jtdr2g+p5XT6MzM1RhImzIcGYHCAvNx
	m+yxHv8WYgUTALhIJThmgRJYN23OzF5Ji1UdRFzThNrH41Evu/374bkzvNJRBtSt4agOTJI9mOG
	FG+z/+cHi6xxAujRLQMP1T7imJG00NrVnXygSG22QKTQHFmfM69M09hxMMLj
X-Received: by 2002:a17:90b:268a:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3bbbb0e8a06mr12778991a91.8.1798376939793;
        Sun, 27 Dec 2026 05:08:59 -0800 (PST)
Received: from shiro ([2400:4162:2428:2ffe:7fdb:cded:ab3:dd95])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm2838672a91.6.2026.12.27.05.08.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:08:59 -0800 (PST)
From: Daniel Palmer <daniel@0x0f.com>
To: axboe@kernel.dk
Cc: hare@suse.de,
	linux-block@vger.kernel.org,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	Daniel Palmer <daniel@0x0f.com>
Subject: [PATCH] amiflop: Fix regression with multiple drives
Date: Sun, 27 Dec 2026 22:08:44 +0900
Message-ID: <20261227130844.908512-1-daniel@0x0f.com>
X-Mailer: git-send-email 2.55.0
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

Commit 0033a9b41fc2 ("amiflop: use separate gendisks for Amiga vs MS-DOS mode")
broke having multiple floppy drives connected to an Amiga.

fd_alloc_disk() sets first_minor to (drive + system) but floppy_open() is doing
(first_minor & 3) to get the drive number and ((first_minor & 4) >> 2) to get
the system.

The issue in fd_alloc_disk() shows up when add_disk() is called for the second
drive as its minor numbers overlap with the first drive and add_disk() fails.

Fix the logic in fd_alloc_disk().

Fixes: 0033a9b41fc2 ("amiflop: use separate gendisks for Amiga vs MS-DOS mode")
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
---

Spotted this error going through the dmesg on my Amiga actually looking for
something else.

 drivers/block/amiflop.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/block/amiflop.c b/drivers/block/amiflop.c
index a477ada6b1ef..d1d8ecc02a03 100644
--- a/drivers/block/amiflop.c
+++ b/drivers/block/amiflop.c
@@ -1843,7 +1843,7 @@ static int fd_alloc_disk(int drive, int system)
 		return PTR_ERR(disk);
 
 	disk->major = FLOPPY_MAJOR;
-	disk->first_minor = drive + system;
+	disk->first_minor = drive + (system << 2);
 	disk->minors = 1;
 	disk->fops = &floppy_fops;
 	disk->flags |= GENHD_FL_NO_PART;
-- 
2.55.0

