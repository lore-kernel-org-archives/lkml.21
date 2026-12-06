Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524257;
	b=oIo4nRyQnqSb0xLMW6W1UKiQ5AzE0Sv+iq2ZIhmIKnlDvZagv+jW0fK1T5kjT04b14Df
	 2Fj8+fPnI1pBqf268KjW+rvAHHpOVes7IV7TN7K4dFWMupHI3pMBKfzXcmF9BnPRTybjK
	 F256QnYb3Wg4a0AA6LXwbLK+9/ZQsQjV6B06F9wofIss/yGCCfAxvc0YtPF/EmuUPspmT
	 W3nST/4Aj+M3l3Gr0++vMBwR5wgCl+qggbU9HhMy77TFVs4YFLFew/jNkPVKYwOj4uPZ2
	 hzK0mSq/eKuj+pSb22r2haif+UOTQsyL6VbQ30PVXI2M3S1cLtDjMAblRIeOuJOK3ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZMXqptt6o4pdfbRU38J/jshvHsbuScYdOlkW2obDEgQ=;
	b=nPvoVFfEwMVFOtxGeIIrAedDEhXE9b23HmCQ64yXnodcSkVECOoMm3grq3IfIXN6PlXK
	 l5aH7ESYQEDnOQmwRJkxsFsZBwydLQOT5UeY/BXJ+5RYygcctVps4m5b01jNWL+Dfliab
	 pbr815WMixQ56JJc/AhouwiCY7LTixbDa757DxrzFCI1AD0tcTpipquo2YnPmgQV2C9rn
	 0ZHhXEUiVxcSen0WA2OFP39gfKva4V7XM7ZFmz7UHl1QtK0UyiuPGbEN2zymHqov5fodH
	 z2bgJQBNt7sMpt/nBtfx65G+nzHYP36Gn1pFJO7Nnp/fT+ky190JgAYPoU5M3S7cH6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IbWTRcyE;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1446606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 02:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1446606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IbWTRcyE
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f0634667aaso18379555ad.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 18:30:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796524256; x=1797129056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZMXqptt6o4pdfbRU38J/jshvHsbuScYdOlkW2obDEgQ=;
        b=IbWTRcyEMTm8NslhC5u9EvdxNitSgVIjjVSCemmo0kHkUlpo50RqMhZg3l6NCWLRsb
         +PEfi2mPMpewwmibhSc1vrLtL8hIIbrZ0Wa9FiolCuAZ4iPQICYjSuynp6tMNaG27Xza
         G82VmekZ5IuWyuAQ+GrG1wTwoTrzj5xeLSndKocAcDvXljzA8SpsFsPk5tbCTvZPdVCJ
         Amm/mFPJoGc5tV+bHp6PuccNbd9rNn8lXeLP5aKLczp3Z//IRlZPdRTmSeLB2nQuIn0b
         eJycnLtF2e3vg1gwJRC4ZbcPE9JISAtb8wFB660uSBgJ5Rc3zej+mfa6wxZwDkqvLkmG
         anRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796524256; x=1797129056;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZMXqptt6o4pdfbRU38J/jshvHsbuScYdOlkW2obDEgQ=;
        b=0jB9jw4xS8O06r/Os5CCgr03TGO9DfcWaPr0d6VY5zMK/DZ9yCua6EM8FyFXGevYeG
         HXJhnUZ1UYrJDHHaYgvAl+ONjsQgNGNXci85SVyGsiRmRAw/udJ2Yksre5jJggQdnZ2b
         GAp7053T9SctzT/U5IpuOXViqUFF/wnB3pM05NwtFniQppnYZIg2sYjO7XjN1qhO9Z1G
         91eETy4woHz4PQvJEkUrYqX+8csibY1C71KbPOlc17JMDm+v9h0eRlV8n3C580C0CSK/
         AhysORXQfw4oF7Z78zjMxNF0FUZhd398cYPCjB04GWcsdtZITjTRNoQeF6oG+Ftd8/Fv
         zZJg==
X-Forwarded-Encrypted: i=1; AL+hErFnzKEolifncpt8UI+HcSFttjpiHtAhkuzSD7x8Ha2AoGCVyO8emMVHx4mpALLFiq2ZVFt/5tqdvkhh4U8=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8xIOXDEhfIrzplUzgF/si07/YV9/xfXSl5AdVJwEy97mojZbW
	ZkpyzUHLtsi3DWF/i+bGOgFbFIPcuTjOtUgOYlAp/W2VH2E4jALFNfVA
X-Gm-Gg: AZFdTZeJDeuwrbkSy7uTL/vr8a5D1GIECTvz9qBYrwtZnsTQd37r3m2r99fuBYMo7QH
	ve1f0eFRz92UI51NsyAUuFaXbdGHK/Co1Rqm0SBqrwK3JK7L6TDiEXSB176P+j3UJe7hqjDBzYa
	R1X/QVwhi4uni38VBGJwlGz33dleuQiwsgGgdAYnKKnsdD+ey0pxaiHqDrVCCt0AbV2e0O3Exwi
	uhSC+h7GYcYugxgQeOmG8Ga57ONp0mDrPLUcqu+LINK7LzJX1Q/d0O7n4ljy0YKiMr6VaXv+eXj
	aCxRvVNEYgGMTO+3PWhoTJqPah6LIMd1PptHfhPduyb8G/BZwVQisb3/7yaOALW4IYcTXtqh78j
	ThjpkIrCoGkDIuXq/mUtKsv279uQ1B5thaKrETlsq75OTnOMC8C8C+fT1LUFoLDS6kpQn+jMdZM
	zwEpitHwWseVJmem2fKlWgevTpfXqpXeZ2U9yfw0mtwCjdkBu/l9XQNr7fFx7kKf4mXDaK7YtTB
	+H+4q+C/858TWYXa+hnFYidTvehqc31R89VC8gc6kY4eJjumnDkKjzxuym7WZQiBO9L71l8AQVD
	GqUsEvMwDtNfgwH/amUwqaSj53pykxoBMWzRQHciaq7hVYMzqQ8QgkRm4UrZ+ghEJ5JhOUMX/K+
	C3w==
X-Received: by 2002:a17:90b:4a86:b0:3ad:dc36:c3d7 with SMTP id 98e67ed59e1d1-3b5cbb98acdmr7307153a91.24.1796524255954;
        Sat, 05 Dec 2026 18:30:55 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c254asm3911247b3a.23.2026.12.05.18.30.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 18:30:54 -0800 (PST)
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
Subject: [PATCH v3 2/2] pinctrl: starfive: jh7100: Reject malformed pin properties
Date: Sun,  6 Dec 2026 10:30:35 +0800
Message-ID: <20261206023035.36598-3-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206023035.36598-1-zhiqizhangg@gmail.com>
References: <20261206023035.36598-1-zhiqizhangg@gmail.com>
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

