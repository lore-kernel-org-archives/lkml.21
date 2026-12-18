Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574812;
	b=fUqbiHEIoYnfBMfFniXc7TS7DFlQL8beD1LUCsFOVVe9mcvfavevd4lgrxKnuEPkQHOJ
	 3gIvtxVQeM9ay5rU4YvmjVQoLqIA9MXmISdGLN+Flub8MHxxL6M4e15AgeYY6CdbaIJHm
	 n+WANwlIHmOinCsxNZi4fAmAbvRvJd2cy9atsG+o7/VkuBQlcInozGmhoHMk+BRIysUmg
	 /XDBHEMyKrUHvc6tGYAFwMDqbwHx4ykQC/wVJ04084q/sXFUcao7EgbLkoSbXLWLEyP29
	 cNotWJwgv0zXMf9FSHn7p+MUEG6+dPUQVDJWO1RIMu4rvS+/QzgHcHOw7ce7MoR2SSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VnDib15yNDS8NDYapw7OI0YybqVEcP2W+cUAZ2R21QQ=;
	b=EpfAxWx03uVCZEzJ3WTZGFp6cIRjSUW5cppC5HJoOKuXVEUbYMOpskm60pCa9V6jj3h4
	 vjaBsOsWHZhe/ooCcftgVxSAGXxK5SjVwXVREw0B7Gcw4QoIpVbAn60bOllxX9yaVaj/y
	 xiEZt1T2sCc/ZPdd4bz8ox5pZLLkcBjV95pZCwqUnvLbOo8w36zbczsgWrOHZdQDEN2HB
	 C+mYZR1HtVCUhyQcEvmX3SPXvS1nYvCl7l3CAkRVrDFJFor2w4Q1KfltNJfD+Q/4+AYGJ
	 FKVQD5OLFvDclmJleD3iGPwAsXukQRr4JSZq0bOZUN2Eck3zRfNZJ18F0S89fPxhqcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZgYbzn7;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5482606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5482606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZgYbzn7
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389b4de3b08so153638eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:20:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797574811; x=1798179611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VnDib15yNDS8NDYapw7OI0YybqVEcP2W+cUAZ2R21QQ=;
        b=qZgYbzn733VCqU/ukm37hT9YmbhulDV3JXHFPmz2OuRYShfM5JzIeAGklu4IYNe2d+
         YY8XE2QhV0aTAToZxWHz5iw7DalpsFpOEoPI+p/IoN+JrSHlXPrUIKmmvS1WoGd8lk9R
         uldoMTExUb3W7cKumUfLYWXJOcVoBtGjkr6MbjskBh3qsrpjdWXNbhD85bcp2+dFdT7A
         pXNt4VjuI/wAwUMaJoItVCGoNGIWZBc3NHtDmRyenwTQS7RYcnWHNwHVIApQhoTvbaLe
         bPU7PAsREH02WI85SdiZGve5mXdbVDsruEKUH82VhOQEOAgXKM7NxKr95XhcRug4wQBO
         5CvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574811; x=1798179611;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VnDib15yNDS8NDYapw7OI0YybqVEcP2W+cUAZ2R21QQ=;
        b=CDt7kkuIFugMlbYHDuKBLo/uMPmwiXumbfAAQClkDyk68YtJubOuFrMXgT4qp0hAuW
         PjthNCLEpjuMJP5rqPOwRrHXlkFCNVLfghWk8f4H+Yyl4sIly3xEuH1uhv46mIhSU//A
         oD50GCfiu7quQ4waEZRxa8JcFdthXWy+irmmcrOkZhY7agrrShECyNKWWAacWjG0Pt2X
         skERpeFYnJltpCzzO5d4Hew6lheOL+WGapjXCC4/MwqFjwQPpGvWCO32ccVg0PNu0qfC
         mbQ+YeM/yHq0vrI3JTwzJ5ZIS5lCYB6MoIhOgJvMIInKxgPGP1cdYpwJJz56dJekmnt3
         0bUA==
X-Forwarded-Encrypted: i=1; AL+hErEC8uSdUjKTEQvsyGaYQY3F1rC8ig8AmY+hmhHtnMj8gQtDSATx8F/8LqWl/m1TUuV5b9h9KwiZ+TGnnSI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEq4ZZL2UQeG3zz1HbXPQCNgcMVzunda0IeFVX1A5l4UnM1RjO+
	18+2qm9oLRspcXgPM82jVCi/6skJLOTxnz0tAJpzfGznsVNyLpJEIpF1
X-Gm-Gg: AZFdTZfihGwUnnjHiI14lvEPwWSvhWBDQ8qYhjoZIsBISRof8fvCxQugukuceMvSQ3p
	kKe77MKs6PVeQRahwomNKudL0AhpPOzIw/R35vi69t5iNerHawj+7L02kW6xuSl38LoOvt7rDCf
	EXjdSb1G03RRIEabr7G7Hp1ubh7x9vIDNYHky2edLY+8OxNV9DCextXT9+xleZWER36KmH929aP
	h84lvjy1Iul+DqViZLgqb78DFK6MR1P9zanc9TZl5KRtx3GgOE2WVZDOSW0k4yYAxbFFsAh5LZL
	SaticBjzX5Ia0mmq4c4xVymVSGdNKHzTanr45HHG3R2DhtiqksWj/RmFdzAAduzIIKktg9oVwb4
	2IL/ZZZcnUNr2UvIQFaEl+0rhSXtfY7L8aGR8GmOCvPGq8su+piCo+g6lP3KVLJQ5cEmlFK7yUI
	8JV63i7HBPanYE60iFpEYAeJHkvrkDkm+oIVGy+c66yunC8avjQT0xiYcAJt0jceLkOJnWbotqh
	VrBXTlxPsBUGpv9Zo9cjxqCP0xVdVXvsBREXcHVEVJ9hKRHFNaRc7eFoobeZsxCFuK/PfnsTbfl
	Ot1mdH7F4T2/6UR+AhsQkOG5n+X3bIs6YbbCElRzTrTpjw==
X-Received: by 2002:a05:7300:748e:b0:389:d450:8e4d with SMTP id 5a478bee46e88-38a84d4fec7mr1379765eec.7.1797574810528;
        Thu, 17 Dec 2026 22:20:10 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb30dsm25260699eec.5.2026.12.17.22.20.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:20:10 -0800 (PST)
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
Subject: [PATCH v2 0/2] fixp-arith, power: supply: Fix linear interpolation overflow and VBAT-to-Ri bounds
Date: Fri, 18 Dec 2026 14:20:01 +0800
Message-ID: <20261218062003.2728167-1-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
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

As suggested by Linus Walleij on v1, fix the 32-bit intermediate
product overflow directly in fixp_linear_interpolate() instead of
open-coding 64-bit interpolation in power_supply_vbat2ri(), and audit
all 11 call sites of fixp_linear_interpolate() across the tree:

1. Affected by 32-bit (y1 - y0) * (x - x0) overflow (fixed by patch 1):
   - drivers/power/supply/power_supply_core.c (power_supply_vbat2ri):
     31 intervals across the 12 Samsung SDI VBAT-to-Ri tables exceed
     S32_MAX (up to 2.19e10).
   - drivers/hwmon/ntc_thermistor.c (get_temp_mc):
     14 cold-temperature intervals across four NTC tables (ncpXXwb473,
     ncpXXwl333, ncpXXwf104 and ncpXXwm474) exceed S32_MAX (up to
     6.54e9); binary-search lookup bounds in lookup_comp() are sound.

2. Audited and unaffected by overflow or lookup bounds:
   - drivers/power/supply/power_supply_core.c
     (power_supply_temp2resist_simple, power_supply_ocv2cap_simple):
     products stay within 2.3e6 across all in-tree C and DT tables;
     their descending loop bounds were already fixed in commit
     093d27bb6f2d ("power: supply: core: Fix boundary conditions in
     interpolation").
   - drivers/iio/adc/qcom-vadc-common.c
     (qcom_vadc_map_voltage_temp, qcom_vadc_map_temp_voltage):
     products stay within 7.88e8 across all VADC maps; ascending bounds
     clamp before interpolation.
   - drivers/platform/x86/{acer-wmi.c, hp/hp-wmi.c,
     uniwill/uniwill-acpi.c}:
     fan/PWM scaling products stay within 65025.

Patch 2 then fixes only the remaining table_len - 1 loop bound in
power_supply_vbat2ri() while keeping its fixp_linear_interpolate() call.

Verified across x86_64, i386 and arm64 under QEMU TCG (34,973,472
table points tested across Samsung SDI, NTC, QCOM VADC and fan/PWM
curves with zero mismatches after both patches, zero undefined symbols
on 32-bit i386, and W=1 CONFIG_WERROR=y builds across all 13 translation
units including <linux/fixp-arith.h>). LLM tooling assisted with the
treewide caller range audit, temporary KUnit sweep and patch drafting.

Changes in v2:
- Keep calling fixp_linear_interpolate() in power_supply_vbat2ri() and
  fix the 32-bit product overflow in <linux/fixp-arith.h> instead
  (Linus Walleij).
- Audit all 11 in-tree fixp_linear_interpolate() callers and document
  the second real overflow user in drivers/hwmon/ntc_thermistor.c.
- Split into a 2-patch series: library overflow fix + power_supply_vbat2ri()
  last-interval loop bound fix.

Link to v1: https://lore.kernel.org/r/20261217105111.1325580-1-li.richking@gmail.com

Li Ruijian (2):
  fixp-arith: Avoid overflow in fixp_linear_interpolate()
  power: supply: core: Interpolate the last interval in
    power_supply_vbat2ri()

 drivers/power/supply/power_supply_core.c | 16 ++++++++++------
 include/linux/fixp-arith.h               |  2 +-
 2 files changed, 11 insertions(+), 7 deletions(-)


base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
-- 
2.43.0

