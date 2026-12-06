Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796519609;
	b=WJlxfehG6Luyc49LOEidhzSe4ErYYq9kLGKgdHwk4o7dnr0265teT+xloxmGe2Tqq6Yu
	 XFX0SRSV6hF0sf7+iGePTSnnfZgzcgDAZhIMHpRvvAh3q129q6IS8FNCbZNcqj8zIadvl
	 QctbSDx3bpkZi6LhhDDXiUHy0UM8Lu+HTe1uKM3/d1YmVCfyuE5cdRatbi6wD5jVNwaH/
	 2h6NFD/81a+OHwGPkU1dFYzpZRkZzgjLpueWcybV9/joj7asoeILDHKWXi52QssxHSDnn
	 PDhQCVPr/Qc4iFq5M4FM4vFHBJdYs+2SoHt/YS5FMoKRwni4ScD2X3pj4WN/ToOFQcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796519609;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:
	 Message-ID:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NUarZYo9g4rNwKu7d0glbt8+qtMarf32EzxdqGyRvsc=;
	b=oe/c9hyp5uZw+ZSxkKYRIcURuTYDVSTO1587aTVSD5fbbHy6s5kVGGT57zJHmwVxUOkE
	 BHsxh2TstwfeuRftwCKLMfW04dyPFITHhEfmjSak0MQibuid9xLWSBW7TnJ0BBU6pi/FW
	 W93g6qqydClGQ0B+e0ckJ+SxvON71PKgmt1cTh1pkX7v1EDjPOP21je//jyg9+4WX1fcL
	 mdUpErLny8tpHd+XXyUv48SHwKQjyDpQI4neS6rhagcrwHXvub90ZxE1yDoWAV1iglZbz
	 oYwbksTvdVqdlcaPhmgmyJ0P8Nh51bFCLAfSvYjh+6TqRQ/xZ+mAk4DrARBwl0xuwVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B1LEYk1T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UNWzzVAM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B6EB606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 01:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B6EB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B1LEYk1T;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UNWzzVAM
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5Na7iM2212741
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 01:13:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NUarZYo9g4rNwKu7d0glbt8+qtMarf32EzxdqGyRvsc=; b=B1LEYk1TXlCdYfMS
	BoqRgM7n7zc9o6EJs/UWL2ha062WBB8pxoC9MONt5N1BmVuE3AnHfP5bc+67BpZo
	8TeGjO2knSN2fXL67csRRUNPRNMZ96c8Nnq3XGCWsKI94SbVqAcfypGWvcpUQNIy
	PZcn+UwTklrIisSTjKP/Th5XKWRqusw7IX7dTasfm2UvhImR2Skc4joqUpqBMw6a
	2ErwWAEvAaRnfyhna6mbP/eizkmICW0tYzKwJO5/0WIdMZoMIbl8sSu4U9aVyBnR
	h4579WlAm13IPNJjE3D0eMSb/0dQ4sCypxQ/rt1rCwZt3gakIb5sbDA0+i62SuH2
	t24E0g==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbw8ah0q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 01:13:28 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67db2bc1b82so2675166d50.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 17:13:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796519607; x=1797124407; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NUarZYo9g4rNwKu7d0glbt8+qtMarf32EzxdqGyRvsc=;
        b=UNWzzVAMbuw9IY8R6gb9aH/0sGVxXHJw27O+8sGOtiDwdA5fy+SqoPuoxMmJb8vzmN
         e7mYPWfjry3M2VkqxbBXqgLeUkRYtqkDBKDZxGKT7wLx4EXjAR1NjOVcnRXY7dKlIf81
         5gDu6+5UQMFI+Aq1Z67sRwrXyHH35r1S8WoUdD52j0y1ZCwkC82yq22UD68hpTUDs8N8
         /6JHUiij624w2DEi/bv1IazTorq2ilzKmflviwd+fLfAwbdmTlouTO/xBhq6EDlHbtd5
         FmZeAziebRkNjibPxOtlZNWYsXAVjN/vZymx2I/470gmeDTKnFaMM6xrfCTYP+RjyWm0
         Dptg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796519607; x=1797124407;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NUarZYo9g4rNwKu7d0glbt8+qtMarf32EzxdqGyRvsc=;
        b=zeKLv1IQTLLIUrPzyw5vcBO7phsmrGbrY7UABKWCm4POBHWK3UaZu/dt3xnkmgZHgD
         MXR4uEb+OXV0SyMGDt2BrZqu+nLR5Hw4oRaB8pdZZMrlMjJTe7o+PyzBuhJt9M9g9e5v
         PE47wT4gk0U8s4bpiAdiJEdfMp6IjXCQXgq15E+BdpMBdyMyHwWPvbORjBvWbtIFfPqV
         AfLj24LV1HBwj4wcYAvEAEGXa0Yj8QpqExhzCXgGXrQo20uioNyhQHDD4Wvu79ScupxX
         TCXwXizh9UjD61+1aartx3DPZcTpHAdMbmyphqJ3PYeJevox9Sz/SuzWLcKWvqLMSc5p
         tgjg==
X-Forwarded-Encrypted: i=1; AL+hErFivUe3PcCCyigujRR6+oWbs9PyOxtoScwY1zU2lSKWV+CpUXfCbanWMLEYRf5yGpH0KkIZq1VUoS7Sh0w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjENJDXqzlNvpUwAPk/7zxe2y3wdlSml/WQy+ab8B5XCnrw8yW
	UnxFdFRpFU8OW7OkW3CIBuge8ZkLaaFeIg39uAWC60JuubZ05sc59mKGx8GfFacO5q8vkJ8jECZ
	M+9UIMHHYCY0HbbmHS8wL/8irPm3r6Q2x1r51SBMsDv3ovKW4vB1n2gDY8GWJd7uZjQw=
X-Gm-Gg: AZFdTZeE/PbENMLkFhYflKE4WDGlpcMIx/slc4Y+HY86Uvd8tt6NpeyFEvK268N/HEL
	KUYjc/eYZHFARfQov4ioRixYrImmx1wlc6ReTVg5CxDVVMORo3KFH92+gvWnfpXOaLSkYhC1iAi
	f3o1v7YkXQXoAlbBrcHquSLdmt+BtU9R7dsS0doctfKwMidYOUpMZ/H2hZR88NEsNNibi7ubsDD
	yekXeGgG2HHat6s6DWELl44AhHNkgqEuxACLW7cqx+ikI6rvbSsAa2UOHOplpQITtPytaBcj+Vh
	QUQSO0Co1SsocWqrTF2+feIZHLhHSvE7X/ILnLTEromJR4FO8yBf2RGHWBjM4fppLOC2Ab94i8c
	0/vWm7rSKg3OvEPYNS7Pq3ITsJkPAGafmlmewgSGRBlXV8UQZO57y+3x6zW2q9Gb2kv6aIV5Dnj
	zPgcUBZt8Qpg==
X-Received: by 2002:a05:690e:a44:b0:67c:6d5c:1a1 with SMTP id 956f58d0204a3-67f6ec641a0mr2354645d50.22.1796519607428;
        Sat, 05 Dec 2026 17:13:27 -0800 (PST)
X-Received: by 2002:a05:690e:a44:b0:67c:6d5c:1a1 with SMTP id 956f58d0204a3-67f6ec641a0mr2354639d50.22.1796519606846;
        Sat, 05 Dec 2026 17:13:26 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd0779asm2672253d50.13.2026.12.05.17.13.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:13:26 -0800 (PST)
Date: Sat, 05 Dec 2026 20:13:22 -0500
Message-ID: <03d3e9a6b433be6efdc0ed8841c03574.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Ian Rogers <irogers@google.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>
Subject: Re: [PATCH v2] drm/msm/dp: Return MODE_ERROR in dp_display and drop
 dead eDP check
In-Reply-To: <20261201174206.1431879-1-irogers@google.com>
References: <20261201174206.1431879-1-irogers@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAwNCBTYWx0ZWRfX7t9kcnCvgT/I
 0CzRv754h+MFsuCoU2bdAanoCVAKjqWNfVWktwChL4C6BkxiDOrXRS7LHVzv04IeVL6IWlXr+4h
 tiVhz415lzEJOlNuDABYj9JHSeVuFUg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAwNCBTYWx0ZWRfX1FzKYh41IGHg
 t+9iTZPOeSf/IZdyH52fhFFF5PcKb4btwi1Umb9Ej7DK+rUdwbpEtqWG37H6qG5ZiDqddGJGZxq
 yQAvxQ+JB199JF8elJQp+qtJT1ezeCXD9k9xHU3O0TW6Jrgbik01DL4UWqG2TSnLLFpJspypPv/
 3U9tSJPFY76I6O+gHGmETC/1waRZ9F9fNPV6Q08Bva/mL33NzXUw2ndZWap4d+XPft4mCX/7t1E
 AWSVR3Y5LhPiHrWwIexRqKGjLzOWh7wDMwpYxMgDNdOMTqJWriVgLHXU6Cssc6rYqB4H599urdr
 P4LfvYlSteSuKJ/BBS3Uk4E5525FQYjRXWs14rPQvCmdHydxppG4z1Ot7D+ehoMtG0+i3vlNvQJ
 HG6lv3Bh3R0VixovrbsAJ/pM4gUpjx6LnxWXFl3S+CBm3yJ4cr5i6xdglrQpHhX5o1OFANBv9Ph
 sN3WQCNlUDtvfm/bLyQ==
X-Proofpoint-GUID: OnjuyPWa5rdGEc4AgBYT0L7TRIOmYN5V
X-Authority-Analysis: v=2.4 cv=b7cncdGx c=1 sm=1 tr=0 ts=6b14b6b8 cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=1XWaLZrsAAAA:8 a=EUspDBNiAAAA:8 a=LJKu8t2rbkKdDDFMqM8A:9 a=QEXdDO2ut3YA:10
 a=uujmmnXaIg8lM0-o0HFK:22
X-Proofpoint-ORIG-GUID: OnjuyPWa5rdGEc4AgBYT0L7TRIOmYN5V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_07,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060004

Hi Ian,

On Tue, 1 Dec 2026 09:42:06 -0800, Ian Rogers wrote:
> msm_dp_display_mode_valid() and msm_edp_bridge_mode_valid() return
> enum drm_mode_status, yet both returned -EINVAL (-22) on an invalid
> parameter check for !dp || !mode_pclk_khz || !dp->connector.
>
> Today neither check can trigger because drm_mode_validate_basic()
> rejects mode->clock == 0 before bridge .mode_valid() runs, and dp and
> dp->connector are initialized before mode validation. Keep the guard in
> the shared msm_dp_display_mode_valid() helper but return MODE_ERROR
> instead of -EINVAL, and drop the unreachable check from the static
> msm_edp_bridge_mode_valid() callback.
>
> Found with Clang's -Wassign-enum on an x86_64 allyesconfig build; Gemini
> helped analyze the callers and prepare the patch and commit message.
> Compile-tested on dp_display.o and dp_drm.o with LLVM=1 W=1 (-Werror)
> and -Wassign-enum; not runtime-tested because Qualcomm Snapdragon
> DP/eDP hardware is not available.
>
> Signed-off-by: Ian Rogers <irogers@google.com>

Reviewed-by: Guodong Xu <guodong.xu@oss.qualcomm.com>

Guodong
