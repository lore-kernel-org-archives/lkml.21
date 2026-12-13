Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145166;
	b=4AU79cJ6IVibA4f14/bW7xGf1XBQDsUAJ7b6SjEhACZ77VJGOO0qHVcVbu+wEsOVO8Oo
	 ye8sYbsiEXx4VXNCgssZ2Reaafg+xKl+J32k+oHOAsfIU/vJVxAczXKBsS+BOre3d1t3b
	 KxTE1GeysgiKlte9updA44Jl+L2j5LqX/xmyjIfh8sgNbnuavejX4n3fiiouQW63/7vYy
	 n7n2xxGikKrvZW7T7malKjziDhWnW9g4IE0NvsCAC5uN3QdhoRt0iYqc+jGrXHcLvuENj
	 VO2g6IPD8vcQYRvOUyhjDi6VndxxO4mPgTv8tLQIhgTgQkFyCo8ove5VH2tOFCkUY+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TRreA9r6AafEeDKGQsAQodEoadjy/J5TdOiudIMDMwI=;
	b=rtuVDebn60qUwVe6rZBpxy2jqpB8OdlAfxk9oSsKx+Fzji4BxxjW28jz1KxgSMG5yRCi
	 lPUVjwEGys6dIPVMZ38t/VRMx0WqCwCrrLi4/JmnD1yFvsjPpHaZCtzYQgGdJ87KpqAv+
	 B0x9rCxGbUw4nwxaEkbc5zGSccXpemeReQCOGHJ4Ta1/7i6ro/nIXg2yCmpyMIPjbIbu8
	 CPBXlKp9zaIrteruHowxKrEgJQg6GmHm9+ad28iyAa7xIvvVMPOmzHwh5IFhMXb0mtMzR
	 ujNJGKluDIiHTpOy4kdqlrXPandFC0sLvpTwTvic/Oxm54peUlKMOfc3H7jMW2nodLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9ybyK2H;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D6D606A68A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23D6D606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j9ybyK2H
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386c336eab8so2060421eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145165; x=1797749965; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TRreA9r6AafEeDKGQsAQodEoadjy/J5TdOiudIMDMwI=;
        b=j9ybyK2Hf+r7HWUn2eAfYxvJhffO6gSIlTwSKMPcKzOhz6LMVq2WT6z9exmU3r6SuL
         uDQGPFzlWcRASDD47dyQ3Rye7YRcP+IFN/2wJ+YgDCkIyJAZtFunkFkEmRmP7AGYaqVM
         ODXliLjtkbGwf7SXgipzCXS5uouNEqS0hyRAs8lFg6XqialeYYAAPiCJhI9VOyZfjc38
         9pyHcnz3jEoyzKwIBI5U1WQg57EJONjaAGyPu6frgNXg13fftt3VI89OkC4FQ76ahyhf
         2R49PhJ1CyiLYLhpiFt8enjTbaQ3IudzGde3WUb8k25qF1huEOWdrRhPnxnC3ItsVfw7
         EMvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145165; x=1797749965;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TRreA9r6AafEeDKGQsAQodEoadjy/J5TdOiudIMDMwI=;
        b=u+n6IoH+SCC3ryXXU5qg827EePUxQkOQSxoguJ1pcOwmZ5ylcJ1sKwMTKI09gMI849
         b891E9E5z1/vE5fIt/bnTtG8plo2DDU2gAT9VEmB1CBmu6ij2sCGM7hoF5eIlmZNhTwt
         VD+Jes2gfwtqOf+65r15c/WL5lFXuo+GRf3LOrSRWP8/TCVjJRhOa3eBkMIbmJ0Ix6/K
         frLBMP/eE9tva3XymXYl6btC7B0OprDRF56ss5frVkect6q4iIG38by2Fxcq1kahgImO
         qQXCzqy26ciA0d0IMlob5YKUuJzd1UHn7zfCWeQe+3pZc2+4ASpE1EcfvB9TNDwPeoAO
         qP3g==
X-Forwarded-Encrypted: i=1; AL+hErH2B69R8beMHW7NaIteVea9VMwfK9pJ/ywY3fokT2kwHr+bvwLXpyB5voBK0CZhviFZ1qCUrvwTZkLKIRI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmUhPlslnZxghmHIGHPJSuX98l5G37+31vozVSyCp226jPbBc7
	eJu2HKrDn3KQnfRibuPcbdcCuzE9hWJXbEV9W1hUTgTK98JJZ+Nqt/i/
X-Gm-Gg: AZFdTZfEIbp6PUt6N+aYz5fte7yYt+BN+sQkJkcWHiiP4fE9sN6FETTQtRx961vR9Q0
	4T3yYXMZyb0+yvSzzhqL6OzKqu5sGOQpvATj9D9RI8AqxvQqEfGYi3y/5Qg3LXbXjA8k+sFxvsm
	gRy6wyW5npliS3cIIRjbMDdrcXlVaP/eD80j7UQX6wRqEDLIJcdjdwv5WIR7+7BmlmXYaJf9Jp9
	bYCSrdfBb/WendMBX+XAZH1sJL1j07zSOXnsbFxmA7HDT0rLqc8BhtCX4/tkZUu4w8CmB6AbI50
	6Ygl/M6+uSOx7pRRHqp7PPbtLH/FprGA401e78K3PNSe5o4luOIwibMIBjrhGMeU6cJ4p0KcuZu
	NUOIyxE7WfEZh5+ELHrUGB/X9ddU1e7PUFrTH2fTIBhp4lDRzNbZJBle1TOWOfA4DLXYzgk39M2
	akU0A7iIm7xlO/VlYm7geOoqN87JADVp0m8T43bEbBdzeb4VJg+X6U3U+PgxX8y7EMO8miWMfCb
	fqxgRXMs3r6tpipV/2uEiXsFWQBAAemFZxucdd5vCvsuvvioF1fi2stVoqFrBSXJX+5gfJ8AroB
	IYJGaScw8z+hL8qogIFYuGig1FIMnKhD+qxVHrC0JPQ9dGTv+GflCEeletQQqcyk5wBt52YWYxe
	MZ+oa99+Daf5sseVG7Q==
X-Received: by 2002:a05:7300:190c:b0:385:5ea7:73f with SMTP id 5a478bee46e88-389f4c1c5b2mr5207972eec.7.1797145165181;
        Sat, 12 Dec 2026 22:59:25 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm16782333eec.26.2026.12.12.22.59.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:59:24 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:59:08 -0800
Subject: [PATCH v3 2/9] pinctrl: as3722: Fix firmware node reference count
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
Message-Id: <20261212-pinctrl-fwnode-fix-v3-2-17b2f02d030a@gmail.com>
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

as3722_pinctrl_probe() attaches the parent MFD device's firmware node
to the child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() calls
device_remove_software_node() and fwnode_handle_put(), underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Drop device_set_node() and pass the parent device's firmware node
directly via a per-instance pinctrl_desc embedded in as3722_pctrl_info
(avoiding concurrent mutation of a shared static pinctrl_desc template
across probes) and gpio_chip.fwnode instead of mutating the registered
platform device.

Fixes: c8ce87820607 ("pincntrl: add support for ams AS3722 pin control driver")
Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent device")
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-as3722.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-as3722.c b/drivers/pinctrl/pinctrl-as3722.c
index 3d2f477aac9e..2d10332d9b0c 100644
--- a/drivers/pinctrl/pinctrl-as3722.c
+++ b/drivers/pinctrl/pinctrl-as3722.c
@@ -64,6 +64,7 @@ struct as3722_pingroup {
 struct as3722_pctrl_info {
 	struct device *dev;
 	struct pinctrl_dev *pctl;
+	struct pinctrl_desc pctl_desc;
 	struct as3722 *as3722;
 	struct gpio_chip gpio_chip;
 	int pins_current_opt[AS3722_PIN_NUM];
@@ -416,7 +417,7 @@ static const struct pinconf_ops as3722_pinconf_ops = {
 	.pin_config_set = as3722_pinconf_set,
 };
 
-static struct pinctrl_desc as3722_pinctrl_desc = {
+static const struct pinctrl_desc as3722_pinctrl_desc = {
 	.pctlops = &as3722_pinctrl_ops,
 	.pmxops = &as3722_pinmux_ops,
 	.confops = &as3722_pinconf_ops,
@@ -542,8 +543,6 @@ static int as3722_pinctrl_probe(struct platform_device *pdev)
 	struct as3722_pctrl_info *as_pci;
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	as_pci = devm_kzalloc(&pdev->dev, sizeof(*as_pci), GFP_KERNEL);
 	if (!as_pci)
 		return -ENOMEM;
@@ -557,9 +556,10 @@ static int as3722_pinctrl_probe(struct platform_device *pdev)
 	as_pci->num_functions = ARRAY_SIZE(as3722_pin_function);
 	as_pci->pin_groups = as3722_pingroups;
 	as_pci->num_pin_groups = ARRAY_SIZE(as3722_pingroups);
-	as3722_pinctrl_desc.name = dev_name(&pdev->dev);
-	as_pci->pctl = devm_pinctrl_register(&pdev->dev, &as3722_pinctrl_desc,
-					     as_pci);
+	as_pci->pctl_desc = as3722_pinctrl_desc;
+	as_pci->pctl_desc.name = dev_name(&pdev->dev);
+	as_pci->pctl_desc.fwnode = dev_fwnode(pdev->dev.parent);
+	as_pci->pctl = devm_pinctrl_register(&pdev->dev, &as_pci->pctl_desc, as_pci);
 	if (IS_ERR(as_pci->pctl)) {
 		dev_err(&pdev->dev, "Couldn't register pinctrl driver\n");
 		return PTR_ERR(as_pci->pctl);
@@ -567,6 +567,7 @@ static int as3722_pinctrl_probe(struct platform_device *pdev)
 
 	as_pci->gpio_chip = as3722_gpio_chip;
 	as_pci->gpio_chip.parent = &pdev->dev;
+	as_pci->gpio_chip.fwnode = dev_fwnode(pdev->dev.parent);
 	ret = devm_gpiochip_add_data(&pdev->dev, &as_pci->gpio_chip, as_pci);
 	if (ret < 0) {
 		dev_err(&pdev->dev, "Couldn't register gpiochip, %d\n", ret);

-- 
2.56.1.987.g2ec0ab4260-goog

