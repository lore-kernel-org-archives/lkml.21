Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508068;
	b=ZCshFgmCWsKbswXIXFX50WquIwb5e/doCBVgVQcG+naWXQxn8ZN71kd6gv8lTYTyEYAt
	 g7KwFB+V3UZJCR+gwEj1XSULPRJbXS1Q9AwUu/gMTbNekV/W8vdYyVEPiCTydJFgtB29f
	 8COTQJG0HQLy9JZ6iZvQw3PiE6iDeL/YHgEVDZtoFp+ipNpF9ywLa6eju4CLpJh6L7ibu
	 5L87WJzsqCkLwiotEGY7QegUeLXPFll4KfWKWu3caXtj4Hs+s698cXPvL7n6SUSors/3B
	 eyWAtVVyqCJLC4h6iG7NzQW/461sNHy5O34Wkzim1xxi3zRfUFPHtjLnJ2XkvE++BTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508068;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:X-Change-ID:X-Mailer:
	 Content-Transfer-Encoding;
	bh=XmevXOGcII9w73fvG1ZLc2aG1g4XExds7t6D304Kp58=;
	b=5rcNN7GjfO7ocK7RmToJuqnvGd6zPTuJqlhklQBB1734eFaVbmck3lpX3SwLSdX4AR7g
	 edXSk0c0k2UNwMGbtMottYv0kmYfA81VAB1CxayWQXN9g4eqAqTmWZUwPpos/zqOQtZ9/
	 bp9CiXGt/eJ7JGAMYcG/FJk7g2yxtplF/Gr6tK6/9xe35Cu9Z1I79BzoK8IxIt6peFiIh
	 +x3nll/2NE74ycFGUReAHKWYcKauSVoOWn8fstHYZgmSto/lqWzSmuvyQm7krIc1vhOtH
	 to8Vio6Rds6qNMF/PmHRuJiHHK4MoFo1Y+7MtM6qGeinl3C7wBK1TcVtbgxAygEgPUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2upfMxe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A3F606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2upfMxe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 146461F00936;
	Thu, 17 Dec 2026 11:47:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797508067;
	bh=XmevXOGcII9w73fvG1ZLc2aG1g4XExds7t6D304Kp58=;
	h=From:To:Cc:Subject:Date;
	b=Q2upfMxe1Z9dmBmF2dUKAdXMBMMBG2wf3k5CVwC81Nc7KEMK5jkw6eOS6URXwEh53
	 QMgfzLjm6hkj5szvE9obwmC8PJSynujCpjM6/gc2i2EIiOswHj0CBQ+mtucFOrjl8d
	 ZpCi2F0U3wQFJYaETKx6MJrwvCcrXq9OUne8gWAd/bwXh2/aE9N7Y37ZCOeKS16o+J
	 A4lz4bO23Nk93Ayl913jfR0dHUTtmIZZ7oEBPk17w2cK4VuXjmsh5ICUMaVoI53qDC
	 XPET9wTlD4z6xtL1dz4xiwIP//gKXTd+PBUDE5+HYPKWHNRMBfXwaRdxt2fgbn84KD
	 hbNrHH/VaU2Fg==
From: Leon Romanovsky <leon@kernel.org>
To: Nipun Gupta <nipun.gupta@amd.com>,
	Nikhil Agarwal <nikhil.agarwal@amd.com>,
	Pieter Jansen van Vuuren <pieter.jansen-van-vuuren@amd.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] cdx: Propagate DMA configuration errors
Date: Thu, 17 Dec 2026 13:47:40 +0200
Message-ID: <20261217-cdx-fix-dma-v1-1-32fea07e71ea@nvidia.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261217-cdx-fix-dma-d46647b6d341
X-Mailer: b4 0.17-dev-d2b70
Content-Transfer-Encoding: 8bit

From: Leon Romanovsky <leonro@nvidia.com>

CDX reports successful DMA configuration when firmware setup defers or
default-domain acquisition fails. Driver probing can then proceed without
the required DMA setup or IOMMU ownership.

Return the configuration result so driver core stops or defers probing
instead of allowing a driver to use a rejected domain.

Fixes: 2959ab247061 ("cdx: add the cdx bus driver")
Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 drivers/cdx/cdx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/cdx/cdx.c b/drivers/cdx/cdx.c
index a118a89a7779..0a030bf52269 100644
--- a/drivers/cdx/cdx.c
+++ b/drivers/cdx/cdx.c
@@ -367,7 +367,7 @@ static int cdx_dma_configure(struct device *dev)
 			arch_teardown_dma_ops(dev);
 	}
 
-	return 0;
+	return ret;
 }
 
 static void cdx_dma_cleanup(struct device *dev)

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
change-id: 20261217-cdx-fix-dma-d46647b6d341

Best regards,
--  
Leon Romanovsky <leonro@nvidia.com>

