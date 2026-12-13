Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145170;
	b=GWL6gkFqTRAtc2IABH2V7APTYTcv6QqETw09XSd6729SpZKq9nK9INAYaj2vzbpQQ0hE
	 DtTIbhzMDJEd99MFtVEo46RCrhVfu/0aKntbNYUIozvV1wDWCLAQnsPiBG4H2C5Ks+3Aa
	 kymQ0iR18G/rGI9hfzpCeZ/upp+iQCaVm4XTWeu4UsnZTn0k7gKltwZw4pU/Gn/Vqn8Pe
	 JcJfA9OaloViNRuoQ27zn6ZVNQJtE35CbWzHgOokfi0sARK7SGgyCHpkd6ESDFM8ATVFp
	 yxSY7+dCMgJW9DZVU4c1WCTSp+8OqvVUYTFprIxn9c6QozNTu3TYWfL5noWBZxBJt2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=f/E9MpQDhMynjCyOVkIwYLPVBdjgRVDH5uaxW+2/5C4=;
	b=bgslkM0rzqUAy4y3TW8DEtEQVlbMbXQRBNsTtVJ6IWqZ+gH9SxhNglYvOHF/tFOl6WiW
	 X0Tl+qfZHsbRd7hyAC/8nHiHuiHuQMYSM/ev5ZuyBqvItVVcTu2PwW3aJKOckRBTiF4+c
	 AfY4GeDGJwm5GPuLTu9+Vfm8HtlRdnLOafY70nyWGCC7m1P+RKEE7gluvWYlk+AVH9BSO
	 iBtvbPwa+9694qHkS2nGKJ5+46cgqG8Lh75Jri1GrnJ4hOW0a6Y7xDsCloFXhTloxjdQ6
	 lZ2XDgPcl7uuP3Hy9SlKGj8IXf9/9NiBCTXqEYOwT2YGZIW25qj4x0SyohtmnKkjE2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z7NPcjJh;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54CB5606A690
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54CB5606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z7NPcjJh
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-385c497bf94so4951722eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:59:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145169; x=1797749969; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f/E9MpQDhMynjCyOVkIwYLPVBdjgRVDH5uaxW+2/5C4=;
        b=Z7NPcjJhcYGg5qK+Dbtd45qlgswGXYextfbWIUO/Mwx8les60vin3qItPR5fVuE534
         9AhFiDUOEcqfqW1WlQWpSaMYs/V82UOjgK6FRxfTSwvU19R9CVEZuGv8J5cuq6IUEii+
         leKGG1t3crwxNotTEr5Rb4p0cRJege5lFgLrt/ECMDXqSReY1nTsVQSRcJDkDReXV4BT
         ZO8TybNm2wlQMChwWgQE6KDO6DOoESu50WRMy2d0dhp9NgPvwQNGjrMEM5bq1MZk4jZB
         3pTjCqA0d4KN7No9h8+4VFsnnCoB5Y1IhhS9VF3hu9rWpOeu5IS/sYUBABFyMfFhSbTw
         izUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145169; x=1797749969;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f/E9MpQDhMynjCyOVkIwYLPVBdjgRVDH5uaxW+2/5C4=;
        b=gdEpCGIqqUfwzcK5MPs+0C0R1/Dm8FPsal153ADjYMNYUROfWfBfD104MZrZMuvTCY
         JvE9hluSjOw4Oe2eTSUb+Kn+plSoUlik70UZoNLlqOR9vufGmsdZt7cy1Tnn2YN/QAXc
         pXuU1RciZUf2Yj/GJ35ipZiIaO4AR/0qwDIFnWzMe1k6OLJ/xzvpf0QZOjnfoa67pSsM
         hYtVH0UtiMpdEZm1AF1B8iCXKEfoZWT4xP+hYh8GCmK5B0YNdEJvnj646EMlQRSl6Gie
         GYzhbEYu9cCyJhKews4b2XiOSMFMydG66guFyQfptjpe0lyawCSS94+YTZUl6CVyL16P
         LprA==
X-Forwarded-Encrypted: i=1; AL+hErF/aGPYXoiaUGgcQE0CP7yy80K35sjVoq/rZOKNsydYme7JuWBkZ9df4Mi+FqQf+RZIN3xoaQyLyCFZNjk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhU8jQqnUZv+OpRGDdW6oeXKY27ypAohi1n2Jveyz9+boelMBd
	rxm0/W2icayItii6/pZ5c6dFThR9iElyI9PEJ6/1E8NIYtNvvXkoSgRA
X-Gm-Gg: AZFdTZfOVHfqmSsy3ePaNGYGs8Ujpx8EHc6gQvfXYdEoqO6I7uWrbxovkCuB+uzubYB
	hKKFf8Duz5e+qNAZo8hQziGHQijN9TwHwmgju0XIDI+yhQo20CMiGCgy5m3U3v+G1Ac1OT1dhr9
	zbpr8UftXjaBhzv9uPR8Rwho5X6UYS7lltwm9cVPv70jUumVxzhhX8QQcnILYsZbXg2qprXpdg0
	8Q+OQVsoNoPlxGT6lYjZIQSNFBdpDj62H4heMgszTVg0XmHwMOscddbUNQHmw9s9Tt2WKnNsAmS
	ECeD/bIPyc9zG64Js4UJECggfuvUOdtyN1k5GSRv4+IkO5sEHs0luvyW/lYmntIsmeWvc3ftzWl
	RgBYXsj75ZpSR198+PD3Tri+Fi361DRLA5MSH4lTNYI8nwdBPjccLmwZG5WRj+k3ZXIjBygTTqK
	v1mTFOe3tZybKKtoXjec6HxmizE4/WUyrlT1nJ5bKdK43Kx8lwXD2L8xYrwX8x71Ap27HaijGhF
	DZcoSppj8UHNdOfteQ8MdmHLxLzB+4/7FcZFBBrHTEAPraMfV3n5sAYskuu72fDYj7l6y2zr8Kt
	WhtYhpwugpwq293YUVdONulmLs8F+1IUU1W7FyYDkC6KWFr4tix2MiaWPPHTthavo2P8/SU5jFn
	U/DITtewVBw+/LK5wkA==
X-Received: by 2002:a05:7300:7b81:b0:389:c26b:7cd2 with SMTP id 5a478bee46e88-389f63b1d06mr4224525eec.28.1797145169320;
        Sat, 12 Dec 2026 22:59:29 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm16782333eec.26.2026.12.12.22.59.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:59:28 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:59:11 -0800
Subject: [PATCH v3 5/9] pinctrl: rk805: Fix firmware node reference count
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
Message-Id: <20261212-pinctrl-fwnode-fix-v3-5-17b2f02d030a@gmail.com>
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
Acked-by: Heiko Stuebner <heiko@sntech.de>
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-rk805.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-rk805.c b/drivers/pinctrl/pinctrl-rk805.c
index 694a47d95e17..092c0f0e82ec 100644
--- a/drivers/pinctrl/pinctrl-rk805.c
+++ b/drivers/pinctrl/pinctrl-rk805.c
@@ -605,8 +605,6 @@ static int rk805_pinctrl_probe(struct platform_device *pdev)
 	struct rk805_pctrl_info *pci;
 	int ret;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	pci = devm_kzalloc(&pdev->dev, sizeof(*pci), GFP_KERNEL);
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

