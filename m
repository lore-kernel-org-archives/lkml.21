Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432096;
	b=Y6I9B+GEW+WkctF3i8WaMPgep/j4JTuY8co7Ih1w7w25kU8jp5BMaY3psDHIwuPOZnTY
	 ARuClsDWaUGcmtrM6sVk3YYACEIXw8OoI12l+aRElFK78MlBIYH/NSTMkp9TOAiCKoJQQ
	 OO7auzw2fA2eq+QFxQB9Tjd2IDnpOndz65Ul5r489VBVTnAiXWP6ndDQz9C64/fTkSNrX
	 BE7st4SAgs0md1q+ikycDHW4Z0d13WGZaHxjcmb/yaOi0kytemD50YxBFZKI3n00aYUNb
	 CMhKAGMihSp8k+JdQ++MbbPNYZLqUymMdOGEI/y5WrfFjHLQgV/dOKI+xS4UsBJU/tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432096;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=888WaJ19ZAjBxEOlrmv68HAxWlyMBfetx9+MCQ0yFgs=;
	b=yxvO1iVnrRaZdEaBqN24On1T9b72Ne3rd5jQ8/PfT3TBNyXGAyx6SRDHC4dz3mPMNsA8
	 YRuVW6SvIMa838rkOO8Su2lV30xGSUF6sNmluMDXbc29evjx50WcYTGmjT0oMCZ7AwMnp
	 DvRAv7roNnavUfvKnfSxY+DR3UxuTsM8EsY1Dpsd3IlJGJH9ZMnkSjiZ86oURYR1MbZVP
	 cTadkUM4WilqjpQTzqCazm6jeTNF6bPYYfJ6btZAy8+uFBbokvg3XbO4k+UfvaPsT7CbS
	 TxclGjmEf5552TET9kwKbI/jMv6o9hYN19BeeTZZ+s1YJkzrOKW6CvOByvu7fSLX7Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QBHdIugW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VPUx3OSa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8BF1606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8BF1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QBHdIugW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VPUx3OSa
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGEHZtR2686226
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:41:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=888WaJ19ZAjBxEOlrmv68HAx
	WlyMBfetx9+MCQ0yFgs=; b=QBHdIugW1DOa6sduhuZlxUT2EEeDjyGYlFBKsTQr
	eSuJPT2gra9hlaLWxWg4SjvLNtWo3t8l4M2mGHpFdsfQP4m49f/lgde0wOHrKKuK
	T8yzbrDD/KZ9R6fUBFNXZ02w31D5NGwxHcm7G9YidO6T9SYLBIwaNDp+Oeoq+m5n
	cZETpA3FhZUQVn3ntsOzJ3dRoyV2nugBlzBXT5iaVoUnf2Y/YlSAak7+2kiux9yY
	Q4L79PlEO4k1oUlV/ixFBTrqJXEm4zm64De9ZHN0fcNt7QFY0NTCKrODABJm/dKM
	9qsp7GtCulytSC9/uGiaQ8ohxRddEhFA4dwqEzFVBLNing==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cr32m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:41:35 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55f803d850aso33510921cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797432094; x=1798036894; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=888WaJ19ZAjBxEOlrmv68HAxWlyMBfetx9+MCQ0yFgs=;
        b=VPUx3OSaZbuio7G3x9nmqlzvLnniFElciY5QslQjSva74fvspnmmBcAxdJvsrGopj0
         YB6FFfhVefFxxpVLC94zSQnGjS2sNVCz6HDC6QOyB77V0NsV3iMJQ5D4TDfmLr2bAbWc
         18Pcx/Bl08qiQPmGR4vm26d7EW0yXH+oAr4UJF73cQhiDRpU16BlfNLPQJgzBTKTlfDV
         bv0p3F7Q6NW/c61xTlhQef/adLV3iME3uIf6dCC7JYrzOx+xkzT5ru4FIAsLtHag3+Oh
         7ktnvc/fVoTCZGpyNU6inYFQCoKZcw+Y2PQ8VtG142M1VWELJK6/O6h3efJUjvupiM7b
         BG6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432094; x=1798036894;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=888WaJ19ZAjBxEOlrmv68HAxWlyMBfetx9+MCQ0yFgs=;
        b=BInfnI0LUSly5wCfu6yruYiRUWeIQ4Y5dZDReqiCZ74eDni1qrGXrfySz7EiQedgAP
         t+5COLYivIudVtVA4c6lszPLJfh1u6IoF1RVG6ycLoRxpq9SUTQ+3qsgRON1sSJ25hNd
         Xd5LwrxkSVRWwZvObm2keTWI9bkjxdVTL9E653NY6hM6wrw58Jm4hXPTQ84L/WBWl2eS
         E6CsradAto7hqaJ1tOxfPWGAtSTDwsZ14sT+/bDMSptReJq+PEP0hxNwbb/+A5kPjYCY
         aYezXfxXUMyf6qGixmvrchCez0a3od11lYH8Wp2AkJJFcw/MyUJH1PyV5NROdxJZIcF3
         vz/Q==
X-Forwarded-Encrypted: i=1; AL+hErH7dC5fZ9QVR95LqZJW6v+IDRGVLnwCLSNuy3fgonzcf2sltBK3mU/jGdxWQJUHMbjSwZUjo5squXCVhw4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTqY9pPl+eCdLgWjkLrid0DegSF98ItyVD58Q6biDN0emL/guu
	3orSr4mdhg4WFIStfIa636jF+g5lKMJbOz22X/bBD5QbGn1eSBIsfZRrrCVSiM2d5/tfyt/fx1F
	1Tao7hEGn4w3kFTWfnUrUX0PjtYW8B2PhRE/Teq1Zmx3z56pVRcObgECQDSxUgE/xQRU=
X-Gm-Gg: AZFdTZe4NK32abkZ3kP1Uy5t+qstZDKZIQB9yemz+gG14YB1lRukohjxsGX3JK0r7wl
	TBIMoXEZP4wWxg05o6oe8jmDS3Sevw7dVLrbqGTLyn2iTSVxBBUj+5H9M6TnHjZDcyeES3+1K96
	Cb9ZHKOEEzE14noXL5LvTqrPk4oBkGksTo/Xold+XDC2wLeJitgJopW5XkxFi3RBWNBITym0Z4v
	OUqCkbWDr/eIebNBi0E/tehfj5jQlbUa2uCTxQz1alD/zP6TPhUGRWJLPEr2IId6tiRIncqcDGO
	0wL6FLDs+vlmGiYUKsDgl8NvgyG0KGjrfuHesrh+m/5SzmtYxcKrKRJuFrJCc8iOuidqs2wDdSE
	DpCmEZOIsKSX6vgC8/f8oVBnutg6JIkjTiIeT2iyUQTjTZjr6Tyrvuo5jrA7CvHpzOoi5YL4/81
	ctnWimT/GY+QWiLenqsk6mQvRuHuJysoeo1ImkStMnnyX0ePcHr2K9ZPPJ0/asntTu4PHJdWFB
X-Received: by 2002:ac8:5987:0:b0:539:c527:259 with SMTP id d75a77b69052e-5603de35e95mr52753701cf.76.1797432093863;
        Wed, 16 Dec 2026 06:41:33 -0800 (PST)
X-Received: by 2002:ac8:5987:0:b0:539:c527:259 with SMTP id d75a77b69052e-5603de35e95mr52753101cf.76.1797432093244;
        Wed, 16 Dec 2026 06:41:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dee80fc3sm6957411fa.30.2026.12.16.06.41.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:41:32 -0800 (PST)
Date: Wed, 16 Dec 2026 16:41:29 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Romain TISSERAND <romain.tisserand@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Chen-Yu Tsai <wens@kernel.org>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Samuel Holland <samuel@sholland.org>, dri-devel@lists.freedesktop.org,
        linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 22/35] drm/panel: drop the orientation workaround from
 get_modes()
Message-ID: <tbwxhsbjhnikchpfryojcjllcgfn5tgacrgh2l4jeqoph3c5wf@j2lmmz4g6jwt>
References: <20261026-drm-panel-funcs-v1-22-5e3070a3478f@oss.qualcomm.com>
 <20261112143330.2576419-1-romain.tisserand@gmail.com>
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
In-Reply-To: <20261112143330.2576419-1-romain.tisserand@gmail.com>
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b22a31f cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=3cdMHPLEaSdhk_cltxsA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1OCBTYWx0ZWRfX0gRuFXWO/qES
 eY5jrxeHPG8SWi4FjIMO1VLlWU7BYX0O1BSP1jgqORvhcbJmT7yij3p1YjBvmFZ66IohKljgm5y
 qHyYvWs/t6VcoFij8zPeZT6utfHwjWs=
X-Proofpoint-ORIG-GUID: N4zCKvGCtswnurB5IQisOepdynAXzzgP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1OCBTYWx0ZWRfX4XRaFTdgNAy3
 YdypHcyqs7l/E7Jy7bRyre87UTBCyig8sveQS2hCZaw41e8wGkNgyoN1qM/PPSolmRP3KYNmZV7
 zyyoPzAhEAksjxGl6zW1qBkL33v5oa7vdNJN+0ASSQYZj/Pz6sZBpRV0XHN5PKNMgntNkAXRUED
 XrdJtOgNrLCNPdonfujRFuqssN3VrS9E8NKzJx7sSWaMfSYgEQ5UmADJ6eEJMOOxChxQODHJRNq
 hN6R3EFLqn2FE/FxwVEEa7mtvLOQY1Um0m1x8pdiv7KQwA8qJv8oC1EXEN1JT51Z6h26Ksoowjo
 jOjBt3IMu2T6HNoXFdglrXQ46d8iKMyw+kW9z6R42zMTsmEu05B9BFoacmOt6IX/A2xDHMWawKF
 BJA0m0u6D7yV1Tdxw1IDRtbfcrlDtC9UnQ7NCu01SRXdRA7E1fK/IPvq3whVbDFKdxj2+AqcTux
 sAW0HuYiSnJnYNMr5cQ==
X-Proofpoint-GUID: N4zCKvGCtswnurB5IQisOepdynAXzzgP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160058

On Thu, Nov 12, 2026 at 03:33:30PM +0100, Romain TISSERAND wrote:
> On Mon, Oct 26, 2026, Dmitry Baryshkov wrote:
> > The exceptions are sun6i_mipi_dsi, sti_dvo and the Tegra DSI, which get
> > the panel only after the DRM device has been registered.
> > None of the in-tree boards using them has a rotated panel.
> 
> Two are on their way for sun6i_mipi_dsi, both A33 handhelds with the
> panel mounted for landscape use, rotation = <270>: the Miyoo PocketGo S30
> (ILI9488, panel series at [1]) and the Miyoo A30 (ST7701, not posted yet).
> 
> I sent a fix for this gap on 1 November [2]: sun6i_dsi_bind() reads the
> rotation from the panel node, a child of the DSI node, and sets the
> orientation on the connector before the DRM device is registered. It
> does not rely on the panel driver, so it keeps working once the
> get_modes() workaround is gone, and it skips port/ports nodes, so it
> does not mind whether the board also links the panel through the graph.
> Tested on the S30; it still applies to drm-misc-next as of 12 November.
> 
> Could your repost of 15+ take it, or point at it for sun6i_mipi_dsi? It
> reads the DT itself rather than panel->orientation from your 23/35,
> because the panel is not there yet at bind time. I am happy to rebase it
> on top of your series if you prefer.
> 
> [1] https://lore.kernel.org/all/20261109160706.2272332-1-romain.tisserand@gmail.com/
> [2] https://lore.kernel.org/all/20261101203406.1360656-1-romain.tisserand@gmail.com/

I will point out [2] in the cover letter. Thanks for the pointer (also I
commented on your patch).

> 
> Romain

-- 
With best wishes
Dmitry
