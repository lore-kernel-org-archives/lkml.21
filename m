Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623368;
	b=ejNAeCw2NOvKiUq/wEGkSd+H1LhCGncw1B3jVjTecHgH74BAlon4lSR5OwoJe2asl5eI
	 wGkbtKmAQ57In/TDnMlLX1hwFnFrgXUFJhrELBOVNfcAext8kz/wed+Lw0kGAoRFYPVcj
	 zYx5HhvCENCp7v0Xpca0uSTYgNZ5Hba7jaEIHoHz7ObpaC31gzpj/aubVicl0abOaV4C8
	 J+57b04nXtWwj1X5TxRYlwK52J3Y+UiLwsTDlZ98C6unyEu84/k7oZYOwuQyyxakSj6y0
	 ZmmoBhoAAKm1eRIhhzMgSnkvWacZlGufrooqZfpaYexGPqM2HvXp5jk5WO4k3LZ1vjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=swwTy2S9zexZNVfNqQpLJIi8e08WXcGvD0JSNLQjeRE=;
	b=Fzw243D0fOUa8OC6fKLiRWzxpJEO/8hB9pX1oqCcFb/ISoNLEZgm+NIxJFnTJzqOXX3j
	 Nt27ymwagpWg5B0NJVbc2l3wLTwNfEmXX/Kxq2lWgS2uJ2OmWSX+fO1Yog6h0SUgLczQe
	 MWbIwgsVbLJF0OUy80V2vkiJQyLZwxjxCd22/aPf1GANk5q4lK/4V4J7+8ujVdkZXVCtP
	 ys/cXAysu2lJVtPuUvKZHofMP76/d0veHjqDcslY+hgGNVtEAXGt07MvWEgEjdJEL661X
	 dHifEHHYdRoutJZAdXJJ1xY77edq3xe+qinnbUESy4q+j2BaSHLoNa1En++zZv14tBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uXlZ070f;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 313E9606A33C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 313E9606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uXlZ070f
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso9007015e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797623366; x=1798228166; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=swwTy2S9zexZNVfNqQpLJIi8e08WXcGvD0JSNLQjeRE=;
        b=uXlZ070fxmCGKTtwaSKdJXORqlws9I4sRhPVuXEK+x4RwxuRbEQGoF917vcfqPzTMr
         bB+DJHaTxXlUmuPuj3hJflszIpAtrv6G0yfqxjwacyRfWcb98OMJhIRbYYVQsC17GYUH
         yycuVydLyY2KdkiqWUeYfIG5I+D/qJJ9m7ptriSsu3XALgC35zfu6hPALN15szHoNR94
         tfiGAMA7MxdSKWh7yX9Mcnkku8G+MUjGq7K9F9Eyi7acq9A8Qk+uHhDO9FSOYzXfdsZ9
         sX9E2fD/GYzSZTrTzOeZiSgbfdGU40p6YIZtshW6eZnOIGVvrjO+nSy6zEDEtuS6mzBs
         IKOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623366; x=1798228166;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=swwTy2S9zexZNVfNqQpLJIi8e08WXcGvD0JSNLQjeRE=;
        b=IXBgsYd0/Kzc/ZLY5PeexVxgTKO5os/Z9R4NiaKgS5+09xjGJFZR2Uo8lT3U2GE49B
         tuH6H1ZcAkFXasesSGexeTPWKi1STQq+SM0MmSLRKViWc7IWo+TFiERmlnqAT4fE5QEd
         nemXZHIe2KLvR9fySuPgZLyZ9odqxh3CaLOMCzhFfyn0AfJgcSDSa0pxp1U9cqIPaNf9
         fkE7FkO+JkRnoaQ35h5GkqKJPLRJzPtnyuaDGfUn5Ps4w9M48C2E5+boXfptIrg4heF/
         OdbVUWqmMcsE+R0tGRwR7nyU8zBHdnY8QgrWLIj1MUe6LjSuaMNKfOhWSM001QBT7Eq4
         t8PA==
X-Forwarded-Encrypted: i=1; AL+hErGoYCd8kRJtkoivJW6Fm4zn5MApmDea98Qn7WetNy71JwyMnpTzw/dM938890EhugdB04QWEh/v4rDrRK4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJZ9YbXpkuAIfeBvAVcTGQLbTeU7W5cV7MSxeNRVB9PuAUnJ3h
	72vVwLK1/Re1Mzd1VLzx2d3liyL8sXSX+Gxm4JVJPLVAlNj8EBYoZmngLwBDdMvJ
X-Gm-Gg: AZFdTZe9+WgnIeW9tn71NL5xLPzoa2WFK3NXbMmNkjdjfPyberJdeVoGWt6m0VaS7FZ
	/1bJQwPELZedN6lHkUbSxlCn7w+8pqnjhatzb6ZPGTJDk+fM6UQAc5k9XKMqMKWJ4Vz7+uYzU5Y
	pIyWSUbALLNRP3k25F6SRhMLzYTnCVUZB1NmcO0jpL1v++duBAvyyFrQq9htrjdMGVjfcAqQ/PT
	Pfg/PFL7MCr7z4dBDaL1/ENsHNvO1jMpbyotieq6RBvb8fZYYw5dDJOKaQFQSzhnZ4xeT5rHkDH
	uMJZr7xqFtDZS98RmJgKaFPZ/eNxvgHlsg7+CJ4Qol5C3tSlpXK2HOdFD4DzYucdtgnu9oKUHbi
	V/LurZNPYukZQzK0seaHjrqZl9fZdlFW9wAlCMEiImsENpPMkNMscDfZDXoWuGu2AsHa96yb5Hv
	9dBPq061qQzobbCX7AiQl78Y4ibnQEkFgIBQBuvVIts2lvI1KfM5qt9Z/bAp3uJK6mJJ4q4h/MR
	F37La0EHf1lL4Bn3uMZIURdal4bYAFWJu5tpzSmfsgUhcW7IUdcXwlKK2vH3tOXX383LwuTiKIV
	q7M9fxEyjjshJYSiUmRF/NzN6Pn+V2qE/V7y/g5sIf6rgYMVc1OjENWiTcKUB2Obq3UARXIK
X-Received: by 2002:a05:600c:45c3:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bdaddcd571mr21678215e9.2.1797623366312;
        Fri, 18 Dec 2026 11:49:26 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm17418485e9.0.2026.12.18.11.49.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:49:25 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Lukas Schmid <lukas.schmid@netcube.li>,
	Michal Piekos <michal.piekos@mmpsystems.pl>,
	Alex Studer <alex@studer.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH] ARM: dts: allwinner: t113s: Add CPU OPP table
Date: Fri, 18 Dec 2026 20:49:23 +0100
Message-ID: <20261218194924.2943690-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The T113-S3 dtsi has CPU cooling maps but no OPP table. So cpufreq
does not run, and the thermal zone has nothing to throttle.

Add an OPP table from 480 MHz to 1104 MHz.

The table stops at 1104 MHz:

- The datasheet gives no maximum CPU frequency.
- U-Boot already runs the CPU at 1008 MHz on all T113 boards.
- 1104 MHz is the highest frequency tested: 1 hour of load on
  both cores at a fixed 0.9 V, with no errors.
- 1200 MHz is not stable at 0.9 V: the same test gives data
  errors.

VDD-CORE also supplies the rest of the SoC. The datasheet gives
0.85 V to 0.99 V for it, 0.95 V typical. Boards in mainline use a
fixed 0.88 V or 0.9 V regulator. So each OPP asks for the typical
0.95 V, but accepts the whole datasheet range. Only the 1104 MHz OPP
needs at least 0.9 V, the lowest voltage tested at that frequency.

Tested on a T113-S3 board only.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi | 37 ++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi b/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi
index 3ca0897353bec..766c1b4557dd9 100644
--- a/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi
+++ b/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi
@@ -21,6 +21,7 @@ cpu0: cpu@0 {
 			reg = <0>;
 			clocks = <&ccu CLK_CPUX>;
 			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
 			#cooling-cells = <2>;
 		};
 
@@ -30,10 +31,46 @@ cpu1: cpu@1 {
 			reg = <1>;
 			clocks = <&ccu CLK_CPUX>;
 			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
 			#cooling-cells = <2>;
 		};
 	};
 
+	cpu_opp_table: opp-table-cpu {
+		compatible = "operating-points-v2";
+		opp-shared;
+
+		opp-480000000 {
+			opp-hz = /bits/ 64 <480000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-720000000 {
+			opp-hz = /bits/ 64 <720000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-912000000 {
+			opp-hz = /bits/ 64 <912000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-1008000000 {
+			opp-hz = /bits/ 64 <1008000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-1104000000 {
+			opp-hz = /bits/ 64 <1104000000>;
+			opp-microvolt = <950000 900000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+	};
+
 	gic: interrupt-controller@1c81000 {
 		compatible = "arm,gic-400";
 		reg = <0x03021000 0x1000>,
-- 
2.53.0

