Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797145169;
	b=ZzIDpqLdh6Us9uE635TW+dsz8bFe1yRqPdFB1dACYSFgsnd/Q1pQjVNTd3Wv5yz8ulEU
	 Jpa8fzBxc0yOgqy11DDhzYBvBxyDHR45RIhBBUjL8+O7lYZ0aDqfpkd4VF3aoy512pz8a
	 YPA5aUhONL9cDGd3nekOyr0fzqzrFfHBXzDyKUCtyr2i24aKNH5pryXUMvJUvXQfyAdGo
	 +v6I2iRgu6AnrVHgD/naYFD+lbQIYUjZbufCYo96ikmVIQWjQ0aUr2LgwtlSNxP42TYZi
	 g8sVO7IjpxwgiDy+YwRnGdCpbbOKt+fGmqcBbqqGHu+EBNbvNhtswu4nK+9uPpqnyjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797145169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=OdP+wcNmm+AZrRb41qclxjip7+gDnXkzvdnRQPjDf3U=;
	b=o0ffEKz7OxBv0lnSVTySiIAHTO0OnwaM6O2rF8ZgS1gXnAA5EfboXXm/vEyl2W8YOeDK
	 IFTUf8uONMQ/B9fzdP2g3IDjGi+Y3VQL7LdZPFGAD6AVhIdtwJofJmOh8FueNJC91UJD5
	 Q0chvCB6/jv23YA8G2uo/ze71b7vz2z9b1BXSAwu9ejvvZvYK55PDFpkaCPZtCEd+IRKJ
	 bkoBt1rAx4v72PLtNDmZJVOw1Fb/WhIV3dblF3Hgf2q2xgAhFf0j6T2s3NUGqQ6dAzQlx
	 +JRU9YIllhe76ljOJSs4Ze1eu32moIsncFeGfcUnXEeMjWsCyfZV7xcL1O+RSk1mGUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zaJZPm6K;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC741606A33B
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC741606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zaJZPm6K
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so4228145c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:59:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797145168; x=1797749968; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OdP+wcNmm+AZrRb41qclxjip7+gDnXkzvdnRQPjDf3U=;
        b=zaJZPm6KqK+X0yBoBsxJeIO4DZkoVFDhF5PlNskkSmvTPFBt5zw57fZsrM+RvbKaT3
         Hc1lUbtXhLoDX+YrkwjbfITZ97tHHzRjaK1lT/PqbeE+xmTZHz6arpDeeLYCgrEkhTVd
         LkqjozfwbTO/k+pqv/n0PJt4wsSREYbBomyVyvAO0MQMXWeNKXNifMVhgJlIHp61Vagm
         rS1em51mzp8n8ibN+EZCcrjk30BoIWlgConGXnqQHW7+V4X5S3sxghQrZ5Xw9ldXRb32
         9drHMg2rE2rpoalMWj03VHUPEHD6mhwcsB0i7IJpxHXR9IxZa71l3RQ/sCDUVjqbWLjK
         CSOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797145168; x=1797749968;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OdP+wcNmm+AZrRb41qclxjip7+gDnXkzvdnRQPjDf3U=;
        b=AomKbGhT6WMWX5U0ydTmSGpNw4lYr4n3CFgvNOtrPVVNQI4TNVu2OUZ+QDgHyr97Xq
         JqxtO5QdFNxz/YC7kXS+U8G9XlKn4zxAAB8Xgc43b9SREKWtY29lk5J+rNJvogGbjLP3
         Zmp6MZ/o1jWG7hrU5zPca9XzaumLj148VGpEfc2o1T12wjbisNduxasDpuk266+bUz+Z
         KtkZmYHX62uyf+CtfDP/rVl+qoUbpA6PCskbcgKKm/G+RWZEUWKXbbGUlVq0wJkVqyyN
         T9ThD5Kyp2GEuUlxSWWLqh0NotfccXm+Y4uYGndKY8kp6kTX8dk0kOrDIMOoW2FTF+5o
         9SEg==
X-Forwarded-Encrypted: i=1; AL+hErFQ8f+eCWbRA2M/SOA0LI/jSmJ4ISOc231P5GGW8estjY0G8e+CLX/loHsc+pQ47OIndkqZDcejyrkV22s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqJOIBlugAMLs9Hl06UGGTvV7avBAqca/TVoIubDK5LeW4binn
	PSVXbB4DXBAUHZVzfNaIWEYrFSJLs3SA6sFn10k7R5K1IHJJU4AsYTyj
X-Gm-Gg: AZFdTZcNx8linSSBUINVlIG0IvLcjQiHfw+ejNh6sa9An0tvv2Sgj1GuLOPBxampdVd
	m/JsS7HC+SR8Tuw+EQ5jY3LvKlZhjbcnxZXxy554B2NwkkUJbsGzdfvEY6Nxh5xr6yRac3vLn/u
	ceGemjmOmizaMhpcCf8QOMv/VqkqJVXrTbHdWBJOkRV4rmQwFDUWfoPz5V8VRfr3WtsHeGBhnNw
	Er6+qtL3A2JzNAwO3LzwY2DsTCl1nekRugw4vpzq5xc4f2tzgDFrmz3WU3kn0BY0GMA4rbe6EYb
	z5Vxui+oiAsO0zMw0kG6AEvu4bgrz8QDE2YjKWd6a8Xyv4evUul8aWGwwyNsemKyycxGu3uMKAD
	9+bRMaa5oKN8riARY+YCsWSTjoO4LDxQ2KEwz8flOJ20Y/wJsDudP2jFpltUuuhBN4QIs/OsJni
	0hS7yiTxHiNCUaL1gfIYXqmYC7yd2l+XoDAwHyl3LiGJcJi+AjK5mJsosSTqlQO5lJgT3RPAvEJ
	bP9fD3Gu1YnycYVvQ9/6ck7luXDL3r1Dz+906PmIYQKD96P4UUQqa+j/GyZGFiMQF9ykwDY+a4F
	t28CAECJovTx1gZGXTXzQTYiB53xTzRE8OWlxDELmg42LkisfZQCu8EGtn0s0jHkCPe92i9e/Qa
	yN5rIOAGBDXAPh/aLzMw=
X-Received: by 2002:a05:7300:7f9f:b0:386:ac97:f661 with SMTP id 5a478bee46e88-389fc9245dfmr3086485eec.9.1797145167986;
        Sat, 12 Dec 2026 22:59:27 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm16782333eec.26.2026.12.12.22.59.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:59:27 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Sat, 12 Dec 2026 22:59:10 -0800
Subject: [PATCH v3 4/9] pinctrl: madera: Fix firmware node reference count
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
Message-Id: <20261212-pinctrl-fwnode-fix-v3-4-17b2f02d030a@gmail.com>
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

madera_pin_probe() attaches the parent MFD device's firmware node to the
child platform device using device_set_node() without taking a
reference. On teardown, platform_device_release() calls
device_remove_software_node() and fwnode_handle_put(), underflowing the
parent's reference count and prematurely tearing down a parent software
node.

Drop device_set_node() and pass the parent device's firmware node
directly via a per-instance pinctrl_desc embedded in madera_pin_private
(avoiding concurrent mutation of a shared static pinctrl_desc template
across probes) instead of mutating the registered platform device.

Fixes: 218d72a77b0b ("pinctrl: madera: Add driver for Cirrus Logic Madera codecs")
Fixes: ce852837335a ("pinctrl: Propagate firmware node from a parent device")
Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/cirrus/pinctrl-madera-core.c | 10 +++++-----
 drivers/pinctrl/cirrus/pinctrl-madera.h      |  3 +++
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/pinctrl/cirrus/pinctrl-madera-core.c b/drivers/pinctrl/cirrus/pinctrl-madera-core.c
index 1d9481b17091..a161afff15ab 100644
--- a/drivers/pinctrl/cirrus/pinctrl-madera-core.c
+++ b/drivers/pinctrl/cirrus/pinctrl-madera-core.c
@@ -986,7 +986,7 @@ static const struct pinconf_ops madera_pin_conf_ops = {
 	.pin_config_group_set = madera_pin_conf_group_set,
 };
 
-static struct pinctrl_desc madera_pin_desc = {
+static const struct pinctrl_desc madera_pin_desc = {
 	.name = "madera-pinctrl",
 	.pins = madera_pins,
 	.pctlops = &madera_pin_group_ops,
@@ -1007,8 +1007,6 @@ static int madera_pin_probe(struct platform_device *pdev)
 
 	dev_dbg(&pdev->dev, "%s\n", __func__);
 
-	device_set_node(&pdev->dev, dev_fwnode(pdev->dev.parent));
-
 	priv = devm_kzalloc(&pdev->dev, sizeof(*priv), GFP_KERNEL);
 	if (!priv)
 		return -ENOMEM;
@@ -1048,10 +1046,12 @@ static int madera_pin_probe(struct platform_device *pdev)
 	if (!priv->chip)
 		return -ENODEV;
 
-	madera_pin_desc.npins = priv->chip->n_pins;
+	priv->pctl_desc = madera_pin_desc;
+	priv->pctl_desc.npins = priv->chip->n_pins;
+	priv->pctl_desc.fwnode = dev_fwnode(pdev->dev.parent);
 
 	ret = devm_pinctrl_register_and_init(&pdev->dev,
-					     &madera_pin_desc,
+					     &priv->pctl_desc,
 					     priv,
 					     &priv->pctl);
 	if (ret) {
diff --git a/drivers/pinctrl/cirrus/pinctrl-madera.h b/drivers/pinctrl/cirrus/pinctrl-madera.h
index c16a4dc19a2a..ce5e2f0aae51 100644
--- a/drivers/pinctrl/cirrus/pinctrl-madera.h
+++ b/drivers/pinctrl/cirrus/pinctrl-madera.h
@@ -8,6 +8,8 @@
 #ifndef PINCTRL_MADERA_H
 #define PINCTRL_MADERA_H
 
+#include <linux/pinctrl/pinctrl.h>
+
 struct madera_pin_groups {
 	const char *name;
 	const unsigned int *pins;
@@ -28,6 +30,7 @@ struct madera_pin_private {
 
 	struct device *dev;
 	struct pinctrl_dev *pctl;
+	struct pinctrl_desc pctl_desc;
 };
 
 extern const struct madera_pin_chip cs47l15_pin_chip;

-- 
2.56.1.987.g2ec0ab4260-goog

