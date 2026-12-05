Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452760;
	b=qzle2zzNwvJD4hJXZzg0LRy0gJfI/dmZwf/O1kvla4QJtwtbzPUQ7ghTFcqhlcUYZ9w+
	 QvVwGbTw/W7QFZdwenSxOiG2F/ZYAAV4pIsJ9FBe0TEpOuiBYJ9UJWL+Yeo1f9Cf5pod+
	 5Qf1WxeD8Yyx5mFggvD7v9laNYOjGQSu4HG7QTKioC4TMOvxdnzJnCnPZ0FFjCThnbxad
	 DTfZIGo57k07quHj53MUCSSrc3xzIyqSHT9jsthZNHp8rp9NqYR6PAduR1dDftYN9FGyL
	 00p27/zX2Bj+xfWGiM9az0gho+0ce/TlOEV+oayyjFyrCrhju9rRlUoo6cM9yOj8n0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=hljdnPVSSxqeNOZrpCy+ky089Ut65+5UrKQAl2DAN9c=;
	b=S7/cXa6hhxSw9lYTE//W1YtPh3E6yazcRlCapUU6LAqI+qGrmHiwT0wmUMJpqhL1UPx5
	 cadqfBkxPCTFzB3gwS/ckWwr35d/SVPQgRyDLQquNgq1KewIL09xYScz5KYAghnXjbjdH
	 bPCMfIALDSBq+Dwg9CDQlo+kzB5R1sRdVmSC14tbx2IgIlpHkGy0rfGOIfdIY0TeZug31
	 9SP59SW2lvptqJNLlscbsLIJfIavwBSq6ZdFCSsZyMsNfHtakkJRsiYss7sHi9PHPIvl3
	 lnFuMPHuzduloK8o8keeVXEuZ2bDlx9QZLLtpz1pBpQjLSLXzcI1ulKq63zz6EcYZdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kGLcLacp;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4906B606A680
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 06:39:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4906B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kGLcLacp
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3282db206d3so12526eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 22:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452758; x=1797057558; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hljdnPVSSxqeNOZrpCy+ky089Ut65+5UrKQAl2DAN9c=;
        b=kGLcLacpsxJBpCkL9ZDUklu5YCAEeFRiexRdroWOdJ1faR7Ciu/6pDQ8u+4qEQ2z9f
         q+OnKKtCOzgkiCExYe6X7MMowXj8ceMiXf96CxQwLGFSz0bB2HSGOLo99eAehyPq+sPt
         +cBO4PpxJPPS2o5nVgq+mIKMR2bPQ0NAPzVKUxIAdbaGZWthNRunMFDks9tYlgDPYIBM
         +N36rtBA0EWLlNDllfJA1jIF3lO305aU0fpJ7moFbzeZgOFibXOxB1Fdq3xaxREdsGMD
         atavxtoTG/VJeeW2MmP1hpsGAy9pIeZwULEp/NH4Qoo5fYG5WluCW64ja/+PgtAinKXK
         4xhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452758; x=1797057558;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hljdnPVSSxqeNOZrpCy+ky089Ut65+5UrKQAl2DAN9c=;
        b=CJKo9YDcaM/ylZ2GcH8KrW85S7UBXFbFl9sOjbcohlHiNcWFpLCEeEiOWsC8KtgskW
         6iPE3IBtLd+22OhoJgSrxYFj74UBpKRuyRQiwZEokyl+6JHSMalQBlrHQx385awEu3Sj
         Bq4dEg7QsU3a+LW8dIwb2KkjvX7FPBrxDLoYUPv1PEIRiLD5FfG+4iwtmT20pIpr4GMt
         C6Nwk9NbkPA/HD4RITtNpNoNSvE2Cn77T4dJnw+v+QI09Jwv4KJ3h7bsPLbrJFudmdIP
         2pGz7WaXLDkptvhdUDe67D7fKH7fKFmACZ011+VUExI+XaUtFQ8gJA3p5rYE1KTZDc+L
         MB2g==
X-Forwarded-Encrypted: i=1; AL+hErHbCKm+GfBNFhCOT3UidZVy3tuPKxVBV8QNZ83Hrof7lQwZHywbs0A3jqCAh9/FyGJ5rEEbI0K3cTRuhQI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWVXUjkb6N7jywrrQTe9Wp0bOtwr68J4/iNXylX2piZH3Hm0wf
	oMUZpwxnUvM+aDhjCfRoYgLYFOp7eIE2kmLEOl0IiuhK+NrrDNF++m2A
X-Gm-Gg: AZFdTZfdLREETZqdOaSBWHC/wCi9kRNbeTBBfHtXeardVmPeBRRX8KV53fa007RooSJ
	WMLO4YX0f0m9D90522OZzbSp8nf0yLGSquzvwNqxoQyJ+smPuLPx/hfuKCimpbTzOp96Xi13OgQ
	Wi41m78LdXU9NYlENz8MuqgY4PqOJDxztdGJEnxAO2uz7B6Nb4ABrxdy84UTEUWF0Wika/kYv/X
	hFZwCBuXsO73MSXvLPz9DiSDKXUcCmDC+DoE30Vu4EnP/7lDohdOPr/DXXAmTC/ar8bsOGgj9ps
	rbIPuLvo79SAsq/Ev00sDeRQOVLvMGvyBhXftYsEcLvz7fZr4IkLaauBNMLuLFiditnxZRjDAIe
	iWzO2VrzawFyv9iAJM3xBf/suSgxHttoqtyK+7wtuAOat5VsoptHkhpXW/DB2BXD3c+S16vmsjM
	O9cEIcR80YgAMEpFglEwzV3lSzC0CLAc+6o5uOuhNCXSHxpTAvh1bFN1bk/HGBDM1gB9G4PtVhH
	qw/Q/8382U68xZbMmMHNKPYOAPd0WsCJKjVXcM2i+fzNXb8UgkZaZnafwma5RpdXXD+hAh3xdbF
	+Pwvf+aBNWJkrzkA6owdy4B+2VWKmKXvf3F8Plgv9uBXU4T4kB7630Rs/1Cw+itHzN3X1UUf1aP
	s7rZ0rMLXzxi+07nYTI9OCmUkC47eyngXuHOCXnw=
X-Received: by 2002:a05:693c:83ce:20b0:385:ce95:2e14 with SMTP id 5a478bee46e88-3875216af6amr4188236eec.30.1796452758413;
        Fri, 04 Dec 2026 22:39:18 -0800 (PST)
Received: from dtor-ws.sjc.corp.google.com ([2a00:79e0:2ebe:8:17a1:4895:5021:5d36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm14754370eec.24.2026.12.04.22.39.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:39:17 -0800 (PST)
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Date: Fri, 04 Dec 2026 22:38:29 -0800
Subject: [PATCH 01/12] pinctrl: devicetree: Factor out dt_find_controller()
 helper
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
Message-Id: <20261204-pinctrl-fwnode-fix-v1-1-8589cbd35fb2@gmail.com>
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

Move the ancestor walk that locates the pin controller for a DT
configuration node out of dt_to_map_one_config() into a new
dt_find_controller() helper using __free(device_node) to manage the
device node reference across all exit paths. Return an ERR_PTR() on
lookup failure, NULL when skipping a self-referenced hog, or the matched
controller pointer, eliminating the magic return value of 1 between
dt_to_map_one_config() and pinctrl_dt_to_map().

No functional change intended.

Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
---
 drivers/pinctrl/devicetree.c | 71 ++++++++++++++++++++++----------------------
 1 file changed, 36 insertions(+), 35 deletions(-)

diff --git a/drivers/pinctrl/devicetree.c b/drivers/pinctrl/devicetree.c
index 465b43092eb7..69e701cb9c1f 100644
--- a/drivers/pinctrl/devicetree.c
+++ b/drivers/pinctrl/devicetree.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/device.h>
+#include <linux/err.h>
 #include <linux/of.h>
 #include <linux/pinctrl/pinctrl.h>
 #include <linux/slab.h>
@@ -110,54 +111,57 @@ struct pinctrl_dev *of_pinctrl_get(struct device_node *np)
 }
 EXPORT_SYMBOL_GPL(of_pinctrl_get);
 
-static int dt_to_map_one_config(struct pinctrl *p,
-				struct pinctrl_dev *hog_pctldev,
-				const char *statename,
-				struct device_node *np_config)
+static struct pinctrl_dev *dt_find_controller(struct pinctrl *p,
+					      struct pinctrl_dev *hog_pctldev,
+					      struct device_node *np_config)
 {
-	struct pinctrl_dev *pctldev = NULL;
-	struct device_node *np_pctldev;
-	const struct pinctrl_ops *ops;
-	int ret;
-	struct pinctrl_map *map;
-	unsigned int num_maps;
+	struct device_node *np_pctldev __free(device_node) = of_node_get(np_config);
+	struct pinctrl_dev *pctldev;
 	bool allow_default = false;
 
-	/* Find the pin controller containing np_config */
-	np_pctldev = of_node_get(np_config);
 	for (;;) {
 		if (!allow_default)
-			allow_default = of_property_read_bool(np_pctldev,
-							      "pinctrl-use-default");
+			allow_default = of_property_read_bool(np_pctldev, "pinctrl-use-default");
 
 		np_pctldev = of_get_next_parent(np_pctldev);
 		if (!np_pctldev || of_node_is_root(np_pctldev)) {
-			of_node_put(np_pctldev);
-			ret = -ENODEV;
 			/* keep deferring if modules are enabled */
-			if (IS_ENABLED(CONFIG_MODULES) && !allow_default && ret < 0)
-				ret = -EPROBE_DEFER;
-			return ret;
+			if (IS_ENABLED(CONFIG_MODULES) && !allow_default)
+				return ERR_PTR(-EPROBE_DEFER);
+			return ERR_PTR(-ENODEV);
 		}
 		/* If we're creating a hog we can use the passed pctldev */
-		if (hog_pctldev && (np_pctldev == p->dev->of_node)) {
-			pctldev = hog_pctldev;
-			break;
-		}
+		if (hog_pctldev && np_pctldev == p->dev->of_node)
+			return hog_pctldev;
 		pctldev = get_pinctrl_dev_from_of_node(np_pctldev);
 		if (pctldev)
-			break;
+			return pctldev;
 		/*
-		 * Do not defer probing of hogs (circular loop)
+		 * Do not defer probing of hogs (circular loop).
 		 *
-		 * Return 1 to let the caller catch the case.
+		 * Return NULL to let the caller skip self-referenced configs.
 		 */
-		if (np_pctldev == p->dev->of_node) {
-			of_node_put(np_pctldev);
-			return 1;
-		}
+		if (np_pctldev == p->dev->of_node)
+			return NULL;
 	}
-	of_node_put(np_pctldev);
+}
+
+static int dt_to_map_one_config(struct pinctrl *p,
+				struct pinctrl_dev *hog_pctldev,
+				const char *statename,
+				struct device_node *np_config)
+{
+	struct pinctrl_dev *pctldev;
+	const struct pinctrl_ops *ops;
+	int ret;
+	struct pinctrl_map *map;
+	unsigned int num_maps;
+
+	pctldev = dt_find_controller(p, hog_pctldev, np_config);
+	if (IS_ERR(pctldev))
+		return PTR_ERR(pctldev);
+	if (!pctldev)
+		return 0;
 
 	/*
 	 * Call pinctrl driver to parse device tree node, and
@@ -270,11 +274,8 @@ int pinctrl_dt_to_map(struct pinctrl *p, struct pinctrl_dev *pctldev)
 			}
 
 			/* Parse the node */
-			ret = dt_to_map_one_config(p, pctldev, statename,
-						   np_config);
+			ret = dt_to_map_one_config(p, pctldev, statename, np_config);
 			of_node_put(np_config);
-			if (ret == 1)
-				continue;
 			if (ret < 0)
 				goto err;
 		}

-- 
2.56.1.987.g2ec0ab4260-goog

