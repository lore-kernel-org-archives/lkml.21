Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452771;
	b=1iL/IIIFzpjUzveuVht7o46GLblI64dzsd+kYHksqQs8teJg4JOeQ6TBhNW3J5UM8l2W
	 mql0+8I15dnhKAKrSOmD7MiIUurD4L9qwU5TMTwtzQl7jcpMfmnX+5EMYEcYvbLTCmHoh
	 33PlRnVFxuNr5VoPG4SpHsf4I692knxExPj1hRYPa0wGUu8fPcxeBi8wwHbOhFlPeIS+d
	 286goR54I0f1poAHomwBacCGvviYuOlE0AiEcKidXnjG8nonKZmxI6zlSbnjRH/DOsth9
	 7FUgyRTuJ677Tf2syKw/CWF39m1LZGKpN7C1gY0VrI7uapKohs3H+nAu5cY/my0n04w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=g5ypEyZKMM1hdZoPnY32LivfCR8+D/IENh6YnZxGJ40=;
	b=Jl9qM/bv9wpwkGE7SzC2PdOu4fXF0Debkb2OcnSCSNAlzGpYE870V/bavbJL51g4OQZi
	 zoD3EGkMtP+wlGIcUZe3qQ9bwv8K3VamZRPW9T8pEFLgWiX5GFD+EujcNFzUYGf9XNuJu
	 CvjzHUpERqe6zuTNNnmerUfp+x+x/Dkt0JwLdtI6NPTEmk1rOJ77sRmimIvsoSL0wGumF
	 28baHek2DVw1ae4S128++XyGQOtxPHJRPuYJoZLA+85ib2iG+zAfhrolCOkoBhflMnTL/
	 52nn0sJILv4gSJgN3wIhExv9IzAhMB6kmD/zv8MPZsc7Ri5jXqTCLZR7iIP+o43pXBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Eoc94Wp/";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4C8660A260A
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:39:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4C8660A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Eoc94Wp/
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so11459eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452770; x=1797057570; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g5ypEyZKMM1hdZoPnY32LivfCR8+D/IENh6YnZxGJ40=;
        b=Eoc94Wp/CSrLPykw4AAPNUZjSIxdtd7hmoURnhy0D3n2FvDkDPzu39JGggOUGu8i5r
         t0RgCSq4to02g9mjb4ACvSViyhZvGnWhGjq/ebiJI04kHtnd3VtqAZoPvzJkT1jnCqYm
         lPsKRXN28WFw/HOuyzVkFjefwaImT8sGhKLBJt9O6K982OFh9szUH/mdJs+kHvMbldJT
         kqC2bomfTwYIVCmysSrgrVPWQ+A5vuHjmC5Y1hRuJ2FJGii8yEH4u01O0iUAA4zUmVsN
         TpW56z+Pk/4YKMEqh6gBMRce0TAgi3v2n9FcTZ9EeklIyTFeJTa+FzxgxSDQXKHcvE9x
         /SXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452770; x=1797057570;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g5ypEyZKMM1hdZoPnY32LivfCR8+D/IENh6YnZxGJ40=;
        b=QashCxlZapu5/st9RuvjWRXBy9guxL9km4YWv7ecOXFeiS/78lhudSPvlQtH7++OOS
         AIwx8rpMcaoTwzauvw+og1LYkGDdP7FD48f6++3b+lIYuPooencGSEkTfurGBuoIx7w9
         pg4W7brDwNb+i6CQDEr+Sgzane1mz78KP/OLtkmSPM/RqSK1PvFdCrQyaF0frm8iJsB5
         rNV5XLFEUfWIoMGO73vSEfkK512afL+sFbxgFON2oKEzL+RONkE8lfn9Z09d3lEQ8rkU
         xXMxqq8xyb7WubB5Yk6TR/JH6LtAskgTl1/v5onperakgBiH7RlP+f0rQYYF587Re8SS
         l10g==
X-Forwarded-Encrypted: i=1; AL+hErHpjeUmmQoLjvgj4TaQbQXYbPoHry4YB06jkVKiSomfviHNBin9VejQ0gGXZ2YbIxdVXRwJCbrCEQM7dE0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFD84X2GyXw1+bxAlQV9Gmrh3y/wW5w8V/fq+CpqnZrxyk+fqvw
	uy6f5sHQ6p6mPq3nIMp4Xg5QRFuh9mIpeX/ZKHRnuuCEZDNcTT2cGhwh
X-Gm-Gg: AZFdTZcYF02OFnMCACnXEA8nIfVUvZ3dXXibG2z51z0Qxt3XvE7/pZlMdUdMCvq2OL5
	OYlj/SeHSzpj/XmlpOQjaVk7xnzt1o37SMx0uvZMFEEqHQYLSMjBoI6TGsqFHNHAKE1PUJOStcT
	EPfLLgwNrkCgT+bTABzgBh3Bk44jfp+5VCAf3UT9qgyGPKXOxrE3qI4tFjVfXvZ+HzkxYqBD/h0
	qB9ng/taHzHbpBfneMVcg2HtUzIOwb8IsSx0m0tyIDp2X+/yQdcJJDiNCPaVjkDwEF6QOE1n/Mk
	i1AN/WVSqLHGu03f2ZtHDNNvuz6wVeF1LrLieFvuvd8/8Kvkl2PxB1c2L/bSJ7VtOSKmhO6v2pd
	vkuCk8znKK3vN/ItMvkrK3bbE47NnFzua+7AAVE52AAAF+YFCkthqQmtc1siyjrdBgCSpClFjgS
	wG7XhRmo88g5kOId0ZdFBXtQBSdU1IH38xRWxX1GDzuauPv+L5QrZbNfXqqjzqWpeLG5G70WnTY
	cap0DhmlnH8ap22OfM26+uxa3b4IdBQ2Lw3ZUzfsT3QHNGuksbE/o3thdgFcz40zftQpmeGpNEd
	yehuyCVp53+i1kEuCOpUy793H40tSoGILeHFw882P3JjsDHeQpv+xZ9q1jb6VPebBX6ULENu2uf
	vfX5OioezPHW3kaUZIQ==
X-Received: by 2002:a05:7300:6789:b0:386:b826:3f9 with SMTP id 5a478bee46e88-387520e2571mr4618256eec.7.1796452769766;
        Fri, 04 Dec 2026 22:39:29 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:29 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:36 -0800
Subject: [PATCH 08/12] pinctrl: rk805: Fix firmware node reference count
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-8-8589cbd35fb2@gmail.com>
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

rk805_pinctrl_probe() attaches the parent MFD device's firmware node to
the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() calls
device_remove_software_node() and fwnode_handle_put(), underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Drop device_set_node() and pass the parent device's firmware node
directly via pinctrl_desc.fwnode and gpio_chip.fwnode instead of
mutating the registered platform device during probe.

Fixes: ea479996c79b ("pinctrl: Add pinctrl driver for the RK805 PMIC")
Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent device")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-rk805.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-rk805.c b/drivers/pinctrl/pinctrl-rk805.c
index ff446e29ab0b..b704781c9a32 100644
--- a/drivers/pinctrl/pinctrl-rk805.c
+++ b/drivers/pinctrl/pinctrl-rk805.c
@@ -605,8 +605,6 @@ static int rk805_pinctrl_probe(struct platform_device *pdev)
 	struct rk805_pctrl_info *pci;
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	pci = devm_kzalloc_obj(&pdev->dev, *pci);
 	if (!pci)
 		return -ENOMEM;
@@ -615,8 +613,10 @@ static int rk805_pinctrl_probe(struct platform_device *pdev)
 	pci->rk808 = dev_get_drvdata(pdev->dev.parent);
 
 	pci->pinctrl_desc = rk805_pinctrl_desc;
+	pci->pinctrl_desc.fwnode = dev_fwnode(pdev->dev.parent);
 	pci->gpio_chip = rk805_gpio_chip;
 	pci->gpio_chip.parent = &pdev->dev;
+	pci->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 
 	platform_set_drvdata(pdev, pci);
 

-- 
2.56.1.987.g2ec0ab4260-goog

