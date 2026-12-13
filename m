Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145172;
	b=LdUAWTE3jFPr0/NR9h6hOgjjIQmPMPgmmJLsERLtgtxvsPTkiqhQEKZNqRpLmpwPXsLI
	 7f3DtODEImMR4a5NsCr7D85VPz3Ifc/ZyjAs0IYVL6Wtg0XjK51YFAU1KU1WpSxp4H3HF
	 +5/gpHdjHpfEmYwfjdDasBjNLYlN78RKC/HjqVHz9pgAcsJyYt1eUSgAX7a4kUyPOEQGv
	 F9bprjrILaZ2q5U4qrQA7ofzXfA6R7sfx5HaGxYEJvGI8/gMLOO2qKX0GShzHWjICstiL
	 tqjC4vppsrxeUOdPfhEDGJO8r0XGKXtr1Vl3mP8mWarGDd44HZqVjLgrMlSKsn/mxgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=C1m3Y+c5Ysj8zM1zirgruOtnNHX9Qv/Ao8zIIdyjcVU=;
	b=z8av5l6RbP4rDTYHt4Vd3POp6OPk3R6QO9+W2ZbTDiyjImEi1e/O+NRdX8tsRBwGkTId
	 wzwncJ52qE8zv2lx/2EH234PCR57tptkrL180nohmbj1Y3EagpUTmYk+sbWG6TvAFyIRT
	 GPsX31r64gFnR0ZTQF2z109AHO0pP0Xc4iibMhnTa0EAiclCdMDaOJs5BUUO0eMW1zBw1
	 N/3yeVTgC0heVhHMScqC7FnyFDXWmhVaCj/5o05kP6KL/0+LbFQP6NJbGr7mOmHxzd4d8
	 uGor9/gIde5g1ScWiDBmgbYbTbScU/T0d4ycInAqKmPB1iHdss09RKlhWtdL5tqptqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oK9eRn4e;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6CDD606A6A4
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:59:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6CDD606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oK9eRn4e
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5872659eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:59:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145171; x=1797749971; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C1m3Y+c5Ysj8zM1zirgruOtnNHX9Qv/Ao8zIIdyjcVU=;
        b=oK9eRn4emz1vsYoQsibsdMDrItmVTfS4FDIimnZM4AcnnY9CCe+TycHckYo2K3LNQi
         xl8RSaUUg2UOgeJP1/r8PgAUYWgAUy44d5uQKxvTJE7CJDRqwBZlGmxquKn58tNwzYPM
         IQKx8cCqir4yQb9RerbaoWJ51If+MV6egdWsDczB0yNVDS8R2oLECFFNRT2MAZfNJ21e
         yZ5eBW1aJwgrwte8ChgWq63GLso1Lobjkvikcr0Ckti5BidjDPkleIsLKw5FowvlMFnO
         CEFZdcTq1hVE78mR2+nDtFvexKDJAq7vqT9IGJYD+7N0OC/IM6p2m9TYB7WadZktkMv7
         RBNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145171; x=1797749971;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C1m3Y+c5Ysj8zM1zirgruOtnNHX9Qv/Ao8zIIdyjcVU=;
        b=pk7jhSqRi1pineQN3RDhYiDsJsjkC6EtZLW8NvmLwhDC3CgwHGdY6936PnE6v0C3XO
         uZSy+hJZ0G2Kk7Hy5oue+DUk92utg5Z/mAbcPaF2PYvMBdTm2YohQDSnTQVLE2wI4OE8
         4BvbiQEUX3mbv7R4CItO8zpC1WjH+hOSV2uNjFpDn5qrUW6Zn07wmGo6brCxeCuDW2ZY
         +Yc/7bFkMoDx5VMB85iwK/P32nIf6kSR2NdnczbxLR5HjIuLcOhhdTiyyaD32mdbbcgq
         0CgVYLqM+wmFrqe+Y3MAsymy5ubePnLcuBP9ZjsjAI77Vae7Y33D1NwnxEaMn/KQCYIk
         33rw==
X-Forwarded-Encrypted: i=1; AL+hErGCYjLuAbGffYNE8e/CQ3ZGGZlxrqb6ELJilwo67kU7PWAlyWCH2kIoFA5d4qwjVpWaJumNB6YxYgy1nnI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfY1Uw66a9QD7MJocj7o4PYnbDrv2V4zDxoVq2U5eUpyPCqZ54
	fUotZZdvw1JGoLzjeBp7rga5VSFWgDEr+9f5u5+7mMVgLi0scnCLALjl
X-Gm-Gg: AZFdTZcQbmZSvfKd7pTLAJ8Z/DOj7bbMiBtrxviCR6XU1/cf7qsUElMHkdCyojePlvd
	73MR8HFOPM7B8v+kjoZJ0zXgYBUWV1k3vFmPjj6qTt42ifsfb9K5lLvjfklp5SAoVOopn3O1SOT
	sInADlm6pS1DxR3Kk+2o6CjHqiWdfmeSnUgiL3CH/1D9IrDSZEeHmcSzq2ltbnB4fNp1Ia3MX18
	dMwqMoqjuFM4naxtRiLiJKSdrJ3yaIm1CF3695Og/c1AoGnsMmZ2LOo0V6yMG3ED88C68/5Riop
	IxcbrHosiHNgOsBHJNqObgInefQd9iKYsV51qxvXo1XyAPMR8VrRUmrhg+gP/bACMZPMFyHgrHT
	F23deStWUjSoBP3C5HZ39++2n+q1HX/yK0+GcwK2mthlkblOQsLZz4G3paF7RjwAwWTz8djpT4u
	dvKoP+pqwSmbC8o9FueYEeSI9r/R8bfWsZVcQNEFG4tyLqwr/pIvLX/xrpWdh+mCzf+ue5YIZrz
	alFPeGfrb9w8iLcPCYr0W1+kYGa8ggStQcO8wI1tuIUqOBRT0yfyU8OKM1Pm6iArd7kvICIJInd
	vcAd0sV2pqHHkgtZ5fyZrQG3O2bYGs/dwA73p2l/LZb1M+B6NKsn9kiRe9ELgZi/WgkbDzO7I3o
	o0YkQawhPuoO8ar9ONQ==
X-Received: by 2002:a05:7300:190c:b0:387:5d44:942c with SMTP id 5a478bee46e88-389fc9365e4mr3312911eec.16.1797145171014;
        Sat, 12 Dec 2026 22:59:31 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm16782333eec.26.2026.12.12.22.59.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:59:30 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:59:12 -0800
Subject: [PATCH v3 6/9] pinctrl: pef2256: Fix firmware node reference count
 underflow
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
Message-Id: <20261212-pinctrl-fwnode-fix-v3-6-17b2f02d030a@gmail.com>
References: <20261212-pinctrl-fwnode-fix-v3-0-17b2f02d030a@gmail.com>
In-Reply-To: <20261212-pinctrl-fwnode-fix-v3-0-17b2f02d030a@gmail.com>
To: Support Opensource <support.opensource@diasemi.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Laxman Dewangan <ldewangan@nvidia.com>, 
 Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>, 
 Joseph Chen <chenjh@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Christophe Leroy <chleroy@kernel.org>, 
 David Rhodes <david.rhodes@cirrus.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Nikita Shubin <nikita.shubin@maquefel.me>
Cc: Bartosz Golaszewski <brgl@kernel.org>, 
 Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org, 
 linux-sound@vger.kernel.org, patches@opensource.cirrus.com, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev

pef2256_pinctrl_probe() attaches the parent MFD device's firmware node
to the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() calls
device_remove_software_node() and fwnode_handle_put(), underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Drop device_set_node() and pass the parent device's firmware node
directly via pinctrl_desc.fwnode instead of mutating the registered
platform device during probe.

Fixes: 37c646dc515a ("pinctrl: Add support for the Lantic PEF2256 pinmux")
Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-pef2256.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-pef2256.c b/drivers/pinctrl/pinctrl-pef2256.c
index 868ea33bec3c..38b23282d04a 100644
--- a/drivers/pinctrl/pinctrl-pef2256.c
+++ b/drivers/pinctrl/pinctrl-pef2256.c
@@ -15,6 +15,7 @@
 #include <linux/pinctrl/pinconf-generic.h>
 #include <linux/pinctrl/pinmux.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/slab.h>
 
@@ -277,6 +278,7 @@ static int pef2256_register_pinctrl(struct pef2256_pinctrl *pef2256)
 	pef2256->pctrl_desc.owner   = THIS_MODULE;
 	pef2256->pctrl_desc.pctlops = &pef2256_pctlops;
 	pef2256->pctrl_desc.pmxops  = &pef2256_pmxops;
+	pef2256->pctrl_desc.fwnode  = dev_fwnode(pef2256->dev->parent);
 	if (pef2256->version == PEF2256_VERSION_1_2) {
 		pef2256->pctrl_desc.pins  = pef2256_v12_pins;
 		pef2256->pctrl_desc.npins = ARRAY_SIZE(pef2256_v12_pins);
@@ -327,8 +329,6 @@ static int pef2256_pinctrl_probe(struct platform_device *pdev)
 	if (!pef2256_pinctrl)
 		return -ENOMEM;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	pef2256 = dev_get_drvdata(pdev->dev.parent);
 
 	pef2256_pinctrl->dev = &pdev->dev;

-- 
2.56.1.987.g2ec0ab4260-goog

