Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258588;
	b=msaHbp5hYmjOp19K8qCMfQc20/ixywlNDPNvxGaHCUi+9BjlEyd0a/hSuJBYfy7dd6+4
	 fwgDvSVAh0UFD8xSd6J/RYc++REENQBeeVrlCFhmKVxWY7KksOfbQk8GkDHJjNbWgcvpd
	 yhrl+fZdulHBxyEc4JzqVo0nJ0gMPHyPh3OKkcZmTIfQBttPVjczJSdworzW3IkjstyDu
	 wBYnj8lO2W3yqUjSpoAftlMiX8H0AkEjdApDyAZKdB/3umWm4mNb/YDtMxB5DV/a1rIrJ
	 8WHKdG39x8E3e7FB0e9T06Oyc34DNmB6cxVNvZmt1brmxU+Ft+VMLFm3vLzoXBpUWPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258588;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lmerqtetNBmZLj3/YIVcSPliubeelNN+kBnNmkXxn/8=;
	b=J0zHaYvM3WTe/Ea3QIfC8pKlqkNnrq/CCMK8998VmqS1VpfnhRvTb3jPF35y3A8bQd1C
	 A4KYglGthqO8Bso7g5E6CmBcxWduQLofBROXBDQB+WtrrgRAUedfDWCCRtoOx4njdE/0p
	 LVsnOPUh5Yk3IEN9OV/GzLBqHwFFx1yhuzCNzCDIMeYDD/WsAX9GbYKyc77cGp4Mg4z07
	 ND13rCpJF2zetrCjG6rWy9lqvWeJglA8QQxC30x2G1huxYHrNtM1K501CyYGKGc7zKinW
	 qlXpqSbqeJTl8pBRJvX9JP3DLS9T4WXT4rS8bW8hBIlWIfXBdlo+cR5ypUXBC6Bra3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A6ZWjDK8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A+ewKE3z;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C72606A681
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:29:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60C72606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A6ZWjDK8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A+ewKE3z
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjtPD367548
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:29:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lmerqtetNBmZLj3/YIVcSPliubeelNN+kBnNmkXxn/8=; b=A6ZWjDK8+31kNlPw
	HNfOccPpyW4NGFQEKRh19TTHNfBteHxZgbjslmOWicovJEnmqKY5HNQqPLja1xiq
	Wj1GOPBCz2lePYN/cxLKARepIrK+35GWOxIBU4IJJiLsdqTZabqsTXQgt99Ji0Sd
	ZNkhRLdN5B5DeDOYNEqRrKlPC/P3ulzeJIz3eykOyyjun8kK5vtyCBXb1/3M8Vv3
	xwtMEGv8kEPZiHYEjQmi7RG4G8FhUWg0OAOarS9uVn3S0OZrqxi0FhQPVfhacQ3J
	nYxYJiyB/4aGt50HY8/97hE0OCUWcqQc5Ylyk4AksZVDBUyPm9ThMulQiLRXYPXJ
	ZAyC8w==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2h6xt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:29:47 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db0d4cd685so2892722137.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:29:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797258587; x=1797863387; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lmerqtetNBmZLj3/YIVcSPliubeelNN+kBnNmkXxn/8=;
        b=A+ewKE3z8SVd0lrpPjjm2DDAd+rP8/NoqQd6kasWv/yrDwoIDqKA21jvUjgfpaR1ma
         97qvJdOmCfmGhM5sWRNS3TRzjOJIvHmq1eZwNGI8u0RBjyk1x7JpzNDcZPzpZPZqJ7qi
         2ZwFbQ9B0aij7ElqYw6f52avzlqwC6vjG1CcFbCtDCMW+8KRbBqbNcfsWQ5STvtED5EO
         xJ2Yaf+dNUXYQSXJHe20S+XoKVEFO1ES95UBBkmfZd9eBclnr1DU/U2synFqWHo5YdbS
         SrjBH8Kn+abYMhTkXtIaMgq9E+jqndN4FjndoG2A09AMhKdbsclSDWykDF+dnLVaxyR7
         Ngxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258587; x=1797863387;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lmerqtetNBmZLj3/YIVcSPliubeelNN+kBnNmkXxn/8=;
        b=uOjTJ1k2Nk/nx7XkQQDCXoeSFpPchHPLoXJYrkF2dT/sENxeBFDdBSe1xe2USJIv6P
         WclMugpAw9eFEFjszWfolVccsdqzTWSXofdaNSxpbX+xk10k5n4yNubb8bkq6+36jmwQ
         Y35v96O+IZW9UYt4qw5FUy3755iAq13ep90wUCudM9aVyeTWka2u/kHVwTb4Lnj9K+69
         KclFSdAVN4BChpTGeGnqShWG0jiVe5bb+VbV5eei0p0ROdbToqGMxxsL9eQGUmoOsRTx
         fIzREwFB14Ae7pVhlkn+Voe04sWTHrcZo4cw7i7A9BAYefHkhQbojEUNexmmhwWiW15L
         prOQ==
X-Forwarded-Encrypted: i=1; AL+hErEivt4k2w3tHWqSStaTrfeFBG04S9KlW+i0cSkmvNMEZAWuQmyzY4v/GDpCxzL+1RDLBHo508ldXowulrM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqGNtjJdBgEc+TYVbUMz3AyEHdG/AH6ooCxwmtawpJrF97lFHc
	m8IGJeyKBgrHFt+uCb8qEmYFLzV7e2mcTz5/8Jy5CRz73TZqCYHc3PCmH7vn1aEbdk32lvP/Ugu
	Y3bWX6YwocDUKPVi8GC2+ca1SEcVBNF9+koHIOT05RFL+1zMRmbUZlLpRZzSOiZBSk7pVQPismj
	U=
X-Gm-Gg: AZFdTZdyBQJjinJRKMWT+PCInjznU7cOlh7KBQal+cabxQy0gpLDhES9RdCtBCb22jx
	iSOm7KUUbBYUQsPG7shJEtI5z72kBs9TeTrEdfcMeY4007Vu3Dn/EX5lOwJw2LVL/1b1t44gqhR
	/F2qsrU63aZxdyRC9six0VQlfI/H+gEWzhUVSCtwLhAD0xRHoegk2PzxX1MLrX8XkKP76tWqyLD
	HpYKz8HkBhfC4cHyLzR7zBdXEnOodm7xVbHbrP/Kdp8o6ll5Iftbrwp/N+P6R3f137urInkFTex
	cd5LSJrkIFLYQyG8ZU8EQ7FAkSEaQeWBmhTvAJr6HYBcgu/1Mr/rxKHBbYyt/5GTU7T/0kn5wgP
	K3uRl7fnfJcT/SYnXAjgBZw3K+vK1Gd/U2yo+KbbKvrEkTKVTjj2ZGPqrVvUIofd+A8LhPRPNhf
	hjrCTLwul5EjRs
X-Received: by 2002:a05:6102:e07:b0:7c3:a1c6:7a13 with SMTP id ada2fe7eead31-7db88cc6d89mr3739109137.16.1797258586608;
        Mon, 14 Dec 2026 06:29:46 -0800 (PST)
X-Received: by 2002:a05:6102:e07:b0:7c3:a1c6:7a13 with SMTP id ada2fe7eead31-7db88cc6d89mr3739099137.16.1797258586216;
        Mon, 14 Dec 2026 06:29:46 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28af70b3sm261277765e9.5.2026.12.14.06.29.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:29:45 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 15:29:35 +0100
Subject: [PATCH v3 1/7] dt-bindings: arm: qcom-soc: add Seca to Qualcomm
 SoC names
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
Message-Id: <20261214-seca-base-dts-v3-1-b0409c8f564a@oss.qualcomm.com>
References: <20261214-seca-base-dts-v3-0-b0409c8f564a@oss.qualcomm.com>
In-Reply-To: <20261214-seca-base-dts-v3-0-b0409c8f564a@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1726;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=pJ4sK3rzygUg3kgr19u8xu+pdljWPszJL93A9DJMY9M=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrH/1V1Ve895fiHwaBS+RhhgndfPnoaCVmxHHaB
 RdmIOb4xDSJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCax/9VQAKCRAFnS7L/zaE
 w04/D/0S/1YqqCpJTwV7www1+8IVNTDEjylPKilGZEndjWmkgOZ+eZY9AG4vPEgAvwxP1wZSJ3n
 J3tiPhgRe7saWvIUK2V5uXRXrVrSnokNApPlNQipObvRvNDzHwvYHazvEPEooVH0MJirekxbKDL
 ZSeW2hp7PA4HIHB1ca1xMOqAej6yClBGj6ywSqZCETUQrddKusbRqpVjhUeZazizCnZO0hlFg18
 /Az/a7gdj5TJlEgTxtjmHtBviDGOh58bwG0uzXlywzqBKJG7vExW/bU+4qoD0v6pP7HLKSuJj2o
 M8py0kQHw9ZFEwMl4pFOTVW4WZGMjQYI4ZZOeCCtiYSPmNb4o60FuiAYhgueh4xIqTDyXegX7rc
 3VIKo47qNaxesqwKmM2RBFtoQnxACNc3TWBlLfuqRgFQHlNmAWaal7B2n6Zlqq0b5h5ZIjzTU3j
 B7hGdehtHsR2nJ72NnndMzTe8IMtLN21FpJYrY3DjnxaeP2dgNw4+lAsLBAqGtPXRTiN8tXEovi
 qtiklZRiQ98J7Zr2UDt4gRn1Y52fZYZBfFWwxwzVAF8oUnIzU3tlF9M9VioRcaYFyTuLwvk6Upt
 jUKXyLyEN4f8qLYBHRSPvpdrM3VWfVOTt/munhoC792bVS7ziHX/Ii1kZRp7xvDfnLsFGHLGvKe
 k93PpOnPZAj8a2g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1ffd5b cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=8l8wDyWti4VYtbCNNUgA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: 6VltXjbl-l2-aIrekLR12B9p14fi-SJJ
X-Proofpoint-GUID: 6VltXjbl-l2-aIrekLR12B9p14fi-SJJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfX27o3vs4pOJKD
 7BaV5oy6js1lohpc/gaiv2mj20l/NvjXBbq2fi6R+1KJlCXLdb7c52AtdKUcQc2kkeGk/sefd9B
 L39DPPvLPpnhSHkGVCh/fvGrgDketfGhBcysukXMOHoYg/KUpGw2uRnHFgDJl6ScQxr76E5l29Y
 3MaoNm7kCmQRjBNyUCXMnIXfrFSn4oehXnPY9HQZHYFRXahpHoRj4UQ08w7qEXvVRKgGgUseE+m
 e4TEPYeYf4BQoici2xQSA/22rPsgbhNRkPuA82we/IP6vEl7Zkn+FLiSS3y3gGQD4xPg2LRow3Y
 zTkJDyJDJla6jXnSyiCTL+FjNzlesyS/2AJmqqHqrORW3kjf4PkevhlmFxs/7esLeGuBsoPQDPS
 YLu8Onpj52zyJEhFlo6KInrkB7etbREU+/GNQag4OKFYp112eAG4YE9K0NCY+kSLCWBx9+ODNKe
 /gMhEDwtmHm6wVL8bPw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1NyBTYWx0ZWRfXzoaaGhPO/Pnh
 gSkGu5nq0kEu7RYNGYVAXMDEKfVMzX0ANdCcJKW6XbLM+9TdixA8cuuPK/ZCV5VA+3GjCgUThmT
 ROa6/c6rmnQd14/qB6CaBeQnUoywTd4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140057

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Add the Qualcomm Seca SoC to the codename patterns, so that qcom,seca-*
compatibles are checked against the SoC naming convention.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom-soc.yaml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/arm/qcom-soc.yaml b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
index 179aadc86a9f02c5e5be624bd77ad8161364ef62..d6032309e18548e0137994b3245a484f479ebc1d 100644
--- a/Documentation/devicetree/bindings/arm/qcom-soc.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
@@ -30,7 +30,7 @@ select:
       contains:
         oneOf:
           - pattern: "^qcom,.*(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sar|sc|sd[amx]|sm|x1[ep])[0-9]+.*$"
-          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra).*$"
+          - pattern: "^qcom,.*(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|seca|shikra).*$"
   required:
     - compatible
 
@@ -42,7 +42,7 @@ properties:
         - pattern: "^qcom,(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sc|sd[amx]|sm|x1[ep])[0-9]+(pro)?-.*$"
         - pattern: "^qcom,sar[0-9]+[a-z]?-.*$"
         - pattern: "^qcom,(sa|sc)8[0-9]+[a-z][a-z]?-.*$"
-        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra)-.+$"
+        - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|seca|shikra)-.+$"
 
         # Legacy namings - variations of existing patterns/compatibles are OK,
         # but do not add completely new entries to these:

-- 
2.47.3

