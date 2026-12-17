Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528247;
	b=FP/AS+/Q8oMMY0v2B3btu3obZgwhZX1l+nCmd7y3UQzS3jG4Fh8tBWclzcYLBnNzG8x3
	 E5a4205DU26lyRtRkTKLlRpIwQSp0cb98DvDAE92YyDLuNW5b6B9kGSQj84UMwittvCsQ
	 4LyHA7AqwRf2arpg+vRvhaWwrVujTXV7wbQ3pUQpB1PWlot/aEet1+WNbTaZTnocQyLPX
	 NVl4yD2MHPEYrL4p+T+24Cq41XnwZaaDTnj5DEruKpLYpZqlyJ5+oGEtpCPB9IReyhk2v
	 EKLH+B3WyhjanXM4KX3TlIrxsrgIT85EVoPB62Jabz8THbqs2K46ZFXJjXkrdV6m3Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0sgdjBcT+EqupV2bUwwNYOfC/vuMDTwwmj4o2nytR2E=;
	b=l0JIQZEF5L1Dgy1xSmUZop2uy2Dhm9z7SJ9C2t6AVL9qYrLhXbW3n3W5KazMmk+rTZFj
	 KA45t8mU96GQoyP/XuuScOAeNMfSAN6cKkp2zXFzgPRqdQGJz6o5K0C8zop0VacVmG9Gq
	 QfEOty0nxY+DCrnwUGu2bz/IpVcNFcKON9keieDhb9rDBHvOdsESfmt4aHQDeTHGwApS/
	 1YyFLedkALVRffwMaNhpk22YO5LB7WCOjkaUDUN20ty1768mhXVus7gS/03VK7NgDcwVm
	 jdOsnxjezv+cemONop2OVSees17LmnLVGWh1AsciXAKbDjpLqrLPPdU8g+Q0pg8zadQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=L6gIvCA4;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1425606A680
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1425606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=L6gIvCA4
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so7633455e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797528245; x=1798133045; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0sgdjBcT+EqupV2bUwwNYOfC/vuMDTwwmj4o2nytR2E=;
        b=L6gIvCA4XhCDTGuMB2k71pxepcBGY6I5k+0FumIh5hFiHQQ3xYLH2yDjU7Q5R16JZZ
         hEK2qjFnrHvq7XOdC2NSzEHBr+SaG508IzlMgtmxIRJDWgm4RqDJ1YXeOCyCE4BzWw1/
         CKJqxnUyPO+avHFJJsRi5bYv/BYMGrEbQyuZa9FVw1HXWpnQnwjDSfOrSynUctq1FCHn
         /RZyzLJJUfDKOvZYY4dyhKng6sRPasKzP4c0ruIJY96MRa1jk7Qc/zE+gqSj3Ea/aho5
         Q2edcw3YRkJUT2ZQgpUZD4BeGW3yAFJEW4UNQ04sC4LFfSbe7JL7v8Ilda72sSHifCi7
         j2wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528245; x=1798133045;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0sgdjBcT+EqupV2bUwwNYOfC/vuMDTwwmj4o2nytR2E=;
        b=YY5Za7vFa9GQUMkthS3gSms8T2FoDiNTUcsTihpswYRaEysSezhJYFjIJmYrqlHfIW
         gnnqA1V79EC2b8dqvD/uw3jHL0CCG+yaFua3DEPoNK+nxD6+So6USvDUycYmEJYG4L6L
         ruMcKSF82f3c4kqj9pENxUlml+ktPZ06OFNnTHn3aMx8395qC91KfpXyiCZn3KhgMEyT
         EEAMUhIDZWGPPTFf0Fpgvtryc+iQvTRQMHq34JFsuRcQRdQs5GtGI9OE7KduTcN1AfC8
         LzVCRCa+7zbFBpvuyEk8AxjuosnuRt0PLMZXA+J5fQcU0Tv2A9dumXNVlVTlMsbdKhsD
         aqlw==
X-Forwarded-Encrypted: i=1; AL+hErHWLliz0ub8HhAdI4nU0cYxLztW+0HD1lKBkiApN9n2N1Fyj62SaDyhS4rNlnWOVWG4H4ufrBfDAdlelZ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uECDU+4ZCim7BmWTuII8iONm0pohj3171wUaODkKCpdnLRZ20IO
	D89jJCCeBYPBfdiPeHa+/0kMvecM75fzb7eoMgtU87yQK62++0TKzNx6rlNl+MwvIQ==
X-Gm-Gg: AZFdTZeuSthe4OrLo0c2lsZH8gJWwNxTupu2i5ar5k1JdBJpqlIG7Vu8oZPTFeA9jdC
	SzFu+OvYZS03jzzVeiZgBvYQ6bq6bijoACewAlzZiDMF/eiTKRhSBBLUxrIzzpgu0bSk081/mNh
	coMnRaDx1QAjKbCgvGIruJOaBJjukoAtziXaFr2YWXfdV1rDs+3SQTrAIdb6nlOR6fePDoBEIYd
	75hWEtxguLl/erbrP+YZcNUu7eK7Q8q4QuHB9/JznaswXI7YEvoXmHVh0m5fvSxswV4rLqFvPN3
	C+IIDFUjrhdSDDiZZW2Fy0rT3ITk9Wwh40eyTRTNbGpBqGQtDfmXlP7iO83rVwUpwsh4xijGDxr
	eZ/hbQXkzoikCrK1emh6dfMaOynC3wHXKccU9E8yAu1lt6D0IH1pVybFGY24KBFS6umVHmVKwez
	436pchsR9SUiyyH7NDuqgLvqhmg4P5vf2AMmY3TJhCfpyuwHFk25uU45OpG6J86YorxW1RCvk+V
	z/V+gP8jnh5GHxIQc+crU0M+H6xcIsvMhodG+X+YoQmwJ6OCsGVnNMko2opwpOOUm9m6YoFa2eJ
	vaB/zHBSnSOYy14eiKFA4GpDRg3n/zFe66pE0qZQkFFUjAj9FPXvZPuJ7OOL
X-Received: by 2002:a05:600c:3f14:b0:4bc:2f60:29e4 with SMTP id 5b1f17b1804b1-4bd9e0ec4a3mr50956305e9.34.1797528245265;
        Thu, 17 Dec 2026 09:24:05 -0800 (PST)
Received: from [127.0.0.2] ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3712e39sm3531625e9.5.2026.12.17.09.24.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:24:05 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Thu, 17 Dec 2026 18:23:37 +0100
Subject: [PATCH net-next v4 2/6] reset: simple: add HPE GXP support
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
Message-Id: <20261217-umac-v4-2-5b09ed224277@9elements.com>
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
In-Reply-To: <20261217-umac-v4-0-5b09ed224277@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Po-Yu Chuang <ratbert@faraday-tech.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1698;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=AUvyXBcZ8lTnQTKZZ0Cuj+br0zAke3frg/4LHAHs/kU=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrJBqmOY/oamF47u/VluKzm8jfJAUWXQoWf1BzV
 xK3hMEkbEGJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCayQapgAKCRBimpLMgN6T
 y6i7D/wKQeMbG9Mq+nZi55EatxbeBLDu+58iboBh174SJ9vycIvj7fQ2RUJxtULW8pPisQTegRg
 Mhm3EBcXBa3TWCNfMKgex5Bk+HpnxPmSSSoacJJvVrEK2Qj1OXBcee169L8uBO1D1uvU/abWnPA
 /BdKSxlVZpOEEOA0GqKUUNpDDM/jkO8LnQ4RgYVgN6p+5phqJINcIkjTvmuOKIXdYhl9v6LNYos
 Cn+siOB7NwGfhuyP2AjeJ048f3wLkSm17JEBn3p0Sbhxcf7tUR3xsl9jTi1o1M7zCnt0FLxEoej
 rB7uZNfhzAoyCicx0YMGdRGu4AleZnbYYi84vF+zSDlSSHYP3GT0tps2huxRD4s6hmuCy7DuVMk
 o9dl7mcGAB7O+d+9HrGeLyC/jaEgFddSoBN3Ob9P//vaxY34fgc+uFSqDeohAba2Lj2ER2wWSN1
 l5s35WJNnLUaIUVvliDhp9l+s+8RAuL7gViwQe72hpoUXPGYw8gCxP9EkVSYx5pMg7CgJnY5TBJ
 wScstr/l/cayVxYwXVXLMj9Mk6YhxtCcRZw+OQf8WSxxHR8HEMkMxFi5CCMa1NXy3fq/43gcUTi
 5oJsge+c0VssNIJWk8kyVBkUTtR42ATXvupMpI8Uqt9jCpxAKiggOG8WP1G441A1lkx0zC5HJIJ
 LeIrXq0VS/a0jTw==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Reuse reset-simple driver for the HPE GXP reset controller.
It is used on the GXP SoCs for the UMAC controller resetting.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 drivers/reset/Kconfig        | 3 ++-
 drivers/reset/reset-simple.c | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
index eda9c698a95f..fb20f52451fe 100644
--- a/drivers/reset/Kconfig
+++ b/drivers/reset/Kconfig
@@ -297,7 +297,7 @@ config RESET_SCMI
 
 config RESET_SIMPLE
 	bool "Simple Reset Controller Driver" if COMPILE_TEST || EXPERT
-	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_REALTEK || ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) || ARCH_SUNXI || ARC
+	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_HPE_GXP || ARCH_REALTEK || ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) || ARCH_SUNXI || ARC
 	depends on HAS_IOMEM
 	help
 	  This enables a simple reset controller driver for reset lines that
@@ -313,6 +313,7 @@ config RESET_SIMPLE
 	   - Allwinner SoCs
 	   - SiFive FU740 SoCs
 	   - Sophgo SoCs
+	   - HPE GXP SoCs
 
 config RESET_SKY1
 	bool "Cix Sky1 reset controller"
diff --git a/drivers/reset/reset-simple.c b/drivers/reset/reset-simple.c
index 85e3ac55cccf..d1d4c471b181 100644
--- a/drivers/reset/reset-simple.c
+++ b/drivers/reset/reset-simple.c
@@ -155,6 +155,7 @@ static const struct of_device_id reset_simple_dt_ids[] = {
 		.data = &reset_simple_active_low },
 	{ .compatible = "sophgo,sg2042-reset",
 		.data = &reset_simple_active_low },
+	{ .compatible = "hpe,gxp-reset" },
 	{ /* sentinel */ },
 };
 

-- 
2.56.1

