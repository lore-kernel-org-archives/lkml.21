Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145168;
	b=1OpAeA3J93oc3uwFfTEkTa0hKXge5KwpJ+nXWqLhKN0H4yFqpEg5ZPdTZtgzxFpeApdL
	 CZRDOvuNbuX/SZF1tksbHej5hMMfeYyvdhaMvyjgiUsPlqzWsqg03NbuYBLOPyavKdVpN
	 uh8o9IxyrXU6UVNYVS3gG3/qLfi3UQvuHvvhkFPIeddb3OnPFfeN9Pqv8lNYQ7jNNRbbQ
	 WxdBWSPYv1JLb8Akdov8n8iIDlQUAPjbZjJAFi474wogEjw02lVaOkg8h8J78xqbYdve2
	 eoCWI0f5T1ysD7HvT1rI6wwl4csBnByJI9bwu6LtNtS5lPq+KyKOSVSk4BYF8uZQfZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=HZFXd+/0FMSluSsnz759722t+MwHzqmcol1j0dcWLG4=;
	b=fQpt/dPUePIdUqODt6cXxJhEeu2sIyHUbNAATwXTRwPkAcwUL0NzZ1B86773Eg9pf4HZ
	 fNBGKMYk3pJP5XbxyLkDFqfstRbn8udyhDTLVazVwtKCndVnlPxl7/Vy3OLpiu8DM+k6N
	 kMaM5ERpTGoIZoRXYGJdvy+Lurlls8CaQWV2cruYZ1QKxYQ3VuCKll/JutpRjFM4K4V89
	 FACNDUfSq+T5p4Xd7VdaTVMWCkosq3W2FOrx5zlKJMTN2+0KcRpMYXD6d6vojDukTj83G
	 sVsC+qkaUd8zxhPOW871zqO1UdrpJXlCVUN06OUmB1U07qd3BsBTdZZDD5OX8Xa/MGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kCZirghE;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9677C606A687
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9677C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kCZirghE
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4228123c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145167; x=1797749967; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HZFXd+/0FMSluSsnz759722t+MwHzqmcol1j0dcWLG4=;
        b=kCZirghEd3IdRLzRtMai9Bb7Jw+4/A+siqXOdpFGBguS2c0W1ePU2LxpYZEXqStDq8
         qHp7ekIiuwYvv42qUFhiOWQ9T3n9H4W8nkcMe3CtDpCqlNYPiq2JsuckhxsHeXIf3VWX
         53qMe2cO76Y+aAxgnRjKAs46/vYTXZMfJX3i2v2706HY15HcAmA2DUkrKBOWozA8Uq30
         xJcoSw62rLCIrw3aI6iKs5YM4pmsQGIq59AJoQtbuzjAd2HrOfygzvoQwIEkfvS3+7hD
         ZnGFZgY9AaqS2Hw+E63E+HLybGVHtPT3ZF5wfIkuYDk354rQIyQEN9JTegl4kBm8i0hN
         cSFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145167; x=1797749967;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HZFXd+/0FMSluSsnz759722t+MwHzqmcol1j0dcWLG4=;
        b=zn3JBSVZw1Hl0plVr0XvljH2wQO7dshVUG3MjCvWwpa5BUFjcuALT7vijPh8X5DXmS
         FHGviUBiPMZWAMLRmUbrGChl3dbQ4kLjsVYEPQTDBezDoK96gYNy7OrhMdESiyk66nDO
         Q0O0ihkV4nUWllzDPOq765RbVHpiKgJy5/2j+dKpMlgP7Mh9kgoK/aDCAgbRBQQxQqwU
         h9/GdinnBn6dj1zn0ysXQlcsgUYgfDPRgg8gqM+ee6rsI4tvgOMbjDbzlMqqYaPBsPx2
         O95+lJNDcDn2BkQQ/boVY4tuvr1pDyFGwabs6XSmE0+G60yDmZQOQS1EgZ7+39N1uV/+
         ZlYA==
X-Forwarded-Encrypted: i=1; AL+hErGZ9faZv3cvWVVaPaQhstTp72oc3OgsSK+T1PZLwv+KbPwSzjqnj0CZoGMcmnuv02deh/vB69CNOJ2twq0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKXq3zVwvm5Tm7WlXuyPR1qe0xw2qJZDGot2HxMXMrTTBgWX32
	6Ss+TpTadAx8Hr8+uHYbWND+foQAf2WsZkKVukR35pdSCWzOoRiT1dkQ
X-Gm-Gg: AZFdTZf3wuQaqh4qB74RtyXZlv3+NRWLWN2JsPDnFlnCXSxBm4iGwSsFnCOKoBFMVk+
	Pn8iurzVCSAk1E8zWRh1wLOtS7TPV7ETa5KfQluqN60R0xE036kqRidf/Z+RwCWBKaJ6b7r3wgm
	ouce47C5uj+v1rWMZPaPbkP5VpLm1YsinxEybXbAxyyz/V++JFkWa/LxWXobAGqnGm2atxBN6sm
	Xd6fDD3K659blxJtw0NjZaPqXMB1Zp6onGlWhz1kgayegOSJnh0dVZWyZqQBiFldHnrhsZRCEcx
	NQV6WbT/LG4TPpxY/ae2vGxfbQZ/qemIu5/xhWqRRSe4lBFyoRO7+utj9OMnkGLE2rozTv4ns/a
	/0Lj+jvcfguG1xqemlOlvKJepaYE61EwkYQ01VXVIzG+3SZKcv2jqjeT10kVJ5ZJpWOSXqF+dGF
	S6MQ5+/WNmP29rwLBxnN4ATynjxtMw1CB2Gl0dOKHuN91hR6ZmsWuBQWn60TBykI1GFl4yCmPJX
	y6f5CIYD16akTaL+zSmIj272gkTcwSq89qsoAYNMyliUAKPz7a5wZcc9/5GvnNh91yLjGw9brQ1
	fDBgcbAF8nhuVClEeEeGctadph7VAnrLYsdYgimMSY+mU/cKR3RzHIqf9QAqGg41XXy0SvXD0JT
	Q1v8V9cmdymiar08sVMw=
X-Received: by 2002:a05:7300:2392:b0:386:9d31:2d18 with SMTP id 5a478bee46e88-389fc4c07ebmr3489955eec.0.1797145166606;
        Sat, 12 Dec 2026 22:59:26 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm16782333eec.26.2026.12.12.22.59.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:59:26 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:59:09 -0800
Subject: [PATCH v3 3/9] pinctrl: max77620: Fix firmware node reference
 count underflow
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
Message-Id: <20261212-pinctrl-fwnode-fix-v3-3-17b2f02d030a@gmail.com>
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

max77620_pinctrl_probe() attaches the parent MFD device's firmware node
to the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() calls
device_remove_software_node() and fwnode_handle_put(), underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Drop device_set_node() and pass the parent device's firmware node
directly via a per-instance pinctrl_desc embedded in
max77620_pctrl_info (avoiding concurrent mutation of a shared static
pinctrl_desc template across probes) instead of mutating the registered
platform device.

Fixes: 2df723d49cda ("pinctrl: max77620: add pincontrol driver for MAX77620/MAX20024")
Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent device")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-max77620.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-max77620.c b/drivers/pinctrl/pinctrl-max77620.c
index b141ca8380b4..bb2de35a3fbd 100644
--- a/drivers/pinctrl/pinctrl-max77620.c
+++ b/drivers/pinctrl/pinctrl-max77620.c
@@ -101,6 +101,7 @@ struct max77620_fps_config {
 struct max77620_pctrl_info {
 	struct device *dev;
 	struct pinctrl_dev *pctl;
+	struct pinctrl_desc pctl_desc;
 	struct regmap *rmap;
 	const struct max77620_pin_function *functions;
 	unsigned int num_functions;
@@ -538,7 +539,7 @@ static const struct pinconf_ops max77620_pinconf_ops = {
 	.pin_config_set = max77620_pinconf_set,
 };
 
-static struct pinctrl_desc max77620_pinctrl_desc = {
+static const struct pinctrl_desc max77620_pinctrl_desc = {
 	.owner = THIS_MODULE,
 	.pctlops = &max77620_pinctrl_ops,
 	.pmxops = &max77620_pinmux_ops,
@@ -555,8 +556,6 @@ static int max77620_pinctrl_probe(struct platform_device *pdev)
 	struct max77620_pctrl_info *mpci;
 	int i;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	mpci = devm_kzalloc(&pdev->dev, sizeof(*mpci), GFP_KERNEL);
 	if (!mpci)
 		return -ENOMEM;
@@ -572,8 +571,9 @@ static int max77620_pinctrl_probe(struct platform_device *pdev)
 	mpci->num_pin_groups = ARRAY_SIZE(max77620_pingroups);
 	platform_set_drvdata(pdev, mpci);
 
-	max77620_pinctrl_desc.name = dev_name(&pdev->dev);
-	max77620_pinctrl_desc.fwnode = dev_fwnode(pdev->dev.parent);
+	mpci->pctl_desc = max77620_pinctrl_desc;
+	mpci->pctl_desc.name = dev_name(&pdev->dev);
+	mpci->pctl_desc.fwnode = dev_fwnode(pdev->dev.parent);
 
 	for (i = 0; i < MAX77620_PIN_NUM; ++i) {
 		mpci->fps_config[i].active_fps_src = -1;
@@ -584,8 +584,7 @@ static int max77620_pinctrl_probe(struct platform_device *pdev)
 		mpci->fps_config[i].suspend_power_down_slots = -1;
 	}
 
-	mpci->pctl = devm_pinctrl_register(&pdev->dev, &max77620_pinctrl_desc,
-					   mpci);
+	mpci->pctl = devm_pinctrl_register(&pdev->dev, &mpci->pctl_desc, mpci);
 	if (IS_ERR(mpci->pctl)) {
 		dev_err(&pdev->dev, "Couldn't register pinctrl driver\n");
 		return PTR_ERR(mpci->pctl);

-- 
2.56.1.987.g2ec0ab4260-goog

