Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556008;
	b=MhP97U99y5YwzCHl1pGT205nEFw9zDXPz3NSqekP65haRkAt/3Ra6uJO0SkD7V36FL0J
	 mXaOjJDqCoBtctQwNLWmiR1UGwtGAhQ6VooES8K54l7UxXVoWFGrz394OyIKZxdR1q0+M
	 ZLSYETir7sXjDHgR/RGONJud5bg7XWn0XfmXvrVU7Mmbdr55atgYfPcM3jl1ZuV7FDskE
	 aVFN33/ciMbfhb3Y9Ubn5MfIMDSxNhJdy2TkmgiJuhBge572dQWaSrN76sMoVzpXGQs2t
	 GO4fva2k7YvEyccKDBFeI1Y0wHDhK0Z8ovt8+4PdHzlJwW2NHTiZGiPl7rq0m6iCvVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556008;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j3ni14EphtIH8RqD6SKvNxnIUkVv4I2TrJYMBryAUGA=;
	b=m48XQOAWbOFDQIelu6uNxTA5zrWjVl0r+4lqZZQ4wx3mKagNQIvyXyJjfp4lT+NDh/mH
	 RwIs59LkIAaqM28m5cR7XlAunRJ79bIZBe4s3ijEnV0YqHd/l6kxs0DmT/UkJHtau3MJS
	 mRyU5aSWWRVEF7h/cOJix53DXlTxfGEgIAgrtXAha+Csi+39Prgo52ZVJmyJJ5qoiQP5c
	 U+ufSpTUWbpbcO1A/NuVdyJqPISZ/ApgnandmgNdPNTIKXfHpbUH7ThkzdTd4jtmscOS6
	 1xXeIProlb5Luuqfn1J6MKNtrpp3Svlta+ynSOTedWyPQH/3YFrQc17VCOFMrZ1OyNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IREGWpP3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fAKhRzxh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E2CB606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 11:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E2CB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IREGWpP3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fAKhRzxh
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6AL2fq2657877
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 11:20:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=j3ni14EphtIH8RqD6SKvNxnI
	UkVv4I2TrJYMBryAUGA=; b=IREGWpP30FAAa9g6TqUWbvm+IT7tKHVY22ZN23UA
	KukuC6YDCHdur2Zv/TpGW0jf1lDCBC67g8lx2JDZWrJ9X8Z+UCY3FwUu0l+zGqFW
	uqE3cqjTKFZylscyDl8aiVyUpmIkmkvqAUUSddEwkSRfTlV5q2VwswZzySBDzrZK
	NMd/3E6UASFIrqTx1+aJhbLZrIkzulxXsCjuiZwMCZ5N1tMYlV6aXQM45Mb92c3O
	QAkvKgpz09Fc8O9gafNtq5q6QYCywpg/NIVVq+CNi5Z25HS8ERJqXXl0zF7q70Su
	brOvZvKZJ5u8K714TnUIeDx9JwEaWIg1xe1sUFUNi94gcQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshkbvm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:20:06 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2005ce21so433552385a.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 03:20:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796556005; x=1797160805; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j3ni14EphtIH8RqD6SKvNxnIUkVv4I2TrJYMBryAUGA=;
        b=fAKhRzxhHckcO5m7IUxRBsRJ8qmERxOziwfbfAQxncIOUaQ6e+Vg/rMXjgUcZcCJAX
         rqqejMbKokFbO2g9q+bBRrN08++0mOEuxLBc1R3BZCX5DR50sLHJYNenucB/ZxX0Uw6P
         wRCrDGtd/KI6Vu8i8L4JpWKmKmd5R9b3YtjztVW1CviSr33l6/RzkqaY09k0QfAAs2dk
         iMDyEXS99rtxPW3qD56vWt4fnId0hZgFg3pgciaY+BSUd+LlUpBxmTlhY5C4j2+uzYln
         stW2qTJuBX4uiuC8/RUzcjMELkJpRcg2ufTPRXWqhceI+j8IS+IiPmkqSqQGo61LSs3b
         J1Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556005; x=1797160805;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j3ni14EphtIH8RqD6SKvNxnIUkVv4I2TrJYMBryAUGA=;
        b=zb9F3VtgjDst0Pe6XW/BqHAXT8KoBCndiGfQWh/qEp/94UYcpxPhuL/tLeU8plMUZt
         r08o/0se25QtEO8QQIWdIzHnGxqOWZKi7DRwOgJEe//wCkVEvQbAD/UnyvebGDP0stCL
         zJPLyC3z80hMOCEM2QlH1Ykd4X0W+QRBqVGbqV6o44NHG1pEvi07gMUc62cXOfrSGn7S
         GKTU6tcLR0zA1tB5R7+ChAjlfAKSY4P1kvNHuPj/McJNXJf08L66trrVbV9cpRqXqhJF
         QU9fIOOU2RPT4CVVnH5I4qfNmGFyhhcL8Y1HDRXbzdC98u4F8FK7Xkb55HN4f0n+YK0C
         8bnA==
X-Forwarded-Encrypted: i=1; AL+hErGNK7CHcG9XDR15RJGfYUTIDp9sOhezYnmS0OclAhAmDefhMP8WEhIP+6xLA5Z1RE+TDySVaY2q/oX3avc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+0LtX+i6kHZcj5CENOD9mPH4em5H2Ftp/e6L1zxlmg9y5ZdJT
	B4ozSn57SpmYt+kFaQ6iay6tniIR4lMypuS6+xiXooiBldH+zF51ohkBq6w3UABKHdBmnLno+pR
	CUTiiaoeaQSKVtdCNafaHJ7v4k46B0wC5vpIVFFHQa/e7YlLBSgoE7BKaQS/kuLgdYow=
X-Gm-Gg: AZFdTZeK6pmdGCMTFaGXHcyGMaLBM+nihUCvDtMjViqiwKXnJyCEHyH/Ij+5nB096BG
	BjjvpuQFWc7YtDl8XElF7W+/xJP4dIdTl4k7z4g9nsdJY+GDePstcxVJI17z0LZTuXmXzHsiH6F
	7qZDYL168vDFP3c5L6Riz5ddJAPEgkFm/bx0HnMgovWulxLMXVWNlufzfHTSvAwhe4nN3kKz73p
	8tHYONyEvDHB0evUwqiqerb/KP9KAXS7AJa7R+jnOMCWXv2byv33ParQgPqT/qhec23CVD6tefm
	QOCfQOXvbFf+5htplT8NWZ2nPxr3mbsg1wHNtNmky2CBIyYjwZK2eONcnrdkqh5PdtOIRivPUwu
	3gWg3if/wnI/Bsq265N9NUj4yuEupJMZ7+vWH/IDyP8hm+o3aOCErlngRpqkZIc6Y7zMOhepkZN
	kyzEnCqk8+gh9FG/yFREDxc8ghiqJL7o29nRxLVFKy08cW9APcdiROO0zSxk75
X-Received: by 2002:a05:620a:46aa:b0:93c:7f48:8f46 with SMTP id af79cd13be357-94a82692fd3mr1107524885a.4.1796556005411;
        Sun, 06 Dec 2026 03:20:05 -0800 (PST)
X-Received: by 2002:a05:620a:46aa:b0:93c:7f48:8f46 with SMTP id af79cd13be357-94a82692fd3mr1107521785a.4.1796556004949;
        Sun, 06 Dec 2026 03:20:04 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037de54bsm26455361fa.31.2026.12.06.03.20.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:20:02 -0800 (PST)
Date: Sun, 6 Dec 2026 13:20:00 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: "Beat M. Liechti" <beat@softbase.tech>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Federico Amedeo Izzo <federico@izzo.pro>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] drm/msm/dpu: don't reassign resources on color
 management changes
Message-ID: <tpfngokuaxjf7ivmjjlempirti3huclhhhscennuz4j3nqz6ji@3ovpkvfujlu2>
References: <20261101095754.33840-1-beat@softbase.tech>
 <20261101122943.8155-1-beat@softbase.tech>
 <20261101122943.8155-2-beat@softbase.tech>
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
In-Reply-To: <20261101122943.8155-2-beat@softbase.tech>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX840ZisyzReU3
 GO7OKrOUm6ItbHU6TKw/lNEcL++T+Kbb5Hr9fGImqK5bbkbOfOrPQxTpiTWpAeQO7pISDR0pHck
 l5pcM3OewfNIIn6uYHtDQzW/WPNglyQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX/pr2TbGGjMLB
 ySeQRmq/rCdtTWPp6PKckh8EUJhOoKD4UBsYqX9uT12da6E3/RzESTMxmOX4OgUn4EM1ZxHsfCP
 ofcGfav2fFFySwvaeszrYKwPCallXMgF43JuJgP2Bz3b0lAeBHPKd+TQO2IWAOBglxhrqIKoHa8
 e4u0EDKhO41gZWOImnvqvBxj1JTrBfW28LQKa6Ri2DGaEVpha4KRGRUdN2Ej82bjxZhI1Mu7vkZ
 AucVKpdlQxxL76YF40rZ7MoRclO+AlUZ+I8cttqjMi4PItmhaVttdwNeAe+L6mV/o0jezvvYSx3
 e5PzOTlR+HDbRFT+FtukuWBVK8OOss9V10icsVZZA6Uty78QvQ7OOo9/qB+45khbCn9Slt32sAA
 H+IXS2o01GBzxun6fMEauhZTt4UJMYkgu/uGxs8hmZ1Mzy6qoBzrTVW97Gvuc3xvM1lwaAusVQZ
 j1OH+skY6Dnmxrtzb3w==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b1544e6 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=e5mUnYsNAAAA:8 a=jVVUZ_fNmEkmwnTE8U4A:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: fz7APAJ6gZX_Nf7ikbEhTMp9bV0amW7c
X-Proofpoint-GUID: fz7APAJ6gZX_Nf7ikbEhTMp9bV0amW7c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060035

On Sun, Nov 01, 2026 at 01:26:57PM +0100, Beat M. Liechti wrote:
> Since commit 39a750ff5fc9 ("drm/msm/dpu: Add DSPP GC driver to provide
> GAMMA_LUT DRM property"), dpu_crtc_atomic_check() releases and reserves
> the hardware blocks of a CRTC whenever color_mgmt_changed is set, not
> only on a modeset. A commit that merely replaces the GAMMA_LUT or CTM
> blob of an active CRTC can therefore move that CRTC to a different
> CTL/LM pair without disabling and re-enabling the pipeline, and the
> hardware keeps scanning out through blocks the driver no longer
> considers in use.
> 
> This is easy to hit with GNOME/mutter on a laptop driving an external
> display: closing the lid disables the eDP CRTC, and in the same atomic
> commit mutter sets new color blobs on the still active HDMI CRTC. With
> drm.debug enabled, dpu_rm_reserve() moves the HDMI CRTC from CTL_1 to
> the just released CTL_0 while its encoder is neither disabled nor
> re-enabled. A few seconds later the display SMMU reports context faults
> at the refresh rate and the external screen fills with garbage. Opening
> the lid again leads to a stream of "vblank timeout" and "frame done
> timeout" errors and the machine has to be power cycled.
> 
> Color management affects the topology in only one way: DSPP blocks are
> requested when either CTM or GAMMA_LUT is set. Handle that case in
> dpu_crtc_check_mode_changed() by requiring a full modeset when the
> presence of CTM/GAMMA_LUT changes, and stop reallocating resources on a
> bare color_mgmt_changed. Don't set allow_modeset here: if userspace
> did not allow a modeset, the atomic core rejects the commit instead of
> the CRTC being silently moved to other blocks.
> 
> Fixes: 39a750ff5fc9 ("drm/msm/dpu: Add DSPP GC driver to provide GAMMA_LUT DRM property")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Signed-off-by: Beat M. Liechti <beat@softbase.tech>
> ---
> 
> Notes:
>     Changes in v2:

Please don't send new iterations as a response to the previous one.

>     - Don't set allow_modeset on behalf of userspace; only set mode_changed
>       and let drm_atomic_check_only() reject commits that did not allow a
>       modeset (Dmitry)
>     - New patch 2/2 removes the CTM-only allow_modeset hack from
>       msm_atomic_check(), which is redundant with this check (Sashiko review)
>     - Link to v1: https://lore.kernel.org/r/20261101095754.33840-1-beat@softbase.tech
>     
>     Testing: ThinkPad T14s Gen 6 (X1E78100), GNOME 50 / mutter on Wayland,
>     LG 4K60 monitor on the HDMI port (DP to HDMI bridge), logind set to not
>     suspend on lid close while on external power. Without this patch every
>     lid close reproduces the corruption and hang described above. With it,
>     closing and opening the lid produces no SMMU faults, vblank timeouts or
>     frame done timeouts, and both displays keep working.
>     
>     v2 was retested on the same kernel with both patches applied: lid
>     close/open, Night Light toggled repeatedly with the lid open and closed,
>     and a color profile change. No SMMU faults or timeouts, no visual
>     problems, and with drm.debug=0x16 no commit was rejected for requiring
>     a modeset, so mutter is not affected by the stricter check.
>     
>     On msm-next the patch has only been compile tested (W=1, no new
>     warnings), not run.
>     
>     The RFC "drm/msm/dpu: Force modeset if new CTLs have been reserved"
>     (https://lists.freedesktop.org/archives/freedreno/2025-March/036824.html)
>     addresses reassignment without a modeset in general. This patch only
>     removes the color management trigger.
>     
>     The root cause analysis of the drm.debug trace, the fix and the
>     changelog were developed with an AI coding assistant (Claude by
>     Anthropic). I reviewed the change and tested it on the hardware above.
> 
>  drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 25 +++++++++++++++++++++---
>  1 file changed, 22 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> index 42d0a529b..cfcc3556a 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> @@ -1516,6 +1516,19 @@ int dpu_crtc_check_mode_changed(struct drm_crtc_state *old_crtc_state,
>  	    (!clone_mode_requested && clone_mode_enabled))
>  		new_crtc_state->mode_changed = true;
>  
> +	/*
> +	 * DSPP blocks are reserved only when CTM or GAMMA_LUT is set (see
> +	 * dpu_crtc_get_topology()), so enabling or disabling color management
> +	 * changes the hardware topology. Changing resources on an active CRTC
> +	 * requires a full modeset; otherwise the CTL/LM blocks get swapped
> +	 * underneath a running pipeline. If userspace did not allow a modeset,
> +	 * drm_atomic_check_only() rejects the commit.
> +	 */

Drop over-verbose comments. Ask your LLM to remove comments if they are
better suitable for the commit message.

> +	if (new_crtc_state->enable &&
> +	    (!!(old_crtc_state->ctm || old_crtc_state->gamma_lut) !=
> +	     !!(new_crtc_state->ctm || new_crtc_state->gamma_lut)))

Disabling CTM / gamma should not require a modeset (it's fine to
continue using DSPP-enabled LM even if it's not necessary). Only enabling any of
them requires a DSPP.

> +		new_crtc_state->mode_changed = true;
> +
>  	return 0;
>  }
>  
> @@ -1534,9 +1547,15 @@ static int dpu_crtc_atomic_check(struct drm_crtc *crtc,
>  
>  	bool needs_dirtyfb = dpu_crtc_needs_dirtyfb(crtc_state);
>  
> -	/* don't reallocate resources if only ACTIVE has beeen changed */
> -	if (crtc_state->mode_changed || crtc_state->connectors_changed ||
> -	    crtc_state->color_mgmt_changed) {
> +	/*
> +	 * Don't reallocate resources if only ACTIVE or color management
> +	 * values have changed. A change in DSPP requirements is turned into a
> +	 * modeset by dpu_crtc_check_mode_changed(). Reallocating on a plain
> +	 * color_mgmt_changed would move an active CRTC to different CTL/LM
> +	 * blocks without a modeset, leaving the hardware scanning out through
> +	 * stale CTL/LM state (SMMU faults, corrupted output, vblank timeouts).
> +	 */

The same.

> +	if (crtc_state->mode_changed || crtc_state->connectors_changed) {
>  		rc = dpu_crtc_assign_resources(crtc, crtc_state);
>  		if (rc < 0)
>  			return rc;
> -- 
> 2.53.0
> 

-- 
With best wishes
Dmitry
