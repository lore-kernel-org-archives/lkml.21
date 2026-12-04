Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394234;
	b=GyUKhsSEd2/Ry1X6wfoUFK873o1vK6qsZZtxz8W2pgwUnYoANAMPOXcph6AJ2k8hst/h
	 tA83N1b4TCTcJe7gAaM8XaQt35CJkXlFPPJ/eyWd+YBtHkUJn0g6Ukq5ijtcRBO/yOTri
	 /WYb2xB2KIEM4SE0XYRYTw4lPcBEP8woTIwG3SGgjTk0Wl/C3yDkR69bTFNta7fCrlnXy
	 i/tASq3Xcyve4QZtax5lfsnKVSZ8inBuHlZCTLpfNJMI20LZHqL2bnldRB2tGwDFyJNEE
	 FQzmo/g2mNpfFhsbPRHzE/IeW8oXI8/bvt/BwvGydBTQjFvWTUpjEghdpuTIHggtnfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nMOJcKLUKky1KDIdYtngVidC9sndviFHJapv0VKW38I=;
	b=MO0ZV88wLu+10ICBAcpKo16Hm1BCLWfQfd3I6XD6/Nw+/XL4Hs3gWXDLMBT3d3K5lT1g
	 wShnCMIDU4XdYBm25r+Eqz6J5YP88cs064M+n/UDEGdrI61+G1V0FTLFMeyB8eZit6ttv
	 SKnGJFFGbOABorz7TKHSVHEJjff+/6pBEC25ckonRPQOZssncWPbgNh/RibtgwncM1nit
	 Q7TPYX9AxjSsHKJJ12fyqQfvmGzL7WnCUO7pv+SFYee5u3wDHw30mcmYBEZWFtO/2hTPj
	 jemfNDz+mHL/mUcmz1URThzEv/FG34d4KTUHKesJgPPw7tZ1oi80oh7M24os0YmRjLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HuJFO3qU;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5767D606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 14:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5767D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HuJFO3qU
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8b2382bf051so532793b3a.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 06:23:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796394233; x=1796999033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nMOJcKLUKky1KDIdYtngVidC9sndviFHJapv0VKW38I=;
        b=HuJFO3qUP+Nu8rwzospMJlmeyLq4jlJDGTzJX41oe84uoF/3JoMBiif7YwqvgWu6f9
         rGzGWxwju2Nixi3RR8q+xYS0Lc0FPHpeQEzEzAjoCjAkPJtRq4LI8mJvhsTZ5at6xLsw
         oqBpdhA0vrAr/FMVmaDiVXFiuLYlbBpNsivt6XzEYlbWlN0CVSgClvmkDG8P7Vcbd6Cd
         ZPX0TMYTy6evy3ltV4C4Gbcc1Hrmt48p2mpE3PDQaHmerngnDzUfNMFdaKnUHefMjqPj
         JaS9tz8nP1Suhv2urbEY+DgS1BSilurAGjVPSSUqaT1GIoYxlo19W93asCNrGirwQTQP
         Yr1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394233; x=1796999033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nMOJcKLUKky1KDIdYtngVidC9sndviFHJapv0VKW38I=;
        b=RQK4W4h/7CCKlDqHm7i1tHQn4xVlUmEaS5Yw+AogtvDhvcMiyfgfFz1U1Wtk+20Dn5
         qMG55rylgtbRfaWF7dhnRHoe0lFNLscxN6/HtAySBZjLiXYJ94WJTiAfvf8w6HWCGhkF
         Yf+LEScT3EYHjb7s5yfA+nd2iCaVJYRUq+RJEp6JDl9O2QowF7y2PYUAQ2GLvgBuRhUY
         pPwbig8NT49kCTq9tp1oOij8xlqgbqeWwWgAQEPU06E1oyPcQQBzjCPr4oRMdo00qmXJ
         +ItTy1atgan6uaP3IbBIImYMkx3Q5SzzVtZ76JUvE/s6hizILsvqPHeRpWz8d0t6rAqJ
         AjJg==
X-Forwarded-Encrypted: i=1; AL+hErHg8zyIsGj4iWCh+9mJQk7iajReLfREPJqGb7h+TxImg+vUPKjyenLihWe1lz1PBwopho0+fLhVDAeMWJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGZKqraNAf4VGs2h2M+UfN8A6+h+xi0mNt6pCvM6sq38HHaZb7
	UFiZjoUPjCK5m1za+sAmYHhFnYUkQui2XTnfjEcNhvlelz9KncEjYoDt
X-Gm-Gg: AZFdTZf6Vke8velWZtsG1cdpXg4yEdqCJV608SBXhXbC1O4+uPpZGqPbN4rp++GrcTb
	ugGWHXtaqEPCmKLoc/vGfr//2dT2QUI+ncb7eE8z3tibjJKUdUyfmCW9k0JndMETN3QW1+CTOXl
	qwgAa8OrcLhuPZf+veFiPV3Zl+oOrT5k+RJfVo/nfLGUDXlXAHLIReOr4buVu2rEWzGFfyfkrpG
	WIYHRYvs5N3A9iuIcCivrkoSrmhm3agOAgot20kU+MbJ2kKeSzG5LFBf+wSw8RbisGat1tp5CUW
	WYwkC/IMQeOfk3+Iey6rowjL00LUs26KN1SPKXYuFmYxgylUmPejuh5anDUItemcW5zMqBvIH0H
	uDn4SBjGHzKvjOvFwZ6/MO8Izjx8Oy+yMxY1BQkMsmmiGFWtXuPM1emuHzaL5amlF3ONAGgOfcX
	KSfOo0j3LrWpRy1HPw4251dYYf+zx8GDD8Mj69EbKwaZZfdf0ijBcC4ABLtzf7mesc2XGJzEzE9
	bcz/fJkiitK92tvbdeNuKyAfg0GgQcyio/+7PuMY2R3gseeW5pZuKb91z+nj5Qa2IVJqWJ1/+k4
	GcCs1cLERjj6MkHrXAS1dihPewYuKus=
X-Received: by 2002:a17:90b:1d0d:b0:3ae:9944:3bf0 with SMTP id 98e67ed59e1d1-3b5e06075cbmr1830116a91.34.1796394232589;
        Fri, 04 Dec 2026 06:23:52 -0800 (PST)
Received: from duge-G3-3500.lan ([138.199.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfeb6e33sm1698969a91.3.2026.12.04.06.23.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:23:52 -0800 (PST)
From: Jiayu Du <duge1256@gmail.com>
To: daniel.lezcano@kernel.org,
	rafael@kernel.org
Cc: rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	dlan@kernel.org,
	troy.mitchell@linux.spacemit.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	me@ziyao.cc,
	linux.amoon@gmail.com,
	shuwei.wu@mailbox.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	ipedrosa@redhat.com,
	aurelien@aurel32.net,
	srini@kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [RFC PATCH 3/3] riscv: dts: spacemit: Describe K3 temperature monitoring
Date: Fri,  4 Dec 2026 22:23:12 +0800
Message-ID: <20261204142313.137015-4-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204142313.137015-1-duge1256@gmail.com>
References: <20261204142313.137015-1-duge1256@gmail.com>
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

Enable the K3 temperature sensor controller and add seven polling thermal
zones for the SoC, VPU, GPU and four CPU clusters. Connect the sensor to
the primary and backup calibration cells in eFuse.

Signed-off-by: Jiayu Du <duge1256@gmail.com>
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 51 ++++++++++++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index af1a758788ff..a40a278acc09 100644
--- a/arch/riscv/boot/dts/spacemit/k3.dtsi
+++ b/arch/riscv/boot/dts/spacemit/k3.dtsi
@@ -433,6 +433,43 @@ osc_32k: clock-32k {
 		};
 	};
 
+	thermal_zones: thermal-zones {
+		soc-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 0>;
+		};
+
+		vpu-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 2>;
+		};
+
+		gpu-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 3>;
+		};
+
+		cluster0-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 4>;
+		};
+
+		cluster1-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 5>;
+		};
+
+		cluster2-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 6>;
+		};
+
+		cluster3-thermal {
+			polling-delay = <1000>;
+			thermal-sensors = <&thermal 7>;
+		};
+	};
+
 	soc: soc {
 		compatible = "simple-bus";
 		interrupt-parent = <&saplic>;
@@ -894,6 +931,20 @@ uart9: serial@d4017800 {
 			status = "disabled";
 		};
 
+		thermal: thermal@d4018000 {
+			compatible = "spacemit,k3-tsensor";
+			reg = <0x0 0xd4018000 0x0 0x100>;
+			interrupt-parent = <&saplic>;
+			interrupts = <61 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&syscon_apbc CLK_APBC_TSEN>,
+				 <&syscon_apbc CLK_APBC_TSEN_BUS>;
+			clock-names = "core", "bus";
+			resets = <&syscon_apbc RESET_APBC_TSEN>;
+			nvmem-cells = <&soc_rtemp_trim>, <&soc_rtemp_trim1>;
+			nvmem-cell-names = "soc_rtemp_trim", "soc_rtemp_trim1";
+			#thermal-sensor-cells = <1>;
+		};
+
 		i2c6: i2c@d4018800 {
 			compatible = "spacemit,k3-i2c", "spacemit,k1-i2c";
 			reg = <0x0 0xd4018800 0x0 0x38>;
-- 
2.43.0

