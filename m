Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469724;
	b=HS4+qOW2yMCRH0BrWKfMiu5+oE4g5Th9fEj/DNLLrxV9q4g3GXBd+gLbVFRy4LV3fCBZ
	 Btsq8bQ6+ZmUIlw5i6TnrfY52Hj2hukS8IFLed86kZYOEqiU89YSr6JaciIGVlIyRNPWf
	 7IClNl90nQmWGxCHvYOFnsDIyi3VYwF/Yu81/Z2MFpfdKQN/PVP2BjJHeWUHK+ImX64zg
	 dnssY8fiyVfCZyKbLMh/0TbQQiHIgPyb4gzgWWJGWvc1jpofuXGcHDbF+fduMaSLLnEU1
	 Ohco7mH6poViyzCUqUE75quvZIypzntAPCzNZnPIZXjATGV+lKpcHUnR507U6goFPpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5RKsxd2Qc45eJ8jU08BFmuvdtsPyojupr4mundeCiSg=;
	b=5iuPvdoAU8V9kcmZBjy3++JwJNbrKFUkDNJnfUXJgLJZkPmRGi0avq/euZoVIl5FzfqW
	 yzvxEek6oe+JdjK3xvEG3n5lCrpKq+cvcT3yunZvwiTklwoE5wrsxZcjAfjD1FrHp0p+y
	 65TIq5sQJnG0ucGWC1ICP79t0D5zTgkNQgmB1HBd6BNVAPkoHSAKn1nn6v21vmS7AbHvD
	 YfTLj8FIcC8/yJBNQcF8Wwk/217Hb19OMIwC4ERuSfzPxiqVuYmuOUjhZFHzz821osu7W
	 eGtEXfvjzugXz6R/eH5fJLJimoWxcerbN/a8Yj/3KUyVryDZu5F8Adca6SHb7rM8s7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RFW9C9rc;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 548C1606A69B
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 548C1606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RFW9C9rc
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bca557f9adso190491a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 06:55:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469724; x=1799074524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5RKsxd2Qc45eJ8jU08BFmuvdtsPyojupr4mundeCiSg=;
        b=RFW9C9rcQIUFxOen2QzmP0P9a1JaafGw0fLFYH17YHYRYs79wbqGIGZlBMo0R0Ru4I
         +lp1nmP4vRM2zVUxWjhcQKvnrvQ81PVg9A+0hq8eF4PiGZUTNKdB095afRzty6fotnnk
         YxNtSDPqlE43AEvi1TgYdBfnaeKx0OSbCuxCFkKChbHtomv6wqXV5XLDeec8Sh8ziQTS
         Zj0NIRZYRm9zeuNQELpsLBwHvqeSUXb/44iPb0U8Hn6DWeaO/7bfvB0XB1fe9t7H7sK+
         Ha0bOtdiSQhVli6PbwYqJZIBBWIyp4kbtsPD++yvtoTm3cOpycYwVOCfdhjbbaDDXt30
         3dmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469724; x=1799074524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5RKsxd2Qc45eJ8jU08BFmuvdtsPyojupr4mundeCiSg=;
        b=BaabOWTMur/HWkyu6LsdH2Iv3OP0gkWL1+3HYyDdrjN/cGKy19Zuvgkm6pfREGfjr1
         hDOvRUTmUO+ZF9TW5o4zDbRUp587co9LD8OEYN7XHoNhtSlXwE1IIbcnys3QMX1U9UoG
         Ddf7PetmvRRaQ96uT5Sj1RZi682L04CECI0OLQhwW4vK+bXtDpPRQm+ea6Y3/g6f0o54
         uwFRguWi5xUZgqqvqL8lTrQUulBQfoLaF8EH2KZsrkvovzgrS4H7JKSkkZeL4dymuzkq
         xZeMLDY8ueKsT0ONsY6UTiD9Y7V3cxgCy4uQtCW02ZmniFw/oA/UD4SnH6WlyMBvhG/v
         rHWg==
X-Forwarded-Encrypted: i=1; AL+hErHLu7DlslI/97PAlG8PAMPZnKOsk/Nnj0Lo1uWyR+FEYWbwSW+iBKxZS4pWgl9O86C1XpTheB8TReDISUs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKUprd/0Gzg2Azux3Q9dXnCkBQopr8kSc6fYqA1F0/ipyxuAb4
	RXgswP9gib/elIXldvt5b4Xp8Zy4Q2wc9UPdDcqYQc63d5EgaWkYSInpb5vayKRO
X-Gm-Gg: AZFdTZeNEDUDZ64YYSjKzzC2uRxZI91JePn+aWQii2uK52PC80YS46OGeC0ErGnamlh
	ooRBFtaO64OA6H5t7SIvC+dymHsvMTPtQDyO6bRdNE3mBjz9V4kFkTosJHqaGxGKsdUYHfiaNZk
	ltQyDfBssGTucV8Jxjp9X4U9CY6YHg3IE0B8gmM5ngWTpTbDwlx/X6dESnJpLobYMo3AuFFLx3G
	z/VIhElOzpoeFUyHAMAS1HvrcrTciW8tFnfAE5iQ3m+RipMazOBn8jjz3adlvG1RqKO/hnhHG2D
	tfUqN/9T6edVgAHJuvcRxzRSnXGbCxnkmezjomhqHBdKsgtGyaqSnvP0uJmCHoL2nun/l7psTJ4
	BfaP2eT8nh4/RlVObyZkrx+CUoM2O3flwFRSHbCU+sAT5bbTcz5Ze68tqADZVeEQ+wQwcr9giiZ
	EVLAKcAFvk4xUd0fPdjLgKlwf4PNcjEyhqCRumdzmiezQodcNGc7sFD3y/UoNHRFr8OJFff0tPW
	vQ+pVhaPqqYZKAf/koMxJ5ql1VNn05ca80vzfCE5WRKqMZxDc3a5Qv8/0RXIuLVwHCn1Tk23He1
	av8CizXFjpDf/r2g+tMGbaLJd2sTMypamidd0WAH6B1SjWmCHoNGOi4VnQDizd6X6TPgax0=
X-Received: by 2002:a17:90b:4a8e:b0:3bc:2c13:6574 with SMTP id 98e67ed59e1d1-3bc2c136dc7mr8150656a91.48.1798469723521;
        Mon, 28 Dec 2026 06:55:23 -0800 (PST)
Received: from duge-G3-3500.taila331c7.ts.net ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcad1da1bfsm259912a91.3.2026.12.28.06.55.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:55:23 -0800 (PST)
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
	ipedrosa@redhat.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jiayu Du <duge1256@gmail.com>
Subject: [PATCH 3/3] riscv: dts: spacemit: Describe K3 temperature monitoring
Date: Mon, 28 Dec 2026 22:54:34 +0800
Message-ID: <20261228145434.47765-4-duge1256@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228145434.47765-1-duge1256@gmail.com>
References: <20261228145434.47765-1-duge1256@gmail.com>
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
Tested-by: Shuwei Wu <shuwei.wu@mailbox.org>
Tested-by: Iker Pedrosa <ipedrosa@redhat.com>
---
 arch/riscv/boot/dts/spacemit/k3.dtsi | 50 ++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3.dtsi b/arch/riscv/boot/dts/spacemit/k3.dtsi
index af1a758788ff..630f92e95adc 100644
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
@@ -894,6 +931,19 @@ uart9: serial@d4017800 {
 			status = "disabled";
 		};
 
+		thermal: thermal@d4018000 {
+			compatible = "spacemit,k3-tsensor";
+			reg = <0x0 0xd4018000 0x0 0x100>;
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

