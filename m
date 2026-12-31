Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798734854;
	b=BrNoitclQeHYEGL7S6/Nw5z0E4kKUKC67wfMrE2lfLAHfrPNxEYRO/BBbm2zEJDebqD8
	 ttGZntPTeUCgfvQIIEXXMvxFx1C+VfXD3RE/WMGRNYRWxNYU0hnbyO2nUcViomWhR+Hr0
	 nxNFM4oSgnv6+lQAgvz3soXbbz7DzhIon60ZK9hPYjqxk5vLZvnQk0d0vqntYjGh5MjSy
	 7cYBpUp4pPfTK9fbuLc/zFLhHcviRJwG0TuR5Wpr0nVBmaB3IxwlMnRAKHnQzoGyQWpvz
	 PbLOtkGkPO+ntWnA4UTBvwAt5i9xRndezzQc2NWhu0unWTIQ3Sat3r8mhgvj+ghm/Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798734854;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JBFMtiy8YbmQjo8Zm4DLv6ozFMLQAhuTQZFNFdKjeX4=;
	b=DTFBI5aT0RSFd9vGArMtMyZ22dIbcqohW/ZlqDd+4tvAC2zyII7y7LASBbE9qPRL1IvU
	 3rqU1gd2+oMRL8g3TIbepkvj9i/E65THNhRM22btbDYwaqDJ3zjd4f4AdPddatR7/6O4i
	 z+nQ5ViXAqqmUVe7oE3DPFbxNfxPqvSyY175jQJO2WdNxFjnLwwYh7l7nHxim6Dl4vnrw
	 pCR2i71Xh4PTngP7qNKHBzb754IM5nwM8aO5yqK2FVeFlI81zlke3SfAr8E4yL+5qTFGr
	 wJn5PFnBy7CntjssVr13QdL6pijtrCJ9Eavzmn9EsT++uqhkofhy4RLAe9h7uYhKJBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HDpZRMUf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jswOSnWp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 707CB606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 707CB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HDpZRMUf;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jswOSnWp
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVG1jfV1453933
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:34:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=JBFMtiy8YbmQjo8Zm4DLv6oz
	FMLQAhuTQZFNFdKjeX4=; b=HDpZRMUf0M5hJdhi2syu6mc1v8zt1FQqrQROnou/
	0U8VFHu0HUTm4wYPOmSyVFLR7FpbBeMURYgCn8zIFhAMBS2pmik0Ro6EbNI0E6sU
	XzCMEWFVnaHUG0aNj3/c6u4006unUKA5pwtMfaWMbE0UWuzj9A5Il6xpk5UtGm2s
	E5rf5mubgDmzp2lcpgjkitqnC3gR69B7h/KqNs94S5hXi0GErCJC3bzShz5WSdq/
	sSxcny3qq3BSC9k4F5CP0/ED0SuNEXhZ4L2XV7AzTAAvqn9hkccClyIkeMRBvj55
	ITpQjBSRcnYiXzYbSCqOIr0pKUAqhq7p9MRB3Bo3jD6xOw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw9bxacs0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:34:12 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95370f75e01so1096964085a.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:34:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798734852; x=1799339652; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JBFMtiy8YbmQjo8Zm4DLv6ozFMLQAhuTQZFNFdKjeX4=;
        b=jswOSnWpHeoWRr9p5ctsjQTX2OrdHbrspPQJHba/F6G638zjzOmcmnCeylIhgdxME8
         oG/175106Coh0QVGpGPpzCu01eynqeSOr5mXkBH+32fozxmWxAuD/0ccLadJU3v5sTM5
         RVDrk4Qw7+wwfJUIoECxx4adKXDc4ZXvK/gBNJ4MEwA5KKUGT/QcllHOebaiAM8pk0PB
         vPRoy40Rlu9NPMM0upSEbDDl6vPL5Ah0Y4p5WGzeAcAX3lTWfov1TzRRJsjconPnWgw+
         wMMdU1TBWDwdRh94cDsQmQ0VEDopYRfs4nf3oVGtDkyQlt34I5byjlqZvKFRQq881yIU
         5GHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798734852; x=1799339652;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JBFMtiy8YbmQjo8Zm4DLv6ozFMLQAhuTQZFNFdKjeX4=;
        b=qAdhKYjV0pNmyifeci5Eh7R1MsDmBMUF2meIkRLNa8ropbueFGCS29EjIf+yDIO8Pi
         2YssKhP7vkvSLi8cBJaeV9fQ11cutRSxaPq2DV8kn+q8S3aQuPXTL57JjVlQhLv3dQmg
         81e9D138O3pimHvFB7XuHXQVqdCNqRPne7ZoJnltT84mIawG17xsDmZcAw5KNQXr9F4W
         fFJOCANZaNJSI3HaSKO/yB2qQv9DTJx0aFwyh8QD9zvyhWaVKWBul2ZoeIklWiCzdrpW
         TNrGojslC6V1SXG/unXkS02zQPqihuB0jRQUWYMtrek632l5tHxr2Xav50b1tBVRx7lg
         MOdA==
X-Forwarded-Encrypted: i=1; AL+hErFOcmjRGeEVrkCaC0PF2bCYiDrQJycFOUPVHEXNJW4TgD61dk7PQ5WJLzhNUqadZ0I26UzcxSBld8pwOSs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmHZePuL9x+Cg3eS3ia3iJxChoNOu/JOZMJqDRRw7u49QgXODR
	en6G5bdKmn6e5sKpMlU7XaX0D4W8QmjUqJGvy7v6hau3sRZth5Q/byBBec+BU6LytWIH4YW5J+h
	2cXYtr99qX9Ze8VtWlwN0cOso8kOm8Z4MuDnDYfrNyrLWnzGwc1aabrEFoT0TAZuqV+Q=
X-Gm-Gg: AZFdTZe8LZAdqLRsgjsD7D51HvVKNx9OsqD+3G4D4xQZLd3vXK2fzVIoyjaAf1ff8Ix
	to4uUlT55AqzBEIpbn0ygJoWiekOwYf2t6LjFHBd1oi6/av7FH5Od1lnwSU185mBhaU/DvMKqLH
	X8K1ex4GkQXUacmNR5b3lY/kXk9CPV8sMYfv+9YWLy17/nx9dv+0rH6F+jYlTfIJV4LCq4YqmU9
	PE+CRdqirGaq+2r6muMwZpXGN6XczNPSqeMoVAWVnzETfU2fxihYYorMKN3B5iYXZSSATpHb/WM
	AVWF0iFdx+SZBSLc2uIrOSS/qa6h9yygKxZMB41VJRPpvEp0+/y1Y+zjA24hZQMwI0BDjENi0ud
	pwnlaG/g6mipKRix6xomCpbhb+kaAdnRMvT758OEgTsr5XAf4sYF6tvXZR5jH0+1IAkpWFAlCyo
	FmYS4FxprLrvxndgr7tFO9ynSt1H3i11VFozncHA6esdkiJvC26QoV6/QR0F0FGSAef9fAcOq1
X-Received: by 2002:a05:620a:4552:b0:94c:a370:37db with SMTP id af79cd13be357-9562e0f21famr5744716485a.58.1798734851404;
        Thu, 31 Dec 2026 08:34:11 -0800 (PST)
X-Received: by 2002:a05:620a:4552:b0:94c:a370:37db with SMTP id af79cd13be357-9562e0f21famr5744712385a.58.1798734850941;
        Thu, 31 Dec 2026 08:34:10 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d1efaf93sm3937984e87.61.2026.12.31.08.34.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:34:09 -0800 (PST)
Date: Thu, 31 Dec 2026 18:34:08 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Jun Nie <jun.nie@linaro.org>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/8] drm/msm/dpu: support mapping framebuffer to 2
 physical WB
Message-ID: <hnydm3flunqrcx53f4uspxjwavin7g4rirm7jlrhbs4tinwzxg@f3um4okvky5i>
References: <20261112-cwb-upstream-v1-0-a6a88d928aa4@linaro.org>
 <20261112-cwb-upstream-v1-3-a6a88d928aa4@linaro.org>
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
In-Reply-To: <20261112-cwb-upstream-v1-3-a6a88d928aa4@linaro.org>
X-Proofpoint-GUID: 4n2E91WaWjuTWKDBck9EaxK-w4olFO14
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2NSBTYWx0ZWRfX0xiYn8kAX3dV
 jH5ol0k7bZftn7tvFQIz6O/oAHeU0Fr5spezPrVmOEvQcNwppe3gmX7N1sotiton/JMc27Wb4bV
 S5rp69BhWGhorjXsb9kLHE5mB+AS9gs/z0UT1hsEvgpCrgrwL5Kp8csgei9d4/M8PEF/Dy2Im+Z
 dJjCQfppW3e629iRq2C2CadUKv9sCf2I+2b+hG8/cKXbX8xAvTx+v1JWTvMIINAwS34ozZZzWD8
 xzGBQ8BNIXRob9D1rMkYzMHSvm0qdkyrUW3TvqpytZmgV3a8ec0HNyp0bkDzXoB8gS5E+1L+UEn
 2dkFwrvSm9V1xSwO6dD7TeoOiNLNOPU1q7yq0gTIqL+FCsgxyC/5w+vFwE7XfBcnXmfNqIVao9J
 FaW4xsen5CXIB7WyqpkNb2i+L+DzG42K3jtCyhV9V8BD5927D5YGxbbiLYBbwkteOUT3H9s2HnK
 Fbfizp8YpT38PpcHeHA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2NSBTYWx0ZWRfX8/9/2BXIASNd
 6mcfS0do7b81p0JT0BDPgI3gr0kXtcMnIe750kbYpn+SBmTpX6CGhtEQoWIIxilBDGF2XfSddLS
 LfpKu3hgSVLG93aeGKwjh5OLZJyBXIk=
X-Proofpoint-ORIG-GUID: 4n2E91WaWjuTWKDBck9EaxK-w4olFO14
X-Authority-Analysis: v=2.4 cv=e9qT2qp/ c=1 sm=1 tr=0 ts=6b368404 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=KKAkSRfTAAAA:8
 a=9BFp1FM76i3VqIGqsSoA:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_05,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 phishscore=0 priorityscore=1501
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310065

On Thu, Nov 12, 2026 at 03:52:04PM +0800, Jun Nie wrote:
> Only single WB interface is supported in writeback use case currently.
> Dual WB interfaces are required in quad-pipe topology. Map framebuffer
> to 2 physical WBs in low level, with master physical encoder to handle
> high level communication.
> 
> Signed-off-by: Jun Nie <jun.nie@linaro.org>
> ---
>  .../gpu/drm/msm/disp/dpu1/dpu_encoder_phys_wb.c    | 29 ++++++++++++++++++----
>  1 file changed, 24 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_wb.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_wb.c
> index 22433bfbea1e..7d3528907670 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_wb.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_wb.c
> @@ -188,9 +188,18 @@ static void dpu_encoder_phys_wb_setup_fb(struct dpu_encoder_phys *phys_enc,
>  		cdp_usage = DPU_PERF_CDP_USAGE_NRT;
>  
>  	wb_cfg->intf_mode = phys_enc->intf_mode;
> -	wb_cfg->roi.x1 = 0;
> -	wb_cfg->roi.x2 = phys_enc->cached_mode.hdisplay;
> +
> +	if (phys_enc->split_role == ENC_ROLE_SLAVE)
> +		wb_cfg->roi.x1 = phys_enc->cached_mode.hdisplay / 2;
> +	else
> +		wb_cfg->roi.x1 = 0;
>  	wb_cfg->roi.y1 = 0;
> +
> +	if (phys_enc->split_role == ENC_ROLE_MASTER)
> +		wb_cfg->roi.x2 = phys_enc->cached_mode.hdisplay / 2;
> +	else
> +		wb_cfg->roi.x2 = phys_enc->cached_mode.hdisplay;
> +

Merge these two ifs into a single one (covering all three cases).

>  	wb_cfg->roi.y2 = phys_enc->cached_mode.vdisplay;
>  
>  	if (hw_wb->ops.setup_roi)
> @@ -206,6 +215,9 @@ static void dpu_encoder_phys_wb_setup_fb(struct dpu_encoder_phys *phys_enc,
>  				     perf->cdp_cfg[cdp_usage].wr_enable);
>  	}
>  
> +	if (phys_enc->split_role == ENC_ROLE_SLAVE)
> +		wb_cfg->dest.plane_addr[0] +=
> +			phys_enc->cached_mode.hdisplay * format->bpp / 2;

+= pitch / 2?

>  	if (hw_wb->ops.setup_outaddress)
>  		hw_wb->ops.setup_outaddress(hw_wb, wb_cfg);
>  }
> @@ -369,7 +381,12 @@ static void dpu_encoder_phys_wb_done_irq(void *arg)
>  	atomic_add_unless(&phys_enc->pending_kickoff_cnt, -1, 0);
>  	spin_unlock_irqrestore(phys_enc->enc_spinlock, lock_flags);
>  
> -	if (wb_enc->wb_conn)
> +	/*
> +	 * For writeback with dual HW WB, only master WB is needed to handle
> +	 * high level task.
> +	 */

What if the master has finished writing, but the slave is still writing?

> +	if (wb_enc->wb_conn &&
> +	    phys_enc->split_role != ENC_ROLE_SLAVE)
>  		drm_writeback_signal_completion(wb_enc->wb_conn, 0);
>  
>  	/* Signal any waiting atomic commit thread */
> @@ -430,7 +447,8 @@ static void _dpu_encoder_phys_wb_handle_wbdone_timeout(
>  	/* request a ctl reset before the next kickoff */
>  	phys_enc->enable_state = DPU_ENC_ERR_NEEDS_HW_RESET;
>  
> -	if (wb_enc->wb_conn)
> +	if (wb_enc->wb_conn &&
> +	    phys_enc->split_role != ENC_ROLE_SLAVE)
>  		drm_writeback_signal_completion(wb_enc->wb_conn, 0);
>  
>  	dpu_encoder_frame_done_callback(phys_enc->parent, phys_enc, frame_event);
> @@ -484,7 +502,8 @@ static void dpu_encoder_phys_wb_prepare_for_kickoff(
>  	drm_conn = &wb_enc->wb_conn->base;
>  	state = drm_conn->state;
>  
> -	if (wb_enc->wb_conn && wb_enc->wb_job)
> +	if (wb_enc->wb_conn && wb_enc->wb_job &&
> +	    phys_enc->split_role != ENC_ROLE_SLAVE)
>  		drm_writeback_queue_job(wb_enc->wb_conn, state);
>  
>  	dpu_encoder_phys_wb_setup(phys_enc);
> 
> -- 
> 2.53.0
> 

-- 
With best wishes
Dmitry
