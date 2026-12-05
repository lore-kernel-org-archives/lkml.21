Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452769;
	b=RE7EFTSxYYeR8iDpxv5sR5p7MztfX7Cn49EEdu3ISupVi8SF8mKV4ZNUmZlbRt60HQfz
	 nq6Ct+crarwmBYghC4RQLT+83wkSQg/QxEmcmqzIb8i6mGLviZLcFUbg07nHv6YFlkVRp
	 RgCXJna01L0H7oaDgK0/+0ndUSSxhAvvJfHX3bMasIHzQMiPJPR/aynuTt8uVlmIhlD16
	 CG9NJ84UUSW2AgPZQJgVFL5MfB5NNgV7UE/3J0qsiMwyfU/k8sK8R5KsuaFL8uj9Z+4G4
	 9uQ8Sois8vszkzPgelDemE1MfovsNrQ3Lnd8YhvKFv3IVN9MAfei9JKHqso8x1baNNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JLai1rdKGltWYmQR9vR9qSiHI6Ge/eI9O8y4gfM9P94=;
	b=KrdKEiIFuSMYp8AKbD8i9JA2cjGugzH1W+VbfDwspjTIT7OdVtrF/NJcNg9V261S/G7I
	 /Q6lg3otdfVXyeZGpnDdWvBDV/QwBAiWB+8HJYnxB0TjuXlVo3Z+pUP0N5pVhqvG3wZDM
	 rxAaE9zXd5XANEHU55DYZlSR0o8M+J5SWrZo3sWbTMOQeZaRhnxzTHqx2KAZGKAXIURGV
	 IkKvph3dn5IHU2M0FsgjRpdlH3heqS/vLTYyBMJqst0+B84eo7bfkkRTxZw2MwKHvCmEW
	 o4i8WPz80vGLzSY8K5xf/e/bvstvGoy9fLjYUvrdZ60v4MTg7I+9Qj6MXEULcCmtxnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHhSWT+g;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0308760A2602
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0308760A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHhSWT+g
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38692f62b22so3442201eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452768; x=1797057568; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JLai1rdKGltWYmQR9vR9qSiHI6Ge/eI9O8y4gfM9P94=;
        b=EHhSWT+gDInjGwF4y2nFi9l2ve3u0uG17mEg/AHNw2ZAGsUP+wkiN7GcYuUMLKAYbv
         Srtwr1G9H2/hu9/+9oW5BxxalTwyXYRkVOxDcnfqZHsmMNoiDnuXrimedUSBluGh+Jxa
         z/B6GcPG1lY617DXyZQnjh3iuDFmH2Ige1qM0Tbpd+290GsZvSPYw5RFchx7IpBQhNjg
         GOEF7bAoGMwkX80rBOGkx4bliul3WDqmGKz+GzmimFGAwKKpb3qKEGrkTXEDAllMMUer
         pQ1nFTH/tcqGqNrGfWH26s0K6KckyMY855p3O54f6K+hTcP5yWK47MZoJqC5Y4JOIhLw
         bY9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452768; x=1797057568;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JLai1rdKGltWYmQR9vR9qSiHI6Ge/eI9O8y4gfM9P94=;
        b=yNXbGPQCM496N9lv8QnMUw9fdU3X+KeAXl5JhPZr4eN1u3TCMMxrc+JWdH6Pov+GUu
         9+oQTuy9pIF+LHFG6Vp5yBp9L6jPjsxEQzATm0BE6OWtNHmcgj/Wv8tZ9N58BAcxKTuJ
         GDlvoJwYAcCX3fThu4Ewieyxtlo/yVBR4Jjjm7gkCtHjU/fQi+qPQN8qHVxAcEAL/yUe
         nMGjybwuePpyp34qCtP9iXMEAdriaM6OsHWfnLrhKtJkjuqxnX8Bb63WRp9JJIFvzjnP
         85nLanJbx5Ai+8cmQj8+2tKQsPxNwBzEtOUDN1vJc6aEhl9t7RebaqYrsVvEVsLOmRuB
         xb4g==
X-Forwarded-Encrypted: i=1; AL+hErFM73aGAgSfu+6PHpx1c0qaWlI9fxb3OX8Te6Cm4conax30WSeWAkHu8lJ82VH0zKww564l5jlACzwbThU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqw4zocH3FAf2+7AOGb4xHoHfPoErTiT3SLvu/1oR7UTDhrAAS
	nfPzFeRRN84LVy3yop9UfQlESsFdKLNfZs9HOp/xL1L6TZcHZl6xWBCL
X-Gm-Gg: AZFdTZdYnwfNDCxraRZDRwkcQMd1KykC0vV4eCtEvLGDrVSNOhyfEJu0bY8B3S1LgRn
	o/3ZFhqzdr2FWNRZ0IczGo1JNMRpLzoeNqbks4f5szIkfo5EF5z1v0evYTN8KLUrmMOkwaH4FZK
	vYdFQoZc3HCgWY5x/HDNvGeEnDhZX2iRxZECm0IMqNgPDPSXGnxSPYCRA0HcTbDw3q2ElRYDrkF
	rxTt1sj7lO9zT6WQYaPNY5h6u4wZBxTlyffwlLANCVLE9zI5Cl/zX7XS8AptMMk4Fo5TCw3ISoL
	1vzXHGw2LpNLvWzW348G+GNHn/AGoUkL7kZt+LPy8S0OlDUp4h7lCrWrd80F2jZo/x4kv3+ubEj
	PXq9VEafGHQ6VUdrXPmF/EioxE3PXxZ3moTmwt9AblMgUUeZgTx5ywEZ5RQjU2Ty+AeQGfre147
	3lu4MpVez55OnzLlj7jM3KbvEKZ6rG8xuhf+xdzD/836OUCeh/ddrsFJ6MK/JzN9PPydqE/elFI
	dygoR0B9FrDJvcgdxkMFiRkjDHmoRrEf2wmwHviddKnnVSy4e9kLdkHlDpRnFGmFmzPqo/dgHjJ
	awvIFCjvRxs65RxX8AcUJa/6BNXemn8w0D0SHKAh/y4eBKfdh2Hrpv4+/GX2QJ7V+a17Rcpu/N3
	ChD7zDVO+te9Dz8898Q==
X-Received: by 2002:a05:693c:8804:20b0:387:5be7:7a7 with SMTP id 5a478bee46e88-3875be70b80mr2207349eec.12.1796452768106;
        Fri, 04 Dec 2026 22:39:28 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:27 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:35 -0800
Subject: [PATCH 07/12] pinctrl: madera: Fix firmware node reference count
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-7-8589cbd35fb2@gmail.com>
References: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
In-Reply-To: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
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

madera_pin_probe() attaches the parent MFD device's firmware node to the
child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() calls
device_remove_software_node() and fwnode_handle_put(), underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Drop device_set_node() and pass the parent device's firmware node
directly via pinctrl_desc.fwnode instead of mutating the registered
platform device during probe.

Fixes: 218d72a77b0b ("pinctrl: madera: Add driver for Cirrus Logic Madera codecs")
Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent device")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/cirrus/pinctrl-madera-core.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/pinctrl/cirrus/pinctrl-madera-core.c b/drivers/pinctrl/cirrus/pinctrl-madera-core.c
index 61a84e9b07ed..35624208a564 100644
--- a/drivers/pinctrl/cirrus/pinctrl-madera-core.c
+++ b/drivers/pinctrl/cirrus/pinctrl-madera-core.c
@@ -1007,8 +1007,6 @@ static int madera_pin_probe(struct platform_device *pdev)
 
 	dev_dbg(&pdev->dev, "%s\n", __func__);
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	priv = devm_kzalloc_obj(&pdev->dev, *priv);
 	if (!priv)
 		return -ENOMEM;
@@ -1049,6 +1047,7 @@ static int madera_pin_probe(struct platform_device *pdev)
 		return -ENODEV;
 
 	madera_pin_desc.npins = priv->chip->n_pins;
+	madera_pin_desc.fwnode = dev_fwnode(pdev->dev.parent);
 
 	ret = devm_pinctrl_register_and_init(&pdev->dev,
 					     &madera_pin_desc,

-- 
2.56.1.987.g2ec0ab4260-goog

