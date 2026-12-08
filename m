Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725474;
	b=A1t2oGWX8j+ZfpnWJOBRZMWe9bbS5yvxgFsIzlvT38gPGVK3Up8BqOAEAPW0L2LfaT3L
	 2Ww/bwZ4vL4mhtpYHAonaQdA1fs0nF+ScW8zJ4INgzxtevNz2mcDHqxwJRgCo0YQODvkN
	 9OvpfDdtAOeFvsFfZrPPR09DK5T3SCDu398F3rn8zPMaIJYqrJ6u6JEYo38B0+U14civz
	 3wiju1rgaHH57G82pjHNXCqqgQlRI82KPsiQcPhi1eLi8N3zbdwQ6uZ0Qxk7pDioAHMjJ
	 cCoy+0bURqfTISnFxsmX09/ybvL1hpBFUdvvzp4DrPREsl88DBxtUj83q8ohs+z1V2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725474;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D2dxhEzbzU+tDHdI34IMNRn1aGoJxQtThd9nXJhmP/w=;
	b=OKqab9K0I2lbZrnIt9vLHnPqqBFeI0Tr4DSLBlCWomCufUQZBFhU1uw8QIh3N9lvOmkM
	 5q7aLVEAaoQqhZdiknQJaF9dsdyBxTfPdVFLcpTtTF8F0NOlRSZlig3nWSBX8Vl2XWrJ+
	 qKiCYIQx2PCOV4zhOrQjA/C2iVkZ+rYoK61Irj10scHXLU07wZDj9Eek+OGUCPbTUViW6
	 d1LJ6c7goHFUHzsT/L6jCDr9K1JjFhjXd7+5uFtn5DYmgQdsZQiAoM7JEEE8TvYKYHwrJ
	 oiKTR39nd9dLHgfH+5KCYz62Dd3bizIM3R6TIEQQ0F8kh8taS+ZE5S4w8c6MHib7R+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AwM63NhQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FI97cExW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74864606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:24:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74864606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AwM63NhQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FI97cExW
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B86HPU32547690
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 10:24:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D2dxhEzbzU+tDHdI34IMNRn1aGoJxQtThd9nXJhmP/w=; b=AwM63NhQ2QVk1v/y
	ctxQ+GMXOT0NWi+o9UF0uCEsWl6yhU1gW0suiBG17Ns137yI3nwgCbpDvSht2//U
	/2hMjCyzWvnC0adZtUJBr0hG5yon/ObcbqLjebd3CuavD+Z0mKPysqJhw0Pf/X9S
	JLQk72vihMgMFZwHQRjUeMm3C6U2hruny7WYAEZJ3WZ8OdGZu0wzYE5DAp2cmKrT
	pd3jNnmfzXFhkF7jD72+L32m1lEZDOgtmRabjqiUuEdWeMbOc0jWZd8qAp+gCrue
	Kojh3VJ+vF1xQz9nQfceaqSnQgAMKheGcqOO+9XblUD4yXB/vQUYAw1AbL6FbECa
	e3rUZQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3b6t6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:24:33 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d414ff1e9so79779511cf.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:24:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725472; x=1797330272; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D2dxhEzbzU+tDHdI34IMNRn1aGoJxQtThd9nXJhmP/w=;
        b=FI97cExWJ8lROeHR8opl8opK9tgd2dJ+smDru+JeWw+Y9QnzzH3Wrkt7xbca5fncP+
         qxtyVGQBt7mKPYBy3mrOvXGVMEwSwrSbggNlHSiQ4cj2DiqJsjrDIdqmzfWXGYX78Xh/
         tIFip0jTNmYGAasLXLhA34Fs/P7LXIilR+EI9rU6fRcPIH+rKS2064GYZ+knYb/DJ/BE
         F9A0fcL4NSO376+fYSnK3TlzyCQ0tYSFMiLlillGpdVbm/aUIoyIFpqBVTsE57Wy6uYk
         vg3V8lJCJqhCxuS036yjEFj5z00HK33jtWAuYkCME03u6/YsbwLV1KAxdji+073tjtYS
         7fVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725472; x=1797330272;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D2dxhEzbzU+tDHdI34IMNRn1aGoJxQtThd9nXJhmP/w=;
        b=tF3s5Y2ougsPIP3ojZGWtS4KVDeS7Ggmn2mPPh56V/oxAektt24qMcWQaFj6LpW3mm
         QPgfDQ7Eg+Gb4WRc1NjgPZVOiuO/hQYByLc8HHW2p1HyqmM/27HH0TJesbXnSVqX2H6K
         MhpBnf+E2BMWhCsngV5VICRE8x8QQ2IzFPfdYgiyGhj3+JfcdPxo+CEY5zc+GcmO58/r
         XfM8T9E9bSS/J+pMevUMYJ/coddyh3qFaOOk4PG72FzvZwPbXRqs2P7SR/rKHfPaQgqm
         /EmxWCEVmj5dDXY9UAHzxPYu76OId5N62oI//sijmjgOxitRExvIwYkjMWstCEJWAink
         6DKg==
X-Forwarded-Encrypted: i=1; AL+hErFKsvgzSuo5Wq5K0/hZd4rgzlAEXI8Muwu2xuawvaD3RjCT6NMfoeyYM3K1V0nonEN6OCTR1WvFnd+21+s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dSd05pheZ5UnZ0YV40nYDRKT/T+b/vT3vasxmOzzWkadNXbuf
	VSfQ/MSLvx3e40efA9Se5JOqeZddYknf1wshCppAPDh7Vrtc30JyuF3mLizrD8ROflIoLfY8ASm
	t9q4qs7gDZWGTqlfBvbBQXUmVYdOI8KBQodfDHNNpu5NP6hJEFcFXHmM1RT7A9uAZFog=
X-Gm-Gg: AZFdTZc5jPrXHCUtCENv45OHgDQpwwJeK4ShNFKiDPBv6qcyh5EYNHBMuaYRJEKZzFF
	X1Yz51H/VgTTeESxX/4v20/PHYM4RIrvZZQWqs5FHeJ1oiy64Lek6U2THQGNiDKzfEGXH0P7hXF
	2VpgJ8tamVRbDKvZANvsjai7GuzV2gLt51jaqqHHUMBOWovw9AmT/mF5jJad2rv2TCUB3DbPQFg
	ej2Atu0snh6Y2ITL6+cOwKl3oH0mD5O7SyQshPj+3QKdtSrqQPkrDTWpFw/rynFUh1NCQDEZOBw
	TUp9iH94OrCx0F3bDdZlY6MWBPv+0p1+99ItOVayPGeqJBvkafcoAs+a980r3UQnCxL0dyRHne/
	lzBzFsFxZLz7svUVcQ6tLx7q5MoY2EsUZWU7Wu6da2JXJsbsdkR/Cx/0hcoHwT6I7ITGCyYzUKj
	akEZDAlJRhJSi+K3iM1xypHByH1ZzodqAdZHUWmb0TWQ==
X-Received: by 2002:a05:622a:4208:b0:535:70b4:3f83 with SMTP id d75a77b69052e-55e38d82d42mr185228361cf.73.1796725472276;
        Tue, 08 Dec 2026 02:24:32 -0800 (PST)
X-Received: by 2002:a05:622a:4208:b0:535:70b4:3f83 with SMTP id d75a77b69052e-55e38d82d42mr185228321cf.73.1796725471919;
        Tue, 08 Dec 2026 02:24:31 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056386fsm111389676d6.12.2026.12.08.02.24.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:31 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:23:53 +0800
Subject: [PATCH v4 03/10] arm64: dts: qcom: x1e80100: Add camera MCLK
 pinctrl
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
Message-Id: <20261208-hamoa_evk-v4-3-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725451; l=1649;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=O9hYJcoXxRWSNXG9ozqMhO5JvPaOhKd/bxrEW3u2X4M=;
 b=Zx3IelzLARCO2lYKSX2TWzdi3Ac93Qicrqjii8Qlqoi8yYb3AG1yHIHg4RrJ4GjSWC5oKISDN
 6+J7y1a1v4hActO4pozEFeK7IE6PFecM0GicapIJIiJBPAqjAhQzg2p
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXzsSP5RCOT9U7
 ewv3JP8YaM14EuBIaL2UVjMB6DXJ6ViAC/4FhCRz13VbCp6CwckmA6DoladZPchTcd4P0JMUJUO
 kT1jJiYlYVPex5VaSRM4fyyMWySVOjJUOcX9NL8maysafIyPAuccy+uqz1fhDp/9sS06XvMeEGx
 YkP8FmFQz5BKHcuZV1t9bmayU4zyDSW31xhCsaGbVZkJmPEBPWOV6b/zMW6nVfEaQnMVnV5b/Pi
 eA2/RlHwUgpNIQaPgy05Slwl/atHS+L42NBLNFAAhpsXn+WmJwVmSsEC7sqGSmDzI4Hx8gwxWtq
 WQXGtycD+OjlmSGBd6sAIgZOkuum0oJ7yShs7X0lmr6Zj8fRzclCmhAlXk09LfppdC+PXQ+Sq1S
 OTS0mAQ/5wUORC2QgutlG7Hk9xpRrUz2wnSAuKcWh0zmO09sSMzuR8i4876/yvNbFYHeqlYiKsj
 t4XfddnBVgTrI2Q1qpQ==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b17dae1 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=CJxunnG-4Gw_g_nGjhgA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: HJUd0WQ80uWjlmRsV_N9mzoFXiZZ-4VR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX97WSls342eOI
 vsbH2/TzBKEwFg8BhJOL4IMcHlpJ+r1Gx41DKML2qS0pJX3h0BuQw5NSpFJJb4iBWyw1O7e1z/m
 q4lmiWcAeYLKNSkfSmlWjbR4g++yA1Y=
X-Proofpoint-GUID: HJUd0WQ80uWjlmRsV_N9mzoFXiZZ-4VR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

Add TLMM pinctrl states for the camera master clock GPIOs so camera
sensor nodes can select the proper MCLK pin functions.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index d941c1086c47b209dd87da1c16a61f0e676c2ea6..b8028318a7479df4fbe4f797cced9f7a63fd8d89 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -6790,6 +6790,41 @@ tlmm: pinctrl@f100000 {
 			gpio-ranges = <&tlmm 0 0 239>;
 			wakeup-parent = <&pdc>;
 
+			cam_mclk0_default: cam-mclk0-default-state {
+				pins = "gpio96";
+				function = "cam_mclk";
+				drive-strength = <16>;
+				bias-disable;
+			};
+
+			cam_mclk1_default: cam-mclk1-default-state {
+				pins = "gpio97";
+				function = "cam_mclk";
+				drive-strength = <16>;
+				bias-disable;
+			};
+
+			cam_mclk2_default: cam-mclk2-default-state {
+				pins = "gpio98";
+				function = "cam_mclk";
+				drive-strength = <16>;
+				bias-disable;
+			};
+
+			cam_mclk3_default: cam-mclk3-default-state {
+				pins = "gpio99";
+				function = "cam_mclk";
+				drive-strength = <16>;
+				bias-disable;
+			};
+
+			cam_mclk4_default: cam-mclk4-default-state {
+				pins = "gpio100";
+				function = "cam_aon";
+				drive-strength = <16>;
+				bias-disable;
+			};
+
 			cci0_default: cci0-default-state {
 				cci0_i2c0_default: cci0-i2c0-default-pins {
 					/* cci_i2c_sda0, cci_i2c_scl0 */

-- 
2.34.1

