Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260349;
	b=pMOcIpd6p1IGv4ZpcAifgPBUbLnOv/VuCUvyDY9BU9Jov9bG0H2fcIitQCIdjq3jMT82
	 CecCvVCvzKg/qEJSrhDMI7DoHLtahjjl2OGIRwfr7ZGklPZknOCBcHN8ZhUsiey1DukcD
	 4P0HO5gs+iascnIQyeB8mRk+xL9/91UcRnm2LhGo0uXK1OG8r3RpMt5njTqyDzLb7CCE0
	 MSLJZba4DEKceczMYHTvROidBDRp7Sybl4KqYN405pX6tayxFvozTB1ZCsgZ7zS8rHZx5
	 +ceGix0GV64pg36neZVsDoS1TAw1sOJKwyohkuz3Bcak6yJmmktrqBxsWZAZ6XkEDtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260349;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sSG1XF9MEDWOQVkfrmvMd+AhvAd7CvF+2af4GaLh+Fk=;
	b=U3C280Xk/jKEm/xO25/FOMNKnCcBiG+0DVBYne2wHPFtwWr4Hndat9m/21Ej9/djcPYY
	 5hRuZZ7j9AKfRPYsk4Qvo2FN4fZNzYirI8rv+L7NnyyZLEbALd67ROSNK97Syx76BZaY+
	 UKuFNqCzyKy+awFEWWY59icjvbeO0khac1ABEL4yehJo3t12+Vm8cvZQmCAnK2nQxAqli
	 HDOXChXKznFze5JzqM5nBXWynEga2e7kgHzMQzbXEqhJL96DW07sF7BZcsZt/uyRhSr9+
	 8QkTvYFqSUl4yd3X+7zFnUBXmhkjMfPLFGZ7Q4aPSqUYnCgQKmuH5NIL3iHzZ4qwm2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gZOnhqAl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CdmeFafw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E46606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27E46606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gZOnhqAl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CdmeFafw
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkJZH063463
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:59:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sSG1XF9MEDWOQVkfrmvMd+AhvAd7CvF+2af4GaLh+Fk=; b=gZOnhqAlIzDyqO3i
	qmN1gOXcj+gCUhPnujifealJCuzcRiS6WlCd+ILiqJBz/KgJ5oMI+3ywslpLpst8
	8b2RTgtwKWKaVR0y79Snp3OGrFOUdlXK8joHywEeLZz1SHIXoBYwyP8+c8Rs5zJy
	IpO9qwo4CL9ldSLssOHGC4RoGl2hvxNitrga47zyTBlFtDHS3FLRSvPq/h6/fQkj
	9jwtWm93Yl+RZkrerUmkHoaoGmF5jJRWYubudPNZRumYxzRFdaupoJg+K1YVhOk8
	HhM796fNEvzmkMmQkaWeokX0g8EJ5kiMMLuofaln0o1GAUUGduLDUtL1XGaL151h
	fLdPYA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcgyyu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:59:08 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b890462b83so3683596a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:59:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260347; x=1797865147; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sSG1XF9MEDWOQVkfrmvMd+AhvAd7CvF+2af4GaLh+Fk=;
        b=CdmeFafwZZm8w2+Egh3Y9UGfetCMtooS17z2oc87NgzqRjdqQ7iZWQKvDfdsnB7RaC
         79qsEIRKiFRLKhh/8XVf0D+3Vo4dTyzJKA0mO4YURrVYxrkGTXDsBbny3XmuViBAt6MM
         +CdjqB5AKstdxTLH1WFEg8RW1M7abcdOw38kY2rjxEqGlqFdbwmk+02IToyzxeI5vMd1
         YxchRPQMauaRTEsIUPrHFCKOHMU9mOLwvwYgekuJNsqz+3T4S/Hx/bkWVl2uCoRmzguj
         EeNVYMFwI0SWF5sdSUFAQUpINvUr1TyLOxjkKVrrNY93SqStu1MNhNUE4HxtfwmlOXWQ
         xkiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260347; x=1797865147;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sSG1XF9MEDWOQVkfrmvMd+AhvAd7CvF+2af4GaLh+Fk=;
        b=HK7oYuZfYyo5RmhLP2UNgLGZHA/Wvix/eWOQGlDx8Q1mCDhBd0qXyxyltCbvwc6HyY
         oKaWRNu1Tcb3pHpGGaGO1IHzszvKrJsXxr9M+MgYHMRhlX0jvn3kpDr3ntBZtZkSBgVn
         1hbDNOk6DdjouqhF69OlFbxZb2UhXg+3VswKOs+79PnKplwy2IW0lUuvp8feMqAYlIx8
         5++rZW4W1I38z6DV3WjYBvkW9g0evb8PYmtX4IDl3RJveuxVv+Q4iZNOdm6oQcn0F1PH
         uORoGJVazy9HZ5uhJ4HGnLMfbix1yKabddjMg4QwVyYvbvni5ytihEe5CYfqa62DpSkq
         l1NQ==
X-Forwarded-Encrypted: i=1; AL+hErGvXilg52R8Vd18voxAJw43tv73dSJ4bmToR7vKuWll2MKWj9sqmaoWOBHEqnUuYnFFM8JJilNk9VXKw4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+dqIOsUcjp28Btg1G5qngzzTSY+vWMClbCUUSPGtBdJ501CQy
	EO9tWrr3tiHg5gqyFazSIIfqMJpZgEfajA2OLKDEezwY+T3BgEIlLY1jFqbh0Wd3zlOZTFyWAP7
	WVCg8o96s66DFPy6B3jrDmZkKl5IRy8rwgP3zREF1iJjh6+teQvTLAf3HPSZxlcNCR+Y=
X-Gm-Gg: AZFdTZcRLKasfHWjfHBc4TYwBLoxhgwky6qYde/4QImIB1xtSuWpcaaESsRhidfWxQh
	5zDbFe+WC8XFIDqpUhVrXZjxW8CuvXyF3nDda6/V9t/lBa16d28r3gWdUBG4ZlXVHncwexfsN7l
	Ap+59nd/yIK8JV8jJQJMHsywJb1a1KgRZueKrUWmltljOiXfWpo5z2JibPwydGfZHu3u04k2Trz
	DhZibeWJmBpRI8q/6upGv+EmEJuYj3eY+6kStmFV+RwJhjaqwU7+g//wgYXzw3D260yAebfGrS7
	+oi5ThVvk9cb1RWpeRi4opzmYW4h7WZm3ydf0qIcMwspruutj9B8kfeULwFSROw+0KDMbeaPReY
	jFqDZoz6+hlAYGlytC4g6otTcza1DvDA7yehyIB2nPPNItjxyc1yYjyAiWJsjPozvjWe+PAHrFn
	bj3rI4rnAbKkp6h607+e/M7eQWRENbTrCk
X-Received: by 2002:a17:90b:5404:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8e9fe1615mr4480808a91.19.1797260347248;
        Mon, 14 Dec 2026 06:59:07 -0800 (PST)
X-Received: by 2002:a17:90b:5404:b0:3b3:9ce9:f747 with SMTP id 98e67ed59e1d1-3b8e9fe1615mr4480750a91.19.1797260346641;
        Mon, 14 Dec 2026 06:59:06 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.58.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:59:06 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:55:34 +0800
Subject: [PATCH v6 6/6] arm64: dts: qcom: nord: Add MPAM MSC nodes for the
 L2 caches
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
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-6-d66399ede171@oss.qualcomm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260237; l=3174;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=nh6GyddSlATafxq4IRZM1X2fNmNER204oAx4kxmBwhw=;
 b=2s0aNqfIYIBR6NlrRSrcoboTSVfHUDJoG1ARoD07FK8I6epBxGRpo7xXoZEKmOPGB290C1J7i
 9+KhyuweLJsDYcrSf3wPB7wUruDZqIcVxyBDrf1Z9YRJj7pM4Q6/Iao
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Proofpoint-GUID: epnpl54ioJjkg0OMcXdFFOEDLp7VLmGl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX3IrBfdAuPM3z
 tQgBLe9PF7irmcy3GO9d/9yBMqN5qDsP1MY+jyNmqGXRjB7NCBpL//5I8fvxSVVAh6Wt4R/b+jq
 upo88c9uUIGP/N/B1jhydm0/rwD1hTaq3NvG12ZDM55dYlDq/Bez27Rer3ufv+rNNfteqHoYnwQ
 kh4QPcZ0NxKb5nzJwDLGNHt/ycC2BnelWiLROvUMiptDbAuRK1irfH5tPVSUXH4pCntQAh0QJWL
 cBNl+oW8e64R48XlOBaeGp2S7sy/MoQfgS5JbhYYK0F53BoFsdkvTAqgKtIvSAh4e77iXDTFRqH
 ujYRsp0TvM+XM/l5yvdMF3v/TN78S0nxlegph+9g4DrVXftXcKAIbwO58lQ+p0wJDCLJV06r4hi
 mB1NeNJgAtkcyNG0HWNchYVsmYcLk4UjS+gh0QbquSQ428EKIt+wORgNYm1/XEm+EfbsyAJiZqD
 ttZGFpFU1lbledydhMQ==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b20043c cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=SOWVPGG40zWAznzFnVgA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: epnpl54ioJjkg0OMcXdFFOEDLp7VLmGl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfXzknXjOJtvjyb
 Zn4F9UMpX9JaR96VQyhFtgxgX8ggKdJABn9Yk1o6E+DdsF/1LwKiMCd+EQ6afXNAdISATbewKiR
 ezzVje5iEFmdT+3qy1sAvVP2UFv7TPc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140059

Add an MPAM MSC device node for each L2 cache. Each MSC is nested
directly under its L2 cache node so that the cache node is the MSC's
parent device and its CPU affinity is derived from that cache.

The L2 cache nodes are placed directly under the root node rather than
under their CPU nodes, to allow the MSC register region to be mapped:
CPU nodes do not provide an MMIO address space, so an MSC nested under
a CPU-parented cache node cannot be mapped.

Co-developed-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 72 ++++++++++++++++++++++++++++----------
 1 file changed, 54 insertions(+), 18 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc496..c57edbec4932 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -29,12 +29,6 @@ cpu0: cpu@0 {
 			power-domain-names = "psci", "perf";
 			next-level-cache = <&l2_0>;
 			#cooling-cells = <2>;
-
-			l2_0: l2-cache {
-				compatible = "cache";
-				cache-level = <2>;
-				cache-unified;
-			};
 		};
 
 		cpu1: cpu@100 {
@@ -101,12 +95,6 @@ cpu6: cpu@10000 {
 			enable-method = "psci";
 			next-level-cache = <&l2_10000>;
 			#cooling-cells = <2>;
-
-			l2_10000: l2-cache {
-				compatible = "cache";
-				cache-level = <2>;
-				cache-unified;
-			};
 		};
 
 		cpu7: cpu@10100 {
@@ -173,12 +161,6 @@ cpu12: cpu@20000 {
 			power-domain-names = "psci", "perf";
 			next-level-cache = <&l2_20000>;
 			#cooling-cells = <2>;
-
-			l2_20000: l2-cache {
-				compatible = "cache";
-				cache-level = <2>;
-				cache-unified;
-			};
 		};
 
 		cpu13: cpu@20100 {
@@ -348,6 +330,60 @@ domain_ss3: domain-sleep-0 {
 		};
 	};
 
+	l2_0: cache@19870000 {
+		compatible = "qcom,nord-l2-cache", "cache";
+		reg = <0x0 0x19870000 0x0 0x2000>;
+		ranges = <0x0 0x0 0x19870000 0x2000>;
+		cache-level = <2>;
+		cache-unified;
+		cache-size = <0xc00000>;
+
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		msc@0 {
+			compatible = "arm,mpam-msc";
+			reg = <0x0 0x2000>;
+			arm,not-ready-us = <1>;
+		};
+	};
+
+	l2_10000: cache@1a870000 {
+		compatible = "qcom,nord-l2-cache", "cache";
+		reg = <0x0 0x1a870000 0x0 0x2000>;
+		ranges = <0x0 0x0 0x1a870000 0x2000>;
+		cache-level = <2>;
+		cache-unified;
+		cache-size = <0xc00000>;
+
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		msc@0 {
+			compatible = "arm,mpam-msc";
+			reg = <0x0 0x2000>;
+			arm,not-ready-us = <1>;
+		};
+	};
+
+	l2_20000: cache@1b870000 {
+		compatible = "qcom,nord-l2-cache", "cache";
+		reg = <0x0 0x1b870000 0x0 0x2000>;
+		ranges = <0x0 0x0 0x1b870000 0x2000>;
+		cache-level = <2>;
+		cache-unified;
+		cache-size = <0xc00000>;
+
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		msc@0 {
+			compatible = "arm,mpam-msc";
+			reg = <0x0 0x2000>;
+			arm,not-ready-us = <1>;
+		};
+	};
+
 	firmware: firmware {
 		scm {
 			compatible = "qcom,scm-nord",

-- 
2.34.1

