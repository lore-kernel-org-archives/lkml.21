Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574831;
	b=ubaTujrvt+gpYrWF8NbiKBtzub0bRaZ4KAD1wnGdUvffd1kzjGD8J594DTSouSHOdV8M
	 Y9r2O4TNpa8deIOVtQ2RFo8L9342MzwJWgDbNmrRn+YtiwB62xtZwv2Gme7kVbXpRjGNG
	 W80MHc7cdKqsfXfrTprqEXngY8vqjTilax1XCvdR+UsBSQpPbfpNvuYBy5veEYN1tUkkb
	 IEM9aQyBLJrLfoVQfbntHqpFcfrcOf3bo8RhkHK2LZTLEHL09IeuKwqFXGiExeRB+B8/o
	 07egXCx1SUDLdZ+dt4fRK5W0ndfjHlSA3RUGjA1V66eCiQqqMkhnCEIOVlS9r+V/w7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574831;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z3SofwncXnKoesQ+SOm3Dkvo7FQvlrBkM9kMYNEMAuE=;
	b=ySucLqPsW1u7HQPe/Jm1mFTRFll3NGnGqrRQg2oChsFK/A/YJ46R+ukIb/CKbudOCpKV
	 RI5mMv2+/7h8fAVSByEwlW1kmwxaIjZj7cufeJSTiRNEpi+b/klFA/Y4AaxwfzArn6t71
	 vNHmPyITOQJ9IWzLsWyiau2AF5Qs1AMh1CUTkkwwslrCDWeeJ21T/lOyz3V1ZnOgMRWuG
	 WumIpGbaP24Q9efEjLAB38l7UbRkBWoJt7YA94x/llip6TRJ/tgf3anWQKUwTJM0ygbnK
	 BkobzuYGZvUFtsDPm8/fhndeGCih6G9pN9vEBWNpg1MkMpzKonwH49DT/tGaXkNiRfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWTwVS1F;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 820DA606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 820DA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWTwVS1F
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-13985f8229aso1249229c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:20:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797574830; x=1798179630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z3SofwncXnKoesQ+SOm3Dkvo7FQvlrBkM9kMYNEMAuE=;
        b=GWTwVS1FHjv9GponW6s6AyPBxqwItrGMXjh2vw7TgAVmXzNWQhw6e0fuY+i9r7bWlA
         nYQqmJm5L+VtQ4Am2w2rdQz6cN5tP8LM1fBbYipDW+WEPVbeu55qANh5u7YI77ZxX2gt
         h5krgB6GzXgb9HMzOt8QEhB0XQpZenlBKplugUhhtXKz0d1R6+SPaT3Br9IqGqZ+YUJP
         1vcjhMn7L7+0/fX0OSBfV2ZXfKhHf8Mb0Pl7nPjMP5TQJ4jFfjENwCtN0ZaZhg1XoEMG
         pdMi/JZ0GTjD/Mutd1Wx9DvIJ4kW1amLfRhQsI8ugGT7jtmmkuAZWho7s3Ge5C5HS773
         E3VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574830; x=1798179630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z3SofwncXnKoesQ+SOm3Dkvo7FQvlrBkM9kMYNEMAuE=;
        b=JEpFVl3Ir8uSlz+At/BRd4wlDfdd+XEwwm3wfabL5PHTBDM7ZIVVswA9yu91FSUK5D
         jEW1g5vq5K4+oxdjHxRMoSDIS/BloWaFnw2vX7bia/aYfXp4uymlGWNRCzq1ChsanCtb
         rTsyIcWlHSPeD9xMaqddh0NNNKBk5aHHMSKuPPA+TCoz4Rp0P7nVkutEn3R9+/mmqjHh
         8ia1i+7vK4LU86K7BmJF79BcR2k45i+t9WVHE/kaUUIJgAM9Rf+b87KkDbZfyiTamyH4
         ci96xdDNTfeKuw1C1ygyhxMs/VvaYECzVeRzsrSPWg9nJEmjsY8I1xdPJeDX4655XQYh
         +lYA==
X-Forwarded-Encrypted: i=1; AL+hErHvJ836hK8hCEMyJYgIG+55PxQdIQOuXGzhXWeLp7QsBLfKzQGo2ikoK/QR1JKE7KPoVPJkfDSnILyhvFE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnODIoPGMYqrxxFQEe+8JC3l1jk6Y3AHZhH1qTfcxaNVKKC3LB
	BYXOprv56KGhoEEJCPCti1WW3i/5dhClbXTEPKRO0f7zvkG9aeuEuTaE
X-Gm-Gg: AZFdTZdPXVeD00Y+O9Bn6STXl3Ut8sZyObuqZPeHA+p39NOSB1Lj6xt63xcGH5SdE9s
	wWOhd2fdrqSBkzZNNIa+OPTsJNUz3immQoJ50HVV3VMJ7mToRgZTpwjHm4fiAw1+CqygQfhTKMT
	TSvPo5fMgSxeG/Ox0R3puVelnt8meCsmqsHTVRIOF50Ct8dRFc1bmw6HVdbd/hQAMDxPA8bw9EJ
	TViO1yIzGMV8X84qtNae1z8n1a8lOqBR1Xxw6OrYZ7SAm72MFw9/64/gnqSkaIuc2Pw2dPMW19n
	/eyINIwFtFqcQXSstryP7BAlckgd+jWguvWtluTphNkZgjQYdwbZljNXThD66mhAojWUaBvQLtT
	YCTLofKfwk80k6w9rcfA26pxkiIO+LU6VIvgr/Wh44SaaTSbTcpRjNI6JUIW5dVaJsLkj0XKXfH
	JvNuDZW382yxil9fpzH4vlY+LG8DgVtZjMAzsd/H0wFLEpX9GwcpJsIRe5szZ9dBZM0r6uqhJAI
	hbx8EoYHV9iFV+qK2umtASgJch5KUzUH9uNBPiI4U61C2STdI0ESVlCD8H2jFkpV4cnEuTOM26i
	DAnp694F4fYrWSiH+j8cIQfb+N728g6qS6qPGD85VMiqXw==
X-Received: by 2002:a05:7300:1484:b0:387:5be7:7a7 with SMTP id 5a478bee46e88-38a725c6f70mr5516362eec.12.1797574830455;
        Thu, 17 Dec 2026 22:20:30 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb30dsm25260699eec.5.2026.12.17.22.20.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:20:30 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Sebastian Reichel <sre@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Guenter Roeck <linux@roeck-us.net>,
	Jonathan Cameron <jic23@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-pm@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] power: supply: core: Interpolate the last interval in power_supply_vbat2ri()
Date: Fri, 18 Dec 2026 14:20:03 +0800
Message-ID: <20261218062003.2728167-3-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218062003.2728167-1-li.richking@gmail.com>
References: <20261218062003.2728167-1-li.richking@gmail.com>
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

Commit 093d27bb6f2d ("power: supply: core: Fix boundary conditions in
interpolation") fixed the descending lookup loop in
power_supply_temp2resist_simple() and power_supply_ocv2cap_simple(),
which stopped at table_len - 1 and clamped the entire final interval to
the last row.

power_supply_vbat2ri() still has the same loop bound. Any voltage in
(vbat2ri[table_len - 1].vbat_uv, vbat2ri[table_len - 2].vbat_uv],
including the upper endpoint of the last segment, terminates at
i = table_len - 1, sets high = low = table_len - 1 and returns the last
row without interpolating. On the Samsung EB585157LU charging table,
3.65 V returns 565000 uOhm instead of 534500 uOhm between 3.7 V
(504000 uOhm) and 3.6 V (565000 uOhm).

Search through table_len, clamp at both ends and keep using
fixp_linear_interpolate().

LLM tooling assisted with the table audit, KUnit test sweep and patch
drafting.

Fixes: e9e7d165b4b0 ("power: supply: Support VBAT-to-Ri lookup tables")
Cc: stable@vger.kernel.org
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Changes in v2:
- Keep calling fixp_linear_interpolate() instead of open-coding 64-bit
  interpolation locally (Linus Walleij).
- Link to v1: https://lore.kernel.org/r/20261217105111.1325580-1-li.richking@gmail.com

 drivers/power/supply/power_supply_core.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/power/supply/power_supply_core.c b/drivers/power/supply/power_supply_core.c
index 4e8657f06bd0..e250a989fe88 100644
--- a/drivers/power/supply/power_supply_core.c
+++ b/drivers/power/supply/power_supply_core.c
@@ -1214,17 +1214,21 @@ int power_supply_vbat2ri(struct power_supply_battery_info *info,
 			return info->factory_internal_resistance_uohm;
 	}
 
-	/* Break loop at table_len - 1 because that is the highest index */
-	for (i = 0; i < table_len - 1; i++)
+	for (i = 0; i < table_len; i++)
 		if (vbat_uv > vbat2ri[i].vbat_uv)
 			break;
 
 	/* The library function will deal with high == low */
-	if ((i == 0) || (i == (table_len - 1)))
-		high = i;
-	else
+	if (i == 0) {
+		low = 0;
+		high = 0;
+	} else if (i == table_len) {
+		low = table_len - 1;
+		high = table_len - 1;
+	} else {
+		low = i;
 		high = i - 1;
-	low = i;
+	}
 
 	return fixp_linear_interpolate(vbat2ri[low].vbat_uv,
 				       vbat2ri[low].ri_uohm,
-- 
2.43.0

