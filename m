Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379416;
	b=of5iorz1GMKT6z4JVsbZTbveY1IObgE5QDbEIQAcXRRKQC1tdNpJJcsFQeKrxTMWEUHG
	 1M20nYPQecbyf5K8YQvuu2B2Dm5r03RjQNRtYmW6lSgfpqVhpDHHco9gA5hZqZeNtGm/3
	 5AQpjFQgqtlwWWl6IYBi7roaoTee/pqDZtJBnuZjbrhFo1bqpm9grbKe9OjLrJ9RHBHFm
	 tJ2Ky3o/BXE/pdHgO35w7PRWjwgvMzx4I8TlblTDhm5TC+cdsVT6qrc5cXdvEBCT5sr3U
	 Hq3fashLhHH1gSLHJbvVqAnAMrpdG+5Cs3InPzurrm8U8q3kbjz3gO7vOVkBEoj9bcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=qfhMi+suH1f633UbmL6BwlNYDp9ysOIqbWGZlp0om5A=;
	b=VjBI+pK+8tuWgcbZ9YJf9vKJ+qsrcxsyePgQZ4ygbr24PbuU3DtYLdCUNrtI0dByQHWc
	 uBg3HJGfE8FVk3SuhxE0I6z8ejoJFQf6vLXJ5tacxXHjFHHRNY5emRCzt8kYRpohDiIZ5
	 9ZgxOaVKUXQalxcWO9yyqG6HsuKizQWvZUt0lrjGmY8ULMnOfrhD1YdfmI22oUgTw4fVG
	 oC3Tm4OanJJwMQvTSlN9M/Vga2Li5KXfyNskyU0gW/BcPv2hIgcAQEPreB/HGobGWDx/T
	 U9n8ea+L8BwfXVE89oPIMd71YJJtojJxbG7oCaaDKn4W/i1q5/WHu5vm9LhMZyQtrdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=alnkaawW;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5979C606A336
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5979C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=alnkaawW
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-48e9476e26aso569982fac.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:03:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379415; x=1797984215; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qfhMi+suH1f633UbmL6BwlNYDp9ysOIqbWGZlp0om5A=;
        b=alnkaawWgnapJxixJOOYK/cS6fDqysDhSgwT7uAh8h/9x0JEheOE9m6nayBZd7XIoY
         ZAfiRmXgUCBLXVDiFm0G33wvous8XGX2GfyZsiDtnt32k1UhCbb9R9UP+Vi4qF8q65gA
         3FEu24NjqTKRAGSdEbcwuwc9+fU8f5sMS/jQNbePenzwDiIVoklW4EoKH/IhQocLBhU5
         MQZ175zcL7RBBTcDKt2AVU4sG47XT1XzuCvC6ydO5Akb2wUX4r74uMXHxWkLx3H4VELw
         jY5CKfgC0zBR+ut/9MXBQclnPXe62bXPwXa9TAxI37vJHEsrFy0smBX4vUBp6fFJN/x/
         wh1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379415; x=1797984215;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qfhMi+suH1f633UbmL6BwlNYDp9ysOIqbWGZlp0om5A=;
        b=EVl6gIDjKQhlMcIXdhVBFcjlWstSC6xQlYvSatc9kxNWRTkBZU5X6/WL8+DLzRiASi
         If7d2ugPmJUAxibpbuekIGfLsVFkmbLT01GHR+8s/TFOUcqWeIHwE9nVI6u+V6mkLbza
         szxTljDHG2TkjAdx87U+HhC8pDLpKX8A+wGGfl1KQyUg+4RMuwdcO8C0serAc+1eItz8
         v35mlSdJujoJ+5UcRkUEQhi3BuByw1fieR12cpaPZaLNGWmubwvXkOGk35ehCGwJ3sGK
         TLtU2uBe4NtmH94Xt/X9vhVoiEvdgRy9IUyNSsa5nbES6m7wfZNvOWzixoU6lY6WRXhC
         C0mA==
X-Forwarded-Encrypted: i=1; AL+hErEVD3ESEkzIdgmPBqo967WxOgOvRnfYsC+Bfv5qlN/Lmcku6qlySdzrTTqYTYB3vkmR1XjbEu2Hq17CIr8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBjajrfPu7E4Plf6rFdko5C7hxAfoUo9WViHAYX8G2FldRLxRM
	95bIwf+OFny5JiysWSQ6RPOIRSzaAbEQ7s0+t9Sdq7xobYQGyQEE7a1n
X-Gm-Gg: AZFdTZdQhIby+2gT7ZomC46BC62OuRhZQMhZAKUSfPxdbsheKyBMheOLePQZqF0hsrO
	W4S6A1AolIvznMTbmq6VPoex1N9XfT/5tfEMm7z2Do/LLs5+kIPv9GU6g97B3GEK2Xq9N3M3dIK
	hitF2gGn6O3JEelul4cIxz07miRb+nzE+lvywZHZJI4qMSXmqvdh0IzGh1kDeWbxTWC20h6zhd3
	JScjTJ6krbnnPBqohDph7LthwPJJF9qbtZuo9T/ilwI6s7DM+ZhAJGVCcwknZily8Yr9bdqoyN9
	02AteFhTAfj28vETeZ+h7bRQjFBKrJS9q9crqTS8XjYpWd2IV5OIAd/J+m8Mt11LK6gtGd+AQbC
	hyWVfEvToVdNZ+K5pKdgF0uWmxtIfn2nlPhAHjsmzVDpSTCW+MzAeMvM2Ly8TXFHnIzzpdTlO1j
	PVcBSCPB11BpfYhfRKfb6mtOp5k+yfoq1+VoCcLaTEQ4pzlQLXjBPbrZQfXNQUle1ryyJzf13x/
	B562iJyqfCtOS++LQDdD1ZJnSsXbJNhjotN9npioANT3H0HujHmeYyybet1MlEa2Bs/9zybBIas
	6XqId0CHqY8LONKDyjM86ByyHBBRvYPkjC2nfw6PZdmvwHYPrCt1uSnYfZDAh2uhR9kXelAZAoe
	2x59hbbp3lX3FpTe/hySCZifbrHVSvfH9ySglyAeccE3e9x1l5elaFbA8Snrfwe+eV37KO5e22D
	JeMRtbkNpJ6tirs7HExGM2fn12/KfvUJARtH+KLWgE8zBnAH+RQUEyIlbZfTAmmoXNt4U2bV59N
	Wg=
X-Received: by 2002:a05:6820:907:b0:71b:8696:f9ac with SMTP id 006d021491bc7-71f586cc336mr843733eaf.1.1797379414661;
        Tue, 15 Dec 2026 16:03:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm1069285a34.0.2026.12.15.16.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:03:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 17:03:03 -0700
Subject: [PATCH v5 04/16] dmaengine: sun6i: handle the last partial
 interrupt bank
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-4-71b695390a7b@gmail.com>
References: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
In-Reply-To: <20261215-submit-sun6i-dma-lifetime-next-v1-v5-0-71b695390a7b@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Arnd Bergmann <arnd@arndb.de>, 
 Maxime Ripard <mripard@kernel.org>, Jens Kuske <jenskuske@gmail.com>, 
 Jean-Francois Moine <moinejf@free.fr>, 
 Robert Jarzmik <robert.jarzmik@free.fr>
Cc: Hongling Zeng <zenghongling@kylinos.cn>, 
 Chengfeng Ye <cyeaa@connect.ust.hk>, 
 Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>, 
 dmaengine@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Sashiko <sashiko-bot@kernel.org>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.17-dev

The number of physical channels need not be a multiple of the number
covered by an interrupt-status register. H3 has twelve channels and
eight channels per bank. Rounding down the number of banks leaves its
channels 8 through 11 without completion handling.

Round up the number of banks to visit, and stop processing the last bank
at num_pchans so unused status bits cannot index past the physical-channel
array. Use the controller's configured bank size for both limits and
the physical-channel index.

Fixes: f008db8c00c1 ("dmaengine: sun6i: Add support for Allwinner H3 (sun8i) variant")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/20260706065650.34B131F00A3A@smtp.kernel.org
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/dma/sun6i-dma.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/dma/sun6i-dma.c b/drivers/dma/sun6i-dma.c
index 885cb237b2b9..9533f3bdb949 100644
--- a/drivers/dma/sun6i-dma.c
+++ b/drivers/dma/sun6i-dma.c
@@ -589,12 +589,13 @@ static void sun6i_dma_tasklet(struct tasklet_struct *t)
 static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 {
 	struct sun6i_dma_dev *sdev = dev_id;
+	u32 channels_per_reg = sdev->cfg->num_channels_per_reg;
 	struct sun6i_vchan *vchan;
 	struct sun6i_pchan *pchan;
 	int i, j, ret = IRQ_NONE;
 	u32 status;
 
-	for (i = 0; i < sdev->num_pchans / sdev->cfg->num_channels_per_reg; i++) {
+	for (i = 0; i < DIV_ROUND_UP(sdev->num_pchans, channels_per_reg); i++) {
 		status = sun6i_read_irq_stat(sdev, i);
 		if (!status)
 			continue;
@@ -604,8 +605,9 @@ static irqreturn_t sun6i_dma_interrupt(int irq, void *dev_id)
 
 		sun6i_write_irq_stat(sdev, i, status);
 
-		for (j = 0; (j < sdev->cfg->num_channels_per_reg) && status; j++) {
-			pchan = sdev->pchans + i * sdev->cfg->num_channels_per_reg + j;
+		for (j = 0; status && j < channels_per_reg &&
+		     i * channels_per_reg + j < sdev->num_pchans; j++) {
+			pchan = sdev->pchans + i * channels_per_reg + j;
 			vchan = pchan->vchan;
 			if (vchan && (status & vchan->irq_type)) {
 				if (vchan->cyclic) {

-- 
2.53.0

