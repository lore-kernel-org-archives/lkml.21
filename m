Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279287;
	b=F6PJJ4HNlG2FgzYxNKCoRjBfWta5yD0rrnzbLfrudUUFKTDgBueXxH7YBYgWmcc91TXS
	 wor9LvYMFalnmd59Wp0jS9o5iDqpTbXdboMIkw2tybk0I5e0orf7n3V8nNIYg38TS9MeV
	 uNoyZ/HrZ4Nr1x5XHn9b23UCHORiHmmKtq0wuMEUpDqDKWJaXuU584GgORnnUKZ+Phckl
	 I5xu0sqBxKgoTabw05z8iHh3N5tEpSSc2zvB/u+xgL6bagcFcv3iWAuaOfqRz6PwmoUPu
	 o8fMqbusZqr/ybCHhLJ5MZX4duDxuUIfssKXB9jQ2MtXu1MQIy7IpUagVGDLK3m7CAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uajN4zGSrcawkIQSQ6c1QSgsKSPqPl+OJDaWl9IvJSY=;
	b=It4l1H/wmJv1zqnKP7uBCLpOM/bGdsq4WnnL1H3bKEapB1P6gDInOES3X+ZHdW55IR1d
	 7jyK5qZuQ03SbI+A7DNX5Ie8J3jgmClqXE6VZWhYvKepKrQU98FcvXp0birZht2POBtaM
	 gQxBvh4kieELsXmL11nvf3w9zellRZhF5rUhbAMioMdioOjnSe/2AU0ZOuOrNq/Kt5aVM
	 08wKBlzAOB8ddHxmSDu2qOH4f9n997cfDBg5E2I5/WFyOii84aPKB5Dj3AQ4uqFFuA2+i
	 aWBZVYetppoXGmA6u71Tw/awN3pIHZF3/JFUPITAFaCHUrqy/yZ736UgD/axB6flbpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OOIqa8L;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00108606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 06:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00108606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OOIqa8L
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f052ae3c86so76939985ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 22:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796279286; x=1796884086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uajN4zGSrcawkIQSQ6c1QSgsKSPqPl+OJDaWl9IvJSY=;
        b=0OOIqa8LaS22nW1oiZEleAa5nA74WvkhoEZvO6GiZCacu1Gpwq6anmaCApatHhu9DH
         qGDBKH5SP0T66q/Io1GBlJRWdorC0+d2tHvXaR5P6OUsI/7KbXuAQNcuROjctL821Wpa
         bhe6RWSa9hMm1O5jknt97F/trGHvFTwtVY6IoaqJKCeW741THY/FCUNQ89xl1IcYm51c
         Ex6Ei0HshLYX8uWT2b6DnXe0CuGtEbZkFlgn1zKC9wM7PrXFaa/r1pbPPM/Q2G23MU0P
         Uqjb+cyhOgPj7TUa/wHOFvu9ekL3N2SV79dAyTv1ygCJwwrCp2xsBJh/6DWY75EpCEaQ
         B+tA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279286; x=1796884086;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uajN4zGSrcawkIQSQ6c1QSgsKSPqPl+OJDaWl9IvJSY=;
        b=wdU8PlgTCX5istLZOvxvG5pOMzeSFPDavmKlccKaOGvJhnvRTX/xOty+K8MYnlE0N6
         CuzCuFLWBFx87AzD4M7g4JpKc+ksJUmT7DxveybPAp7v/2EA/sY1KPKrNWakFkN36Jv/
         8R9cXZTLgYKt7RRww9DEsb2xof0MzJ9+6MVdaODXzopfOAeB9bsYtaUtTiCDlG37b85d
         Ez3DsArnTTJDVDc+tCG4im3CVZsCQEiflg7qBvxqMPHlVHxKLbmYX5e217PyNyDHB1Ix
         B/UlcvBoB5vHQuVCC0zflz1DfaP2q7sm8JwfI7oeiCCW4cl2z2gwBv5U+qtRMMGIso31
         Rc1w==
X-Forwarded-Encrypted: i=1; AL+hErEVMlTCOM7LIaOjocSp6qPTZ2U+Ad5jBp8QQEAIFLA7D1axS8a8rrzz0R7MZnpDVc4O9lBChCEjmw4Fx7s=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bT4SkWmQ3uHovzCMG8JrcimSNXpJxG00WsDTvaBDtWiDbDKJP
	mJ1/1UJMARElR0zU1KTHM0Mm6sqFhKAkj0qAItV3A2cwa58FKjxwK90=
X-Gm-Gg: AZFdTZe8QJM9DXaDfFEGGGgG+vvkkM+Scu4yJHW0mzqV5bajtT7t8FK3pTVQwYNftIY
	2KshZJdcJSL4tCVJj6WT7CozsyQNwim0X3TMTbt2iXdTF5NhHBs7CIfFWIBnrsnWm7Yt2FB1WX6
	7a7zKiA6BJatBYsWljUk2IFrKG3K1DF3iXvaJuP4hPhQJFzXDIc0CmwmWrZq5TEmlx8TxYlVPeI
	EwOGQfX9Xa+dbLPb9dnIirNBcXY4MHHfqxmp5YPMGydv5xZW51QnalJNc0NkTtDLTtEwUTWD5fO
	CTi9tmmdYXJ6SDmoBgSvIm0o/H98aff+vHdLt5pLFeayfKmVx1Lp1s4Oq2XgJo4r7W4p0tyd2AS
	dq/scSBIw3ngY2/5926dTkJwRmi0yxsLQwce21R4HycTnrNLOD6E7HYuwtNFtDVf0yvDDrWJO+z
	L2aALCBCGA8ed/KpxrmV3igOvd+5yJ7Mha74q5vRvVgWTu6QuIztlowrJk/thKj5AC3mOWh74Ca
	xvhmBj9OGvgIx8O22LaNXtxb+TMljPiUDfshp6M7/uuEAb7GxAWv00rSud4/pIjkenetk4ykZQJ
	buZXt2tBftU++cNk/I5GsJk1PPODytsyY0+tXPzC+YWW6z0WYASPk2TzEL715ga0SBLR
X-Received: by 2002:a17:902:ce82:b0:2ef:ed4d:d694 with SMTP id d9443c01a7336-2f03ef3d33amr458734265ad.4.1796279285973;
        Wed, 02 Dec 2026 22:28:05 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f013:a857:4ef9:f8ab])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1542d2db2sm56326785ad.36.2026.12.02.22.28.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 22:28:05 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>,
	Vinod Koul <vkoul@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: dw-axi-dmac: Fix channel unregistration on remove
Date: Thu,  3 Dec 2026 14:28:00 +0800
Message-ID: <20261203032057.d20d61d8715f.dw-axi-dmac@gmail.com>
X-Mailer: git-send-email 2.50.1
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

dw_remove() deletes every channel from dw->dma.channels. The managed
dma_async_device_unregister() subsequently walks that list to unregister
the channel devices. It finds none, leaving the dma<N>chan<M> devices
registered and their chan_dev->chan pointers uncleared.

Devres then frees dw->chan[], which embeds each dma_chan. Reading the
remaining channel devices' sysfs attributes can dereference freed
memory. The channel devices and their per-CPU counters also leak. The
list was already emptied too early before the conversion to managed
DMA device registration.

Keep the channels on the list and only kill their tasklets in remove.
The interrupts have already been freed, so they cannot schedule more
tasklets. The managed unregister can then clear chan_dev->chan and
unregister the channel devices before the channel array is freed.

Fixes: 1fe20f1b8454 ("dmaengine: Introduce DW AXI DMAC driver")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20260727211146.D154F1F00A3A@smtp.kernel.org/
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Based on dmaengine next as merged in next-20261201.
Compile-tested on next-20261104: arm64, GCC 14.2.0, W=1,
CONFIG_DW_AXI_DMAC=y and CONFIG_COMPILE_TEST=y.
Baseline and patched objects built without warnings.
The code changes are the same as in that build.
No hardware or runtime test was performed.

 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 7520c78f55ccf69294fdbc055d683469cf8c3078..cf8c4403d7ddae3bd0f3028098346e9a0a526d33 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -1630,7 +1630,7 @@ static void dw_remove(struct platform_device *pdev)
 {
 	struct axi_dma_chip *chip = platform_get_drvdata(pdev);
 	struct dw_axi_dma *dw = chip->dw;
-	struct axi_dma_chan *chan, *_chan;
+	struct axi_dma_chan *chan;
 	u32 i;
 	int ret;
 
@@ -1655,11 +1655,8 @@ static void dw_remove(struct platform_device *pdev)
 
 	of_dma_controller_free(chip->dev->of_node);
 
-	list_for_each_entry_safe(chan, _chan, &dw->dma.channels,
-				 vc.chan.device_node) {
-		list_del(&chan->vc.chan.device_node);
+	list_for_each_entry(chan, &dw->dma.channels, vc.chan.device_node)
 		tasklet_kill(&chan->vc.task);
-	}
 }
 
 static const struct dev_pm_ops dw_axi_dma_pm_ops = {

base-commit: 2e02fb103be058cf8b2fb24112a74a2715e090f0
