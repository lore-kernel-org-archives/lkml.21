Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796121490;
	b=ZMhavVPxSpRgJFLQtDcxOejGax0cnbDOHT32wOzJSYcyUYcf0jGLTA7mS3I4IT7HBqHv
	 cLiKCiL0FQA2KZMC7aPmvJg+OJQs8o+X09IJO0UZnzuRhvcV0nSkMBFisozkLmtyYIli5
	 pHa+xv1sIbXZULPqmOSxNaBnLTKvIexuzAc6UKM/Pw5uHyqYk9QOdvhlZjUvfc8qC0OsF
	 LaNAGz8nLuziYOCIY4iyl3xsGjA01oS0tey9g9dJ1OGBuQTbIUXNJa7XTeOnuYPIT3ZUS
	 lezv9dJ97paEaBVlrNgn6ZE9s5zUwNJIcPv+OiDOj8FSSeqyypopPscKThkGbFnLzWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=awzownwTJyxmSaiNEegJ+CO99Lxa7xthCQey7Jty4/o=;
	b=K9RE6b6IQVyEcKfctnIC9BXMop4vKrkXRXn/NM9cUTu0vbG118fCEvIdDW/oDM6bqZNI
	 KQevZ6xwxLA/rxfZBwJuQiXJWjZmfm8whp+oqaqs3asRMb/9TbupgVhPLS7jcJkwkfKsr
	 YZcJA2XnvxjSiRWmCh7hxUHC+i6CfVVLkhDBv0Mh8BRysz6RW4eSKzy+XkrChgczVvg2E
	 xj25JkvElKMGSrjhfr/R8BF4uF7FaBnQdZY5FRHIpWXbtHcsU5RKGiRlaRERhYVAP97bP
	 VXHSjckuWLPfFOR5A2X2el6r9p/3s6DJ/M9rwt8ptfMeKxrTkoZk4PQUaQoQLhHxMLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="j/75DWhy";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="K/foKkUB";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D0F5606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D0F5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j/75DWhy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K/foKkUB
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQV2i2127952
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 10:38:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	awzownwTJyxmSaiNEegJ+CO99Lxa7xthCQey7Jty4/o=; b=j/75DWhyknWze+P9
	PDyWa23/Ywa8XZxC2eCcdHmnovfxOFO9YTA0NbBhpwucGg94kP2QFaYZESGpeLmn
	YTiXFyc+f1wHBXMYIkEtbTTE2vYq3e84i880xnLMiZhPQN9nfql8umOagKIJDFyB
	QRC/vjI1NFD/aEPf3YYRxX3PEZz9boZeLZuVjGKTU2JfQbbE/4ayOBLprJB/7xSw
	54HWRO73U3Pcu/2a1qQlHjqo0HyBDbH6DpA1pEaI7Fxfl3xbGrwin8dfvmgPPRqK
	z4UG7jjvS9o9YElILyIfIWnu8dMWC0p+KPtGiS39rtOMG9qt77JYCZud933rHofr
	2Mcykw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke3295y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:38:07 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f074b87307so82277325ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:38:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796121487; x=1796726287; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=awzownwTJyxmSaiNEegJ+CO99Lxa7xthCQey7Jty4/o=;
        b=K/foKkUBwM5oFec1clBw9u9ZLdh21E24FzjGM9XKQQlUgp1HU1qHqylpHpW5f67eJI
         /IjBL/T30TE0txsuWFEPjJHaQo7W3Hct6aEA0xZz5AvX/b1O4KMG7UY0Cp/DN8UBEohE
         j/c0W3CuswTUVczbRdXMTHOFJH+SQEL4Ha2YCg1kHkBzR6fikgsQhP7KHgMPmbYACvyU
         FSqPk8MWOqGTrD/TtysRusBoKEmJJF1mX1AhrwG13Kyd2Mq9QhNe4vGddGQ3Nt6dsEbG
         yfc7a+UbmGS98r9cW6tO12yj+NZLNJraeijzDNHiF8KWetGPm5WPP3Dvwo80LdYWldIy
         RNQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121487; x=1796726287;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=awzownwTJyxmSaiNEegJ+CO99Lxa7xthCQey7Jty4/o=;
        b=TyLakz5/Jljam2M8WhBmOFE5pWm1ct4Y5mlalXNtR4HbPGgwMUZ2+91wdB/XI1bn1n
         zGjDN3f6F5+O0Blq8IqBlCtgNF/6/FIRKi04ApmXuR8ZkoJ5w+RAqrqmQeqztgeADaH/
         cw3IDWR005ZRErRoF3Ni+rPRDQmVX9K6TWZlMgiZ2SXHXNpw7FJ7MPtij8JWpvzrqBz5
         xrarYlxAY0H4yI/Zq2u89Bt3/etM9YqlwGiLd2zbEjNj1petHd8w5rTk7A1eAQPpqzmF
         zOeo2LXSxKAsmsMxMsXO5+VHE8GXDjAf3pNkO3MUOcVlhw95nGOSgU6MlTmBoayhZubW
         OPNg==
X-Forwarded-Encrypted: i=1; AL+hErGmEBQa2lpYj6PyVSUPVe9gLk53CFGnfhIRf5iWYyLcE4vy7KOpIHjnSgnGwVc1xypoJBUvvOdhshRJmMA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tf8aoZ7K5f9EZg5GniQGlnXHMzEn6CyIYXxKofyQ4ExapnQun
	MjJql/QEpTJw/XsuInuyK5epnGoCT18TwB2kmHKlqVm4kDXucw38g8SJd4IhKSJ9N6lTnVJgeNo
	hbRrQvr6e0sOroMS0nF8YgBkcOSV+q0Ran7Rt0MymSFVmu57X4ip37YGQ0JlZAn++C3I=
X-Gm-Gg: AZFdTZeBJoRGmYVLLWodTHTmlJCc17igX0+ZU7+kOL5mD1ZqhsJBWMDKNX2U2K+zTG1
	M183WEJQUI8UPWhZcDHxrJ3uNsnVSe8mQbiyF51QpurV3SGeizkbamIZTFC+aPImWlA80Ng0BAh
	gHb9SOJF6gSekTLj7oFchrF9U62z9H7HEYOXvOGVNZP58u05Of+SnlnjjRr/p+rT/JEuSIl9JaI
	m8xilkWbGknaBR0PmTu7LsYY7bjyvXZVu9V0MpsJXf5KzubgZD0Wj3mBCxXiz/1YXmSnnUwUfUO
	g38ydedRzP7dqwrHGWDnG7IybBy0zpQugUd9noM/1yd92pBNXDstvUZFgk6v/9dWtZGrtpMv7Hv
	GdREMltvOkSZ+vQfMN5i8OzgmFsg9SBdT/qyelamtNVNQgAV7+SXHVebiLxy5KiS4pxVlJNRI+L
	GtyErkjQ==
X-Received: by 2002:a17:90b:2247:b0:3b1:83aa:5b53 with SMTP id 98e67ed59e1d1-3b41c98a1b0mr37235410a91.58.1796121486750;
        Tue, 01 Dec 2026 02:38:06 -0800 (PST)
X-Received: by 2002:a17:90b:2247:b0:3b1:83aa:5b53 with SMTP id 98e67ed59e1d1-3b41c98a1b0mr37235383a91.58.1796121486210;
        Tue, 01 Dec 2026 02:38:06 -0800 (PST)
Received: from [10.204.79.28] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b82e624sm25951792a91.4.2026.12.01.02.38.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:38:05 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <e98e398a-6260-48db-8755-55d1f9498d61@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:08:00 +0530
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
Subject: Re: [PATCH 5/5] drm/msm/dpu: enable quad-pipe for DSC and dual-DSI
 case
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Jun Nie
 <jun.nie@linaro.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Vinod Polimera <quic_vpolimer@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261003-dpu-quad-pipe-fixed-v1-0-6a6a00917b71@oss.qualcomm.com>
 <20261003-dpu-quad-pipe-fixed-v1-5-6a6a00917b71@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261003-dpu-quad-pipe-fixed-v1-5-6a6a00917b71@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: NKVk7b_h5HLUufZJGf9ZIsM8FCEUIman
X-Proofpoint-GUID: NKVk7b_h5HLUufZJGf9ZIsM8FCEUIman
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MiBTYWx0ZWRfX9hhjuXA61Mf1
 AimORagF1+/KF2Q+QKeV0y4zUranFTpp2GreOtBGBWIJUR6rC3AgqotGltMG1srcE9Zq7OPmcwT
 sQs1ZmgoZZepx6A7KZJiQCIw3Y5hj2s3scht5Rirb8we0gLHuu9pdvwMsbnWmVLfHUmqBYX64tI
 cGrnLEBgSUgIvup+JxLL5T1/YxBP4GkXtM+Uc8VvHL2028qcGBu8dAaptUaEfWFxe7IW10ITY0D
 N/HQIZF2UnrnxMLoBZicPumMedJssajlgJD9jUBje2H224jqrZgdisqPI+2yMrKZ1gJRitdDh2V
 7f3d00LkT2ZqjqMb9jxL+cLXwF/p/uF/j/y+O4EhF9+Ndz/LstJFoC55HH7CEupbXf+XLXKg47c
 Ora0P/A9zJG5fMe4My6j3qEhmyVUQETBFbDWncvExhtvJffstNVW8//Md2LNfncoYPtj1oCbGAb
 HFADqoIuen0pKx9TKTg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MiBTYWx0ZWRfX2xW/3fpUqplS
 sda/SmCKExqcB/I27rPJcSgtTPFFcibdJrdrvDc7rKDztxz6Z4G93czY3rTaJQcBEv+u0RC64B/
 z/wksylS6Kx1yiqtgVEJJGCSkmGyXv8=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0ea38f cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=KKAkSRfTAAAA:8 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=NKNoPJ9vnnI8Lx0ihUAA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22 a=cvBusfyB2V15izCimMoJ:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010042


On 03-10-2026 05:33, Dmitry Baryshkov wrote:
> From: Jun Nie <jun.nie@linaro.org>
>
> To support high-resolution cases that exceed the width constrain
> or scenarios that surpass the maximum MDP clock rate, additional
> pipes are necessary to enable parallel data processing within
> the width constraints and MDP clock rate.
>
> Expand pipe array size to 4. Request 4 mixers and 4 DSCs for
> high-resolution cases where dual interfaces are enabled for virtual
> plane case. More use cases can be incorporated later if quad-pipe
> capabilities are required.
>
> Signed-off-by: Jun Nie <jun.nie@linaro.org>
> Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@linaro.org>
> Reviewed-by: Jessica Zhang <quic_jesszhan@quicinc.com>
> [DB: reworked the mixer and DSC selection in dpu_crtc_get_topology()]
> [DB: dropped the DPU < 5 limitation]
> [DB: compare the clock rate per interface]
> [DB: limited the clone mode to two mixers]
> Assisted-by: LLM
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c         | 51 ++++++++++++++++++------
>   drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h         |  6 +--
>   drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c      | 28 ++-----------
>   drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h      |  2 +
>   drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h |  2 -
>   drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h   |  2 +-
>   drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h      |  2 +-
>   7 files changed, 49 insertions(+), 44 deletions(-)
>
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> index 57f50a3cd9cf..0e4f2fd0a8f3 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
> @@ -200,7 +200,7 @@ static int dpu_crtc_get_lm_crc(struct drm_crtc *crtc,
>   		struct dpu_crtc_state *crtc_state)
>   {
>   	struct dpu_crtc_mixer *m;
> -	u32 crcs[CRTC_DUAL_MIXERS];
> +	u32 crcs[CRTC_QUAD_MIXERS];
>   
>   	int rc = 0;
>   	int i;
> @@ -1382,39 +1382,66 @@ static struct msm_display_topology dpu_crtc_get_topology(
>   		struct drm_crtc_state *crtc_state)
>   {
>   	struct drm_display_mode *mode = &crtc_state->adjusted_mode;
> +	const struct dpu_caps *caps = dpu_kms->catalog->caps;
>   	struct msm_display_topology topology = {0};
>   	struct drm_encoder *drm_enc;
> +	bool dsc = false;
> +	u64 mode_rate;
>   
>   	topology.cwb_enabled = drm_crtc_in_clone_mode(crtc_state);
>   
> -	drm_for_each_encoder_mask(drm_enc, crtc->dev, crtc_state->encoder_mask)
> +	drm_for_each_encoder_mask(drm_enc, crtc->dev, crtc_state->encoder_mask) {
>   		dpu_encoder_update_topology(drm_enc, &topology, crtc_state->state,
>   					    &crtc_state->adjusted_mode);
> +		if (dpu_encoder_get_dsc_config(drm_enc))
> +			dsc = true;
> +	}
>   
>   	/*
>   	 * Datapath topology selection
>   	 *
>   	 * Dual display
>   	 * 2 LM, 2 INTF ( Split display using 2 interfaces)
> +	 * 4 LM, 2 INTF ( Split display using 2 interfaces and stream merge
> +	 *		  to support high resolution interfaces if virtual
> +	 *		  plane is enabled)
> +	 * If DSC is enabled, use 2:2:2 for 2 LMs case, and 4:4:2 for 4 LMs
> +	 * case.
>   	 *
>   	 * Single display
>   	 * 1 LM, 1 INTF
>   	 * 2 LM, 1 INTF (stream merge to support high resolution interfaces)
>   	 *
> -	 * If DSC is enabled, use 2 LMs for 2:2:1 topology
> +	 * If DSC is enabled, use 2 LMs for 2:2:1 topology for single display
> +	 * to support legacy devices that use this topology. Use 1:1:1 topology
> +	 * if there is only one DSC engine in SoC.
>   	 *
>   	 * Add dspps to the reservation requirements if ctm or gamma_lut are requested
>   	 */
>   
> -	if (topology.num_intf == 2)
> -		topology.num_lm = 2;
> -	else if (topology.num_dsc == 2)
> -		topology.num_lm = 2;
> -	else if (dpu_kms->catalog->caps->has_3d_merge &&
> -		 topology.num_dsc == 0)
> -		topology.num_lm = (mode->hdisplay > MAX_HDISPLAY_SPLIT) ? 2 : 1;
> -	else
> -		topology.num_lm = 1;
> +	mode_rate = (u64)mode->hdisplay * mode->vtotal * drm_mode_vrefresh(mode);
> +
> +	if (topology.num_intf == 2) {
> +		if (dpu_use_virtual_planes && caps->has_3d_merge &&
> +		    !topology.cwb_enabled &&
> +		    (mode->hdisplay > 2 * caps->max_mixer_width ||
> +		     mode_rate > 2 * dpu_kms->perf.max_core_clk_rate))
> +			topology.num_lm = 4;
> +		else
> +			topology.num_lm = 2;
> +	} else {
> +		if (dsc)
> +			topology.num_lm = min(2, dpu_kms->catalog->dsc_count);
> +		else if (caps->has_3d_merge &&
> +			 (mode->hdisplay > MAX_HDISPLAY_SPLIT ||
> +			  mode_rate > dpu_kms->perf.max_core_clk_rate))
> +			topology.num_lm = 2;
> +		else
> +			topology.num_lm = 1;
> +	}
> +
> +	if (dsc)
> +		topology.num_dsc = topology.num_lm;


This may not work for Eliza, which has 4 LMs but only 3 DSCs. Should 
num_dsc be derived from the available DSC resources instead of num_lm?


>   
>   	if (crtc_state->ctm || crtc_state->gamma_lut)
>   		topology.num_dspp = topology.num_lm;
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h
> index 6eaba5696e8e..455073c7025b 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.h
> @@ -210,7 +210,7 @@ struct dpu_crtc_state {
>   
>   	bool bw_control;
>   	bool bw_split_vote;
> -	struct drm_rect lm_bounds[CRTC_DUAL_MIXERS];
> +	struct drm_rect lm_bounds[CRTC_QUAD_MIXERS];
>   
>   	uint64_t input_fence_timeout_ns;
>   
> @@ -218,10 +218,10 @@ struct dpu_crtc_state {
>   
>   	/* HW Resources reserved for the crtc */
>   	u32 num_mixers;
> -	struct dpu_crtc_mixer mixers[CRTC_DUAL_MIXERS];
> +	struct dpu_crtc_mixer mixers[CRTC_QUAD_MIXERS];
>   
>   	u32 num_ctls;
> -	struct dpu_hw_ctl *hw_ctls[CRTC_DUAL_MIXERS];
> +	struct dpu_hw_ctl *hw_ctls[CRTC_QUAD_MIXERS];
>   
>   	enum dpu_crtc_crc_source crc_source;
>   	int crc_frame_skip_count;
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> index 65161efc4294..2c2b98ce1093 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.c
> @@ -55,7 +55,7 @@
>   #define MAX_PHYS_ENCODERS_PER_VIRTUAL \
>   	(MAX_H_TILES_PER_DISPLAY * NUM_PHYS_ENCODER_TYPES)
>   
> -#define MAX_CHANNELS_PER_ENC 2
> +#define MAX_CHANNELS_PER_ENC 4
>   #define MAX_CWB_PER_ENC 2
>   
>   #define IDLE_SHORT_TIMEOUT	1
> @@ -659,37 +659,15 @@ void dpu_encoder_update_topology(struct drm_encoder *drm_enc,
>   				 const struct drm_display_mode *adj_mode)
>   {
>   	struct dpu_encoder_virt *dpu_enc = to_dpu_encoder_virt(drm_enc);
> -	struct msm_drm_private *priv = dpu_enc->base.dev->dev_private;
>   	struct msm_display_info *disp_info = &dpu_enc->disp_info;
> -	struct dpu_kms *dpu_kms = to_dpu_kms(priv->kms);
>   	struct drm_connector *connector;
>   	struct drm_connector_state *conn_state;
>   	struct drm_framebuffer *fb;
> -	struct drm_dsc_config *dsc;
>   
>   	/* a cloned writeback taps the datapath of the real-time encoder */
>   	if (!topology->cwb_enabled || disp_info->intf_type != INTF_WB)
>   		topology->num_intf += dpu_enc->num_phys_encs;
>   
> -	dsc = dpu_encoder_get_dsc_config(drm_enc);
> -
> -	/* We only support 2 DSC mode (with 2 LM and 1 INTF) */
> -	if (dsc) {
> -		/*
> -		 * Use 2 DSC encoders, 2 layer mixers and 1 or 2 interfaces
> -		 * when Display Stream Compression (DSC) is enabled,
> -		 * and when enough DSC blocks are available.
> -		 * This is power-optimal and can drive up to (including) 4k
> -		 * screens.
> -		 */
> -		WARN(topology->num_intf > 2,
> -		     "DSC topology cannot support more than 2 interfaces\n");
> -		if (topology->num_intf >= 2 || dpu_kms->catalog->dsc_count >= 2)
> -			topology->num_dsc = 2;
> -		else
> -			topology->num_dsc = 1;
> -	}
> -
>   	connector = drm_atomic_get_new_connector_for_encoder(state, drm_enc);
>   	if (!connector)
>   		return;
> @@ -2177,8 +2155,8 @@ static void dpu_encoder_helper_reset_mixers(struct dpu_encoder_phys *phys_enc)
>   {
>   	int i, num_lm;
>   	struct dpu_global_state *global_state;
> -	struct dpu_hw_blk *hw_lm[2];
> -	struct dpu_hw_mixer *hw_mixer[2];
> +	struct dpu_hw_blk *hw_lm[MAX_CHANNELS_PER_ENC];
> +	struct dpu_hw_mixer *hw_mixer[MAX_CHANNELS_PER_ENC];
>   	struct dpu_hw_ctl *ctl = phys_enc->hw_ctl;
>   
>   	/* reset all mixers for this encoder */
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
> index 4942097e7613..7dfaa3ed4dff 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder.h
> @@ -82,6 +82,8 @@ int dpu_encoder_get_crc(const struct drm_encoder *drm_enc, u32 *crcs, int pos);
>   
>   bool dpu_encoder_use_dsc_merge(struct drm_encoder *drm_enc);
>   
> +struct drm_dsc_config *dpu_encoder_get_dsc_config(struct drm_encoder *drm_enc);
> +
>   void dpu_encoder_update_topology(struct drm_encoder *drm_enc,
>   				 struct msm_display_topology *topology,
>   				 struct drm_atomic_commit *state,
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h
> index d24e39597f2f..0bfbce317575 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys.h
> @@ -314,8 +314,6 @@ unsigned int dpu_encoder_helper_get_cwb_mask(struct dpu_encoder_phys *phys_enc);
>   
>   unsigned int dpu_encoder_helper_get_dsc(struct dpu_encoder_phys *phys_enc);
>   
> -struct drm_dsc_config *dpu_encoder_get_dsc_config(struct drm_encoder *drm_enc);
> -
>   u32 dpu_encoder_get_drm_fmt(struct dpu_encoder_phys *phys_enc);
>   
>   bool dpu_encoder_needs_periph_flush(struct dpu_encoder_phys *phys_enc);
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h
> index f45faf87333e..ba1554095a33 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h
> @@ -24,7 +24,7 @@
>   #define DPU_MAX_IMG_WIDTH 0x3fff
>   #define DPU_MAX_IMG_HEIGHT 0x3fff
>   
> -#define CRTC_DUAL_MIXERS	2
> +#define CRTC_QUAD_MIXERS	4
>   
>   #define MAX_XIN_COUNT 16
>   
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
> index 0e65bf5ddc4a..fd1f3e798206 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
> @@ -34,7 +34,7 @@
>   #define DPU_MAX_PLANES			4
>   #endif
>   
> -#define STAGES_PER_PLANE		1
> +#define STAGES_PER_PLANE		2
>   #define PIPES_PER_STAGE			2
>   #define PIPES_PER_PLANE			(PIPES_PER_STAGE * STAGES_PER_PLANE)
>   #ifndef DPU_MAX_DE_CURVES
>
