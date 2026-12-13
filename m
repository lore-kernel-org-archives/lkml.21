Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145173;
	b=vpr6OL3eR+AxoQbT8Urel89P30BmDm5gU3BapyVS1tClnQGSsLa8lseEi1bBxj9s7XUX
	 AAxqaqe5nSWDGejO7lfFf9eSOO73imHDulOpTcv8T1rmIFVYBt6+bwf9f0WhYVL7Rai8e
	 fjC/i+8HBtM+VOPr+wnt776nW9Qx0UOO9qw95E2ymvzo5G4u7tfNn8qgfCZHgU+yNOsYY
	 gqZl+pko7Dc676Et2fn3eIyweE7sJ13CsBrca8QmNOPAKgMzzxwF+Cb+wL/RZrwBdspKa
	 Tf99z5OYHq5tOIvZebtxlEk+SE3WBoGODSOfkH0YHD9BOwnFvsdwyvSi+0RBjSoG36A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145173;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pOYVOb4kuRVeGhKt4eTDgz0iwI0M9tYw/0YcW5zHEFM=;
	b=fMj2lb4aIBwwQ6NdHLN49fNsrZNkaXxDteiHSoM9n13LGbTpC1M0CeGc4UCpMeh0ZBLi
	 oeUwa4Z9VYDTtwTxgJeUGl3FIQcJUVZtKRLpB3UrgD17NBAmpOHKXkgAPxiSEkEvEIFKW
	 4T+C40ZIOp1oa2bjjBqosm4hQupvLHWQEGvQ3mLsZ1gxPb1iu1F7XNc6Uajinj7KwveSN
	 ohesAZEa8JgSUaE40NsUcRc/f2mAbDen08r7WPG1a1nnSuoGwoMwFq3U32H8kx1jBon0J
	 udSh2JcXmtfx8CCRCBt8x88vWH50jW6Y7fQxbEeMK55jjoyjVB4jq0hLK1eZHO79tfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsWOPrq0;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B905606A681
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B905606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DsWOPrq0
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-385d8a00598so3607565eec.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:59:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145172; x=1797749972; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pOYVOb4kuRVeGhKt4eTDgz0iwI0M9tYw/0YcW5zHEFM=;
        b=DsWOPrq0BWZTapvPMXfBzqOTufFRBrQSJa/wu0ur3vDOTeGzI+Sa2FY+WNwkTV30L8
         dnklgAQ1k78ONe/H3/PXhNVdE9wNQfYnkmXwGmK5LKIc/lOY4629sQ9YUjop3s32zcet
         NXX5JFi6RQiffW+MqDFz09B4MntlnPftI3BOUSf1QYsjjZT0spNY0wNzCTMPOpGFJ7Pe
         kkyJSR/nCSEloAU4nhEG1gQ8vmT7Q7O8OQmmyRfFx9CvblmwCi4pq6N3GTSiL6kED5Cg
         Hy5D9sAjqRScU/ya6C2WM4IlyaUShHFRNQXoNVrxtCucpzrZyxrhGYdXtQv8ZGITwjmC
         mWFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145172; x=1797749972;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pOYVOb4kuRVeGhKt4eTDgz0iwI0M9tYw/0YcW5zHEFM=;
        b=aXrJnfXXz7ZYts43PpVKEIPr6lDmG9Aiz/CWKUywpB4cLQoE7i8XVBgI1ZZ5d7xweM
         P62zp5WC2XyBqcnJB9PEbyy6OxsJdAH6Kv5eze6HGx1XWHucJDaZYzDLQkCoXEkX98nr
         RMCyeQ+8P1PsEKscOJArtjjfAMTQYLEc3fFWagHQaMc2YCnU8qpL1+EetgtM5BHNjNmY
         F/Huu4NrErzk/u53LY/poHORph4CTG2A4ttLDGbcsF5xvVcssXIr59maRxmEqxQibXR/
         V1XOdtb25Lg4ncA4KEVukYqEgqFzDolTUORxi+KIF3c58HUXqdBmJ1lUbFUNB+fevs3y
         ALdg==
X-Forwarded-Encrypted: i=1; AL+hErHqRMuxoDAa6sBcxXaesUXFrQ8cnXBVDY8nmHmInWkRPquL32/2lqSAtBUW+LmezWcrhXbfUBlk+GJTMVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlBDKI3tHdujFaXu73ROY07ZU/txXYTiCBTxbiCuANv4eJT2I4
	KRvgsRYnwUZXvzy5tMwE2x4X9fHelG5R4liVC4R3XKOwXQ9K4pkP7tQz
X-Gm-Gg: AZFdTZexwi7r2EMbZTmkajqfYfVCS0vCcfUFL0dL6BhQFvxlZ8b9Y0k1UBX3cMQdHYn
	5fe6uXUIbIAu1LrZQUNiCIuR2KQj5WJ6Q5vJIwWibkHn79G9NhtYt+IYWeJt6IyH8OXqUvaXD0J
	b3bwzAo8BPhE1ZvaTdvDgbmfsiUM0cgo0fZg6H8KstoGEl57VuCJiJuU3uXIq9KAY46KFvr4qCD
	Kjr6TY6VV9jnUvE+RAL7ouwPTDzC5c8TQ6XRy4Vd8OZJdTQ9JH8V49iHhiyH14O7GipRrU2RMm1
	Mnu0NUIZnXyK3E43UBWfwmdBPjXGPB/lrbN4rDCJd64OSPEFS1t8GdItqZdl4TtNZkukYjr2fyi
	Kf9m5RAVXK5Olv8m3tg+qiN1WsHCsbrpV7FR08jE9fLOZOx5IdeX2sob+pDQ/vU64MBxNQGvsQw
	Rv7jPY3jJIjp2iAJSCHnBUIHLti9TU2WMR/LPFm8WD87wglJslZae1A/1V9jzALqoNeHrib3wOf
	bPAiu/Igk4QvRh3cqW4ZzfW+zwoIJj+1ljTJ/y0mJVECHyji52Vo1Rz6l6ScazdOh/8XLhr6N3k
	85wNBCgPHuNYobFKvDW7Mpc29+aeyvqzdHUJY8zxbUsD1NlBeoaH2nyhUnRlbMmEYqTT5lm9XNj
	3h/myQdyfKM1zp6b59OY=
X-Received: by 2002:a05:7300:6d2c:b0:389:b54f:f1d6 with SMTP id 5a478bee46e88-389fc9a0b7dmr3315192eec.39.1797145172413;
        Sat, 12 Dec 2026 22:59:32 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm16782333eec.26.2026.12.12.22.59.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:59:31 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:59:13 -0800
Subject: [PATCH v3 7/9] pinctrl: cirrus: cs42l43: Fix firmware node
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
Message-Id: <20261212-pinctrl-fwnode-fix-v3-7-17b2f02d030a@gmail.com>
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

