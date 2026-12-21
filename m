Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860982;
	b=b1WvTBfnyL2g6sU/5pyqQjmoztB0+MI+qEkOS9kmDFDwpcaYOn9ynFxlSPJgnv2zyouk
	 +C46Ba3egXFaQuruYB75VygGHKL7eiONcvnP5QmqpJlKXTo5yZMiJi426HoYTjL+pgFwv
	 09otECf1TluCGIA4mFlTZepBcoMFjt+7uUXgfWoAEAE1As3bLLybu6h7kxUlahKExpPoq
	 biB+W4D7F68c/TUzByMhNbH12KSfBIVbeaj2A2WrnlgPcpQPuIv52TEJuPAzeWfqIrVZ8
	 oKiHyZUAMBR0GVAoVvoouIz6ebEeTe1yBeGZNQg2KUvriGK25m0EF92wp/VriqY3zKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860982;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=XZGJcDHy9jryV0Js91CRsBrV57Z+azwqJr2K0KKGL6I=;
	b=uxTKpRR2Hn5cp8vTx42GBl8TeRBxAEhSu8LnodPYsMsGwRMmOuw5f+k1CyJB8542I57k
	 PNWIq5NRoPCsTFncP6nRmel7GHxYyRCE+XVbhpPjzXnVrEW7Vs01WZ2GhroPKnONxmfgE
	 ZvN67wBFw9mnCwmFXGJ2agjDzfs7+NBHkmpIfkTMlp84NGk3OScy0bi6Hc87/EY4qZxwC
	 SY0lMX1wDP85mJk7wnd1I1CKed2EZ+ByXd4fowXgFJIOkrEg/KBNSD4m4pHcGxCC41Db8
	 6jGx7d2Ifubui+KHEzT1NI4lVLURreI4JlxVA3twInAYZjNSDzpcl67x01i/xxojEjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQdXzvCQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="R1SuRX/b";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA7B606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA7B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQdXzvCQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R1SuRX/b
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV5qO095662
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:49:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XZGJcDHy9jryV0Js91CRsBrV57Z+azwqJr2K0KKGL6I=; b=DQdXzvCQcWEef8JS
	M+/rEHRXydhs9hRssw6Lc++PdyQVXufKFkeCCSYVaj338mrOkvqoxIezzV5D2ezY
	Xny67xuLenN2DjlqWUH+NY5HzOkdI6QGE5BxrHsa+uSLj6wEyzffTaHLq1mERWRy
	RlHaoaQ9Jx83svMbhkqKQo7IUW1585+TuO8l1b8M9oqbz7RlyNEp/Wm89jv/vxeC
	uatybrzQG946Du5tEyQQxC3KoIpso9ghLw6Oij9mzLw11n6zbZt7tGge+cYo03JG
	04KVOCqmhBV9b7iQi8vqkG2Ol6gxbZayRhJwawH1/Y41FNtIo2x/jZv/hdWei9cM
	b4L6eA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2ahebq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:49:40 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b0b5cdadfso31036785a.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:49:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797860980; x=1798465780; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XZGJcDHy9jryV0Js91CRsBrV57Z+azwqJr2K0KKGL6I=;
        b=R1SuRX/bB872MtFT6Y5PwmuxO0GWomxM7OqXt2vovoiKGEw39nV/kA/hbT/50JfcRE
         DEg49/U7eBRZm1u3Z6/jOVubthK90YXTDMffhfuNuzX/rTNa/aqVKWKtxCbPsDTes1FW
         NhSKwgq4gfrrWv9/3fIgt2p66Gl/xWAuduS7eBjhCZE6wJIgAoARpjO3KsUnONf5ms2S
         W1K4VUoMA8vM9xE5O/ErO7yb9L87xXkHh9R6vL/s6WcWHAf12BqMnJtbcy2LP6AcI8Ov
         20LnblJSMdi3g7raVJuxungSuPz7OL5BWPFJQqhmREi+dTmQYlzwIbqjFy3HicsotfkL
         t8mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860980; x=1798465780;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XZGJcDHy9jryV0Js91CRsBrV57Z+azwqJr2K0KKGL6I=;
        b=MdLczs8bsqzUj4cc7KTL+4tmBzBNA1Z3tRnDS2l1FWa0b1Uvd7Nr97KRxx1IAX6JBZ
         cQkFcqjC/7gY5YmyvRwAW/Ga0HED8crgi5HYqyKVgTRn4yOvYbJpH0dZqzvJhg+GMea2
         tkwmnv8+/FzBl11eHSkv6PJiS9xFkfW1HlePk7f35mphyrkGWASqpLpyPlFRNz3KSIJt
         lfwdqXC73JwP3d5QtsSQKoPLJ5VFS5/tm19D5rRm7hmFr0bGpbGTjFz3Mgzh5qlEWn0u
         E/VYG73lngW3zF0JAfN4Hil37XLMubSHBWsEpkK+CylKF+GARSxYuQVtlWeR6QPdGjfP
         mjFQ==
X-Forwarded-Encrypted: i=1; AL+hErFCcG2nZYpITpOEzehomjD+BQKaPi7lBEsjm06aVvvAIOOD8iO4ruyv+zZWbWs+GQidN+5zNxgmb7gWt10=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkSK9BiErPhuEYsfGlnQ9jzhji9H8z/fSl8TE0XRloX4XLRBX6
	2OVLA3yijUfSpymWv56OMZAkyaHVUfweP5F5D35AWwW3Pq/pWmIo9yZ5rN8BcLpJH2e/0E1FSlU
	4GXX1GcIWDlI+KVnjMHtxPRRhIG5DrwuloO72cfmJ12gwu5pCV7Bx+rcUHTWdisiwobc=
X-Gm-Gg: AZFdTZeec191yC+Jn1Ubjx90KlQCtyL95a1ClzuI/YZJH1lBvhUF4g1VIP+iF1+KPlT
	TBKathZYwgfv0qu/AWHgogZopThoN+v2khJ8qBbMr/cTyAU79H9FjnufB35o4Dk/cJ0oO8apdbJ
	UtHC7dL2MtcF+2q8yXSpVamDDyXutwW07Kv46Dy5qwUQbKYRsIJjqOHmygrQjHlYxRJj7GlyUmv
	6eZTKq/qP5MDRvHgtA2a3uyns3xrRvJ8W6pMi/Lipy/V9Y0DZc12vDHGSi+OMUligcowm6MQNy/
	hz7jjKLLb7WIW+Pr/fCwxJza1DTztLJ63gRGqwCHILWnCX2Bq+/+3sqs19OnJPEIjad7PdtOJMF
	dUeTeSmsHaAHuMEOyx7hNDCoXTaLpHLR9XCrUUjEhSIjGh0N5WT8eHmF2tBBeHCKT4xQ/SPq+PU
	xOB3r8q54iJBjn7PHhx28hoZReF3BJTrBY3mTGNasTyfBgFcji9/bvv/SKWgrYu7Z01n3sZYI9
X-Received: by 2002:a05:620a:28d4:b0:953:7f8f:94c6 with SMTP id af79cd13be357-955a15b8af8mr1604985a.13.1797860980146;
        Mon, 21 Dec 2026 05:49:40 -0800 (PST)
X-Received: by 2002:a05:620a:28d4:b0:953:7f8f:94c6 with SMTP id af79cd13be357-955a15b8af8mr1596885a.13.1797860979609;
        Mon, 21 Dec 2026 05:49:39 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9e5cfcsm1507163e87.45.2026.12.21.05.49.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:49:35 -0800 (PST)
Date: Mon, 21 Dec 2026 15:49:34 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Xilin Wu <sophon@radxa.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/6] drm/msm/dpu: rework layer mixer allocation and
 mode limits
Message-ID: <m72q4tni424tkaxn53jqlhoq4kjgb5pwfpn575pkgpsm5v3kek@xvbktg2xca22>
References: <20261008-lm_fixes_final-v4-0-fa986071c3c1@oss.qualcomm.com>
 <396781e8-8115-4524-87a8-ec989330ce4f@oss.qualcomm.com>
 <a768dfee-fcd9-4c67-892b-19c4f73817ad@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <a768dfee-fcd9-4c67-892b-19c4f73817ad@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX0RaukjAxjWnB
 O5+C2xAKP3zi7NsDn52nbSw3FOBZrBvqBKBtT841Obx7V/J2rLOVEPdMs8KhXshf4Hi/Y3nrsUj
 olVge90vJ/uv/YaBcAsCLtgMEMU6dGo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX+Qsd8yS6tWPe
 Fc/kpcRAjBKm1DvHaOax+8OjGxf1cpga1mzY/q8O7p9vRvGNbOFgXAG54vU+EPvmereuroZN6Rd
 U7fyIKY1ah0nySASx2zExvyJQoyeehAd2FddkH8mCSvqa8q9WRinvJZ7cHA4YwJQGvjMBSF4SKL
 Al+VgPVHtkhu/L4BMgb5pOUcrwT/BxvEa2SzX3TIGg8iPLUu4ZTi9+WuigoHugbFSUaFCqRKU4O
 jjFdO8oQROYfcg2C3geVCRJW6LfxDWCOuOkmuZuARcoAk4deXUMHHTvB4LU75vvi7ZSCWs6t79d
 Pdjh1UJ0Uat8JJPcCIHSXf66U6rimkW/OT0qySaEQ5CUzrz60p7AU0QztoZgEcuT+p81tw3LYDw
 sTqyDvMDs1zPOU2dK0+fJKpROB/xL0Hx9xWZN009c8lu/04zn9WpfJwb3iAkbiF8OB7lF+zP6JT
 04yKwd/8EioWYd0cqEw==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b292e74 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=NcXz-rt_BGNGW2XZFg0A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: VQQ8uYOQWkmqRzrEIqd1jEAmWomCafyo
X-Proofpoint-ORIG-GUID: VQQ8uYOQWkmqRzrEIqd1jEAmWomCafyo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210032

On Mon, Dec 21, 2026 at 05:35:33PM +0530, Jayant Shekhar wrote:
> 
> On 11-10-2026 01:22, Mahadevan P wrote:
> > On 10/8/2026 10:53 PM, Mahadevan P wrote:
> > 
> > > Currently, the DPU driver bases LM reservation off of the maximum
> > > supported width for the layer mixer and an arbitrary MAX_HDISPLAY_SPLIT.
> > > However, these limits are not hardware limits meaning that a single LM
> > > can support higher resolutions.
> > > 
> > > Switch to basing LM reservation off of PINGPONG and DSC encoder hardware
> > > limits.
> > > 
> > > This revision also adds clock-based mixer selection and a source-pipe
> > > width guard for mixers without source split.
> > Hi Dmitry,
> > 
> > I missed the ongoing quad-pipe changes (https://lore.kernel.org/all/20261003-dpu-quad-pipe-fixed-v1-0-6a6a00917b71@oss.qualcomm.com/#t)
> > when preparing this v4.
> > I’ll rework my changes on top of your series, check the topology
> > interactions, and resend an updated version.
> > 
> > Thanks, Mahadevan
> > > 
> 
> Hi Mahadevan, Dmitry,
> 
> I think the LM refactor series should go in first, since it removes
> max_mixer_width.
>  The quad-pipe series currently uses max_mixer_width to calculate num_mixers
> and num_dsc. That logic should be updated on top of the LM refactor series,
> with the topology interactions checked.

I'm fine either way, but for this series I haven't seen an explanation,
why v3 caused a regression for Xilin Wu and if it's fixed in this
iteration.

> 
> Thanks, Jayant
> 
> 
> > > Assisted-by: LLM
> > > Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> > > ---
> > > Changes in v4:
> > > - Rebased on msm-next, resolving conflicts.
> > > - Added clock-based mixer selection and reused the helper in mode
> > >    validation.
> > > - Added a source-pipe width guard for mixers without source split.
> > > - Extended the catalog cleanup to newer platforms.
> > > - Link to v3: https://lore.kernel.org/r/20260112-max-mixer-width-v3-0-f98063ea21f5@oss.qualcomm.com
> > > 
> > > Changes in v3:
> > > - Rebased on msm-next, fixing conflicts
> > > - Updated commit messages to describe the actual issue.
> > > - Link to v2: https://lore.kernel.org/r/20260103-max-mixer-width-v2-0-ef5d3d246709@oss.qualcomm.com
> > > 
> > > Changes in v2:
> > > - Dropped PP and DSC encoder width drop the catalog, they are now
> > >    determined in the code by using the DPU programming
> > > - Corrected DSC encoder width for DPUs < 8.x (2048 vs 2560)
> > > - Link to v1: https://lore.kernel.org/r/20250514-max-mixer-width-v1-0-c8ba0d9bb858@oss.qualcomm.com
> > > 
> > > ---
> > > Jessica Zhang (3):
> > >        drm/msm/dpu: check mode against PINGPONG or DSC max width
> > >        drm/msm/dpu: filter writeback modes using writeback maxlinewidth
> > >        drm/msm/dpu: remove max_mixer_width from catalog
> > > 
> > > Mahadevan P (3):
> > >        drm/msm/dpu: split modes a single layer mixer cannot clock
> > >        drm/msm/dpu: do not assume a merged datapath when validating
> > > mode clock
> > >        drm/msm/dpu: limit the mode width to a pipe if the LM has no
> > > source split
> > > 
> > >   .../drm/msm/disp/dpu1/catalog/dpu_10_0_sm8650.h    |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_10_2_milos.h |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_12_0_sm8750.h    |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_12_2_glymur.h    |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_13_0_kaanapali.h |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_1_14_msm8937.h   |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_1_15_msm8917.h   |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_1_16_msm8953.h   |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_1_7_msm8996.h    |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_3_0_msm8998.h    |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_3_2_sdm660.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_3_3_sdm630.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_4_0_sdm845.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_0_sm8150.h |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_5_1_sc8180x.h    |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_2_sm7150.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_3_sm6150.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_5_4_sm6125.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_0_sm8250.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_2_sc7180.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_3_sm6115.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_4_sm6350.h |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_6_5_qcm2290.h    |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_6_9_sm6375.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_7_0_sm8350.h |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_7_2_sc7280.h |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_8_0_sc8280xp.h   |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_8_1_sm8450.h |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_8_4_sa8775p.h    |  1 -
> > >   .../gpu/drm/msm/disp/dpu1/catalog/dpu_9_0_sm8550.h |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_9_1_sar2130p.h   |  1 -
> > >   .../drm/msm/disp/dpu1/catalog/dpu_9_2_x1e80100.h   |  1 -
> > >   drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c           | 82
> > > +++++++++++++++++++---
> > >   drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |  9 ++-
> > >   drivers/gpu/drm/msm/disp/dpu1/dpu_writeback.c      |  9 +--
> > >   36 files changed, 79 insertions(+), 54 deletions(-)
> > > ---
> > > base-commit: aac26bee2287c88af5be5a5ff96d783b19a28790
> > > change-id: 20261008-lm_fixes_final-9b9a8d0d9835
> > > 
> > > Best regards,

-- 
With best wishes
Dmitry
