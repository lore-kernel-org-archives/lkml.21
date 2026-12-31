Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798735109;
	b=lLjmx3ElcMvjidmzqG3rFjrqSK+BDu1cbs/qUiWRAwzQEprWxJVh8qn6oqOXZnjIsL1Q
	 JMBYi0t+ctNiDHTFBi81u1K3pRPVUWYRajbAKVeaRgUsUSUGasXkyo/TbITkNCAgoNqel
	 jN0GQUoTkf42vs3bzhT6qPLOPTdF7ygHb3yTEq32rNYOfQqiIjenqiun8sWo3QxJaykl/
	 COys/RAFawhVWQCDfQhN7VkRtxT6iYFTPnaRjKiIX2HwDdu6Yw5n9YBH7FDHAaiY7ABXg
	 EF+CenRxeD/SjNmsxheWvSp+uimqxApTVP//kBtjOfzmowdZvDYj94PIheVYzL88/Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798735109;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D7ugIaGP2aWQdjpULdzJZwR8t/DUtPoj23qhgT/Qpa8=;
	b=KD2PL8b0O2hOLt2rA1r5LD2ZNLxShPPVvrqKex1MC0eR1Uu3TR0i4JwyjVMfN02DbLlb
	 mJvEAbAyzsYcHpbMAZ6LgY6kIXH116yexkdzKejLILESoEIInGX45SxD+AEnVLr24pQMh
	 3CSzTSvDzbVM/gNGrT40OOsFuIxXaJtlFoxTTvs/L/VcJLINgJRkfyt9XDc6PllopF9yc
	 4jIg3Yjaz7WOvaWjW0rAi1IKOsI9+fcDL8VtvXb/0dsIkGmhiIFWqjbZ/Xpq9ZKy8l3jg
	 Q3976yrTlDGZGX2n83NyS1rekLQR+QBHCHoXE5DM22X4lhFllhOz4bbtMO/ROAifgQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GL8n4a74;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jK1t1qhw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99856606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99856606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GL8n4a74;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jK1t1qhw
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVG1jvY2598151
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:38:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=D7ugIaGP2aWQdjpULdzJZwR8
	t/DUtPoj23qhgT/Qpa8=; b=GL8n4a74Tu2izvdsEJGXLzfatRDlg3HS76wIUkTv
	LZX6gz669Vy30jVyu9OWMpxPXbjNCv6t3odJfAllBFEBIXIBFgp95kUxxkPgCy6w
	CBX/Jf/QnPzpGEKET1CBAZXkZk7KLSCCh94tvmoXKxBw2m+tFhLPt/n7qCIrmVed
	dQ8wOH7w5DvHkZ58OvflPtMlASuMyYB6Q+ElCRg99uBJD/sWusgKb9aBbcBA/ZlB
	8/Z8miE62V/ZvirYbGcM+9++2SOkFJ56kgxTa+Ll0zFCr2NI+GLgyV9IYoAM0x/I
	xycBJEEPgp60k+en7jwdgXmfkfeOdOb4NrbII2fa04aCyA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfj202-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:38:27 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9524f0b3854so78094485a.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798735106; x=1799339906; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D7ugIaGP2aWQdjpULdzJZwR8t/DUtPoj23qhgT/Qpa8=;
        b=jK1t1qhwsg6ogrgOBn9FMJ2v3jyl/Xd9/KOkOWh4/RceK5yOfvWH/gTF/9m2r75V7p
         bjjCUxpVl0msMhieeauUZNIXx/2PaVu+xWaFFwlt3YCiEOtzvX9PJ6NWzk4nWkEWUUSs
         ZeKiukhRLlnmUueYDPDBflOipxag0nP3PPvIYqpHy7Gewfirb8h0c5Y2QLFfNwPV4bx1
         cw6RTA9MhAMRdZxZiD8ufxPTPsGfFkn9Muj0FJ8o14XX0txmnRvzc/IbRbR0ynGuWSh9
         OC1vxiCvekevIeL5rph3N7PJiVxaiEEyaN8njBmg8zem+phW53w7IEaQ1n3StaCzeFFr
         xe9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798735106; x=1799339906;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D7ugIaGP2aWQdjpULdzJZwR8t/DUtPoj23qhgT/Qpa8=;
        b=gwnKUrn5SUncsu2y0Vt7G5/nbGUu/DqATCI6Ml0m+F7MscWcqaVeJepZr2dZ9+xqP8
         6dF47d7Ewo981HwCiztsTdtlHM5n/tcdL+wU7N8R5Wrg9VDpEohZZnr0AzSfJJAJtSZx
         9BQlGXVLGPg2e5HLUz/qbG36xpgJSo+tzgHySUSVn57Qj7HzxgHQwaOTLylfB2Hpd+S+
         aYbVyP3Z4iD+X7G8v4400Jt/Ux7K+nohrUzOJSQlQ07/rTLoEs23nk7yOVGNzEWKVpdO
         v6dB1VXtC6WgQq0cPrlmrltCcAoUcQrTnVOc7ZFTmJnhu0VPrWLoKt/Z+HFJ2xc2TolG
         o9ww==
X-Forwarded-Encrypted: i=1; AL+hErGPCakubopWV4amSZfTq3tP231o7mbfRwYAiB5t0hy9/VIDxOvN5tltYpW40k187mz4rjGgUO5X+B0LxgE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFN5POitueBnriO1R9JVV3/GLiP/WC6b6clWqfQSLOjbYQxpN1o
	7xgEeqoOL4ANYu1nXSD5ZgqA/IlBe0wUnJXYKxX/teHf/scrqEQNC2xEpVhWj4jw/6/Ov9PqACY
	goNr6ZfpcY13TkVTjJlzq5EaW+hyT51NYMcsnfrSkLtHbf0BXh4cIvJwnlBu6uPLn0TA=
X-Gm-Gg: AZFdTZfECWCReuWCKormvATO0uQZ4+kNCmLSsb1uSGwjEh9pTIWYVkKM2XnC9vBIKUz
	c35dbdjUjDxi9gIfJYyrKDMk7zn3MjJcnjOcKT/q6q0A7B7r5ic1arptvWktSLNV9wE6bGbRrqg
	RcSTV7BAuk+Lb1MnoIsQoKf8hnStuQH+V2m4NR5/lD7MYz2e80WZQrFjfZV/lr0FjU4T9fKNgCv
	nl5RVW7xCEDp0DUKhYwvnHpY++ZOXXEttBEMF9IxRDJVM6e5TygP5SsfrdRTaNAy/r3xQ42rcFw
	1jtktpkwjdV+swXqsXPySiB/4DYl9KjuK+aemAbCz2EtanTI6hzRn+eXHpO6HFh1sT8tOu93dkV
	496oKZCOwFuhZp0b2wBb9zdLcRh+dcM7B8vUHoRfAFiQ6xuJJjHDoDuU/kVNGoQms73jlm6wIsu
	VDNbPVc9oGIAE9N2YQcukIKC15n9YjLQM/qzxUkqnSZAlf6y5QBBgj1loHrI6jvfKEQYLEd/Fa
X-Received: by 2002:a05:620a:d96:b0:952:6c2b:c95e with SMTP id af79cd13be357-9562b36a4f0mr5435990385a.53.1798735105627;
        Thu, 31 Dec 2026 08:38:25 -0800 (PST)
X-Received: by 2002:a05:620a:d96:b0:952:6c2b:c95e with SMTP id af79cd13be357-9562b36a4f0mr5435984885a.53.1798735105136;
        Thu, 31 Dec 2026 08:38:25 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c42e1ac8e1sm58922971fa.26.2026.12.31.08.38.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:38:23 -0800 (PST)
Date: Thu, 31 Dec 2026 18:38:22 +0200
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
Subject: Re: [PATCH 4/8] drm/msm/dpu: expand CWB to 4 pipes
Message-ID: <72x2vygd46oejriojnob3lscohcsx5xcac3xexe7poq6bsildt@ae6qdkcpiql5>
References: <20261112-cwb-upstream-v1-0-a6a88d928aa4@linaro.org>
 <20261112-cwb-upstream-v1-4-a6a88d928aa4@linaro.org>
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
In-Reply-To: <20261112-cwb-upstream-v1-4-a6a88d928aa4@linaro.org>
X-Proofpoint-GUID: kn-QI-nKR-jFHtgvdBY5wJiNiikagpdx
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b368503 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=KKAkSRfTAAAA:8
 a=crh1OhNK5hPhdXUNsSIA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2NiBTYWx0ZWRfX5TQmXmebQ3i4
 zwGtipZFqiyhJZrkgzvVtDos75/E/++NeN3DMH4xiTFTEi3T2eWp3CyrbuaZdwWNxAZoTZ/E/8Y
 lxtgF7mvAgMI0oBVL2jBJ0s+dY3XSDk=
X-Proofpoint-ORIG-GUID: kn-QI-nKR-jFHtgvdBY5wJiNiikagpdx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2NiBTYWx0ZWRfX0JmPByf8PkZD
 VRCKI3kJCriWND0hwmfHMWG0JwOZRr8DlkfZU3SOIIyMEpMfNiNTpsK/Vy/cbCwtzEPOtzw7OkY
 XLboW3/n3slPUV172BDLarZYgApwpuH6LeBZIlBqG+39LCRwvTaZKPEZbJlelZSOlUjoqlPb8K8
 xPz2w1pr+4zKFI8WnhxZhnaOsmyK0aDzR+oEbUDcQbzk25cxMVjom62roEHNWMXUcYbvKfaNK5Y
 gSpcDiT119oE8n4DHXKzlq2dsZvanRX9jbC+zaIiaETB2qIcC1jKerYu1GYsz1YCFMGEG4zigS6
 I9ViNXKMrupVSdbCpX4KZafhUiA9PEXMf/mmF5NlP/1e3i867p5n7d3wPbiP8owLnH3EuRVjmAu
 Ai4wp124aC0JOcMrqS1GzVIzVPJbnir8Ei7pVWgKrwI68+8fU3Xdj1teD2rDvPB+bMHKxr+BNwt
 bN/M4VBTPfXGImMMOdw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_05,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310066

On Thu, Nov 12, 2026 at 03:52:05PM +0800, Jun Nie wrote:
> Only 2 CWB is supported in topology currently. Expand to 4 CWB
> with dedicated CWB counter to support quad-pipe use case.
> 
> Signed-off-by: Jun Nie <jun.nie@linaro.org>
> ---
>  drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c    | 4 +++-
>  drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c | 2 +-
>  drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c      | 7 ++++++-
>  drivers/gpu/drm/msm/disp/dpu1/dpu_rm.h      | 1 +
>  4 files changed, 11 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> index 09563a766390..7ac2cdbce8de 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> @@ -1423,7 +1423,6 @@ static struct msm_display_topology dpu_crtc_get_topology(
>  
>  	if (topology.num_intf == 2) {
>  		if (dpu_use_virtual_planes && caps->has_3d_merge &&
> -		    !topology.cwb_enabled &&
>  		    (mode->hdisplay > 2 * caps->max_mixer_width ||
>  		     mode_rate > 2 * dpu_kms->perf.max_core_clk_rate))
>  			topology.num_lm = 4;
> @@ -1443,6 +1442,9 @@ static struct msm_display_topology dpu_crtc_get_topology(
>  	if (dsc)
>  		topology.num_dsc = topology.num_lm;
>  
> +	if (topology.cwb_enabled)
> +		topology.num_cwb = topology.num_lm;
> +
>  	if (crtc_state->ctm || crtc_state->gamma_lut)
>  		topology.num_dspp = topology.num_lm;
>  
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> index d455845ba14b..11eae4b19684 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> @@ -56,7 +56,7 @@
>  	(MAX_H_TILES_PER_DISPLAY * NUM_PHYS_ENCODER_TYPES)
>  
>  #define MAX_CHANNELS_PER_ENC 4
> -#define MAX_CWB_PER_ENC 2
> +#define MAX_CWB_PER_ENC MAX_CHANNELS_PER_ENC

Can it be dropped completely?

>  
>  #define IDLE_SHORT_TIMEOUT	1
>  
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
> index 4ada16cf8610..9519cc59e9f3 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.c
> @@ -240,12 +240,17 @@ static int _dpu_rm_reserve_cwb_mux_and_pingpongs(struct dpu_rm *rm,
>  						 uint32_t crtc_id,
>  						 struct msm_display_topology *topology)
>  {
> -	int num_cwb_mux = topology->num_lm, cwb_mux_count = 0;
> +	int num_cwb_mux = topology->num_cwb, cwb_mux_count = 0;
>  	int cwb_pp_start_idx = PINGPONG_CWB_0 - PINGPONG_0;
>  	int cwb_pp_idx[MAX_BLOCKS];
>  	int cwb_mux_idx[MAX_BLOCKS];
>  	int cwb_mux_idx_start = 0;
>  
> +	if (!topology->num_cwb) {
> +		DPU_ERROR("invalid number of cwb: %d\n", topology->num_cwb);

Why do you need to read the known value?

> +		return -EINVAL;
> +	}

Separate change. Or rather why do we need this check?

> +
>  	/*
>  	 * Reserve additional dedicated CWB PINGPONG blocks and muxes for each
>  	 * mixer
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.h
> index ccd64404f12d..9b2ea51608de 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.h
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_rm.h
> @@ -62,6 +62,7 @@ struct msm_display_topology {
>  	u32 num_intf;
>  	u32 num_dspp;
>  	u32 num_dsc;
> +	u32 num_cwb;
>  	int num_cdm;
>  	bool cwb_enabled;
>  };
> 
> -- 
> 2.53.0
> 

-- 
With best wishes
Dmitry
