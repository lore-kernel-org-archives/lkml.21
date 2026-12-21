Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841775;
	b=Euiptaj78qPr47TRa7KRhxmJTrB8kQtRTUKDQfJ1eavv4dlsoMWSBFtnUD28yAfaE0ne
	 NFtLJzs2qCxzMqJrr09H85ukbOYs00vtWrf8V2QSVQpQMddOdNWf11QHUaJs0AvBtYewv
	 4P2xPKN+N9HxZMRcR7OW+nKYgb903JNv03ZJaEpJEqkS1G3RI85bj2XHsfSoR0I9ZbMLY
	 JTVJB2hky82Pbgb9CO7/A/Wb238g9jpNplILOwxBD65ZetijNdRGMaIoqihQGP+znDHLq
	 wDf7F4wn5rUk6UqvhuzT/jEE/VsfguhtRiCtXsHfF/lOjoT+Yj7wk7JLy3eL0p7yZNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841775;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i1PEwToiax/f7+40tf7bk4L/ZoeB3IzH3cnqrOz1bGM=;
	b=VpFNtmkUHzEBu5WBI9lPQE/x3m2+K3QoE0YmAs3SbYAVgs2v+c5m0rQH24iZJshU2aPr
	 3oQLMsaGdkca6n5HDeio5P3FHxxFWRvhSZLt9L8ICrtO+h1Oip0pMYanDhzNPkW/LDNy+
	 BaneD6+K6iwMTcBd0ewO/e0PBrstZvgbdDscISGC9wssMttnyUtHflDwL46eb8VqxNtou
	 ftV5ongNsUOfU4/ESdrwNPBARLnyXMpVSBcMr4Tgu09IbLiMAGMHFP9p7YyhHRRPDWTA7
	 KBoQVsuFEONRyts6NopW7Ai4/ydJcD/FUNXy3DG7Si180KAPjRsbgZZpAobSRhxUgAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kbSDSirr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DL+KM2xi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A47F606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A47F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kbSDSirr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DL+KM2xi
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pW3l2790998
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:29:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=i1PEwToiax/f7+40tf7bk4L/ZoeB3IzH3cn
	qrOz1bGM=; b=kbSDSirrcRanoF9c5/BOw3zd9TBLRGRegapOl4Dki8Oloc9+dFe
	J6D4mb/AFHOgq40Nyu86CFJ2FaFUFljN4ugTHsJPdsRwYqvV9Ljkss6Bw9nlqR7I
	/C9Zt32sc1l4ZepwmNr0adQtLpKKHJESMaKbvx6RATttOGYQec4R9fPoE9qk+nKq
	uRHbVgT9C1zq+r38izv+TpbGoxmKbBIBzWu4kEmGsJ6qIzFgYfrbVMnhtWufwcEq
	RrnDCDPunBAsEwUh/ywcdtXSEzN0blufWLFSas9Gyrf+CyvfQNmjFkXrYGi75kJT
	BBOdXiphGKUQR2pEiscBkkik4b31EUV3l+A==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2qrce4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 08:29:32 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b620482f57so3079359c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 00:29:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797841772; x=1798446572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i1PEwToiax/f7+40tf7bk4L/ZoeB3IzH3cnqrOz1bGM=;
        b=DL+KM2xicjYEnmtPG8ujgHjwis/9Kfr7NiTC+EWkuZY6DlsuURfjtU3qQwGOZPfZY0
         Gt11sIfMjFc8MjmT6FGyl3Eu1iZK1RyYe77At4QPF7LmhsLOAYDsvo2Jt2YgRmxh2dIf
         lAhXDT0w8UbkcOyFZD2QLECeDqmi2uZWIKXWV+U0xpCuw35W+qfcKZ/bCjmLGgzhjID/
         fj/EJacmh8iLNGcq3hE7cOFq+vQLT8BzRSTB62DfGaS7smFQheNxLO+QxIADEa3gv+hJ
         tifl37VxiFGM7Hnm3p5A2+Lq4HGO2BKXyMjz+6JtcuEWQ+YGJuMUiUU9zNSgg1FI5D0+
         /ivA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797841772; x=1798446572;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1PEwToiax/f7+40tf7bk4L/ZoeB3IzH3cnqrOz1bGM=;
        b=nYn2cRyKFId6vLDLrSx6hBgx9ntIkagyGdbPF4/Sk2eblfpI5DZJIMivRv158KcTC8
         ckp3GnKc167zdxPwPevXmaG/AmmpHNNDcsXQli+MQz0OUMi+fHG6afhrc3VbZcU9+RkD
         MEnf3uo01qGRh+cyNLVfIJHvWXX8mXQ4inRy5cx8xwkCvq7ov2OLMggPpi1ku3GDWaAc
         +8zeBC/4rseHjLxqrAW9dwvVUsi+JUr4A5YqQr4KngrPv8Lyhspz3bApmXpMiTwyBpOE
         Qwe5VVMjW7trTZTBq3IvouYJOUWf4pdac1186v/xz0G00mzORld18oNEw1l6GLns+OuL
         /Idw==
X-Forwarded-Encrypted: i=1; AL+hErHEm8h2GX2+p1iFJpTQWIcHDN9R1WtbF7evUgJ+MWlHs3Qktm5C6NxgOQQCxbOX43qvZRpiHsK3kwTFq4I=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5v8K5dTdEiFpB9lsiTfQwjze/ej+MQlCUGdqyaUBKKevfdjMV
	VXYcSUKW/HisyUS8C4NpXKGHGEsIO6ZoNWnR8Lm8FspwH1p9XLBrmNigQ+HufbGvV8c3oZh7F8p
	c/uCiuMI7bUOa7DpBHPrV37FyZjMsbm995VB/243TV97VDaTWeTHKIdlSVhYLcqr7Fsg=
X-Gm-Gg: AZFdTZdgiYaMqI15IyKCBzi2SUiDiBKXdwQ8kJ5BABJ067JHGuACZauzzwyreuKmvjh
	AIT8lKcGsHaSZqwC0TWQ2KjhAdfEzYv5bVpxl84dFUS/ew/3Ni2L05EBhkSGJpf2pBGleQByUiW
	BGGb/vzqSlEqRt2iSdWP8Yf7CGctKz1Dve3xedaB7aEM8SrDTCAcHFABSasAz3VHOVyQNTBpyH/
	hiusJKstSm0G88APL9OvYVLJqKfHvT6zWrBPE9ij7EWyvgP42vyFzU3GYtPsCSIGn3lathd0LMr
	PmIMgNG12hXS3kes+DtHtykB8IFk+Met4aLVTaLG1pojM7QRFHH0AsNNNH7tCVOLll5nwbxWha7
	R6NEXYrQPBjTZ/jDE+12Vu4V9rNgQjLlPGywwL7ESe/VCpWyNY3e8UXJnIf1FIr8qWL09/N4PuQ
	Z9CPYVH4BBeZoparCpD8VEOKddw4CNao4L+LOZ4aGsn4c=
X-Received: by 2002:a05:701a:cb8a:10b0:1b3:b3de:9228 with SMTP id a92af1059eb24-1c14f468d48mr6699926c88.8.1797841771918;
        Mon, 21 Dec 2026 00:29:31 -0800 (PST)
X-Received: by 2002:a05:701a:cb8a:10b0:1b3:b3de:9228 with SMTP id a92af1059eb24-1c14f468d48mr6699899c88.8.1797841771368;
        Mon, 21 Dec 2026 00:29:31 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm22520562c88.1.2026.12.21.00.29.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:29:31 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Sashiko AI review <sashiko-bot@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH] arm64: dts: qcom: lemans-gearvm: Drop duplicated reserved-memory nodes
Date: Mon, 21 Dec 2026 16:29:18 +0800
Message-ID: <20261221082918.620548-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-GUID: VwlFf3UDShuI9ID-RAfrmBgb1pawmx1r
X-Proofpoint-ORIG-GUID: VwlFf3UDShuI9ID-RAfrmBgb1pawmx1r
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfX/H4wdPyQHaLS
 rg5mdDfBIU3LKo6MVHIK6vTDGLKHcRP3swJ73CDHxGGJXwsl5P8id+eM6aPZrGz9ho8EJqSMB+i
 UO/VGGTADFP+f/UcHiU2Xa5p1c8EspQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMyBTYWx0ZWRfX+LZViXwLjWdG
 s30qB0CxyHjoOSpWChdkv1lqT+sLtsjAfDk4eQ4LF7C3eZRx+0nT2vgEYSEl0GCDStgZCmn8g/C
 E9ZUJVpq5IDATmE8lH3KfHD5cMR8yAFGdsG00Jl5+G6uUFeDPM0CocCUQ+EX83pm1k1V2h5aRhR
 sg9E0FAooA5MoABx22L1xfhhe+yWJGTfD1AIdIBavMKB48q4oAuj9sJZE7bIBf8Jb4uXYseaZqj
 3ajqbhz38/BPhlQwUz0W2V1P4rZWKNOc6ArdfglzjV5zzvFbxlpKGTCVaFQYy4vbgj4QaHSFzYx
 vcoiehAYzBI7sBk16lUi49opFrtdqcjxjIcTVPo8zcOAeesuC01epczgeAhWx2JwVuxDlDVeeUY
 afifwPQevHXNRSfOecbB4m0d5pd+FQXEn9dNI91oIi1fte0nQhkRjNtHVW4HPwAxPY65bHv+gOp
 yysaxlek6GV4PCSnApA==
X-Authority-Analysis: v=2.4 cv=GqLXaU1C c=1 sm=1 tr=0 ts=6b28e36c cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=rUCRJp1dR4LrH1ovfQ4A:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210023

lemans-gearvm.dtsi includes lemans.dtsi and extends &reserved_memory by
label, but redefines nine child nodes with exactly the same definitions.
Drop the duplications.

No change to the resulting DTB.

Reported-by: Sashiko AI review <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-191976@kernel.org
Reported-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Closes: https://lore.kernel.org/all/e889490e-a2ad-41b0-94b5-4602dd70ab73@oss.qualcomm.com
Fixes: c1ef028799fc ("arm64: dts: qcom: Add device tree for Lemans GearVM variant")
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi | 45 ---------------------
 1 file changed, 45 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi b/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
index aaa8d96dfa61..796cf687b317 100644
--- a/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-gearvm.dtsi
@@ -2460,11 +2460,6 @@ audio_mdf_mem: audio-mdf-region@ad000000 {
 		no-map;
 	};
 
-	firmware_mem: firmware-region@b0000000 {
-		reg = <0x0 0xb0000000 0x0 0x800000>;
-		no-map;
-	};
-
 	hyptz_reserved_mem: hyptz-reserved@beb00000 {
 		reg = <0x0 0xbeb00000 0x0 0x11500000>;
 		no-map;
@@ -2854,16 +2849,6 @@ shmem63: scmi-mem@d003f000 {
 		no-map;
 	};
 
-	firmware_logs_mem: firmware-logs@d0040000 {
-		reg = <0x0 0xd0040000 0x0 0x10000>;
-		no-map;
-	};
-
-	firmware_audio_mem: firmware-audio@d0050000 {
-		reg = <0x0 0xd0050000 0x0 0x4000>;
-		no-map;
-	};
-
 	firmware_camera_mem: firmware-camera@d0054000 {
 		no-map;
 		reg = <0x0 0xd0054000 0x0 0x2000>;
@@ -2874,40 +2859,10 @@ firmware_reserved_mem: firmware-reserved@d0056000 {
 		no-map;
 	};
 
-	firmware_quantum_test_mem: firmware-quantum-test@d00f0000 {
-		reg = <0x0 0xd00f0000 0x0 0x10000>;
-		no-map;
-	};
-
-	tags_mem: tags@d0100000 {
-		reg = <0x0 0xd0100000 0x0 0x1200000>;
-		no-map;
-	};
-
-	qtee_mem: qtee@d1300000 {
-		reg = <0x0 0xd1300000 0x0 0x500000>;
-		no-map;
-	};
-
-	deepsleep_backup_mem: deepsleep-backup@d1800000 {
-		reg = <0x0 0xd1800000 0x0 0x100000>;
-		no-map;
-	};
-
 	trusted_apps_mem: trusted-apps@d1900000 {
 		reg = <0x0 0xd1900000 0x0 0x3800000>;
 		no-map;
 	};
-
-	tz_stat_mem: tz-stat@db100000 {
-		reg = <0x0 0xdb100000 0x0 0x100000>;
-		no-map;
-	};
-
-	cpucp_fw_mem: cpucp-fw@db200000 {
-		reg = <0x0 0xdb200000 0x0 0x100000>;
-		no-map;
-	};
 };
 
 &scm {
-- 
2.43.0

