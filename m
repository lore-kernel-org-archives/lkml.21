Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452774;
	b=3DBsDViLj+MKrn9l3NElfAqXLoTpAwWjY+ijNXjlVwKYtIqj8HyQoqdVBg2S3tYAlvBt
	 BhuQXKQoXdQ73wbdKiGh5pwUG1RNuDEAN4YbtndkDSxGWc9txkNs8Sid5M9OgHqHEwjxT
	 Pkp/xE2+DyibLoMQpZXajEuOqR98hRaorzszDtEj3jRD7Xc5fWdWumpaKRdqPWUikyYVR
	 UZgCg3uGYQXSIlRzxzlGh2AqIae8g/j23shF1H49e0yqlqxiKB2z526kS4PegoHf+wcyg
	 UXgB8ngqPGhKfY7yldUX+yJWS3cB2EIwirgY1/eYyBN+tRzZMAIfG23v6/YckywuCyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yUnHlvF/Y+xDb1raEM/LVIqaDXW8Tc5bWwfDDW6W3us=;
	b=Y9Fa94jGoY/+mHsk3uiDJ/X9uLAfOyU2KVB4oTcvtbRQGWoFSR4EUpcR1aA/9E9nSf7e
	 /SavpUak8MwjKOxdWxcgliIMbXr3mPkG/yGLSDrQcNinSEadxelZ9of8tiJLs0oytwVdV
	 Au73q5ZOwTsGkkjbPX/YuZLRoPBaRBZEJmOjuTDMU/KG3pgozI+QiqLCgm4f1dfKObvLN
	 OwFurT8fRuYieF57PsIsfa0PWq6MdWjZNOgn44n860c0uRqhnVRvI3vIwLE57iN7I1TQs
	 VDfO2ZmnOUYe8h1225RNR04Luw5WbhT9mYv48DkTI0nO1IwLorUNAK2jX5LKor/5v2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQW1NxQM;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E27B460A3810
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E27B460A3810
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQW1NxQM
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386d1859e1cso1641462eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452773; x=1797057573; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yUnHlvF/Y+xDb1raEM/LVIqaDXW8Tc5bWwfDDW6W3us=;
        b=cQW1NxQMjO++smiIgQilebuCzVfuhBstObot6/KObG9GCTxdBI+XhaTlw/8p8Hfs4h
         fpCk5oQrM0TrTnHvgHlmJnyyPp6pRSUmKLypWfc9g/RZTIqWU+M+zNguQ/jSPZK0Hl81
         s3Om/so8R6D/jtqex8X1wqzfBkzgTO9LVOV4JLINhzWCoVhq4S25qHJ/P2/c3OHzILs4
         xeSLAMpiU1/3RFMIVhAVSOdPTIILWm17jReeMohF1H+bo0iMsI+mCbSpcgRrZbBIJuTZ
         LYsDwhlf9CLsBL4xdSv0GMOA6tvobYNRU3ahucn1vNhIaNm2K4sJ7iGYxezxKrbxC/NW
         wRfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452773; x=1797057573;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yUnHlvF/Y+xDb1raEM/LVIqaDXW8Tc5bWwfDDW6W3us=;
        b=QybBrX8xgMLFyKIwW7vcmWRG98bxWbJ3W3/Vq5b5864THm17tkl/8hHJVH3M6Teyfa
         vIjPexl656smqOk6Saq6hdwZ5rcmxC+C/5vH4r+tdqG2ejPX3xNBQBCDwCbzLdQYd0nM
         TSa/B+S9KWlhW7fdeu7v6ecU5Ex+RLVGo5SMv/QJ63OILNyk+iacPoHwpFdgSTuEfWW8
         nlU63IkuU3ZuYYbw5f/HD74y+FnctNTShlhCmMjlkS8M2TvjFUxI3zFfMK7X+OVWzqzx
         GfZK1T8ZD3c2X5Q4gS9tkI2fsd+gRaGzcRmot3+5WNieZA8iGH9MOM0WkvRj+qAXayWV
         HDqQ==
X-Forwarded-Encrypted: i=1; AL+hErEMFw7L/d0lm7HjtZ78cRFw0dbbQ0anYdoF577EmS/VmO7HJZM08Z6HPm4mLtvFu6kLGOGiFgulGP50BLM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoRIMtcGv/+rq1WkPs3gT6waiTifg0BDpSR4kf0C8OXvrNhm1Q
	hpn7t4J7ETEkCgf6EBraQjX+377KhV5rrl8+THN65EF0dfmZiPqJiB3++ULKtw==
X-Gm-Gg: AZFdTZf8IXJBGmH8BNd/f/ad38vfMATQN8XJ/9EBCER00P32vBb+3lk9cwxB7A5y4Bq
	7BN1B5dYh6ipOwdAk1Bp14QiB/3N/0d0CqtJ7xq+zXwAW9HAha+4rwSAruK0aRz+8s8SeRA6/mF
	qZSVKm+ag8vQ3Z5SRKsvu7gcn6CxntQGPuOxrl2rF5VCEHE8h3On1Vw7vPOnCXeoEUPcumUdfzj
	6GZNHAEA9Aqnn9DtaEscvqSE7QlxQnhd5AGCjYgv0+7jU3SN8u9FPRlur29bYufkLzKB/SrJOc6
	HwgdBVAH8Hp1Z5OaiWvPa9kmHgcTbjI7LFBApRYdXtTfOBltzw7T6/a0hA3uSzDPuhFmSocVuY+
	vz1xm7yx49N+g9l8jDewKshyqYaIk5aiO2uW0RlKKB4nCiuutFqqbCRk7jwIRjqkCvHgfip9DaX
	B5wcULzpiTLbJId7sZ0q4YqwbBuHhPk+y0UFD4XpFuGzhDDn2tAgVrn+5RuLpF2bhYYibdqE96z
	TFWIdvkdbthXtnf3mJda7oCt47CkTuZcuyab7VEaabPG+rex4jQosv1byvJY/u+0yYLiEJcdwDh
	WaHOJZ3eDG+Q4ez48sfIiyJWQEVZVO3EoMddWULXkS7nduiRMIglyUYd+DqWPFQKKKOBuhLOknW
	qg2aIYW7RvON7H2zEzg==
X-Received: by 2002:a05:7300:8812:b0:385:5ea7:73f with SMTP id 5a478bee46e88-387520dc6demr4305060eec.7.1796452772944;
        Fri, 04 Dec 2026 22:39:32 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:32 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:38 -0800
Subject: [PATCH 10/12] pinctrl: cirrus: cs42l43: Fix firmware node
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-10-8589cbd35fb2@gmail.com>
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
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/cirrus/pinctrl-cs42l43.c | 36 +++++++++++++-------------------
 1 file changed, 15 insertions(+), 21 deletions(-)

diff --git a/drivers/pinctrl/cirrus/pinctrl-cs42l43.c b/drivers/pinctrl/cirrus/pinctrl-cs42l43.c
index a1c839b35557..97754e028118 100644
--- a/drivers/pinctrl/cirrus/pinctrl-cs42l43.c
+++ b/drivers/pinctrl/cirrus/pinctrl-cs42l43.c
@@ -16,6 +16,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
+#include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/string_choices.h>
 
@@ -31,6 +32,7 @@
 
 struct cs42l43_pin {
 	struct gpio_chip gpio_chip;
+	struct pinctrl_desc pin_desc;
 
 	struct device *dev;
 	struct regmap *regmap;
@@ -530,9 +532,14 @@ static int cs42l43_gpio_add_pin_ranges(struct gpio_chip *chip)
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
 
 static int cs42l43_pin_probe(struct platform_device *pdev)
@@ -540,7 +547,6 @@ static int cs42l43_pin_probe(struct platform_device *pdev)
 	struct cs42l43 *cs42l43 = dev_get_drvdata(pdev->dev.parent);
 	struct cs42l43_pin *priv;
 	struct pinctrl_dev *pctldev;
-	struct fwnode_handle *fwnode = dev_fwnode(cs42l43->dev);
 	int ret;
 
 	priv = devm_kzalloc_obj(&pdev->dev, *priv);
@@ -552,6 +558,8 @@ static int cs42l43_pin_probe(struct platform_device *pdev)
 
 	priv->shutters_locked = cs42l43->hw_lock;
 
+	priv->pin_desc = cs42l43_pin_desc;
+
 	priv->gpio_chip.request = gpiochip_generic_request;
 	priv->gpio_chip.free = gpiochip_generic_free;
 	priv->gpio_chip.direction_input = pinctrl_gpio_direction_input;
@@ -565,30 +573,16 @@ static int cs42l43_pin_probe(struct platform_device *pdev)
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

