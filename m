Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251879;
	b=hTbhAjVNP7YPX9ydY6McIQ5F42dYIn3NcIrn5FkWn1M+Hylb2A3jF2xzC0vEQaIR1uhG
	 wrYQmCelwkaITrl6QGnWkjmEWdLtb72wnb6muXAnA2U07cvyAYr09Tql4IZD5nx3ooNXb
	 ASGJmiwYjU/By+ALlBYL/iDClpPtFggyNczGsHz4CL8H8Hp9lPlcM9nzPxTI0yWeb+ve8
	 171amS2FO9Amh43rTP9mTU96X6+aoslvufkxZh4d5h9iSpY5YSCu/0KlcNhEGSB4zV9CZ
	 JdxBz9a0AU9v8XUQlV82KRngYojIuIw1kyl8qd0opJWMX7gq/eCKocWYnxVs+M+V+Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251879;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=l2/MMA0jX3pNl4IV7fYIAT/aLNrwQUzFqFCxRjEvSbg=;
	b=FEwlD5Tm47GcJ1bIqCWwae7LsJYUrEvinR0zWizuUUdouRh1k+m1DU3pkUITzKnNGZ2Z
	 +ndpYMh/Ma676hlTd5losJESgONgW3TkhZmftAXEv4Tn95CPwliroi0wFoFPcAZRry1Cs
	 ES+DaM7Sfn7c3Mcd9o+hilgmVnWY4Iu5WVgZJCtopxWRfydYibV0cUPDoc4HT3BJzXFs9
	 T3xgFM78ViQwfdXiCKDcFZRSNoN40a52BMbSN2BE7sr2Np4dgJ3hwd0dhCKaW8APztMFF
	 YaHAZnFh611MF/7js4Sm0gK/pPj4CKcYWN8sUmwQG+UxMXLDrAGUsvB5mHxesUncVCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oAfGDSeH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jQqbh33B;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA470606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA470606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oAfGDSeH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jQqbh33B
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHIYF1197314
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:37:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=l2/MMA0jX3pNl4IV7fYIAT/a
	LNrwQUzFqFCxRjEvSbg=; b=oAfGDSeHKBcMJBtTQWYSPXkd/ozMj0hektwR6+hW
	B1HNqUM3dL7n50ZTrw1pwAnCHBt8aqLHpo+DUzkFRLPArvUl5CD/j4vbXACAIqHy
	3kCGuEofFLFxB7e7Bn+3vQAOCQYZWk8RSLHC8XxledVCsRBsf5VpuFxVwfGuC+bZ
	AnzzfV3vbnDeLKoCjAu6v1pSooRZ8OGtFvGvg43mLPZXGjIp0Yft+lgw7rXLmpP5
	1MNyK63YfuLCnmZVgf62CgzRdCGbGy/Uywi5bmjLW71aPeL/zfyQuNPc4KXpnR7H
	sjk6TmT4BwNHftjZwiJjlcN1eiFlJG4jTvOhI4so01WN3w==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8ad7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:37:57 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94c92342b0dso136590485a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:37:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251877; x=1797856677; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l2/MMA0jX3pNl4IV7fYIAT/aLNrwQUzFqFCxRjEvSbg=;
        b=jQqbh33B84VD7dkP1BOFcCke8w5+jyqbolws3Sxgbe0DLxXynGGBnEqzEHrNIo66DY
         rgtvrCi9UmOCJQiI645qqDxH0yYZQGXGSGc7jZsN7T3Q5/be0ncp2YTtQnOR9TnB5hKi
         +TZnPy+ivdoyEieYBMKc6TLao7bXH+zNb8LqRU0Jale8xmTJvTr21h3BBVI3qWKX8Vu3
         eNHphiLYoOxB0Vs4XHlU0Isw059RRCbkm9LFS55lBEVe02FaGc4Zq3253TRGEZi+uybB
         XAEfqjiF6F4/MNiXpKGxVkqyjKG2z7UV0Tnmqu4genEjZczo3gArQR598rE4hrFPZYEh
         VorA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251877; x=1797856677;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l2/MMA0jX3pNl4IV7fYIAT/aLNrwQUzFqFCxRjEvSbg=;
        b=H/Hm3yrl0HlzGS5tlwhEMSsSkJTLh23hrBABF/xoH6HZ2GBua61m5ySnw5lq2PRfxC
         /E2IZdg5u05A3ee1iEC0s+5iHdMK0sdKzSQXXA0Ra+KBS5+0rxQ2eAFDx8tCZ1RiH9rd
         kztfSJhotfGybwoBGyjtkaExbgjq9W6XYUgVh/51PmLgKktilnJXG2TunDBrJBL/L9rQ
         iFEaJm1Qm4mKMAhWrkRqmf3PLhLHLyDFUxG+9jIz4piTlrsZnAR79WgmVfLq5vZ68qB5
         u+3h4hCofjX3+F5+Q8Te3r3HibFLlKOiqv6pSu9oNATXSQ0n2U0mZXmMcDLtSvghE182
         9tNw==
X-Forwarded-Encrypted: i=1; AL+hErF8xRQERCDfEkVmFGkvEMAEg6qoKQ1k33o3gJYjRiaZ4Fy79G4TSoZ9vutB+htA4NcsHIHQVJVuxq5AWzU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9X9AlDq228tyIys/4TOA+VBrbFhIw5yGws97o+vbxRBAiJ86Bm
	9oV+jiHD5+2YP2xMJzxnJo9JMnKVPWEJKQp7VUKhCQVqbvctwULe8jMFCpiu+xNokjwZ0uQIVo1
	gR5x+Qhh5FoxmLzFdsJsoeHrkkFHOyVeK/rZycRMN3TFr17UYOgCH8enaPjf5zkIAFIqlK0MnIQ
	M=
X-Gm-Gg: AZFdTZeH0T0Idbb2u5phfuJhvv1b/qaLWnyZzEuibUZqvMIl/bSeigN22/hj03Zduqg
	Mp1rN02g/nwUUr83R+Iz3+pM71+M5LmTqRJ7IyaTe6JVyPCKg8dXuJX61hXuHsgSAwaOyhQxnPK
	kdekp5lUflsAc9hfgVn/q1btWsvOo2F3VHplrFOyUqsXXRRFMmhQLgEP4stUWVSPdNWXlaHhen0
	EixVMiVoCx8fFS1cy4TZgwj7FlalXQMNHqQwFjN6i355PkdAaCSwy4Izu+AfLBLlqnNW8GktRxY
	5e7LsuIfg1Ry5bLyd3FSBTEj868K4k30NV9IOU/ShhCMEUUkjegFy8dr3kXWeK8cEbBSO/jGPJM
	Wz40zUsX5TpiY48Zg63Kh/y+ICxEcvCzYNbP2/rjR3ddZA4xKnGm3OD91eEHd5u03+6W9eq+4
X-Received: by 2002:a05:622a:448:b0:55e:323d:7828 with SMTP id d75a77b69052e-55eab5dccddmr111907671cf.65.1797251877125;
        Mon, 14 Dec 2026 04:37:57 -0800 (PST)
X-Received: by 2002:a05:622a:448:b0:55e:323d:7828 with SMTP id d75a77b69052e-55eab5dccddmr111907151cf.65.1797251876477;
        Mon, 14 Dec 2026 04:37:56 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af8a097sm1298295e87.25.2026.12.14.04.37.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:37:55 -0800 (PST)
Date: Mon, 14 Dec 2026 14:37:53 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 10/14] arm64: dts: qcom: nord: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <4msvdyfa5te3zrbprqmtazzky33zlhbng7myqnirbboxje4akv@4vj6s4sw6znv>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-11-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213075441.37369-11-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXzK/OP4SDYR9g
 2Tbe4E8xxF2TRMppaCQUWMZ52R/3Cuq62+JuNHYf9oMr7Nw0QL3vsghzG1LuQnJ7502qBbmfMff
 UD7Ow7YpASyPekTzS8IpfpQyqXRGioEU9B+Z1qwVNsjoYtWqmnt+uHWgbBjigQ7m6XEDUnwXNfM
 a0qDq/Z38L3sSGhKc1sju6Xj8KFZpSddMI2kVHExTTyyB0mgw0vPt6raODulI5LTjAOa/1tt6YF
 xjXiKT/iSUe91PQp3qEr8mI6TuoAIygPHKB25DbYSLP/jR29wHyxEMGxBcvv8eGlerWgPo+AwO9
 TJaYi4Vk98QozqD+p01d1Fdzb0MFue6TvAU0c0V0MGmtk1YgbL8L8QsdoRYAKAJGAcnC3e+v4uQ
 oGlXuh/EyP0mtD32EhWsBBgnMm99MBZR/Rw0kMdJlqX+YEtumSBeH8PMtQAXk8mIon5aus0Q0p9
 5fOxVU3CXyuWvvEF+iw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX24Q6ryC04L13
 k54bVNacyYzGaXiWV+AETvpXeSCzic9lMasYUTX7kd8nyI2o3KKA95lMJBSCHSiiSlWpHCIkXfU
 Ogonfn8F+LK2OP4fXpUd0CoruuOKUyg=
X-Proofpoint-ORIG-GUID: O3t9AWyi1dIRR8pH88kA2ZHf3HnvWbVv
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b1fe325 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: O3t9AWyi1dIRR8pH88kA2ZHf3HnvWbVv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 26-12-13 15:54:37, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: dca3e74978c4 ("arm64: dts: qcom: nord: Add support for ADSP and CDSPs")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
