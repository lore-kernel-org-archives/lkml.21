Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751654;
	b=epBinzgrNf6ZilWXEMfjw8sw82h8b1KGAQg9qskXHoUiHQGv7D4/lnc5WXJxqjZvNvnS
	 D4U2vZgWX7nu75H4pSqicd4xUuAOKkz+qGIkky63Uof+zAobVGkIPsSJDr30GhWziZA7+
	 0dFhDmoxx3GUIvor9Ps1nped0I9zonGS+vScm050/jm173foRbnvw7vvUHs2l4hwnERX4
	 OUEBqEjhVbJ1BBsb0j9XsavTv5/tIzSmNSnzrN5gtLI1xzyUKG/JSitJyM7qE8EReliDI
	 N0GLgfavrdFSZ/Xcz90VOkUj60m61mnuN5zOZnI+NthfgZKkw6GzzBoPhOexnOdZhzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vaUXZXhJ2/oR81S1DBpoHyAoxq+8DQTxky6ZNrKwTVk=;
	b=nLBvMJsFvIz5ju1Wrws0x71ipMZnz9thQiZlz5Aw8szNs9/g6FgasUTuiMjM9VSVk+ce
	 +Oxqgi5DnJ47r3mL0ah5Pe8oCQeT++jAkC+6eBKdqPZfY2MB90HnvGiomhXlpR/1R8iJ/
	 KM5ZI1rk+0gabv398PuoGQcs+QIXmJfYxd3eBqtX3y87Frz4WIvV8wZ82baPXz1M60cih
	 1gyVwaBSrk8lVXAgUhGXelJ+NsqUX4R9eoAK1/HeU7X3NEgGiExbxdDjWX/5H/3UXuLNO
	 /Es7H547/wBOjNTywVwTfUIlrVwVM/vIq6bn457G5fPEherqxB+8GqPzfQOIM1qvhzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fXNn8y/u";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE528606A6A0
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE528606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fXNn8y/u
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f02ee04378so817875ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751653; x=1797356453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vaUXZXhJ2/oR81S1DBpoHyAoxq+8DQTxky6ZNrKwTVk=;
        b=fXNn8y/u/IWwlsSkLpEMWGvXgw0S+WQZxqC3cL9FxVlnIgHgTaaTDhgrJMZd2sVX+s
         8rtX+O3dYEqSaPENXFgzDdhkMUvWUg/0ZdfJY429mRbNsvqzQXcMyBkGYiGsJpfP2T+G
         g3/uHgagEjMdF9zRHt949Lvoe2vlC9hLO82w0hS4qK7QJgZA7HyNF2K5OtNoPX5tAU4H
         uhzDmN3oSEK18t/MpaA/3ZlkV/BLwQ9Hpma7VXAYuY2xVW1BFevlnZ/uGiXV9XkS+5Xm
         d2cgt2QrjFu1Ge8wSUOTQAwdXygQhCtbnCB/fy2Drn6HRCrLHn1kqTPpMvh3AbLju1KG
         95xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751653; x=1797356453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vaUXZXhJ2/oR81S1DBpoHyAoxq+8DQTxky6ZNrKwTVk=;
        b=IBR2dMBEWcwqPZ9HtRA3EIu1K3f11afAyeqDTfYcTbGQFLiGnMjuuhURzx8PSZHxgO
         9pp/HlAXfknayBK57LGkuQi58oW/djYTGcQR/b7t00yGlbW/Ltc/hbe2jxuvyfPTpnFd
         mSaWxOHgUROOLwsK98idNCt9COuU9KsiTABuFvSc9XXp/wnI6cCJnGbTYRKE+r0OrOjx
         GybWcMHBQ8dnNWKmyAi5bHCJOgw0dJQbCs580RtpGU2wbzzxszIGSGX+VLZ70WmAOroK
         4KzZcGAVIfOkR9uNHGhYloDsp2i6icvnNhPFPAoob5uuy2N08WQh0TmIyX/79rr+cs1+
         wN8w==
X-Forwarded-Encrypted: i=1; AL+hErGBjm1czmeErBu4/be6oHbDY9QV9gW5MVIQR1EgIn+Dhb484A4enr35ztt7AIWPxfNk8X2E0UN62GIcp+E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCv3axvmMrNMFNRsHeOkvEdC0aJaLF1Uwc0c7X7pTErYa/8Vz1
	AaAbh1c3fnVAtg3DJw7c0GZC76mGYH3riaWEws39aENfoGzBvtBKxCU=
X-Gm-Gg: AZFdTZe8gOrET5Y/imEZb0BgoH3xYgoru6uDt9p1Q5Uz+ryg+uBQruCGy4fXJ/44hAq
	Iqg+KHpZhajCEPJh8vtWqzidgasTME3AIacK99cF8WVIcCqEhF8z8g5/rfOXKH1Ap5PfhyEhl7+
	Fkf0oRI6yvrkD2uaFYie0GZWt+SQt0QBEmM5sdER0AOMEY/Gcbq7wIzEjVIYv7+Jfm9x49Pf5xR
	7kgZlNxwHND5ujByE7GrVpebth4YBbohC+zfcXvxpYD12/hznRxIol+Unl+DORZk+vEZedNa1Y4
	Y8djMe/q7z0OYg+9SuVbqauNRLoPDHiXktU90wx1D4BLDPFbsSNNXJaVZ3zGZk8GB+VjztVyA42
	/yFj2V6dyvkMiioPdXprGbp+sliAB+g+eF5Zp/GYDcAwbfCl2dfgaJOwrP8sZjHVBlnJb7vJ5il
	3R8YuuHUm3HaNB35a/1OvkiD3N6lsiWTmJvlCxcq+HWQMLG7xrn0w4N6pNWhaZhDe1+qdG28BIC
	CjufQcN/9VWdNDXm/Tp2ZwEPgRfpBkpOpT2FSwYh/k8c0+bIkshbu9XIsvHR1tZA3u5fxyP6VT5
	Cc4ufrB6tDuIqZQcQ0I7j6z3vudNd/Mzw/4/KUY2A4VPX0KEyNJgDAzn8hbMetUG0Z/C
X-Received: by 2002:a17:903:41c2:b0:2ed:3ca1:848d with SMTP id d9443c01a7336-2f1ba168915mr150176525ad.25.1796751653346;
        Tue, 08 Dec 2026 09:40:53 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:b5bd:c7a6:ab1c:a204])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79904d6sm70903155ad.76.2026.12.08.09.40.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 09:40:53 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Sean Wang <sean.wang@mediatek.com>,
	Vinod Koul <vkoul@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/3] dmaengine: mediatek: mtk-uart-apdma: Fix channel unregistration on remove
Date: Wed,  9 Dec 2026 01:40:45 +0800
Message-ID: <20261209.dma.179674684729.76181.9303558247913646915.1@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
References: <20261209.dma.179674684729.76181.9303558247913646915.0@gmail.com>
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

mtk_uart_apdma_remove() calls mtk_uart_apdma_free(), which deletes every
channel from mtkd->ddev.channels, before dma_async_device_unregister(),
which finds the channels only by walking that list. The dma<N>chan<M>
channel devices are therefore never unregistered and their
chan_dev->chan pointers are never cleared. After root unbinds the driver
or removes the module, devres frees the channels while those devices
stay in sysfs, so any local user who reads their in_use, memcpy_count or
bytes_transferred attribute reads freed memory. The channel devices and
their per-CPU counters also leak, and a later bind that gets the same
dma_ida id fails with -EEXIST.

Unregister the DMA device before calling mtk_uart_apdma_free(), as the
probe error path already does, so that the core unregisters every
channel device while the channels are still on the list and still
allocated.

Static refcount analysis identified the problem. An LLM assisted with
code review and patch drafting.

Fixes: 9135408c3ace ("dmaengine: mediatek: Add MediaTek UART APDMA support")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_ARCH_MEDIATEK=y CONFIG_SERIAL_8250_MT6577=y CONFIG_DMA_ENGINE=y CONFIG_DMA_OF=y CONFIG_MTK_UART_APDMA=m (object only, no new warnings).
Not runtime-tested.
Trigger: on MediaTek SoCs with the UART APDMA node (mt8183, mt8186, mt8192, mt8195 and others), root unbinds mtk-uart-apdma through sysfs or removes the module; after that any local user can read the stale dma<N>chan<M> attributes.
Allen's DMA bottom-half conversion also touches this driver. It changes
how bottom halves are stopped and leaves channel unregistration order
unchanged.
https://lore.kernel.org/r/89d317d0b1fbdcdc7e7b8683f607e59759f09ecb.1796741955.git.allen.lkml@gmail.com

Arina Kharlamova's UART APDMA patch fixes runtime PM accounting during
channel allocation. This patch changes driver removal.
https://lore.kernel.org/r/20261201-s2p-c03-v1-1-1db0d74a538c@mbzuai.ac.ae

 drivers/dma/mediatek/mtk-uart-apdma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/mediatek/mtk-uart-apdma.c b/drivers/dma/mediatek/mtk-uart-apdma.c
index bf242c4c262f..d1d3a3a20fc1 100644
--- a/drivers/dma/mediatek/mtk-uart-apdma.c
+++ b/drivers/dma/mediatek/mtk-uart-apdma.c
@@ -579,10 +579,10 @@ static void mtk_uart_apdma_remove(struct platform_device *pdev)
 
 	of_dma_controller_free(pdev->dev.of_node);
 
-	mtk_uart_apdma_free(mtkd);
-
 	dma_async_device_unregister(&mtkd->ddev);
 
+	mtk_uart_apdma_free(mtkd);
+
 	pm_runtime_disable(&pdev->dev);
 }
 
