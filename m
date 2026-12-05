Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452764;
	b=MY9mLRm/6Fr6d7ndPvtM/TruSTbCS8Yycii1j1o0Mjj3HUBTeevf2wzwUfOt7CRwrRUX
	 yx43Z5ypJ/L00wRHMMDsOOmN9tN6tZxVfjCqR6A1zTnQYkg1A6Vo1/YDnRuhGImCJoVbk
	 QfmQYA398wQ7EOJTZWGL0Y2xA5XBrFWWs4CGSbo21M2KgESTHb0sDsgOm+xYdtCbJtoGH
	 aMheTtlcAZ5RWn8Ai67L8l2Q7AMtI7fKVK0qOD4OFn7taWrTgDI5rmQn5nrMTCW2kk3l2
	 6tQ0GaoOMJsYOmjjUVntH7J2IMJI4aY0D+PpElTyQHB9xFwaLxRQ6i37aiilFYVbnng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=juaZnxbU+BFRRDNa5bmZ0GUJbnr7VdIRbd34DoEH5pA=;
	b=c1YEDJKK60mCHjC6BvHs72coV7kGvGWsEWO94ORAZZcIkfhCujL0xN4xfq1CjDK5j1uu
	 WvCoh0N8dJaUDCYt+uMt9BWsbVfzZ5Z3p92M5XrMsWqAw5DVQjJ02hMhqPgnvs13GMHWl
	 i/qVYlBra2qBnqvDtnVkfWxm40XvG1QKixz6BrNhRyfukEVS8kbfC3fPtQSoZ6xXbnMNN
	 VoGS1FfJZgVyOdIOF0chgy5AwNBhe8g1zarkFJzmwxNBEO9vWGd016ax5ng1/ynA56nnP
	 XQ4JmLe+hwLXqq/1mxC7c44iliSait/Ae7aVh9te0TKqUa1vfEdIB3JsLyx2QwAoIAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IKw6cpZB;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1759F606A6AF
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:39:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1759F606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IKw6cpZB
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso3780885eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452763; x=1797057563; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=juaZnxbU+BFRRDNa5bmZ0GUJbnr7VdIRbd34DoEH5pA=;
        b=IKw6cpZBnxbPdLAIARDqQZmtLO75eunikm9y4pmgD0Acj7n2Dmylb+syo58nFh/XIx
         rdXmt12kaQVjkAjWNlYaiIDXCVkxSlAtp9nZJ00ASXoCsrwsc8MVFiLvnGoum+d2Ra0F
         P4mbZPSQG6GUmFxqMyZfa2qFBPs3/uKKZffPqU5LDbzk1SwShKRFAiozg3GZ2RJUmCZG
         FG4hazx/VbNQMrrTYRhL9kuvHy5zuMglD/Wlm/BWZy78G3SlHMr4++XQ4d5YBGZoV1gs
         vIx/U4hC+tvp5MqHBnV37Iez7mHIR3u0jgpzEIyesKaPXyNUFNlUr5JQnS5UHcDLugzf
         RcMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452763; x=1797057563;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=juaZnxbU+BFRRDNa5bmZ0GUJbnr7VdIRbd34DoEH5pA=;
        b=XWspMRxtUOGA8VfZXf9j+EZ83IABfbF98TIPinLQ5Npxio390nMZobgoinVtYPLR5F
         Fi+R18aPDNRvjZFn5dsk0nBzLxGdVGYnjhUPpcR7o6IUHRViiPiKLPuAHoHv5dPG1SrI
         pj5ae0Ul44CMnc2TB9/qVIPhaIOJztWefIupNidc5OCSOdTQRDrxy+0EuMdRT2bJdqKV
         MrEv5+ptP279/qDcsGHcTU/F+TkEqmUjeU8LaalbG+PZWW8XOkrOkj6lz4YzI9jmZpuk
         BmWC2ld5+bJbw+oObEjer7qIFyQOnEMy1eoXGfkqhffdYtbKgij9Hrr5hldc9G6ocXGQ
         r7TQ==
X-Forwarded-Encrypted: i=1; AL+hErHyQbhYLhMJ1C/xCeg28dpkNmxNdbLHqwSgmjAtqSGC/BBhzJ0iZY83CECrixraSlrwcisLLoNgfD543bo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqfFLgeWbl2fyZQDaAeqib+Wkmj9ba2NUDJ+9fRMDCbx9WFwyG
	jT1vsUe5hzXSV4j40J51GGb2QOQ4ua8V97E+Ie8EygyRTzRuk8D1+J5F
X-Gm-Gg: AZFdTZd3hXD1YOE7qQ0ZbH9Gnq+jdrzzQk4nj7Mn+kHwVZt5ml6nO+uMu6ux0/Tm/lm
	rtKl8WNDT71ZQSfeC9THSimEFtmOO2detM3G5tZrL2JkJM3toTVbYdKYwBYQGW9XrXVc+KF+HyQ
	8oh3rxS3eUFpOhJz6NOSMr0U0xPcY54NrlbrnbAfZTMkmsIlhV2wGwrtFQky346NzwiHzH1AQQ+
	cdCEVAzYsLbMV//sV9Rrmo8j8q218xrMf5e8Ft5eKVjeMFUYbo36n2c2CTlp3KXQ5lmnocthTSM
	gvmtGI+aDPi6q4PrJZUu38bZDcnrGQSbxetMDjp8eQKJZ6nQBuWJw+rpo4t1tk0oP7pMMyqH/RR
	8xor28XiQhn3uEuhxnoS9K65ZI/mZFXYWWuPyeXAMZt8/Sil9A+qRyvuvj5Igjezs2DBjDJJOw0
	7E1kBMlYVb6ksitUPm+5zovdh5OHEmDHBketu2T04F5JT1P4r6vl2c6KaTtI3nlnxHWpMkMchmI
	QzaNG94w4QDh5vbGBk/Mw5MsEHRFcJh82HbFuuLLSvnhr+A1U04NjTNJSlYzCrnkPDhiloT79rk
	Lf+mouulLNON3Z83iNaLi2h8lfr18g+IYRnjeAIgzqkId1Cl8cNO6s7ss844hgnMOYT1DEgO8Iu
	sBwS3awGVqzWMW5Qgmw==
X-Received: by 2002:a05:7300:cf0f:b0:386:abe8:32b0 with SMTP id 5a478bee46e88-387520d05d0mr4414928eec.8.1796452763237;
        Fri, 04 Dec 2026 22:39:23 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:22 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:32 -0800
Subject: [PATCH 04/12] pinctrl: da9062: Fix firmware node reference count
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-4-8589cbd35fb2@gmail.com>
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
index ab62b802bae3..40a2535dbb41 100644
--- a/drivers/pinctrl/pinctrl-da9062.c
+++ b/drivers/pinctrl/pinctrl-da9062.c
@@ -250,8 +250,6 @@ static int da9062_pctl_probe(struct platform_device *pdev)
 	struct da9062_pctl *pctl;
 	int i;
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	pctl = devm_kzalloc_obj(&pdev->dev, *pctl);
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

