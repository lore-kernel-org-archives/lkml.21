Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309627;
	b=El/Y6jdnt4lcefezqXloSzxwlq+q6EDA3xAmivxbQi4M/lTV7pr9STfhnifwlECEQtod
	 EjWdQUCtq9kW4sDlK/8AXR/lSru6hbNKgpAWboOlD1XnsMY5IUyMHYSiiZKQbPOn7cmup
	 lvkcDNtrnFhZHLH/suHMw+VdKoJSbc988B1CoZFU8jnEe5RNMDT2K9z4jxd5qWm8NjeW/
	 IXOZAamK3Im01LgQ4fx57fX4y15EwHsR46MTRrpfud7r8UZNwqS0xOFD5X9op+R3Mm0dQ
	 V5stqodHektJTCIRrPqgMzccDzOZrt5qUZnCqQxduvULGN9pvw3hvm/FVqRGqNRT+zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309627;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WTWjz+Aups70TlpvGV8LGLHpm4WhpxftD1kDRftj/Ps=;
	b=V22mZx08bRBJKDRh/9rqIzHPN/XDhGeLmPZXjfv1d1ZdnHwAjL8tW68HHIxAE8+zKYqd
	 0/tKY3vEf/TlIANi7aPIbT5CoDQ7+JcxVR/Y9Jts0MZ1Pezp2EvCIo2JXZN0t3AlQrrxS
	 P0Hbqr35InWl1SYF6HKg8/VkjMkk5c5iwNhM8NyYzcbXNSEc1zvAbU1f2rsCv8dYO98Sc
	 l7qEofZSYR9qqggGIdNU/W3d4PRcmIUtyWI0h9hpWPe9i5grbq2Jnqg/R5i35G2lPYKwI
	 I0scf+K9E24Mbl6bgk8FclIgoKcjfupKmUESZwVLmYOWa6zHD+/sPZQ1X7Oqn5WKLcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eRSRWByl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LNP+MoFy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D5F4606A685
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D5F4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eRSRWByl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LNP+MoFy
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EY7K4363092
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 14:53:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WTWjz+Aups70TlpvGV8LGLHpm4WhpxftD1kDRftj/Ps=; b=eRSRWBylViU+QOC2
	puFEJEuqVW0z3G99xXr1Ora8rv8q6ruNsIKA79E5gsBIWb4AFGeWufSxTGuznuta
	XrMkP2WJOn/TCdkjnQbZdNTKDQoeLA3IfpH6j/4uKAHGRhHqdxuAym/vs90vHRFC
	sMLf7XHP/quxSB6uL31VQfkiFYg3n/6GGw1WKFpT43l7d6mNwkYUmZV5wONVZskp
	u8A6PprD9KIxucd3CxpLnB56SVSotCFaXpHDLdKxO0zzsP+6YNGy8uqbJ9S9qGU5
	rdMqaB/c/z+shsKt3z6AFkAHGPKSoNSkLaqE/ftfvr5G/DSGZc6H9zWZnzjsGpVJ
	k0JX3w==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395j353-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:53:45 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0651873abso117459965ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:53:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796309625; x=1796914425; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WTWjz+Aups70TlpvGV8LGLHpm4WhpxftD1kDRftj/Ps=;
        b=LNP+MoFyw3gWnz3eM9aRsCaWycZAPCT8Pde8kRUeDBQAjJ3tYqiWBy0vG/k4uYZ7TK
         /Wc3d3gRIAytI/uMycN54Hb1soIQaLxXpYU7hF+UMhX3QshLDUeF95zlgbb66wH1NatO
         +HoHSnHFB1Xc525oGz13Y/zAgdl5Glte3kBVdvDpToRz05ruxU7iPcHBK7CY8h7UB9Nc
         xYXfuqYuSyXnN3h8sY+QTsvDy4V/+1ZINCUGUrlBcRlylmP4tA3FjBPWLPojRQAd2GGQ
         3ZcAVUOiYVyZ9KqpZbTPm2Ks1ELT5QicF8iHFadM81UDr/sXbO/eZ6PIn/braOqSnrZh
         rzOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309625; x=1796914425;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WTWjz+Aups70TlpvGV8LGLHpm4WhpxftD1kDRftj/Ps=;
        b=Q1tIbqjYDu9cIHwN7CnSlJ708Ga78p8sXIGrw4ttA9jNa0CQdnF/LzZ6Qy3dlFj0Yi
         WPuPHIIXMnZMqYBpgHPAYn6MN+ocRN1d/Z/ZbiIzOlos0EydQQc52Zol+SHMa4+2DZxe
         qHZIAfKs+zqakORzvYtNLCYhqMxZ8YT8K5WmiKDnXHFTvQpMK7R1bkoEP1QUB1aT3OJO
         3/DecESa2QvOkWnFFfGKMUJgVelSnK0Hi61qKgyELmAvfu+Qg/xmIi7NJxoHClttUJfE
         f7/gWxexpdgMy/Sguc6OoocC3zrDRMl4UuOtY6xnLYGWg4mahmhNsy4ILtaWHiJu5xZu
         2P2A==
X-Forwarded-Encrypted: i=1; AL+hErGicZA19VU/BHjNDd3N4uVU28hY4pIhd+BHrJgRy+RdsyLbgeKsHdxLxFrQxUFPqPNX8DWxYmZI4oW2rkI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aiCeLkQab4VvWPEQelHj+quPyIdNLFVHNXKqOvD801vM6GtM5
	za5S6EJOV19J72TwhZCkh6WN4QPt9CxVnPFC+kyRzu3JDOQcYrnUqphjTHZ5h1T2MjjMm/zV4Kq
	I+XtjuOOYHnee+gZtcdERB0lcVpm2DTQsv09bR10A0tCZIgQz8NDApYIGqXmmJ9+NAxg=
X-Gm-Gg: AZFdTZeoq7iXF3ECMBQZWDJECg4BbOuKJP2dQDIGdsxY7QbqEvhP5EQM7YeKgq8FXXq
	EmambmniD+WzFTCf5AeFeql2DjQL5XM86Y5FOTtT7XkKmaVka3sT/uDx59XxgxlmEXcjJ8WDDha
	dqm+D7jQsORIj7iD8h4EHIkohTbf8rd76HBpZdXV6Om5ilo2/GzDlDcPGJugxX2N8jaNcrMafVn
	YW8pBfLklhLnTBMJ7Tgzf3oFU9MsaYJPx5DlwFq31RbBSK8g9nnFePn94EtkGZd+cvDdUHrfJBN
	JimmD6ZSlfnr9g/ZHOj64QslrfdAxf29HrMt54oeAQuLVFCqunRyohLR5XbrLhb59J5ECmNbRFL
	wag2W9CIuvpl+X7Z1ZbnlSPTYvnxJ9X29W116oTU3tjhmr6K7lYoNDudkPq7KqIqhEcxHgmU6iA
	8bV2FbI0svvg==
X-Received: by 2002:a17:902:dacb:b0:2e9:95c0:7c50 with SMTP id d9443c01a7336-2f03f271e00mr435806275ad.71.1796309625255;
        Thu, 03 Dec 2026 06:53:45 -0800 (PST)
X-Received: by 2002:a17:902:dacb:b0:2e9:95c0:7c50 with SMTP id d9443c01a7336-2f03f271e00mr435805845ad.71.1796309624695;
        Thu, 03 Dec 2026 06:53:44 -0800 (PST)
Received: from hu-apateriy-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0b5647b94sm172307395ad.14.2026.12.03.06.53.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:53:44 -0800 (PST)
From: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 20:23:25 +0530
Subject: [PATCH v2 2/2] arm64: dts: qcom: nord: Add ADSP1/2 SMMU mappings
 to EL2 overlay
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
Message-Id: <20261203-nord_soccp_el2_dt_change-v2-2-93a7dfcae3e0@oss.qualcomm.com>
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
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b118279 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=GLNDWE5X_zZ5THuBk68A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfX1eZWN48vxdyZ
 T4TwvJws3Spq/eyRzd+NqkuQw9Mb4OQxPP/dzixLjtIw8dvfgjoh361ige0fR+Ygxdf9Adw9cOH
 AuwztlgQe3kTB7n2kaNoGgWbihWxYmIg2rTZEL1rrJ9RSTQdTiKDiL+5jGKRcVS339r5qhjggL/
 mHOcBhYe5NbeYRZkLPVwTs2J10wEtzcFQJBcbOVvraxXfegzE+RioCC46KK4puvjBM1CW2ymc8P
 0KD6sTndQMYZSHSYVQM9Y8boYrPgSCoMIsvAvv5KNjUnDAiLErU7qe8q2FRyNIoDEs/snnWAzfY
 h4UOcy0CBywAA1W+r0L4lPHCkfQDZRJ8Y4je4V0mi9+M62J7uWZiGUQeya1PJkiNQJ1TkhN2qmu
 SdYqbrNIjT6jFRIlXdVwb/XfqaU/4m6EnBN2UKW4K6LZKAP76v5jGnRCL0gFcnx2xq+/DK4gIPZ
 Y0B7xuyDm1rBsKJsGUQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1OSBTYWx0ZWRfX2IB56EHazwxf
 dvKnWB4xlSU1SNdiHk1zV6mfx5doZ6pfVAmNvGkF+uGaqJ8kC3jAVN+Qe+Y2IuADpDUJHw/RJ2O
 5P+Z3xfcHe/84ewFqMWyRQpibYcwebE=
X-Proofpoint-ORIG-GUID: gyxAihdd9vuIOR0jLeTMEzztFTc7aaXZ
X-Proofpoint-GUID: gyxAihdd9vuIOR0jLeTMEzztFTc7aaXZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030059

ADSP1 and ADSP2 remoteproc nodes are now enabled on Nord boards. When
Linux boots at EL2 without the hypervisor, it owns the SMMU and has to
describe the firmware streams of these remote processors as well, just
like the ADSP, CDSPs and SoCCP already covered by the overlay.

Add the iommus for ADSP1 (SID 0x0a08) and ADSP2 (SID 0x0a30) on
apps_smmu_0.

Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso b/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso
index 50c5057f6683..cd6a1531b2f2 100644
--- a/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso
+++ b/arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso
@@ -10,6 +10,14 @@ &remoteproc_adsp {
 	iommus = <&apps_smmu_0 0x09e0 0x0>;
 };
 
+&remoteproc_adsp1 {
+	iommus = <&apps_smmu_0 0x0a08 0x0>;
+};
+
+&remoteproc_adsp2 {
+	iommus = <&apps_smmu_0 0x0a30 0x0>;
+};
+
 &remoteproc_cdsp0 {
 	iommus = <&apps_smmu_2 0x0360 0x0>;
 };

-- 
2.43.0

