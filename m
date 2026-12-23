Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016360;
	b=os4EdhGPJQko1mxyNdE/BDaZVEoloz76a9/so9xMHV1oGHKImQiGKnF7n2gKzsFKBlmk
	 X2R/askXv2A0vmyMaOIyjvPqNgQE9N5j6t3BSHImBO2TUieJTyQya3py13pgR8ttxFrP9
	 46Ac2RUEO/5rMq2e6zoFPWdehkIO05MVmNrA/0nmz4TBUIuLRcJR+xTg3Cantf2wu+vF9
	 mWr7yHe1QVlZDajbRcjsQN/XZvYoJhJQNmjB/fqtgFMwKA1Wh9ARP7XLlT8jM0aYjdYf4
	 lOAoZzEFWPaEoUWhBV9U0G3h6odOQ32WDad33IpPr5b6OScv31IxDpwN8Vua2YQRuqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016360;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/4wEwcUJbzvKP9JYPBfBbIvnBeRVnLJ9IXp+0YBTSS8=;
	b=D56U2UyoeTsQ4Xw4N2mMA6n7YDoRA8qN8h8DVxgfk+jDsPwK3rKt9uicv/S5WdjjVQhV
	 z9rwZlxjNUf9YOuZojKa5l0cJlSL4wVDr9XqZG6Yx4l4zupMJFcGCOWc8IhQ9/v0oLcR5
	 UPD5dlGBoo8wrt+HzF7MVe+dEX35hsUIfNmNDtLnvw1nxh/iXccJY816B5Fott7i0OGwR
	 MrQ4bxHDmA3vXnEW6r5WweENCvGh2qGKK8ZHcu+73uAI5kS+1VrbPgH2W20npjyv+63uk
	 vHx6P0oRQwOqqNif6B/MFWLsEn2GfoiNFov4kXd5Qsd5OfaccmW+sBNVgu9jZDAlY8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O1RKMfRf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=esQ4gOmY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA7E8606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA7E8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O1RKMfRf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=esQ4gOmY
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pR9w1020734
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:59:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/4wEwcUJbzvKP9JYPBfBbIvnBeRVnLJ9IXp+0YBTSS8=; b=O1RKMfRflZAITc2c
	77uBJg7lSMyxhMMOmpmhaJuAEKgk50tHup8cLs+Ve74rMoOZj4+FuhBLMymtKAjL
	bl3JfiWGP/VOWXukbTLarfEkpJ3wn7m16gfHyJcL1IfNnfU8514ucCI3hB/eTx5C
	dB5lZVXrb8blbGSo2z52JaASb1J03ENzWONLGOBXtiRuX1CEPga6ap/OBdv4PxKC
	0rAxMvd5sY/8cVWnGBz/NAZUFAK3jPfCEuEqdqA6GGSUbeegx9M0R1SfcG6rUPsf
	qUIwCzYSRRX1KfrLmsXpqsk44v+4E21yDJERcy9jFwBSe1BP6LgMGlgvsO9Ob0XE
	27M6vQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1rjwx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:59:18 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f7779e3249so14536855ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:59:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016357; x=1798621157; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/4wEwcUJbzvKP9JYPBfBbIvnBeRVnLJ9IXp+0YBTSS8=;
        b=esQ4gOmYBeMiPz5QhMBMmgetjV5gixBD4/kj3ZW88CFtfZgIYZIq7T71XL7UjtqRIT
         GBs7pZHbUollqEdKh6TTrBUc/3ITpRFuJRvdn2CTE2r0Oj+mtyNUnfYuCc6Xtq++HHXf
         j2INJ9zoewAIp1VYfYwIp1S0EJmCGsLNSU8bsAnjn7R33RvADTg41R4Q96nYEcgLoL1J
         KcYDwPqf1cQj2uSvlZhxQdJypW94lEl0Nea39H5JPf47kI1vJhMKSojRiGwYVGpXT7Xw
         BUSzvIunDvv5fBnk/FOzTp9x/zQqc+LiXp0+X6Dl6woQGlhWyfci6nk9oe+0Lr4yRXq3
         y9Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016357; x=1798621157;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/4wEwcUJbzvKP9JYPBfBbIvnBeRVnLJ9IXp+0YBTSS8=;
        b=LH9QP967Lo2i6Vu42VESB9woX9/SzEha+c7/IYrfFFVlRCNJV/ro3PTcpZX0gtHvcR
         vbJrnbn1WYcxVnZwqskqUz6eIWsmAE+A8H6fNCKuwZ1Ks6Lj0eWVJy925EW0J089an/Q
         VNRc7t7wqAgA5SH6a9JLNSG7gPxrTdbokaf4DZxdU/jmc5v/v1LtDng4yzpPzU7kL5/C
         DsyIPbTGTdwLHfMiCXTltP/xFeGb/+S1KvyDWaduRl5VcQl6HuidILNkRzWa+2uoW5el
         TizQvRB+rNbmVibEcVC2PDG7NEKRk/aZrK4wUW5E0Z4GJmtafGt9xoVSgixwTfySoROz
         P1dg==
X-Forwarded-Encrypted: i=1; AL+hErFyR7H5K1BvJ28Ywmph+dxNTUSsRDzsxjmKXUuWtil6+udh5e0nFBMo6ggMHlumEQcJ6BiI3vbEpHtUSGM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFU5rlQuuiNZPBb2PzTSC7SmJb41+h2WmnTfOJKLN2gTCZUByLh
	pOv7dP6RewUs1xukGWHwP3Hs4L5mm5gcW4knNyKn/3Vw0SyjHtC1eZWAbWxSdVmUuS/xSWONDzM
	UtYpkZWfTDffxA3LtytIeghyuqkk9Ogwp/QJ+ILvROYRkzpiuyMB/DCztDeE+5P1Dm5s=
X-Gm-Gg: AZFdTZdlo8ni8MhOlhLGAUCVFDn5nsCarMzffWGda4dsRtEMYlfOaL2uzXkcl1kFkUD
	pFx5r0ZPakp+fh1smI6F/YUdovLsVfjs+Hc8931ta2TD4IxEDwXtA5ERe1v5zXYVQOnAsOTwumL
	Si5XGFCY6aubZ6BJA3PTJtIyoSXe+JZjdcxAjeyFL+lhoCQ+J31tIGxXhSj5fjd/LxQ1+wVxRiT
	1T+FI7pCU6SkSwZ8ceQZnAFPf8Edhx5+eF9uFoJJrVqWNsI9pKuSWvJwqsxTtXu5E7KmUzzgbAq
	l5H0ulZ9bmpGS7U74GN2afo5n75PdL5djR6vz3wFaWnQnU1Zme+5yc4SUGDW1wJGIrUhYy0w0T6
	P23dMIczoybboO6/UrecBSMR4MDlOzuay+KrRjM4JKMNChar5IdOl664fFe0yOd17+aKF1stbQU
	OUW1QF+510lF5Yn8s49JJzAIx38DadDdC4DqqhtBEfpLSG0Xq0nw==
X-Received: by 2002:a17:902:da87:b0:2f7:6fb4:cba6 with SMTP id d9443c01a7336-2f7723dafebmr43568405ad.57.1798016357487;
        Wed, 23 Dec 2026 00:59:17 -0800 (PST)
X-Received: by 2002:a17:902:da87:b0:2f7:6fb4:cba6 with SMTP id d9443c01a7336-2f7723dafebmr43568165ad.57.1798016356883;
        Wed, 23 Dec 2026 00:59:16 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.59.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:59:16 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:09 +0800
Subject: [PATCH 8/9] arm64: dts: qcom: talos: Add dump-table node to SRAM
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
Message-Id: <20261223-memory_dump-v1-8-d2c00c463ee4@oss.qualcomm.com>
References: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
In-Reply-To: <20261223-memory_dump-v1-0-d2c00c463ee4@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Jie Gan <jie.gan@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        Yushan Li <yushan.li@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016321; l=1226;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=fuSo1Ga9NyEYeriNJKiOIVdVFXIB2TCIgqJPy5BFtt0=;
 b=DW5YU4Kw40n2CXSTf6enNnU0aMpU2FEdBRP75tsNu3haPa8mupW3xZt1sQ+aAseIbqp14CMxY
 b9QM6JZ0MHbAT2IhTPfhhmCDmMWgEJhDulMRP5F5L01q17cb9nt/+Ov
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-ORIG-GUID: t4SWYhb3WZ0bF3ozAnW5DAtP0s2swbrL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX6DNnGd+KwvC0
 kzRAc1CtDLQqb6H8i2yXLLjA2nzoC4uxf6JAVIKkrnvaXdfQ8rt+wHlIdQrgJnmLqgnK25GLQex
 +Turt+ne69G/KHkuEMTW4uO3n+VUzuI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX0lEg/eb7LrHr
 urwI+MtghK1/rPwLqkkkDSc+Yq66N2p5vELdK6HTenLOcavMifc0Ooua49eDQaRzU83n+EhoLoA
 K7izGd3Vxi7O5briJnyz89XB4O5YDoksq33YChdy9LBAd9RFguW2WwDypLAFPOuklYzMtgmnefz
 /TDlcAmm/uBZMBewtqEwtZSRzUf/WxMWydoXZ79/RIyC+UshJ9QGAf9+vm9sahds4iuQSrHWEjx
 9F61EOL/KcCG9IZErgBZw+OiGCcW5DenLGGpHqe3BWVjRcxCwe+JH4E/DwDhZp5RCeKLVqZGlOh
 8lPcRL2yRkDTeZjCY/PdscAfni2K+dMm4PBjcTJfR47DcxjVWKm7RcNz/D8zNs2E2SwGDFJbWQq
 AA9YUcQN4BV/bSzRx3pjl2AwdEwOwRbIhxm3tEJWd91oEdR1qOIbK6XY2aEGo6NEBAaO4UNW7bA
 3ktU02MHIjW740HO1uQ==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2b8d66 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=YMLgMSQPQz59ch4qUPEA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: t4SWYhb3WZ0bF3ozAnW5DAtP0s2swbrL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230033

After a crash that ends in a warm reset, firmware finds
the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size.
Their offsets are fixed by the SoC's SRAM layout.

Describe them with a dump-table-sram node under the SRAM.
Talos firmware parses 48-byte dump table entries, hence the
qcom,dump-table-48 fallback compatible.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/talos.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/talos.dtsi b/arch/arm64/boot/dts/qcom/talos.dtsi
index 1d74e459f892..0a155531024a 100644
--- a/arch/arm64/boot/dts/qcom/talos.dtsi
+++ b/arch/arm64/boot/dts/qcom/talos.dtsi
@@ -4731,6 +4731,13 @@ minidump_config: minidump-sram@1c {
 				reg = <0x1c 0x4>;
 			};
 
+			dump-table-sram@2a010 {
+				compatible = "qcom,talos-dump-table",
+					     "qcom,dump-table-48";
+				reg = <0x2a010 0x8>,
+				      <0x2a734 0x8>;
+			};
+
 			pil-reloc@2a94c {
 				compatible = "qcom,pil-reloc-info";
 				reg = <0x2a94c 0xc8>;

-- 
2.43.0

