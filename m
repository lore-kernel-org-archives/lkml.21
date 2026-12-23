Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016351;
	b=LPgg7KWn1WgrQLxDiDf2xwuswejadaYbIMcvdqTUxE9ZF8DRUOiobQTqhkGBRNS/CaU5
	 vSfFxH2yVbOL4i+EEOzi9dWlkas1g7Rf/6YXk9pmNZs2143MNcTHasxAPUKPApNvPKo6r
	 e8P8q7Uh8ts6tDQnCYPSponca8YbND17Y2Ba3NF1AXpyXXCh4yWBm0UTHmrruCgx2x1yh
	 lnVXwEnV9wVpVPcPsMRD14H1Vouu/8EqZcVTRtIzV5WKY2j7UJ/zzKGDk8BcLTyLMUNfM
	 sjGIVmxqUWCro/GYdj+gRXdvYQHarl01Ii+ya0fp22I/gZs11U660stL5+7UWFYQlvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016351;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=X1/gFZLLdZf7nGCnf99DLIl3DMpGBe2bpAFhucSxGdA=;
	b=IQ8rYdUfhbljHwtaJGRUU3M7vnvNFkhOsPamxD4pqvHB5R7WLiWHpXR0FV5Q8t9ViaAU
	 zicnNETWfChh1+Jtm2kW871LGMm42SCiR9pvixEH8eP7V/FjN/x8aoeQMEd4j7MJ2zHAN
	 C+Afnel6mlK572JoTvzH5QznD2Uq5Zg1ECwOjrkbupD6pa9s3FJUXZn4/lELLVx+otE+Y
	 2qcXSh/3CBDfOOZf5bqmgiKQjAEY1bTmEB9A2TWkABncj+yh4T29VEbPBQ5l4fvjvPrvy
	 Y9laSzs86P9FouBWUqLqOBy1XAcQJuB/5DJdHIPgsrQ9Am+Qlx30Kh1EBFUMsggPY9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A2q0Xza+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="e10Xl/f3";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B38606A33F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9B38606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A2q0Xza+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e10Xl/f3
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7p3X4813388
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:59:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	X1/gFZLLdZf7nGCnf99DLIl3DMpGBe2bpAFhucSxGdA=; b=A2q0Xza+xN4vOv4/
	YCt3YtfM1n0cPYZLElJe1KpVoDtodsQHxTHXP52ER0ZUiOm8+Cs7rcjWf9FQgPDR
	qmrWUj8GVAfFypPVrrp48e6yi9sgMsfTL7Yl/g8oK6T1jaV5p1LdZBQ4rL3aZmwA
	55k6C5UUaO9WOAv6T/oN14Nc9TxFdY5jOb7fyvfNgKaPYw+OJkWDATLNSDidUN03
	0FzPThb6BZMkPDgQ0qH2K8H9+p84Kb9NrEtpYIdpX2ZGm1AMiHAOSJBZux+tGpUV
	KwkiIFyr6n/ZgOf7mtwm18FkK87R9WSa46un44MUlbJBPlCoZ5Q6YtqOMJx/uOpK
	gt12ug==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr30c3t4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 08:59:10 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f4d184de76so15419145ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798016350; x=1798621150; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X1/gFZLLdZf7nGCnf99DLIl3DMpGBe2bpAFhucSxGdA=;
        b=e10Xl/f32uqdItdrC8Ld5sVqG56RTFHFzhHW7Np8nSNW0v40pFVgTzg1zeXsSsQtkF
         wgxGax9vv2XqQNfwI6SeOHVPovoH39IPLf8q0gJTBMOlOSIC96BY4Hg+7Ez/DmXu17CB
         KR4iR5y1FrfM4fN5i1l/NQtcR6wUozXjoVgX6l/NcomeLJWPhHSin/Sf8HMKJUtv4l1D
         8Fpr5nEIv6zX0VHkqK4vV3q4tht1nuCYpD2P8m8ckWjzhwDDwbV/EghHllL1NG85EtVR
         drGdCmGDeLA4mFpTKl5npz9uO+/LNyqW4z+v/xN3olGP2u/WtB65E1cvHxJOxMmXGwwa
         4EIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016350; x=1798621150;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X1/gFZLLdZf7nGCnf99DLIl3DMpGBe2bpAFhucSxGdA=;
        b=VM6l9/EXeczxVNIu+bWrAKGVkIEjwqMzIC6OvqX8ECttWE2NXcCA3S0BugV0nn2q8e
         klVVyMC1fowJghhlOalnnE9A6YP0Mr4dR2rQPUkrhUSdYR4pz7HwJj+R2T4I9hx4Dzmh
         jCu8X7AO27ISZtG7lRm1u+5LoELdNqpgIPbaB+9VKFMKV4HHHZ1HM6Z9R4jHFrOQccuS
         V0hBo12BwBDu/jePNX8HT8nOzoMm1k51xxf8BIrvH8948qFzXOHTF450Pt07TjgRLjQx
         TXX49ThWIF3NZVSs6A3rlC5X8WdwFlmsveBh17KkINRslaqk0nTnmoNJzGLWO8VoGqr6
         hqdA==
X-Forwarded-Encrypted: i=1; AL+hErFiysPg0zycvGosDU7zDCJD38bDmoiMVjdccn0qMdD1bGpdbvkJw/LShUoSTeU8WEkg81f0p8E9MhjAuJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXG+rJWpu6aWXNiCFfxFj2RzWluslotOjiCynQK1Cs5xW7jT1T
	/6YCCzCSaQqzxO+gqthHxw68I0itGHzmVMbuZpd/TusRMfwtmosv2aHgvF2BzkO3yWrrlfp0cNl
	U+kszUVsyyqc2IuKxPd2Z3Pq5JEzqw7Vh5Yjmd6zkXRius15AMyDGcRJSvWGTOivTvK4=
X-Gm-Gg: AZFdTZes2yOpruzJPtVpAHzztvY3+SyHxbCP/Iv8YZtoaEAu99C4WtoagTf25USGnWf
	30SMmwNGY3x5UT8Jhmm812umu9G1F6czsjija8hIlbB5yG5Vt+vm7fbRy+x/CA/nSJO1AgVDCrM
	SmfC0K3WyyBAawdCFOnjYW0ESRs/7N8lRp2DPcZpM6TbY9qis4m5wzjUXf9I/5/pXPXrLwPr4sX
	nwHt/Ipiabc5psG4hsFBNOksckO0l4s98A+tqpcjimsGeV1gHzDmJkfyREFzhPX5JGoBV9U5D8c
	qpCStkky/yhs3dbTCLGk4ftCPd/42WYY+BCQBxTQpmTv6o+quhgQsAfu0H3jFdRPZyj7DelGgTc
	zqT+Pmn8BO45P7XAIwAcQglSpe6riAP52x3wA2sl+To321iyr53pnWcxcFJSt7TGJteCXP7CyW0
	LiYE9Wq8PmQRPp01x14UxLWJnw6GEH+R5VWpyO6/KhGFNcanymmQ==
X-Received: by 2002:a17:902:fc85:b0:2df:90d4:7758 with SMTP id d9443c01a7336-2f77237b279mr36253665ad.23.1798016349619;
        Wed, 23 Dec 2026 00:59:09 -0800 (PST)
X-Received: by 2002:a17:902:fc85:b0:2df:90d4:7758 with SMTP id d9443c01a7336-2f77237b279mr36253425ad.23.1798016349143;
        Wed, 23 Dec 2026 00:59:09 -0800 (PST)
Received: from yushli-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm88882175ad.66.2026.12.23.00.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:59:08 -0800 (PST)
From: Yushan Li <yushan.li@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:57:07 +0800
Subject: [PATCH 6/9] arm64: dts: qcom: kodiak: Add dump-table node to SRAM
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
Message-Id: <20261223-memory_dump-v1-6-d2c00c463ee4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798016321; l=1235;
 i=yushan.li@oss.qualcomm.com; s=20260518; h=from:subject:message-id;
 bh=1yhf8QC7o8tlNADRSdAQXsqSxsdgzORWMT20EgHDgZ4=;
 b=jee2VO6dvXVfQtf6ESIAbfswnUwk6mvQtoasHbgoMy5KQgk0onTTVQQOSgZR8bnqf3Ux0r9zL
 ICN8rcNiyL7DOhbCj66W+5/uzVyCNZSKTkBDF4+Ql+b5cPto/YdWrGF
X-Developer-Key: i=yushan.li@oss.qualcomm.com; a=ed25519;
 pk=GNPNDTyE7g8bLMhurnY05ASKFhtWcXHWQBt4AVdKb0I=
X-Proofpoint-ORIG-GUID: Dz37EHliDTl8xGFV9pCz67g4a5QfPHaC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfX1Sidhj+nX9WQ
 kAPcRGPuNaZEDaVdYBLG3MkpYeiXzFi3kZtoO+YEI6x2ETxs0k3WN3rUXMD2sr58QCFhowWMBgf
 /Z4KBGSnC7fEfOCIuVUbp4OumO5+88c=
X-Proofpoint-GUID: Dz37EHliDTl8xGFV9pCz67g4a5QfPHaC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMyBTYWx0ZWRfXwsbtORsKL3zl
 A2uJHRN2g/oxDGGoE127aPaGu/E0BKW7Y8OaMdH+ZOk/lU0E/yS0HpuxgMPtznUbEV/XzG4tLA8
 0JhHrnJfCKVUV+tcHcoTP1Ms3urNLCZTzK+KKC9yTMDCgHBctVQ5a5erMiTQcyNmlRTXjP7q7Jx
 9v/RsbKH1sc9bNT8Amwi1g1Q6VCdCrJTVegauIxKWCEHMXfFPvb/7oOPv0wq/ZGFh1WA1ypikuC
 HFTPaCl3lEkVOjwC2fMtBZcEBXLc6MUa8TkeLrtgzrfmVGG0Oo3RaQTrAsVHUNk430mQdWTTSUt
 ITlKVLUf03hQWOV2pyGSZRqjvgWNTfNQzQa6M8z9aLu6POzoS4Vtb/7VWnLlwkpQzjdXCcjwuM6
 L1vVdIId38o7gjSrAL4+TDuD6Ji8Bje+uAYIZALbnogZ/Kv6f+AxbIzDjGQ3TLVnltekus0IgRd
 U91Aj3L5meisxWzEDqQ==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2b8d5e cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=_ihAXnlH0_1w6S6cXgUA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230033

After a crash that ends in a warm reset, firmware finds
the dump table through two words kept in always-on SRAM:
the physical address of the table and its total size.
Their offsets are fixed by the SoC's SRAM layout.

Describe them with a dump-table-sram node under the SRAM.
Kodiak firmware parses 48-byte dump table entries, hence the
qcom,dump-table-48 fallback compatible.

Co-developed-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
Signed-off-by: Yushan Li <yushan.li@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index 3c68b84ee29e..f15a9f71e94d 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -6797,6 +6797,13 @@ ipa_modem_tables: modem-tables@3000 {
 				reg = <0x3000 0x2000>;
 			};
 
+			dump-table-sram@5010 {
+				compatible = "qcom,kodiak-dump-table",
+					     "qcom,dump-table-48";
+				reg = <0x5010 0x8>,
+				      <0x5734 0x8>;
+			};
+
 			pil-reloc@594c {
 				compatible = "qcom,pil-reloc-info";
 				reg = <0x594c 0xc8>;

-- 
2.43.0

