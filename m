Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574826;
	b=iwtlz2pkUmHU5GHxgrtNBAjstXOljKeQc3Mg2mDB7z+UlKnrMhWcLMz+adFREozSy8RP
	 P91XlfAk4oQAqGYvydNiM88XfNfA5kdROp9amFCu8r/gENCO8zNlfr0iiHpGjTbtpRHxj
	 eLaiewg6m3zr4fsVYUfyoQVe51qqZ8pym8/QUpFCmhaSaSSp1Ev79AF8wbP5gg/S90TCX
	 HLVW/K+iXztbPsGEvFxX2tavEuxQBH0UQQOXsLiTJrO+ONriio/4CK5QbxEeNUnR8YIFi
	 dV0F8LAqopFfe+VlOJFrvGqsxgPYQ7nFJAH1+AuPSzGGdS6jRPyCPfxQ6r/Wu2AA3mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GH0pcIWMtoDUqpAStSHjEzlbJmrppmpYQ6L9WFf0AmI=;
	b=3hQhJn7ENFHxajz3Yg/QDXAzQhFh23UPZuXftFeEFjbVPxbTE2AZqOfL20tTNXIO1vPh
	 5wQc5ivz4TTZAg7NVUUKVwT64ksPEO0gm7E5SSUoS36kMEHiyFQ8Oqm7YxXsp09zUFv/U
	 BBZ3F+O/+8JDbT2M3d7bh5YBUkXKT8MxS8MY3vxFFm/Ypj7VIXjwQBwPaxTFtOhHxPBrP
	 L+9VetfNsgtHTKQvC0jXZMOeeKQ7wxhzqAG02va89vBOyHn7Tm7A8VxY8W0npd2uB/Twv
	 6gDdx1XGWLzmh1JLlMWijsvK8TBITPJ9MMt98unAK3OO3+5pH+KgNZWqZw548OdGPcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KIlPoec4;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B602606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B602606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KIlPoec4
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-389a8a5cb5bso227762eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:20:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797574825; x=1798179625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GH0pcIWMtoDUqpAStSHjEzlbJmrppmpYQ6L9WFf0AmI=;
        b=KIlPoec40TkQoIdXfPZpgFbR0JaWJyOpmjUGAnd+fkj+x/VAoqIw7GB5JerKYd+lgk
         slIj5H14tzmbRt4t42MX8tanbOUVsXbZIYZpXAEim1ag9ppr+EFhxe3XDa817DKlbOmJ
         y2zs09Bea4/iNckn0msj0u8wtONIhqvaSfLkILzbEZk4aW7L0WMv5Aa/AamXAR1/F8nV
         yfB6u1AIOFI8eLueuVScfWxA2bY1pRV4o1I5kn5nT8YQAQKa+MdveyspD6ADx6521RQe
         QfmaKzBSkeQSJfztSCtFoWUJih5Yk755v9GivRmOtVIIMCwaR7wrN87+kYk5g1uohMYV
         0CZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574825; x=1798179625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GH0pcIWMtoDUqpAStSHjEzlbJmrppmpYQ6L9WFf0AmI=;
        b=GazdfoBO0AvTV49EKvIdUuyN7FDTJzvwThbq1v8KuG8Dsh00kBu6Epsf/eho5wkVOX
         /BzttgIh+hcxSus00NbatgJAI+Lr45uFvXSB8mR0d88WRh1n3Dq5oRpuPctgoq4z/9qt
         5P3zQPpsMFytbixFiP4Hqe+ByBqUotp7Rs3Ce2uGcyFSe9xGdU96BkULopmoveJRRzHl
         bnT/xfh1zIagJhfFuTzqn3QbLlOAdveBpEMzmj4C7W0fkZtKr2oEr2NdjDaJED2p/XQq
         HvsV5KKkQstHFymXIWOScDJ880OoA9sp2YUHC+S4cHEWgEkXbQYjQd5kOkKQPcgQuQtS
         1KWw==
X-Forwarded-Encrypted: i=1; AL+hErFTejZfFIFZEaz+oiiKbglpN4sqyyWRfiO1iBWNWgVFPZue+O26E6mhMF1luwi1WaO4pzqk0WQdDj5kmdY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBbQIc29BmKVWyBENrjyGWQAMGouYVCBft9yO4w416IVgM34Z1
	lM7xzPmTtyqBRlWzQXX/t3/JR/hKYew9yH4cgLpDHdSctkzxMxYZQ7J1
X-Gm-Gg: AZFdTZdVhhYd9eWzUwI/rFE5M6SHjGcbivUMPtrOMTQf8OT/ZWDyRo5md9mNO7+ZyWp
	IZtNT93heqepwP7A47gNpKrAkUlhUi4KFF6PPEyQW2EuKA4BxC6npkkQyOlTqcO205GKtTHWcCi
	qpXnXnlQXhV+Wl3hq4+j4vfTh6SMCNOwlGRp+Fekmm9Op9tCHo8lLQ09FkgIVIbZUx938dPKAGW
	F8vxP6njmS5qoB9sVGfsGJlCwg9wS6AEHxKHD1e5Hkqs2OR7gZ2pbIXjkg9aKyK0tk86gG8PCeX
	sIaFi4/s+P3Sl2IAS1470c5LK0S/aE4PNB3Ve0kOQzTsJIJdpFIL2dx0AtI5blw0hhbIadqCBud
	YpEYV22KJAk3TqG2cJoSnmSQe2WL6IQSQ91wEOpu/M/V5Y6K8XLkUYqDy/6aeogsDmtoLnNZFv6
	QyErGHrI4zjq+qMADQzIB2dbMj6KWYd7qjZX/PJ1XbEHj5pscPETRnAKmu386P8Gr5H1nUbHJN7
	+VCi8TER7aJLoRD5SzsrRapFCTpdf4qOMgzAmLKRbuntFelAWpPMjzF5e0phKcYhxGKHSZWA7zn
	KNotH24g2QiqVgLhPNVRrEJCDXHxNyZA6q+6uVuzcLDMqw==
X-Received: by 2002:a05:693c:69d5:b0:384:6487:b155 with SMTP id 5a478bee46e88-38a726ab2fdmr4251731eec.29.1797574825346;
        Thu, 17 Dec 2026 22:20:25 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb30dsm25260699eec.5.2026.12.17.22.20.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:20:25 -0800 (PST)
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
Subject: [PATCH v2 1/2] fixp-arith: Avoid overflow in fixp_linear_interpolate()
Date: Fri, 18 Dec 2026 14:20:02 +0800
Message-ID: <20261218062003.2728167-2-li.richking@gmail.com>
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

In fixp_linear_interpolate(), (y1 - y0) * (x - x0) is evaluated in
32-bit int before dividing by (x1 - x0). Callers passing microvolts,
microohms, ohms or millicentigrades can overflow int even when all
endpoints and the interpolated result fit well within 32 bits:

- drivers/power/supply/power_supply_core.c: power_supply_vbat2ri()
  overflows across 31 intervals in the 12 Samsung SDI battery resistance
  tables (up to 2.19e10). At 3.775 V on the EB535151VU discharge table,
  100000 * 25000 wraps and returns 169101 uOhm between endpoints of
  205000 and 305000 uOhm.
- drivers/hwmon/ntc_thermistor.c: get_temp_mc() overflows across 14
  cold-temperature intervals in four NTC tables (ncpXXwb473, ncpXXwl333,
  ncpXXwf104 and ncpXXwm474, up to 6.54e9). At 1715500 Ohm on
  ncpXXwb473, (-35000 - -40000) * (1715500 - 2228000) wraps and returns
  -36253 mC instead of -39677 mC.

Widen the product to s64 and divide with div_s64(), which is already
included via <linux/math64.h> and used by fixp_sin32_rad() in the same
header.

LLM tooling assisted with the treewide caller range audit, KUnit test
sweep and patch drafting.

Suggested-by: Linus Walleij <linusw@kernel.org>
Fixes: 8d502ef682fd ("fixp-arith: add a linear interpolation function")
Cc: stable@vger.kernel.org
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Changes in v2:
- New patch fixing the 32-bit product overflow in <linux/fixp-arith.h>
  as requested by Linus Walleij, also fixing cold-range overflow in
  drivers/hwmon/ntc_thermistor.c.
- Link to v1: https://lore.kernel.org/r/20261217105111.1325580-1-li.richking@gmail.com

 include/linux/fixp-arith.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/fixp-arith.h b/include/linux/fixp-arith.h
index 4d4f4a7d4749..abb46b6da424 100644
--- a/include/linux/fixp-arith.h
+++ b/include/linux/fixp-arith.h
@@ -158,7 +158,7 @@ static inline int fixp_linear_interpolate(int x0, int y0, int x1, int y1, int x)
 	if (x1 == x0 || x == x1)
 		return y1;
 
-	return y0 + ((y1 - y0) * (x - x0) / (x1 - x0));
+	return y0 + div_s64((s64)(y1 - y0) * (x - x0), x1 - x0);
 }
 
 #endif
-- 
2.43.0

