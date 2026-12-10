Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905167;
	b=BwV/OgETZ8u63FPsIgTUS2hfrBlOsh+P5TVJCgOk+N/NjafCeQm5TVyIW2IJ+tMfSGAx
	 Lne04fpip9cimnlZidQ6IlNxkGzqeiNf8H/M+t8whbYQQgFiSTzYGM+Aa8MncvQkA1J3o
	 jKH41Rn3W54nKd7OtBihkqCDKkBHu9kzh1ZOw5pUnzrTfbtY3vrEODfvCNzpQr2J+Vklq
	 5DK8i4qexxqtK7I2mqth0kVFFBOlhccAPpwci6yXyKyPBOiNCIUW4aDiyF3PcQYZvnDGT
	 ZnbEkXrhCBdTVafTeHgMi3xdJ3KB6jEZ4UVRufY+p9vSsLlJHW/SBWWmtFsHt/ThifQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905167;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BUpLxZ5GvQ1o5ZTilYCarBR7czQ6h6jDMSZO1bIQ0cg=;
	b=wISOQM9t4NwY3pbsYSKkrWqAXw9/ySOW0zAm72HqNRb3LD1gSPgQR2epZBypNp9+4ZYz
	 kKEwCxv9tOj7VQDQOuw21WFL9NSDozzYXoZ0VsdibEaeCu0/UNLMeTdz6eEBu4itaeEM/
	 gb1Kd7Q9pk32Nul5CRYMZqvfISWiFfUvfjTLCVGSxIoAc68bu23hnFBUfQL33aGopQdZO
	 SXojxEViP/iuhA3ALIlrgBR59b6ttA3mFt5Rdnz2vCgqjqjS2U1uJpwN63BSlghphdV86
	 TAntqH+5XjZoK60A1DuxXTuUWX+RD7Ind1CUrChkCiB4ko5R2AGvyMazKqXqJ7NLRAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gPwamXfP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QKLCTYjY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E51606A331
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E51606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gPwamXfP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QKLCTYjY
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7Nmd4097726
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:19:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=BUpLxZ5GvQ1o5ZTilYCarB
	R7czQ6h6jDMSZO1bIQ0cg=; b=gPwamXfPynWaQ+P4lhXDnnC5TB0UF4estgM0nl
	y1sONEK9ZzRrQJi2F8NqsIj3Me+0iKx2SdetFwqm+0X0lFpgkJxrmLN13M8Oyj4e
	l7masBoXY1qVPZxc+ywx0qGhzmUUH7BjO6o/pwWS1ifS31T7GP3sfM6h41Phu5ro
	AuMbR34nTvCxkRA6lr1e2C2NhCFAaSwuBKl5kppghfml67+BoxWf3fiZ+w6D1+QB
	m+zNNfBdtMIY5kQF8BUgFbwzaJ19B51Er5uyK/ceijqHyRcR/03ID+LxciElb9mF
	oupYwzvOHMDLI04d3JHcS6jNtm4UklFki7R1tfK2zCbIB/Qg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqngh4be-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:19:26 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f20fbb4420so9151105ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796905165; x=1797509965; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BUpLxZ5GvQ1o5ZTilYCarBR7czQ6h6jDMSZO1bIQ0cg=;
        b=QKLCTYjY0RrNpwowq/9G6hoJcUcnWRVvIHJ9cofhbtXV9o2nsc13FQTM8ElIPxPfXg
         T+vma5mNwUy7MrXWzcxF6BBivWdiZ1srFZoKOVnjrgSvuKxPYrchCLtlmdUg57oNctmN
         JDyIJi1O2xSKd27/9PkJkk2rhlKVL1MVGURZFGB0HwCD+r3lDD2Am1WHtEHsYaFRz7qD
         szmbTDLimtYQhWAjXc0DblkDI178hFFU6cQMnSrvsafP+ycho5Wr5QQ7cgpR9pWZC/Gz
         F47uAyhd03INbJyxQLNFMXmHIdut6DS9dCJJnlYs8b4sZSbaH8RxayIPHuxR7H1Ak9Go
         YACQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905165; x=1797509965;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BUpLxZ5GvQ1o5ZTilYCarBR7czQ6h6jDMSZO1bIQ0cg=;
        b=FcNU+GYfa3m5gYpJ3f/fNRWV8qMCHAcGMVJwhuxXoi7mJ6jn7Ci6m56YxCo7XDn1IG
         kzBQICCv+jEXL9/awZ7ZUxE55IQ7uEev4j/+Ddj7jfDY1hxV4OR08kt4hIF5sxJTrmV4
         BzwxGxVKbyANkU/XMClf7vdAJQuIgUjFrzealLkyLxUiBtYdIn6UxBw8EqDY+O2DdBnj
         LdAUATh1RBhQ225Dezaz6k2Z5tX1JP0NbkGWK5fqNOVxuFDltqgqdlX/SBOb+F+32zC4
         j1OnkLqJe+4X9+Jnofvb5/QiVh7PdDdWsVwDIgYZBIEHHs3GoZezZMBH1whObrAkJd+1
         iIww==
X-Forwarded-Encrypted: i=1; AL+hErHNDzZ7MDyDhMSaXchWayXV0y3LoW4SitXGrupah73LXGWCr0KbyPcTcEaJXXsgPbB1TM2n6FaEOTkuMVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFZGc2CH99kdPDcAEhZWjCU4EX4StDUwIijYW+ZSEbWM9fFKCE
	jmXKrhQIVr9f8agPfI3BKY2k1FMgnN2GagDqkrcFgFw1TyU6fwRFL8mvKbsrV8wBywpuxcpgO5I
	YSip8HIobDacJvWnX6nDuHtco8p3zibJM1i4rlK8BPbAod2SZpmcnJIstc9UFwORvUZU=
X-Gm-Gg: AZFdTZcZ0tw4R0ji4P2TgiweWZISyt1ivQP+o4iGTebN5Ldn4PkK/y158oGxvGXS+YZ
	qmDtn5WEsbCB0Dz2eRGZ2/8WMXXSh03y/nZJxXtOEGw7n3v10ks3VMFNio4YmC++Nx+ZhwoXu8B
	N9P04+JxdTF3tFhxjy0wZuRZ3Eq1fa0kMY6M8O+90ajTnWlIwv/7qFGqa6l4NugeKUmsufjVVSn
	96iyhLTqZClFCUCy39ycKjJLmXkt7QUYrdnP3EKQ1RAEe05HmJgaDYVC2JL8GVesJ5TeMxaXVms
	1nO4YurmN/luWiv6vzVmzSfQjw67Df7wMsKCS9WmLXJOqS5b88w1eemH52X0K0NYFi79siCMIZy
	f4EG6tc8LyC4kc8xsC8y6USoYqVhpt7lx4uPia90/VoggNm1XMNji+CqO+cvDi0zSL03wMc1mTE
	t7V50RPd4dcw==
X-Received: by 2002:a17:903:2acb:b0:2dd:c100:2521 with SMTP id d9443c01a7336-2f457390430mr18310435ad.42.1796905165004;
        Thu, 10 Dec 2026 04:19:25 -0800 (PST)
X-Received: by 2002:a17:903:2acb:b0:2dd:c100:2521 with SMTP id d9443c01a7336-2f457390430mr18310175ad.42.1796905164558;
        Thu, 10 Dec 2026 04:19:24 -0800 (PST)
Received: from hu-apateriy-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5f2bsm38908365ad.39.2026.12.10.04.19.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:19:24 -0800 (PST)
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 17:49:13 +0530
Subject: [PATCH v3] arm64: dts: qcom: nord: Add EL2 overlay for remoteproc
 SMMU mappings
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
Message-Id: <20261210-nord_soccp_el2_dt_change-v3-1-bb20e0b5dc62@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAMCYGmsC/43NQQrCMBAF0KtI1qYkE2utK+8hEtJkagNtU5Mal
 NK7mxbBjYibgT/8eTORgN5iIMfNRDxGG6zrUxDbDdGN6q9IrUmZAIM951zQ3nkjg9N6kNiCNKN
 89yrAAwhuUFU7ks4Hj7V9rPT5knJjw+j8c/0U+bL9A42ccgqqUCrPTVkYc3IhZLe7arXruiwNs
 tgRPh6wXx5QRkuhClNrhQLZF2+e5xcHhIWNFwEAAA==
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        linux-remoteproc@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Proofpoint-ORIG-GUID: Diusz5uWDX4GmGy8GE2TPMOa0FKi6Z1K
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OCBTYWx0ZWRfXy2pMt4/kB6oQ
 dXvcK4Ej0DjXd+L24hz/qZY9JJ5ncoVMH3ud5MZjBIr71FIsDdNAYWwP5wAyLfJA0iDRbZTMwU5
 2bNSdntSnxGGMx2O3zDUMPoynlItLsxlS/FROvckgPdu4vAdG6gCRag7gwFy6owtMa7dv081NyB
 U+6UtGSLGCmPNdic7AmenrBTk+VuN7X23IMq+TUTF1X15Mij7VgVJA7YQKBTaNWMUg/Df+eTlm9
 bn43w1hyEkmtWrc/WlqJVxl05DnPPByxGfPzyuh5Ujj16/v/OGTYDtxH2aZz1xHxmBM/Jfj8MOA
 YUm8FcPHZA+b1CK3vQH3FZBOz2aMPZAsp7IDWWhz4F1ltpCtcde0u96TlB9Pp4EQPHSTEqQ6oZ5
 3IGqlhzPPbqY/5bANscMaTpMvAJkZpHCdZuHcltomVa3ul8U52RPIOowfjF6gIgqRcazZbvd9rO
 Vr7IIbqrqmxs0kcIhtQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OCBTYWx0ZWRfX3IXS3dYmz6BX
 Db6J4RUhodcarnQ2QMZgZlg1iNZ4QVZufl/FTbLZhr9qr3voVcrOqcJjWaERuH8uveRoI8W0o5C
 TNAjR0ctGQdDOWm4oZYQFDXdIKGWebQ=
X-Proofpoint-GUID: Diusz5uWDX4GmGy8GE2TPMOa0FKi6Z1K
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1a98ce cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=8mfx-WLFWPK1q8g5jDQA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100048

Nord boards currently boot Linux under a hypervisor that manages the
IOMMU streams of the remote processor firmware. When Linux boots
directly at EL2 without the hypervisor, it owns the SMMU and must
describe the remoteproc firmware streams itself.

Add nord-el2.dtso carrying the iommus of the ADSP, and CDSPs
and apply it to nord-ride-embedded and nord-rrd to build
the -el2.dtb variants.

The base DTBs are unchanged, so the existing hypervisor boot flow
is unaffected.

Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
---
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-remoteproc@vger.kernel.org
Cc: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>

Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>

Changes in v3:
- Rename nord-embedded-el2.dtso to nord-el2.dtso, as the overlay only
  describes nord.dtsi nodes and is not specific to embedded boards;
  consistent with lemans-el2.dtso.
- Drop the SoCCP mapping; to be sent as a follow-up once the SoCCP
  driver changes are accepted.
- Drop the ADSP1/ADSP2 mappings (patch 2); to be sent as a follow-up
  once the ADSP cluster driver changes are accepted.
- Drop the dependencies on the unmerged SoCCP and ADSP1/2 series.
- Drop Konrad Dybcio's Reviewed-by since the patch changed (rename and
  content).
- Rebase on linux-next 20261209.
- Link to v2: https://lore.kernel.org/r/20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com

Changes in v2:
- Add ADSP1/ADSP2 SMMU mappings along with other remoteprocs.
- Document and apply the ADSP cluster, FastRPC and DTS prerequisites.
- Collect Konrad Dybcio's Reviewed-by tag for patch 1.
- Link to v1: https://lore.kernel.org/r/20261113-nord_soccp_el2_dt_change-v1-1-2a7aa55d97dd@oss.qualcomm.com
---
 arch/arm64/boot/dts/qcom/Makefile      |  8 ++++++++
 arch/arm64/boot/dts/qcom/nord-el2.dtso | 28 ++++++++++++++++++++++++++++
 2 files changed, 36 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 5b99987ec2bb..f433f5966a1e 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -209,7 +209,15 @@ dtb-$(CONFIG_ARCH_QCOM)	+= msm8998-sony-xperia-yoshino-poplar.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8998-xiaomi-sagit.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-ride.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-ride-embedded.dtb
+
+nord-ride-embedded-el2-dtbs	:= nord-ride-embedded.dtb nord-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-ride-embedded-el2.dtb
+
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-rrd.dtb
+
+nord-rrd-el2-dtbs	:= nord-rrd.dtb nord-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-rrd-el2.dtb
+
 dtb-$(CONFIG_ARCH_QCOM)	+= purwa-iot-evk.dtb
 
 purwa-iot-evk-edp-dtbs	:= purwa-iot-evk.dtb purwa-iot-evk-edp.dtbo
diff --git a/arch/arm64/boot/dts/qcom/nord-el2.dtso b/arch/arm64/boot/dts/qcom/nord-el2.dtso
new file mode 100644
index 000000000000..2bd816ef8703
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-el2.dtso
@@ -0,0 +1,28 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+&remoteproc_adsp {
+	iommus = <&apps_smmu_0 0x09e0 0x0>;
+};
+
+&remoteproc_cdsp0 {
+	iommus = <&apps_smmu_2 0x0360 0x0>;
+};
+
+&remoteproc_cdsp1 {
+	iommus = <&apps_smmu_2 0x0760 0x0>;
+};
+
+&remoteproc_cdsp2 {
+	iommus = <&apps_smmu_2 0x0b60 0x0>;
+};
+
+&remoteproc_cdsp3 {
+	iommus = <&apps_smmu_2 0x0f60 0x0>;
+};
+

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261113-nord_soccp_el2_dt_change-b2e8231deab4

Best regards,
-- 
Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>

