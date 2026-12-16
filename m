Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399789;
	b=Qs3JbkEFv2lsRasY9fWwMv7gxTbodwhnzSaf3QOVQaK+1IyL4MhYICKaMc4/vzEcwLGO
	 mRrpq7ENWVohv0otVGWnfaNvv4jxH40jrquyYebHFZEbRxHS0evXySVNnqBC7mB8XHSBy
	 qePd151Ya6ICK3R+USkDIy7gzHcsLqAhFkKVrISOVxNFBHDImKVV9CIO9c0Z1mMt7uV6b
	 Baqg9Fjsuv76/KRen9EI3a6z9pq8ye8BFXdFgkkOoWQvusqcEw7/pGvfgmgbCweMm7kXm
	 l5jjnDiOWxrbFkrBFuINcvbcClyEF1O04afe5f/uMleHPfsI1gDYrY/nmtXP7E34VLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dtcUfnhP6SZg68aIdQj/e/aCYfg2aGb0F161dl6cwPE=;
	b=UvqojoJQjas2nTdfCJzStEPELdVpOnAEoCECJh0Ta1IWO8BP3OPCVO59HVouQ6gO3dA1
	 TH16DL1eiYBEUqKWmEKatd+CbTqHu/XznRdZ1xXnj2o2Mov0ROjqBD0jPBHf9JaIGbmQ5
	 LtlAlxFKCnVGnivSvW0AAZehGOnniCvYqYVKrkCp1zmsEVu0PMjNSgcBMBANfDc9M4DtN
	 7ppGWPMXAgO4cVvPujl5WxkavP6Z0HoUQM/pI1iG0VkuGpRKrbzkHfN0tXMJrCTGcHeB6
	 yWrqf1eV2w7BKDDKaSkoKZ1ylWYeqKePjL8DM5MuGZhsEUa6QvL0yLGEmOqXYlQ6tBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WBKDWdbH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=evNj1hoQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF2EF606A339
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF2EF606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WBKDWdbH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=evNj1hoQ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bCNP2026068
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:43:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dtcUfnhP6SZg68aIdQj/e/aCYfg2aGb0F161dl6cwPE=; b=WBKDWdbH18IutWXt
	igRAflwrY+QPdemtrWmcxZontYbdbYtCuxqNijFCjxQc5uRuq6PbCVJdoo3GYtDf
	mnspIMzKYwjkFpLAp6I46s+KBdZFxQVRpXVS2u2jO+icw4Oep04Crc6VKplFaFT4
	tjDOMYn0PAeKI0AW6LKtoQ+q/D59GNqpBia9ywU1FW0T8yeto/pTtJP7jknUPEXE
	b1jcQFYjjTFbh3r4w+qTAPIcR1xfy8fhsxsiGpsUcfXJqFTc5R4BHiezp/sSPWzj
	yFk0o4KoLBaCP9AcPK5x29UQ9U6Nm05z6oum1DkzTnVKaRv7ApFncb+mfzLCov/9
	Y0jqIA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m4artb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:43:07 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b930598cf0so2451106b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797399787; x=1798004587; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dtcUfnhP6SZg68aIdQj/e/aCYfg2aGb0F161dl6cwPE=;
        b=evNj1hoQ1rwmtYEMKid2YkYBSUwSxRNs2gJpT4FPpCJEwZY12BlM9w7cJUV2rjHMP+
         legfb8o44rLMPQmfnThEGNELPTpi/gZaMrWWbnQ5PxNRjQI+dlB71sqRw6cgv0jyOkmd
         jFa1fyQaP5a1t4qYVKZXQGU3biTDgKu9xGn8eNP24oUHPtPVRBITp7CquPjhV5OX9Qoi
         cA7vtaVP6aeQmWAGu3YxP63bzeZb4sGelwV0b2/Dwg+R4tW8hWL1WA75GfDsVf6bAjYY
         gk427PC1oa1xMygvIow+u2K9LIIIk3KDuLZIlq48mLU5QrjZrzrKfXsYwPxI3opZxBVu
         B9nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399787; x=1798004587;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dtcUfnhP6SZg68aIdQj/e/aCYfg2aGb0F161dl6cwPE=;
        b=sA4JOOmEhp4+LfvT/IpxgdgbdKVoARNt9imAhfaFiDlzCi2RaPd/or2fhH5jkEuaDa
         oE5Z1GMxBMvWzQ9G2UKEqeorH9FN294HKH0OUDglLAjDvW6mwneQpy3zK/PXlIxmwDN/
         V8pz3zd35Fvsi0PN4ZB8Ujb84FV2m4KKDrcSQATQ2JTo4/GATcMc9H5MXKVjcfhBhs/F
         9zd7R/JiVY+j+kOhwVe1+MmG0vvS9IElmgRsp2uhhLm/6f6u0H9wyR24vv/NGMwPDSQz
         w96t4jErWtJxwNPDi0SLyN/dwst8S5t5QPeLb2dejdhLmjSlr39AvWyDTXSA/p/+GB/2
         JeeQ==
X-Forwarded-Encrypted: i=1; AL+hErEMXX2jS2t+tfLgJNSeFyfeYJwXDRSdWWn3QK2lly8zfFlhFYH9E8dg7ADMFBpGNlFOAI0q4OZukQ8mIpE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMTwwaIxU899VzrOLwc5t5z9uHH2ycbaYyC9DjQQgbL9KcpsCp
	JHSdvzP7UJyxsNYLus5NcSvqR+oaeOMH1Dk0vdUC3Ae79OOIxPrKQpFbjq9kw6CFpzFnjdmMytY
	oCCxZv8itM+seXXjowsrBl8t4zwl/erY+83MwOlGY+ghaexk75YumpIxFS36WyiJq5oc=
X-Gm-Gg: AZFdTZdtfYAQfDeBP/VymSThZd16+2kndDnFyIWlvTtVzLxmfVUbxZfKBD/OKP3v2uF
	0uXeuZFGgwl0OSnv3DavjAl/mSgmptaRAtbtVXdCQDdq0hpBIP4O/0l+6YRMjwglJhzIB0r/cMk
	s8SL8TEklzyL+aFuZYWG04PfwkxV67yXTbDP17mWkHf2tb8mS36dy3UVF0V6/2B2WezgmLpO8nt
	QFCPb3PPxf01J2zI2pecKq3YbJMUDOceLBgaSfj8wkwwTizq63bzqR5zyue2RgX3I8kyenGBXia
	+BD5qhEH8nJKdInenCEfcvUmvsyf38l/bJbUgcg0AFrW0pYnl1mCO9kQlA1FmMJKwA4/w+5E8wK
	rXWch5Kpi3ZG7eDtb1vuEcveE2wg0Yeuei/5tZqNMaqn6hXe1qWrovW5CKI5U9u7CiWQTLTA8IS
	JLYcVDugZYZQm1pDq7
X-Received: by 2002:a05:6a00:9aa:b0:8e2:8677:306d with SMTP id d2e1a72fcca58-8f0a2b63d92mr1155550b3a.31.1797399787340;
        Tue, 15 Dec 2026 21:43:07 -0800 (PST)
X-Received: by 2002:a05:6a00:9aa:b0:8e2:8677:306d with SMTP id d2e1a72fcca58-8f0a2b63d92mr1155526b3a.31.1797399786837;
        Tue, 15 Dec 2026 21:43:06 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1aede0sm3924415b3a.35.2026.12.15.21.43.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:43:06 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:42:46 +0800
Subject: [PATCH v7 3/3] MAINTAINERS: add entry for Qualcomm EUI-48 MAC
 address nvmem layout driver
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
Message-Id: <20261216-nvmem-byte-mask-for-split-macaddr-v7-3-4dfa1b4e15d3@oss.qualcomm.com>
References: <20261216-nvmem-byte-mask-for-split-macaddr-v7-0-4dfa1b4e15d3@oss.qualcomm.com>
In-Reply-To: <20261216-nvmem-byte-mask-for-split-macaddr-v7-0-4dfa1b4e15d3@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>,
        loic.poulain@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        mohd.anwar@oss.qualcomm.com
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797399772; l=928;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=/+JvHM6Wl8EeXm8roM3gQ/YnlkfwDbKHSPCteerji04=;
 b=26wI4eZ3lqReEIlBaL1UWeriHW+icTCvjQDiGMjaTinHVPLQBCJWF6iie8B1CxhJ78roQF1xU
 T0lzDbTzGtPA2VmStbbJTk/cSmfqy4f7SjkeU07G/JzpoLBOoXl1F+L
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMiBTYWx0ZWRfX2mp8KKe9xcR7
 MB0/zh4HSJK4cB1KCXzA8bt3cAmnOW2GVtDYl/AKQfGtFcHoz0araiZJMZ4TobjkV68ERplpojp
 a22oXSXDUY8K3N+FLyxUakZ2FRUUFqk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMiBTYWx0ZWRfX26FxHjJ6rRsk
 BYtKp874kUchumAcHJPTRCmwn8rlpZ3lbidagt+1Za5Jw7mLvIgRM1mMHBH6+2f/mIFNYxRCxnN
 UB4zSradY4eZCmY6E4KbW7+qPhGIlGyKt+0qN0MrUmezereCZOayogHydvVsD45WFDW9bU72p0V
 J+b280OyxQI6Q1TIyt7e07h92mc0CL8uxEZz3tTHfY7Fa1FEeyE85N9AQrbSKAFI5CvVu8LZfMx
 ahJh1P+ENw0s7jAKX4r8DrL609QenPJ+MZ2n2RSbng9umyMdMKrp3vL2ATQcGWP4+DLGf3mY9FG
 UR6vWgy6rdnb/9JlyrPWpTGQPAhJcLDR4VDV2+RRlpJvCCBx6NdEJX1I4aKwNUdqfmMGu0tQgUU
 DFMEvM/VR9u7ftCtB6h1uEbYxC/PTfU7ZlX6TCeTFIPnxJMM3CypF28Gji/aoag3hCGZYh/yPX4
 XfPaQaw1elCUBzC13MA==
X-Proofpoint-ORIG-GUID: _DAQIEsFgIRZzTErrh4J3xPPEX5vNWht
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b2224ec cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=qCPC6I2CVHPiZw1uUvgA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: _DAQIEsFgIRZzTErrh4J3xPPEX5vNWht
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160022

Add a MAINTAINERS entry for the new Qualcomm EUI-48 address nvmem layout
driver and its DT binding.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 MAINTAINERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index fe23913b1e43..f71b21a50762 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23041,6 +23041,12 @@ F:	Documentation/devicetree/bindings/net/qcom,ethqos.yaml
 F:	Documentation/devicetree/bindings/net/qcom,sa8255p-ethqos.yaml
 F:	drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
 
+QUALCOMM EUI-48 ADDRESS NVMEM LAYOUT DRIVER
+M:	Hongmei Xu <hongmei.xu@oss.qualcomm.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.yaml
+F:	drivers/nvmem/layouts/qcom-eui48-addr.c
+
 QUALCOMM FASTRPC DRIVER
 M:	Srinivas Kandagatla <srini@kernel.org>
 R:	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

-- 
2.34.1

