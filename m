Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985362;
	b=uxiuJrciEZsLOoJZa0WNUoxkkpa4NKyzegwVWsGQNXMy9nC+omYM9pyEtyHS/90ViHOS
	 XmP+UDnpvgNGulB4KvjvfnFRHLy47YgFnuLnIKLMaXJ12s9oeGSwRki2vaAeGhcQg9hG9
	 40hOVSqAj2xy2/8WCNxsnoyZChc90blR7cdIdR4loQLkVYIFu4AE3TIfxIEj8j4E6IKmY
	 jqdTqp24Yc745jGRTh9dYS5ep1vvrqtZf7mo637AzXlS0FtX5SV7R3ckJ+vQFXvdxEKVF
	 49RtIW/nblZDN0qLFDTYTWXB9lkTHyTKOZ2ONgCCLvq4bbfQZLd964oUOs1hjREEDDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985362;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/13kfSHwryUw1n1n6nYz997PQvDtqY0xk47Ik0/3hjQ=;
	b=YWgiPsyLIvyVdLOO4R+1bRBvtj4idQPGuK8/6X8lhXrPuw3NqvNz9mw8rXtlG+85ZN9+
	 30RKZj/jFBmvcVl2+J8W4Tl7Vo57/fySsrMb2jLCZNnLE5WhPPO2VFnYdQRskEVLYCiPI
	 bSVN9J2LuCxjRGkhSedDOIC5pysWjQJdXDxeoutl4rgs3Pm3kX5MxBbrXbIErrfeVHaR6
	 HFT9f4r3RvQ0pXD+wjMLgxBgumSnmOmfSnExLvgYyuH06C0CiqSWN0IqcUKEJYRlOvvCC
	 wHjwly+3yIdHNEYvpAlZhJI11CXVCne0+BcSZhfss5rGYO/lzUE3FEQBBj/yAtlEQVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oJ0F8ULD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hE6l703b;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A733606A33A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:36:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A733606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oJ0F8ULD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hE6l703b
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pgUw3513410
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:36:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/13kfSHwryUw1n1n6nYz997PQvDtqY0xk47Ik0/3hjQ=; b=oJ0F8ULDG0CkU17e
	E/GBF0yC/CBljMMw23aYc5OgXlssVpMIxOBRa/5wLAsPwYeweXXy6O1S7UtzhWyn
	YyJkkwQylHaNYJVR0YqrbhQcaLIIsv8cAIK0QlnAB+yeuxO71GCKifZS9JAzoJaZ
	InsgvN4qmxTI9HI0g9uqpb8H8jZBLzNYf16qoBZoBlcqZlLvaQsYXXC62oee8Hk1
	qZyJ3I0PRoSa9nuoBIfOgWD6Rrz4Yt+onMOUS3U7zW/EW74w+fSvpklw40Kk/BEL
	S4bIFDTYO2HZvGDU9Eax4Bm7y0vFWkGyKEp+5pYxv3IyeBV9Z7ZzeOzQXh/rxGcO
	eAuADg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdaw2g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:36:00 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d3ad11f50so1706581cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985360; x=1797590160; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/13kfSHwryUw1n1n6nYz997PQvDtqY0xk47Ik0/3hjQ=;
        b=hE6l703bUfMgyUil7yoqsPU3BVrrY4bnCdZjzPeTvY9msu/sgIrnmSYRqh+L4xk8cw
         1TkM7/wGdrlhWTMInZHBzsFApZLq+lhN9K6Uk8YmIbyg6PrUd0bkqOhsUQfJpAxa03MA
         XIvONxk/eatYMQ6P43SxwaF9pnMf8KcxbvQqngoIDXFiW8tt/hPDEhiQcbdILAP4vekJ
         tsqyo4GIdXo7eP+iSx3GliBIF83RCK/4XcZCH3IxPC18zdV9mShn5DLe3j/nZAIKIOKf
         JjCrp0uCsKJrSHoGxvKrR2M3YKq1SlnjIEJJxrfg3ZFspcb7CqAL6obNM04zBfEH6Bmz
         ev7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985360; x=1797590160;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/13kfSHwryUw1n1n6nYz997PQvDtqY0xk47Ik0/3hjQ=;
        b=rQeNKvTeqyPoCL/bFhkHo8v2aUbk4MIxIgtPqU7+UxWArnlp6iKbaQJe6MHNNBXZy8
         dqJPu2udt2SgQxdBHtt3J+lqJjHTguNY8Vu2hEOsM7EcPYnZlV3n264l1KIXC+++MoZe
         j8XdniZRRNxtcUbATEaadH6kqBotZ2Nb09bMEOOFqBP2yjX73OCaNN6KpAgyGCdH52w0
         LmhV0YANJq3+yb6UCRy9N38SkD6g6438d+M+lxIROr6RvQdS1BAxC/nZYPXET2WsKPMu
         MgPFm4/sKqHHbLu9O6KSbabWEjt41VBc6ailYA+x3vt84CDUyOTsCTgXX/uETLGRtwkk
         OBGQ==
X-Forwarded-Encrypted: i=1; AL+hErHbQp/G1DiSFz64yYPImqaz7JVz0HuuBCe8Bxo+z8DU0p4KTy1xS3aWiFFKRC9yEI/4je2NX+K5Zii1QpA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OWn9EN/R+Tvd1xBSpuBejfVCfQMl1sHqENW4sPi3hbXjFTxlE
	W7yduk7gydYW7/5IkzNO3C3xjTj7gPQZsPUyM9iC8s5/pYMUW+Dqi6dngCvwvNYERu8cQ8SqiMB
	L020fBPoS4unCRkZPl9Moujaag2p51oq5nZwSumycWBVVTzGmDED0bkK+YP63HfhBKf0=
X-Gm-Gg: AZFdTZcHQM3J6SQD7KE9oddNfp2jDZUAQDfsst09aptSCN90puAJrsb63GQ9Z8IYYc7
	yPBmHWe4l2W3XtH339Pi96vmwKZiYWUwUc8mwNFc/gi8W2fniIEIdNVN0YtZ76UgN2MZ7tyTqkR
	wAQ29lZArXsLrOzBEI9mv+SpEs4iqLNPKluh8s1PsoI693tsoed/d5pkEGWYkZcoibb0+bskLBd
	f5W7b+J//l4+GOWdmN5B8DD+h9AJKz0lhAFnlsJlI9UYxoeIWMUXiRqoxQzIo66Ln4TZulFOBe5
	0vYlx1Rj+vEHh4Zwl0GWTngIEIUIbjMqEjva/QjCfB18DiUHgsnjrsXPQx5p5qy1LPa0o8sk7yJ
	A+i7+V+L0nYnrEdStlRH2bUIRTSPHuCwiX0guAIybkfn0T8o2r3eC7MaR5TScxox5DPB8X64=
X-Received: by 2002:ac8:6a17:0:b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e9900e9ccmr41662531cf.2.1796985359602;
        Fri, 11 Dec 2026 02:35:59 -0800 (PST)
X-Received: by 2002:ac8:6a17:0:b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55e9900e9ccmr41662101cf.2.1796985359120;
        Fri, 11 Dec 2026 02:35:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0ab17ffsm65474366b.60.2026.12.11.02.35.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:35:58 -0800 (PST)
Message-ID: <3553aab1-13e3-4282-a3e4-74ab9541a3a1@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:35:56 +0100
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
Subject: Re: [PATCH v6 2/3] drm/msm/mdss: reset all block resets described in
 DT
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
References: <20261202090933.3989092-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261202090933.3989092-3-xiaqinghuan@mail.ustc.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202090933.3989092-3-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 42w6PeiDJ271jVV52r_p1qqisCbd07vQ
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bd210 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=ktYMdJksJXWZzcRxaeoA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: 42w6PeiDJ271jVV52r_p1qqisCbd07vQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfXwAxCdkSdkC87
 iQD/o5X5lxVAeqkjzHhjhbN2tek3maTCzf2e2lcewKAtgfWAD75JeYCTJmSgPn5H+dhVjcJE38t
 EWkeFgdEnTlE3l7O9hMn+65iuPr42wiYhpQTcII3l9bhWgldMXSNdsWCaTY/zBDt/lWIJTpMogV
 qrhZnq/+cemqNPZ4rtvPG89uvBLNYO2hSlfTznoK33a7ds8weyvraV/hxIvOKtHrvDZa1tdjZ2M
 HvUqVhp3MxIvsXQAnMam0mBkIehKSWS4epR8PXcRPHYZD9w9b1N9+tkMVwqc5thxcf3poW5HDs0
 f6z79/fCpFU7u0S6IU+PVgcZIPao9Kve0Au8jflcHgP0pfBxr7MeK7awa1LDBgjNlKLUMeGuN5y
 ibDZ7JAQwb1jB4SrPxxmQK+SU+821mzIRjoGdMwdp3EZ0MhRpG9ia+gd+Zyqv4YEV38I3IVz7SZ
 O3Q9Qn/WgGPyQZh7RBQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX6A8CpI3dl2aE
 kVqo73VedpzECjDXsLnB1Zdus2GYsDizn4c3s+UMTLg2uVRRGeMh01h14bXMqWnxc3YoprgRUcA
 ah30rcoPOhdi34j0CWeDzWLcawvr6UI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110042

On 12/2/26 10:09 AM, Qianhui Xu wrote:
> msm_mdss_reset() acquires only the first reset listed in the MDSS
> device node.  Platforms can describe more than one MDSS block reset: on
> SM8750 the second one, DISP_CC_MDSS_CORE_INT2_BCR, belongs to the second
> MDSS core domain that dispcc describes with its own GDSC
> (mdss_int2_gdsc) and its own clock family (disp_cc_mdss_mdp1_clk,
> disp_cc_mdss_ahb1_clk, ...), and it is left out of reset when the
> bootloader hands over with the display block still running.
> 
> Switch to the reset control array API so that every reset listed in the
> device node is asserted and released as one group.  Devices without a
> reset in DT are unaffected, and for devices describing a single reset
> the assert/deassert sequence is unchanged.
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
>  drivers/gpu/drm/msm/msm_mdss.c | 5 ++---
>  1 file changed, 2 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mdss.c
> index 9087c4b290dba..84b8b4bc9b119 100644
> --- a/drivers/gpu/drm/msm/msm_mdss.c
> +++ b/drivers/gpu/drm/msm/msm_mdss.c
> @@ -310,7 +310,8 @@ static int msm_mdss_reset(struct device *dev)
>  {
>  	struct reset_control *reset;
>  
> -	reset = reset_control_get_optional_exclusive(dev, NULL);
> +	reset = devm_reset_control_array_get(dev,
> +					     RESET_CONTROL_OPTIONAL_EXCLUSIVE);

Feel free to unbreak this line

Konrad
