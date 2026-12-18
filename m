Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589496;
	b=E40pwiZSDbuyjG1k1SeBs+t3C/0AFaN7H6lbrDeUtChA6T1vlnIX+S9fIfYEvlTFSAJO
	 /GHv4+ZwjiCYrRJrGY9LwRDkRWoasPBWMJRir8oAwMS2OIPoHJREh+pZ2LSxgELt1BG1H
	 PZXMTPx9N+1h4dtGbH9Nh8IzZxYVCmjbV/z/fPfROnELuF2BiC/4W2M4y5wxyL7zxOnMK
	 I/TQbFzjfVpXYE9G60eQp9t4DSBlV5Z/WCa4fmsl2X401Xx1ALQLa1s96n6D5ke2D2E4V
	 K1cZRU3EbbbCqNqhlI4/GGEDDUanBwZAw7y//0RfNun8dJipkPV0m2uoZyaYXPwmRBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=GweaVSiPzzvi6st5EHb8/MP5ueihrHM14VDT1UA01Uw=;
	b=lpTak1yYLaVNOA/U0zUwTu0NpLfa0oCSwucE7DMRbnywdjJhEyIWTjRQqbS6j4MoXr++
	 exKBLVeDcuc8sEkBPimahOvyKfpw0DrIeC3pEVARoelL7S2lQ5XMeU00UP34L1hLfETPO
	 baYXNaxK2HlOzXa9Whp81JwT78LolbJXB/0HRPUEurEHyT18abW2amu8BIN8pwU03T/0S
	 sW4woJNws9ApxmBPtDNSC/K5yIjt2xTE05iNsx8pGedXAse79YiN0S/QIE4A9I9pgszyJ
	 Z6KbG8u7Sb1UlgWHwEaCrVeU55qhnXwdZcTW9UbtusHvZujDL+EdiV5j7hekIf4lPjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aNyamOhD;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F24B5606A681
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F24B5606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=aNyamOhD
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so15195735e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:24:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589493; x=1798194293; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GweaVSiPzzvi6st5EHb8/MP5ueihrHM14VDT1UA01Uw=;
        b=aNyamOhDY3IZ73cPORVNRiLSBz8F5QWmC7zJ7mqzVvG3OrWW6Cl752YvGujAO0YjE8
         vJTatMpOHyo3Xl1GueXy4/9xbpAtvapn2uELRieppZl2wdDt41g2wGQgsbjqiQw/3Ou0
         rtRNK+pNA4wzDCjXCXKVZYdysiZF7F9lLOVm/TfMybatRhMM0buVM0TRbMRkt31geLov
         /KxTDMx5SHB7BUxLLaTBVHgqtgzz3oqIWKWP9bJ+iP5xDs6CC9JOyhD5BxqB+7MNSyEH
         1NOcd6OygoVnN8EeKNTDHEZSgPlBAtl3j0ER1947yAVdCuolK09D3XTr6TQnpy8Q9Otu
         KrLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589493; x=1798194293;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GweaVSiPzzvi6st5EHb8/MP5ueihrHM14VDT1UA01Uw=;
        b=dr+ykE3GeuosA3m78nv9WwHeLMXNeI3CeP3ty5/er1B+BiH1aosiuLh9+y4yKefooQ
         yJ+QTzkP3yOqxEwxCl9hJ8UC46Ckews7fWN1Wstvihn7DPXCylPhXHMRzRqArjhqY+Hn
         3Z14l0aJdxWmqk5FAZ3ql40FDqihfmAvukkrCtq1qDyHSy4FlMlbH3w8WFnCKRv3QJDX
         SnStXSkNkOgijiM+PTksJTrA8vx1KSQc/oKhlIXQbwB5Gr2Z2BLbqGgv9wiTMXqpi3l7
         8Y1A4KpFW+sdLuXJcOIROIy+Ga/Yhm+wjzZo/DNl8HisEMOyQQ9aon/Qiw7hmW491gGs
         CDgA==
X-Forwarded-Encrypted: i=1; AL+hErGl4F+BYGWxUfEbp9bR+Rtwc7yC+T7wKsZS+S9rI6PyCaT0iOher4w7WFArYKpfNU8N9PA+s1cp0lw2ZzA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMeg8LoLwTnbLK4881Zr/3HmeIdG1/cV51H8Q2SUPqNXMd1Evi
	iYDsYn4+JmYyTsKpeXmQW7k0RN9NUsBMsJjKUW6MaJlHcsYqYLNfNw8Gk+HVXO5tCDs=
X-Gm-Gg: AZFdTZeH7PgSmYJcws+o0DRoknQ4HD8xklD6jr6hRSC/v+qr+Uzn4sJoxIixVxFH0pd
	UlBH85uZlNpe8w2ynoezej06y6sJ8qYhfE2VO7choOY5ItcgbMWyhE4UtZhoNly/6LJiZ56qw+/
	xN+HJigh5V/QeEbXFFbhtlXS8d84uDVeXDARAXRfhAuHlaV9Bk9iyS7eLZGUpz6Rj9AoyuLr+PP
	9AAfoNW/nPxwlG9RymEP9uilnf1xCtBGr5F7JLO2+HF6ihBMcCfa6j47y1IL4tjHpxK/qEAdseV
	QMquOT9wg8l3JYiEFi19To7eFdV3mpztyzBEsjr2kWz7B+uHDJ854AZJWmD5UNbCpMTB4oU7zk8
	AeZd2VuXkNrptDRDA+g5W/GixMQ9NIr2MX2u0dDUq5rLLJ+oJpCCUeOooE3vjUGA3R9Kd3r6rzn
	gNrsmE4uE+iafMZrpQPmQPpEvTRPnHFQMiA3x48dcIOqr4j0+niroqKkJzt8EOhgYioJA9mrgwW
	7pYgoOUci9aO7QnmkpWxmIxEZ4m3U2tbWNCf4N6DpuLXU+6cq7ccw0vYIhWBTUJhvEyh/u4jUq+
	r6kzUoHv1aBwZaATryxufafoGghBdnqXPYwfua7fnPpLLi4W309MWWXd8YCPwBTVe4Kx2qqYmAC
	X0UVHsojN8T28toLI
X-Received: by 2002:a05:600d:82e7:b0:4bd:8377:c249 with SMTP id 5b1f17b1804b1-4bd9df4bc21mr94019115e9.3.1797589492986;
        Fri, 18 Dec 2026 02:24:52 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm18950828f8f.8.2026.12.18.02.24.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:24:52 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Fri, 18 Dec 2026 11:24:47 +0100
Subject: [PATCH 3/5] arm64: dts: qcom: sm8650: move Gunyah related nodes to
 sm8650-gunyah.dtsi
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
Message-Id: <20261218-topic-sm8650-deckard-audio-v1-3-4ea2d74eea09@linaro.org>
References: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
In-Reply-To: <20261218-topic-sm8650-deckard-audio-v1-0-4ea2d74eea09@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=47645;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=T2trv67jJ350mnfaID24j0LrL+P55cMmtXYq6UMxMok=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrJQnw5GV3dPPnZh6qEO0NhNGF0RFjEV2G0YGSxh8/
 89HRnBaJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCayUJ8AAKCRB33NvayMhJ0YrpD/
 0fhEBrRcpiUbUYak27Th3ibI9dvUg8IawYVDrHRW4XI7FMph2Wt3u+0I35E2eV0Cz9m/SBY2TUbH3C
 DZ+G7JmqAoWe4FyKSTGYrnviVFWR9WEA/6qLjgleFgRHJb4shva9dG++hlcQQAWFdiefVE7dTUnA6W
 1OebkRnVVu038heDXTXwqM3oXvmLeZcJxlIl/W9hmuFGdiSbRwspF1Vrxsz7zgX0HyYYJ0Aq9Dkge3
 ztbDmxT95aewA+5TFAnQx5XFZGlUpR1YZJJI6/vuW9HKLfEAy05df6P1jR9Jffol2rCvAM3oYfCSle
 VzqGkIh7QZAlBWawq8cb0iY/hQkaozzyMSEXZHvwM9uVc81QWHAdpiu8md1oPQCY34c/TXOKY3RNmr
 Aix4fFXgXlH7VbaqGB+uKF5Ws/wKEF0Y1uxCxe8tvF/08Zp36D0/Dx8gN6zglSbF4EBlxJlqGApZSm
 HDGowu1TlsOyuz+HLi0ACuW/00eCK08CkJMBwzoG6IO2K0bNfaJrQ8WRoFcEESmZx+fmd9d0dsC1AX
 9/u1W72N3A8iRfMhtdqPw09+r+f2k+2R0UQkSzIwjpOeycK2cV7viK6k5YGQz+6Hr0aBtXl7SAlV8r
 e4ZJVfqqQsXROSHU7izehUIyT/J/urPZIFL4qd55O2qXXiG9j/Gk7i2ba1ig==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The reserved memory map, remoteprocs, SMP2P, IPA, GPU zap shader and the
q6prm LPASS clocks only apply when booting at EL1 under Gunyah, and
boards booting Linux at EL2 had to delete them.

Move them into sm8650-gunyah.dtsi, included by the EL1 boards, and add
the direct hardware clocks and power domains to the macros and lpass tlmm.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 .../boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts      |   1 +
 arch/arm64/boot/dts/qcom/sm8650-gunyah.dtsi        | 817 +++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm8650-hdk.dts            |   1 +
 arch/arm64/boot/dts/qcom/sm8650-mtp.dts            |   1 +
 arch/arm64/boot/dts/qcom/sm8650-qrd.dts            |   1 +
 arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts  |  21 -
 arch/arm64/boot/dts/qcom/sm8650.dtsi               | 788 ++------------------
 7 files changed, 871 insertions(+), 759 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts b/arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts
index 69f05bd0169f..ffeb6d0bf7a0 100644
--- a/arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts
+++ b/arch/arm64/boot/dts/qcom/sm8650-ayaneo-pocket-s2.dts
@@ -10,6 +10,7 @@
 #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sm8650.dtsi"
+#include "sm8650-gunyah.dtsi"
 #include "pm8550.dtsi"
 #include "pm8550b.dtsi"
 #define PMK8550VE_SID 8
diff --git a/arch/arm64/boot/dts/qcom/sm8650-gunyah.dtsi b/arch/arm64/boot/dts/qcom/sm8650-gunyah.dtsi
new file mode 100644
index 000000000000..d002b745da58
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/sm8650-gunyah.dtsi
@@ -0,0 +1,817 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026, Linaro Limited
+ */
+
+#include <dt-bindings/sound/qcom,q6dsp-lpass-ports.h>
+
+/ {
+	reserved_memory: reserved-memory {
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		hyp_mem: hyp@80000000 {
+			reg = <0 0x80000000 0 0xe00000>;
+			no-map;
+		};
+
+		cpusys_vm_mem: cpusys-vm@80e00000 {
+			reg = <0 0x80e00000 0 0x400000>;
+			no-map;
+		};
+
+		/* Merged xbl_dtlog, xbl_ramdump and aop_image regions */
+		xbl_dt_log_merged_mem: xbl-dt-log-merged@81a00000 {
+			reg = <0 0x81a00000 0 0x260000>;
+			no-map;
+		};
+
+		aop_cmd_db_mem: aop-cmd-db@81c60000 {
+			compatible = "qcom,cmd-db";
+			reg = <0 0x81c60000 0 0x20000>;
+			no-map;
+		};
+
+		/* Merged aop_config, tme_crash_dump, tme_log, uefi_log, and chipinfo regions */
+		aop_tme_uefi_merged_mem: aop-tme-uefi-merged@81c80000 {
+			reg = <0 0x81c80000 0 0x75000>;
+			no-map;
+		};
+
+		/* Secdata region can be reused by apps */
+
+		smem: smem@81d00000 {
+			compatible = "qcom,smem";
+			reg = <0 0x81d00000 0 0x200000>;
+			hwlocks = <&tcsr_mutex 3>;
+			no-map;
+		};
+
+		adsp_mhi_mem: adsp-mhi@81f00000 {
+			reg = <0 0x81f00000 0 0x20000>;
+			no-map;
+		};
+
+		pvmfw_mem: pvmfw@824a0000 {
+			reg = <0 0x824a0000 0 0x100000>;
+			no-map;
+		};
+
+		global_sync_mem: global-sync@82600000 {
+			reg = <0 0x82600000 0 0x100000>;
+			no-map;
+		};
+
+		tz_stat_mem: tz-stat@82700000 {
+			reg = <0 0x82700000 0 0x100000>;
+			no-map;
+		};
+
+		qdss_mem: qdss@82800000 {
+			reg = <0 0x82800000 0 0x2000000>;
+			no-map;
+		};
+
+		qlink_logging_mem: qlink-logging@84800000 {
+			reg = <0 0x84800000 0 0x200000>;
+			no-map;
+		};
+
+		mpss_dsm_mem: mpss-dsm@86b00000 {
+			reg = <0 0x86b00000 0 0x4900000>;
+			no-map;
+		};
+
+		mpss_dsm_mem_2: mpss-dsm-2@8b400000 {
+			reg = <0 0x8b400000 0 0x800000>;
+			no-map;
+		};
+
+		mpss_mem: mpss@8bc00000 {
+			reg = <0 0x8bc00000 0 0xf400000>;
+			no-map;
+		};
+
+		q6_mpss_dtb_mem: q6-mpss-dtb@9b000000 {
+			reg = <0 0x9b000000 0 0x80000>;
+			no-map;
+		};
+
+		ipa_fw_mem: ipa-fw@9b080000 {
+			reg = <0 0x9b080000 0 0x10000>;
+			no-map;
+		};
+
+		ipa_gsi_mem: ipa-gsi@9b090000 {
+			reg = <0 0x9b090000 0 0xa000>;
+			no-map;
+		};
+
+		gpu_micro_code_mem: gpu-micro-code@9b09a000 {
+			reg = <0 0x9b09a000 0 0x2000>;
+			no-map;
+		};
+
+		spss_region_mem: spss@9b0a0000 {
+			reg = <0 0x9b0a0000 0 0x1e0000>;
+			no-map;
+		};
+
+		/* First part of the "SPU secure shared memory" region */
+		spu_tz_shared_mem: spu-tz-shared@9b280000 {
+			reg = <0 0x9b280000 0 0x60000>;
+			no-map;
+		};
+
+		/* Second part of the "SPU secure shared memory" region */
+		spu_modem_shared_mem: spu-modem-shared@9b2e0000 {
+			reg = <0 0x9b2e0000 0 0x20000>;
+			no-map;
+		};
+
+		camera_mem: camera@9b300000 {
+			reg = <0 0x9b300000 0 0x800000>;
+			no-map;
+		};
+
+		video_mem: video@9bb00000 {
+			reg = <0 0x9bb00000 0 0x800000>;
+			no-map;
+		};
+
+		cvp_mem: cvp@9c300000 {
+			reg = <0 0x9c300000 0 0x700000>;
+			no-map;
+		};
+
+		cdsp_mem: cdsp@9ca00000 {
+			reg = <0 0x9ca00000 0 0x1400000>;
+			no-map;
+		};
+
+		q6_cdsp_dtb_mem: q6-cdsp-dtb@9de00000 {
+			reg = <0 0x9de00000 0 0x80000>;
+			no-map;
+		};
+
+		q6_adsp_dtb_mem: q6-adsp-dtb@9de80000 {
+			reg = <0 0x9de80000 0 0x80000>;
+			no-map;
+		};
+
+		adspslpi_mem: adspslpi@9df00000 {
+			reg = <0 0x9df00000 0 0x4080000>;
+			no-map;
+		};
+
+		rmtfs_mem: rmtfs@d7c00000 {
+			compatible = "qcom,rmtfs-mem";
+			reg = <0 0xd7c00000 0 0x400000>;
+			no-map;
+
+			qcom,client-id = <1>;
+			qcom,vmid = <QCOM_SCM_VMID_MSS_MSA>;
+		};
+
+		/* Merged tz_reserved, xbl_sc, cpucp_fw and qtee regions */
+		tz_merged_mem: tz-merged@d8000000 {
+			reg = <0 0xd8000000 0 0x800000>;
+			no-map;
+		};
+
+		hwfence_shbuf: hwfence-shbuf@e6440000 {
+			reg = <0 0xe6440000 0 0x2dd000>;
+			no-map;
+		};
+
+		trust_ui_vm_mem: trust-ui-vm@f3800000 {
+			reg = <0 0xf3800000 0 0x4400000>;
+			no-map;
+		};
+
+		oem_vm_mem: oem-vm@f7c00000 {
+			reg = <0 0xf7c00000 0 0x4c00000>;
+			no-map;
+		};
+
+		llcc_lpi_mem: llcc-lpi@ff800000 {
+			reg = <0 0xff800000 0 0x600000>;
+			no-map;
+		};
+	};
+
+	smp2p_adsp: smp2p-adsp {
+		compatible = "qcom,smp2p";
+
+		interrupts-extended = <&ipcc IPCC_CLIENT_LPASS
+					     IPCC_MPROC_SIGNAL_SMP2P
+					     IRQ_TYPE_EDGE_RISING>;
+
+		mboxes = <&ipcc IPCC_CLIENT_LPASS
+				IPCC_MPROC_SIGNAL_SMP2P>;
+
+		qcom,smem = <443>, <429>;
+		qcom,local-pid = <0>;
+		qcom,remote-pid = <2>;
+
+		smp2p_adsp_out: master-kernel {
+			qcom,entry-name = "master-kernel";
+			#qcom,smem-state-cells = <1>;
+		};
+
+		smp2p_adsp_in: slave-kernel {
+			qcom,entry-name = "slave-kernel";
+			interrupt-controller;
+			#interrupt-cells = <2>;
+		};
+	};
+
+	smp2p_cdsp: smp2p-cdsp {
+		compatible = "qcom,smp2p";
+
+		interrupts-extended = <&ipcc IPCC_CLIENT_CDSP
+					     IPCC_MPROC_SIGNAL_SMP2P
+					     IRQ_TYPE_EDGE_RISING>;
+
+		mboxes = <&ipcc IPCC_CLIENT_CDSP
+				IPCC_MPROC_SIGNAL_SMP2P>;
+
+		qcom,smem = <94>, <432>;
+		qcom,local-pid = <0>;
+		qcom,remote-pid = <5>;
+
+		smp2p_cdsp_out: master-kernel {
+			qcom,entry-name = "master-kernel";
+			#qcom,smem-state-cells = <1>;
+		};
+
+		smp2p_cdsp_in: slave-kernel {
+			qcom,entry-name = "slave-kernel";
+			interrupt-controller;
+			#interrupt-cells = <2>;
+		};
+	};
+
+	smp2p_modem: smp2p-modem {
+		compatible = "qcom,smp2p";
+
+		interrupts-extended = <&ipcc IPCC_CLIENT_MPSS
+					     IPCC_MPROC_SIGNAL_SMP2P
+					     IRQ_TYPE_EDGE_RISING>;
+
+		mboxes = <&ipcc IPCC_CLIENT_MPSS
+				IPCC_MPROC_SIGNAL_SMP2P>;
+
+		qcom,smem = <435>, <428>;
+		qcom,local-pid = <0>;
+		qcom,remote-pid = <1>;
+
+		smp2p_modem_out: master-kernel {
+			qcom,entry-name = "master-kernel";
+			#qcom,smem-state-cells = <1>;
+		};
+
+		smp2p_modem_in: slave-kernel {
+			qcom,entry-name = "slave-kernel";
+			interrupt-controller;
+			#interrupt-cells = <2>;
+		};
+
+		ipa_smp2p_out: ipa-ap-to-modem {
+			qcom,entry-name = "ipa";
+			#qcom,smem-state-cells = <1>;
+		};
+
+		ipa_smp2p_in: ipa-modem-to-ap {
+			qcom,entry-name = "ipa";
+			interrupt-controller;
+			#interrupt-cells = <2>;
+		};
+	};
+};
+
+&gpu {
+	gpu_zap_shader: zap-shader {
+		memory-region = <&gpu_micro_code_mem>;
+	};
+};
+
+&iris {
+	memory-region = <&video_mem>;
+};
+
+&lpass_rxmacro {
+	clocks = <&q6prmcc LPASS_CLK_ID_RX_CORE_TX_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&lpass_vamacro>;
+	clock-names = "mclk",
+		      "macro",
+		      "dcodec",
+		      "fsgen";
+
+	/delete-property/ power-domains;
+	/delete-property/ power-domain-names;
+
+	status = "okay";
+};
+
+&lpass_tlmm {
+	clocks = <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+	clock-names = "core",
+		      "audio";
+
+	/delete-property/ power-domains;
+	/delete-property/ power-domain-names;
+
+	status = "okay";
+};
+
+&lpass_txmacro {
+	clocks = <&q6prmcc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&lpass_vamacro>;
+	clock-names = "mclk",
+		      "macro",
+		      "dcodec",
+		      "fsgen";
+
+	/delete-property/ power-domains;
+	/delete-property/ power-domain-names;
+
+	status = "okay";
+};
+
+&lpass_vamacro {
+	clocks = <&q6prmcc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
+	clock-names = "mclk",
+		      "macro",
+		      "dcodec";
+
+	/delete-property/ power-domains;
+	/delete-property/ power-domain-names;
+
+	status = "okay";
+};
+
+&lpass_wsa2macro {
+	clocks = <&q6prmcc LPASS_CLK_ID_WSA2_CORE_TX_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&lpass_vamacro>;
+	clock-names = "mclk",
+		      "macro",
+		      "dcodec",
+		      "fsgen";
+
+	/delete-property/ power-domains;
+	/delete-property/ power-domain-names;
+
+	status = "okay";
+};
+
+&lpass_wsamacro {
+	clocks = <&q6prmcc LPASS_CLK_ID_WSA_CORE_TX_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+		 <&lpass_vamacro>;
+	clock-names = "mclk",
+		      "macro",
+		      "dcodec",
+		      "fsgen";
+
+	/delete-property/ power-domains;
+	/delete-property/ power-domain-names;
+
+	status = "okay";
+};
+
+&soc {
+	ipa: ipa@3f40000 {
+		compatible = "qcom,sm8650-ipa", "qcom,sm8550-ipa";
+
+		iommus = <&apps_smmu 0x4a0 0x0>,
+			 <&apps_smmu 0x4a2 0x0>;
+		reg = <0 0x3f40000 0 0x10000>,
+		      <0 0x3f50000 0 0x5000>,
+		      <0 0x3e04000 0 0xfc000>;
+		reg-names = "ipa-reg",
+			    "ipa-shared",
+			    "gsi";
+
+		interrupts-extended = <&intc GIC_SPI 654 IRQ_TYPE_EDGE_RISING 0>,
+				      <&intc GIC_SPI 432 IRQ_TYPE_LEVEL_HIGH 0>,
+				      <&ipa_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
+				      <&ipa_smp2p_in 1 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "ipa",
+				  "gsi",
+				  "ipa-clock-query",
+				  "ipa-setup-ready";
+
+		clocks = <&rpmhcc RPMH_IPA_CLK>;
+		clock-names = "core";
+
+		interconnects = <&aggre2_noc MASTER_IPA QCOM_ICC_TAG_ALWAYS
+				 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
+				<&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
+				 &config_noc SLAVE_IPA_CFG QCOM_ICC_TAG_ACTIVE_ONLY>;
+		interconnect-names = "memory",
+				     "config";
+
+		qcom,qmp = <&aoss_qmp>;
+
+		qcom,smem-states = <&ipa_smp2p_out 0>,
+				   <&ipa_smp2p_out 1>;
+		qcom,smem-state-names = "ipa-clock-enabled-valid",
+					"ipa-clock-enabled";
+
+		qcom,gsi-loader = "self";
+		memory-region = <&ipa_fw_mem>;
+
+		sram = <&ipa_modem_tables>;
+
+		status = "disabled";
+	};
+
+	remoteproc_mpss: remoteproc@4080000 {
+		compatible = "qcom,sm8650-mpss-pas";
+		reg = <0x0 0x04080000 0x0 0x10000>;
+
+		interrupts-extended = <&intc GIC_SPI 264 IRQ_TYPE_EDGE_RISING 0>,
+				      <&smp2p_modem_in 0 IRQ_TYPE_EDGE_RISING>,
+				      <&smp2p_modem_in 1 IRQ_TYPE_EDGE_RISING>,
+				      <&smp2p_modem_in 2 IRQ_TYPE_EDGE_RISING>,
+				      <&smp2p_modem_in 3 IRQ_TYPE_EDGE_RISING>,
+				      <&smp2p_modem_in 7 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "wdog",
+				  "fatal",
+				  "ready",
+				  "handover",
+				  "stop-ack",
+				  "shutdown-ack";
+
+		clocks = <&rpmhcc RPMH_CXO_CLK>;
+		clock-names = "xo";
+
+		interconnects = <&mc_virt MASTER_LLCC QCOM_ICC_TAG_ALWAYS
+				 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+
+		power-domains = <&rpmhpd RPMHPD_CX>,
+				<&rpmhpd RPMHPD_MSS>;
+		power-domain-names = "cx",
+				     "mss";
+
+		memory-region = <&mpss_mem>, <&q6_mpss_dtb_mem>,
+				<&mpss_dsm_mem>, <&mpss_dsm_mem_2>,
+				<&qlink_logging_mem>;
+
+		qcom,qmp = <&aoss_qmp>;
+
+		qcom,smem-states = <&smp2p_modem_out 0>;
+		qcom,smem-state-names = "stop";
+
+		status = "disabled";
+
+		glink-edge {
+			interrupts-extended = <&ipcc IPCC_CLIENT_MPSS
+						     IPCC_MPROC_SIGNAL_GLINK_QMP
+						     IRQ_TYPE_EDGE_RISING>;
+
+			mboxes = <&ipcc IPCC_CLIENT_MPSS
+					IPCC_MPROC_SIGNAL_GLINK_QMP>;
+
+			qcom,remote-pid = <1>;
+
+			label = "mpss";
+		};
+	};
+
+	remoteproc_adsp: remoteproc@6800000 {
+		compatible = "qcom,sm8650-adsp-pas";
+		reg = <0x0 0x06800000 0x0 0x10000>;
+
+		interrupts-extended = <&pdc 6 IRQ_TYPE_EDGE_RISING>,
+				      <&smp2p_adsp_in 0 IRQ_TYPE_EDGE_RISING>,
+				      <&smp2p_adsp_in 1 IRQ_TYPE_EDGE_RISING>,
+				      <&smp2p_adsp_in 2 IRQ_TYPE_EDGE_RISING>,
+				      <&smp2p_adsp_in 3 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "wdog",
+				  "fatal",
+				  "ready",
+				  "handover",
+				  "stop-ack";
+
+		clocks = <&rpmhcc RPMH_CXO_CLK>;
+		clock-names = "xo";
+
+		interconnects = <&lpass_lpicx_noc MASTER_LPASS_PROC QCOM_ICC_TAG_ALWAYS
+				 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+
+		power-domains = <&rpmhpd RPMHPD_LCX>,
+				<&rpmhpd RPMHPD_LMX>;
+		power-domain-names = "lcx",
+				     "lmx";
+
+		memory-region = <&adspslpi_mem>, <&q6_adsp_dtb_mem>;
+
+		qcom,qmp = <&aoss_qmp>;
+
+		qcom,smem-states = <&smp2p_adsp_out 0>;
+		qcom,smem-state-names = "stop";
+
+		status = "disabled";
+
+		glink-edge {
+			interrupts-extended = <&ipcc IPCC_CLIENT_LPASS
+						     IPCC_MPROC_SIGNAL_GLINK_QMP
+						     IRQ_TYPE_EDGE_RISING>;
+
+			mboxes = <&ipcc IPCC_CLIENT_LPASS
+					IPCC_MPROC_SIGNAL_GLINK_QMP>;
+
+			qcom,remote-pid = <2>;
+
+			label = "lpass";
+
+			fastrpc {
+				compatible = "qcom,fastrpc";
+
+				qcom,glink-channels = "fastrpcglink-apps-dsp";
+
+				label = "adsp";
+
+				qcom,non-secure-domain;
+
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				compute-cb@3 {
+					compatible = "qcom,fastrpc-compute-cb";
+					reg = <3>;
+
+					iommus = <&apps_smmu 0x1003 0x80>,
+						 <&apps_smmu 0x1043 0x20>;
+					dma-coherent;
+				};
+
+				compute-cb@4 {
+					compatible = "qcom,fastrpc-compute-cb";
+					reg = <4>;
+
+					iommus = <&apps_smmu 0x1004 0x80>,
+						 <&apps_smmu 0x1044 0x20>;
+					dma-coherent;
+				};
+
+				compute-cb@5 {
+					compatible = "qcom,fastrpc-compute-cb";
+					reg = <5>;
+
+					iommus = <&apps_smmu 0x1005 0x80>,
+						 <&apps_smmu 0x1045 0x20>;
+					dma-coherent;
+				};
+
+				compute-cb@6 {
+					compatible = "qcom,fastrpc-compute-cb";
+					reg = <6>;
+
+					iommus = <&apps_smmu 0x1006 0x80>,
+						 <&apps_smmu 0x1046 0x20>;
+					dma-coherent;
+				};
+
+				compute-cb@7 {
+					compatible = "qcom,fastrpc-compute-cb";
+					reg = <7>;
+
+					iommus = <&apps_smmu 0x1007 0x40>,
+						 <&apps_smmu 0x1067 0x0>,
+						 <&apps_smmu 0x1087 0x0>;
+					dma-coherent;
+				};
+			};
+
+			gpr {
+				compatible = "qcom,gpr";
+				qcom,glink-channels = "adsp_apps";
+				qcom,domain = <GPR_DOMAIN_ID_ADSP>;
+				qcom,intents = <512 20>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				q6apm: service@1 {
+					compatible = "qcom,q6apm";
+					reg = <GPR_APM_MODULE_IID>;
+					#sound-dai-cells = <0>;
+					qcom,protection-domain = "avs/audio",
+								 "msm/adsp/audio_pd";
+
+					q6apmbedai: bedais {
+						compatible = "qcom,q6apm-lpass-dais";
+						#sound-dai-cells = <1>;
+					};
+
+					q6apmdai: dais {
+						compatible = "qcom,q6apm-dais";
+						iommus = <&apps_smmu 0x1001 0x80>,
+							 <&apps_smmu 0x1061 0x0>;
+					};
+				};
+
+				q6prm: service@2 {
+					compatible = "qcom,q6prm";
+					reg = <GPR_PRM_MODULE_IID>;
+					qcom,protection-domain = "avs/audio",
+								 "msm/adsp/audio_pd";
+
+					q6prmcc: clock-controller {
+						compatible = "qcom,q6prm-lpass-clocks";
+						#clock-cells = <2>;
+					};
+				};
+			};
+		};
+	};
+
+	remoteproc_cdsp: remoteproc@32300000 {
+		compatible = "qcom,sm8650-cdsp-pas";
+		reg = <0x0 0x32300000 0x0 0x10000>;
+
+		interrupts-extended = <&intc GIC_SPI 578 IRQ_TYPE_EDGE_RISING 0>,
+				      <&smp2p_cdsp_in 0 IRQ_TYPE_EDGE_RISING>,
+				      <&smp2p_cdsp_in 1 IRQ_TYPE_EDGE_RISING>,
+				      <&smp2p_cdsp_in 2 IRQ_TYPE_EDGE_RISING>,
+				      <&smp2p_cdsp_in 3 IRQ_TYPE_EDGE_RISING>;
+		interrupt-names = "wdog",
+				  "fatal",
+				  "ready",
+				  "handover",
+				  "stop-ack";
+
+		clocks = <&rpmhcc RPMH_CXO_CLK>;
+		clock-names = "xo";
+
+		interconnects = <&nsp_noc MASTER_CDSP_PROC QCOM_ICC_TAG_ALWAYS
+				 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+
+		power-domains = <&rpmhpd RPMHPD_CX>,
+				<&rpmhpd RPMHPD_MXC>,
+				<&rpmhpd RPMHPD_NSP>;
+		power-domain-names = "cx",
+				     "mxc",
+				     "nsp";
+
+		memory-region = <&cdsp_mem>, <&q6_cdsp_dtb_mem>, <&global_sync_mem>;
+
+		qcom,qmp = <&aoss_qmp>;
+
+		qcom,smem-states = <&smp2p_cdsp_out 0>;
+		qcom,smem-state-names = "stop";
+
+		status = "disabled";
+
+		glink-edge {
+			interrupts-extended = <&ipcc IPCC_CLIENT_CDSP
+						     IPCC_MPROC_SIGNAL_GLINK_QMP
+						     IRQ_TYPE_EDGE_RISING>;
+
+			mboxes = <&ipcc IPCC_CLIENT_CDSP
+					IPCC_MPROC_SIGNAL_GLINK_QMP>;
+
+			qcom,remote-pid = <5>;
+
+			label = "cdsp";
+
+			fastrpc {
+				compatible = "qcom,fastrpc";
+
+				qcom,glink-channels = "fastrpcglink-apps-dsp";
+
+				label = "cdsp";
+
+				qcom,non-secure-domain;
+
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				compute-cb@1 {
+					compatible = "qcom,fastrpc-compute-cb";
+					reg = <1>;
+
+					iommus = <&apps_smmu 0x1961 0x0>,
+						 <&apps_smmu 0x0c01 0x20>,
+						 <&apps_smmu 0x19c1 0x0>;
+					dma-coherent;
+				};
+
+				compute-cb@2 {
+					compatible = "qcom,fastrpc-compute-cb";
+					reg = <2>;
+
+					iommus = <&apps_smmu 0x1962 0x0>,
+						 <&apps_smmu 0x0c02 0x20>,
+						 <&apps_smmu 0x19c2 0x0>;
+					dma-coherent;
+				};
+
+				compute-cb@3 {
+					compatible = "qcom,fastrpc-compute-cb";
+					reg = <3>;
+
+					iommus = <&apps_smmu 0x1963 0x0>,
+						 <&apps_smmu 0x0c03 0x20>,
+						 <&apps_smmu 0x19c3 0x0>;
+					dma-coherent;
+				};
+
+				compute-cb@4 {
+					compatible = "qcom,fastrpc-compute-cb";
+					reg = <4>;
+
+					iommus = <&apps_smmu 0x1964 0x0>,
+						 <&apps_smmu 0x0c04 0x20>,
+						 <&apps_smmu 0x19c4 0x0>;
+					dma-coherent;
+				};
+
+				compute-cb@5 {
+					compatible = "qcom,fastrpc-compute-cb";
+					reg = <5>;
+
+					iommus = <&apps_smmu 0x1965 0x0>,
+						 <&apps_smmu 0x0c05 0x20>,
+						 <&apps_smmu 0x19c5 0x0>;
+					dma-coherent;
+				};
+
+				compute-cb@6 {
+					compatible = "qcom,fastrpc-compute-cb";
+					reg = <6>;
+
+					iommus = <&apps_smmu 0x1966 0x0>,
+						 <&apps_smmu 0x0c06 0x20>,
+						 <&apps_smmu 0x19c6 0x0>;
+					dma-coherent;
+				};
+
+				compute-cb@7 {
+					compatible = "qcom,fastrpc-compute-cb";
+					reg = <7>;
+
+					iommus = <&apps_smmu 0x1967 0x0>,
+						 <&apps_smmu 0x0c07 0x20>,
+						 <&apps_smmu 0x19c7 0x0>;
+					dma-coherent;
+				};
+
+				compute-cb@8 {
+					compatible = "qcom,fastrpc-compute-cb";
+					reg = <8>;
+
+					iommus = <&apps_smmu 0x1968 0x0>,
+						 <&apps_smmu 0x0c08 0x20>,
+						 <&apps_smmu 0x19c8 0x0>;
+					dma-coherent;
+				};
+
+				/* note: secure cb9 in downstream */
+
+				compute-cb@12 {
+					compatible = "qcom,fastrpc-compute-cb";
+					reg = <12>;
+
+					iommus = <&apps_smmu 0x196c 0x0>,
+						 <&apps_smmu 0x0c0c 0x20>,
+						 <&apps_smmu 0x19cc 0x0>;
+					dma-coherent;
+				};
+
+				compute-cb@13 {
+					compatible = "qcom,fastrpc-compute-cb";
+					reg = <13>;
+
+					iommus = <&apps_smmu 0x196d 0x0>,
+						 <&apps_smmu 0x0c0d 0x20>,
+						 <&apps_smmu 0x19cd 0x0>;
+					dma-coherent;
+				};
+
+				compute-cb@14 {
+					compatible = "qcom,fastrpc-compute-cb";
+					reg = <14>;
+
+					iommus = <&apps_smmu 0x196e 0x0>,
+						 <&apps_smmu 0x0c0e 0x20>,
+						 <&apps_smmu 0x19ce 0x0>;
+					dma-coherent;
+				};
+			};
+		};
+	};
+};
diff --git a/arch/arm64/boot/dts/qcom/sm8650-hdk.dts b/arch/arm64/boot/dts/qcom/sm8650-hdk.dts
index 6eeb1c9f7ab6..4fc1e8b2ed4f 100644
--- a/arch/arm64/boot/dts/qcom/sm8650-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8650-hdk.dts
@@ -8,6 +8,7 @@
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sm8650.dtsi"
+#include "sm8650-gunyah.dtsi"
 #include "pm8010.dtsi"
 #include "pm8550.dtsi"
 #include "pm8550b.dtsi"
diff --git a/arch/arm64/boot/dts/qcom/sm8650-mtp.dts b/arch/arm64/boot/dts/qcom/sm8650-mtp.dts
index f3ed42f81b0b..4a164e45f45b 100644
--- a/arch/arm64/boot/dts/qcom/sm8650-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/sm8650-mtp.dts
@@ -7,6 +7,7 @@
 
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sm8650.dtsi"
+#include "sm8650-gunyah.dtsi"
 #include "pm8010.dtsi"
 #include "pm8550.dtsi"
 #include "pm8550b.dtsi"
diff --git a/arch/arm64/boot/dts/qcom/sm8650-qrd.dts b/arch/arm64/boot/dts/qcom/sm8650-qrd.dts
index 11c58a4aba5c..1cc2c339c754 100644
--- a/arch/arm64/boot/dts/qcom/sm8650-qrd.dts
+++ b/arch/arm64/boot/dts/qcom/sm8650-qrd.dts
@@ -8,6 +8,7 @@
 #include <dt-bindings/leds/common.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "sm8650.dtsi"
+#include "sm8650-gunyah.dtsi"
 #include "pm8010.dtsi"
 #include "pm8550.dtsi"
 #include "pm8550b.dtsi"
diff --git a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
index 789da3ad2d6c..af434a9d0c64 100644
--- a/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
+++ b/arch/arm64/boot/dts/qcom/sm8650-valve-deckard.dts
@@ -18,27 +18,6 @@
 #include "pm8550vs.dtsi"
 #include "pmk8550.dtsi"
 
-/* Remove nodes */
-/delete-node/ &ipa;
-/delete-node/ &gpu_zap_shader;
-/delete-node/ &lpass_wsa2macro;
-/delete-node/ &lpass_rxmacro;
-/delete-node/ &lpass_txmacro;
-/delete-node/ &lpass_wsamacro;
-/delete-node/ &lpass_vamacro;
-/delete-node/ &lpass_tlmm;
-/delete-node/ &remoteproc_adsp;
-/delete-node/ &remoteproc_cdsp;
-/delete-node/ &remoteproc_mpss;
-/delete-node/ &reserved_memory;
-/delete-node/ &smp2p_adsp;
-/delete-node/ &smp2p_cdsp;
-/delete-node/ &smp2p_modem;
-/delete-node/ &swr0;
-/delete-node/ &swr1;
-/delete-node/ &swr2;
-/delete-node/ &swr3;
-
 / {
 	model = "Valve Deckard";
 	compatible = "valve,deckard", "qcom,sm8650";
diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
index ad4d2d3cf482..4f89e77c70af 100644
--- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
@@ -26,7 +26,6 @@
 #include <dt-bindings/reset/qcom,sm8650-gpucc.h>
 #include <dt-bindings/soc/qcom,gpr.h>
 #include <dt-bindings/soc/qcom,rpmh-rsc.h>
-#include <dt-bindings/sound/qcom,q6dsp-lpass-ports.h>
 #include <dt-bindings/thermal/thermal.h>
 
 / {
@@ -1714,290 +1713,6 @@ cluster_pd: power-domain-cluster {
 		};
 	};
 
-	reserved_memory: reserved-memory {
-		#address-cells = <2>;
-		#size-cells = <2>;
-		ranges;
-
-		hyp_mem: hyp@80000000 {
-			reg = <0 0x80000000 0 0xe00000>;
-			no-map;
-		};
-
-		cpusys_vm_mem: cpusys-vm@80e00000 {
-			reg = <0 0x80e00000 0 0x400000>;
-			no-map;
-		};
-
-		/* Merged xbl_dtlog, xbl_ramdump and aop_image regions */
-		xbl_dt_log_merged_mem: xbl-dt-log-merged@81a00000 {
-			reg = <0 0x81a00000 0 0x260000>;
-			no-map;
-		};
-
-		aop_cmd_db_mem: aop-cmd-db@81c60000 {
-			compatible = "qcom,cmd-db";
-			reg = <0 0x81c60000 0 0x20000>;
-			no-map;
-		};
-
-		/* Merged aop_config, tme_crash_dump, tme_log, uefi_log, and chipinfo regions */
-		aop_tme_uefi_merged_mem: aop-tme-uefi-merged@81c80000 {
-			reg = <0 0x81c80000 0 0x75000>;
-			no-map;
-		};
-
-		/* Secdata region can be reused by apps */
-
-		smem: smem@81d00000 {
-			compatible = "qcom,smem";
-			reg = <0 0x81d00000 0 0x200000>;
-			hwlocks = <&tcsr_mutex 3>;
-			no-map;
-		};
-
-		adsp_mhi_mem: adsp-mhi@81f00000 {
-			reg = <0 0x81f00000 0 0x20000>;
-			no-map;
-		};
-
-		pvmfw_mem: pvmfw@824a0000 {
-			reg = <0 0x824a0000 0 0x100000>;
-			no-map;
-		};
-
-		global_sync_mem: global-sync@82600000 {
-			reg = <0 0x82600000 0 0x100000>;
-			no-map;
-		};
-
-		tz_stat_mem: tz-stat@82700000 {
-			reg = <0 0x82700000 0 0x100000>;
-			no-map;
-		};
-
-		qdss_mem: qdss@82800000 {
-			reg = <0 0x82800000 0 0x2000000>;
-			no-map;
-		};
-
-		qlink_logging_mem: qlink-logging@84800000 {
-			reg = <0 0x84800000 0 0x200000>;
-			no-map;
-		};
-
-		mpss_dsm_mem: mpss-dsm@86b00000 {
-			reg = <0 0x86b00000 0 0x4900000>;
-			no-map;
-		};
-
-		mpss_dsm_mem_2: mpss-dsm-2@8b400000 {
-			reg = <0 0x8b400000 0 0x800000>;
-			no-map;
-		};
-
-		mpss_mem: mpss@8bc00000 {
-			reg = <0 0x8bc00000 0 0xf400000>;
-			no-map;
-		};
-
-		q6_mpss_dtb_mem: q6-mpss-dtb@9b000000 {
-			reg = <0 0x9b000000 0 0x80000>;
-			no-map;
-		};
-
-		ipa_fw_mem: ipa-fw@9b080000 {
-			reg = <0 0x9b080000 0 0x10000>;
-			no-map;
-		};
-
-		ipa_gsi_mem: ipa-gsi@9b090000 {
-			reg = <0 0x9b090000 0 0xa000>;
-			no-map;
-		};
-
-		gpu_micro_code_mem: gpu-micro-code@9b09a000 {
-			reg = <0 0x9b09a000 0 0x2000>;
-			no-map;
-		};
-
-		spss_region_mem: spss@9b0a0000 {
-			reg = <0 0x9b0a0000 0 0x1e0000>;
-			no-map;
-		};
-
-		/* First part of the "SPU secure shared memory" region */
-		spu_tz_shared_mem: spu-tz-shared@9b280000 {
-			reg = <0 0x9b280000 0 0x60000>;
-			no-map;
-		};
-
-		/* Second part of the "SPU secure shared memory" region */
-		spu_modem_shared_mem: spu-modem-shared@9b2e0000 {
-			reg = <0 0x9b2e0000 0 0x20000>;
-			no-map;
-		};
-
-		camera_mem: camera@9b300000 {
-			reg = <0 0x9b300000 0 0x800000>;
-			no-map;
-		};
-
-		video_mem: video@9bb00000 {
-			reg = <0 0x9bb00000 0 0x800000>;
-			no-map;
-		};
-
-		cvp_mem: cvp@9c300000 {
-			reg = <0 0x9c300000 0 0x700000>;
-			no-map;
-		};
-
-		cdsp_mem: cdsp@9ca00000 {
-			reg = <0 0x9ca00000 0 0x1400000>;
-			no-map;
-		};
-
-		q6_cdsp_dtb_mem: q6-cdsp-dtb@9de00000 {
-			reg = <0 0x9de00000 0 0x80000>;
-			no-map;
-		};
-
-		q6_adsp_dtb_mem: q6-adsp-dtb@9de80000 {
-			reg = <0 0x9de80000 0 0x80000>;
-			no-map;
-		};
-
-		adspslpi_mem: adspslpi@9df00000 {
-			reg = <0 0x9df00000 0 0x4080000>;
-			no-map;
-		};
-
-		rmtfs_mem: rmtfs@d7c00000 {
-			compatible = "qcom,rmtfs-mem";
-			reg = <0 0xd7c00000 0 0x400000>;
-			no-map;
-
-			qcom,client-id = <1>;
-			qcom,vmid = <QCOM_SCM_VMID_MSS_MSA>;
-		};
-
-		/* Merged tz_reserved, xbl_sc, cpucp_fw and qtee regions */
-		tz_merged_mem: tz-merged@d8000000 {
-			reg = <0 0xd8000000 0 0x800000>;
-			no-map;
-		};
-
-		hwfence_shbuf: hwfence-shbuf@e6440000 {
-			reg = <0 0xe6440000 0 0x2dd000>;
-			no-map;
-		};
-
-		trust_ui_vm_mem: trust-ui-vm@f3800000 {
-			reg = <0 0xf3800000 0 0x4400000>;
-			no-map;
-		};
-
-		oem_vm_mem: oem-vm@f7c00000 {
-			reg = <0 0xf7c00000 0 0x4c00000>;
-			no-map;
-		};
-
-		llcc_lpi_mem: llcc-lpi@ff800000 {
-			reg = <0 0xff800000 0 0x600000>;
-			no-map;
-		};
-	};
-
-	smp2p_adsp: smp2p-adsp {
-		compatible = "qcom,smp2p";
-
-		interrupts-extended = <&ipcc IPCC_CLIENT_LPASS
-					     IPCC_MPROC_SIGNAL_SMP2P
-					     IRQ_TYPE_EDGE_RISING>;
-
-		mboxes = <&ipcc IPCC_CLIENT_LPASS
-				IPCC_MPROC_SIGNAL_SMP2P>;
-
-		qcom,smem = <443>, <429>;
-		qcom,local-pid = <0>;
-		qcom,remote-pid = <2>;
-
-		smp2p_adsp_out: master-kernel {
-			qcom,entry-name = "master-kernel";
-			#qcom,smem-state-cells = <1>;
-		};
-
-		smp2p_adsp_in: slave-kernel {
-			qcom,entry-name = "slave-kernel";
-			interrupt-controller;
-			#interrupt-cells = <2>;
-		};
-	};
-
-	smp2p_cdsp: smp2p-cdsp {
-		compatible = "qcom,smp2p";
-
-		interrupts-extended = <&ipcc IPCC_CLIENT_CDSP
-					     IPCC_MPROC_SIGNAL_SMP2P
-					     IRQ_TYPE_EDGE_RISING>;
-
-		mboxes = <&ipcc IPCC_CLIENT_CDSP
-				IPCC_MPROC_SIGNAL_SMP2P>;
-
-		qcom,smem = <94>, <432>;
-		qcom,local-pid = <0>;
-		qcom,remote-pid = <5>;
-
-		smp2p_cdsp_out: master-kernel {
-			qcom,entry-name = "master-kernel";
-			#qcom,smem-state-cells = <1>;
-		};
-
-		smp2p_cdsp_in: slave-kernel {
-			qcom,entry-name = "slave-kernel";
-			interrupt-controller;
-			#interrupt-cells = <2>;
-		};
-	};
-
-	smp2p_modem: smp2p-modem {
-		compatible = "qcom,smp2p";
-
-		interrupts-extended = <&ipcc IPCC_CLIENT_MPSS
-					     IPCC_MPROC_SIGNAL_SMP2P
-					     IRQ_TYPE_EDGE_RISING>;
-
-		mboxes = <&ipcc IPCC_CLIENT_MPSS
-				IPCC_MPROC_SIGNAL_SMP2P>;
-
-		qcom,smem = <435>, <428>;
-		qcom,local-pid = <0>;
-		qcom,remote-pid = <1>;
-
-		smp2p_modem_out: master-kernel {
-			qcom,entry-name = "master-kernel";
-			#qcom,smem-state-cells = <1>;
-		};
-
-		smp2p_modem_in: slave-kernel {
-			qcom,entry-name = "slave-kernel";
-			interrupt-controller;
-			#interrupt-cells = <2>;
-		};
-
-		ipa_smp2p_out: ipa-ap-to-modem {
-			qcom,entry-name = "ipa";
-			#qcom,smem-state-cells = <1>;
-		};
-
-		ipa_smp2p_in: ipa-modem-to-ap {
-			qcom,entry-name = "ipa";
-			interrupt-controller;
-			#interrupt-cells = <2>;
-		};
-	};
-
 	soc: soc@0 {
 		compatible = "simple-bus";
 
@@ -4220,10 +3935,6 @@ gpu: gpu@3d00000 {
 
 			status = "disabled";
 
-			gpu_zap_shader: zap-shader {
-				memory-region = <&gpu_micro_code_mem>;
-			};
-
 			/* Speedbin needs more work on A740+, keep only lower freqs */
 			gpu_opp_table: opp-table {
 				compatible = "operating-points-v2-adreno",
@@ -4417,268 +4128,25 @@ adreno_smmu: iommu@3da0000 {
 			dma-coherent;
 		};
 
-		ipa: ipa@3f40000 {
-			compatible = "qcom,sm8650-ipa", "qcom,sm8550-ipa";
-
-			iommus = <&apps_smmu 0x4a0 0x0>,
-				 <&apps_smmu 0x4a2 0x0>;
-			reg = <0 0x3f40000 0 0x10000>,
-			      <0 0x3f50000 0 0x5000>,
-			      <0 0x3e04000 0 0xfc000>;
-			reg-names = "ipa-reg",
-				    "ipa-shared",
-				    "gsi";
-
-			interrupts-extended = <&intc GIC_SPI 654 IRQ_TYPE_EDGE_RISING 0>,
-					      <&intc GIC_SPI 432 IRQ_TYPE_LEVEL_HIGH 0>,
-					      <&ipa_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
-					      <&ipa_smp2p_in 1 IRQ_TYPE_EDGE_RISING>;
-			interrupt-names = "ipa",
-					  "gsi",
-					  "ipa-clock-query",
-					  "ipa-setup-ready";
-
-			clocks = <&rpmhcc RPMH_IPA_CLK>;
-			clock-names = "core";
-
-			interconnects = <&aggre2_noc MASTER_IPA QCOM_ICC_TAG_ALWAYS
-					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
-					<&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
-					 &config_noc SLAVE_IPA_CFG QCOM_ICC_TAG_ACTIVE_ONLY>;
-			interconnect-names = "memory",
-					     "config";
-
-			qcom,qmp = <&aoss_qmp>;
-
-			qcom,smem-states = <&ipa_smp2p_out 0>,
-					   <&ipa_smp2p_out 1>;
-			qcom,smem-state-names = "ipa-clock-enabled-valid",
-						"ipa-clock-enabled";
-
-			qcom,gsi-loader = "self";
-			memory-region = <&ipa_fw_mem>;
-
-			sram = <&ipa_modem_tables>;
-
-			status = "disabled";
-		};
-
-		remoteproc_mpss: remoteproc@4080000 {
-			compatible = "qcom,sm8650-mpss-pas";
-			reg = <0x0 0x04080000 0x0 0x10000>;
-
-			interrupts-extended = <&intc GIC_SPI 264 IRQ_TYPE_EDGE_RISING 0>,
-					      <&smp2p_modem_in 0 IRQ_TYPE_EDGE_RISING>,
-					      <&smp2p_modem_in 1 IRQ_TYPE_EDGE_RISING>,
-					      <&smp2p_modem_in 2 IRQ_TYPE_EDGE_RISING>,
-					      <&smp2p_modem_in 3 IRQ_TYPE_EDGE_RISING>,
-					      <&smp2p_modem_in 7 IRQ_TYPE_EDGE_RISING>;
-			interrupt-names = "wdog",
-					  "fatal",
-					  "ready",
-					  "handover",
-					  "stop-ack",
-					  "shutdown-ack";
-
-			clocks = <&rpmhcc RPMH_CXO_CLK>;
-			clock-names = "xo";
-
-			interconnects = <&mc_virt MASTER_LLCC QCOM_ICC_TAG_ALWAYS
-					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
-
-			power-domains = <&rpmhpd RPMHPD_CX>,
-					<&rpmhpd RPMHPD_MSS>;
-			power-domain-names = "cx",
-					     "mss";
-
-			memory-region = <&mpss_mem>, <&q6_mpss_dtb_mem>,
-					<&mpss_dsm_mem>, <&mpss_dsm_mem_2>,
-					<&qlink_logging_mem>;
-
-			qcom,qmp = <&aoss_qmp>;
-
-			qcom,smem-states = <&smp2p_modem_out 0>;
-			qcom,smem-state-names = "stop";
-
-			status = "disabled";
-
-			glink-edge {
-				interrupts-extended = <&ipcc IPCC_CLIENT_MPSS
-							     IPCC_MPROC_SIGNAL_GLINK_QMP
-							     IRQ_TYPE_EDGE_RISING>;
-
-				mboxes = <&ipcc IPCC_CLIENT_MPSS
-						IPCC_MPROC_SIGNAL_GLINK_QMP>;
-
-				qcom,remote-pid = <1>;
-
-				label = "mpss";
-			};
-		};
-
-		remoteproc_adsp: remoteproc@6800000 {
-			compatible = "qcom,sm8650-adsp-pas";
-			reg = <0x0 0x06800000 0x0 0x10000>;
-
-			interrupts-extended = <&pdc 6 IRQ_TYPE_EDGE_RISING>,
-					      <&smp2p_adsp_in 0 IRQ_TYPE_EDGE_RISING>,
-					      <&smp2p_adsp_in 1 IRQ_TYPE_EDGE_RISING>,
-					      <&smp2p_adsp_in 2 IRQ_TYPE_EDGE_RISING>,
-					      <&smp2p_adsp_in 3 IRQ_TYPE_EDGE_RISING>;
-			interrupt-names = "wdog",
-					  "fatal",
-					  "ready",
-					  "handover",
-					  "stop-ack";
-
-			clocks = <&rpmhcc RPMH_CXO_CLK>;
-			clock-names = "xo";
-
-			interconnects = <&lpass_lpicx_noc MASTER_LPASS_PROC QCOM_ICC_TAG_ALWAYS
-					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
-
-			power-domains = <&rpmhpd RPMHPD_LCX>,
-					<&rpmhpd RPMHPD_LMX>;
-			power-domain-names = "lcx",
-					     "lmx";
-
-			memory-region = <&adspslpi_mem>, <&q6_adsp_dtb_mem>;
-
-			qcom,qmp = <&aoss_qmp>;
-
-			qcom,smem-states = <&smp2p_adsp_out 0>;
-			qcom,smem-state-names = "stop";
-
-			status = "disabled";
-
-			glink-edge {
-				interrupts-extended = <&ipcc IPCC_CLIENT_LPASS
-							     IPCC_MPROC_SIGNAL_GLINK_QMP
-							     IRQ_TYPE_EDGE_RISING>;
-
-				mboxes = <&ipcc IPCC_CLIENT_LPASS
-						IPCC_MPROC_SIGNAL_GLINK_QMP>;
-
-				qcom,remote-pid = <2>;
-
-				label = "lpass";
-
-				fastrpc {
-					compatible = "qcom,fastrpc";
-
-					qcom,glink-channels = "fastrpcglink-apps-dsp";
-
-					label = "adsp";
-
-					qcom,non-secure-domain;
-
-					#address-cells = <1>;
-					#size-cells = <0>;
-
-					compute-cb@3 {
-						compatible = "qcom,fastrpc-compute-cb";
-						reg = <3>;
-
-						iommus = <&apps_smmu 0x1003 0x80>,
-							 <&apps_smmu 0x1043 0x20>;
-						dma-coherent;
-					};
-
-					compute-cb@4 {
-						compatible = "qcom,fastrpc-compute-cb";
-						reg = <4>;
-
-						iommus = <&apps_smmu 0x1004 0x80>,
-							 <&apps_smmu 0x1044 0x20>;
-						dma-coherent;
-					};
-
-					compute-cb@5 {
-						compatible = "qcom,fastrpc-compute-cb";
-						reg = <5>;
-
-						iommus = <&apps_smmu 0x1005 0x80>,
-							 <&apps_smmu 0x1045 0x20>;
-						dma-coherent;
-					};
-
-					compute-cb@6 {
-						compatible = "qcom,fastrpc-compute-cb";
-						reg = <6>;
-
-						iommus = <&apps_smmu 0x1006 0x80>,
-							 <&apps_smmu 0x1046 0x20>;
-						dma-coherent;
-					};
-
-					compute-cb@7 {
-						compatible = "qcom,fastrpc-compute-cb";
-						reg = <7>;
-
-						iommus = <&apps_smmu 0x1007 0x40>,
-							 <&apps_smmu 0x1067 0x0>,
-							 <&apps_smmu 0x1087 0x0>;
-						dma-coherent;
-					};
-				};
-
-				gpr {
-					compatible = "qcom,gpr";
-					qcom,glink-channels = "adsp_apps";
-					qcom,domain = <GPR_DOMAIN_ID_ADSP>;
-					qcom,intents = <512 20>;
-					#address-cells = <1>;
-					#size-cells = <0>;
-
-					q6apm: service@1 {
-						compatible = "qcom,q6apm";
-						reg = <GPR_APM_MODULE_IID>;
-						#sound-dai-cells = <0>;
-						qcom,protection-domain = "avs/audio",
-									 "msm/adsp/audio_pd";
-
-						q6apmbedai: bedais {
-							compatible = "qcom,q6apm-lpass-dais";
-							#sound-dai-cells = <1>;
-						};
-
-						q6apmdai: dais {
-							compatible = "qcom,q6apm-dais";
-							iommus = <&apps_smmu 0x1001 0x80>,
-								 <&apps_smmu 0x1061 0x0>;
-						};
-					};
-
-					q6prm: service@2 {
-						compatible = "qcom,q6prm";
-						reg = <GPR_PRM_MODULE_IID>;
-						qcom,protection-domain = "avs/audio",
-									 "msm/adsp/audio_pd";
-
-						q6prmcc: clock-controller {
-							compatible = "qcom,q6prm-lpass-clocks";
-							#clock-cells = <2>;
-						};
-					};
-				};
-			};
-		};
-
 		lpass_wsa2macro: codec@6aa0000 {
 			compatible = "qcom,sm8650-lpass-wsa-macro", "qcom,sm8550-lpass-wsa-macro";
 			reg = <0 0x06aa0000 0 0x1000>;
-			clocks = <&q6prmcc LPASS_CLK_ID_WSA2_CORE_TX_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
-				 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
-				 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+
+			clocks = <&lpass_audiocc LPASS_AUDIO_CC_WSA2_MCLK_CLK>,
+				 <&lpass_audiocc LPASS_AUDIO_CC_TX_MCLK_WSA2_CLK>,
 				 <&lpass_vamacro>;
 			clock-names = "mclk",
 				      "macro",
-				      "dcodec",
 				      "fsgen";
 
+			power-domains = <&lpass_hm LPASS_CORE_HM_GDSC>,
+					<&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
+			power-domain-names = "macro",
+					     "dcodec";
 			#clock-cells = <0>;
 			clock-output-names = "wsa2-mclk";
 			#sound-dai-cells = <1>;
+			status = "disabled";
 		};
 
 		swr3: soundwire@6ab0000 {
@@ -4714,18 +4182,23 @@ swr3: soundwire@6ab0000 {
 		lpass_rxmacro: codec@6ac0000 {
 			compatible = "qcom,sm8650-lpass-rx-macro", "qcom,sm8550-lpass-rx-macro";
 			reg = <0 0x06ac0000 0 0x1000>;
-			clocks = <&q6prmcc LPASS_CLK_ID_RX_CORE_TX_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
-				 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
-				 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+
+			clocks = <&lpass_audiocc LPASS_AUDIO_CC_RX_MCLK_CLK>,
+				 <&lpass_audiocc LPASS_AUDIO_CC_TX_MCLK_RX_CLK>,
 				 <&lpass_vamacro>;
 			clock-names = "mclk",
 				      "macro",
-				      "dcodec",
 				      "fsgen";
 
+			power-domains = <&lpass_hm LPASS_CORE_HM_GDSC>,
+					<&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
+			power-domain-names = "macro",
+					     "dcodec";
+
 			#clock-cells = <0>;
 			clock-output-names = "mclk";
 			#sound-dai-cells = <1>;
+			status = "disabled";
 		};
 
 		swr1: soundwire@6ad0000 {
@@ -4761,35 +4234,41 @@ swr1: soundwire@6ad0000 {
 		lpass_txmacro: codec@6ae0000 {
 			compatible = "qcom,sm8650-lpass-tx-macro", "qcom,sm8550-lpass-tx-macro";
 			reg = <0 0x06ae0000 0 0x1000>;
-			clocks = <&q6prmcc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
-				 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
-				 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+
+			clocks = <&lpass_aon LPASS_AON_CC_TX_MCLK_CLK>,
 				 <&lpass_vamacro>;
 			clock-names = "mclk",
-				      "macro",
-				      "dcodec",
 				      "fsgen";
 
+			power-domains = <&lpass_hm LPASS_CORE_HM_GDSC>,
+					<&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
+			power-domain-names = "macro",
+					     "dcodec";
 			#clock-cells = <0>;
 			clock-output-names = "mclk";
 			#sound-dai-cells = <1>;
+			status = "disabled";
 		};
 
 		lpass_wsamacro: codec@6b00000 {
 			compatible = "qcom,sm8650-lpass-wsa-macro", "qcom,sm8550-lpass-wsa-macro";
 			reg = <0 0x06b00000 0 0x1000>;
-			clocks = <&q6prmcc LPASS_CLK_ID_WSA_CORE_TX_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
-				 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
-				 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
+
+			clocks = <&lpass_audiocc LPASS_AUDIO_CC_WSA_MCLK_CLK>,
+				 <&lpass_audiocc LPASS_AUDIO_CC_TX_MCLK_WSA_CLK>,
 				 <&lpass_vamacro>;
 			clock-names = "mclk",
 				      "macro",
-				      "dcodec",
 				      "fsgen";
 
+			power-domains = <&lpass_hm LPASS_CORE_HM_GDSC>,
+					<&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
+			power-domain-names = "macro",
+					     "dcodec";
 			#clock-cells = <0>;
 			clock-output-names = "mclk";
 			#sound-dai-cells = <1>;
+			status = "disabled";
 		};
 
 		swr0: soundwire@6b10000 {
@@ -4875,16 +4354,19 @@ swr2: soundwire@6d30000 {
 		lpass_vamacro: codec@6d44000 {
 			compatible = "qcom,sm8650-lpass-va-macro", "qcom,sm8550-lpass-va-macro";
 			reg = <0 0x06d44000 0 0x1000>;
-			clocks = <&q6prmcc LPASS_CLK_ID_TX_CORE_MCLK LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
-				 <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
-				 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
-			clock-names = "mclk",
-				      "macro",
-				      "dcodec";
+
+			clocks = <&lpass_aon LPASS_AON_CC_TX_MCLK_CLK>;
+			clock-names = "mclk";
+
+			power-domains = <&lpass_hm LPASS_CORE_HM_GDSC>,
+					<&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
+			power-domain-names = "macro",
+					     "dcodec";
 
 			#clock-cells = <0>;
 			clock-output-names = "fsgen";
 			#sound-dai-cells = <1>;
+			status = "disabled";
 		};
 
 		lpass_aon: clock-controller@6e00000 {
@@ -4908,14 +4390,20 @@ lpass_tlmm: pinctrl@6e80000 {
 			compatible = "qcom,sm8650-lpass-lpi-pinctrl";
 			reg = <0 0x06e80000 0 0x20000>;
 
-			clocks = <&q6prmcc LPASS_HW_MACRO_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>,
-				 <&q6prmcc LPASS_HW_DCODEC_VOTE LPASS_CLK_ATTRIBUTE_COUPLE_NO>;
-			clock-names = "core", "audio";
+			clocks = <&lpass_core LPASS_CORE_CC_CORE_CLK>;
+			clock-names = "core";
+
+			power-domains = <&lpass_hm LPASS_CORE_HM_GDSC>,
+					<&lpass_aon LPASS_AON_CC_LPASS_AUDIO_HM_GDSC>;
+			power-domain-names = "core",
+					     "audio";
 
 			gpio-controller;
 			#gpio-cells = <2>;
 			gpio-ranges = <&lpass_tlmm 0 0 23>;
 
+			status = "disabled";
+
 			tx_swr_active: tx-swr-active-state {
 				clk-pins {
 					pins = "gpio0";
@@ -7889,182 +7377,6 @@ nsp_noc: interconnect@320c0000 {
 
 			#interconnect-cells = <2>;
 		};
-
-		remoteproc_cdsp: remoteproc@32300000 {
-			compatible = "qcom,sm8650-cdsp-pas";
-			reg = <0x0 0x32300000 0x0 0x10000>;
-
-			interrupts-extended = <&intc GIC_SPI 578 IRQ_TYPE_EDGE_RISING 0>,
-					      <&smp2p_cdsp_in 0 IRQ_TYPE_EDGE_RISING>,
-					      <&smp2p_cdsp_in 1 IRQ_TYPE_EDGE_RISING>,
-					      <&smp2p_cdsp_in 2 IRQ_TYPE_EDGE_RISING>,
-					      <&smp2p_cdsp_in 3 IRQ_TYPE_EDGE_RISING>;
-			interrupt-names = "wdog",
-					  "fatal",
-					  "ready",
-					  "handover",
-					  "stop-ack";
-
-			clocks = <&rpmhcc RPMH_CXO_CLK>;
-			clock-names = "xo";
-
-			interconnects = <&nsp_noc MASTER_CDSP_PROC QCOM_ICC_TAG_ALWAYS
-					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
-
-			power-domains = <&rpmhpd RPMHPD_CX>,
-					<&rpmhpd RPMHPD_MXC>,
-					<&rpmhpd RPMHPD_NSP>;
-			power-domain-names = "cx",
-					     "mxc",
-					     "nsp";
-
-			memory-region = <&cdsp_mem>, <&q6_cdsp_dtb_mem>, <&global_sync_mem>;
-
-			qcom,qmp = <&aoss_qmp>;
-
-			qcom,smem-states = <&smp2p_cdsp_out 0>;
-			qcom,smem-state-names = "stop";
-
-			status = "disabled";
-
-			glink-edge {
-				interrupts-extended = <&ipcc IPCC_CLIENT_CDSP
-							     IPCC_MPROC_SIGNAL_GLINK_QMP
-							     IRQ_TYPE_EDGE_RISING>;
-
-				mboxes = <&ipcc IPCC_CLIENT_CDSP
-						IPCC_MPROC_SIGNAL_GLINK_QMP>;
-
-				qcom,remote-pid = <5>;
-
-				label = "cdsp";
-
-				fastrpc {
-					compatible = "qcom,fastrpc";
-
-					qcom,glink-channels = "fastrpcglink-apps-dsp";
-
-					label = "cdsp";
-
-					qcom,non-secure-domain;
-
-					#address-cells = <1>;
-					#size-cells = <0>;
-
-					compute-cb@1 {
-						compatible = "qcom,fastrpc-compute-cb";
-						reg = <1>;
-
-						iommus = <&apps_smmu 0x1961 0x0>,
-							 <&apps_smmu 0x0c01 0x20>,
-							 <&apps_smmu 0x19c1 0x0>;
-						dma-coherent;
-					};
-
-					compute-cb@2 {
-						compatible = "qcom,fastrpc-compute-cb";
-						reg = <2>;
-
-						iommus = <&apps_smmu 0x1962 0x0>,
-							 <&apps_smmu 0x0c02 0x20>,
-							 <&apps_smmu 0x19c2 0x0>;
-						dma-coherent;
-					};
-
-					compute-cb@3 {
-						compatible = "qcom,fastrpc-compute-cb";
-						reg = <3>;
-
-						iommus = <&apps_smmu 0x1963 0x0>,
-							 <&apps_smmu 0x0c03 0x20>,
-							 <&apps_smmu 0x19c3 0x0>;
-						dma-coherent;
-					};
-
-					compute-cb@4 {
-						compatible = "qcom,fastrpc-compute-cb";
-						reg = <4>;
-
-						iommus = <&apps_smmu 0x1964 0x0>,
-							 <&apps_smmu 0x0c04 0x20>,
-							 <&apps_smmu 0x19c4 0x0>;
-						dma-coherent;
-					};
-
-					compute-cb@5 {
-						compatible = "qcom,fastrpc-compute-cb";
-						reg = <5>;
-
-						iommus = <&apps_smmu 0x1965 0x0>,
-							 <&apps_smmu 0x0c05 0x20>,
-							 <&apps_smmu 0x19c5 0x0>;
-						dma-coherent;
-					};
-
-					compute-cb@6 {
-						compatible = "qcom,fastrpc-compute-cb";
-						reg = <6>;
-
-						iommus = <&apps_smmu 0x1966 0x0>,
-							 <&apps_smmu 0x0c06 0x20>,
-							 <&apps_smmu 0x19c6 0x0>;
-						dma-coherent;
-					};
-
-					compute-cb@7 {
-						compatible = "qcom,fastrpc-compute-cb";
-						reg = <7>;
-
-						iommus = <&apps_smmu 0x1967 0x0>,
-							 <&apps_smmu 0x0c07 0x20>,
-							 <&apps_smmu 0x19c7 0x0>;
-						dma-coherent;
-					};
-
-					compute-cb@8 {
-						compatible = "qcom,fastrpc-compute-cb";
-						reg = <8>;
-
-						iommus = <&apps_smmu 0x1968 0x0>,
-							 <&apps_smmu 0x0c08 0x20>,
-							 <&apps_smmu 0x19c8 0x0>;
-						dma-coherent;
-					};
-
-					/* note: secure cb9 in downstream */
-
-					compute-cb@12 {
-						compatible = "qcom,fastrpc-compute-cb";
-						reg = <12>;
-
-						iommus = <&apps_smmu 0x196c 0x0>,
-							 <&apps_smmu 0x0c0c 0x20>,
-							 <&apps_smmu 0x19cc 0x0>;
-						dma-coherent;
-					};
-
-					compute-cb@13 {
-						compatible = "qcom,fastrpc-compute-cb";
-						reg = <13>;
-
-						iommus = <&apps_smmu 0x196d 0x0>,
-							 <&apps_smmu 0x0c0d 0x20>,
-							 <&apps_smmu 0x19cd 0x0>;
-						dma-coherent;
-					};
-
-					compute-cb@14 {
-						compatible = "qcom,fastrpc-compute-cb";
-						reg = <14>;
-
-						iommus = <&apps_smmu 0x196e 0x0>,
-							 <&apps_smmu 0x0c0e 0x20>,
-							 <&apps_smmu 0x19ce 0x0>;
-						dma-coherent;
-					};
-				};
-			};
-		};
 	};
 
 	thermal-zones {

-- 
2.34.1

