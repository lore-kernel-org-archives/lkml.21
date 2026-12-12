Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117467;
	b=TuU+yrsV4hPResnsf0sBNZbQ09S7ZER31W1eOazimXKzAOE2Nuz6iEBCkrCbWHFtR7K1
	 NoyrOMORxaFv1VTwnC/r6ihESGmlwzqYZUjsuf337BBx3EtbCAkTfWbz+GjvH9dXrJe7S
	 FIxnjqogOoHyPWWP8S1eCAboUcaaB/n4DsGmQuqq19yS3IOAo2oRJjXrCMqQJb3flPi4Z
	 rLySip20ALLhyySrFnWwrCdjkOdRcoFoKLNHDs2fnS1AO43BhZtscNTyH9/9stbRgR2Cx
	 6F9BwYOo4wz/uObvtRcpWa6GpSEXSZfJVK+j4eeQ5U9Zku32uN6DIQD6txEp11wp/9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117467;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sMuLNl1Ij3dWIW3DMajPziAVhDIDV+oRUBiwHND3ex0=;
	b=vo04y5kZoAg1WEjtCOO5lgToCXREPwUcURbfJ5PFzqmV3RK9aSqERA00XHRq/K/v3usi
	 bSrJCK8mBBP6ttn8qYNGy3ytORqVVhUkaNhdsbVCdQ6+HJQwugaW0CILN88QKk4hA4Cd0
	 2RMzJw97XFLMw+muT6MtlTbvJlAK8k+1YpAS/iMaIMvBX/h27ElS/1KlHoyNeaop61TII
	 HyIrHxGZSIVLJ3PDNit2mBD1a1QfSiw+HKmN/V0n26a/jzV3yMLTJnxPSop8OKLY3SDcL
	 yKo8BrKkmeYKjB8qvFPc/6WyIeiaN9JtdNOTqvc3ZbC1PEwSVQwsO0fZlpRIU7bBoWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OkpVPlvG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kInpTjaO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B53B606A330
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B53B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OkpVPlvG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kInpTjaO
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaKe3443537
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sMuLNl1Ij3dWIW3DMajPziAVhDIDV+oRUBiwHND3ex0=; b=OkpVPlvGA1f0zkRV
	REDJzhYdkmbvoPQmlB9/8z/ESrTo0cl3OUYkw6l+f21NPoz/IHShPAzkkrs+yLV4
	q3rIo9hqEdRUhuNC7Q05CTLADymdP5zxaKGK78X83XeaKrOAjE9UcZ7rbQQjf0Ak
	yshw+ML1dU9Ylc51wZaMxf0CHEpAFoyBDC58UslzoxU9PEiUAwXTLh9Ck7bGHpkd
	eAOHYlfxlTZq1iiAtcuR18ZiHBQ+/CzBC8QYSWcbG5UtNmqJ18CcH95gzJ1hPE1l
	1db3maV+y5obhTGJTKCcKk6e3IBgBQ0Y9subgWgKlxR5XP7hH2UbRbLQix+iaJmB
	M+Dzqw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt1m8e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:46 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d3e7ba879so39747731cf.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117465; x=1797722265; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sMuLNl1Ij3dWIW3DMajPziAVhDIDV+oRUBiwHND3ex0=;
        b=kInpTjaO3Dt3MZw5boE+Tfb25HRAUFOh9qVgrwmNfEW5ZmsYob6IoU11DVHoEDt6Hc
         2DeiosWC+9HEld+ROL66ZewndzB8jOICY1PkPhClZprUTENcIwwlCF9tCyuh4tlMaxkY
         253Ly1+UKPFuP0Gd+y6C+rVtq5uaeadIh5Xo+jKFu1ce7TzVCtdFEEQomuakR1fkm+xq
         24loUpQM0Y0pBVf509PNOYdJEEAE+tB0yYiXbW0T71HNeSZyLcSTvq4MWtR1XUflYhFA
         r1vpP9a0UoqiinccH9Y0igW0KEBqBvvRhodMKHP+f3dqKakqJ0ZqfOIw9a3h6NkBI05d
         u/vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117465; x=1797722265;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sMuLNl1Ij3dWIW3DMajPziAVhDIDV+oRUBiwHND3ex0=;
        b=Xb2tdAPyG5sAJM4SX8AVi7R479Dit5WLBxFVlBDC6LBDNc4rFH/cSF49xCwa3XHedh
         TsY4qIWA7zVgwb4raYGCidri7IdGq/A5xekQvxgm3j5pDlLYSbU0UtevPAm0UgI0Y6iP
         qBSCPinCqkW3zkcG5ClUNZXNBrbhz2bTPj7DRizwshOMRrvqSRuBQpu8ckxcbi8Glwn5
         bcrmssB9NR0Lrba9LmWfByiqFpklNh5sDDshAaD1bGpdoK0nNgOkpYFia8DQU6Z87aKe
         eUUvJQ1ONlzsEBvO5GmPyrjoMf1W/Fi8iZKEaIQMG22PDaR7ufdHQezPB7d+DpiAjeCu
         v3Kg==
X-Forwarded-Encrypted: i=1; AL+hErHtEpNvDyonS+Bny42ii9vE4UeW+z4UB6IMj9K9yzIMUe22qRoT1yzLD4bpye5uboyLYewj711ZL5efmV8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8NzyAihIGKQF42P/677HyTQfy6rUtJG3GPk6pkT03/piZIueXi
	RsoPs5Q0NdSEFxC1CJZ7KQHE0bXZVtZVYY7Wykx8jCCtMHiOv0TMzNbMOs4PeAz7+jjYav1HwYR
	9hYEKay7l0LW3xan/KAsYavZ2bEDMnhm7X78CQBlj5MfQLYuYPN6FewdcQT9yH4fgsSo=
X-Gm-Gg: AZFdTZeSgRcwKA3jxSLqBBJoO1ci75pSsl9mDdXXJuoHi7XwlMdlYm/+I6own4hiwde
	ETJqS129e6CF5jneuKfW6n+pl2pR+hNWY/+4jg/wppol29qOPjg2idYCrJLUcToeFYFJpxyhvYY
	11b1JJ8aXmd0goKU0IzYpkn/KlO9546KY1qsLjlDxKSfCXFAFnNgDAN44eUuyEvn0pR9oXRzUMy
	NFmqJLuqcautPab4sTEk4UcRkSVX+yh3/R+lVcKmi/ONATXJbWmZfb+tDC65IZV9ePWMZ2CVZ6Y
	kOE1I673J0VQzYaufcjXiZ3TMWI6hSNlwwIy8JAgDL1WGJ/pB1mGJyyiDbhUMeNCH1tVYWp0/bR
	Tl0gdD1PqZg9YYbVdDQc8YxDe2sqz5CrzTE1FcZqrKb6FeQynq+FuXnDD40R45X+a6Jz4fvD9F9
	aA//aGYWiV/VK9OeVAomBecUL6YAzEzdalOoDqxEVEI6jB3f7hem3TzHgiQcMkPA==
X-Received: by 2002:ac8:5a06:0:b0:55e:19:4bf5 with SMTP id d75a77b69052e-55ea9d9aac1mr42906521cf.36.1797117465425;
        Sat, 12 Dec 2026 15:17:45 -0800 (PST)
X-Received: by 2002:ac8:5a06:0:b0:55e:19:4bf5 with SMTP id d75a77b69052e-55ea9d9aac1mr42906211cf.36.1797117464886;
        Sat, 12 Dec 2026 15:17:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:43 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Bryan O'Donoghue <bod@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Jordan Crouse <jordan@cosmicpenguin.net>, linux-media@vger.kernel.org,
        Nicolas Dufresne <nicolas.dufresne@collabora.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Robert Mader <robert.mader@collabora.com>,
        Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 0/8] drm/msm, media: define the UBWC buffer layout
Date: Sun, 13 Dec 2026 01:17:28 +0200
Message-ID: <179711279295.3092400.3943311834762110019.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261106-ubwc-format-docs-v2-0-82949f88f030@oss.qualcomm.com>
References: <20261106-ubwc-format-docs-v2-0-82949f88f030@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1dd61a cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=e5mUnYsNAAAA:8
 a=VhSX9JCd_iNTrYLwdgYA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX5hGYX5qc9HPm
 H0ga2baRa9NXyBkmj0rZ9u5wawRT7qXCAKRG/qSio/GfxxcNKEl00IV/2Ku4ckdPSWF6tOzS1Rk
 6NwnXZDKo4jzu0GTWjL4a8YcCnXR5gy/HyVM+ocjCJ8oRqP56LNtYDq9U41BEO155YXSpLkwt6j
 E5bE32V5Uj9JyIEp334iKJmWHWGHc6i8vbMeCBWGolWAshK9Pdeoeuq8yiQ6HePNebI40O9XAPz
 u2u4sesTVkqloEcP3MeNwPOOtbnHjG+5bfbayBmTQ+24ozl6W43fjOi9+WuWlwkaUK0s0ajFMQt
 WZMjy8EKZDi4cEaIolOvvE7C+gq+EBlAgcjhArg5r+cBXjy++QlJoKz3qbWe/5fJIb0IfFvn4Ku
 v31Xesyoyzihbdf5l3c8IsBOmwVq0vAA9fuTv7W6BNY2F9BhCOlYB9xwka5Eb67Imu9ZAhQPr1I
 vuy8gur8TtMrG+cMomQ==
X-Proofpoint-GUID: plSQEl0NjW70eN1T111lEMjqgn7s58R2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXyisSRwUx8XfY
 Zd0iPuSod6AU3nJJnu/+5NqAatxYp7ptcS1gZbKxmR5X39fGvsQ9qyHNE0982cN3upwySM4g9KP
 nvaABOIgX7xuW9koxV9oGXnZboiTuNo=
X-Proofpoint-ORIG-GUID: plSQEl0NjW70eN1T111lEMjqgn7s58R2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Fri, 06 Nov 2026 15:44:06 +0200, Dmitry Baryshkov wrote:
> The layout of UBWC buffers (DRM_FORMAT_MOD_QCOM_COMPRESSED, V4L2 QC08C
> and QC10C) has never been written down. The V4L2 formats are documented
> as opaque with four or eight planes, the DRM modifier as "macrotiles".
> In practice the video decoders, the GPU and the display controller
> exchange these buffers, so each side has to reverse-engineer the layout
> from the other drivers. Nicolas Dufresne asked for a contract to know
> what the V4L2 plugins have to compute when passing decoded frames to
> DRM.
> 
> [...]

Applied to msm-next, thanks!

[1/8] drm/msm/dpu: fix the comment on the RGB UBWC plane count
      https://gitlab.freedesktop.org/lumag/msm/-/commit/2dd9576944f2
[2/8] drm/msm: separate compressed P010 and P030 (TP10)
      https://gitlab.freedesktop.org/lumag/msm/-/commit/b8b306228301
[3/8] drm/msm: move the UBWC plane size calculation out of DPU
      https://gitlab.freedesktop.org/lumag/msm/-/commit/73cd3af2422d
[4/8] drm/msm: check UBWC framebuffers against their layout
      https://gitlab.freedesktop.org/lumag/msm/-/commit/5bdd4ddf7565

Best regards,
-- 
With best wishes
Dmitry


