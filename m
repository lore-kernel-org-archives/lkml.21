Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142516;
	b=2VSLDGEGP8IIpEqched3WfmLVHakwV4BiMndnAPe1HsB28zMF6qhNAYzPs+pPLmzwsst
	 kx8PeHHdR7FfAD1h6TWeJNiAkaqIm9vUhMUs9K4jacrz+yjlBkVt8fP2tBiNutjmPAEd1
	 0MSt/Ts6KgqXkGqM7emtf59SB/Cu5MSAhAlRMGSlJPEoskTSDM6MgR7Ky6L3a6XkMu1w8
	 l8lZ/UrOFTSP7q0qMjCPdFxzzno69KeRj7QhOi76GOA/8/qxrS7Lvqj0tyzOVFl/6q0cS
	 FjNK9C5ELu645S7kLE5cGsyUQo4sd8aWH9X+BmC+Xjwvh0jyOaJKxVqxZJ+I8HS2fbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pCB0DPtB7BbrW0btriRb4KKPSDCZ/SyzukMnyMVavl4=;
	b=pWqWKsqLkR4TGrYBNgewDuuAOM+cedUeBt79saa27tjHzwkb95Kw3B3IFuYwPXKBSM++
	 nn5phH5+3t7Z0udJUgJk2Ohhz6XePkEFVmu10djmOCEf451Q5PHrtSPs5FNWjVFQMwoYt
	 yZ/+av3y6iWU9iBne+uGF67K2L5WMOXSUek1m/OuKKntB23nK4T0hXvbzj14ZejCIztJH
	 Or1vT3212aEGjx7jVynbXCsvqOEOlADWDQ+0aezBH7FnWE3moAmyC/kyZa7mn62WTN6Qm
	 J7TcgX0kjpEE5FMqGFBdp2HcRa3KfSMf0XwCiPR3Y2B7Nhz3NEgRv1zA5YshSmq61gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FpbhcVgh;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37614606A334
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37614606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FpbhcVgh
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38190551625so3453327eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:15:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142515; x=1797747315; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pCB0DPtB7BbrW0btriRb4KKPSDCZ/SyzukMnyMVavl4=;
        b=FpbhcVghxeKb3P4tUuINzAwNY+u2DS/Hwk3f4HSAe7X35TLvhvILrcLeDF3W974xiD
         nXnJ+0y9rjsOEpXo5v1Tt9J3O44LU9gsJClyuGnSLWXukDeSTAkHPSzKjjpcfuTqUHZ4
         uBx8NjA1fv1m+2jXnskliZvs6tfI4VL+/E7/hXaDmjx3SZ2jCLPn2xesHV7mWnrAV6XG
         /TYOKcexGvAoeMOl/dnoADkdAz1fv9Z6t15qO7hPf2sd8M5p0z6mlHGX9f2ps1InKxuo
         kZVHJMlQPyGlFleLXaUixWWAlD1j+d5/l22szPnTCWzFAJVqVJMvMFgP+UxDNJeqbof9
         jPpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142515; x=1797747315;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pCB0DPtB7BbrW0btriRb4KKPSDCZ/SyzukMnyMVavl4=;
        b=ih+qH34uJ9u4xUItWB4gaq5c6T8ATVnU6WXszOHglcfT8BN0klI9E/mR5sICQIIt61
         DhM3kg3U7REbXRfP8FOiRa5RbZs081epScoW2XX6t/gnSoBS/lnytwlTGVjKvQrZ81eo
         PInF7g0MjkUJG7ivFAR9aPWHxTHN49haRtCgeDBrhgVHeYwSnB+l78qe+Q/FIslaQPNt
         kpKQgQ/HexllSkvYTZiI4+rRik0WTaaA2pYH0o+WeP97mPUYXdHF3tnL0zuKK/NQS1AA
         zaaiLGXwVDPowODJ6iCi6JxOUIzbSQoQ+NUPAwrIxogoNBLka6n2Hz9ZHCMpO0aLxwT3
         0z0w==
X-Forwarded-Encrypted: i=1; AL+hErFiw9o0iRW4hIQmGg1Ma+a6bKM1zEQDx4601F+eTQMwQDgAStwKxChPG32D1jnljtI/lpI/2f4ebPB6HoQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUxMXNVYiWYS180zbyX4wY29LZHREtlUHjJIEzElQ4DE+rstZM
	TW+DmFRuV1riO9ma1hUgCxkZqFTYMJGFDuYI5hXuLI54TyQ+hZ5b12ud
X-Gm-Gg: AZFdTZckjLY95t0YrTZy2bFHYO7021UIIcIgTYInfXJQ9FCL7bbARD7XPf5nBMK9loL
	oTVNTMBjfYpgFeXLdwCpL2tm9ZlzZdQS4BE4OwsArdZBxlPmT6/nCDfquuvZ8ux86jnGEGfl8f6
	nJ9uAVPSNEBDyFGxqf+/wOWdo4ZTlnkqiKjQlJTcXf5YBmOaNtWwDnlnpz2hlYpqUfS4cgttBTE
	NLWCQPgG3cgUPRYZCNA3CwWTFvpHfMtMfJKSfoFrzUw1xaTbytYTw1zOaejK93qoYZ/mdnVfflD
	W03W9DOzF83xwRBun4+3NOm6YE9dIgE4Ql77E50Es4Cdn2N0B/W3VWh/7jNmRogulDYt6Mk2zGZ
	Dy7bSfFujUXhji0h3vOk7K7Ff876bS8+oyn539zfi0sYCU7bEwazfW60U4elFq7bq9j73GrWYnm
	OlrySgI/ImqiJto8rJwWUOR8AOlXuAZ/d8nKyczUruU7nvQq4toqATAq3Zr0rD13jsDtGn5gY1Z
	FbxyVF40orslSDDji81E7plwFDl4zwyhL2xFn0PMLoNfztdCOVs37PcBlg/ZdyqLwEcdjiO/7IB
	20OV2dHJJeRBiJ/ZcE+bTGe+ZbG4qaOCyv4X1WUMA+cR2CylcS5mh7O25uTcYPtjsT6cBPLtJOx
	oxF6pM7ntXpEbWSQQ46+8x5Yu+O5J+MzJj8LYXDI=
X-Received: by 2002:a05:7300:80ce:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-389f6452f4dmr4010280eec.30.1797142515198;
        Sat, 12 Dec 2026 22:15:15 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm22145242eec.15.2026.12.12.22.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:15:14 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:14:50 -0800
Subject: [PATCH v2 1/9] pinctrl: da9062: Fix firmware node reference count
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
Message-Id: <20261212-pinctrl-fwnode-fix-v2-1-f5c24be62f67@gmail.com>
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

da9062_pctl_probe() attaches the parent MFD device's firmware node to
the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() drops a firmware node
reference and removes any attached software node, underflowing the
parent's reference count and prematurely tearing down a parent software
node. When MFD matches a "dlg,da9062-gpio" child DT node via
MFD_CELL_OF, overwriting the platform device's node also leaks that
child node's reference because mfd-core relies on
platform_device_release() to release it.

Since this driver only registers a GPIO chip and not a pin controller,
drop device_set_node() and pass the parent device's firmware node
directly via gpio_chip.fwnode while keeping the platform device as the
GPIO chip parent. Using gpio_chip.fwnode avoids mutating the registered
platform device during probe, preventing re-probe leaks and
platform_device_set_fwnode() warnings on software or secondary nodes.

Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent device")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-da9062.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-da9062.c b/drivers/pinctrl/pinctrl-da9062.c
index 53298cbcc5cf..587378d4bc72 100644
--- a/drivers/pinctrl/pinctrl-da9062.c
+++ b/drivers/pinctrl/pinctrl-da9062.c
@@ -250,8 +250,6 @@ static int da9062_pctl_probe(struct platform_device *pdev)
 	struct da9062_pctl *pctl;
 	int i;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	pctl = devm_kzalloc(&pdev->dev, sizeof(*pctl), GFP_KERNEL);
 	if (!pctl)
 		return -ENOMEM;
@@ -273,6 +271,7 @@ static int da9062_pctl_probe(struct platform_device *pdev)
 	pctl->gc = reference_gc;
 	pctl->gc.label = dev_name(&pdev->dev);
 	pctl->gc.parent = &pdev->dev;
+	pctl->gc.fwnode = dev_fwnode(parent);
 
 	platform_set_drvdata(pdev, pctl);
 

-- 
2.56.1.987.g2ec0ab4260-goog

