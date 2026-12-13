Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142525;
	b=NxGvEPnj4yoDXBpPMRztIK5KKTsNZIIctVQzArX/NxsimuQzD9vl8Phpsu16WpkiS3Kg
	 L2NzQPHUe8NAu5NgbpxKwGxf4G291BgvCNYhLFazjRuVxnJm1ufapvbIx1xtAFiy3U19T
	 dgY+NG8OGxgLWDK51KgkfHeAEFs9SqrKnMZMv0mKNMikSHJH3kayFwNORqDy7o82HuQGl
	 gFZwdDGVZTuqErosVvkoBGirTrfl5AltU43qtB5COVGWbeMMmSg4IsTJoTbM66lV1u3Wb
	 ePYrF8MoEdJuM4eHqWNoauaWalN0uWG7R0yXETEURJ4egMDg3A2pdpMQGw70a7IGPIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pOYVOb4kuRVeGhKt4eTDgz0iwI0M9tYw/0YcW5zHEFM=;
	b=alSC34uLfMaek+/xYQYHd2fCMVvPbNdwlfw81ZJO3FtqSyoFUkQB9/e4DJ1iyhl+17A/
	 0ipdXBzWA0rAOK8Wn6Q/APGUvwoWETUT3B1xo02IYowMaWFtuIW5BJ8XJ+DVXcrvNjCpu
	 XtmwRgZdo2Le8M4XVmqUuxoAAA+fQTWiiP0iKUOI9J0r6bVBbhEADLm3DmDWd7XKWvkKR
	 xNi7sHVpPQre/U4bAu01MEHZUCCa6ljxaNTV8cBbGdAf7Ite7IFqvjvDE4AIihpC6ibnc
	 /Ia0jXlvjjqnQm6h0Ypy71caEZF9Ijbkqig+EFv/9B6wvwMeSr6lxXX1j5VAc238T/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=igkGUHaZ;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B11C606A68E
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B11C606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=igkGUHaZ
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387486ad5abso4202771eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142524; x=1797747324; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pOYVOb4kuRVeGhKt4eTDgz0iwI0M9tYw/0YcW5zHEFM=;
        b=igkGUHaZ1K63Iq2I90OyZY0K+Ejn3t3x+x9b0R4r+xL3SS/0GC2Yfz7zb+zJbdh72X
         Nb6oCfPpt/Tlqo6lQw5VAdQsB7rj5qyrPaTujh4F3azONMld3CAI/JJahbb/Q4/fbp+W
         O969Dyb7Sz7v1IJCANG6JjIDbPr3eSxevqdPUUjC8dBRTn1OuwYRN0nCyXe/TWM7ba8I
         sEDTrGBjbwgGQRGk8bbK7UMN87UCzKa81c0e++1MLGFD7LZOk3SqLc1SClVSUajKoWzQ
         yNLk58xjG9FixUKqYD83B6tEMl0Nud0qQyZO3KYwTJ4v6ukVOtXa7fjV28OXOkaS5s8D
         AxcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142524; x=1797747324;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pOYVOb4kuRVeGhKt4eTDgz0iwI0M9tYw/0YcW5zHEFM=;
        b=mKpUJbQI+S8IZfrAEv5nthDgUmg9CmfvbRV0OEFzhJmgFCnLaaxmkYLl+8fPLCZ0ug
         HFZgUwswnREiGbutADtmkS81Y+x8+Bjs5KwSTqSAjz0tj4jMy+rGxMEURv/ghAC3NxIN
         wwwnPrAX8aldChMQUbflNsDCb0NICeNlrvKjzS/3z1CKMpI+jcP6wzEigVwqzhL2d1BF
         aeR0IuGvDHvz652u9dnEVY/l+bbU2qqLkdmAmE4JIKYf6ou/3Gp/bhPAyP/HvOXYkJS1
         8y/4ASmkEIFe21EvINpIMbaSCqQhvddFkrPzf5wbpQBSFAbB+C7rIweLYq7NEfYTO9Yd
         /9vg==
X-Forwarded-Encrypted: i=1; AL+hErGIYM6bJHedQbox/6WQrCV0ca7cqvtC2065Dk2XQMF7wlgiDh5f4rlIycRwEK/jekg7TGwL13X+Ny+cV88=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwjiPkx1Eer/9jR8IiI0FpvJJ8qqE4eARlSNsVLazUqr+KGUYs
	OSmCyC/VaNRqxcyF3iqdXPSqIW4nW7c8VuuHHEaUd8lYNuZoH+ThlZVU
X-Gm-Gg: AZFdTZd8nG/9jyV+jGYE1cePUJ9kj4rtdsiy7oMFwYkxw90jr8JcKMQ9h6n98iC252V
	5nNdxUf4lUX/xqnylCasPolwQJmc40XMKhm5foT/O4gdsUZZ7Vq+WEFkep2PII1c6I3lCt5/Lsa
	Bsy4fo6tTi0mBVO2IEGRWGblnnTGzspVKAHmzLGBzCa0C/zFuc69F/Jk6vmUaev166xBIQ61sxF
	exNg5w2G2DW+1iAeK1rZrAdqPyFADjIDJ1yGh2N5Pi4F2yqnHRrafTOPIpKeUuhJe0ktdP1mkAY
	vW99eKIwuatAmZmggSHi8ewt4QBBsYhVgYCfvzhYu9NZF57L9+2Cbm/aSJfRZWwwO9WNQRJx8Ns
	VJjZiNX71mnRQ6ZH+/lM9Wb65Co4ydwTDTVZkV5p1JGeDo/bS/4Gq3wRydau0zo91awh8aKkrZe
	jhQOxS9Vr8kAxwfF1sYrmr4Q/AJeaMLpJRvvnyaO26PQtaZG69oEzkNzcphJ2arDJp7Phe6X2MB
	VPaM+jQJWC3/iZKqTPuwJMBx97kw8bMJyLSG7RE31d+vfSK1pSiTbXzRKq3lpMxDoeqqh/W10JA
	RK9xdNmfk2olYhBo2CAaWS5f1kk7p5c98tC8gtnViEvM1Th0DQIp7QrOxZW43V88vioHGhp6m7R
	NeorvztMJwddw8SQHKQ==
X-Received: by 2002:a05:7300:fb95:b0:386:b351:d5eb with SMTP id 5a478bee46e88-389f6393debmr4569160eec.7.1797142524264;
        Sat, 12 Dec 2026 22:15:24 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm22145242eec.15.2026.12.12.22.15.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:15:23 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:14:56 -0800
Subject: [PATCH v2 7/9] pinctrl: cirrus: cs42l43: Fix firmware node
 reference count underflow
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
Message-Id: <20261212-pinctrl-fwnode-fix-v2-7-f5c24be62f67@gmail.com>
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

cs42l43_pin_probe() mishandles firmware node attachment and reference
counting across parent configurations. When an OF "pinctrl" child node
is present, commit 9b07cdf86a0b ("pinctrl: cirrus: Fix fwnode leak in
cs42l43_pin_probe()") drops the child reference via devres while the
platform device still holds it, causing platform_device_release() to
put it a second time (with a use-after-free in device_del() or
platform_device_release() if a dynamic OF node was freed early, while
unbinding without deleting the device leaves child->dev set). When an
OF parent lacks the optional "pinctrl" child node, that same commit
unintentionally falls back to attaching the parent codec node instead of
leaving the node unset as introduced by commit d5282a539297 ("pinctrl:
cs42l43: Add support for the cs42l43"). For non-OF parents,
device_set_node() attaches the parent MFD device's firmware node without
taking a reference, causing platform_device_release() to underflow its
reference count and prematurely tear down any attached software node.

Drop device_set_node() and supply the parent device's (or OF "pinctrl"
child's) firmware node via a per-instance pinctrl_desc.fwnode and
gpio_chip.fwnode instead. Look up only the "pinctrl" child node on OF
parents, leaving both fields NULL when it is absent, and release the
probe's firmware node reference when cs42l43_pin_probe() returns instead
of via devres, because pinctrl core and gpiolib (with the companion
gpiolib reference-counting fix) each hold their own reference. Because
pinctrl is registered before gpiochip, devres LIFO teardown also keeps
the node referenced through gpiochip_remove(). Also drop the manual
fwnode->dev assignment so gdev->dev (registered with gpio_chip.fwnode)
manages fw_devlink ownership and clears fwnode->dev on unbind without
violating fw_devlink invariants.

Fixes: d5282a539297 ("pinctrl: cs42l43: Add support for the cs42l43")
Fixes: 9b07cdf86a0b ("pinctrl: cirrus: Fix fwnode leak in cs42l43_pin_probe()")
Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/cirrus/pinctrl-cs42l43.c | 36 +++++++++++++-------------------
 1 file changed, 15 insertions(+), 21 deletions(-)

diff --git a/drivers/pinctrl/cirrus/pinctrl-cs42l43.c b/drivers/pinctrl/cirrus/pinctrl-cs42l43.c
index c54804262587..4d9bfcd1362b 100644
--- a/drivers/pinctrl/cirrus/pinctrl-cs42l43.c
+++ b/drivers/pinctrl/cirrus/pinctrl-cs42l43.c
@@ -20,6 +20,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/string_choices.h>
 
@@ -41,6 +42,7 @@ struct cs42l43_mute_led {
 
 struct cs42l43_pin {
 	struct gpio_chip gpio_chip;
+	struct pinctrl_desc pin_desc;
 
 	struct cs42l43_mute_led spk_mute_led;
 	struct cs42l43_mute_led mic_mute_led;
@@ -543,9 +545,14 @@ static int cs42l43_gpio_add_pin_ranges(struct gpio_chip *chip)
 	return ret;
 }
 
-static void cs42l43_fwnode_put(void *data)
+static struct fwnode_handle *cs42l43_pin_get_fwnode(struct device *parent)
 {
-	fwnode_handle_put(data);
+	struct fwnode_handle *fwnode = dev_fwnode(parent);
+
+	if (is_of_node(fwnode))
+		return fwnode_get_named_child_node(fwnode, "pinctrl");
+
+	return fwnode_handle_get(fwnode);
 }
 
 #if IS_REACHABLE(CONFIG_LEDS_CLASS)
@@ -696,7 +703,6 @@ static int cs42l43_pin_probe(struct platform_device *pdev)
 	struct cs42l43 *cs42l43 = dev_get_drvdata(pdev->dev.parent);
 	struct cs42l43_pin *priv;
 	struct pinctrl_dev *pctldev;
-	struct fwnode_handle *fwnode = dev_fwnode(cs42l43->dev);
 	int ret;
 
 	priv = devm_kzalloc(&pdev->dev, sizeof(*priv), GFP_KERNEL);
@@ -708,6 +714,8 @@ static int cs42l43_pin_probe(struct platform_device *pdev)
 
 	priv->shutters_locked = cs42l43->hw_lock;
 
+	priv->pin_desc = cs42l43_pin_desc;
+
 	priv->gpio_chip.request = gpiochip_generic_request;
 	priv->gpio_chip.free = gpiochip_generic_free;
 	priv->gpio_chip.direction_input = pinctrl_gpio_direction_input;
@@ -721,30 +729,16 @@ static int cs42l43_pin_probe(struct platform_device *pdev)
 	priv->gpio_chip.base = -1;
 	priv->gpio_chip.ngpio = CS42L43_NUM_GPIOS;
 
-	if (is_of_node(fwnode)) {
-		struct fwnode_handle *child;
-
-		child = fwnode_get_named_child_node(fwnode, "pinctrl");
-		if (child) {
-			ret = devm_add_action_or_reset(&pdev->dev,
-				cs42l43_fwnode_put, child);
-			if (ret)
-				return ret;
-
-			if (!child->dev)
-				child->dev = priv->dev;
-			fwnode = child;
-		}
-	}
+	struct fwnode_handle *fwnode __free(fwnode_handle) =
+		cs42l43_pin_get_fwnode(cs42l43->dev);
 
+	priv->pin_desc.fwnode = fwnode;
 	priv->gpio_chip.fwnode = fwnode;
 
-	device_set_node(priv->dev, fwnode);
-
 	devm_pm_runtime_enable(priv->dev);
 	pm_runtime_idle(priv->dev);
 
-	pctldev = devm_pinctrl_register(priv->dev, &cs42l43_pin_desc, priv);
+	pctldev = devm_pinctrl_register(priv->dev, &priv->pin_desc, priv);
 	if (IS_ERR(pctldev))
 		return dev_err_probe(priv->dev, PTR_ERR(pctldev),
 				     "Failed to register pinctrl\n");

-- 
2.56.1.987.g2ec0ab4260-goog

