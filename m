Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035820;
	b=i8yOJRoCJZSSaBKI6OmleIbR6YM/kvgBEc+6LB2bNz1NOhSCKOCG3RtlQWCaTKN4e+fZ
	 MucLPdZbXieCtxZFZWWBIQT6Azdl59mzLdyYDrCXPq8B6t9OAkcKDItof3VvoL68LgBEW
	 EOj7mHKwHOBzU4vXnGwSpQPAPlpG6cKKLkTlm8AyqBl/i+c2ynAhTxZUNZnRzrOCbuNuw
	 uaqMsSz1eHq9yexu0mjGANyPMkusByc4IxW5qKSfWlCcpELEYTQqZ4wnEMX6W+ooRgEVY
	 GejvdukF3muOOMWuk4Lb1lin32BHle38aV1pi0hosAN0QB241FHlbSGWxX+7zYj0eLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035820;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KZpWdneV4n4yWijA4/LI7wUpzAxZpfluK3oz4bp/sbE=;
	b=ZOmvwykGpte6Vl9i6gbqt/4u5UifucDQQMc3eeSTaSF2mUqJP7pKd8qdSxN44wrz24XT
	 xQbTDPVaXn3oU1Ykj57l/mOcqf9IZ8/mKwEFcp4/vIw0ymAHlvPIik5VOU+UVdwQ9owOC
	 pY9LqaKWcoyTTdICZYlFSiJuV4qJj3ObPEGzJdj+BGzCyXli+NLFfoB85Ronvcp8UzEtT
	 Ptmi7ukLQ1DtnZ18cZB5NyepJZ5JLaML4YFvnk7cn1R+35RABA/ikrWhoRRuI+q/ptney
	 DuJD0LLWNiwCmSnB6D2K0wsSWJJK4o3oZzUHPKrwbFu5pJEfdVFW5cYV9bdrNl1yqpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=caooa6Rc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CSq1aGb8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34222606A6A2
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34222606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=caooa6Rc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CSq1aGb8
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUAHrbC1969775
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:50:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KZpWdneV4n4
	yWijA4/LI7wUpzAxZpfluK3oz4bp/sbE=; b=caooa6Rc1sD/XH5hFl3DNRxXhVa
	YYMjn/Tz8830wgwBrA4KP4jQ+tOO3aD62jVvmTGqr6YJbPww6LB9GY4YXoXXKkIN
	IRCkawHXk16RtgM5cMb7sH8uDaAPPJZkgWx4Oai/oZlh2HMmJ4oVkndVWLm1emwM
	iLwJMkFn60DQPXGUMlDCpvEDXJMuyTx5svhFFbIUq10nKm8se/PZzXLsjDztH5oL
	oXkBJyGVs9+7k+y7VclSKJoD/yOkvP/zF4EGl8s5iwXKlOjTJ+/xO70tYk0inobC
	VOAZuf0cEUJi502BsjBL6JPZgxxYpAgsrjajos5MTG8GksfMFG4qMZXXolg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793g3q2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:50:19 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5364f562140so190757961cf.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:50:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035818; x=1796640618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KZpWdneV4n4yWijA4/LI7wUpzAxZpfluK3oz4bp/sbE=;
        b=CSq1aGb8HqQuQpzzutVP7551IbMNZur4jQWDYj/8zzj2v1Wfgp5gHgYfSoTQd1yg5i
         RBHLAkhjFDuZMJ3ibLvHxFP22ccgd1rawkYVMguaS0QdLlQuhVxvWQG7dt4asuhYv+yY
         9u888FugQSvMm87mUwok0Aclk6nrMNI6J8JGAWssshHH1L4H5tcbx4o+aUVPQOzzzpWE
         425JuCezDEne3jAsHZ7oWjAGrxbnWQCK3NBPAcNj5j/1FP1BIYbGXxzuq03/7mBwdozP
         6UucMY5v39bXWB+LEEF4aDDeb4hJSWD7bo4n27cx5VJ+GqU1OtaGQ9W3EobDe+xja41b
         5ZzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035818; x=1796640618;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KZpWdneV4n4yWijA4/LI7wUpzAxZpfluK3oz4bp/sbE=;
        b=kIm/jkzgaHv6zs3Q67cnmVKzCKqf3X78qgUSiUcqXfL++9/LpN4z9Cp2ggRN//vE36
         Qs54Sv8QYz+5py9hNk1y0unAJvj4wD73bjij9C4DWL+Me3onQ3xxXUB9Mq5NCWxpMW83
         eKWGVIUlxxo9Q+4XHYVzZal5739TiKKUMjaFpB3OVOEDMq+sbaZvELA98Yl/XcTvvZgW
         alSUnhfTP/AkZptPEB9tuqRrbMBGJn9JrleDQ/noMaKFiS0ApZt0S9MKX1e4wn2+KJFe
         OWO+8/8/e5GP/QY4wOEZCksF04hO4+RsI92/P7/Yv6k7F4MBkRnChTL2qsX6lNc2cItf
         JXnw==
X-Forwarded-Encrypted: i=1; AL+hErGakqxVLiga16vlaKAomf1l7DH5YlWbqcZ1332gVGqu3/SKJYTZlPmVNXUX72ds4LA5I18UTsFV8Vu71d4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xPLvOuNDlxeCmGEPjrMJrCbigy2RLslW1PiArY7bDwIDxIX5+
	iccu1pv/hXbbseLV/mYr39RzunTbu+s1tg+oC5D/KyTF5zXTmLcNzdAhyRN5fi2gyMg9qmTIjsK
	WQXQco2M1qbImLJ/2rGdzNa7tW+wDAirtW+PJbaOhfzYZDdeLKMA2SZBz3ZWoV99N5+c=
X-Gm-Gg: AZFdTZec+h5wLbK4TlbSQ7phWmrOLcJFuBGkpJxETHf18mgILP09pjW+vmgbC4KUZJp
	/d/tbzxsd2su4aCXUfGcdshkzVQmbQHPR+f7OiPsAbZ3bUSfvDesi9xVNOf9tP8TYxr/BKF82uj
	7hdbHkNYGrogJl6gsTP9eHt3q+4PVMKucjJnbJLPs9MFExnkrxmsubo0mfPXb6zOMUI++v5jIWt
	2NBijZwrdebN/P0U2bGAYI6QfIGetHvh0GoQnKV3aJ49kMmdLhnT+UkHbBa5sOCxEprPL0LfuW4
	y5qFutqjoqAxKXzvrJvxBCc2AJ6lKdF+aIkPdUMfRZmJ5tx6n5ebSsmob0Gy3F5EEXQUSwVoU55
	zyioHCfmYKwdYmYmjARZSVBPNMvIN7ZiqK5CZtjk3sSLCMDdBssfzo2n3W8PWnNCMJ+VGgwoIQA
	==
X-Received: by 2002:ac8:5c82:0:b0:533:2366:7ceb with SMTP id d75a77b69052e-55d6fcabb5amr626596451cf.15.1796035818514;
        Mon, 30 Nov 2026 02:50:18 -0800 (PST)
X-Received: by 2002:ac8:5c82:0:b0:533:2366:7ceb with SMTP id d75a77b69052e-55d6fcabb5amr626596121cf.15.1796035818092;
        Mon, 30 Nov 2026 02:50:18 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.50.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:17 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH 09/10] arm64: dts: qcom: sc7280: add the Titan camera NoC node
Date: Mon, 30 Nov 2026 12:49:54 +0200
Message-Id: <20261130104955.1288089-10-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXxaxEmrHh76b8
 WH5sSXqrzDkwLCqMbysCf68VGGURPQRyy6tqV/U16M5h/PKtMYQk0qQOSlSb619pRvfiPBD9rE3
 hDTyzCB6rxw3Uma+4Sfx1nk2dDR8LAA=
X-Proofpoint-ORIG-GUID: VfZOLTqcX9T7r2jJ-ARRelNzxUAVoQ4K
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX6/y4faFZnFXp
 DpAtr2zJrVuDtDsCBcjb+PkpuZXRD41rVGFKbUO8bR5TS+dACw8ftPbDsR7P+omwaF2t9gwzxje
 1NXKHZRT71EzfqwQM3W3cR9f/hg0mARVHEy5njO+Fv90nQqV8o/G0F7XI9gctyBtHr+PWdRu7Uk
 C3biGwB9qgrziVnreCtbuHiv7AdZxtgGQBT7Otcf9WH0hpsczu6uA1EbK9/6LRNn/mSNJ6JxzAn
 RyBs9yhAzqvxWpmkuwATtJCMNm+v49XvfHkiTLs9UOJR4FIb3NVxycg0G1/0JRjQo18uhA2ip6c
 BGyzef0xOYTfd1LeW2DsYt2PB8pcQ9ZFMjPUdk3v0VycSFLndMfQ0ELdPLMxe7X36h/vP7NB2DO
 HsdIbm7IyCS8Ei5+lR/oHhBIj29KsGEhkRYTubNvexfslZpxEZ5N4FG8PZ1KDABSTpJI0HtKv0v
 +PbAfM81SyUsnJg8c+w==
X-Proofpoint-GUID: VfZOLTqcX9T7r2jJ-ARRelNzxUAVoQ4K
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0d54eb cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=98FoIlA8JKhVxcQilKYA:9 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 62 ++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 10e9a5279ed6..5c4f8c7d1540 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -5179,6 +5179,68 @@ cci1_i2c1: i2c-bus@1 {
 			};
 		};
 
+		camnoc: interconnect@ac9f000 {
+			compatible = "qcom,sc7280-cam-icc";
+			reg = <0 0x0ac9f000 0 0x10000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&gcc GCC_CAMERA_HF_AXI_CLK>,
+				 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+				 <&camcc CAM_CC_SLOW_AHB_CLK_SRC>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK_SRC>;
+			clock-names = "gcc_axi_hf",
+				      "gcc_axi_sf",
+				      "slow_ahb_src",
+				      "cpas_ahb",
+				      "camnoc_axi",
+				      "camnoc_axi_src";
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+					<&rpmhpd SC7280_CX>;
+			power-domain-names = "top", "cx";
+
+			operating-points-v2 = <&camnoc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_APPSS_PROC 0 &cnoc2 SLAVE_CAMERA_CFG 0>,
+					<&mmss_noc MASTER_CAMNOC_HF 0 &mc_virt SLAVE_EBI1 0>,
+					<&mmss_noc MASTER_CAMNOC_SF 0 &mc_virt SLAVE_EBI1 0>;
+			interconnect-names = "cfg", "hf", "sf";
+
+			#interconnect-cells = <2>;
+
+			camnoc_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-150000000 {
+					opp-hz = /bits/ 64 <150000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+				};
+
+				opp-240000000 {
+					opp-hz = /bits/ 64 <240000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+				};
+
+				opp-320000000 {
+					opp-hz = /bits/ 64 <320000000>;
+					required-opps = <&rpmhpd_opp_svs_l1>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000>;
+					required-opps = <&rpmhpd_opp_nom>;
+				};
+
+				opp-480000000 {
+					opp-hz = /bits/ 64 <480000000>;
+					required-opps = <&rpmhpd_opp_turbo>;
+				};
+			};
+		};
+
 		camss: isp@acb3000 {
 			compatible = "qcom,sc7280-camss";
 
-- 
2.25.1

