Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796083228;
	b=3L1Y2CC9U6UEWQjtSNAZwMrUMrK6PVc5JySrm3LH5UdfR6Rq5/wbSle3CdDcpWqc3DiK
	 cqVDe61punekLO7qzdIv6pqhEVR+ACYXbJo9qi/bqJ63ssQtRpBhso5lFgggpmR5CiqWU
	 xppwcRqUi2fGhNn/ommy7KNt0lV5jVCC8lk7NZMYCqtAniJyfv0UB+NJ5BS0MUWnv+eLW
	 41XQd0zKa+Mgj1uMJMKqTAgpOLE4NKdVOT+/Ze+oF3xvc1WRqe5uwO4CsUEnFy8o1Yboi
	 vh3dmz12lBOJ15/hw40ubyrgjfgclmnNnsJcxlsJ+UOQqxPk1oulkA4KPIUo1JwBWug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796083228;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=;
	b=ZzpRn+j/umLKrweF2ehCe0S3qT0HOFpHWio5ADWi7wMWMJXezax8raiCDYlqw4FsTcsE
	 90xbP+Augiabufo1ObmaOwxVgGodyQBhv65GuTAsgVtxC5id5DHdNcmYiyzkH0wpCI2N8
	 /U2Iaurz+WAAmTWRxxx2eS2Wcr2sIv2Ej+SHG5SPgRXP+Ft+ghq+YOdcu5AIq9tOHaGla
	 qc8mHfkfq3ilIYC3UvF851dzBcpOhUN+xbzZxj0+eptYGuFibaRg/67zmb59EhB9M/eqU
	 vX3kpSX6bGeqeW2EnEHQ54W7+2eQJv2jCAg+8c5n9bxIw3+Lqv4ic/AlHwQbWF2OVfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jZZyTY4v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XDA1Gvw4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F939606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 00:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F939606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jZZyTY4v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XDA1Gvw4
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQKLv3838626
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 00:00:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=; b=jZZyTY4v/CemZu+8
	dzsjhd1iIHTWVplAsHtiBhN8liFgjbk/ugDlaGZ+BzLfoUiPvl5ZBhZOslCzp21D
	TL+tjKAvCnw3pP3rnT8Mgf1RDP0T1hcX6hYBYEdLfIjZrSzKORMZwWx9PepGckLo
	QF07b7HvpVbmnDdwBzLwhj4gZL3Wk+oDyUtpFAqs5nYPRHvhQfSCLh6rh359k3Er
	ob6DtysyEGFgbEH9m0fnLdzFPINHMganmaGdOcEakGZvSbAFc9rJAcVj7GCdWP0i
	e7smpuJ5BGVPDkc9HgbElebHqRg/ujmlnzwnI5hHTXRMi5m7z4BcOYdQTOjKRfMD
	lT0ofQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0ubje-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 00:00:26 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869db50548so865179eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:00:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796083226; x=1796688026; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=;
        b=XDA1Gvw44u3hpTqa7+4mm6KZEDYhoo+RyPs3yt7u1L1g/UfEidGQvbYwn5WKsqV/XY
         XhaVuxVOEZn6i5xZAuaRcyufryitbuVwsC4rLmTlBRLyAuULs0mJcPNsNoDlLaSU5iJ4
         om7NfjKyy3dfG9w6x8Ta9CM1I/7kP4Glp738cS9GLdKFWnBNfH/Yl4ZflcCXqa/J/VkB
         CEB/jPqSmCzGm2NGsmo+PR22C3qPYXy4d1agy4TcM9Fg6RHCCFgR4p6YpAZGUKQrrA7q
         0TggzCyusN3N4cDr33tQTF2IB5lUOjdAQl5VOpH6CI/aphfLPVOv0VpFVLnBlfE2rLtW
         4LZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796083226; x=1796688026;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=;
        b=uK1Y8UfnTLAB4VtNGVikLwbjNShOnNoAQuq1mpp5FQd7Cd4aZz9AU+nLsF7FEws1Yj
         lcemCRkxoWllFn9g+s2G1J/eudqLn8s25+drClyCtAgZRaJ2H2KdVEJ6YbogQk8+ifyk
         UHf9rW678aVEdpiYgQ+IEKJfi6TVKibMUG1nFAkI21GwlSx5MA4NVwXj6iztUOXtSfYp
         ScvMCJsJRrnJFwoKUL2g8nHsKeql2cQK8jFsLmAltshj7sWaEWeptHN7+VhHfqBT/9sW
         szvT/P5wJB8frRSYC5TVtG4jrJml3KZH6CYvs97sa5Kt+Hs3289hRyx6CDn0jjlFVMos
         CJ7A==
X-Forwarded-Encrypted: i=1; AL+hErG+q9NOl3DRtqGXaMZg4tUyA4p7WwLpXBowHaTmxC8phr2Pi+XuwO4yDAmtBla6gV+gbkg4i5Dfx7BHDdM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8id9krER9n1EBxheJt30pUFCa3IUChYGdIcRwsGf+x7jFcrHLy
	mCmT7FEKeIHWySADsbop5X5NLhNaTSNdBHahJ5jti9OQRDMxXZt59KXCw3rMQTB9rQVsLHdbNPB
	Y0IgjzN/lObt+wtcbdQ8aUVHXHxHvDrddecMf53dTS5z32Yb89+vfQ1W0EKfTm6MA+gQ=
X-Gm-Gg: AZFdTZcxLxXXtTCMcHcKiGB9cIOpk6Z117waDLcOJaNa4dioYz4MQxiuvllp1kV1Y6M
	V1f42cHo9JtkKTD2mFX+O+lh00GLXaOO4oG2GLJton5yUruu39mduBOEFsKwYsmhX2aL5WpaJ4H
	D2spDNQOtbK/pzzlzjhIwUMigXVJiSvsKp6H6okroXlj6/WX+fb4NstJYXFwdNcWMbFWOtj6zdm
	5bUIVQcnPA8mspuHKVOCYC6IQeGlg6miRS0OAbQXaxUal/n1Kz/sHsoFFowhzUzVHPEp0V70fuh
	17UyJ/i/y745rEO7V/b+KP/aUIFLcHhsJKl7kW4iJvaCj3rIl7CtH9lDFOHuer6HeRYOvMUb/e6
	lLjVpMH4be/zlHV/49JXeOJxTFkaObBWEqnV541Vi/J7XWDfE77HEDSjv3o+yy/hpgzl3pkARiU
	/cLjW86um9YFcBJZ3NCItkmwaf1EthFXfqBQ==
X-Received: by 2002:a05:693c:8211:b0:35f:ea17:d171 with SMTP id 5a478bee46e88-3856e74909fmr54507658eec.2.1796083224934;
        Mon, 30 Nov 2026 16:00:24 -0800 (PST)
X-Received: by 2002:a05:693c:8211:b0:35f:ea17:d171 with SMTP id 5a478bee46e88-3856e74909fmr54507544eec.2.1796083223785;
        Mon, 30 Nov 2026 16:00:23 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385c6830815sm94064373eec.20.2026.11.30.16.00.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:00:23 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:00:18 -0800
Subject: [PATCH v3 3/3] arm64: dts: qcom: mahua: add iris video codec node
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
Message-Id: <20261130-mahua_iris_enable-v3-3-311fdb15a11e@oss.qualcomm.com>
References: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
In-Reply-To: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796083218; l=2765;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=W+5RJI8DRq6JDaltS+rv3VzyXibPNg46h1TA5gJGFN4=;
 b=PXHr3luy6hphn3Aq8zVLl11u7seoBt5TmvEz18c2KKezuORFKTUcm3xqsgTgOVPO0+R5vsTs/
 x5I9ITush9xDzivC/0bHW3muACC57dCvDfuchAZoqGQwiO1BQ6s1f92
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Proofpoint-GUID: USlq9BiJ6EPvsDvle3_nzPf6pQuSYutT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA5NSBTYWx0ZWRfXxIJ1aJPfiWm6
 gbNnwc9zA8RFjkj9jPWH9kTNfifpTNQLPfiLOburJ2vcuNBFeRbt/+nj2AN8pO+SGVertoyuhwL
 u7e2tSxK4sJWdQpl4xdNr/YFDxIyCaI=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0e0e1b cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=2ggMmf_gxUOvV-BHYncA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA5NSBTYWx0ZWRfX4tcFWYUgDivT
 IFQ7lJT1cVn3dp15Hq9m4a2QiF8Xli7qzNbNfPYmiPmNwMGQTzNR2S7I9CQWevGML5TeO1meGSi
 U5+rhMFRNvS9UjjExRI7AyRz/xl6NUIThQ7llI55ewwlkfemUZcysC/DUP87Dde6CMadlyaISCe
 IJEFZ4tuBlMQ6tlP16l6OPsfnjyl4rTqcuVZOqA3LKaJkspEbR3x3P0PNMDk97TKiOkHeZ5vg3W
 hA+grd3Y75r79b8wE+Kvvmza+GfkHWK9bVQ2HeMebRedoE1sV66XLP0dL1+2DeJbr/5R9m9XWwS
 vLcQ8H/a1U9TSXGqJm53e5vwxdL92WcQY81zd1LcZo6665jfNfJgpKWPNWC+YMHErLWOZV3MAUV
 YfyZuLZVCqZZSDi10f18IjAnnAR/aQjOKb5qQFYa/pvsud6Qm7B7f9hxQZmXqNNyQR+UvqNycZo
 r9hez9SzSqpVPbLACXQ==
X-Proofpoint-ORIG-GUID: USlq9BiJ6EPvsDvle3_nzPf6pQuSYutT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300095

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

