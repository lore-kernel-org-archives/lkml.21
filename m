Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188240;
	b=gDdUXfFz1L6LfApjXRciJYbgHVseVAFnP7vXCOI0bsBPM2YmZle3V/fiRkscDIoeU03k
	 pqUa6/8z4lpRUk/TJ4VXJz9uY2jZWf7uIgt1UfrxWUBiWg4nf4/Uu2Wvshdm5Z1uRuLrt
	 nq28ytUhK9xppnd7xAx0M/GxYbYX0DU510v5IoDVqFykhxJrf7nT1kbS8/KUwZ60w58iV
	 xgW+FFEDvfNiMEqKeqd1LrUMJsVDsNiPK39VywO3JgaIrvZXWJzX7knNpQsAx+/E/YOaK
	 oNe8+EBVbMib2hj8/FJA6NeaCC0GgU7JHP3Xkayfp7baBykDw58J9uzQH59dh+SoJcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=03QdgqtFUy/X7UUAdTtrCBS4AyY0A9WrTHd5Bj2EG0s=;
	b=STbn9P2FKft1ixyUnGPUZlf3M5wdRVpshm5NeBMFU88RbFZkBiR0u9kzBtjiBfC4ePb+
	 tM9+Ytxywsb2tlXhHbXuzEk8BCTwMa4eaF5GSJ7lg5gwFlTE7LEjJjGwsNXqe0AHJJAGG
	 069SlVNKzOcy8+FWOMrfqFqWIiGh4UAAwqKhiirJ8Tx5Vfi+bmya3cn9z02vPSVQ7TYdq
	 Y+Td5ixP2heAZo6zMdJxObWOhfX3Y5yno+paKS9TFYyn9gG+t9ChPqrjPD/laugLHq1tk
	 Q0Qk49rzhu/OeKuJIdUp1kNMOXV2hkT/FhGiqr0X7T3UrU59ExN3m/c4fq7CGuCmbPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnJhgvy5;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 319DA606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:57:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 319DA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnJhgvy5
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-8643c9b869bso1311172a34.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:57:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797188239; x=1797793039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=03QdgqtFUy/X7UUAdTtrCBS4AyY0A9WrTHd5Bj2EG0s=;
        b=YnJhgvy54NDWu4qxMjBAEl0cetCj1iLozZOOHNHa5xxzGik20baRZOLIXNVyx4QP+o
         LnBxkCYftTW452nzybMKAaKJcN9+zR97m/iYfvKHZe81cbLJRml9LGxWU81hSrwGHIC4
         MwwyzWdFkfr8I04cT1iHEaVkr1lMz9xWA18/70ZwAB2xw6aXEXoKvvMokhaMSn29Bqia
         oQlTwrEfHOhIbw7N5z/XPZFCc3Fswt1L2ytWeNXdkRSXYxN5bA+l/lxTFCdNABXikC5W
         E+5RRAxTlkWoRQ1P5Iz41j04LDPtAyE0+JE5JD93ikctygBLXJQ12W42zDDAFQLTX6kz
         x57A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797188239; x=1797793039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=03QdgqtFUy/X7UUAdTtrCBS4AyY0A9WrTHd5Bj2EG0s=;
        b=l8lRmLGAPvIKoGF++XmbectCzwEdhtcpkM1zdzy6Xw9J/qimG5fjvX311tk3Yo+Wh3
         C3bZh/f+DT226ZWeqRRNGixQlu7TiOujk5iBdJWdMftWnizat5bzjU/n7jTOFwHwvtc/
         lb30AlhW20Svh1b5/dNL6PWfR5W8WKyIrlN7098sTnuoDjaUdImDhZibvfvKi69sMK1z
         N3XnV5PU0j55EUN3sQKRXLkd8r0eChf9iSh/sNGqwsfhs/sHBns/XB70wycx0ZlxwdAO
         HGsOsO24KgydUl82qwtwbsJiY52B3VFkqCQi1wR5TkAVzIXH8ZK7d79VrJxXU4iJPFDg
         sooQ==
X-Forwarded-Encrypted: i=1; AL+hErHy1cJzwoTUqRM1XhuSO++u9DnfVw2R8VbWu5zjpm0n1sccZiddmBF125YFbFUdZr68JVl1sWRT4quvaYI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lcJurOlvWmltGuIU4iTuDb2MJD84zUDSh0A+BiOUVyGQXQd5u
	f0HB7Qjbs3/tO5TqPowQJLLJN1nvdcC9Do3v9aCTQT27O3aJEAKz7Ckq
X-Gm-Gg: AZFdTZdiCD5WtfgGFzg7oYh8PG5RCcjS7k+P0+Hh/GLjEBot2vpZZB7YNxKRBMYJSfe
	y0wApHazD9hVHDgE7lMei90ZlX+0x/EuUZ9O9yo2bhihfxokO2aNtGMLDo0wUTMSPiG5g9j6HiW
	/uWYfBYutcbZAKsth9q4GBQ1tcn5WW/9vDzoqj3O0hL54OnuM72ZIJlRsfwjubiHyrj90gEGS12
	h5fakzBi7mzpTtpmGxCRYQLxJ60a3LKM2ATu7bH5hJP7DU43vKZPPVxpSqpWZaBQMqivCfWpe0L
	AJ9YDlT5MyP/uDsdGn0EWXbObAwvGQQzZDuQn+2mSuU8+fSE/10zOLQVwoPRD3s9Asr+bEYDpS3
	kf2zYzRxAqc6ERJYbVsihm/CqJEgVT8SKm9GMzs84m0EvYjyw1xIqAkM+nV3FvwM0/XqjzfkIiU
	D0gv1UgmLK9OoLj+ab39VnwglQw14gJ1nYgcQAxN5dotdVnCYEvs2b4wMBWWG+eCZIr9rrX//0y
	2QlCCrWeOFxwOE9JKZ/qZGEbKSoJb+cDDumryUrW2rmDSGN11Crs3mCl6VceDN7TN3uOaptM2Bs
	HWe3Ud01WaQE8CyorGR4vGBWAw==
X-Received: by 2002:a05:6808:e82:b0:4b9:a8ac:479 with SMTP id 5614622812f47-57fe9a6f195mr5318757b6e.23.1797188239028;
        Sun, 13 Dec 2026 10:57:19 -0800 (PST)
Received: from AERO17 ([2604:a00:101:c:216:3eff:fe2e:ad51])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7236f8fsm4356287b6e.17.2026.12.13.10.57.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:57:18 -0800 (PST)
From: Pufan Jin <cyan2254650260@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 4/6] reset: gpio: derive fwnode_reset_n_cells from platform data
Date: Mon, 14 Dec 2026 02:56:54 +0800
Message-ID: <20261213185656.204894-5-cyan2254650260@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213185656.204894-1-cyan2254650260@gmail.com>
References: <20261213185656.204894-1-cyan2254650260@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

reset_gpio_probe() hardcodes fwnode_reset_n_cells to 2, which triggers
WARN_ON(args.nargs != rcdev->fwnode_reset_n_cells) in
__fwnode_reset_control_get() for GPIO controllers whose #gpio-cells is
not 2.

Read fwnode_reset_n_cells from the struct fwnode_reference_args passed
via platform_data, falling back to 2 if absent. Return 0 directly from
reset_gpio_fwnode_xlate(), since each reset-gpio controller exposes a
single reset line and its ops ignore the id argument. This also avoids
narrowing reset_spec->args[0] from u64 to int or indexing args[0] when
nargs is 0.

Signed-off-by: Pufan Jin <cyan2254650260@gmail.com>
---
 drivers/reset/reset-gpio.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/reset/reset-gpio.c b/drivers/reset/reset-gpio.c
index d11d1d6de4..34020b0f55 100644
--- a/drivers/reset/reset-gpio.c
+++ b/drivers/reset/reset-gpio.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 
 #include <linux/auxiliary_bus.h>
+#include <linux/fwnode.h>
 #include <linux/gpio/consumer.h>
 #include <linux/module.h>
 #include <linux/property.h>
@@ -48,12 +49,13 @@ static const struct reset_control_ops reset_gpio_ops = {
 static int reset_gpio_fwnode_xlate(struct reset_controller_dev *rcdev,
 				   const struct fwnode_reference_args *reset_spec)
 {
-	return reset_spec->args[0];
+	return 0;
 }
 
 static int reset_gpio_probe(struct auxiliary_device *adev,
 			    const struct auxiliary_device_id *id)
 {
+	struct fwnode_reference_args *platdata = dev_get_platdata(&adev->dev);
 	struct device *dev = &adev->dev;
 	struct reset_gpio_priv *priv;
 
@@ -71,7 +73,7 @@ static int reset_gpio_probe(struct auxiliary_device *adev,
 	priv->rc.dev = dev;
 
 	/* Cells to match GPIO specifier, but it's not really used */
-	priv->rc.fwnode_reset_n_cells = 2;
+	priv->rc.fwnode_reset_n_cells = platdata ? platdata->nargs : 2;
 	priv->rc.fwnode_xlate = reset_gpio_fwnode_xlate;
 	priv->rc.nr_resets = 1;
 
-- 
2.56.1

