Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264900;
	b=XAJXbDBG5Dz4pYa6cqC6ZNsgIrsRox6gc+OMoDMVtRhiKCrN0ZHBlAcgheliOCErctFE
	 dMzetWEn04MeLyWWFtCBVYunOYhbjhJY7lDjUHLnpLqBjQgmHEJMnn6ns8ZpxaFKCLvRH
	 l91dQ9Ck2huiYP9ubqW7rN/9GpsB0pBwL4+n9O4aN0h71LUhZTMjXtWBF5jlXlP1O4uuZ
	 CmW/biOWucb2ZaOYKbNIxySvyCxfI/qPYYZqmojtpXUth8ZssoYGHDe5WpAAOo7OJqNgh
	 lka6X0xgtS4phT7lMSktPVjF9rSq+nlNBc2xnhysNisMMwf5bV7Q1GJjWWhEmoe/hKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=2iePVs7W/UFbek5YzPTPzW18MzlfAS9mI0C1QZEPF1A=;
	b=LvNx+miB/sk7dWtaion1WjeRDrFeINZzilwQYn4O87jU9BTRlM5lrK/8/+UGxGEYGmpS
	 5NEqe3qHF3NvvivcWxS4ylvJpLeKYdO1fFwItT9MDpaTksB+z0TxgYO/mJhN+JQxF2efg
	 V1hb2CzzyVS3+ycrG0sK/5KH8s1ZS4HuBTdKR9SNgiBM9oNE0SJjGEO750EpAfApquHny
	 7g+ezC+ad4ZrQXVbM+ZqFs3+MGVrhbPn8O+4zFURoPgns4trNT3TOv6zvQU+EP09wOCJc
	 KZw9kqHv2esE6qnSIiMNont2fi52fRdM++FW/gXJkXUEBRY2T+eAMoJ1gMxSxPyEDTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aeHspYaX;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB6EA606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB6EA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aeHspYaX
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so3888723a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797264898; x=1797869698; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2iePVs7W/UFbek5YzPTPzW18MzlfAS9mI0C1QZEPF1A=;
        b=aeHspYaXXiYNL3OFG6YjtVgNGwpIQjFH1uSad5Ltejg21QV3EbM2xR7AyE8/JZN5vh
         22b4YqkbCN3tdkiZmK3ShoUV9on+YM0m2f0TBTx80u9llcb4ERBTTmIlcjKEtYo5mnTU
         rHiE4sapzDbiJUH7iaTjrf/KbZFy1vF6vNOzDg8ATYLM9aWrWHgi38mCtK/FPpmESlKx
         Y9E++Y+9U8COwKgpLnq3mkyKh+3BR26Uszoo7z75oxV5Fw7EUIgfvFJ0YDED1hnzokQx
         oRt2hQr/xXEkyf9JjE96yG30S1SHp4qyvXX4sTsxOAcBzUQ5SQF9K8Zxy1wngc/pwwbb
         v73A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264898; x=1797869698;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2iePVs7W/UFbek5YzPTPzW18MzlfAS9mI0C1QZEPF1A=;
        b=GuefCTKRSMh4jdcorzHLzofuRLU5iQDSooMrl50lB1xIZNgldGz+AKfXSLYKEhckay
         WKeWUgZ6nY10Hqwf+dMXAlLyYmc26jlx8D1A8wFrfEfeyQQ2OBmZoEwuECXbHqklnd9p
         i3fSe0tyPVl949ENEMGEYJ7RDK9WPk5LyRBnku5UMa9IEvLkO3SoSqJ5FBqjdV0lM3/x
         C3PXkaimyQev+/OUpkPMI5PaiusxjvSOm9nLmY1nxkax/AnUR5DoCs823yyPKAfItyOJ
         dk0MgaivncoyD8wg5cjIuRZGzAlHGmWi6JWnfLoaVXqbRIgK7oCHfiuHvqCzYe+h9vlZ
         bbhw==
X-Forwarded-Encrypted: i=1; AL+hErHZgGux5oyhOFzpnW/1QwT3z+5JNttLaG/f0XezbisxNIZBlyzeod7KHKD1f1LqldV+KOlv30BcUI9vsz4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IA6xPT24//IewK+C1nivKjHu8zv4bB13ngOUUdkA6OKLqiZFQ
	rCutgn6uItPJDplEplgtmfmdl1qaITFY4NQufHrEGEkb4of/H/YoliZC/oupDeJNJhk=
X-Gm-Gg: AZFdTZd3BYlra+FpsXzlKC20+oPafJRBTGkz1Aoaxp1+q/OyyKBkZHb0KbcjKgVSrA1
	zkZeMR+0v+5tlcqUut/L4iV+daBR3ti5IAIcStWEvcq9nIBu+/pzdBdkcpHeYVFj+eSTu1hcyuc
	CZBDXEuYSIrcbfH+RZDbIvvJKt6H/gY9RcS1l1JnpYhReM6LTbUd8sNwYPuSptMKeVfp0GZETi2
	d0a2T0TagfYE9MBuR90YCe37lZ7IsVvtpZWln8WkLA+Q62rOxJVVxpRlustmLvF68xZMW4pq3Ft
	Iu0EHqFlTeXGWDwn7DUjuhGsmIu6gG6Q71Sa2iEWnEdIuW/pND02D5/JIcGe7yOlqUpleZqcJOm
	yKurnVpuAJTUSo1VGgxiwdgupzu2WKHorzd59dwZ/YGG4ZprGMx93X6lWbyw8Ou7D+dvMbHcFQJ
	bkTFcDGqAD3lK/RPjxYyrapRP5sVpIX3BHKzTunKaUBHzL1Ro+E/g/KKlX02t9kGL7LQ8yMY5z0
	f5vMXBHJZLwxV2RPfhsAc2KK92YdJRylkxSuXyfJiNESVkbu3hsQtwmmiLt6Maj+jqskN0WkJSy
	JcX8L9LcRLj3p4eMyejXBadU57JwSbC3/D7FDQeRSdWbuCnGc9QQn29GzdjKSS71CSrn4Yrm6ig
	8LdIuWJJSM2MunUmCyg==
X-Received: by 2002:a17:907:3d89:b0:c55:5609:405d with SMTP id a640c23a62f3a-c55f3bede6emr418913366b.40.1797264898163;
        Mon, 14 Dec 2026 08:14:58 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56016814absm197006866b.7.2026.12.14.08.14.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:14:57 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 14 Dec 2026 16:14:56 +0000
Subject: [PATCH] thermal: gov_step_wise: avoid cur_state underflow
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261214-b4-thermal-step-wise-underflow-v1-1-c2b546bb29bc@linaro.org>
X-B4-Tracking: v=1; b=H4sIAAAWIGsC/0WNSw7CIBQAr9KwlgQoYJ9XMS74PCxJfwK1Jk3vL
 urC5cxiZicZU8RMLs1OEj5jjvNUgZ8a4noz3ZFGX5kIJjQXDKiVtPSYRjPQXHChW8xI18ljCsO
 8UYXibDsvHQdGamRJGOLrO7jefpzwsdZP+UtrasPN4xjL5wWKaVBgfWdbDkKjAI8g0Ur0xgcZg
 rBcq5Ycxxtk+j5GwAAAAA==
X-Change-ID: 20261209-b4-thermal-step-wise-underflow-5e27b8d4c190
To: "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

When a thermal zone is at or above a trip threshold with a cooling
device still at state 0 (throttle == true, cur_state == 0), reducing
the cooling level on THERMAL_TREND_DROPPING jumps the cooling device
straight to instance->upper (maximum throttling).

cur_state is an unsigned long, so evaluating cur_state - 1 in
get_target_state() when cur_state == 0 underflows to ULONG_MAX, which
clamp(..., min(instance->lower + 1, instance->upper), instance->upper)
then clamps to instance->upper instead of the lower bound.

An already-initialized thermal instance can reach the
THERMAL_TREND_DROPPING branch with cur_state == 0 when a trip is entered
on THERMAL_TREND_STABLE (leaving instance->target inactive) and a later
update reports THERMAL_TREND_DROPPING while the zone temperature stays
at or above the trip's hysteresis threshold, or when a trip threshold is
lowered while the zone is cooling.

Only decrement cur_state when it is non-zero before passing it to
clamp().

Fixes: 2e82368359f6 ("thermal: gov_step_wise: Allow cooling level to be reduced earlier")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Seen on Pixel 6 with a .get_trend() callback that reports
THERMAL_TREND_STABLE at the trip temperature: with all eight cores
loaded for 60 s and 250 ms polling, the cooling device of the mid
cluster spent about 11 s and 14 s of two runs at its highest state
(400 MHz).

Based on next-20261208.
---
 drivers/thermal/gov_step_wise.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/thermal/gov_step_wise.c b/drivers/thermal/gov_step_wise.c
index 4fa4377f0d42..8723a2724188 100644
--- a/drivers/thermal/gov_step_wise.c
+++ b/drivers/thermal/gov_step_wise.c
@@ -60,10 +60,14 @@ static unsigned long get_target_state(struct thermal_instance *instance,
 		 * the given thermal instance to pull the temperature further
 		 * down.
 		 */
-		if (trend == THERMAL_TREND_DROPPING)
-			return clamp(cur_state - 1,
+		if (trend == THERMAL_TREND_DROPPING) {
+			if (cur_state)
+				cur_state--;
+
+			return clamp(cur_state,
 				     min(instance->lower + 1, instance->upper),
 				     instance->upper);
+		}
 	} else if (trend == THERMAL_TREND_DROPPING) {
 		/*
 		 * If 'throttle' is false, no mitigation is necessary and

---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261209-b4-thermal-step-wise-underflow-5e27b8d4c190

Best regards,
-- 
André Draszik <andre.draszik@linaro.org>

