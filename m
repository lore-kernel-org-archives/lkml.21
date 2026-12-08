Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796718713;
	b=0q+hFkpYOdq6YEDKcGJH3gT75q0t47j5+PwXLE4PkhPTYM0ZOvp3fSWboOZDy7PLB50a
	 xwMdvRXJID21O6oDzzqFbp9QNVNaqnzzbZKTxNg7D+hYf/ezPoEzWlsa/zIw6nePsg3Mq
	 IAiS01sE0H6IClu7dTKBHFQBQwtXMOlZvEXDIzXFemNscSwKLvtwgnkiMQI1/YWEpHOe4
	 XhF7wKYjB1xVWcUlCoX3+iY8zjQYlar2uHw/QEqhZlMTN64klxLV5MktaeFC3REERYHyF
	 9jl0BCK7EetSKuRs2TDK7tCDzQA6TZEIueT8mOOTPqGXZlZR3UOQmz/9cGP5H8jByYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796718713;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=U8VrnEJdMszywmtjTEAlw8bAbxBTxJDCX36qnGcMIAU=;
	b=OkjZxH4U1I8mZXVDaqgJkBIuMHF7pN7UGrZMzLgfwHpewiqjqG5cxGT6HcKOIK3FY7bI
	 vVJo8zw3CQ5gA1K6xlzNIiAQSnFWIUtha9qtaavzC8QELJNAm1b/eiDcs9+RQs7QSy0gz
	 c0mvkp6iEXFyqF7fgq97Kzx7hiHuT0YEApGiZlvP+7qOUivW0IfJnP6c81foit/3/3m6o
	 dPFVFdg/e95AnG4Z48GuvMNJ4WJ7DuYa3qdlJsRGQ65ml3VZdEvaIN5YEgK+eVCqFzBC8
	 o2v2LPmzzhPcidy+tTgkD0yyWC2iNrwlBq8yX6y4/zm2KO5ORxhLOE0UEiwdZEUd9/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IdNNK6m4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=higVeHVl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43DE4606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43DE4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IdNNK6m4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=higVeHVl
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B886tvn1745633
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 08:31:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U8VrnEJdMszywmtjTEAlw8bAbxBTxJDCX36qnGcMIAU=; b=IdNNK6m4yXH9CF1D
	viX5VV+CKqM0Alxkcj9/gFU749WpWoQvqH6j8nyGixJYeM/CHxoSvM492ldF4U7m
	Yth3c37pO076Q4QRfG8DHHk2yfxrvyQAsVDY6ZMMqtbfzLgrcNcXfc5bT9HMXOtX
	sjEQ7mt9rkw/WOILps2VRt6AkgdrDqmnXmIepVyti59/HrsYlEOlJ8d8AmJ6PVxc
	EQMkRdfgPVtoAtNJ86zyFIsP17upqyt39ZBSQKL+RYu+EZnPMWX5zd0pFXSHOBsn
	2Yi5fS59Br3xRs2iICHIhnUydtFzg28cZjiQTmT4bWqnyq3MpIc7X3TNkUEjuuo5
	dCdkWQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3er30w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:31:52 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso558118a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 00:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796718711; x=1797323511; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U8VrnEJdMszywmtjTEAlw8bAbxBTxJDCX36qnGcMIAU=;
        b=higVeHVltslJi+B6hFSkvpczxesCuqObURwWY4PphqHNFT5Lz5rhyStFDi7F15/poI
         f1crdlxrNH8q4ZR7HHaSGSIyAWYOeDWruca5RMao3Qus84PZlQFcSayonsjoxZoqA4/m
         6rDFvxdivw2rn5kgAXYbGtfF6HrfO/pR9EKtLVUFVQWAhV6bq6+O0K1FYiRaf3bRTD90
         vFTy426Kq7yhyZDfb99s2gz5RYG2aHME17E6kiWPXJBzRtvns9xP/bG8y60Jz3+2iiIP
         Ktz9Or2+i/HrC2YauUo3J8ya3kdntvbbHE38CYJXRnMym6JMcP2MYPCgUlcKyeanXZda
         9JLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796718711; x=1797323511;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U8VrnEJdMszywmtjTEAlw8bAbxBTxJDCX36qnGcMIAU=;
        b=rmrgt29/vv5Zbk8ZJeELK7T5f1irUGAgWResCqlo/lMGetfSEEmBaS5JAnne4HHAEl
         jvvPe87Xz4J5rZ0zaw/UUCSU8xXjyiC9ULG1golVX+YSqlzIYlFynBwgnMnQl4qwJz5Q
         IxGeA4I2lOdlyTPKG/11WBM7Tc3nO1X/KnHU3suOlMuZkqNGl4ckxadFsxFWyLTbrzzd
         i8Uq9zOMt3mTJeold6agZbG4kmXLlJn0zB8mW6IIBdwnAJHLhf0EZEVi6xrOKFwqCh9s
         axnutSgAohhGLSb4UoAB/jERcn6Aym8Pkte/ape7YdaK1N1lJZISarzwjiuj+GFnUy/4
         XPtg==
X-Forwarded-Encrypted: i=1; AL+hErEjh31O5++16Oex/JYkWTUvfW3YnfVdF1fBclQ53nXYo7cY3jnwMT6OvgwAhvcuSNu2f5Nd8Y4L4/xwrDo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBPSlgQevI0aw5yMV1xPnAGNYrYIDgEknDK2lUDA8d22GGdBdR
	2PReqIwjLecWu692euy88D867bOvm4tVwe5oK7N2ZEH02sTxz8gmBOemSxIT8yzKxQ9gFsefpGO
	CJj8As2GllvaV0YKBwB8dD1a532sEbxd5olAqEZkPHvfb3CbTSUXL/4hTevVg/Yb4njQ=
X-Gm-Gg: AZFdTZeNnpLI+Cp8OzG7yQ3RjhM5RD6aeWg2BAxe3c1sRj/iXp6SHT51qFWEJgkMsAB
	ZTnsDnC5frJk2XF/70kh7eLUupsLdgP28WUGVfhPLSnxEjJyH+K+Z13a8duJt8xWG8cY7YHZ/NM
	M08acpfVg9Dkd1J66vYjzzlbaUflnnRj7mtPlWGkUNZLi7nW2wsjxrTSyjzsLrfw9l07kuy8Spz
	DTFoZ5aZ8UydICiDc3Gm6RSbcSjG7wMrNtlLe0nArJtLu/lgKqS0iqB8lYdt5DlTnu+2iVkGuZD
	dkjHBsQVSXOWEd76EieyDVEOzABNH4P0niKaaoTog1SlNLELYz3G7izl1xLCJPiyXr+AcmkVGug
	T23Z4Rf03W9G1KDUz+qoq00YDDCrgdRLg3zQMrHg09WqpBuhay0JLliPibcuF5VtM3iZY
X-Received: by 2002:a17:90b:248f:b0:3b7:e5f4:2321 with SMTP id 98e67ed59e1d1-3b7e5f4241amr4145112a91.19.1796718710697;
        Tue, 08 Dec 2026 00:31:50 -0800 (PST)
X-Received: by 2002:a17:90b:248f:b0:3b7:e5f4:2321 with SMTP id 98e67ed59e1d1-3b7e5f4241amr4145097a91.19.1796718710133;
        Tue, 08 Dec 2026 00:31:50 -0800 (PST)
Received: from [10.64.68.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bdf4e21sm3055114a91.17.2026.12.08.00.31.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 00:31:49 -0800 (PST)
Message-ID: <bbf03ee0-356c-472b-b439-7f3a472a0f04@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 16:31:44 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 0/4] Add ETM devices for multiple QCOM platforms
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261127-add-etm-devices-for-multiple-qcom-platforms-v3-0-0037736dfbc1@qti.qualcomm.com>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <20261127-add-etm-devices-for-multiple-qcom-platforms-v3-0-0037736dfbc1@qti.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 2eUKc168IUZsBMxBChkHkUpNTmXlBafx
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17c078 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=feMje1RGGvs939tdko8A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX458yvxcXPdcE
 Pd5YHLFXxNXJw6QO+vJ1N9G/5YL7PGVS+XkLocDiuRD9uUmY5h2swV/LFQ46iUpHltWMr+W2Ge7
 C6XXjg6KO4S7mVHpyv4Sj9Qiuv5nn9M=
X-Proofpoint-ORIG-GUID: 2eUKc168IUZsBMxBChkHkUpNTmXlBafx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyOSBTYWx0ZWRfX0fqltgxlj4dG
 yucKvIu99JIRLnOzNQIuiQte5UawVuxLiNha+QZ7EuUqmMpI7Rt8eqzT/oais7foLOpFVWJe0GP
 Gw9+M5wQd3UvHI5U51vq594CGACk7e2+X9Oif31CbjJ90gbL0OpfQpmqiNoFY8mMu3dNN8jiMT3
 hsGfX6ARuoNgmfXM6K5TIBeZ4/FOwGHTk/aGfksW0+w50zRy+9owhlaD6jSHlYt7hwxriZSgjtc
 H0WKXYWCVuRX48p6M6FtbqtR1Ep9SQ4RkGC5N3f2LPbYVg+uN3xVvCBc0TiZAIgETliDj/PqbcF
 MrK58kWDzZD4i8TpwUCy47d5VmZuxGUl9RMt6AaKgqW1N2u3NVoG2ogiwTPHy7/KCgt5bg3k4Ho
 P+rE9iK+YRk1XnirQMZkr+KEtzypEVJsC/uG0gS0+8onhSWWaGMt4hvdJ2aUyjvv70TRBf3KwZy
 3qzyM39cO239n9Teh2Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080029



On 11/27/2026 12:37 PM, Jie Gan wrote:
> This series adds CoreSight nodes for the APSS debug block on multiple
> QCOM platform, covering ETM, replicator, funnel and TMC ETF devices,
> to enable ETM trace on the CPU cores.
> 
> The replicator, funnel and TMC ETF nodes in this block sit on the CPU
> cluster power rail rather than on a dedicated always-on rail, so they
> need a power-domains property pointing at the corresponding CPU cluster
> genpd. Exercising this property correctly depends on one related fix
> that is in flight:
> 
> - coresight: handle runtime PM resume failures
>    https://lore.kernel.org/all/20261116-b4-coresight-runtime-pm-failures-v2-1-cc437170e24e@qti.qualcomm.com/
>    Without this fix, CoreSight ignores runtime PM resume errors and
>    continues to access registers on an unpowered device, which is
>    exactly what can happen while a CPU PM domain is being woken up.

The dependency patch already applied on linux-next git.

Thanks,
Jie


> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> ---
> Changes in v3:
> - glymur: fix the order of the node funnel@12080000
> - Link to v2: https://lore.kernel.org/r/20261127-add-etm-devices-for-multiple-qcom-platforms-v2-0-42d47474a67a@qti.qualcomm.com
> 
> Changes in v2:
> - Rebased on next-20261126.
> - kaanapali: use cluster0_pd/cluster1_pd following the cluster power
>    domain split (Konrad).
> - kaanapali: drop the planned qcom,skip-power-up for ETE nodes; the ETE
>    binding does not allow it and the driver already skips the power-up
>    check for system-register based trace units.
> - purwa/mahua: delete the whole APSS funnel port@2 rather than only its
>    endpoint, avoiding an empty port node.
> - glymur: also delete the cluster0 ETM/CoreSight nodes on Kalambo, which
>    is derived from Mahua without the first CPU cluster.
> - Link to v1: https://lore.kernel.org/r/20260922-add-etm-devices-for-multiple-qcom-platforms-v1-0-c2a8c3225a2e@oss.qualcomm.com
> 
> ---
> Jie Gan (4):
>        arm64: dts: qcom: hamoa: Add CoreSight nodes for APSS debug block
>        arm64: dts: qcom: sm8750: Add CoreSight nodes for APSS debug block
>        arm64: dts: qcom: kaanapali: Add CoreSight nodes for APSS debug block
>        arm64: dts: qcom: glymur: Add CoreSight nodes for APSS debug block
> 
>   arch/arm64/boot/dts/qcom/glymur.dtsi    | 1184 +++++++++++++++++++++++++++++++
>   arch/arm64/boot/dts/qcom/hamoa.dtsi     |  884 +++++++++++++++++++++++
>   arch/arm64/boot/dts/qcom/kaanapali.dtsi |  567 +++++++++++++++
>   arch/arm64/boot/dts/qcom/kalambo.dtsi   |   16 +
>   arch/arm64/boot/dts/qcom/mahua.dtsi     |   16 +
>   arch/arm64/boot/dts/qcom/purwa.dtsi     |   12 +
>   arch/arm64/boot/dts/qcom/sm8750.dtsi    |  599 ++++++++++++++++
>   7 files changed, 3278 insertions(+)
> ---
> base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
> change-id: 20260922-add-etm-devices-for-multiple-qcom-platforms-c165b1c4480f
> 
> Best regards,

