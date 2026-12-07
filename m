Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641147;
	b=OA8s5BZZDJAxsSqv/QyFLWLbuRaN0vPuLV1iJObAFssP/X+zT7FevhwTQ2pikIiGQ0ix
	 XTbEh7DJBoUtUT59LPxioWQ6dd2EOuCLSKOxQCzfy3x3aag7PHhauWD8fQAfHqbTMIvmI
	 3ZB5Bw94FZlO2TSjLVqAHKCAJQr0cuoISYyBy1gDL+Sh3SG/koHQ6wNJXgO8hjgcmtyHo
	 Zxo1tWQib3EguLHizY9DW/eZS/q9n5OR8UQpPtUdcstCVA3tvL8iW3jT0nSNIHnqPuLHx
	 2bNmKEXm/IsElc+72C9S+5aH1SXquqyVAbMQ1OpBf94/BEQFPycK+WWrylb/E4t/GfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641147;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ApOkP7HtcTMYqkMTMlydez/7JDwZcrN3DZTHEnuS8JE=;
	b=wSQYtlVXSuvzVM+OY71fprGN9NiRBEsBap2pf3i28WiEz0sY1GJ3vw6ePHvxUTJBZ7/Z
	 XTsZx5usc8zaWJ5Uvd8Tg4alQMjKizTGOdHy5JEiYXcth3v/rHVvvqe+yvUbga/Z8/295
	 ODkTmXvd6HWcwRLF50NWEKKfSF7ZOHr6R9Sm8S0LP4RcoppYV6xYz8UvRfoXppuuWSN5/
	 MTURH7s0QwLy42dYDpgxdbI1lzZ5msQiB5oDcb0vg5osvC85a/0eCY9dpHQv1lHm8uldF
	 FFNjyGrvQsGMvsG2h9An0iHfL0wEUm7trj+TAEfQe9BN3sMRD9T6IrMD31PBvuwqBOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L39X0eZu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hsh30/o+";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3BC606A33F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C3BC606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L39X0eZu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hsh30/o+
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ3Rv2876514
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 10:59:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ApOkP7HtcTMYqkMTMlydez/7JDwZcrN3DZTHEnuS8JE=; b=L39X0eZu5px5IiUJ
	k5xPBk+siGFXQXuZhwLIXOt2SVEv8WRYqyvDmJlnqI+3Io8N3D3hTfoO7GS/xs/o
	OM0n/QizY9F7uZ6sCiy+BkSprPG176n4j/UxJANIPRqLayiyqRHq/cEP2qrfEVZY
	mPKIIPsup4hMhJrYK3gO8xcqmj5JzekN7AVuuUEmL0tTF9bHDZ/LOcl80iUOxGoG
	YjMJTm/hx5HALIOp6ncBb+Kcw/WFnkvUKxjeGvWuAJA2mnQA8istD/W6LcBH8Cha
	2wP5jsY+uOL0O9D6cMahAqUU080j7NJrx8FsEIui0EFCRdX7bVTmEKusqxk66afY
	XQMppw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau8900-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:59:05 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41f4ca1bfso3138686a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796641145; x=1797245945; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ApOkP7HtcTMYqkMTMlydez/7JDwZcrN3DZTHEnuS8JE=;
        b=hsh30/o+mJJHWhUGNFILGBiGFp8P4thSGFql8AUFKcJHxOHNq7XUenN/bl7+ZM7eCB
         3YIf44qUX2Dh2MxSfXX37WFcZXigufKAEFKwLWRq5P5mqQcGVQeMuwVO4QCm1fOAb6uz
         +v1SJNA92iN9Gg+MCgCNGOvnldkx56sRq/GniIJCHXszz1pFWCgTx69hAR9aNr2FZoRD
         0RFFj+jXfhVMHRI/qroJXml9EFOKmnpozJQJuAqSn0whjrptyAfToICrwttGS79g9U8G
         9p26G72gkFY8Pc8iATDZ4GQuOCswEpniDpLYmFL1Yc0Fu8TQ4CNbh0VLB8YP58dkUZ0r
         Lp9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796641145; x=1797245945;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ApOkP7HtcTMYqkMTMlydez/7JDwZcrN3DZTHEnuS8JE=;
        b=c+Rw3avom3GlU86NFYhOUgiDvozyjdxDDlYSS6ITG0qy2T/tY5XrqQmM4g1n6GurU1
         Qs7t9bGLG9q3u9pSJJ8Ed+ntmldLxBntn4/YrtD/JutxOff95kX/g2632NFFDy0i2Hk1
         KuMMPCor7f66ERUW/VZXm9mzfko7bFsB2wuQc7e3x8AFCZY3Fd/0BDirdJufFaUD6Mok
         28BXhsmzEEDZF7SA12U4ryqs2CVU+BkDBKR6pbhd8GqKPEGtTHIjCJXY66MbSh0ARB/U
         GMIEBTn/prIJsc7c9yV6XtmvVsqU5yl6qY0d/D7oco3AXzZ5gsEWSZ29sHZyhXKh6eaF
         LdQA==
X-Forwarded-Encrypted: i=1; AL+hErF3DDtHz6xx7mtsTdCJa27uQk/oCfX9qmcmK9BrK94++W36Zcna+ofA0+5pjNfxTLNDURZGYjsPNat2i08=@vger.kernel.org
X-Gm-Message-State: AB4q+uFM42k4lrboxCstE91AbeM9O+LsbfJ374qdSE4EhDuJwiuyma+W
	HNqSzQWgsgFA470Sr86KOsEJpmLBZh+vOJvcLdmVCeTq3KNQ41VIYQKUZYz/tbBkWDfnOx8/LDH
	bVIAsdGmoPsQ+qebmsduxNwPt8uXPNEI4idiKfSlDu+kbrruNEIIeh01g8BawNF33J5o=
X-Gm-Gg: AZFdTZfO2tuEorrSr2JULPpananH5wdMTGkOUvy5fsspuvVEkM+OZZ78NpjyL4pxGNe
	5XeeebBSt/uOlAidho3Y3F32QUTc+kDpzq4aOeT7vNVNcBdyZW313AL5G4M0XQmrobqtZyRh/D4
	JgPsqiMCW3cb9As3i6sl60hqyj1MWOkTcBDro//lfclYeDwvPp0vK5aDj7Nyl9O391omJhR0nlU
	WqpIhLRcS8gK8XP8yGOrXRcp5khElrVcFqFwvP+srLzK0ADBoEReB42zu+odoQHQQSR/TIFwwCw
	v4cGMLg7SjYf/5fjrK1ZhFW4kGePeUaVi7jtbM9TWfFr7FpbIg7pEbop5hwO0WAg70VeTMYG7Ga
	tosm2L2ZKUrKH0GUt1VnRkQEFAzS9MPluddkcV2EzXgkRt8uc/iGYJX42UVGzXeODxpmnubggrv
	tC4E8yl9pT2Q/6DQS2PtwdZ/jcggXOBJm2
X-Received: by 2002:a17:90b:4f42:b0:3b5:a3:4433 with SMTP id 98e67ed59e1d1-3b5e0653f72mr8812860a91.34.1796641144587;
        Mon, 07 Dec 2026 02:59:04 -0800 (PST)
X-Received: by 2002:a17:90b:4f42:b0:3b5:a3:4433 with SMTP id 98e67ed59e1d1-3b5e0653f72mr8812835a91.34.1796641144126;
        Mon, 07 Dec 2026 02:59:04 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d65b94sm21914978a91.12.2026.12.07.02.59.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:59:03 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 18:58:42 +0800
Subject: [PATCH v6 5/5] arm64: dts: qcom: Add eFuse nvmem cells for
 Ethernet MAC addresses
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
Message-Id: <20261207-nvmem-byte-mask-for-split-macaddr-v6-5-a2598b14abbb@oss.qualcomm.com>
References: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
In-Reply-To: <20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796641126; l=1661;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=4UbL+MzZaG3BpPxRAVoZOlnKVLCshCJaBnERzKz0mOU=;
 b=TXNDmqa5GmdTEzM/NU/bg1xvsLwBwnSUW625LvT5pfEGoiBCWRHVBIQhSOedw2mjIzu8Vsi5E
 PkSoncOzoHEAiSoDr1y7qt9129K96dI6zYy6f0zm1TEvhSoKyuHa4vJ
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfXxoK6D4ooGjQr
 xLb1uVJuwH2I604bJTWwqR943xYb6J/tA5k6me7rq/W5IAYgai0IgoEg67GfsZcIGTuEUZJeN3I
 DncMuhHIcHUKnnAZ4M1Ey36c46fU95g=
X-Proofpoint-ORIG-GUID: sg7ezfzvH5tf7_5d0l_fg6WMSWt8FRO1
X-Proofpoint-GUID: sg7ezfzvH5tf7_5d0l_fg6WMSWt8FRO1
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b169179 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=MQD3KQrEEL3jYbjohHwA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfXyxdoE8wjn4ej
 KxNHQZveubAka3od7aahzoTG09amf39/hvxv6rM4oBsI0d8L4KKptlPvkz2tefuhYMNEB+eyqhO
 /8LzqB4U5wwa8+uBoGoPwuW0yw6H13boxAIdRBe/D71KxzZdZzLrkA4AHVDMZXdhIo0hGMaey1B
 ku2Kh/vW1NuW3bjyeB0lyDc7Kd2+xOub9bowgPBgzIdVqnaVw0ZAPw114HHHtOu20COs7SXJ8IN
 kw10rGStJyibn07hqi/owwHpA/DPKM78RuYBNv0FI0FBozXvefWncQN7YOBZqB/DkbiGp20fmk4
 P/5CfMt8bF3h3NIyRt3pHp+WAi3CMj20zXJrq64En4j3et7KMQqX4JhYcIwpYdbTaiFWIPKNCBC
 pdwHElYEI0GOD2CldtOsopJhCur/11eP9sMVFsBaioTjB2FCxwXckYTE14mTeZdrka7PxpRu9DO
 Jr4xx1x97tw8nT8BFAw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070033

Add a QFPROM eFuse node to expose the Ethernet MAC addresses for
EMAC0 and EMAC1 as nvmem cells.

The MAC addresses are stored in OEM_CONFIG8/9 registers starting at
0x360d4320:
  bytes 0-4  shared by both EMACs
  byte  5    last octet of EMAC0 MAC address
  byte  6    last octet of EMAC1 MAC address

EMAC0 reads six consecutive bytes (0-5), requiring no byte selection.
EMAC1 shares bytes 0-4 but takes byte 6 as its last octet, skipping
byte 5. A byte-mask of 0x5F (0b01011111) is used to select bytes
0,1,2,3,4,6 and compact them into the six-byte output buffer.

Only 8 bytes are mapped to avoid overlapping with adjacent QFPROM
devices in the register space.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index fdbe290350dd..8804629a9974 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -2116,6 +2116,26 @@ llcc: system-cache-controller@21800000 {
 				    "llcc_broadcast_base",
 				    "llcc_broadcast_and_base";
 		};
+
+		efuse: efuse@360d4320 {
+			compatible = "qcom,nord-qfprom", "qcom,qfprom";
+			reg = <0x0 0x360d4320 0x0 0x8>;
+
+			nvmem-layout {
+				compatible = "qcom,efuse-eth-mac";
+				#address-cells = <1>;
+				#size-cells = <1>;
+
+				eth0_mac: eth0-mac@1 {
+					reg = <0x0 0x6>;
+				};
+
+				eth1_mac: eth1-mac@2 {
+					reg = <0x0 0x7>;
+					qcom,byte-mask = <0x5f>;
+				};
+			};
+		};
 	};
 
 	arch_timer: timer {

-- 
2.34.1

