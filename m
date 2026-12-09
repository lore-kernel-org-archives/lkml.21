Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778337;
	b=4XgmxujJXZc5QT4Ju1t11olbr42kZbCnmjsY5zG0IH2dfVVg2a1GaME0gJSd6t3VtxqR
	 4jofdWWp1fCAeYh0aP7OZJfQOgB+OGxlb6c4sbBhAt8ZHUTtU/t0gHXhWFNMyKPLT1mCq
	 7FKvcKI6sUdV2kIATyukjbeQrTnjkqKVHas42apOYqkQBGJmeK8AkSnKbALjZ5P14tMot
	 ixeGoaHrJf5oMZQ6LAIZYrqrRApYRRBioQUvW5L9QWwLYfW3vJQUGU3l3S2shyD3rvcAJ
	 RgRYncuBiSRNZKE0qlEpY9MhAZrQmw++P1LkRW0Ch5zGJ/ePwUpVbSccYPtC0od6URQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778337;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=;
	b=HcoLgqVIDlm+xItpkO3v4+Vq25ikFwFFv8yZh5c9Wr7A5MBkkQIPvH77Z/70nmRl+eo1
	 Mf6/TRjbaV9ozkuU3P6/uJoEDlLmUyRwbKkwixnLcrL2l3ciffSb1nlJoV/06d65vdB65
	 OfWa3SoVPf7lajAA6PuwyGoBQcmuOZtl7s5cML9LI6vNc4yA0cWC+XAEJlxSYlkCzmEwR
	 yKZnzbAyYwbP8AxBt5M5j5Z9yic71kbX3z/qXr9CM2huAurSlVvG+BqR3NaVQ3CsDtqnr
	 siyq2P25D875j2QeMF6ptGAwj0QJewPJ2kRA4pNgF6jZ6KCBJpdlQapIYKtqwb/Aq7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hrw7yHuc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bj0E56x1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45478606A336
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 01:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45478606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hrw7yHuc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bj0E56x1
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Kk1gB403104
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 01:05:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=; b=Hrw7yHuc5tg0oYn+
	mGyAT6M697k8/kQdgbi2dJXmhnMVxT/s2SmSCeUVQE0GJPTtC53XMv1YGtTlxckR
	Zu89j+YZyovKNQZ8ZIs1kZvnUL1ByV9Y5Q5d86o90+izecBnW8YkNxTas9ogGwg1
	Vp77dJEQocJ7WbertRWDxq5mTQQOYqjv6RgWOBObZ+LfTWlcAlUeaEVJoi/klnCB
	kClY7Y9bIUnj3hHopwJjOr+CVwHLM7M7xJAvC80kukFBFo3qJdwBZ3TOnLm48X3g
	FzHOiUOh3H61nxGcnCOK1HAy/vXSYCPcquNF8slzahxn7sM/gvGvHkbGmBC3C41v
	oB9udQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3nbswk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:05:36 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30c58d35c0aso89060eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 17:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796778335; x=1797383135; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=;
        b=Bj0E56x16OumzVYDsE/ZxfQGCNlSBbFb/c4YVfebolK6xnlXtQ1A8DFu0uABC/uKxH
         ZcaJs/avWie+yUhGEBLXbANPS6mYK/oGFPlmlT0dRJi7iZJQorBNc9Lxz1BTLu36Fvz2
         wdcqNMy4eaLEq7aRiaTGzXgvXABOPT9yA+iAYoSqDbqymglpL6mfZaZt6gb1+jzCnjAr
         oZp0O0ueyeBgAVDj1S9E1qXZcXZ7iQgHSNX7PQIflgr49HULGmWH/GqKHQvxdvWskGef
         NnNRhKlDPiJogHB5salnrZ24C5G6PpEC+Y/T0w9vGKs448j0QO8foO62gc8R9+jMk8YL
         fXvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778335; x=1797383135;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=;
        b=qTxbdM4sdCZDQ0RU8+9q9RXpe7ZmhaXFX0PrQtmO1DFNNEF3uHsN0zRFacKUhG2vS2
         SOVgsd+MYE/GY9N9Xy2htEXt4uRV4geyqO9DohFWYOibwkyssJ2ZUFvWyvoaSwpNT2Y8
         z2NHw/H4qKgmXTadcm9wcBXsdj3Bg4G/+4Y6TrGVAfJaz/ZxzA84whO4ZLqy9tJpjJgh
         RwAnGuepf5viLuNSpQ7auoIlqP8F8lHloBTJgWZSuwpvEhdbmMbrDR8xXq7fB4POvj7C
         Kjrt/8FdjDm/0fN2WeO+45Wc01/jkmpA7WrqHNu6gwoKqrtCoT6B4K/CDxEw7Za3QOeE
         FoRA==
X-Forwarded-Encrypted: i=1; AL+hErEChRwpyFr5kEIM4StdcshXH3Nsw+dwdgo6VlPSink1u9TygIIcjd3ukQgSvmF5oDpUgbY6YsozxbvmPOs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEi0QBTE/8twm61j9yA+NZWTxrOhcwB/cWXL5qP9G8MXOhmgouo
	Y0DBAMhivBnEshqNxGcNk+4eXXV9Rs37PF3BRz/rhogkRfg9SY+/m5lto3qDpQ6FigK4MRINYh0
	brJEwKVJUDXS3dPBq/IkyyKGxS5GzRYZ5hgJy1yshV9ZyBBwO0QsUUucCTVg1fDNS1mI=
X-Gm-Gg: AZFdTZfDdETIPGnL/uJM1+CFzmXeGDH1aV6yXAjNs7VqNmP6tRolFGfbRTEERAnCjxr
	tOdsYBNbobPZJf1nC3Qmywy3xXkAN7U3PbdE1REY2KxaorcPZip7MGr+Z2SNJkODkpNCMaPbwLh
	Bp3EArVYY8mA47vwOVFPYsvNZILLRccZqqNKN9O7xxL+lL7wiXTfqTvhxuZo5LPgy19SZ2Fq2eb
	Oi95RXD6eNBgSgYIE3vdN/AQyqm7jTkppRnQaiQroeKWX0xYvrGMfW3+33h30Ydq/TD3KRR4xd5
	Pl7Qk7JXdI/+glLp1pBWYgYZF1O3+1ZDZNsCMVZ/4NSxF6F162DEjiT3LWXTtNW+n8LdGJqN/xC
	veCfur3PnCrgaYpP+XGOPFVaMCe21tZ1TAqezmXYSVm5fn4liDNOSC0Oeb13Y6G76cx0Ugh3UZc
	p0ousYLObzWDPkZFjumC45OJGbsFu5WwFf4g==
X-Received: by 2002:a05:7301:fc83:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389bc938cbbmr1472047eec.0.1796778335331;
        Tue, 08 Dec 2026 17:05:35 -0800 (PST)
X-Received: by 2002:a05:7301:fc83:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389bc938cbbmr1471976eec.0.1796778334639;
        Tue, 08 Dec 2026 17:05:34 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm1812657eec.16.2026.12.08.17.05.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:05:34 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 17:05:28 -0800
Subject: [PATCH v4 3/3] arm64: dts: qcom: mahua: add iris video codec node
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
Message-Id: <20261208-mahua_iris_enable-v4-3-5ad2ebd6d2a8@oss.qualcomm.com>
References: <20261208-mahua_iris_enable-v4-0-5ad2ebd6d2a8@oss.qualcomm.com>
In-Reply-To: <20261208-mahua_iris_enable-v4-0-5ad2ebd6d2a8@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796778330; l=2765;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=W+5RJI8DRq6JDaltS+rv3VzyXibPNg46h1TA5gJGFN4=;
 b=vIgk30Utp+36LZN0qDkREhEiP84IOjnTGyHsSUE2HSpUvXWftVkFqP1DZvNFjElJSPs9szcvU
 7CvTIavbioGDDvDwQOb650nO5/lo4N1XrbTm4Xr8ZATS80KE9B4OhIp
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Proofpoint-ORIG-GUID: iNBcQz7n4rn-eo3EnnX6xlJusbSuUVcm
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b18a960 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=2ggMmf_gxUOvV-BHYncA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwMyBTYWx0ZWRfXxsgZR3TGWkrx
 P7yXeUXMTf4ZPJd4N2LQ0m1Sc1t2J+MMPajG4dqSucFBRDFfOnCL7F5ZRpFUlGTKPX04Ukijoga
 BjjK8UDiuXhqgkxz9Lc7VeS+VT/4x+I=
X-Proofpoint-GUID: iNBcQz7n4rn-eo3EnnX6xlJusbSuUVcm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwMyBTYWx0ZWRfX8TWLxIsegYR+
 tF6G2bmyDHVJus5XFTBuGlLU3nhjW7dXU+VFNer+aRqX3nx16PQ8lex88l0nKEq8VfWIwumWvCd
 i/H0Qp1+aBeIxkcNPsgCKvkYNkHJ9uWetLiDP00hoDlsMF0nryVEVfG1yYirLKHR/y9ZUKJCB8T
 lCmaZGlmsKDMVKWEKvjGZLHh2Y85bP7kdK3ckxGk64q002zrFNXCoQZkDHr0KteaM9lP4DobCB2
 4Vcg0b4bmEEvoudk0rAY7igcBE6MZ257lr1cO8LwUHgxKJ1e5wJDHSe885w5kZOX6LMpSBye8Y1
 Xg8jmisUxoscGQPhqoKmuwhpsAuGy5ecribXE8A1KdFt43JzNutxz+SuAndf7As3TST9rGKlNMu
 nj+lIKSQGgdmo9SnZ/0AdGmVg3fM7Rr/+pl87cFhhDCuyxUPfW1WptcJl7INiMeQUYq7Cm7wmFj
 nNczglphj3iYOAur+hw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090003

Add the iris video codec device node for the mahua SoC, overrriding the
fields clocks, power-domains, resets and opp-table reflecting single core.

Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/mahua.dtsi | 77 +++++++++++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/mahua.dtsi b/arch/arm64/boot/dts/qcom/mahua.dtsi
index e7141f8c9e0d372aa30f2ac1ecdc5941d249311d..f87f651d7bcc544a94c5c02e3c23be78dfb3d651 100644
--- a/arch/arm64/boot/dts/qcom/mahua.dtsi
+++ b/arch/arm64/boot/dts/qcom/mahua.dtsi
@@ -150,6 +150,83 @@ &hsc_noc {
 	compatible = "qcom,mahua-hscnoc";
 };
 
+&iris {
+	compatible = "qcom,mahua-iris";
+
+	clocks = <&gcc GCC_VIDEO_AXI0C_CLK>,
+		 <&videocc VIDEO_CC_MVS0C_CLK>,
+		 <&videocc VIDEO_CC_MVS0_CLK>,
+		 <&gcc GCC_VIDEO_AXI0_CLK>,
+		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK>,
+		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK>;
+	clock-names = "core_iface",
+		      "core",
+		      "vcodec0_core",
+		      "vcodec0_iface",
+		      "core_freerun",
+		      "vcodec0_core_freerun";
+
+	power-domains = <&videocc VIDEO_CC_MVS0C_GDSC>,
+			<&videocc VIDEO_CC_MVS0_GDSC>,
+			<&rpmhpd RPMHPD_MXC>,
+			<&rpmhpd RPMHPD_MMCX>;
+	power-domain-names = "venus",
+			     "vcodec0",
+			     "mxc",
+			     "mmcx";
+
+	resets = <&gcc GCC_VIDEO_AXI0C_CLK_ARES>,
+		 <&gcc GCC_VIDEO_AXI0_CLK_ARES>,
+		 <&videocc VIDEO_CC_MVS0C_FREERUN_CLK_ARES>,
+		 <&videocc VIDEO_CC_MVS0_FREERUN_CLK_ARES>;
+	reset-names = "core_bus",
+		      "vcodec0_bus",
+		      "core",
+		      "vcodec0_core";
+
+	/delete-node/ opp-table;
+	iris_opp_table: opp-table {
+
+		compatible = "operating-points-v2";
+
+		opp-240000000 {
+			opp-hz = /bits/ 64 <240000000 360000000>;
+			required-opps = <&rpmhpd_opp_svs>,
+					<&rpmhpd_opp_low_svs>;
+		};
+
+		opp-338000000 {
+			opp-hz = /bits/ 64 <338000000 507000000>;
+			required-opps = <&rpmhpd_opp_svs>,
+					<&rpmhpd_opp_svs>;
+		};
+
+		opp-366000000 {
+			opp-hz = /bits/ 64 <366000000 549000000>;
+			required-opps = <&rpmhpd_opp_svs_l1>,
+					<&rpmhpd_opp_svs_l1>;
+		};
+
+		opp-444000000 {
+			opp-hz = /bits/ 64 <444000000 666000000>;
+			required-opps = <&rpmhpd_opp_svs_l1>,
+					<&rpmhpd_opp_nom>;
+		};
+
+		opp-533333334 {
+			opp-hz = /bits/ 64 <533333334 800000000>;
+			required-opps = <&rpmhpd_opp_svs_l1>,
+					<&rpmhpd_opp_turbo>;
+		};
+
+		opp-655000000 {
+			opp-hz = /bits/ 64 <655000000 982000000>;
+			required-opps = <&rpmhpd_opp_nom>,
+					<&rpmhpd_opp_turbo_l1>;
+		};
+	};
+};
+
 &lpass_ag_noc {
 	compatible = "qcom,mahua-lpass-ag-noc", "qcom,glymur-lpass-ag-noc";
 };

-- 
2.34.1

