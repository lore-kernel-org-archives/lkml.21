Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452775;
	b=tg0VwTZIqZh13orYgef0vMYqkNKkmUNnhXGTiSLqfCTaDO+M8ENGFgEwy87YBQlIMvOp
	 2eIBCJLrhprAn5Rl0UcDu/lhiIpInC2bUzM41Tci9zFjlM6Cyp5azuc9Cg7tMCPco/xtc
	 o9/iYXzfUwXOfMfNnnsQOGRY5CgWcaJIZN1V2zc5kBU2DMczf+ub45zf6ycgK4SRHTFKf
	 UhaVHiQ6dwKgNTP8zT3MeXKbIavfspIT3byALqgDJPtejsT9SuFsuP+0z2SByZ8EOzm9J
	 7uqRswW/hyHNRsYVNffGVDH5y6F2mkz2enPi4Hd3y0lPHXEz4E5yieBXk0mC8sU09+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wBEEqsG3VFl3WQBm4Ab09468IAII0dqwu0zj8usG3zk=;
	b=4U5PDYvDMVzBzlfIqW9mVG4L4TDozy0/eFhpvyqEZhXIW+6IOD/rBqBp+kKvOZJT1062
	 dLrkQo+5GtRsOlNmxrebkex4QhHKsUgJ633zAcbEe1EuzaqoiJhTBSsT1IRcc8/3i3lmi
	 o1B+BdPi9HGlSZKkKqiU5tV8YL11zmPhnIGwkl2no/OpA3ggrOlTaxDUXgjk8o+yaEOAW
	 XdJifaxNbbz5k3b/YsjwKoqYks7a6MxD69ZEIvK5BXJB4MVRj4afNOx5EOL3avzl7Ai9v
	 j9f8IzaxRnzDL8t97fJVRsgaASa31vrhmJDYQ/LUwxyOtUEn4WfP4YiZiL9hwCKwrCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3scDI6u;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8830460A3820
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8830460A3820
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3scDI6u
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33fb4680717so11547eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452775; x=1797057575; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wBEEqsG3VFl3WQBm4Ab09468IAII0dqwu0zj8usG3zk=;
        b=X3scDI6uyxeAeI/z6FUpHWMXAn9yJEsZIlmUQzmuaZ5R8FA0uaOWXOfZIQSxR/nKHs
         pxDzpxTZP3cHrz9uCcEpDYJUw54fVjV13iypN8QHOQ1Gl+SrvwJY2kNnHuR3j0mdrPwB
         2pZiNAoibJ0FbJ+71FXetOj9tBErqA32PkJSZAU+PEQklBaObHX/0LIMmQfOnWGlvOey
         8Ry1oMcHFeOsLZnXnFXLR2RHRg9eKkhuATZcTwF9qU1Co3akQ1L0mWjP/0/uCWWmysN4
         kgdCPd5SsUNKUz/RFqVBCyawIu7yj+fgW9N07CDzrFK6yaMFu6lo8CWyEVbRxGGauoM9
         TPng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452775; x=1797057575;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wBEEqsG3VFl3WQBm4Ab09468IAII0dqwu0zj8usG3zk=;
        b=kS1zZZAAHgCf+r7Eh4QQfML7fzlVT7QrNY8AAwYzxyawKlMjqHkRu886wHsUtMf87x
         AkYnB92jqXnClcrMlfCt3ntLGOpUVnf1Klk/2arWaK/zL+yyBNsdyp4OuCktdN1zKZWJ
         CvRGFw9c+S0G2FceT0xu3BZgw3bpKP+PcLgWitUbVJy5VysMOgfyt6R3Npz8IUquF2E8
         QHjU6+gwLuO2aRWKqPDNeUTIN4XpN2oz5d0/fTm7AC7gyVVl/kPkXztxK34Imhg1R0JQ
         oVyTdOXKfkzfP9QGNgfxAHaep8HejK1rGbGbqr0+BBKxYnGl3yr936MYJt115OUF5Srl
         STng==
X-Forwarded-Encrypted: i=1; AL+hErFFW0wG3UDqTRn6FaJ8dnHCK6GKr41Ero6A88pBZw8eg90IIkZJYCqtm59/CR/lpRR2RQWASpCZiel8lMQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uExums/4A/BSLJf/Hry3wv7HRZz9e0XQf6s3dcUk/Af4vsJTbZ3
	nzyXiz8b/BAPmzJAvZMoxMq+m8RGaPB8c+2ODWwVce4YtAngMLz3vQXw
X-Gm-Gg: AZFdTZdQF8NfvNBe3jLt27kQAUP/NM5r1vP1hUDHKQgkNARkZfx3iTN1oFwj9vvKlZY
	KeTDwrfrcj5IvExXcs+uFZJPvHv9Dpj4VqQdJxNB4cK17XUt+RhX7MfUFvnGdiM1S4DlqmADdgN
	JnViECf0Fv72luFIBYtTB7im1BWcgiRh/v1cNLOpq5y3ow0hznkJ33MNroCWJ4jw36Vn7Zv2L+w
	+StKhGDTqSqmo2WVBvjq/RBimZsr0B8gi89eakuMCaW4Lh8+OxW4tR3fyW7OoH7/8KeyeWFqMV3
	TwI1gIuRwocGmN0V5PP/hx8po7HHr9gomGa0gnoGrbPYl86++NuFQxzOdGJTybun0KIL+zrbJt9
	aYSoNPiM5pWDFczTlznCXdFDGosyVjyjeS92Vu562F7Ptdq8TctQ4giaMedpw4HSMtm2Tv08VGM
	5hfKPR22xLYF9cfhSNZp68CFntj26R3llz9vmd2U13k7P3cFcL7B+ibFzJbaEj7QXOwf80CVrvz
	W8rPnit+jrx2zce8o8PQPRK+XEZoP+6aia1jXDmnWb8ppweK9LB10nH5n6rJQeAjVJKI0rd1tGC
	Dqjecx42J0w4g5+HJWnaviFJW47zCRbFVUwP/kdw41duBTaSYNEkAXZI6RFtaiMpSObOQlm1t5v
	aI8CxRDI86Pjg2S5i2g==
X-Received: by 2002:a05:7300:ff42:b0:377:678:2309 with SMTP id 5a478bee46e88-387521142a7mr3830681eec.15.1796452774633;
        Fri, 04 Dec 2026 22:39:34 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:34 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:39 -0800
Subject: [PATCH 11/12] pinctrl: max7360: Pass parent fwnode via
 pinctrl_desc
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-11-8589cbd35fb2@gmail.com>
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

max7360_pinctrl_probe() calls device_set_of_node_from_dev() to copy the
parent MFD device's OF node onto the child platform device. That
mutates a live registered platform device during probe and leaves
dev->of_node and dev->fwnode out of sync, which leaked the OF node
reference on kernels between commit 7b5b51b2b05c ("driver core:
platform: count references to all kinds of firmware nodes") and
commit ff4e64e69415 ("software node: ignore primary nodes in
device_remove_software_node()"), and underflows any secondary software
node attached to the parent OF node during platform_device_release().

Drop device_set_of_node_from_dev() and pass the parent device's firmware
node directly via pinctrl_desc.fwnode.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/pinctrl-max7360.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-max7360.c b/drivers/pinctrl/pinctrl-max7360.c
index fdf2ac8276af..dd2ad55b78c6 100644
--- a/drivers/pinctrl/pinctrl-max7360.c
+++ b/drivers/pinctrl/pinctrl-max7360.c
@@ -14,6 +14,7 @@
 #include <linux/mfd/max7360.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/stddef.h>
 
@@ -190,10 +191,10 @@ static int max7360_pinctrl_probe(struct platform_device *pdev)
 	 * This MFD sub-device does not have any associated device tree node:
 	 * properties are stored in the device node of the parent (MFD) device
 	 * and this same node is used in phandles of client devices.
-	 * Reuse this device tree node here, as otherwise the pinctrl subsystem
-	 * would be confused by this topology.
+	 * Pass this firmware node to the pinctrl core, as otherwise the
+	 * pinctrl subsystem would be confused by this topology.
 	 */
-	device_set_of_node_from_dev(dev, dev->parent);
+	pd->fwnode = dev_fwnode(dev->parent);
 
 	chip->pctldev = devm_pinctrl_register(dev, pd, chip);
 	if (IS_ERR(chip->pctldev))

-- 
2.56.1.987.g2ec0ab4260-goog

