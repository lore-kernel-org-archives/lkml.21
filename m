Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016355;
	b=O/H4yG9HyLjsFNfYEQREv+sGJK56U1YtzOpWJlM13bsLZmrS4CtbiRbOuDoqc0/0In5z
	 lCAlfH71s8y48K7DtC8jbi1Fa0UZOHG+l3k5wtfh6acZxliky7RIGx4x6nOhznnvcGWGg
	 rsktL2Qdoyype9csbnIGkOBXOlj5eaA1QFZIlEOqAZuzMOa+NUDPfIIieKEgDzppDRPNl
	 u3mGjAK6TS6E13/Awfi4ZCpoNzZasGaU4BFbdesapSqdCEFjZSZPuCAcXuAY4A5CDcCHF
	 ZsxqQU5VdYmfEG/4KOLM+0H4VZAFnzEjuB8c34doKBIVG9QCz8LQUELofV9CKo+ZxCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016355;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ISQhLx3ArYfijxZwKEZRM8rKEPWKsHja8PbdXb+NPzk=;
	b=GnxP+Crl9IXmroN2J8bzrz9OhO3WS4aa7DTHCpFeW5SM6CPOjSpenYeJHI8dOUBtXH8x
	 0Ya70ldKNo0EaOVNsSymBn+bnLVXHBpxx6pT6W2PxcaEnfm/qEka4vBorAKMqBiNDUxnc
	 gb/Kp2bgi8s9GOcYy4DR06oBYYgMGJTHPcrA+fRJ5jmJGTa3F00UglbOKKkSRg8BheFxB
	 SyWVbl2K6WTcjeoknOjcWRTrYTWxhxMmqabnERjrOgusu/EZ5CBeb4Ycr95yensydYBTE
	 FvYiMAVQhuRvVLh4AQCTNnLnJASo1KsPJaK/X6a2EBkdLEhi0Int/1WF7Ma2lB30rTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anmJ6a62;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UYX57+km;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54B9606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C54B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=anmJ6a62;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UYX57+km
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN8m7xk3175571
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:59:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ISQhLx3ArYfijxZwKEZRM8rKEPWKsHja8PbdXb+NPzk=; b=anmJ6a62rniT8pIL
	XkaLBxnChkPHVIHK1in3VEQU6K9fZNoRWslkZA4976N6zoEubF3xrz3ujZOm2bGS
	HJvbGRiTyMk2ZX48y8axZu1MgoWvK9L8kyX7/+6gmflpc9NwPfUJlvxcnVswM/JK
	GUVzMwBSK5xvcUUXZaFTkg3zTIOk2h2dgMSUFA4ugdfgi9rm9O2PiuwcTYzAB4bd
	gVrjNz5Gx5UZ1yHmpJotFz50JMfjIWLuce8/sLKGbfhQu/yRKMU+PywPIFDC+dLo
	pl7RHM1LkSZjP6VPKBqFkPgSZvMqXazFafOKFl+c38t8NywDSWFkPdXNIXsdjRHZ
	NXu1qw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3yr1d0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:59:14 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f79fd09dcdso1149295ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016353; x=1798621153; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ISQhLx3ArYfijxZwKEZRM8rKEPWKsHja8PbdXb+NPzk=;
        b=UYX57+km1xoqbi4XfefCDir1aDc4axUvzY+g+IEMcRw7PRKI2VwzeD0P7nQ6FgzE7z
         KZeKVUE+Oj+JKj4Ms4xrndhjb9AoTthASOxTtv+fVbMoTwuUGSqSJN3uVZpDQTmRLKjo
         GJP8Y/aU01N7o5FUvBcLAgliCWdKPZfUoCEXabrOXgr6R9r9ehqsT+R6tPmAsfMrfxYT
         TWxVH4zwvuFok/N6m3CWGoCI4d4bimw/duSeNIYaak2mK9ITeDXzDryveHKJ+/eCMvjq
         GECh+In3kjNE85HXYOTzxbcjbdqTkbZ2TQ1D+h8rQsl07TSIPgXOEWFqo/6MdZpsfj5o
         visQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016353; x=1798621153;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ISQhLx3ArYfijxZwKEZRM8rKEPWKsHja8PbdXb+NPzk=;
        b=yZPVdU5qopkPugRNIXqMrxOlnWePm8Cttgb2QNez9V9hIs8YJOCwpbTkDwnzNmVrrO
         +igkwXlwWjBnrp1A+j5VMnsn4Z+9rJAz41LqLAqt3vzCWwvTcnZ0LESlghTHdNw8c6gK
         fM+/qFjD7YFpe9R+c1mriX/CHznBcMFEo0KQTlXJe++G8i/N+vjWDLJWPD2+QTPFREYH
         l7F7zEKFEt931f0zcLc5m25KoIe/GdTkr9rfHgvLAmep6VU6MvaETGvEqInJXynrrjJH
         mrzg4p6DXit0zfV8vafEF0WXjbBWGLND3Sysk1E3QBUgTUYgrgeLqocEKlk7BUbRt0Uv
         Zq8A==
X-Forwarded-Encrypted: i=1; AL+hErFy1nO+XjaT9RdAn3i4zlqadbHwJUhdthQRy3mKYZuZqU6QcLBm54HoCwYD/dcjo0Nbpp2gI5eQiPowMj4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHa7WVNywj3vDlEUrCe/qLvUnAI4oqKtfnS2cgZhKGtJsppNZLB
	tcwBw311R0L6MCUX8sozEdsxn5DMoChQqinidR6Ml2grE4Slp83yHwBzp4Zr1SNJ5Mn1RkyphH7
	Kdb33qjog8WJuCPXMIMfSB8aVeGwB421PnJdM44Y1OiHS3XUzdLF2efbk2xDTacwaY/I=
X-Gm-Gg: AZFdTZcOk9R5mfsz4RrUddKaJDnsq5ApOe2bdxoe0gttEBGVd3UzRa6yl4g+zahVO80
	ENg041G56fetR3ad3cFjtqAE/V9sSdg2lIamdN/Zlzlkg3sSY+qr7f+JAoQW17i5Vdq1GxdOEa2
	zWNr9kHHtQys5SSAlte4WcaFaFJiXgaIGuvSzN0NM0s9kp678YDg3aEBAIYPVdq8aGWX8Tn+4Kk
	Gq6I56HxmtU7C4oNdk/13QGZ83fI8Z+GfTjZW2rmizYbcY+pT1kTHYGUaQu4mVVJt98SvVKLH4Y
	/vYtTg66vm0M4l7z8JHB8tLwgCunfMqBT5homfwX6TRiqA9xHWYwyTgBwiHWHeeZVbOl+raM4Ar
	CrhsE6WMKjUXk/P8V9wU8YqpH1LOYHGbjVNISyyvhtGhDCiuR3h0aTekE8pVlSeumBzKwxb8LCj
	/lBWsq940bocoRVaYCj2X8WmWX8MGcZiDEVZf25TKgM8olIdlQ9A==
X-Received: by 2002:a17:902:ec86:b0:2f7:1d68:796c with SMTP id d9443c01a7336-2f7722e91e1mr43018555ad.36.1798016353471;
        Wed, 23 Dec 2026 00:59:13 -0800 (PST)
X-Received: by 2002:a17:902:ec86:b0:2f7:1d68:796c with SMTP id d9443c01a7336-2f7722e91e1mr43018435ad.36.1798016353015;
        Wed, 23 Dec 2026 00:59:13 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.59.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:59:12 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:08 +0800
Subject: [PATCH 7/9] arm64: dts: qcom: shikra: Add dump-table node to SRAM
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
Message-Id: <20261223-memory_dump-v1-7-d2c00c463ee4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016321; l=1218;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=Szb6PpFV4R4y+mUwTHNgSWQadmPRRtYaaTuaL1etNZg=;
 b=X6TEuGryApbByZG5V8K4Czv9MFpRMT6IM6w8HXmEuxfodlfSXkw/vnQQ5INtOfmvcGSvm7cr8
 3+ZVQlgwW1QAroUITjVkqUToaJBDKumwwXyVPxBVOGkBnC0fhbNTWMZ
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-GUID: p4_pzS81nuJ4o1NBIwh4aahSoiSwKPtx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX/pU6dqAS5CUw
 FX/jC9/Al74dw8uKb16Dd1ICC0/OFR3Z5nPshdxw6bVplnY/29ZKebbdIngFBOfhGNjWyLlATYI
 JodIzGkmkG59fd24PGzEMOIzge2hbZGlk9CL5cl32Cg4KD0KaRg8xofc8cY9okPblleZTtET0Kq
 VW4nqtyzg3sCNVyE6p+UE0hNf1J+QXyLvsPAnFIwhJRhlTYeH+46vb0g5OuM+AGbJ0dC/gasXBI
 /ruVuVWam2K7szX3dEm+Be9kCHp1uU9xQ53eSKBXh9pck4tkDwnsrYyJpmPwGHYQCCYzRtZ41eg
 EaW4bNBEElspSVA4h06pj9GNFKPeV5QtVydnfmTK8kFLXg0stEJRGH5AeorIiTI4gpW/WObxoOA
 AM4lfCleWTSz8jRBBXIRaXrjcPXB/2/jUwiYGbHRpiH2yS6ciu5++MxArcjUctGkt3Qtw1gzYe+
 kxxR82B7ixLxWwGaq/g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfXxg4dlEafJKV9
 zjdI2A6REIV6jd6inFvGawbnz9A7DJqe1ev819D24N+XylnWn65Q/hLvefMC5rSmlSzy+wwJLR2
 El7EJWRuJ+FMhsYYWFoMP7Wc3mFKSAs=
X-Proofpoint-ORIG-GUID: p4_pzS81nuJ4o1NBIwh4aahSoiSwKPtx
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2b8d62 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Mt9Fy9zxpZO5dfVgOBEA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230032

After a crash that ends in a warm reset, firmware finds
the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size.
Their offsets are fixed by the SoC's SRAM layout.

Describe them with a dump-table-sram node under the SRAM.
Shikra firmware parses 48-byte dump table entries, hence the
qcom,dump-table-48 fallback compatible.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db175698..5c1f020df83e 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -4218,6 +4218,13 @@ sram@c11e000 {
 			#address-cells = <1>;
 			#size-cells = <1>;
 
+			dump-table-sram@10 {
+				compatible = "qcom,shikra-dump-table",
+					     "qcom,dump-table-48";
+				reg = <0x10 0x8>,
+				      <0x734 0x8>;
+			};
+
 			pil-sram@94c {
 				compatible = "qcom,pil-reloc-info";
 				reg = <0x94c 0xc8>;

-- 
2.43.0

