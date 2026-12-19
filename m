Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678795;
	b=JlkgFPxN+AHQl3+bw3xCi8XwGXgnDIKzx6eFNN5LEP3OYnN1QaSWlALq8PnNA1dXGe3e
	 58n8AttCao1zsNfq2E+Y+HM09b8zY5Haivq3W2dVwnadIntm2DUsU7tUbpSV+T+BGLOSt
	 DmSqZrXBDvWOd5bHXP0ED/3OPf0Mcu7CPM8yOYzOEueXCE2hDOnQVZ/NGJwLrJBbTpaxV
	 ICI6vLZqFZxeqnPWiNU9r85N9PFoy5cgqIeK4E4zYbIkHFgsVXDNz2uX10Rb/KrHNEfnm
	 mky1T+fRhaBZdGm8NFToxw2rBtjbVyMBscf3Eq0InORdBC2MCpTiY/OzBfVKkWaBJXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678795;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
	b=Ev/nRdr27mZ+FIzI9OzRh/GGdZ2m7aUTFYV8O56g5E8WkhjTr5NbLGiBCdRbEcDBhplO
	 eeINjHsbW8/sq2uU/SHC/c4uvUzrNjAjAk56f3j3yL0YS3AjF1cc2WlwIrfxY50AVjta5
	 wBPlA7UXhQuPuFQt0DbCfVHiTZhgVcTH+Nmgw1DYJ1ujJu13ZKKnw1iNClEMgU9mE/YNH
	 nIfnDzH3GEnW34X6DBapBfdC3r5xuzNfUOwDPp3uQKSCGpOCJPQbwHf2Z3yE0njWdicld
	 qBxgPRpP62df5VNVc9ccxH+vpX55oNyUwRV7OVIgfyZm9P7DvNyAvEO8llWmFafIKiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YVM3Ely0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hmW+1tZC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71869606A33D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71869606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YVM3Ely0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hmW+1tZC
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u6lv427394
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:13:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=; b=YVM3Ely0eyWpt+kJ
	U7Fhl+VVq4V6Ea9TduVd6zQGAPazvTzBKxreNQFD+Y4kPFHRhOBi0yk7co3wz4DY
	MyKzh25tr17wmU7aOOQndZl4lasZ99fB0vjA4Jw7Ze1YHjpwd6rqFWm6HMAYqmjg
	zFG7Z0LA7xhbIgBfydxq53DAdN0ZfUzpp0QyZB6YdChxJtm+l7Y2Rxh7QY7IGju0
	883P00zbQyFHLfO3FRSC0/57ZlqMjai5FYN4TSqHjfuB61bZjtkIIiSnB8vEtssN
	qs32Hfg3sUUoF5Vq9WqF3vgGGhPhdL/WWr5tNmami/M2H4S2JlmPeAyFm89a7w+o
	xXaRLw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrry3w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:13:14 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844e383so530893385a.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 03:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678794; x=1798283594; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
        b=hmW+1tZC56YOO2K2Fvy/f9k1vD4w0pQzDNtmlEe1pBTGDSv8vwRXTp9CN9DCWUbwID
         uHNsgp3ABAkUTolKXFkLDp9DiDzTOHXYNjW4+QV/ism+pWzRE412ybyQpCKlmcCUP8nl
         zE0mb2ieaBPSkzbiwIOAF48sTtKdzwVOjFxfsKvZJLR0ZSpLzjF5K5r27M8WPVrlcFzK
         G/Fp3r4OO9YbdTDL16ET1i+cBy7Xr4eSdIBtMhxiZZqogLUsLA2Z38T9UUGVSTcibHJ5
         sczf1Qf8AmTUF9g0wgfuARj7H+AqK+A5l8hUBsDi/Rnk5NwW3u7D4nwqGcfnkcj98qWq
         WxjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678794; x=1798283594;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
        b=nBABw8Ba9WujuooEmcCzvHzWkxceAXIUBouaIb2XhTQhJctKlOfGSgpyuty4kO/sCG
         y+SH5SUjJZ/ePYjlUfyjvaZRsISkMpUGe7QN5wAdtBXRVIBuwAGF6VeydSc9rXB22fS8
         kplP6NkUP2wFBtzmMHG8CxFzkbp8Haju0Gka7b1CA7irybE1kJL7S3b0LYlu0FJiJ63Y
         GRwEpK2ShEqtuR81Bx1EQSgZkvzTHHwnyKM5E+l1XB8zxa6XZVvClKnZI8DtP+YQUrlv
         PCNnuCeiKXnIANmoTXtP9q3eOHa4mrG+Y7lN5qn7nioPf53PJcruNpVwTYE6HhY1P+WW
         /c0w==
X-Forwarded-Encrypted: i=1; AL+hErFPoX9CtxansCc1vwsTa53VuRKZzr0BWbcV5KBF0TT1Lps0ZEMKkYyQ71EASZuASkUYIY7lDuiHxWi6OZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFwoZti3u5KvFJCxRNcgF6AEr9qVN9//8leOaDD9ymogyBBPh6
	oNLHVN/Nl4nNZtjGDl9sUdDrvFGMd4lURm8CgJ6h/DtVXZ83+9tKCm8gaCNsEVSfpeqqkDhKZMp
	gt+k75qY7LsQnx7S9pDCy32BZTANuzrFVfiYiygVFil/KMAFb2KInNX5ojEMhgN4uotY=
X-Gm-Gg: AZFdTZdQ1wTa2U+6Uomx5dv5gy7BKKjLIOlbvYDW2wu8yxJrOJSFlq9kIGJJF6dOwav
	evwiSwwkbSt9JyrBOTQgd8gIeO61Dpi/nV7dxSH4SjtOMNNMefm19htSJe/NyDawXr7uk+LV0Eb
	y89vH5xaD/ecwhPrkuXqAtoYpfZ+iullodkOXV0ao0NJBxUYVfy8QgNUdAanwIHjSeUJ4XYnWhN
	XeRvrecKyj1lwl2COtZtTQXs1RekgpQwl1N+i3EqMIwSgxr4MFevFNZa3hx+K6yXzi9Z2rPlHPW
	Jn1aRIrhhmDXI8MQ4F17mrPfXwBO1IU/qAYREHrR3EEdJe2qERHf/VJkTKNBmjojFM2EvtbVST7
	b61H6nXQBSoN6SVvDDaoi34E5dlfhqGf7HWS45M5RoR8EOsAIzNuMJ1FVE3HpO6nacxNpfsSe2i
	qtzT03UUPUVAg4cE2cr+KYbyingHG+gemWiFDcQgRGIh6USpMx5Uavm0POnslCWgCKdltNuyr6
X-Received: by 2002:a05:620a:410f:b0:950:a0b:878e with SMTP id af79cd13be357-951da0ba350mr229415785a.11.1797678793983;
        Sat, 19 Dec 2026 03:13:13 -0800 (PST)
X-Received: by 2002:a05:620a:410f:b0:950:a0b:878e with SMTP id af79cd13be357-951da0ba350mr229412385a.11.1797678793466;
        Sat, 19 Dec 2026 03:13:13 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:13:10 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:12:59 +0200
Subject: [PATCH v4 3/6] arm64: dts: qcom: pm8150l: add LCDB regulators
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
Message-Id: <20261219-sm8150-display-card-v4-3-693ea967f968@oss.qualcomm.com>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
In-Reply-To: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1022;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vFZdnIVDELGQorrLXqxIgOkdgfdot0pm1EFYHmCBaeo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJma6gW5NBu1KMH4Ck2im4QexwzC77D/OLMzoj
 GkNfUxYP/eJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmugAKCRCLPIo+Aiko
 1bjnCACLK4nYebqzLGvUTJrfDxstNFvUGpC7lBv6FiCOLaSEO7zO6nNkg7wxJLZKFxLCeCF6NU7
 72OmuRZ/bnCiocCO59GGwD6cK4Ivz8cqS8Cq5Q1mRuu27GmINbec5tklZmR8w4p4PnAm/FEAEvf
 6QQ5ajqa8iEIFggoOKh3wIz6788XQRgjuzGzHqamkc4vcEbiVOI4OJgoa7QJcoJtNwV4u7nsd8O
 /N3LwoTeBsdvbknkF77awWoLjqf6HFIqj8TeHJRN2+AvlKjOe6GTeXf//QuS1Z1oI1s/32vocdd
 EmW2hc1zzkjQ9OcB5V9ZJuYJ1y+JM1qT1SUAE7f2juAlzAWQ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXyVZIRMiOVBoP
 sQ+qcwEaLSPrkWXTy65Q92KSMvFJD6k/AVooXOtdVZAbG8WJ/EXbXOcRKRel81G17S67wqg02Yf
 mYapG/smDM5zOqf8OdTgyba2+nkxm5g5UMOTr0IYstMnf3ofJUWFW3/Rm4JH0cmO0S6T4k7pz0n
 0EGxRHvg9Qof34KIdKmn3DLtwjHgNHlw2UTnm9v4Z+mC18YTsQupMhe4C3lXAJ/25JIbX5dBJSG
 D8okMm7RiMsNlRykzp2ozhEJB33wvMoMxRhYd3iLtPWHAuU7hVJo9kox2UgDE1MxVkWYWuWKHsV
 UvYkJ9yNcni2Z375HwCTEmeWMJZS4CXqF0CcU1HQEeu8jz+rt+xS1DU9roci+H4mUKoVmEcDY0C
 7qF8ltNtY2mtilEEXT43101QMX43BpSkyX5BXvVWjlttK8OsFTQx+o9k05GJNsD3BOSBpbxx6K+
 0mZy4TZfHrlIDF9FWSQ==
X-Proofpoint-GUID: wpsgYGwq5zGOPvh2SJVMyrq6Kgq-Cl2i
X-Proofpoint-ORIG-GUID: wpsgYGwq5zGOPvh2SJVMyrq6Kgq-Cl2i
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX5dCvsaJyvcfJ
 7ZB7D35SpBYKB+USfU/NXXPno/wY94pYRPYxMmU+QXUE4a9vJFPBjRBViJlSvATZrjdSzXKM79R
 6pb0hZtABZq++qKeRDY23CTG6H8Wz1E=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b2666ca cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=iSqtJsaWCaQ-tE2kz_kA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

Describe the LCDB block providing the LCD bias rails. Leave empty
regulator nodes, forcing board files to provide correct voltage.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/pm8150l.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pm8150l.dtsi b/arch/arm64/boot/dts/qcom/pm8150l.dtsi
index 3911d6d0d2e2..8d2136d165b1 100644
--- a/arch/arm64/boot/dts/qcom/pm8150l.dtsi
+++ b/arch/arm64/boot/dts/qcom/pm8150l.dtsi
@@ -141,5 +141,19 @@ pm8150l_wled: leds@d800 {
 
 			status = "disabled";
 		};
+
+		pm8150l_lcdb: regulator@ec00 {
+			compatible = "qcom,pm8150l-lcdb";
+			reg = <0xec00>;
+			interrupts = <0x5 0xec 0x1 IRQ_TYPE_EDGE_RISING>;
+
+			status = "disabled";
+
+			pm8150l_lcdb_ldo: ldo {
+			};
+
+			pm8150l_lcdb_ncp: ncp {
+			};
+		};
 	};
 };

-- 
2.47.3

