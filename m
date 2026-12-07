Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635510;
	b=vPYQz+G6+65U9fSUvbQnhYuB/qN+JbVHFhbDSInWjtwFOWQ4MrY8FjkwP66hCuYhdQfh
	 RtHEH/1Vg89TzZV4eevhgw2NBk+39lzbGcRwGn8hQY2PwauPcE1As6bp8fC2cwmLqyOWa
	 hXPMuolBzgkFj5eA4WuSTKtAea2KquE2hvki4QxGGIDeHIg19bLImzFayJ3CXhETNFWxl
	 FZ8hB6S+JwvPtRaPFqoDTRDrNMss+CmUi7OhV9hi5nWDpqvdBlnAgg+4lmKURZAmGp3EQ
	 C0Cc0cU+JOMzaqDxrKRMUJv5D0hyBp60OSQ7MHHY6Z4F3GT2lqakpxW9q7iOn2wZ2wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=z76wh9tU8DjR23Yfgeb3+h7ONDaQnR56y70KsS10H2k=;
	b=JtAFf54j3ppgR9q7AyNsGe0tkhYF9ZBdoPslrLUC28Q1GlFY0PmKB1kkwvOW6kxcf7Z3
	 6+g3bKlTD+Wubka2dsFsL54F04n2tqcLJGG1BKtWR+NIRKEZrxcwG8xyQFhEAAfm0fDco
	 vRYc5OWjUbWpg4+K6wbJ7IsqnHuHaXgcgbvyd//Tx6xHXeeW4r6Qo2pzQ4x7zKFly01Oq
	 +2liICUwiBPgpyGqbbuqXI7oBNPqUpJaPjRKV14XUFv2kKraPhDADCR2BFd5Mvzu4CwL+
	 tm1fdiNMRvRTNrv/vvqaRf7ciV/UaiY5YJZFy3Cg06avtMFrpag7efGawhbsE0+Ln9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=DjMR6xR2;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F493606A6B6
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F493606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=DjMR6xR2
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so25444375e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:25:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796635509; x=1797240309; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z76wh9tU8DjR23Yfgeb3+h7ONDaQnR56y70KsS10H2k=;
        b=DjMR6xR2J1Jjeb+wfwhHODyeMXytD2UzmxSL31i/WNQxLXSSmHeH/I5KhndZkKt/Td
         7JJChJq6sCD0peWyNT5V0ZXR3I/AK1lFwI0sZhWhYNpop5d4t+SiaPpg55Ind0VlqFcY
         2BSuXlu8mFAy251Nl8j/V5L5rK5alZ6D7X87/GTNZacBIzzm5/szkahYvVUvLiImATXV
         Vxcl6L6OosB05cGQ9Od+2iNLGBWnwjTWWtTWpmhLiyVqJWaiT/UJ+Nlf8wKqRBZ9fS5Y
         xl2XWmZd5ms266m8vvUtXtD9q/42Mpulc8Oo38CWV2T6W+V7qcgluW4lkitaQst10QpE
         KKVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635509; x=1797240309;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z76wh9tU8DjR23Yfgeb3+h7ONDaQnR56y70KsS10H2k=;
        b=gijH3gMCNRWwMs+ZyHk+3zbEreqWVm20vpL15AmpGbbC0at1fyPuT1YFKBk/kFrrqR
         LX0g2ziLiMokabNJCzFSRKSZv/VKuO+JJEIYHVheFjmA7o8NUGkgpU7RHTCB7eTuLGu+
         g0gJeNmmxf1gzDyUdWSzKhevEM5/AFHedviQEtPDksYVIoc3vKZOpg7cW6uUPc7uuOAG
         s0qAeJut8yQFWi9cVrurnY1zSdWgzvF4tM3gDJO9kSZd9Q3o2OgFfwtW44cd+vz3QXCV
         ZenyMcSzen7eTgq9v8tM4cbwo7GIY0cANd6jceAwWG4Wg2tNNp1NVrC/p4cO6bAg5um/
         nk1w==
X-Forwarded-Encrypted: i=1; AL+hErHW77Y84qniMB/y+rkYOi2ZtwgJq8DFlwChzTl4Wg+8zxxvZ9rfBDUmmZ8iIhutFLWTw91Z6m02GtG6LL4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iUcSvrwApkzy5kgqjMalQblLLG5+HD/wKnTWf5qzra0A/0VYk
	odf29kzdA7OJPYpxw9XdhG1tKZHuoSmYL4XTrvyizchJ6AzCA/vZCZzMKtcvtSqOfGw=
X-Gm-Gg: AZFdTZebv2HttEh955UrS5lz8HPsfIEWG1eqO6VvnS1zSlPtdubdpswa3DDjw/mWp9H
	BjoBmtDKxAhcWuXYrfAuC79GUDxhZkTf8OgfcXGwWFXSNw90vQWacGJXPeCpN2GhlJuW/2Vct5x
	4wJbzZxOQ0tsF2Ec81A/ou+e1XCAxHVPoiPnUiAgC+IQrtjy8lyZS+B5648Rp1FE9LaXxjOuEP0
	oiEunH1tyci7lUdnbmLmChkHw2s8+hOiWfafa4BdUXQwdV9Li/FE1lbs8Ne/wOnTwBN4fL89CoX
	+QjRrrf0pVh+gvaa8gh3ySt25mRw/005p1JIR3K6R6sqlkb1lWlFSKbbw37zMMW8JZR1S7adJ5j
	n7kA2JVBqlOYKCvePqgTci6oSy35ErocytA5axKgpWDCH7BP0sbHc/SbPrcv1YojQxcVbOV3SlO
	y4nfL6nMqU21hMVOtA5x5UUbPKczwDxG8VUtTpJZE3+2zVyAfA9ekz4U9LZquB/HTxjAuCCCU+Q
	tLzStUh2cJM7zq+y2Nofpg6xMpR0FC+O3T6rZAjxQScDJPkziFulhjksqYlM5xKY9rLQmCg0qRo
	gjm4MgZI8H7sk8nKsAc385PbX1fXmljCJ1a0tM2/5Sg/HqxY/XOnodfWNvPQTo1hjlxvBehT1yU
	AohSNZ0X+
X-Received: by 2002:a05:600c:3544:b0:4bb:5c5c:8130 with SMTP id 5b1f17b1804b1-4bbeb8bf416mr198161905e9.5.1796635508935;
        Mon, 07 Dec 2026 01:25:08 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm647058565e9.11.2026.12.07.01.25.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:25:08 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 07 Dec 2026 13:24:46 +0400
Subject: [PATCH v2 2/3] power: supply: core: Read the charging temperature
 range and alert settings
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
Message-Id: <20261207-battery-charge-temp-range-v2-2-63894c48af54@flipper.net>
References: <20261207-battery-charge-temp-range-v2-0-63894c48af54@flipper.net>
In-Reply-To: <20261207-battery-charge-temp-range-v2-0-63894c48af54@flipper.net>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5169; i=alchark@flipper.net;
 h=from:subject:message-id; bh=gqIVS6DLTChLUG3ELm3xQvMzAYpVKKq+pHvHTWS0bkQ=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWSLVRdda5gqye+Qsjz7SeAbM3Nlq2s3/gpeiGn7XrMxf
 KrbBruAjoksDGJcDJZiiixzvy2xnWrEN2uXh8dXmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 0EjHWMeIgYtTAKZ62XRGht7MgKV3Cr99VPb/cmD6rL3bj/Iu4el2SX0bwvez9+8ZhwCGv1KbBHn
 21dhbaBVe+v0xb+PRz91Su+bahJy88Spt3bWlR9gB
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Read charge-range-celsius into new temp_charge_min and temp_charge_max
fields, falling back to the operating range when it is absent, so that
a charger can stop charging outside a narrower range while the battery
stays in use. Read the alert-*-temp-charge-* properties into the
existing alert_*_temp_charge_* fields, which no firmware description
could set before, and document them as applying between the alert and
charging limits.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/power/supply/power_supply_core.c | 16 ++++++++++++++++
 include/linux/power_supply.h             | 16 ++++++++++++----
 2 files changed, 28 insertions(+), 4 deletions(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index 0ef0758f2117..c4d827eab596 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -853,6 +853,14 @@ int power_supply_get_battery_info(struct power_supply *psy,
 			     &info->constant_charge_voltage_max_uv);
 	fwnode_property_read_u32(fwnode, "factory-internal-resistance-micro-ohms",
 			     &info->factory_internal_resistance_uohm);
+	fwnode_property_read_u32(fwnode, "alert-low-temp-charge-current-microamp",
+			     &info->alert_low_temp_charge_current_ua);
+	fwnode_property_read_u32(fwnode, "alert-low-temp-charge-voltage-microvolt",
+			     &info->alert_low_temp_charge_voltage_uv);
+	fwnode_property_read_u32(fwnode, "alert-high-temp-charge-current-microamp",
+			     &info->alert_high_temp_charge_current_ua);
+	fwnode_property_read_u32(fwnode, "alert-high-temp-charge-voltage-microvolt",
+			     &info->alert_high_temp_charge_voltage_uv);
 
 	if (!fwnode_property_read_u32_array(fwnode, "ambient-celsius",
 					    min_max, ARRAY_SIZE(min_max))) {
@@ -869,6 +877,14 @@ int power_supply_get_battery_info(struct power_supply *psy,
 		info->temp_min = min_max[0];
 		info->temp_max = min_max[1];
 	}
+	if (!fwnode_property_read_u32_array(fwnode, "charge-range-celsius",
+					    min_max, ARRAY_SIZE(min_max))) {
+		info->temp_charge_min = min_max[0];
+		info->temp_charge_max = min_max[1];
+	} else {
+		info->temp_charge_min = info->temp_min;
+		info->temp_charge_max = info->temp_max;
+	}
 
 	len = fwnode_property_count_u32(fwnode, "ocv-capacity-celsius");
 	if (len < 0 && len != -EINVAL) {
diff --git a/include/linux/power_supply.h b/include/linux/power_supply.h
index 254a1c4101cd..5f5b147e377b 100644
--- a/include/linux/power_supply.h
+++ b/include/linux/power_supply.h
@@ -571,15 +571,15 @@ struct power_supply_maintenance_charge_table {
  *   maintenance_charge.
  * @alert_low_temp_charge_current_ua: The charging current to use if the battery
  *   enters low alert temperature, i.e. if the internal temperature is between
- *   temp_alert_min and temp_min. No matter the charging phase, this
+ *   temp_charge_min and temp_alert_min. No matter the charging phase, this
  *   and alert_high_temp_charge_voltage_uv will be applied.
  * @alert_low_temp_charge_voltage_uv: Same as alert_low_temp_charge_current_ua,
  *   but for the charging voltage.
  * @alert_high_temp_charge_current_ua: The charging current to use if the
  *   battery enters high alert temperature, i.e. if the internal temperature is
- *   between temp_alert_max and temp_max. No matter the charging phase, this
- *   and alert_high_temp_charge_voltage_uv will be applied, usually lowering
- *   the charging current as an evasive manouver.
+ *   between temp_alert_max and temp_charge_max. No matter the charging phase,
+ *   this and alert_high_temp_charge_voltage_uv will be applied, usually
+ *   lowering the charging current as an evasive manouver.
  * @alert_high_temp_charge_voltage_uv: Same as
  *   alert_high_temp_charge_current_ua, but for the charging voltage.
  * @factory_internal_resistance_uohm: the internal resistance of the battery
@@ -615,6 +615,12 @@ struct power_supply_maintenance_charge_table {
  * @temp_max: the battery will go outside of operating conditions when
  *   the internal temperature goes above this temperature in degrees Celsius.
  *   Normally this means the system should shut down.
+ * @temp_charge_min: the battery must not be charged when the internal
+ *   temperature is below this temperature in degrees Celsius. Defaults to
+ *   temp_min.
+ * @temp_charge_max: the battery must not be charged when the internal
+ *   temperature is above this temperature in degrees Celsius. Defaults to
+ *   temp_max.
  * @ocv_table: for each entry in ocv_temp there is a corresponding entry in
  *   ocv_table and a size for each entry in ocv_table_size. These arrays
  *   determine the capacity in percent in relation to the voltage in microvolts
@@ -838,6 +844,8 @@ struct power_supply_battery_info {
 	int temp_alert_max;
 	int temp_min;
 	int temp_max;
+	int temp_charge_min;
+	int temp_charge_max;
 	const struct power_supply_battery_ocv_table *ocv_table[POWER_SUPPLY_OCV_TEMP_MAX];
 	int ocv_table_size[POWER_SUPPLY_OCV_TEMP_MAX];
 	const struct power_supply_resistance_temp_table *resist_table;

-- 
2.56.1

