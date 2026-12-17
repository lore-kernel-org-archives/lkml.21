Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499709;
	b=g/kf1FDAnJs+n51oKQy1bj4QIiPB/Ph3riBAAubST4awyzD3gWRt66xdiOEOpFM0aqZB
	 +PRddlyWjdBqayT3DToJzet/TnqR2uFiD0VbrFXVFBXI4TgN4KCqTF78DhUU8HpIUFjiB
	 nv09zvQDuiWQPV3y1RON9DWujcG6wZOJl8KeiTOQ08XDpL35HOk788TdTwXDWKQgRy5qz
	 5A4UWYFL8+LnlTfwuzLRm+kjYxNZ8PoaWFioX98t+Kwv17Z0yCFVsy7tpMsHcESo+zxpv
	 1YBkJpygXAKfK6Cnm5IbGWsNMZRXbHdjRe784LulEVoyX2al0s5q0/MaTaYeZEwIIaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499709;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SXzGAMA6YSaoJQdK1NtKOelCg/VEW0ql8W0uFMZ+YOA=;
	b=xSg8a4Y0FDLOAdB1zmWp1TG4lH48Px9SWRJ8Hlyt7RszGt7S2v+QMTQJ5mJVsX1DxW9T
	 dveFNB+5uofqHhh3rOFPplfjanvkW+Sw2crt/5bkn/4SBVBref17lWUXf2XZHcb2ba/0L
	 M8HNA1SZXHz750A1BKJxlLcQzMRNH8XjDkgochP2KYDW7gIlhfxc9RekfyZsXbxq0NrY8
	 zE2t9qiI3ZpJBjHzkZAaiioOyajAzck2xYpGfXxu56BZzEx2dLAnr60e7kzZ0ucZEklT/
	 443AHSc9b+Ujius5P/wPS3pJkJtou9sBQbsnCYsqrfKUyiMm2w7rWR33kuXSm9BsoLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CvYXtAlK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h4oDaAzS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE650606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE650606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CvYXtAlK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h4oDaAzS
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7btVA4127796
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:28:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SXzGAMA6YSaoJQdK1NtKOelCg/VEW0ql8W0uFMZ+YOA=; b=CvYXtAlKEtaOuigV
	hRC9b7p1o+VBLQL33QKkXnc4953SqAbj8ItAICz0DwDEK1ZENVyg7KKPQPEj5UP1
	l9hRZTqXSp4Qg9+sBPhJTOxTlShIXa4oQP7evJLO3P1wdRTIU61VSDBsHOciXinU
	5X+OtWMSpDuoDzmAjLLUpuqHdffj62HA3Xw/to3gO2nxJ6sKlU78ca0jI7vKzGtv
	IKh1BL2Bt03ii2CmWPywZobdGIr+Yo+m/6kLCwU19UvVI+8y8ip8/hhqO3oOwM4B
	vgS2ansyMT6rC43X0mahH29sjNNMmodCFCc6DlP468widOF069Yy3PiLAI/C03zz
	Mz5tkQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2renh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:28:27 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-56033a7dc23so867091cf.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797499707; x=1798104507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SXzGAMA6YSaoJQdK1NtKOelCg/VEW0ql8W0uFMZ+YOA=;
        b=h4oDaAzSfZTHAJ7liN/jojlQbG+3vnIc7fb29Vb0xEYzDn0czHAjU8C4TwjZDggmx3
         rF/0iBbvfibJDGjc/ItTyI4L6X8SJ94bQQWDduPGC8K/EeKGx7kvA244QWhsi0P1SCFx
         nBH0Vj/CEMl2KD8G5BaPJINty4dq+JSqwtWIvN4ttjNOS5ndxUm3SMJwJmernrPY3my2
         aqu92595EjEdI+/04h1jejoB5Nx3Vw/K9TuCYq/Ej70MmKngirc9IdeTIs2aN/6this9
         BlgBAgqHTWgFJwg6ApN20u1Eugg2Y3ghUWUbAhwycKyMQTJ58aFADFmDfieaZjGu9bwl
         065Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499707; x=1798104507;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SXzGAMA6YSaoJQdK1NtKOelCg/VEW0ql8W0uFMZ+YOA=;
        b=B5HYTrA6wGtSa+EvyMH1+9fCFDr2WVvGvdzHtb6sYJqh6wPE7diwE7e6KWjeDBbmz5
         8DFvqq7uBS9r3PhIgunlZTQ09wslEOWnsj7bDyOaIW1NNLgy1OukHHTLz5dSd0k5TLRZ
         rYmfR80XhZDNhbpWZOB/GaMObMd3dET35zroJepUR3JuetIZaz+WGL4mkk1iDy3NSQvf
         6dFmmSJD1ue9sAvBLt71i+dH6tomiS20baawziR04y4OT0ANTaSy6IFf7s73Q/CwGPWv
         Shln/07nDTYTgcbCSZWj6fLTiW1RQ0IZFgf0hBwuPAzZoMUcKNiTHZ9M9mg0zSpKS1wk
         unDw==
X-Forwarded-Encrypted: i=1; AL+hErGmmLHu2O/87uNfQ14cxcaIJLWk8z2aUNp+h/Nuxtk7FayAOTURaFQDOUxjFq4Qhmk5ar3LDwLoVR/5hRo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG47RacUhB+JO2h2M8mfBFGtbYNEyXuhoV4UtXS5kDLSCJqzk7V
	R1CPwPwePLgUK3u9NsZgEJCue53GVGx8dkGPEdZiBZNCi8pYZeoqQ6P90hc7KMASvVg3ctQ5LXt
	aA/XDqjkkU88frQMXJJqOS6D3yEyp0p7CWp6O9Tpffbl4ty2O20ysyEcCAzqW73VhrdY=
X-Gm-Gg: AZFdTZcjgfEFUktAsH51CaXiNdE53MPvC+ZJgR6DfslnZbn6OvSTntNfzaS4CI1P3cx
	6A/Dt1zVzJnFuDPF0wn5pxlo1OxuJlJpMoQKDOWERhcHmWJIpAqhDHkOtZvhP9F9g4ox0yl7Knt
	G2V4jZjF7jz2h3wcinNO9WzW4uE54rAeei7rOf0FxhKeZwTWP6P4NbaLK+dF9IsiNVpGejAmP/E
	1DUW/9dW18F2u4SFguLdDTXai6lbAR4gs6f8MVczyMxL6oysSukeuReNRyiow6GRxuXPBKSHY0t
	RQBuAFE5G2RC7Ae3sHveLyPcjxpx0jpldh3LbNdtVeAfk2vTlowSaaDNT+B7+L3gfQzGSUaCqcu
	fF8rAKiG8F3TPrnBygCY03CMDOLsv3Bh0/xU3jX3P8J8lR8ReJiyjSLe0lN0KJLBcBADO0T3tx4
	fgYBO3vQ==
X-Received: by 2002:a05:622a:1bab:b0:538:40e2:ba55 with SMTP id d75a77b69052e-560507f0b54mr24005651cf.0.1797499706709;
        Thu, 17 Dec 2026 01:28:26 -0800 (PST)
X-Received: by 2002:a05:622a:1bab:b0:538:40e2:ba55 with SMTP id d75a77b69052e-560507f0b54mr24005351cf.0.1797499706184;
        Thu, 17 Dec 2026 01:28:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56a5ba4d3csm26987366b.58.2026.12.17.01.28.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:28:25 -0800 (PST)
Message-ID: <c082bd36-0892-4644-8e88-29be67034bc7@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:28:22 +0100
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
Subject: Re: [PATCH v5 3/5] drm/msm/a6xx: Program the PDC sequencer on Adreno
 620
To: patches@brar.si, Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261216-adreno-a620-v5-0-7c05c2aee974@brar.si>
 <20261216-adreno-a620-v5-3-7c05c2aee974@brar.si>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-adreno-a620-v5-3-7c05c2aee974@brar.si>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: TxkAeGW73wO96nXd4qkGiOskUquD4grB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX/HZhY7wv0vN8
 3lZISNsdv8mJFml6wc2psVke8dG+aEgvdmqN4VezkGTDq8a1P4iR6CTCVvFf9EsrY8gZdf47VGy
 BIdqiUnD1lUETKalhxtZF6iyGfg63Bc=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23ab3b cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=Zr94wooNp8FjXh98CXkA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX+QD2epMCtett
 fyLurUNaGoVyHhHeoTrPdbZfguwF8TOmKrxZNVvbacKqxK77m4fiskToXYf/2tuU5dir95Vc9Qt
 hTZBJICyaB7YPdd+ANEbr6oWxU+2XYQnR2SIb6qE1YgLg1020qL10+fdb3Ur6ziQutW4vdCJXYk
 KKqejXEnhByNGEZLDPxv8MPBdrYztaSVPorpa4Sqwvvu+eP66q6IGQ4gNlIDgHgS9S98bXjssEj
 QVuEwjkP4VET48VDYbmaSmimfXgjyjmlicTsmQlB8TZNksB3fCkJ5J4VaS8+GuNUrShpRl+Uqnf
 lbOmkFs93enYVRp0zJqOOljbnVvWrHjl53b6u+i0FGtkiWpovsIdyTFESaGSP0JkVdWEFle4teA
 EFB4xD6xKWlbUKzYpOKG/dSeddkFub5U0TmPkyC6tx0AlYM4rESltHicNyW/+LCLjpqkmCmua+2
 8zbE5kYRGN5o+e+8P0w==
X-Proofpoint-GUID: TxkAeGW73wO96nXd4qkGiOskUquD4grB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170037

On 12/16/26 4:48 PM, Ishu Brar via B4 Relay wrote:
> From: Ishu Brar <patches@brar.si>
> 
> Unlike the rest of the A650 family, the A620 does not get its PDC set up
> by AOP (the downstream devicetree has no pdc_in_aop for it). Without the
> sequence, the RSC never acks the second power-up ("Unable to power on
> the GPU RSC") and the device hangs.
> 
> Program the sequence from the driver on A620. Like the downstream kgsl
> driver, also program the VRM command when cmd-db has a vrm.soc
> resource. Add adreno_is_a620() for the selection.
> 
> Signed-off-by: Ishu Brar <patches@brar.si>
> ---

The Sashiko comment claiming this write end up being inert on the
RPMH side is intriguing..

For a quick test, if you drop this commit, do you observe any
change in behavior?

Konrad
