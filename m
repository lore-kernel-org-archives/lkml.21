Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884172;
	b=3GEFlsOz+dOB54BHIIMvNjnL5ZaqH8CfE21C98tzVo5wTMwadcPgp4KdbgaPkNsciAtc
	 XB4s91pPLj2oXV/XHfTa+TiiWdzdg/BtiwU23B/4e7C2Peu+yvTbP1VkCcx7Kmf6qCgTq
	 HfhmKFS8h0YLL3zA4d3vEJqHd09oiFMnei/9ZhQDdhqivfVJ+KX++nfVj0ozlBIgZjo43
	 bxAhM4ak+KNMbpP6/4dT2j4JSJ7Qu8Qaw0Gnwchl1BhJNwomGu7dChczmvE3iZm2lrZo8
	 BqPqv1mlEypBxSKPTTqK4cVzZVi4OqKTGSZzCis0LRkqKbYaw4rFK1adcai+cgpenfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884172;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eFI0UbJKR/isQdX7LRBZk0QqcFxAtbd+sFxVPTbqKgk=;
	b=Xi61bFQmX9A497vKx845u7yAH1Wi0xTDY15PAiquX9HWrYOmHNEosgzXa4KExGnNOz//
	 uUehnvYsTYt7lMDWyvNrtjpyuh1saY4NyX96H1wuJDjpSfqaJmXXOmFW+nQlaMb6tz8W4
	 EulvH5aV3BBwfJwls6uIapsfz4P/IB0AyZM6uILrRjBrOw8kA24PPVZFFeaq/P5OxgHLd
	 Y/5p/0TY0LsQIM23p4+DJ4BlyVECBXC0qg9V0g+sNZR0IouIHTuJetFAUJnSkdrm/yZOp
	 V5TMl7BfsIZHFebA92qJFEkSJiexzpZICb28clEDjwTLq0EySQhstqfpVXcwYjdU2sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b2V56qye;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KCiExdv+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9904606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9904606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b2V56qye;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KCiExdv+
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA004JE3135545
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:29:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=eFI0UbJKR/isQdX7LRBZk0Qq
	cFxAtbd+sFxVPTbqKgk=; b=b2V56qyeebkAncLivnKpANiVdL/I9EuwrMSPyy3J
	cZDMn4Nd+Gv1gltpycxUDrY7Tmimycm0x38GDmkQAMJaunxPu/7TLNGS7Xu8+hwZ
	PFq1o9q9kCpHmisi7DSX4rYkU+neladivk5gQqBXPEU4k4pIaHM7/zYxpqI+erVO
	Qw6h1rS1WjZ5UCLhsT7GrnFt4wO6V/4k2OoVB8gwqCfoRgn9MKHrsEx5YDgmSh3d
	cBOssDwoPhyJRlwV33Ol2Fqz6TNzS0GH96MfqmV6CXS18kL/XqB3GTvnO7EFtBLW
	rH6tgD6bXzhh4et3MzhB5byoEUH2Gr38vtI/laoVfSBF4A==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb522s5t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:29:30 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce16011b004so623785a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796884168; x=1797488968; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eFI0UbJKR/isQdX7LRBZk0QqcFxAtbd+sFxVPTbqKgk=;
        b=KCiExdv+JIyaj05/pFYqSGXuhEK7FMCa15jXVleD42m5E/sN0AkSSodU3jsrnYWxTn
         OjuSUjOlWHcrjn2EENE2XUGM5ha1RkQkejO2v+twPIuSohUJw8SlpmFlXUMyo75UKsiK
         3o92u6P2VS+FK4Y9P4UgGWXq3wCt1x3N/dh1Bu1AIXR0D6jy9rs/umbVWoZaGz2eonR0
         F4fzgR/ofpwmk9xHgfw61YIyq36j+ZF05X7SdpqUSO+iz8d4e8x22Com7Ww/SxhCBTfd
         Z4Iii5HDa9P42CRsY915GjU4+ZIv7jnuiMsbn1kYpPdKpvyRy8Kdx8qH0CTZHzE9MKpx
         KyQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796884168; x=1797488968;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eFI0UbJKR/isQdX7LRBZk0QqcFxAtbd+sFxVPTbqKgk=;
        b=1PKXN72wVeHANXWA0kAL3GJNuLiJulzHqshCkmvVRComNeNJlQclMhJyGdcpzMQ3qH
         XRcBusDSaBwDbUrwMyppRomEI1NxpB0+JvZLMTudw0kS7xgLTetlpi1tOQwrVbyXMHVp
         peVGcFfE9tM4pVYmOW3UrqYOybsA0+9kQuVLWktQEorQfRNkTzNrSj+c/Wmu9EcCMVt3
         WDJgKhRp/xriWD1kXDsIdRyxzeyU2H1D0YIwg0zvCtmm2sAC6qU7g7Lf5rmPLie7ZyHK
         lMmcLnqmCIPM1gNGmS/byuqXHDksQLSXSwVPAOU8zoWlaM3z0BQtFYw8Xx0g5hajvhw/
         U8oQ==
X-Forwarded-Encrypted: i=1; AL+hErEdb1w9DfY0TvOgOwfr2RfhA8FuYs2/IoDDSLi0odwxOYZDLmAZhjZj4hEyoz5Pag+u2myCFF38AZGgMcU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9h41k+VuNXzhIlE3pcBpejV78JjPGpbrRnJRY+IJRkM3AR9gL7
	iEomFJDDnhe4DImLBqzxq/4BBd4OTuZIi+RBf0n+ZV0XmDVVsKmcyKmIu/BvKNRqN0zgvDEyF57
	/Crl15q8XO+6+1Pob/R6YEnLOkwh3RnjCWs6q4uwzYKl2VQ4XLZuXAMotLs0Z8MHSBXk=
X-Gm-Gg: AZFdTZeiVAFp8E5ijnn5iaUXUus/Qhwu4Gtwf95tIvRVSGOUhLkyvw9qLN3gE2i3VuD
	sm4kO8mH1zyTmnb16yRHzlz28xvoTyamueqQvPZN8pdBoJe7kGPVfCzBHQBRCclibMueRob8Nhs
	TQTChvrNno46fS+4w4fN9TFuuGH64Uhjhq9D/tiDC/uV391LTF5jAZ/Ojq6uZGOypB7YRXMikWs
	klyflEb5Avyk0GZcPSoFueaPkAPYMZbnJ9GL6h8M0PEGnT8+0F9LjLWyqWMaXRN+fUSs3P8/ET+
	YtIstL+dts3OeUL9zUXtuliXsTS5ZPVsFdJ/8VvvnQqTkCt47evmqK0CKCWSYjsXWUSftJ8/NYA
	MZ23dO8YPU1Cfq9DAGJ8I6jiSm1d7ReRqpOCv9pOjCMb3ecJmSgRtmoCi4it1nN/XjOvenZizIi
	2Fg0kDmTnmk4GoTaM=
X-Received: by 2002:a05:6a21:4d89:b0:3e2:91f1:387d with SMTP id adf61e73a8af0-41dae6b2f47mr1298752637.19.1796884168494;
        Wed, 09 Dec 2026 22:29:28 -0800 (PST)
X-Received: by 2002:a05:6a21:4d89:b0:3e2:91f1:387d with SMTP id adf61e73a8af0-41dae6b2f47mr1298724637.19.1796884168028;
        Wed, 09 Dec 2026 22:29:28 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1746e81c0sm2810056a12.6.2026.12.09.22.29.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:29:27 -0800 (PST)
Date: Thu, 10 Dec 2026 14:29:21 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-remoteproc@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: nord: Add EL2 overlay for
 remoteproc SMMU mappings
Message-ID: <axpGwaUF08fGOtHN@QCOM-aGQu4IUr3Y>
References: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
 <20261203-nord_soccp_el2_dt_change-v2-1-93a7dfcae3e0@oss.qualcomm.com>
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
In-Reply-To: <20261203-nord_soccp_el2_dt_change-v2-1-93a7dfcae3e0@oss.qualcomm.com>
X-Proofpoint-GUID: -SsSAUgvEx365PqLG_iVP6tWgGgrCavo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNSBTYWx0ZWRfX+Sd2S36Ze+Sr
 qEhanqfga33rAXRX3hpAPldIKvDTSlJzX8LKX73uTizQh9CkMRdXHU5yH4G7YggVxuxFcf1aDqQ
 f9wlKPcon2HMZPlQ1O2jKWVPi1bwutDBuj4wZHogmhky8nRdKp+w6KZZJkDk5CK3NwBySCvEnxi
 kPuVSWmI34VdK/ZeMIWvDNQFwzrDTCFtp3NVDsCDn6YliT8TYljWVqLaZ40OJXZJOgmsMicMSav
 4MS1HpmTfKwaCMDaoOqCI5M3ANj/eICcGIacrwr8FKsELyZ6dSU2PQJHCwKo0GsNiKsIWfEYSDD
 ZBwTiEnKp9wFhnVqhNOX265A6w9v0HNB+aprxdOeN3c4hG8f69MkAQfx7RxUlKg/dVkZlyNgvch
 167nB9JgZMIppoxzjrqMFRIoIP64V9qAFmu/kqi5QlM1snujjMeQJRERq9XNfSbzxTPB1PsKbFW
 ipkYT78m8hIUHb+lLKA==
X-Proofpoint-ORIG-GUID: -SsSAUgvEx365PqLG_iVP6tWgGgrCavo
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1a46ca cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Rtikj8gkjaPrLKLVVY4A:9 a=CjuIK1q_8ugA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNSBTYWx0ZWRfX/mC4TxOdMJRU
 lAsI2c4RZlK1FigjTogZ6mjlzO5tEJxTM8uz6GVHzQ59P6mmzmPGGwKWy4YqnQ51GkqCMVVyYsD
 YXsmpbXkku04WpT0Ie0aerfMy++kE6M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100025

On Thu, Dec 03, 2026 at 08:23:24PM +0530, Anurag Pateriya wrote:
> Nord boards currently boot Linux under a hypervisor that manages the
> IOMMU streams of the remote processor firmware. When Linux boots
> directly at EL2 without the hypervisor, it owns the SMMU and must
> describe the remoteproc firmware streams itself.
> 
> Add nord-embedded-el2.dtso carrying the iommus of the ADSP, CDSPs

I can understand that el2.dtso will be used by "embedded" boards only.
But from the essence of DT describing hardware, I'm not sure we need
to have "embedded" in naming of EL2 overlay which just adds iommu
description for remoteprocs defined in nord.dtsi.

I suggest we simply name it nord-el2.dtso to stay sync with other SoCs,
including Lemans which has gearvm vs. embedded variant but also names
EL2 overlay as lemans-el2.dtso.

Shawn

> and SoCCP, and apply it to nord-ride-embedded and nord-rrd to build
> the -el2.dtb variants.
> 
> The base DTBs are unchanged, so the existing hypervisor boot flow
> is unaffected.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/Makefile               |  8 +++++++
>  arch/arm64/boot/dts/qcom/nord-embedded-el2.dtso | 32 +++++++++++++++++++++++++
>  2 files changed, 40 insertions(+)

