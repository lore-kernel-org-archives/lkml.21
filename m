Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309623;
	b=GGpBCOnhIU55FWr1LuYLmSGl6717a/xKRP3xcT5JjEAxI694TB6pDGlOGwd5jByNKpjz
	 5qK3o2ZOOsb9Sb3spMaTHgCacTo41NYceqQaVZfuvtS5mhniZF3SjkRASAOfBcWkkgbua
	 8pnjoTSpQAvxRQm7MVPemuBE4UZLQ8EXlnIxIdpEpJS0eAzWb2k6/epk0Kbar+DXjwaqu
	 +4KJl4lgxcd8mmBXsZCZ61w+SrORmr3/VN6xQTqNljfRTBIebXcZBSvj2v9vUrHmYmnUY
	 9XGpzHImw1Z4R9hCRW4g8pUIc2GlejvjlNlOdASUN7UImRHeukfOxmW4sgS9F8d92lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309623;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=P/Dii0nezy/6ukDEHGgnQ31MKxbnF+W7T+Qj1GRBcfM=;
	b=h+Kn3vsvW8RP5E1Fu3Opdus/UDigkjKwV/H3jUou1KEPKkRb1AxDP5rHSdf1oAROKYHg
	 /VNhXFREt/rpwdNihLv/qsS7WzNwEl54pP9omzKKCFkdKbPTXatyD8VLI2xZWOjtgbS9X
	 cGY3mR23sP9xsR30MjDLlgpJyn1Cj4a1iYDM7ffHi4mdBWlPRAS6CS5p8xFq6MwFqn8iC
	 DTE4iAzaq8N1HqhVO0YmZ2P1ruyRaNCRSZeTZP1u/2jAOd0GU0gB9dyCSFrnseq6+ztiU
	 /qy9SS+pu8mXJmovHntLCmOVbt1xExuNdUD3EslD/+HnYOOQX1ZyDL6U5ZkgzDK1j+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R93vYlHL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VUUgUl1e;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2058D606A337
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2058D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R93vYlHL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VUUgUl1e
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EY4MO2266042
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 14:53:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P/Dii0nezy/6ukDEHGgnQ31MKxbnF+W7T+Qj1GRBcfM=; b=R93vYlHLQfijDJ/n
	F6vBWCgSOgWCjG7em5yPuuiIZxRx0Kn7YKB+USaenmzoTJBDFIJm3ijsujEraly1
	bAzNx1i4BUiEkGasxOY8kcE/CTNGymyV0XuqRml1o9o31IHMzDXkkFbBn6EZQzy7
	zoDg0O8llstfq/K9fUMU0nkNGHrf0+ukuDnc6aA1QfSHuWmo0sY2XAO2VIYsMAdR
	xe6X+s7ylWJI4ob60BIDJEDSSWY+GqEagPJPcNqN5RY7nPS12fuhGhcL1i2QeseC
	ixZpRjYzKow2gtaiQAmwUFVu8h7NEnskuAMniUa/nrOVfYe5dBMYhxoatl0Tixd5
	P8vLPA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6dus4qw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:53:41 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0291cc0f2so187329385ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:53:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796309621; x=1796914421; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P/Dii0nezy/6ukDEHGgnQ31MKxbnF+W7T+Qj1GRBcfM=;
        b=VUUgUl1exI7W4SJgdiQUIy/xnHIkaNF2f2Su7PaTdySSXyJMiACpvA3wEYxeBz38fI
         nvIjUBphH1G47Bydls8eQXmI0vQfNe1DM+TtrJFhW3DZBoZ9EtbaM21aedh6IXiOR8tF
         1NgRb/r3p2PI+sjigp1dflg7o+NYh+u3goPi5I2NWgp15F5x1WIfvlvqUbGEsZ7Mjewg
         1eRDhiyMKZaz3vGGjzdjk6LGtLAlGRgGcnhzzkcine+8aRB1DsdB/mxtzhD3NPlfs5UT
         JJIVA34WcWoi+b8yNv7rxIipju5XLLnVkI2rRXGimGLIyXjBPZKy3U9d7eDtpf3mYtVi
         RE9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309621; x=1796914421;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P/Dii0nezy/6ukDEHGgnQ31MKxbnF+W7T+Qj1GRBcfM=;
        b=Qm5GXxUh8pz4fC088EWZY/nrq6JafwevEnhOJoToHCQoHuNANk58gz3bEGd3NuFfhI
         izxG+WXJrgf1RwJO6Edb2nbY91GADKzuj4zZn7bD8ZEIx6ZzGxSWGpe127Dvb3t0HNwV
         kxqTXI2DR2yDTUhyDc3PTrgCXn9957ISpaXunZnG4TbsHVp43ATb1Lmstpnh8qIVXgXi
         JgGiP3+lzHYIBoV+EJj+z+0aooH7A1G0LBAHW5GBPqSAVw8NbzLMeRrd+HtodvKBUY+v
         gKm20eNKzf76EReDXJUFj/VtnF57VPtmhIhSL9chlLXV+88y69oGuBGVA6r3BQ4Jnt8C
         yWLQ==
X-Forwarded-Encrypted: i=1; AL+hErFEqw+Vi4Easd9F8yB41kF2gdxAW8+MeUWnK3AiQpFJXGYCtJ9cRbuRSIh/r7HUSRs1SQ5pRwxAMnUxRT4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8so2LJ4IH6anaGRQadxWckGF9OHH2tvnSXb0O/Pr5B08Td3/GI
	UxtPlEdaiaRGUCERKB000go/YO/xESPI+L24YhoQFoY8H9WfNz4ORgxZNdujQ3WRGBdR8eHznkR
	h6jH0dU2Ke7jS7mYd4laYwx3iPzdjBAzRrzKx6MACRCGUbynkCZx79TbU4yoYgHH0mG4=
X-Gm-Gg: AZFdTZfXM1G3KLmafZmUBVpP7dyUEAOuI1xCB1ZDIDLTxJa2yMxVX48SKk4/6nOmVyF
	mrGWCbD77YJZi5x/+6oqoz5F6PK+EhpTzw6jk1haSqJe7Ptl26cER2+pvv0eAetEUisdP6dNT4O
	KBWTq+/UC2FO76m0qkSY0rN8FBv8GTNsJhq5b0nqXRnBMzLqfGyYOLOBXvk+u9HfaB2wF1jw0Ow
	VfInHg8JPsVXmSkYwQV0/1OJEcKiuT1l0LDNQtiuEGXuTcQUGyBTWJkr1aRBHjqFH4dAKVlHiCm
	g2rkiFTAx/rUqEaNxkp7ko/cuo3B/7fL8hF+SjHf3iJw60hZlxa/aYMqwyQrZE60cYOHSfnC/uE
	2xib/b4t1Q84fAlf7S02HvKWDIhtbI9AgnG8mKNavwG41z9S7QBHzdERav8VOMhjQxE0a7Nb0QA
	+YAPOO3mWkTQ==
X-Received: by 2002:a17:903:1b4d:b0:2ed:118e:7faa with SMTP id d9443c01a7336-2f03f212c77mr490642865ad.37.1796309621035;
        Thu, 03 Dec 2026 06:53:41 -0800 (PST)
X-Received: by 2002:a17:903:1b4d:b0:2ed:118e:7faa with SMTP id d9443c01a7336-2f03f212c77mr490642435ad.37.1796309620436;
        Thu, 03 Dec 2026 06:53:40 -0800 (PST)
Received: from hu-apateriy-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b5647b94sm172307395ad.14.2026.12.03.06.53.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:53:40 -0800 (PST)
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 20:23:24 +0530
Subject: [PATCH v2 1/2] arm64: dts: qcom: nord: Add EL2 overlay for
 remoteproc SMMU mappings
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
Message-Id: <20261203-nord_soccp_el2_dt_change-v2-1-93a7dfcae3e0@oss.qualcomm.com>
References: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
In-Reply-To: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Proofpoint-GUID: LTs-HmLKWQD-1CbhMADCzMdF0exVF_aG
X-Proofpoint-ORIG-GUID: LTs-HmLKWQD-1CbhMADCzMdF0exVF_aG
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b118276 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=Z1WY6L4yYhw8-TYN-yMA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfX8JUWeMjcTYa2
 ZDAjTmnP1F8c32SZQIt8jAQSnBNeAW3NsvOZwG0frUCxrtP+kUowIXCJIjGWMwG33W0jxQRd2+c
 U15/p2mZvSpYTM8UmNThJY2SCN+IUifJErVT5lVAZSzdW0SaP1eJpZPy8hYvXWBhqPIeJ6D1IyE
 ZiOMQguk8l3YqypnADWGoypTr/9jPotCoYbvcz3H/Ke/+rmxjfRouy8T76GmsuW4oP8j3UUdjGK
 q5pJJwwwBeoqKghT0SyN/FfbD2iGwmSwsFUWYTVPgYEU8WFBBZkdEIxMs32DqvZGqiuMqxFkVJA
 aAWnXZKgofhBXx+UTTLdygjnbpDJSByMzc7KF8+FMdX90Aha9omQABZ77GOsqM79hpYmD8uOiav
 sFoW9V8YqvrKc7W8yqYTNKQqt6kW2GiNefLYY4kO/4zHNsqRbuhhfOlyRPnkTlr89GRLDBHissE
 77LrLSuVR6hgcMNC+6A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfXwlaeoUgQCL0U
 o1NRtLb7e+Ej36R1fvqGoOy4n7kWTB13+xncNQQ0sBhEU6vyDzf4y0mSyDPgI61Xshdn8yOuUIO
 l1Vx7nQsIaY5dml4gS3BKf6gDPjiJRE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030059

Nord boards currently boot Linux under a hypervisor that manages the
IOMMU streams of the remote processor firmware. When Linux boots
directly at EL2 without the hypervisor, it owns the SMMU and must
describe the remoteproc firmware streams itself.

Add nord-embedded-el2.dtso carrying the iommus of the ADSP, CDSPs
and SoCCP, and apply it to nord-ride-embedded and nord-rrd to build
the -el2.dtb variants.

The base DTBs are unchanged, so the existing hypervisor boot flow
is unaffected.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile               |  8 +++++++
 arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso | 32 +++++++++++++++++++++++++
 2 files changed, 40 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 19310879349d..efd25483adcf 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -197,7 +197,15 @@ dtb-$(CONFIG_ARCH_QCOM)	+= msm8998-sony-xperia-yoshino-poplar.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8998-xiaomi-sagit.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-ride.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-ride-embedded.dtb
+
+nord-ride-embedded-el2-dtbs	:= nord-ride-embedded.dtb nord-embedded-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-ride-embedded-el2.dtb
+
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-rrd.dtb
+
+nord-rrd-el2-dtbs	:= nord-rrd.dtb nord-embedded-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-rrd-el2.dtb
+
 dtb-$(CONFIG_ARCH_QCOM)	+= purwa-iot-evk.dtb
 
 purwa-iot-evk-edp-dtbs	:= purwa-iot-evk.dtb purwa-iot-evk-edp.dtbo
diff --git a/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso b/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso
new file mode 100644
index 000000000000..50c5057f6683
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso
@@ -0,0 +1,32 @@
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
+&remoteproc_soccp {
+	iommus = <&apps_smmu_0 0x1960 0x5>,
+		 <&apps_smmu_0 0x1966 0x0>;
+};

-- 
2.43.0

