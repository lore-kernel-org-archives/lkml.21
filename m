Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798698605;
	b=VrG2/09E46H5AUrLncHF0vzXeG3sQPgPUKP2B4ncBHybraEOQtrhzX2w72Jx/FD+u18i
	 GhXIoAiLHtpoF6+meV7r0IR2Q6r2DPQhEij+h6U1EVijmdoofHj16lil73m8kPiZmQxNj
	 TeHpDpfjzkOFT1pqDWTg3f/LxQpI+9WgGtsr/LLKu2gKPTw/BcyGbiV3bco3VYdN9O97R
	 nkV1gRcgnixGikd6tFzyfMbB8XZuehqInOK4YYWHOUZzptu8Wqcrjd+jmnXJAy167h8/D
	 KOPzz1fdegT++RcF6gI5+3ufMdUprndpTu19d8X2+xwxchcjNjwMxkinNzl7oqWIUCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798698605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=leW2Qgw1AOdOfj8g2FIc/HmxHT2saIGDqm3kS5ZjtaE=;
	b=oV8/Yx9zXW8LNJtiulcbN9q0/NF2gO3Cwkfu/bzJCWcb6M1z17AbU4+s/XLiVJMZ1h5X
	 iDzUHwMwH0nd3L9vf6kdaiEtnvfLBQKXNaxCTjvlcRc+rUGdAO5davoGXZcsLqsRFtBxf
	 i6tNU2OzphUAgCZzKuvlW4MVd2njxVuIA3rMtUz8pe6Lz3BnnIZjtA302lkWb8P0OxItt
	 qFfeqL3LsaxJ/ftl0HE5SKXik0qGJM8kt0BjWKqBpzBMr+s1Qj55T/CnR1lX2XoNTa8hs
	 og55fm5FA1dgjqqo7qhBW7zqO16zo57U8r07/o5Xx7ooGdJZQUBPKIHNEKijehM/Lsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMAcOxAA;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E0B606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 06:30:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82E0B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMAcOxAA
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f7726a6457so36669835ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 22:30:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798698605; x=1799303405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=leW2Qgw1AOdOfj8g2FIc/HmxHT2saIGDqm3kS5ZjtaE=;
        b=xMAcOxAAGqfTDDrZq2ghR8xGs+Ab17F9uSJt5fS3ka2PWJ3+DNNTI2pwfpfJ49VYSV
         UsYzw+GqJQk91YS8oL8mT4MIYlEUMBRccnjDwJWUXm4QGKpbmXzaQQIi8yj/ADv2WuI/
         SWoALV6XWOF98VuadtqX1x+VBSiNbq6CL4bPhpng8kncCULSmwnuqw4YZ9qufME+rrrr
         hM863fibDgDxC8v87C7Kk5vs4yWsr00y2krblo6QER/ztrPL6uxoj0CoxvuuQ0J9gK4W
         jIJYwwvaSyQUS0adTu+PDEkriRZ+UDiCUy6tFO+/gtArEjGBYYe4tBzGvJXWKj9PnN9Z
         yM3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798698605; x=1799303405;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=leW2Qgw1AOdOfj8g2FIc/HmxHT2saIGDqm3kS5ZjtaE=;
        b=GVvvNyVfFmpy/J2Td0LQ+d5VvXry5XyoFrIrib1WTBgEwP+l43jsxwE7DavGcfSFft
         FxR6VIM9Rrx8ZfmCPMuoUGE9Zwl2QeU3rO54lS0o0khvNpCfh4O9cgV8e46dQWPBOdvx
         7cpp6nNrATlHCIa3KSML7DXQ1AvKBHN70mGMuw3Z/wYKkI702UiBTxda3t8a3gze2oqV
         m/kDuWWk2TbMtncZxKxaY9k1gaAJVLzNMmdNrI86z1dvCB3/CuQKm5NzzGNYKPd8g0Gs
         kHiF97ybgeLupywZf/OOZqQh4ZR0J4vG6GrYFIo22CovlXotu+FdgM63O8yh5hPr0xDE
         CpYA==
X-Forwarded-Encrypted: i=1; AL+hErHSciovPmoWOPYeSHD7JHazgAG5WPTKarjA6/nTC5Z2lvlmhywfveymFcdW7GUCns9SktZDZAUeCXM39ac=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzCLt24UrvHDEimPvYJRjToeBjGXg7UTULI1RTG8EdFH3e5RYz
	M12+FxYMomLhW0W5TOMgiDR1jG3/Htmc/rCpbyDW+BrBRpjuR/nwd+22
X-Gm-Gg: AZFdTZcLk4Oi0jWVwP/1jUxyRyZsijEj8OE0TEq9kW3QfNSfdUYRjF4WyJA2EaRwrpn
	KW42eLqfIOZXo+XXbqWr59xX3OYlGtDuxDh5n9vdICG3nU/7nZBrV3frTGkBfmPZ7qC6AiqVZvQ
	l/08b4HF7HAzpP7GjwXDrqBht64nD27PeYTbsaW5AysyQCKfSJrjeT1vv55gd1QO19N+JTSnAtA
	hRKeN6TVXZfC2FNBRwzoVL3EyVCWSnpjcHMPgwKdsV56AWQm1ESTVuHISFGKj73vnccmiXCOTIc
	OPmqDov9LeSSvTxXwjzSVaE8gP9Hktc6oIyxXlURpVPdq4aYd+ObU7n0BBJh+2ttiRtIBP/LAsi
	n+vGDHTZUInDx3663xpNOaOpQjL6fTKNCOFeaSb3E61oBxY9LPI4oNMdwZuiXo6H3SfJA51ixl0
	MtC4sBn+NQQg3wV22xU3Zs+VD0PP9fAUhZBhUtvB2HSQtr3dGFU4A+hbkKS5dVQaKwROX57jeUt
	TMhSabEJOFXxcRDY1YjokGTj4HUp5vWBl5XYtGZCO9wulpjSaSNHoQBjkWZ5XUPr4Sat78mm5ia
	HPEqrO+zulKZRFLXXZ6FAd0XS8VWtIsPP063QgDhefCAKb35qbSvIZTXcFUZWksd/sXYdGvBjPE
	szsEi+ZR3FZMzNpxAuJ8AO9bwTQQpQ+iljaiM7oYcz2j86yXt5KENjyPivjBKBb/4n1rXS83lo5
	IOBCs83WNGoC+Rh+aX3r3R
X-Received: by 2002:a17:903:298f:b0:2f7:23a1:d67e with SMTP id d9443c01a7336-2f7722fdd4amr214799565ad.47.1798698604726;
        Wed, 30 Dec 2026 22:30:04 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.172.183.78])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm243924195ad.2.2026.12.30.22.30.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:30:04 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: sre@kernel.org
Cc: wens@kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] power: supply: axp20x_battery: Position the AXP717 power-off field
Date: Thu, 31 Dec 2026 15:29:49 +0900
Message-ID: <20261231062950.815-2-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261231062950.815-1-carsonwhite060@gmail.com>
References: <20261231062950.815-1-carsonwhite060@gmail.com>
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

Register 0x24 holds the AXP717 power-off voltage selector in bits
6:4. Using the masked byte as a selector multiplies the step by 16.
For example, selector 4 encodes 3.0 V but reads as 9.0 V. Passing
the unshifted selector to regmap_update_bits() also clears the field
for every legal setting.

Check the voltage against the supported range before subtracting
the minimum, then use FIELD_GET() and FIELD_PREP() to convert
between the selector and its register representation.

Fixes: 6625767049c2 ("power: supply: axp20x_battery: add support for AXP717")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
Tested the read and write paths against an in-memory regmap for
all eight encodings, including preservation of unrelated bits.
The Anbernic RG35XX 2024 DT uses this driver. The 3.0 V example
is a test input, not a board default.

Found by code inspection with Coevon. Codex assisted with the fix,
regression tests and write-up. Tested in QEMU on x86_64 and i386
with local KUnit tests. No hardware test.

 drivers/power/supply/axp20x_battery.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/power/supply/axp20x_battery.c b/drivers/power/supply/axp20x_battery.c
index 4af1a209c..6961e7da4 100644
--- a/drivers/power/supply/axp20x_battery.c
+++ b/drivers/power/supply/axp20x_battery.c
@@ -564,7 +564,7 @@ static int axp717_battery_get_prop(struct power_supply *psy,
 			return ret;
 
 		val->intval = AXP717_BAT_VMIN_MIN_UV + AXP717_BAT_VMIN_STEP *
-			(reg & AXP717_V_OFF_MASK);
+			FIELD_GET(AXP717_V_OFF_MASK, reg);
 		return 0;
 
 	case POWER_SUPPLY_PROP_VOLTAGE_NOW:
@@ -756,14 +756,17 @@ static int axp20x_set_voltage_min_design(struct axp20x_batt_ps *axp_batt,
 static int axp717_set_voltage_min_design(struct axp20x_batt_ps *axp_batt,
 					 int min_voltage)
 {
-	int val1 = (min_voltage - AXP717_BAT_VMIN_MIN_UV) / AXP717_BAT_VMIN_STEP;
+	unsigned int selector;
 
-	if (val1 < 0 || val1 > AXP717_V_OFF_MASK)
+	if (min_voltage < AXP717_BAT_VMIN_MIN_UV ||
+	    min_voltage > AXP717_BAT_VMIN_MAX_UV)
 		return -EINVAL;
 
+	selector = (min_voltage - AXP717_BAT_VMIN_MIN_UV) / AXP717_BAT_VMIN_STEP;
+
 	return regmap_update_bits(axp_batt->regmap,
 				  AXP717_VSYS_V_POWEROFF,
-				  AXP717_V_OFF_MASK, val1);
+				  AXP717_V_OFF_MASK, FIELD_PREP(AXP717_V_OFF_MASK, selector));
 }
 
 static int axp20x_battery_set_prop(struct power_supply *psy,
