Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388349;
	b=REB/MGzbSapKu3mfLIr/W+WSnHjRdsqQrDZPr2NNAXVHk8rJ/T9qtEN/X2dIKcUk1nDb
	 HJzk+a52acQKxwtg6K5DG5UjobBq2KkU2vHCQbhBBwX88Zr7/cdEbRji5xhx7dIBS3ijN
	 wDKYF6C8dx75M0XEw+i/Gcqfa09KKmL8AE/QgLO3itS+2TgaNhPKBBAmy4N71ZuSubONH
	 YX4WY2DDZDEDfHAKCqHRFyARhxzjt9SOF9JBbWT5X+pZ8oIJpd6KEmcdig3mrlb76mMXh
	 EEL5h6DxjCxc4sqK3OL+Pi0OPywGgWAWYRfomOUFqT7SorjisL3C3bI7Aj155+aeJsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZMXqptt6o4pdfbRU38J/jshvHsbuScYdOlkW2obDEgQ=;
	b=EMAKLAj3jUKUM+Bd52LW88T2MzSbo/0V+Kfybdqg+ye9D19lEsK55UXFvvi6O46MTT6b
	 5u8XputsunYrk6jJD1wd6oUe/YWybmXP7VspF6RatCLNpKrbZcFcckF78Y9nzWUT5FPnF
	 Kbz2p4vpJM5GI73z24oLUuJRJuaWhOPLXeJLqatXJRgFoWW9TtsW1UBzfZdNFbiMB0tYx
	 gLBB1u7WEOu08L7z3UUOopCiAfZrZODSzok4iTGNiUvBXrmfAtG6jEBXmf2Y1YDPQpgPA
	 Aat/6QZYlxEifvtpKtWZFnj0BSMkJZ/D0S394WrEWt8Vy4xwyKOYcs1Hq3C06s0i4Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wPnxlhQ8;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F69606A336
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 12:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2F69606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wPnxlhQ8
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3ae691283ecso530521a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 04:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796388348; x=1796993148; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZMXqptt6o4pdfbRU38J/jshvHsbuScYdOlkW2obDEgQ=;
        b=wPnxlhQ8Bqb+NkZHDjouWe9NyR/w21qorfiM35mmmQKmgpOCAIaI6mfax1w+Or1dR5
         2NbXXt+RC8VfBvlUdpH7Ac/kpBURAVlQ8i0NYFaPhkteIN00GMsAHxtZ91ei8Xg6ZXSy
         EAc/WyMdC/Q31JwiXtcQQ4q8ohTVKClIrIMa117pdb9GSc/plApWlQIIrpAOwS7XHcCy
         yMlvP29H6oIKFqCWrQjhd4ITlny6dtouU3ZqYKvm+JTACN1QWsjtBe9yyaaCTmn97Nab
         jXJac6ehbKkCVlTJdUFXWoZ9SSKHzc7qY1xEo4nO+ScA7XC0HMWD2QCRJ5pUFhj6vVPT
         P59g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796388348; x=1796993148;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZMXqptt6o4pdfbRU38J/jshvHsbuScYdOlkW2obDEgQ=;
        b=xkhGcPF1xCW0lpv4LXVG1wpWa6Vjs1nvqmpgNpIIIAn73WkT6pjZGf+rYbXwo4AZSK
         bc6ELxyKch344kqnJeaF/VAFY5FBjjAGB6C83m9avlwIwbQRqnlcnN8GbLvxin2v7C3c
         h5lZKeeShc+ASVTLNlKoItiXQ2RavPUaSWXbA2CI2HHGfexceSBPfmMKUuc1L83Rr0Gj
         bYCfkyMBfoiL9VEIo3DqSc0MUgmaHA50us5YAp9aDMNHElBzpGsIuO8I6vzDummJRk8x
         0qfxSwSim3ZqsJjBbPBKv3nhmHnisz0jqjPb0VU1qT06NBdL2WNJlXzJizSq52eOjgIy
         BraQ==
X-Forwarded-Encrypted: i=1; AL+hErENTkZukdLcArwQ1La8aLqdXBcUdre0ezCBHF1x9goWGS0k/8FcdkVTlcJTkbhvThPFLKLSBNtkRNvOxYk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGla6dhATkPVOeNDGAqs9dRzejRrp8wG/7KzYYAfQnl4EXpbwnb
	Xfupm30AOBKPT0fkMGhDeQWfWRwOkvZDXkBpuXoM+mEypaXgGofthwZ7g2T8TGt7zgU=
X-Gm-Gg: AZFdTZei/CW3HdAI6+9H9cVULLhai7LCDvYUvo+iIev89SB0pSw5PCuDgdEsFk4IiGS
	xo+ny9Q1OBBVYzOVO8KPeyhz7Ceg1rgyd19Z/fR3cU/wXIuXlhr/7rSW/3rP8Z5ltdQZrNyxBz7
	pxDH4bGQbMrBGpaYnJoP2VPDmvyCWkiru+8RGLpPVrsw4W23u2eLdSSGd65ZNJW+VuLSubXb4TL
	sdW8Zoizbv3iJjvkMtOzrFi86RR7ghDZ/IKbytJl1+578kIYesf5q4YlEeXWSGBKec/Wp7PMj4g
	APipNGbe7KS+q1pb4Qnpf37f7sb5z+Gak/PYVp+6pFGSTTOFKsPxMevmyPXnEwjorLU6hT1XRRV
	bJoJPOmwXbEvoSlltNQN3v/8QZW/6rTWuoDHtKgQ92gvWWQbi0ooUsRWA1ctWrOOWB/OwrrhFQb
	SRi9WwkJt4WpJTdkIlfUG0/c4vVrLg+pg4TK2X3WV5TsxcC9G3tR5uiAelCvJh19xHePts8NAhc
	HP/mcCTnMrT7p11pkRAtmqAELhZctHTGJGVFY2lgoNaewTQ4q6nl1xDPOqXmtbbx4ky6oESg4Km
	axkaXDwIkoBLaENXoYOAPTTQpl4tQzSogd8a/zWhIXPi8RaJTCJgL0QHT50dtNeQefZMFnygc+M
	ePQ==
X-Received: by 2002:a17:90b:520e:b0:3ac:36c7:c144 with SMTP id 98e67ed59e1d1-3b5e064a0a2mr1014551a91.28.1796388347783;
        Fri, 04 Dec 2026 04:45:47 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfd04e53sm1684971a91.2.2026.12.04.04.45.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 04:45:47 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Emil Renner Berthing <kernel@esmil.dk>,
	Hal Feng <hal.feng@starfivetech.com>,
	Drew Fustini <drew@beagleboard.org>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH v2 2/2] pinctrl: starfive: jh7100: Reject malformed pin properties
Date: Fri,  4 Dec 2026 20:45:31 +0800
Message-ID: <20261204124531.80365-3-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204124531.80365-1-zhiqizhangg@gmail.com>
References: <20261204124531.80365-1-zhiqizhangg@gmail.com>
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

The JH7100 binding allows each pin group to specify either "pinmux"
or "pins", but not both. starfive_dt_node_to_map() used
of_property_count_u32_elems() to decide which property is present, so a
negative parser error was handled the same way as an absent property.

A group that contains a malformed "pinmux" property and a valid "pins"
property is therefore accepted as a "pins" group. Similarly, a malformed
"pins" property can be ignored when a valid "pinmux" property is present.

Use a helper to check property presence separately from array length.
Reject groups that specify both or neither property, and require the
selected u32 array to contain at least one element before sizing and
filling the maps.

I found this issue. OpenAI Codex helped draft the fix, and I reviewed
the result.

Fixes: ec648f6b7686 ("pinctrl: starfive: Add pinctrl driver for StarFive SoCs")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 .../starfive/pinctrl-starfive-jh7100.c        | 61 +++++++++++++------
 1 file changed, 43 insertions(+), 18 deletions(-)

diff --git a/drivers/pinctrl/starfive/pinctrl-starfive-jh7100.c b/drivers/pinctrl/starfive/pinctrl-starfive-jh7100.c
index d89f6a4722..eea9e8cad9 100644
--- a/drivers/pinctrl/starfive/pinctrl-starfive-jh7100.c
+++ b/drivers/pinctrl/starfive/pinctrl-starfive-jh7100.c
@@ -472,6 +472,34 @@ static void starfive_pin_dbg_show(struct pinctrl_dev *pctldev,
 #define starfive_pin_dbg_show NULL
 #endif
 
+static int starfive_dt_count_pins(struct device *dev, struct device_node *np,
+				  struct device_node *child, bool *is_pinmux)
+{
+	bool has_pinmux = of_property_present(child, "pinmux");
+	bool has_pins = of_property_present(child, "pins");
+	const char *propname;
+	int npins;
+
+	if (has_pinmux && has_pins) {
+		dev_err(dev, "invalid pinctrl group %pOFn.%pOFn: both pinmux and pins set\n",
+			np, child);
+		return -EINVAL;
+	}
+	if (!has_pinmux && !has_pins) {
+		dev_err(dev, "invalid pinctrl group %pOFn.%pOFn: neither pinmux nor pins set\n",
+			np, child);
+		return -EINVAL;
+	}
+
+	*is_pinmux = has_pinmux;
+	propname = has_pinmux ? "pinmux" : "pins";
+	npins = of_property_count_u32_elems(child, propname);
+	if (npins < 1)
+		return npins ?: -EINVAL;
+
+	return npins;
+}
+
 static int starfive_dt_node_to_map(struct pinctrl_dev *pctldev,
 				   struct device_node *np,
 				   struct pinctrl_map **maps,
@@ -491,21 +519,14 @@ static int starfive_dt_node_to_map(struct pinctrl_dev *pctldev,
 	nmaps = 0;
 	ngroups = 0;
 	for_each_available_child_of_node_scoped(np, child) {
-		int npinmux = of_property_count_u32_elems(child, "pinmux");
-		int npins   = of_property_count_u32_elems(child, "pins");
+		bool is_pinmux;
+		int npins;
 
-		if (npinmux > 0 && npins > 0) {
-			dev_err(dev, "invalid pinctrl group %pOFn.%pOFn: both pinmux and pins set\n",
-				np, child);
-			return -EINVAL;
-		}
-		if (npinmux == 0 && npins == 0) {
-			dev_err(dev, "invalid pinctrl group %pOFn.%pOFn: neither pinmux nor pins set\n",
-				np, child);
-			return -EINVAL;
-		}
+		npins = starfive_dt_count_pins(dev, np, child, &is_pinmux);
+		if (npins < 0)
+			return npins;
 
-		if (npinmux > 0)
+		if (is_pinmux)
 			nmaps += 2;
 		else
 			nmaps += 1;
@@ -524,9 +545,16 @@ static int starfive_dt_node_to_map(struct pinctrl_dev *pctldev,
 	ngroups = 0;
 	mutex_lock(&sfp->mutex);
 	for_each_available_child_of_node_scoped(np, child) {
+		bool is_pinmux;
 		int npins;
 		int i;
 
+		npins = starfive_dt_count_pins(dev, np, child, &is_pinmux);
+		if (npins < 0) {
+			ret = npins;
+			goto free_map;
+		}
+
 		grpname = devm_kasprintf(dev, GFP_KERNEL, "%pOFn.%pOFn", np, child);
 		if (!grpname) {
 			ret = -ENOMEM;
@@ -535,7 +563,7 @@ static int starfive_dt_node_to_map(struct pinctrl_dev *pctldev,
 
 		pgnames[ngroups++] = grpname;
 
-		if ((npins = of_property_count_u32_elems(child, "pinmux")) > 0) {
+		if (is_pinmux) {
 			pins = devm_kzalloc_objs(dev, *pins, npins);
 			if (!pins) {
 				ret = -ENOMEM;
@@ -562,7 +590,7 @@ static int starfive_dt_node_to_map(struct pinctrl_dev *pctldev,
 			map[nmaps].data.mux.function = np->name;
 			map[nmaps].data.mux.group = grpname;
 			nmaps += 1;
-		} else if ((npins = of_property_count_u32_elems(child, "pins")) > 0) {
+		} else {
 			pins = devm_kzalloc_objs(dev, *pins, npins);
 			if (!pins) {
 				ret = -ENOMEM;
@@ -579,9 +607,6 @@ static int starfive_dt_node_to_map(struct pinctrl_dev *pctldev,
 					goto free_map;
 				pins[i] = v;
 			}
-		} else {
-			ret = -EINVAL;
-			goto free_map;
 		}
 
 		ret = pinctrl_generic_add_group(pctldev, grpname, pins, npins, pinmux);
-- 
2.54.0 (Apple Git-157)

