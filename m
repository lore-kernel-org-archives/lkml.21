Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452777;
	b=FAdh6Ov6T8o4scGf1F7QBGzDAkqZ60vFRe0CyBcvUGjwcS3tKr5O1GYl+L0FXBaOnfDb
	 XdndLJJXohxuebaFORwIUUX27wMAX769UcTM/DMHLj18c2xFG9h/fe5U7z5iy8aDrHUXk
	 uN+HqtT9wPQkSkAcqi5udHw+9ghrdnR/vkd8czzaMX8Jo2Dbr22TsmVWS8I+69lA2V4k3
	 pYL0+I4kgJGB+joicAJukek+enM0eOSbEKL77kP/0FyEB7xli+mt0XuihZMvl5Af3gzcU
	 TEY/AbPTkMF3YlY7swY67Oca62smj9DSdlq0BdjD8QXAV2gmfapwWvEcxZVZSoWsOeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DSC2/Yyjvt9z0UeR+a91rwEBi0PdEvA/NGwaZ3A6d5U=;
	b=j3HcKHDjtGcwM+yv7GZ0ubk08ijl8O7o9o2PrKK5jqd0bcwlkYbaahFjy97KnNyu7TIf
	 VadgNa3A1q+htvlI2yn5ETnyhTqpMJH1LR/2K4u+DaRv4gUO3QsHMkQgr7LDvtK40B3dW
	 Oz82UYntMoBAGJ1rJD56vOgjjoGxdSExpU53pL8VIxonwLnd3T0NYVMASn9qumqho8h6t
	 YAbd0Fcum7yNFYBiR8EFG9ejucleFgP11JJP1YnqTcNfbxIMYX5a7huyKw0t9I6yQxKIc
	 OGxOrRlq6JeMQU/vE4m1oEk6CTMh06EhMIrwDaYJoUFZb00u9ehsuONCD68GRWIsKmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lrLM8ybO;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1064A606A6AD
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1064A606A6AD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lrLM8ybO
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38699cf08dfso2280342eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452776; x=1797057576; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DSC2/Yyjvt9z0UeR+a91rwEBi0PdEvA/NGwaZ3A6d5U=;
        b=lrLM8ybOsjv0oQSHx0pfC3N7DlhTH7T4rvEORKO+1d3o+3KD+g990czoeSQSrgV6UZ
         yOS76EcoeT/RfZeCpD7AdUQP3rKY57ZHp9kflNyd6f/OLmMUMRO4czPgjkiBv0L11wSo
         elLAewYDBnlG3plyXRjtp2JlAtxc/ZJIEDSeJAjgzZLkdGCS1Wa2MpZEibweKPlIusq7
         sV+R9l99JzyWi3B1dPZMKgG9wzetLWPIBSfxJnghZPvsGk5d92XqNCE0UCOqziPa4hgT
         hDsHqAbs5EZyOhuQwSoMGfqwdd4K5BHYoKV70fKGUCRYotDxd84Di1VlwSC+zizVsxbE
         qyxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452776; x=1797057576;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DSC2/Yyjvt9z0UeR+a91rwEBi0PdEvA/NGwaZ3A6d5U=;
        b=M/34Mc0P8jYiLPhjQ7Iy/5Dp6iymdKOF7BKiaAVS4/7co8gPHxJGtYzldEL7ZwdQln
         D6a9hLKqg3G16tEo0QFNBTDXFCiTa/9/5SGnF9IqqfVtCd4G/endr6Idu3shZTrVcRaD
         qHVNVEkmOIWL/SxyKyngWFNTYq2dKmCV/20791o93AGm6JxZGIZ1vQqs9kbOPVMkPHCv
         8zXzKxYCqOqwH+B4snUZq6rKuxweZjlgow9RMS9RMstG9Y2APE30/+imzxPJE8RDvkP7
         l5jjeA2NXPr588NeqAKSMmLW8pQxKbfxXurnXlI/6jBbM7PAgPkBsEJ56xgbAWQ0wHRs
         0vsw==
X-Forwarded-Encrypted: i=1; AL+hErHxDgEbdoMi0laKny9mIDyGj3+5wPTtV3UaNiVhmNyuABA2+S/w5M4IdMhyO7veT3qeeQ83p7nVKxjRy/E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSNMwyYnd7WCJnlTRIkaO/sh+VLHY3A6UQiVzTxkGbrBAza2gZ
	3AKQwL5y0Q12NlP6xGaZIGwha8qhAWycN7iMon9G52RN+3aVqfDK/wcI
X-Gm-Gg: AZFdTZcjzCntsEokrWAXgqlkC+Btc1yHB1E7duQF5/BxPsociFn+QMT3OndDfg0Yf5N
	xw2v+O8BJxg2ZM7ZxQeJ2xPjC31owZVVvdaUWY4Aq8X4gh7UzueeWzef6JiwMtXJMOsFihCIh2y
	rlO2pjGbD7Pg8trPNbkpfUxJK0RrOzTssDujpde2NKLXSP4txZxJiSwhh9iwWVUz7I22w/nAgwe
	CwrTYmozAiejKoeLKGGJgcYY4/04Fj7A9rRzuWRjBxdMJuuHOMs4a5s0sWl5zUIi4lR2EREu6Y+
	vHqoAQHeLJgeDAS89f16IxBGIwryS4P5QFswRTqT1s/WE5JDpwmjcRvGos7iFO52UHjhgrM/8kq
	kgiF3UCnjAE/GWfk8VkD1yAe2Cr9nbzo5avznxONKFh1t8RkRVspgMVgrmYy/WjDBFGpcvaGNtx
	eYx1L5/j3BUCGT68fi4xA2uvLXzI7h5op2OLNOeinXSEzSC197JS/N3uFCsVmYo+mMASpHHSI3S
	2fVr4EBPGoKZ9mGq41UiBybmZ7ZLhQQGZIQRBoqav22CnoWGe1lak58bHZYboxe/aOIfwqKEmDt
	+okbeiktxuyGpMoYjiVJyvSbgOWN1M8XILvUF+D0NLwRo2rBaZERkCQ/M2qxcnqzW0s+krupWGW
	vvzvl2ffxhGpdRu9YJA==
X-Received: by 2002:a05:693c:4150:20b0:386:a0d1:1b41 with SMTP id 5a478bee46e88-38752199c53mr4625160eec.34.1796452776219;
        Fri, 04 Dec 2026 22:39:36 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:35 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:40 -0800
Subject: [PATCH 12/12] pinctrl: ep93xx: Pass parent fwnode via pinctrl_desc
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-12-8589cbd35fb2@gmail.com>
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

ep93xx_pmx_probe() calls device_set_node() to copy the parent device's
firmware node onto the auxiliary device so
get_pinctrl_dev_from_fwnode() can match it.

Drop device_set_node() and supply the parent device's firmware node
directly via pinctrl_desc.fwnode instead of mutating the registered
auxiliary device during probe.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-ep93xx.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-ep93xx.c b/drivers/pinctrl/pinctrl-ep93xx.c
index b357aa2c138e..d21ae47bc857 100644
--- a/drivers/pinctrl/pinctrl-ep93xx.c
+++ b/drivers/pinctrl/pinctrl-ep93xx.c
@@ -1401,8 +1401,8 @@ static int ep93xx_pmx_probe(struct auxiliary_device *adev,
 		return dev_err_probe(dev, -EINVAL, "unknown pin control model: %u\n", pmx->model);
 	}
 
-	/* using parent of_node to match in get_pinctrl_dev_from_of_node() */
-	device_set_node(dev, dev_fwnode(adev->dev.parent));
+	/* Use parent fwnode to match in get_pinctrl_dev_from_fwnode() */
+	ep93xx_pmx_desc.fwnode = dev_fwnode(dev->parent);
 	pmx->pctl = devm_pinctrl_register(dev, &ep93xx_pmx_desc, pmx);
 	if (IS_ERR(pmx->pctl))
 		return dev_err_probe(dev, PTR_ERR(pmx->pctl), "could not register pinmux driver\n");

-- 
2.56.1.987.g2ec0ab4260-goog

