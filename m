Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900098;
	b=MnbjGBM85SM08nfVFWzqpycECauPvHI9YHrGS7QccpU2a0urUkmhPQxpx/SXHa6KxHqt
	 lIYLBqT4XAUScJ9QumtbKlL300pXRAZkL5au98obqBuEmTMomntk0Q1INsrpAiXZqhj22
	 0ADC18rFWSv0KHH7RWaDpt6FwqUItHkNSBYAPIBTr5JDx7eKe93Otr5wUzksTnUDFMds6
	 3Tu1TK6ML0SRiiVOQUgD4nFeQVIKkh+zIVXHEFd75+11Wah38pHRBliBRh1Pseg+mOY1z
	 Gz1fKddiJnWyeBq/C1ApgtvlGsfYgqR07gcdepEdGhvCF7KHw+vItBRJ5GnVgz+NUJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900098;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KAI5mZjTVRROlswF9lVRbonwIL/+IJHLhVnqcL3m07Q=;
	b=m3GAvQoBKWIQB0sCSkoksBznZVGBURB9ih4V4JkyJdz9uoYrhIz2mgAOfo5iXQNEUpsS
	 8fNH3xLaOADOxM0ulEPRr41kJbGHJ8iKKrqpdB9GWod5evhX4DE93VrRYu2yyURBDUsEW
	 ck2VSmBPZlOlqNxOObUyVvR03Vmu6wNhPZbyUhIH4fnEOS9YqIeG21GLm+msLSqHCgbaF
	 iE+Wdz/Mg/cFyzHypU9GWD14GO218Zg4vjl6NinLHPsnICgmkLvff4LFkdSfDuIZ6x+y7
	 am8MMGo76BBO73HQcBrUnvlzf0DQ3lM3gZXSGu8IFfb05+qXNaEWsszmcemU0+u/mNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bGkwAjIm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ho4k/2cC";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83473606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83473606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bGkwAjIm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ho4k/2cC
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7SEWN3900677
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:54:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=KAI5mZjTVRR
	OlswF9lVRbonwIL/+IJHLhVnqcL3m07Q=; b=bGkwAjImLQhUjwVB8xETCOFFS/C
	9DCyh91rgfncZyg5TtaE9ZeR18En80G2k4eHpHYPmwzNIg+DyWQapU6SzlPHgBTZ
	cqSp6tA0JfOaimkk5ouhni/J1tFUKRKc2ABJWQGiS7jo37w8yQhWOHLUF57eWjEf
	dUptyfJdba50pffyvmhxeanHfhgjBwE9jVLhZlVcz9E3NRpV4QkXLwN5n04lJLfC
	ib8wDktjU6RS2+/Lepy3grnC6ZubWbDgSAK5g9WJ6X2KnliREhgkmNc4cWc+3u8x
	HtTw+DKbFP7cHF7B9VFueKxkZPj7NtxsA1yXAjjU6GI4kPJxAuLDn/BmrgQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjgrwp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:54:56 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso1177249a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:54:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900095; x=1797504895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KAI5mZjTVRROlswF9lVRbonwIL/+IJHLhVnqcL3m07Q=;
        b=ho4k/2cCOTScjFF+Q2uI7dIsu1rWe4tYI1HMARAMnShGwA6JlznaVFg4bqek8+OeNm
         KgsLIIGcIO+1sATB5YySA47D0AxbKtJS6GsYryAHVUpHLifcGHzGarIRQhjIva5IgMpS
         H7YL6GxMju42LtM7TXi60YYRZZENX6mFqXUmPL1Z3N14fzHIcBwV5rUtf+53d/BnXWMs
         DJSHJffM1XcSmH1j8pCDkiHoXnMPi7RaFI/UOdupnyXDjm83vSZmprKlKV6xiPU5/zxM
         htVBHWRfSzQOQFfwB3DUo92lA5Usoum3FwSCKv5y9pUgCY6eMuAJJW9T1SE96XweZ+GH
         4ShQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900095; x=1797504895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KAI5mZjTVRROlswF9lVRbonwIL/+IJHLhVnqcL3m07Q=;
        b=oIiOIGH6s11/2mTWL01Pv0y0rwtsRSd/W6fK1XiHDLdvdGgm9zq3S5ABEa5bbPvJQ2
         L4zCC/9lsOoGyeXJxDRwlfgGMyDcFT2y8qGRGouJbpzNRyvzDk3G5w3mdmE2uN07bFSz
         BNCvNM7tOwi6hgCDBW/LtUkAaK2WcG0ioWPk0AzNis1ULUDIrsJsowV++5iMGHVIKsm8
         olKz2oz8XRYPOLilEqM6oMMuL2M7XpyWdmmY27DQoWir15UEhsRbdcujEAPdlzs3H9GP
         q/1jdlyKa2WW1/g2ctfxsFvVyshJIb51aoGosFuevc0k7bj70Me7TEu4y30KpfSnn7/F
         TNpw==
X-Forwarded-Encrypted: i=1; AL+hErGdHmvpOFh9LBTI1LWiugGzf3+VfwSqo5BACX88Hnz4Cb80GtGp/zxfnjHSwU1isCT7xl2uP7OUGrLb/ZY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gCii4mjFkumk+hVUn8P093dbj0FQQ+EawKq0LVkMF2s7x4qoH
	Nv5F+fiWumcNQmtaoakYD8XxF5xERB+C6XVVIewS75v3HvILFu+e3/I17aES5gABSpVvODgUCBI
	h3W1ecJ0/ue/DttZ/O/U2Vn2uzkx2Akh4rlFIfhaLRUxSw7wzmJ/u/l0MuawcPfO5O7E=
X-Gm-Gg: AZFdTZcYYOvVdjx2+PLhPUr8MSR/8cDPn9rjSD87OXoT9wdbNoc7Oo3Fa7Xf+hdwoEW
	ovkDSPx4I9n0zXMcd1H9DlACzyN09n9JMdqjRd9QeBmoIxq3Ki8/GednWhMQJBQ9Ne6HGcVFe9Y
	QW9CgLR0rZrHV0RKZypYulZZvDDjVczkDX1rjoIQHd9HOtL86YufEM+9J95DGsqytTiT68pAhnc
	rADhV8SRmiroSO3upJYfictNzUgtvKJuvqTkr9EqjKyee7Gvs+lTLCY2CYHRbH9CdOsKDIUc3ds
	nSMXcWplrtR8mVHU1eazUb3fYTJFNst+8aNk0GIItc/w9EUPU8hwiZbsF6fXMHqzMpEJL7K/Pr3
	Gzxx3YDMr1F01fP81mffpsfJmwUUdsYvyWckJ6NGRR6seePAGImkfSDTBHkTMe0+fEh9wT6Ii1A
	/VgipxsYZe
X-Received: by 2002:a05:6372:4590:b0:3e1:bfb9:55f1 with SMTP id adf61e73a8af0-41c5c7b688bmr6229824637.53.1796900095494;
        Thu, 10 Dec 2026 02:54:55 -0800 (PST)
X-Received: by 2002:a05:6372:4590:b0:3e1:bfb9:55f1 with SMTP id adf61e73a8af0-41c5c7b688bmr6229795637.53.1796900095046;
        Thu, 10 Dec 2026 02:54:55 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474d865sm3334365a12.24.2026.12.10.02.54.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:54:54 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
To: andersson@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
        konradybcio@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, mani@kernel.org, tingwei@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com, monish.chunara@oss.qualcomm.com,
        ppareek@qti.qualcomm.com
Subject: [PATCH V3 2/3] arm64: dts: qcom: lemans: Add missing SDHC resources
Date: Thu, 10 Dec 2026 16:24:27 +0530
Message-Id: <20261210105428.1539374-3-monish.chunara@oss.qualcomm.com>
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
X-Proofpoint-GUID: sIsV68qGSOc4t846tL87bQW64NXbAtF1
X-Proofpoint-ORIG-GUID: sIsV68qGSOc4t846tL87bQW64NXbAtF1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX2imRY2NwWTzU
 6LI1W4Bk2NZzkogLvssuk0Dnce5Mm3qLOsof/j8gU9CYZ5zf121i/JAq/GjBX5kGqFxOmdYanf6
 U9EPiA4c2u+4sAuWYE7vM0m8UBK5Rpw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX+x+teN9isAM3
 1WWGtKCQ1Afn4fOwL1KKhF5BivcawknJFS01LtiyA6TEPTsgqkeiiJq15fRZ7u7U1FN5hVM2nor
 0tCkIOS2XFunXXkG2FlsrPzSf7yMSUnx11mTr/lLCNlcqnLEhHQapQAQ+JVjlMUgeTFMJnOIyzp
 t8SDvciHaUT7S5Tn4ggAujHYVl/0Sw1sGd855PMjCl8Ezr1lI/X6mzwGl29bUFDPCYGTdBAg0B+
 ZvQbXIOXArRa1OpC+UfCM9dIkngVwpIXH/W0nfnES1cOUi9e712mN0drEimikBymbJa8vxKel7W
 BO15rq6QGmvOK+yEdDLMN+yI5OcBD1pGWvvpqrxUK2Ep9ZKZ9kMuX1RwAHhE7200FqK4ew9LqJN
 dU22wYsa44+DytXl/m+W0wrg7tvmtIR/i6puj/vn/ILIam+LQZxf5xh3p1ktqwcJ2/3CT2zZFcO
 dY4neIQaMgm5+mKs4JQ==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1a8500 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=cLkUB6twTbeO1ZdPm1UA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

The SDHC node on LeMans is missing resources needed for eMMC operation:

- The Command Queue Engine (CQE) registers sit in a separate region
  right after the host controller registers. Describe this region,
  along with matching reg-names, so that sdhci-msm can map it and
  enable command queuing.

- The controller uses the XO clock as the reference for its DLL
  programming. Add RPMH_CXO_CLK as the "xo" clock.

Fixes: dfdbe4bf6ff3 ("arm64: dts: qcom: lemans: Add SDHC controller and SDC pin configuration")
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi | 6 ++++--
 arch/arm64/boot/dts/qcom/lemans.dtsi          | 4 +++-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
index 0be39bb9de1e..2ae492455fae 100644
--- a/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans-embedded.dtsi
@@ -1636,9 +1636,11 @@ &remoteproc_gpdsp1 {
 
 &sdhc {
 	clocks = <&gcc GCC_SDCC1_AHB_CLK>,
-		 <&gcc GCC_SDCC1_APPS_CLK>;
+		 <&gcc GCC_SDCC1_APPS_CLK>,
+		 <&rpmhcc RPMH_CXO_CLK>;
 	clock-names = "iface",
-		      "core";
+		      "core",
+		      "xo";
 
 	interconnects = <&aggre1_noc MASTER_SDC QCOM_ICC_TAG_ALWAYS
 			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
diff --git a/arch/arm64/boot/dts/qcom/lemans.dtsi b/arch/arm64/boot/dts/qcom/lemans.dtsi
index 4e1755a7f2cd..c0071e29159a 100644
--- a/arch/arm64/boot/dts/qcom/lemans.dtsi
+++ b/arch/arm64/boot/dts/qcom/lemans.dtsi
@@ -2937,7 +2937,9 @@ apss_tpdm2_out: endpoint {
 
 		sdhc: mmc@87c4000 {
 			compatible = "qcom,sa8775p-sdhci", "qcom,sdhci-msm-v5";
-			reg = <0x0 0x087c4000 0x0 0x1000>;
+			reg = <0x0 0x087c4000 0x0 0x1000>,
+			      <0x0 0x087c5000 0x0 0x1000>;
+			reg-names = "hc", "cqhci";
 
 			interrupts = <GIC_SPI 383 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 521 IRQ_TYPE_LEVEL_HIGH>;
-- 
2.34.1

