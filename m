Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036680;
	b=IDljdfVzSunT//nigkY6/nWIXenEOveF3pTd7v+oOkws2CeSsuWImEDpqH3pAxFKHBY0
	 AvWd6RXWJ+ZlunTYgqfA5pGwoRqceQbz7h5mCIsl83LJCpaLMlAC6JZrDveO3LuCai4B4
	 yHCKr3MRZNcygxG5xgByd5o2b8ZmrZEpa/fmOlQWR6LcfcLE/gHKFRoN5P/1x50Dt2sla
	 cv7he1/HKai1+ZtyVvhMEM/Jot+uM6xdUfzYs3vIe5f3uL73fALDain5iLHCPfve0FfnE
	 3U/x0aH9+zn7ZtD9vwAMmuy560PES73vMcw+uaJcZqVOnJbkGsYmOJZPPgog1ipLlkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=B+g57B9+QG6D/l4+vxc7lfaHcaHjhUSvyQ9jkxBipgc=;
	b=Ne33dcMoNulV10TggGQLtgxiQuqe15wj1pdOOQcoz0VLwZGIKCEHT+ipxPE00ZEEAoT8
	 H2TyPGXD+g7n3xNESOIx7PFyec6T/tiC+CarOFp2sHtYMHDKg8fCtiGiLrZjg9LFv9hi1
	 h3PurqVOpa2yD0ImLOmlrkV/5HBcjlsC0E+V32t0kqpK8TZe4cnbfBQjJfAxAYJk6+ZXl
	 X0dB+ZaEwm35tIZMalTCoIGfdrx48Sn6a97kGn0ONj6B4fxfRpWmCPv+AEOX7edAGtmj0
	 t034xmYKhagjelcGPsKhPpIJv0aCx1kPZnWvgs9f4lZV81XDm/OzW+FwmllFVoOv8sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJHZRZqc;
	arc=none smtp.remote-ip=209.85.221.177
Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BAB6606A330
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BAB6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJHZRZqc
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5eac7220e9cso3981306e0c.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036678; x=1796641478; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B+g57B9+QG6D/l4+vxc7lfaHcaHjhUSvyQ9jkxBipgc=;
        b=oJHZRZqcRjILBPZB6ifI9IbCmCwFSiU2UGcZDwARFAJf6Jeh7mVACuEKh6h2NOOS4X
         Da472rBqPYgGlJNdp4Ww93YJZyJOkcwoToHPrQ/SrS8OaqgtGcEC3UrVUUzFMrqhPdZX
         BEr9L59j4clnPGBWdC8K9vD/0RN+deuxMyILq+CrhLHwpmTOgl7iu1cktAz8Zw9aPSfN
         Uaq5Hogw3sEIHqowepiSSjFQvjd3ZT6qACUXjXfmdzX5TMfhKOCO+LBIQB6FMG9cA/ch
         mDtaeOqiy1bAp0HSV6xhjMkc9yJ09dMbepdmGqxXqoqLt2E3T2Hxx/xDK+Sy/AHbUhAe
         K56Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036678; x=1796641478;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B+g57B9+QG6D/l4+vxc7lfaHcaHjhUSvyQ9jkxBipgc=;
        b=sDcmRK3vN+ZcpEC9xfB7TdA51RrH/ZVn7OJp2Bs2Q66JP+qXE3nB0oB3ejkitJ5B38
         UpC0skbVk95fv54n4atbSIEMKSOaKbkMdeyEDrDpDIOMI6TdveWyte0zNEt/t5xRYT6E
         YY8WjYca1TiamtYudSVthVGuQr3ksD+W8s0YSQsnEmq2xyl6uCXSXxZ7lyrnOh65HIvw
         UEbSjhRucCK7C+pUNRS7FYW40IQ4bWiwW1DZUsXpqnXzTfUXO3L6Z+e9Egi6cDBfQF5f
         jlSUt5gkrKJGD5g4mnoYkvICNUJ2WLw/o3XACyALPdx6kYLuGBCrPsZ1zqBqYY+Nypub
         RxRg==
X-Forwarded-Encrypted: i=1; AL+hErFVyv8RhfvndcYvEh5M4mtMXbPKToF+AttDviiHHch8fflokwnReKT5b7JMsresIk8955lDR9gY2hqe/Is=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FPSbWkHBLsvbliS3SlhbKuo1e9QuhdjNcaaFMoY3q6vAcx8+f
	o8Ujw3bJ5N4jXwdOlWld0msWB6Gu2U2tgcG5LwFHqpbzDYksTdp1cmSL
X-Gm-Gg: AZFdTZcQO4OkEjqTV0CcC4lk3BOPsmre23X+/8fkDya/qmJH1BBA9DciQRVIrfBINvM
	2UEZbYsx11tDkyNjWeFXvsmf2HDrX0ia+3A/sTj0vd1gOOncT3Ox1sVYF7Ii4XxHaGpteyfPfmL
	18jh+uNaNkwC5YUYciShjpJinCaCtXNik5dGQtH4VrHXiSnl//Pcwy2qefkX8LeWFpl2+mj6cga
	W6KyJ9dtm4Ij9LKrsqR76CmN4YujCaPfa2mA0t7wdk802Vj9MT+IqHu7KB4MloQfoyNfLLyN8fr
	1/dcuRD6kqs8d9n27ynhD86WiReDZKmVRPas0eqNm40Tr+JVFmIpegTqPf3Nf9kA3SnyqGuZwF9
	7WHeLGwKcd8htR0k2RBh1bfYi2sBEBBVL7XVqm515Fgx06nYhfIJHNeH4MxTqKieMT9b3CMlwR3
	kmCA9nuhtpO3o980aHo2mUZSMNbnywr5o8WqAEjdkuxpTWgBecYOUAiJuE3omGIBIfaHS3ETEZ8
	bpqPGR0t60qKzaI/+0NDrro/gvx+O2ahNQ7PSgkalFa7BUCS6a/FVI8theSV7piMBxQtecdPzgX
	/rTUQ1g/DA9NcI9JClsauIMQao/q7OcDKmU=
X-Received: by 2002:a05:6122:7ca:b0:5ea:fae8:e69e with SMTP id 71dfb90a1353d-5ee8aefbc08mr21024469e0c.11.1796036677913;
        Mon, 30 Nov 2026 03:04:37 -0800 (PST)
Received: from [127.0.1.1] ([2804:1b3:a700:1033:3e5f:a53d:1122:b984])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e0686b1sm34636961241.10.2026.11.30.03.04.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:04:37 -0800 (PST)
From: Leonardo Costa <leoreis.costa@gmail.com>
Date: Mon, 30 Nov 2026 08:02:47 -0300
Subject: [PATCH net-next 5/5] net: ethernet: ti: am65-cpsw: Enable
 10GBASE-R/XFI mode for J784S4 CPSW9G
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
Message-Id: <20261130-v1-aquila-am69-add-xfi-support-v1-5-d2a3ca4f284f@toradex.com>
References: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
In-Reply-To: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
To: Vinod Koul <vkoul@kernel.org>, Roger Quadros <rogerq@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>, Chintan Vankar <c-vankar@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Nora Schiffer <nora.schiffer@ew.tq-group.com>
Cc: Matheus Barbosa <matheus.barbosa@toradex.com>, 
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, 
 netdev@vger.kernel.org, Leonardo Costa <leonardo.costa@toradex.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796036644; l=986;
 i=leonardo.costa@toradex.com; s=20261001; h=from:subject:message-id;
 bh=sfXiKMjJDPdO4rCnQ3Fzcb5U9yDy/J53gE5uaK4BNiw=;
 b=UDpkI6F2guUg5b1YZfE34qSnOfv14J69cgq82Nz08QbyJa9H/EhvdIVoSkiJ286/Ol/ylxlNE
 QLaDjsKey5EDRs5e9ErKUSHmaX/TRdPeI7QKqh25/VJJc6xeOMth3pw
X-Developer-Key: i=leonardo.costa@toradex.com; a=ed25519;
 pk=4xvoVLDt+NxIz9D8BJHhT0fD43Ig6XgSDw4jRN/gHzk=

From: Leonardo Costa <leonardo.costa@toradex.com>

The J784S4 9-port Gigabit Ethernet Switch (CPSW9G) supports 10GBASE-R
(XFI). Add 10GBASE-R to the extra modes of J784S4.

Signed-off-by: Leonardo Costa <leonardo.costa@toradex.com>
---
 drivers/net/ethernet/ti/am65-cpsw-nuss.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/ti/am65-cpsw-nuss.c b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
index c49e3db7f5852..6adf4c6a8ab72 100644
--- a/drivers/net/ethernet/ti/am65-cpsw-nuss.c
+++ b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
@@ -3566,7 +3566,7 @@ static const struct am65_cpsw_pdata j784s4_cpswxg_pdata = {
 	.ale_dev_id = "am64-cpswxg",
 	.fdqring_mode = K3_RINGACC_RING_MODE_MESSAGE,
 	.extra_modes = BIT(PHY_INTERFACE_MODE_QSGMII) | BIT(PHY_INTERFACE_MODE_SGMII) |
-		       BIT(PHY_INTERFACE_MODE_USXGMII),
+		       BIT(PHY_INTERFACE_MODE_USXGMII) | BIT(PHY_INTERFACE_MODE_10GBASER),
 };
 
 static const struct of_device_id am65_cpsw_nuss_of_mtable[] = {

-- 
2.43.0

