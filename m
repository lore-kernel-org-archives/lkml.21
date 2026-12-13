Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142523;
	b=1d5CpECkWvrR7HTV7LyOLZ4dSQmmkWhFfCjhSXV3ofMu1/qEvSPzY4u0rw1bV1Njhgl5
	 cVsPFdLA4tRGbvHIMzCAtTN7GSI79v3WM098z5i9o2Uu3CIxvD8HP551geM7K8KjJ21Rl
	 qieLika+s8C5ZWV3lQuGWmJaMVuYnjBDbbOZfPOkkRwXgqbERBj3RWwBzKEs9Lglpac/m
	 CQvCmogOGrV2PY0yAOoeRMFTeXJ1zW9+bbZoTszRX4nNqdiBKsK8oSwdeIdBdOWELqX4U
	 wfH6OGHMSkHpJLj8kmc9nroIH6sKzfUB0pyjZh10N7tb3TmT+iP0l2AzZ0euz3+T+rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=C1m3Y+c5Ysj8zM1zirgruOtnNHX9Qv/Ao8zIIdyjcVU=;
	b=SLTUe+oSywWNfD+DzbSyIDS6wlqWw6ny7ADe9tUIlrEEtQ3JG0wToRcY672PaIY9u1zA
	 JsJviYC5mwrTSA8PYXdYnSYiO9ddv540FLV2M9K+hXrBs4GqNrJNzIfGrCwjsmFyBGwVl
	 jwxnuJdj0f2ryKznDDFe4rZcG/6urX/b0yxqgqCFRzAcr5yKp0une4+7QtZv+VTuZrOGk
	 J4pGUq3/016FE1dMd6vnwcTbRwvc9xsI4sTq7ZdnLoJnvQGclEu84RAXYnPeorVYpN73q
	 yoDldun7KeWpcSt60AroYO9b1S1ThhgVGnN8jDsQ2sih9PyvP8p4so/NbmysVn0fK4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WgRqzp3o;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B0B606A6AB
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28B0B606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WgRqzp3o
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso4872614c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142522; x=1797747322; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C1m3Y+c5Ysj8zM1zirgruOtnNHX9Qv/Ao8zIIdyjcVU=;
        b=WgRqzp3oONGSCkANRZ1xRwJgtV2nQ4GnuquB94BGwHN5GkHuHti6oKjc1EDkXmdIxD
         Etzp2OfsPzdPEAg5a9W7VGqqf471WrxGTyMYNmlDMl6y6q+qTMmnhB00llYgg/ecwYQe
         J+dT/QbWDp1Lt6cO2QUt2QWUSMkQLw+kJ+A4nmM2Yt1iJrIAgiuEW3DvCXpXP7p+372k
         YPpCwnAjiW0DSzZpAye57V78EkVFEj/ructzWljHAjqdPFkgwHeYEZH2iAyp/rYvCqOU
         LE6a1yr+WK7gGIaGaXAhg45nyWRNApyVpqBgEl0i5SGOMaYXJDYj75DnQfBRIKiBRqos
         DALg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142522; x=1797747322;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C1m3Y+c5Ysj8zM1zirgruOtnNHX9Qv/Ao8zIIdyjcVU=;
        b=kOKZBWrmzwSHjLJbpU/Irnvo0nrPvx6ksq0bDCfHxEzkIGnaHyghwGK2SjOOSzExM7
         T1MoE/R3ysOm+mxMZjxriRR9Q10xy2PHqOTGw9gwy01sSbtJgcrBY/CVaairDvCAbyXY
         E9vJxzdNaJjfSIkUZJhD0TEyEkYUjX1MFtK966CJ6WxTCTLoVQ4A2+TlRoTRjICpX2JL
         Pg9SPG2LoxfCa02U6hfIXkLaRvnOc0ZNCj1aayTGhtckfzN8rFjL9sne+g+FVCmhWrO3
         ykuJJ9MONoD0vQixhEcrxVharyf22ntPwLpMwm3x/dkKPu4XYYbmytKjFR80NhEDQifr
         1qRw==
X-Forwarded-Encrypted: i=1; AL+hErHNtSUb4VF1TfKc+/g17SrhnsA2OBmIz/V+hBhF9fkKM6Q1kRwIUCPO9hHbQajhzuWUKtbO12AYL6Y+MTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqoS+nYmvHKZ3QCGDNXs6ERDepRaiWmyr8PSHJ5ek7nZg6DqFp
	UdLOYz2wEHrjwf8tTNY8d21TwuUPL6XZUdXt/Tz//E/SkURlXVUv7JF6
X-Gm-Gg: AZFdTZcxlZzgUU6OxbyEyoo2djleFu9HJd+NWaqacefd8pp16IJLZIGXO7Gz57lLs0X
	zGVziyqkZQQe3xO9eQqupta4+3uc/mjmr9DiJ22Aiavd0RAdVDHYMnv+IUvuuEFskxopqwsDeLj
	xkIB6ksX2cQZ0mnBwgfknwKi1SjY7YlAjgwvMAEu83FrUQg4i97ryZ+ZwmJwDA0TV0B5frjw3sh
	hZEZaRyi2Mcavljt7KQH2qcOr22S1hZdHaguGlwQevA1wUmVI9CBocQTVTzBMcibX1QsbzvqOHh
	B2MNQR5dJNV9Qb2ozHHNSkI9SR92g0B96tahE+DJFjLArMxKuOW+jMgvs4ivJU1kByPb2YbnxS8
	4Uy1X3kobvuQ3Y56G49aFrRNXK8JlMQSyV3bR9AAY5qECClMYUpGkB3aL1h9G7v7StwJpi0MMem
	TD1e637TZqWAxjhul2OY1u6OK03HV/b66qeoBWjT3Uw/QKIoscUEPOZLwAQHJ/hw1Uu8NlJA9eZ
	J89KAY/6i2GfAJH2HsVuc9b8H1pEj5+8EcmQ4z+VCSmLRjHECaAboosrI8m2rRiPfU6SWdIdQt2
	l9c0YVba5Cy5AE49Vrnru6ChurAtGbqrZ95NDhGCBfqSX/5Z/UWrw2FsIzCM3zzPgCgSUGsnVbk
	GyXeAQxSQI1cvizq1DkDn1zMXSMgu9Wc0Jm/dZ2s=
X-Received: by 2002:a05:7301:290b:b0:386:a554:1074 with SMTP id 5a478bee46e88-389f63a9669mr4091491eec.25.1797142522253;
        Sat, 12 Dec 2026 22:15:22 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm22145242eec.15.2026.12.12.22.15.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:15:21 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:14:55 -0800
Subject: [PATCH v2 6/9] pinctrl: pef2256: Fix firmware node reference count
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
Message-Id: <20261212-pinctrl-fwnode-fix-v2-6-f5c24be62f67@gmail.com>
References: <20261212-pinctrl-fwnode-fix-v2-0-f5c24be62f67@gmail.com>
In-Reply-To: <20261212-pinctrl-fwnode-fix-v2-0-f5c24be62f67@gmail.com>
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

