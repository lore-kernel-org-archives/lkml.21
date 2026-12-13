Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142522;
	b=mdLp+1T0ktE+FK3hVC83v2+fU0QQl8XE9DCb3p82div5OTKzDrzNT9aE6Vz36JcAWO9H
	 dn/+BB9eilTdV+qtvhCuJaKyy1kmZAew4ngaSUwYxaKGnfeXlz2/qsUC0H+R1OCPuqtIL
	 zpTX8piIKDjH7D4u3/uTo6sTwmmmKd9SKEjhQJXMFELMUjSdhxdg9xid7wmyGt0QBdg3I
	 lJNQM21f9hE2KABF/tYCOKUeu0slRfYaMNKQBNdCkv0s1LIjvp1CofTe8VyVl7g+GmZPm
	 bAiivgIEigPZrjcn2jLnSPlujFZgk8+iTnhioj5aEijVYXzm5oJ6X/ogy87vHvKkVUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=f/E9MpQDhMynjCyOVkIwYLPVBdjgRVDH5uaxW+2/5C4=;
	b=pLtHzE3h/2tvGdTciFBXlKcDWdbTl55cTIz7whx4WkJtFoUvGwWy70BElyEfIYSG31Uj
	 +fxkP7jzhWFBw2z6mDa91A5H78pt9nhWE6yFNq0iWdnLGXXUJgyw5W00eeRkWH8rHC5T7
	 3k0xSDtRYYdJiZNPNK33SCS5ZUldqbx2fRHKyUCI8fOM4O3dw5lvc6NNnffQ2fbRXieMo
	 lOxXwiwacVuDDoZtBOkaonGlZhVITAyC2RpVoo0iz3B6eHheeqyLHF5Km+yDG/mQ3qYAq
	 yBnTLA/jJl7XSegTBU4VsDB+DUcm8aMnUaZmTXzZhW/9MbvKpNb06Us4AHnXEa9SYhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FSI66GJa;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB517606A69C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:15:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB517606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FSI66GJa
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso4202728eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:15:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142521; x=1797747321; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f/E9MpQDhMynjCyOVkIwYLPVBdjgRVDH5uaxW+2/5C4=;
        b=FSI66GJa+tN8u7vcq8FDv+oeCUKkDbWGssVF1jymVUJqIME9qbK2ERuZVh+4mQ/26c
         oWVa55UsEX+rKQGWaVhgNjXsCAg+/6Z/Vc40JF1CY64gG1NX17nHf9wWBilYEkl6g4/C
         kd/ybOWw3E0zoG6yF6AyhMkbdq/fePXkEavvpqGhctY4w6lqhfnTgmXdgIU5Aq5IYwkg
         pP7JKzACFbtw4maa2Fby9Uhpmi+IY3Y1+MjDEwPcxXIgEng/MNT0UbRZRP1rF0d93Art
         Wsn/nScKR/fHJC3m5KPZp/loKQwn0+wX6JEzu/0KddKoxgqrxQGvmvLksqjsYQrzPOjW
         Aqjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142521; x=1797747321;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f/E9MpQDhMynjCyOVkIwYLPVBdjgRVDH5uaxW+2/5C4=;
        b=BejAiJPW96tZuyDHJhp0HFT2h2twFUu17FpNutAEXpAJVw0oylq6+yQeDTMs1bu7ij
         LdP0rv99w8QNCkstMXzoNj20dUVzIorbSTS7teSnyGBHEa3pIiSBIOJHaDdLo8uDz8rF
         0TqgN8tIm16L6zLSFOMiLneJtCCOnWZ/FFCVQox4Bx+NpkbN35fNx80BlU7l4miGw+IX
         Sczs05IOmLGsyqPsVMi0vhuakqSMNpqwnjg5/FHSXHoPc+uSVSJr+0dURG2oKJRV3JC+
         q4PXcdBNan1VisRToAdlCtKc+cF6NuiE8xO2UojnHS0eyK96h77GYXDxJ6FovMuvzdSl
         K69w==
X-Forwarded-Encrypted: i=1; AL+hErHik3kxKgKGXI/LsNAAO6AOMp260dSnOkek/eWo/953o4obO1P0nS5t9XaFML6Ur9mlK8FK0xjeigFK+G4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmCFdAjP9KmGuhsvakR+b5PvlwGhwEx8IR9TBVVi/iBd6XQs0e
	W7gJvRNfaaaKcMC8e2ybf4h0qA88UbNmho5DLX0/oxVrtfRvEuLHiAkf
X-Gm-Gg: AZFdTZclzVVDNY0eIdFiOztJ9fXjMQ+vxE8vMNHHutDbiGu1oaFoVeaUw3xrTGoxaZ+
	lfnEjjPUmoj0YjpNHwk3ZjzFATj4sjyx7meMlAmMjhrLKspFLWSM+7+K+Xz0eSxY5nHDlX+usGd
	//WSBUs2WE9cexI0ddn1wyP3JLwKKdupi1kpvYTIxm8uWNsU1KlLGly42RX7+qCSqa/M2GfaorG
	YWZ8PKgt7ZSfKZc10905hWQSYnK4VRdt9NAEg7NQjFVSjWM9tXVZ8kpVYBGseHaeEFaPm1BQpq3
	gxs6dY1CgVS2TfO24YH02hvBR3Pz+mKnuPkBxCfwk63c4qK3MNiGjcmzr6k+mj9nIrKGpGKoVqw
	nQOfLMNb07RFKhqfsEReLL8oZ6nzr5A/wGuGJxczQNHKUt5VI6sBrYjVHhUWDgbJb66iViiSbKB
	149bW+0D5T09IE+9hlQ5N1fbPGHrP1KebMtvLyPOigQR8JQ+k9KzpqK/6tHivWH3Ur97wIacQ5s
	Rlww5EmpyhVPiQTYDfRP9qA69o3htJU9wa8NPtpM8yXKBSln/27RlE7UX3l2E8RAklhfgfIFWCw
	/Mig4ib86o2XnVgyJpRpXa+C+1Yr8goqI49Hz8FYlgUZmVC3KQsUyA6MjOKHDr7u/uf+5w/rcAO
	mSdM1JMr4WNfcOtHFug==
X-Received: by 2002:a05:7300:ec09:b0:386:b950:6ed with SMTP id 5a478bee46e88-389f6479526mr4339872eec.38.1797142520968;
        Sat, 12 Dec 2026 22:15:20 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm22145242eec.15.2026.12.12.22.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:15:20 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:14:54 -0800
Subject: [PATCH v2 5/9] pinctrl: rk805: Fix firmware node reference count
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
Message-Id: <20261212-pinctrl-fwnode-fix-v2-5-f5c24be62f67@gmail.com>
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

