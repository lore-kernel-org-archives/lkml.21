Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900104;
	b=BfGZjSkcxB0qsLUskGDLXZC8CHheb3lWs898o9QjiYSv4eX/SUWT3nCsJbLfoeJxXCc0
	 68IXfLS/tndMF86CVSnaVyIbrxONgoH1q+b4BSZuMhwpHku+wlQVTNdJH+r8YSJ58/RbZ
	 Q+qC+yu5UIF8klaGMI1fv3FsCjfCp+xE0Ch39p5YL2+piXSzR756eca+oQwhiUezDZBN/
	 nenqDsi0VW65/qUgixrkPtDbTADJgn3tL+UtU4eISfKocO9miHdadR4/vlUW9GfzRzpWE
	 F9d4vgamVAX9LGjnTF7HiWtm16ON2TNIoHv7/VzkbpjloJwCvv4ILvmTYTkiOfI3I2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900104;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B18ktfv/B1uKQtpHnnYWNx6QhTcbRqXmSB+XWWEL0IA=;
	b=VAGROr+cPEaExxzQhQAjzCTs9NLaLD13NyJginBinnvfrCCOd6iYQBQHqD5is8cD4ZHv
	 qMKLvXX2oceGoMHDs8bV8X/SsCY2ocl7ViupK8eaqAmeDtwRaZjsjXeXJPu9jLtFl2HUA
	 P1qSoBUqoljzuWZwKGX/51eMR4VV+9qPxmgJ8OAN+45UFf/ztTCkXGJHWdPfNGKkS1BCA
	 uNkFaXKWy8Lw9NCDtU4SWtwy5pDwxNRrCKQLfHK/oGTgdghSUwoGwVdNJD7WhVWqi9ehS
	 asPy4F28chPmWCKLv17inJNp+m9/JwZppBCkeNx0kojS7QHsSo7RCNpUjI34qX6x9/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IhUz+Dp1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NmMawTcn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672C6606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 672C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IhUz+Dp1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NmMawTcn
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J9XH3178419
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:55:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=B18ktfv/B1u
	KQtpHnnYWNx6QhTcbRqXmSB+XWWEL0IA=; b=IhUz+Dp1PEaV6glFt8MlwitfCOl
	s3GX+zMLmtychMqPvou9kuSc4rcZPuku8nRLTlajXdiFHsT7sWSObI1ZMlh0XK6+
	UxyTruhnPe+H2ymjdrKEFV2FZu6nDyQC1RVLxKpu5Ay+MO0J4ZUCN8E6tRvqz0Jn
	cl+Ea+dH+1aI/kZ9DZ+B81vaDJC9Wf/tuYPfZxIXG/qIasPGaGzRjK2qnrhixPPl
	V7Akc/+B/N7QKfiuw7HyJe59KMXOrCaLTscATXUw0QqPwfU5GOyg8+HeRYGUKU2o
	gApRDNrgZYKhNsdfssIvdSMzVspmVm/IU+nsjsdxiUD0TStJvf/gPWoHLpA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8gscm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:55:03 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f05c68629cso17585205ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:55:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900103; x=1797504903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B18ktfv/B1uKQtpHnnYWNx6QhTcbRqXmSB+XWWEL0IA=;
        b=NmMawTcnVN/Hi1h3mOyzHkyJrVQZ81KEpn9WXRMIbtCUeZwFOFsVXodztDF8HI/cpY
         byHIdFSgYDVNOjGcXmeTi8DPem6xW1xmzqsSp401Z/VQhISU6lm5GDb4JnX9TF3Q6N5H
         gObLS00HfhN6v3ZZbnh9oSb+EzFbSbiJDEb5n3dIaOFNoWTmmU1dGgyR5pukPxtdhJjh
         yw2zsQhog6YKUxEyrBWgI+fhTCaZEw2AT/BR4Nx+awFfjkwpu+Lv42HTIJWV9/m4OuxP
         VqIcvJ6IqZJgqITfiIiikTWsh7qnQsJ4o789tNy/GGtCBAwjYtbVy4yoCb8WBRzLWXPT
         57OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900103; x=1797504903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B18ktfv/B1uKQtpHnnYWNx6QhTcbRqXmSB+XWWEL0IA=;
        b=YOJuP0RyM3z2rq+6Rdg6CNwCQuQEcBTa3nOu4vd03FmlxT2ZgWn2V8IQCLiMjmFFmF
         9Uj9/fClxvgiuJONlPN2skCpW3dOUkfgtkFhICuX6OAD/foU9mxPRQtgs6brix0Aw47H
         naKAsQu1+48ejSnTmdtBLaPeR+nbMDsVLhAwHOXjz77i3XAABZCrgd1mFbI0Lo0k3BsF
         HuEzsxu+ZZ7l0L2mChN0xtX3n0eA6y8xqbZ2KvT2IYVBxLiPNAk8EYL8kBC9PSvgrMlc
         6X2ewNKg342dJPCc3J6jLMI3gBkiFrScFCsSD6LX72pxIYuKCxv8bQfgDDnO/oIl7r03
         OiZg==
X-Forwarded-Encrypted: i=1; AL+hErElJJG/rQFgYBItpPmCw5j4tTwxQQSpbJp334WeJNceVKwrvTNWVDR6K6XM6AF2ALNxwYuytPOMAiPmV0c=@vger.kernel.org
X-Gm-Message-State: AB4q+uECp3Ohdz+W68NW3YkuPCkzFcPYtsR7ff1q/9+tIDtWoIa8fVPt
	pW3mmDyp4BBj9zmRxG7xh+JM9S1gC0Dso8wfSGVTn2SNNWMgnYc7DJ3681Ko4MQwJlFAc/GPCFu
	UkqltXP8FmCysDZXxvD3yqXUE5ANf7oJygYn2LpzRdftFCwauD/sk69djfHf9gT82VMw=
X-Gm-Gg: AZFdTZeFYpu+okxsscyXczU0l4DfMf15SrWh0AMekClBgVaqsZYsxubAyL/g2w4ohWy
	+6NVS0aqkK6et2kSsh9nauYqnwjgpaKKxph/pxUocZS+Vjva+2MqCF3XxcYy1NSEnb0H7XfPxUO
	gHw6WcYAY9KRPyjC5S+HNjChxq4YFcCi8qi2v4zANxNkHSKR3vgr4UB2MNwoRKigTARG1nwoVfJ
	Cd7GX3wGwsAzIVP7ToGUX2NM+KjXVOLPegx6/bZN0e6+eHxJFdPW8GDXxcyjBc9Z1AdOv07CWLW
	KkXswyLi20NJShsqsNEJe+RDpLRLVp7qQ5MbEbjYSf7O3iqOTqGsgJ9c3LqwmC0eAwdi2UNEN2L
	46wcr9CYS83y1JW+i3m5BHf3t9SNcju7BYeAvh65wfRisGSH7I60TN4WKwvEyHtWPyYHhSQ0mLm
	ed3kkRCIc4
X-Received: by 2002:a17:90b:1c05:b0:3b3:b71e:b2f3 with SMTP id 98e67ed59e1d1-3b86f731b5amr6290589a91.45.1796900102974;
        Thu, 10 Dec 2026 02:55:02 -0800 (PST)
X-Received: by 2002:a17:90b:1c05:b0:3b3:b71e:b2f3 with SMTP id 98e67ed59e1d1-3b86f731b5amr6290564a91.45.1796900102450;
        Thu, 10 Dec 2026 02:55:02 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474d865sm3334365a12.24.2026.12.10.02.54.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:55:02 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
To: andersson@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
        konradybcio@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, mani@kernel.org, tingwei@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com, monish.chunara@oss.qualcomm.com,
        ppareek@qti.qualcomm.com
Subject: [PATCH V3 3/3] arm64: dts: qcom: lemans-evk: Add SDHCI support for eMMC via overlay
Date: Thu, 10 Dec 2026 16:24:28 +0530
Message-Id: <20261210105428.1539374-4-monish.chunara@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210105428.1539374-1-monish.chunara@oss.qualcomm.com>
References: <20261210105428.1539374-1-monish.chunara@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a8507 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=ikLaPbefIRsjlPRXh0kA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: J-lpdATnWJHpp0OQF0-aFBViZVEvMRi1
X-Proofpoint-ORIG-GUID: J-lpdATnWJHpp0OQF0-aFBViZVEvMRi1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX/VD4RhU52Y9d
 260eqkte0bUf1H8xJ1je2uDlB+D1BjZHYyDoWax+OMBjFVHidFTRi3wh0XZZlSlMufH/A1LNqFJ
 02IMD1Ttg3aiHVcTtzg8dWNXkxqMBAKU2f1QRJnNcfRYFDYpqZrB0n0UKQZr3qPu//rRnlA6Ovt
 IqdzTAJaygUtOhcsvxWWt0f9sraizFHR3A6VXL4Nq965JhzpwhmCKZi6FQs1YahsOu+UkUFEtSl
 BkjX6Me4fQaGFy0t/uPdgSGIHCBP2t9Dd52IFaArPeJeiA1xWkUOOKSmjQbSJir8IDMginFqRb4
 dh5uhBPE4oXbZ27j+VUhnxh16hvw2euo5vwTqedN+wow2VH/hxkASecAgDakkbOyoxir5ZJ1F91
 y5aV0TmTBZvB7x7qdO3Ao/d6vLDi+3WqbcAe89kyQqEVTCwcMNbIRiu/s4YeOGp6ELcF2qhV4GP
 hlcKk/QX5Ys+BL1YiHQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX4D0whhetW10h
 LSnw3eQbbaTROQZWY8eIFZw+S6HA4h//E5KEG/B/zMP1PsvHqxQrSQV69MzjwOqUMiVC4ECjqK3
 dgJG9Sgenyljn7R83mNfAcW9Jrc7ylg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

The lemans EVK board also supports eMMC as a storage option. Add a
dedicated device tree overlay to enable the SDHC controller for eMMC so
that it can be selected dynamically based on the board configuration.

Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile             |  4 ++
 arch/arm64/boot/dts/qcom/lemans-evk-emmc.dtso | 39 +++++++++++++++++++
 2 files changed, 43 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/lemans-evk-emmc.dtso

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 5db3e55129bc..8f6bb1f3eb30 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -73,6 +73,10 @@ dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-xiaomi-nezha-cn.dtb kaanapali-xiaomi-nezha-
 dtb-$(CONFIG_ARCH_QCOM)	+= kalambo-crd.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk.dtb
 
+lemans-evk-emmc-dtbs := lemans-evk.dtb lemans-evk-emmc.dtbo
+dtb-$(CONFIG_ARCH_QCOM) += lemans-evk-emmc.dtb
+dtb-$(CONFIG_ARCH_QCOM) += lemans-evk-emmc.dtbo
+
 lemans-evk-sd-card-dtbs := lemans-evk.dtb lemans-evk-sd-card.dtbo
 dtb-$(CONFIG_ARCH_QCOM) += lemans-evk-sd-card.dtb
 dtb-$(CONFIG_ARCH_QCOM) += lemans-evk-sd-card.dtbo
diff --git a/arch/arm64/boot/dts/qcom/lemans-evk-emmc.dtso b/arch/arm64/boot/dts/qcom/lemans-evk-emmc.dtso
new file mode 100644
index 000000000000..5c514f86132a
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/lemans-evk-emmc.dtso
@@ -0,0 +1,39 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+&sdhc {
+	vmmc-supply = <&vreg_l8c>;
+	vqmmc-supply = <&vreg_s4a>;
+
+	pinctrl-0 = <&sdc_default>, <&sdc_rclk>;
+	pinctrl-1 = <&sdc_sleep>, <&sdc_rclk_sleep>;
+	pinctrl-names = "default", "sleep";
+
+	qcom,dll-config = <0x000f64ec>;
+	max-frequency = <50000000>;
+
+	bus-width = <8>;
+	non-removable;
+	supports-cqe;
+	no-sd;
+	no-sdio;
+
+	status = "okay";
+};
+
+&tlmm {
+	sdc_rclk: sdc1-rclk-state {
+		pins = "sdc1_rclk";
+		bias-pull-down;
+	};
+
+	sdc_rclk_sleep: sdc1-rclk-sleep-state {
+		pins = "sdc1_rclk";
+		bias-bus-hold;
+	};
+};
-- 
2.34.1

