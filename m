Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304833;
	b=rrVlIiAHfLhdGVAu75zeeP82LhFMkbXaL94oUBXymzObwISCl1naMy/jwrTyDFooXDUp
	 +j05FTE5kGXV7NyAF/eERHlyidI4cPLg/yVxfnkeb7VZwb4rZyQyUpORHGShcriANl7nW
	 I/zwhISzqfHaWqTu4rZ06Jy5gxxjsnZp/zk/RmL5reNWMLL6j5fSIFP83MDQotlzs03NP
	 DUjo+IKZVNDmb91xxTTWn+lfdxzaTmRDtnyRMOuIWbNEZP6k8vYSUl40OSgqMkOkW5bSg
	 QUntxogirGYNV96w+K6UYAQDna4jJtr0wX4Ul9fJjp2agwquSiE3FPO6XDCQMWtmUaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304833;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZQs8jjFnemwzSQvjhqIy2+LuGsfHz2B5yhm0VkZ0dbI=;
	b=iCScJVxbX9IVtB2nEYF6c+7i+5gMYu1wxZkiouKyXTYolLtmRDDL10p68mrIHY6Y8C+w
	 zKQl412BZEFQk+8lZAXz5pULhx9NFV9jXRPzIh+gZw1LBSTl5uZjuQ/CVMS7YaU7n5U0D
	 8SzqvItoPympadRnQlzX12ODSd/x7jOCdpLIaMmmxxdbfAmjx92ArAFo3HNd/CD2ZwlSg
	 1DVqujZYmlY+duEGoVUp2osE46oWqGWKLSAxTfY+Z1ARXiXaocRenTKwECQpBnOFvSISO
	 4eC4bdQ8v5kUIof+1MQeh9tnGhwM4RhQDx2zdDdmlJQK3Gta5gEylUgJBY91fdmzzJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Doxn0p9a;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AqQrIIru;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F8A606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64F8A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Doxn0p9a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AqQrIIru
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGCfj3730064
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 13:33:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZQs8jjFnemwzSQvjhqIy2+LuGsfHz2B5yhm0VkZ0dbI=; b=Doxn0p9acxH8JIaZ
	y4RIZpVelmwb1dLVS1F7F4SAxGLhP50omKnvq+1uk5W5/1K9Xsjn5aDb6w2PRJpA
	K2jycKvptkULiv9vNm/yCnNow5Z9usEv1H+KSgn5CO8SDUER5PxGX303NfZeQW5K
	PfkxhB0lpZVGa8KLeGMxTDbdgj8hNK44eIt4g/mK3IbXnGZ5CzAZe2mJl+V7MPNu
	RJ8MZeixPGles7jTft3O4N6L3RQ8pbOutAs4PyCcaKJDZk7EiZ8UYWwbGKwJV0vS
	e5cZTZlicjOlzszKOj7gefgoE0SvRhiRQkmcgMUBTHQbh450Dd833DxttHIdTJYE
	/ica+Q==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y7a2ty-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:33:51 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d2b1f60da7so632572137.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304830; x=1796909630; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZQs8jjFnemwzSQvjhqIy2+LuGsfHz2B5yhm0VkZ0dbI=;
        b=AqQrIIruPXsSk9y9hqUTM/uedW08TNwOLLxm4e2Tlj3Pw2W968pk3mubqvqnT0z8CR
         fa18z+4sqFnazgVqla3FtwHrO1SkMSH2bNB47a8fZ2coscrykorubNdTGLSwBi7mU3cV
         nDxsSl6ZVAP1SgvHNuFmOXqmZkBwT6DLUlHYku+sut1PIe55MktEvxf3QOjWrHIPQlE1
         09tjljedA7mf6IkC7RtGt1o5+jwe5Aejyh5ojZlfGvmSoQrvwvxJrQqKbghiTJ6NVBxD
         zw3qM+NrSU6aY10za2OYOYSNgn2SAX/xNvrOq8vcUuuMPnkrIrsRS6GQFPIVg28eZorn
         FmIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304830; x=1796909630;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZQs8jjFnemwzSQvjhqIy2+LuGsfHz2B5yhm0VkZ0dbI=;
        b=LyUqvIeOpLqRhtqNmx2mqMpVqoUlP+rGdyoD85Vw8DALRaaq9GJ6+hbppW2BjkVzNL
         BVsNv5yaj9cesworhOk6vJDS9/SVIp0g3Y+HyzZ6LEAg3oUqzCsKi8uuI017BGS74mrt
         dr3+a8HmuxCNiRhPwA1M7b5DN+aXXF66/DnwLeT9zYpp7ZEA4lUvpguNWt/XkCoomOrp
         m6By9TeCFu46kbhgccDeJLRw6jPRxOuHNXo6Z+M0EAui85yPOhJnMj1mo6Vzs6l+L1wQ
         R8jbtk+D3VO/GlVYV8IJMIvy/0HTb9JF2r100uHQ/p4yqxXc2ADc7S02/uD7lZMxWdSl
         ikow==
X-Forwarded-Encrypted: i=1; AL+hErFlr2gp4l3L2xtDtL35S7qcUwXrO7GDarn6gspr8dpmo0mcHN4ei4oGgnsZYkZpkAy00JW+jQVm2Yb1uts=@vger.kernel.org
X-Gm-Message-State: APuU4Z/H2r0pbPpc01lPFiFkKixrTD7Dn3XiMRDA9jkyaybpUuuK8S2a
	cajBoDg0e1FSKTaMOJlBL6NOa0duot1Mj2Uw+0tyAnH5ZmHidFqEw0zYxs4BdQdoJNA5iAJkY+f
	/lOcapTq2uhICDAbzSTwWn9LFqpYmR74EPPhrvxO6NvuiwvxJ+ybTYLO0KakacFaMO1pKnirbqv
	8=
X-Gm-Gg: AZFdTZdiK0/uOS+qJ+iX7W34M642VvndnMlX3kk1DMq2zqE75DwV9knf61f2SBBWQG+
	dzWbtM+I/ww2mkhIVmWeUy52EQr59fxXiLRtZMeZleSR8s4H8Lo2gD8h2IEolabcjLxy0EF/EP3
	CnUacSJ1hus44W0cDBYqCyugeWnktZUfl4x0fivlhJ5Kchuup2nDeSeo1ONMOFe+t/vgU5jzkEs
	U8wpXGzg/hP5Lf5ZMir8cVvo8GOnMid8SzDqIq9waxxT3zTmt98o0R4nzH7pfCKhCpNfpyY+iXK
	buPmaJMOHcHxL0deTZ/6IHJoMgVcRXJPPrF4dixxwG2kK1sGyWCgsrbPhrm8M8oBUHvKlBV4y5F
	9LP6n1F8ODX9AIrvX70aerjOSXwE6S6cwtIwNY1zg0goPUhhvaXxbo5jUlYGvGJFYH85Q0Q==
X-Received: by 2002:a05:6102:30d3:10b0:7cc:174b:f7ca with SMTP id ada2fe7eead31-7dad8af9edcmr978782137.0.1796304830298;
        Thu, 03 Dec 2026 05:33:50 -0800 (PST)
X-Received: by 2002:a05:6102:30d3:10b0:7cc:174b:f7ca with SMTP id ada2fe7eead31-7dad8af9edcmr978766137.0.1796304829809;
        Thu, 03 Dec 2026 05:33:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e77d8sm16924823a12.14.2026.12.03.05.33.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:33:48 -0800 (PST)
Message-ID: <1fac09a5-6f30-480a-a988-930202ad5d17@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:33:44 +0100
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
Subject: Re: [PATCH] drm/msm/dp: don't fall back to a link that can't carry
 the eDP mode
To: Jesse Casco <jesse.casco@gmail.com>, robin.clark@oss.qualcomm.com,
        lumag@kernel.org
Cc: abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
        marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261115000021.78869-1-jesse.casco@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261115000021.78869-1-jesse.casco@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX1FJqHBmWtFLm
 B1zfojCZdXkrZ36fu8N6O4DKs9PU0a+QtyKHOMmoZ39Vk3ScYnRx4f9cypILJ3CwZQ12yBs5+fC
 ZYQJI3U5R9ZWXluo0a/VDAKBOwRP6HKPVqTbZuvnH//S9d1jQ8jvuyGCfjHRYNOsHj1EA2mDte3
 NEQAoyTCadLof0lFlP8GTlMIbvuD2MOIHL4HG3SyuvPZdmqnzRMDfN6+3HtGhH3F/bfvlboF2iv
 NXlOpvJuckzi2VoUxQHnhUwqutcQ1/BGzwwp3i2+SAuzqz17txICHC7KLQmZ9yVZo/uNbNhD7cN
 wqYnCE9QHD9YoC7IBOcoen0Q11yoQBUL0Osq77Z7aHc2Pc91cP8d7vtd5g0T4AZef8oxbVCfw5h
 AjFTLLFBcdK5mcOhMrdXU0diy/K+Ml5ind2xOZNnmdAQNWrAzHsF8nX4biRRd6zMRQH6Mq/EZM/
 2gHjsHjiev281EIbMuw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX2dZEYBTGNumk
 MWMJ4HWU5giJuNDftlCfpgIfUkbBI2LeRbgIz/3Pm9f/6HCcMWFEm1/Zaacb74xQB4bnT9dZRBk
 Id9Pnk5CZCffxak+2aYbkpaofutp7P4=
X-Proofpoint-ORIG-GUID: Aka3lw32BdOoMk2BSF1iR5l0ftKjMKxE
X-Proofpoint-GUID: Aka3lw32BdOoMk2BSF1iR5l0ftKjMKxE
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b116fbf cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=ZTPtOyypCOfCQTq_:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=Ba4LWRsRVM7Mwsa_cCMA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030053

On 11/15/26 1:00 AM, Jesse Casco wrote:
> When channel equalisation fails after clock recovery succeeded,
> msm_dp_ctrl_on_link() halves the lane count and trains again. Nothing
> checks that the reduced link can still carry the current mode.
> 
> On the ASUS Zenbook A16, channel equalisation at 4 lanes x HBR2 fails
> on some DPMS wakes. The 2-lane retry trains but can't carry the mode
> (17.03 Gbps needed, 8.64 Gbps available), so the panel stays dark
> while userspace sees the output as on.
> 
> For eDP, check the reduced link against the mode with the same
> bandwidth check as msm_dp_display_mode_valid(), and retry at the
> previous parameters when it falls short. External DisplayPort keeps
> the existing fallback.
> 
> Tested with 100 DPMS off/on cycles before and after: channel
> equalisation failed on 6-7% of wakes either way. Without this patch
> each failure left the panel dark; with it, each one recovered on the
> first retry at 4 lanes.
> 
> Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
> ---
>  drivers/gpu/drm/msm/dp/dp_ctrl.c | 26 ++++++++++++++++++++++++++
>  1 file changed, 26 insertions(+)
> 
> diff --git a/drivers/gpu/drm/msm/dp/dp_ctrl.c b/drivers/gpu/drm/msm/dp/dp_ctrl.c
> index abd3dcd..261645c 100644
> --- a/drivers/gpu/drm/msm/dp/dp_ctrl.c
> +++ b/drivers/gpu/drm/msm/dp/dp_ctrl.c
> @@ -1587,6 +1587,16 @@ static int msm_dp_ctrl_link_rate_down_shift(struct msm_dp_ctrl_private *ctrl)
>  	return ret;
>  }
>  
> +static bool msm_dp_ctrl_link_fits_mode(struct msm_dp_ctrl_private *ctrl,
> +				       struct msm_dp_panel *panel,
> +				       unsigned long pixel_rate)
> +{
> +	const struct msm_dp_link_info *params = &ctrl->link->link_params;
> +
> +	return (u64)pixel_rate * panel->msm_dp_mode.bpp <=
> +	       (u64)params->num_lanes * params->rate * 8;

I take it the 8 here is a BITS_PER_BYTE?


> +}
> +
>  static int msm_dp_ctrl_link_lane_down_shift(struct msm_dp_ctrl_private *ctrl,
>  					    struct msm_dp_panel *panel)
>  {
> @@ -2383,6 +2393,9 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
>  	struct msm_dp_ctrl_private *ctrl;
>  	u32 rate;
>  	int link_train_max_retries = 5;
> +	bool is_edp = panel->connector &&
> +		      panel->connector->connector_type == DRM_MODE_CONNECTOR_eDP;
> +	struct msm_dp_link_info prev_params;
>  	u32 const phy_cts_pixel_clk_khz = 148500;
>  	u8 link_status[DP_LINK_STATUS_SIZE];
>  	unsigned int training_step;
> @@ -2420,6 +2433,7 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
>  		return rc;
>  
>  	while (--link_train_max_retries) {
> +		prev_params = ctrl->link->link_params;
>  		training_step = DP_TRAINING_NONE;
>  		rc = msm_dp_ctrl_setup_main_link(ctrl, panel, &training_step);
>  		if (rc == 0) {
> @@ -2472,6 +2486,18 @@ int msm_dp_ctrl_on_link(struct msm_dp_ctrl *msm_dp_ctrl,
>  			msm_dp_ctrl_clear_training_pattern(ctrl, panel, DP_PHY_DPRX);
>  		}
>  
> +		/*
> +		 * An eDP panel has one fixed mode.

I'm not sure this is precisely right.. Dmitry?

Konrad
