Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796510806;
	b=gd/NXns9JnppRzU67ARsDdqi64GD44IhU+3e8fEaOZwL4KFWF6haG6PTb4IlHIsypitT
	 cdpllkmKUATMkWTyu8UlvqYl3009On/SJuacDt7x6bHqLjhODq7fvxXJUBmWCoqOQn+f1
	 +PFJG5Va2ygHKAegdQXwvN5kKzb1CqJBMKB/HHFUTWMomC0310ZV8X+58Em4hD8tom+GR
	 CXqY8rESxpUMbqzpmDtJVOHPHydYNbiWHdrowwdHKrKn3e6743Jy65mUFmiW+7ba8hy3t
	 lJjOjez+QPrej2TTWuAsieJhGlk2BeuKT7ViksoVZW6yGWwecPWOCno/LrivvnESq5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796510806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i1gCOs5lMJhXPl114HVWDA0Fd2dFhs7R+W28evcNVQQ=;
	b=4OxK3kUbmnLqilHyGqUep+tsJzA/MI3jKlqyBa7k9Pb5q6PsZOjE8RBIrfpmf7oXIRQe
	 bCsxCUb5cu0XqmT7MsBpeIIBSS6ytmkc0j/RWnkmFSipsK09BUNscCRrp10GpP1FzUp4f
	 9IfxSF4e15KXEiUbRDbcmWrWB+YFfj3Mb2x4J/PlokKHT+KctTAHi+op9DN5t8rtQYp6L
	 6kBzcQ6gRC8J8qi61HTZz25L34oczMlwZj6aupzVxsN+4FeyhVZ0E+1k03B32DOK9SVbf
	 jZeCcuVdnuCpWfjrPM2SYO7bcnREsAAe/EDfNSXvfdtAM1Hr1hha9Fkp09YKNHudOjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7LxmJLm;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4078606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 22:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4078606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7LxmJLm
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a358881793so1137237f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 14:46:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796510804; x=1797115604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1gCOs5lMJhXPl114HVWDA0Fd2dFhs7R+W28evcNVQQ=;
        b=x7LxmJLmHjDv4e3mgvYEa/oCfkfUt5BzxRTVayo42wOWBjjp1r8N1Z4kskFQz5t0lD
         rVI1F1wek6Jc2ylhkl6l+oM87yyk36Yss+Pwa7LI8Z2KLytD/1arSMtL7cI7/oAbYYEr
         GXLYEtUjcYClJQ23vKKht0jDVj7FKU0eCyLnrKYKWOSV9h/nOyrKNhxqRAIk3z4uVMHx
         uURH+QUPALGFuAy6LDyP1Ueblme5Rk7gIx1YWj9YvujbQqRtgfj2PL9UBnp67NIAIlFh
         mXBZfp730NJaz5guJk+auQ+/bgnsyAHnVbruDzHrYHLGDlx9F4rNjTojyZr4t8ZIt8i1
         ub2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796510804; x=1797115604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i1gCOs5lMJhXPl114HVWDA0Fd2dFhs7R+W28evcNVQQ=;
        b=srTKtBOHOnsDx5SPiYx748U3ENQbjLel0unp2sSTspEknXeL2Z8K7C3aqwe+f2cnuP
         dQ1Qmj7ymD4vJvRs+YvjPRTIkw7j329UfB3OQia/8TTgu7Rh1kt3BsM8BE+qa6Xf16rF
         cXULGX+vhultH71pYAdOBh8VEv/cc0JOVoqkLwJXc/IW8pjvgbtiNnhhFBCghEKGeSEi
         63kFH5cBL/quXJD8i61rAu25T/KoI+j0qPS7NJDkYe9FNxtHLDUweG64q4rp1HwxnU8O
         K9A2yLyQKp7fkHLMsyfukL2JzB2kqHJOuuIdq/qrHhtc3oQKUUg+cX9abb0kt5G5S9nm
         iSSw==
X-Forwarded-Encrypted: i=1; AL+hErGnDfZWdjLrLVBG6YzimxUkt/LeQmV5vSZ6GQEstMaiHpYxh2H4SwKUuadYHyDSakm61gbpxli/4vVtgJ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJjdF6Rnx1k8OuR77DEJtXz2pHphMTZ7RRCtL0wCg9lPgtHE8y
	of+dv/3P52/8pxq3tht8XCDq8pv0BGBRyGyyoRlspEWx0+kyP9ciPgwehZp3dGeQoGA=
X-Gm-Gg: AZFdTZet45AQkLtmjq7ct82WnL+Q8rVlI+qtPGZFRGdWyutk+8RoxFtX0WysaSsqX4g
	zPz+SwL734a+r9g/xjGgx+3Z4gWqsOlmjMLteZD6PvgP0Gl1B3uAvbUdB/cG/MUsUrLnrz6PmZm
	9c0/GFwj18+lnQidJUVMGvMi54POtc8Cb+n3wELA1CUTfLKWDM5nPv/KwYlGrm6aLBgp0DwIFiW
	N9CpMNhUBEWL8PrNduYvcTPQvPfgz0+6q4rbPGO/An8o75CCvjG9RApwL/1uQ3G3Sd8HAUaDxkB
	UdDwhArpXSblDvumO9zuiVRIF7EbmOXToztbM05apArajDwwF/Lkep2SmVifDZvphVtAWmbw1Vd
	R1djm9jjWwYdWWFOX00AGCksMXa7SMcUnuEOw8gCxav+5L0+272HN0ZQdAAkalNuQZe6J6gLhkb
	r+cJf3zQnlyB4EWfNeK2PQt3nXsjzoIMcp5hL5Pwqb1lNRUz5ZoHbyzvwGtznr0PtRmBs1xXj3h
	vqUWmkOxLSIe286A1qWfRBi8oZNkCeCiM0bSBJJsqjcP6ri3thwRaCSSw/Fbwc2L1iuoTcrX9iQ
	RKCeSGhV91TLg08wBJG024iMYJ6Kmo0lz+tCg1jwS5rTPvVLqrkm
X-Received: by 2002:a5d:64c6:0:b0:4d5:a2ed:6764 with SMTP id ffacd0b85a97d-4d5a2ed6850mr4393121f8f.46.1796510804307;
        Sat, 05 Dec 2026 14:46:44 -0800 (PST)
Received: from vivobook-s16.fritz.box ([2a02:908:e843:d680:368a:524:e2d9:f797])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ab8sm13345587f8f.20.2026.12.05.14.46.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:46:43 -0800 (PST)
From: "Ingo A. Kubbilun" <ingo.kubbilun@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Ingo A. Kubbilun" <ingo.kubbilun@gmail.com>
Subject: [PATCH v3 1/2] arm64: dts: qcom: hamoa: add labels to the CPU thermal zones
Date: Sat,  5 Dec 2026 23:45:53 +0100
Message-ID: <20261205224621.950012-2-ingo.kubbilun@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205224621.950012-1-ingo.kubbilun@gmail.com>
References: <20261205224621.950012-1-ingo.kubbilun@gmail.com>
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

Board device trees that add trip points or cooling maps to the CPU
thermal zones currently have to reference them by path. Add labels so
they can be referenced directly.

An AI coding assistant (Anthropic Claude) drafted this change; I
reviewed it and checked that all qcom DTBs still build.

Signed-off-by: Ingo A. Kubbilun <ingo.kubbilun@gmail.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 40 ++++++++++++++---------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index 443c1a5c212d..cc7a89a5afaf 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -9155,7 +9155,7 @@ aoss0-critical {
 			};
 		};
 
-		cpu0-0-top-thermal {
+		cpu0_0_top_thermal: cpu0-0-top-thermal {
 			thermal-sensors = <&tsens0 1>;
 
 			trips {
@@ -9167,7 +9167,7 @@ cpu-critical {
 			};
 		};
 
-		cpu0-0-btm-thermal {
+		cpu0_0_btm_thermal: cpu0-0-btm-thermal {
 			thermal-sensors = <&tsens0 2>;
 
 			trips {
@@ -9179,7 +9179,7 @@ cpu-critical {
 			};
 		};
 
-		cpu0-1-top-thermal {
+		cpu0_1_top_thermal: cpu0-1-top-thermal {
 			thermal-sensors = <&tsens0 3>;
 
 			trips {
@@ -9191,7 +9191,7 @@ cpu-critical {
 			};
 		};
 
-		cpu0-1-btm-thermal {
+		cpu0_1_btm_thermal: cpu0-1-btm-thermal {
 			thermal-sensors = <&tsens0 4>;
 
 			trips {
@@ -9203,7 +9203,7 @@ cpu-critical {
 			};
 		};
 
-		cpu0-2-top-thermal {
+		cpu0_2_top_thermal: cpu0-2-top-thermal {
 			thermal-sensors = <&tsens0 5>;
 
 			trips {
@@ -9215,7 +9215,7 @@ cpu-critical {
 			};
 		};
 
-		cpu0-2-btm-thermal {
+		cpu0_2_btm_thermal: cpu0-2-btm-thermal {
 			thermal-sensors = <&tsens0 6>;
 
 			trips {
@@ -9227,7 +9227,7 @@ cpu-critical {
 			};
 		};
 
-		cpu0-3-top-thermal {
+		cpu0_3_top_thermal: cpu0-3-top-thermal {
 			thermal-sensors = <&tsens0 7>;
 
 			trips {
@@ -9239,7 +9239,7 @@ cpu-critical {
 			};
 		};
 
-		cpu0-3-btm-thermal {
+		cpu0_3_btm_thermal: cpu0-3-btm-thermal {
 			thermal-sensors = <&tsens0 8>;
 
 			trips {
@@ -9251,7 +9251,7 @@ cpu-critical {
 			};
 		};
 
-		cpuss0-top-thermal {
+		cpuss0_top_thermal: cpuss0-top-thermal {
 			thermal-sensors = <&tsens0 9>;
 
 			trips {
@@ -9263,7 +9263,7 @@ cpuss2-critical {
 			};
 		};
 
-		cpuss0-btm-thermal {
+		cpuss0_btm_thermal: cpuss0-btm-thermal {
 			thermal-sensors = <&tsens0 10>;
 
 			trips {
@@ -9329,7 +9329,7 @@ aoss0-critical {
 			};
 		};
 
-		cpu1-0-top-thermal {
+		cpu1_0_top_thermal: cpu1-0-top-thermal {
 			thermal-sensors = <&tsens1 1>;
 
 			trips {
@@ -9341,7 +9341,7 @@ cpu-critical {
 			};
 		};
 
-		cpu1-0-btm-thermal {
+		cpu1_0_btm_thermal: cpu1-0-btm-thermal {
 			thermal-sensors = <&tsens1 2>;
 
 			trips {
@@ -9353,7 +9353,7 @@ cpu-critical {
 			};
 		};
 
-		cpu1-1-top-thermal {
+		cpu1_1_top_thermal: cpu1-1-top-thermal {
 			thermal-sensors = <&tsens1 3>;
 
 			trips {
@@ -9365,7 +9365,7 @@ cpu-critical {
 			};
 		};
 
-		cpu1-1-btm-thermal {
+		cpu1_1_btm_thermal: cpu1-1-btm-thermal {
 			thermal-sensors = <&tsens1 4>;
 
 			trips {
@@ -9377,7 +9377,7 @@ cpu-critical {
 			};
 		};
 
-		cpu1-2-top-thermal {
+		cpu1_2_top_thermal: cpu1-2-top-thermal {
 			thermal-sensors = <&tsens1 5>;
 
 			trips {
@@ -9389,7 +9389,7 @@ cpu-critical {
 			};
 		};
 
-		cpu1-2-btm-thermal {
+		cpu1_2_btm_thermal: cpu1-2-btm-thermal {
 			thermal-sensors = <&tsens1 6>;
 
 			trips {
@@ -9401,7 +9401,7 @@ cpu-critical {
 			};
 		};
 
-		cpu1-3-top-thermal {
+		cpu1_3_top_thermal: cpu1-3-top-thermal {
 			thermal-sensors = <&tsens1 7>;
 
 			trips {
@@ -9413,7 +9413,7 @@ cpu-critical {
 			};
 		};
 
-		cpu1-3-btm-thermal {
+		cpu1_3_btm_thermal: cpu1-3-btm-thermal {
 			thermal-sensors = <&tsens1 8>;
 
 			trips {
@@ -9425,7 +9425,7 @@ cpu-critical {
 			};
 		};
 
-		cpuss1-top-thermal {
+		cpuss1_top_thermal: cpuss1-top-thermal {
 			thermal-sensors = <&tsens1 9>;
 
 			trips {
@@ -9437,7 +9437,7 @@ cpuss2-critical {
 			};
 		};
 
-		cpuss1-btm-thermal {
+		cpuss1_btm_thermal: cpuss1-btm-thermal {
 			thermal-sensors = <&tsens1 10>;
 
 			trips {
-- 
2.47.3

