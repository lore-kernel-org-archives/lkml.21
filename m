Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145165;
	b=VR9nf9Wg7vHKs3Nbp6ATW/tG4eSa4R6E+B7S7e+8YrrcX4/FnFJxw3cfYk26SW+VKKlt
	 uqyhe1nzTgVG4iJHxNbyZsqnpCjtVjY0QGJEhyIZMx1sNTHJOCSHi98dmS6gMStrrV4tF
	 qNPdNKXKNnWa/T6nRjPzGNeakAbztq8RJiuVtgQDniJnDmdUIhcrlCElRwxHnyD6z1RBL
	 YISJy74Ft9wJgzyEsKL2ikOkzUcAuPtsXhNqRFCXkPTIrL2LpBlVvqwZpv5TqfvzsC8J2
	 Z21Ca6qkBGojZHoXksN4nG8Wv8jm8d7hBkRQj6Ux/Rb5Fy8+jZ5ND7az4ewWDkKXWNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pCB0DPtB7BbrW0btriRb4KKPSDCZ/SyzukMnyMVavl4=;
	b=THq2NH90K7TjTD1UAu1xR5Q/vk+mYrCvgmM5+8abueMlugCvUBqcb945m2yNRCQyQA5M
	 HkwfEzDDgwQ4ddSROo5sYmmGCfUF/UmxQUS7A4Xg41Hl1Y/O/kGuh/O0oAg48ER5g2WYm
	 Er5dI2Iygl+2u1ID23zfxvE1Nk4Vd9iu5K+GL1W8HTJBWGvGf62iUCTKBJYPCFDRkq7K5
	 KJswSWin2Mkmj+alZCZiq0MhFiycG6dUfNv2apcHtbeOfjDooA2AuwDQUDh0kPFyNTnBj
	 T1YUut9VLhf2zwwrRjLn0jCy7fiPdo9SP5undWKYcl9/za/zJUwm4Tv7JT2r6DTfVdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LyZ1eYo1;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C89606A330
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:59:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9C89606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LyZ1eYo1
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386ab9ab619so3668380eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145164; x=1797749964; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pCB0DPtB7BbrW0btriRb4KKPSDCZ/SyzukMnyMVavl4=;
        b=LyZ1eYo1MSGbpDp5jqWZg2pRjv0nLs+FyL0nFYOLvlffMVDYABJfWl8XZlYv2XjXF2
         pJI5MO8nHsvPcroGROoW8vym62FstJgvXU+bGm10aQMNczntW/GLDxjyYwxvy4ZTCOiP
         gCaWfrmzlgYfl8bNVem1KLGyV4K8ntfIuK84lS+LDRbPXiHvybBv8y5AbFmrVh/b6Of9
         hpgHi3hEsHKe9OfcNMLdKzKOHtRVw88iClXoO136LRKduiX+2r0zvGQJ+xGXq1rHgVHG
         Gkgk9Yg6yA7mzU1rwz3+j1Hul1gZST5LcusFr8AsGX8SnU8tSjC6kMhwQo1QM5UD44PZ
         gHHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145164; x=1797749964;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pCB0DPtB7BbrW0btriRb4KKPSDCZ/SyzukMnyMVavl4=;
        b=J5l9jFpihKmaNvVdtVpZq0YhZtbryxC/0QI73Zc6mDHDXtYdxEH9j6tk1JvROQQcez
         bmclIQ0FRWKQGTagNvx7Qa42KyEwe8JVpBxWVIrUCQXQO/MfYQZYJ17LLUlsfHIeG8n/
         ZkUZq1PaZChWxtfBc8YOhI78t64ZzanAtXjXyVjS/Y5Pb6EU2Q2G7LEKP52riSMY4Axg
         Jy34B5J7eAVm8AI+k5Ug55OQcpNCyqzzMb4ITffCQzr+DmIWeBye0HNxeBgJKBWgfWW/
         lCHYF7c+rzMP0hPrJL0g6goZ7QiaM2LKye1jrayqS+R5iGtUGbFfsePdkxBW26PWOGcz
         6lvg==
X-Forwarded-Encrypted: i=1; AL+hErFHPhP0Z3JHkGkp/nJ6VcF6guUBI/QL68eCKjV4jK/Em/VzcRFA2RGy6MmeVzR01rGQQI8BEeZUlZtKvJ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9TgoVDxlOHSnjIETxZLEwuqV69a6YKyHNWh1G8cPuO+a70br1
	QlMhMCuI93nIczHkZt/zf+AxpO3aps+hgzmkizMqtcdaumlQ9a19+Gea
X-Gm-Gg: AZFdTZc6kV5ylvO1ai1UV1mo92uYonTL+hGEQDkifcXelCK0D5NZsohLnd5p4NBIk46
	FvoMKfRR8P5A2qJm4eQ2IXbO8/C6Q1dU8ZMyI+a6g4WVaIlxJI5m3SHg7n4Gq53Ugktjp4u3Eyj
	AeA6a3NO4FaRl3D5/NNfRSv+JjC/EyubJfWFENhk6zHFxK3P4ZMapsgZ5Fqsf/hzsfo3dH/5zh+
	ASDFGtYuI0rRVqUCyP0rbEGf9kPSy/5Ylyl3PR9aF3cBBYVXTy6MlX65a/IjLuvrzaG/wIiKzBZ
	60jmzKTBE3Vcaeg+FFc/+tqsOK0PDn7wK7+GnyadOu/aFzH2sSp3giOVy6vg185aUyCqfh9ggI0
	/Uo3kMdGPEvA1C5K0csUqxL7xeRYaGHAywtJYbRxGg/dcHIBR2KwvDqvjLJA4wb/LWe6IINNY+A
	EQiLIiL3X3hI7enqe4y1brEERFAzuCYtWD14JIwYm6C8cCftS6Y5K3/0G4M7Nh5/qHNb103pGkj
	wGePLEbFr6ExS5SjeUt3SvuHieUTjgn5atpVdz5Jdeh7h/7+iIsR9zLZ+nsQ+3GOFIWg8TQ+JZy
	CqiuyaOvmguEJxvLqLyO73Fovy4mtWmITC3VI7Nllx1YK3Wf6vHC0RB/hVj6B/NIGwB/U2sWk5w
	Jf7yzJrAGDlo8CUpaEw==
X-Received: by 2002:a05:7300:30cb:b0:386:548e:e533 with SMTP id 5a478bee46e88-389f634911bmr4511059eec.18.1797145163797;
        Sat, 12 Dec 2026 22:59:23 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm16782333eec.26.2026.12.12.22.59.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:59:23 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:59:07 -0800
Subject: [PATCH v3 1/9] pinctrl: da9062: Fix firmware node reference count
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
Message-Id: <20261212-pinctrl-fwnode-fix-v3-1-17b2f02d030a@gmail.com>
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

