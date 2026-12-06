Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551861;
	b=rgqvWSBiOtBxIaUJs2P97Piark8TQs2i231gFL23f2xt8En626tXTyrdPq23123ToRQm
	 fVoUYHJT7LgRLKMwpjd5Lml3bqlxelgjwOqK0eCXlodkA+rJ1SMa/L7nsT2Vyi5CDj0B/
	 paUIxp3hmh6Tn+8zAI9qKxCCYfh9uaY/K6adu+R5QftLOR6T3Fc/vYlBV5yP8ZidpKeoF
	 19EsPQp1/UqREi3q1+gTkdwumFnE3qLGxmrjKHIb2ZNGo/9D8u28j3joVdt/G2L+CQTjg
	 h4334eVKpYUK2UseMh/h0N9FkRubM09ImnHcv9zHTc7decvNxf7TwbpicbXjGwXyRnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551861;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mDF3CKoP623bYAW2w0hflHZiwca00YCK+7Dk+MVVcqs=;
	b=C3Fy9sXabOvt1SztxT8DEi35uwuBfOQHrAO0C3MrYdgpLJlvsIEEddr2PpUHNgGSX67K
	 zv+n52gQ6AfFMNn2j6DU+Zm3rw+QwEgqxi1RnkylbXbSpLaDJ8JG4alKB1MF42WZ7M2Mz
	 eNVa048n9VDRbupX62VH3j/stdrQRuYud9ghWfLXaVajI1mcw7nHw78D/UHDwukGKmnbP
	 fdk0SLm0OyhSZJHBaALxY09xBVa5OEiqJBS/8jL/KiiZvzLvPuutlzP0Emrat5XPVessW
	 mUgaNQe254GnzpDf6Xsir8ixFo9X2dGBBWufPaiM9ox8lVQc9FPeVccAndtzGgrOEhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=in19SQRt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="I1/LYYZN";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12A3C606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12A3C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=in19SQRt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I1/LYYZN
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66a4Ll3982611
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 10:11:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=mDF3CKoP623bYAW2w0hflHZi
	wca00YCK+7Dk+MVVcqs=; b=in19SQRtiwmZgf+9qFS2LLrY2Fg5zrqe7+1+FijN
	9ULevhUbn/Ntslr5u9BDHKlbHRdfbbVFRKewyPYgWgwJCbWFPGNerpW9m93QIOAL
	LocAMGNBjWYOeIwrse77zVvmz4cj4DxtpR4IoVK4wBu83nsl1B8kdtQEz7Z3HBde
	xD0LlnPntXQ7R8mSFv87X11vTE1sU6F6hon49lIhAnherluqfGmUeH8D5gUdbd1o
	t5d4J70Yg+NS7RVr8GtQLnq5ZL1F7E6qRGO2zmgFc5H4R2bwEq1FBQV3nCIie1ZU
	7qkP1Gl/YIFgSzMwr5TCyeWzp/WoRouoHmUU9+W2tqsw7A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk539cj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:11:00 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d414ff1e9so41904471cf.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551859; x=1797156659; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mDF3CKoP623bYAW2w0hflHZiwca00YCK+7Dk+MVVcqs=;
        b=I1/LYYZNTrmRUBtgTej0xdRjF8ehkK9uoBiN0ZSkqr02L8mFqJnq/bj94xMYYrdimo
         UQgrotd7K24Rk6gI3LBQlJ0iebvnJFd6kEvH3k5+zmSS1NVyaf4mnxfrY2gpmkj2HBj6
         I64CWnAg1qKIp9Vt6nKcQ28mZ5N7ncPSjSorua3jfGkDl1e2JGQtFa0jaWNoLiIPqCdt
         etBpWrygVCI+PcQ6otVUhz4mcolM9STGVEhGXzveh4hm89inQu1H52k5R95IAel2yBw7
         p8RxRCznNZiWDpfTbMGiiNDInL3wFEanQWIkiT5PqL+CV0lENwr8O9EW1AUtjcX35XAC
         d4JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551859; x=1797156659;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mDF3CKoP623bYAW2w0hflHZiwca00YCK+7Dk+MVVcqs=;
        b=u4nU6WO38YSVrZqYvg3AbrIDHyFbqiWXxjWFddE/aKsYhx4unNmUroxeAy3Hjh69MN
         Xhzwpx3R9CfMMhPJ2EOWvnSEqAWYFw1yZ2bsDi6tJ1xsPTtmlwDR/W3FvBRNuyEJIgBA
         YPmc3tU1imUu5bVFIlTd67sW9csbQrVEbKLR3yuiCVtY1D/q5/TWRLMUFNYqDViB63Zo
         VUQUFBIbddBRGtGVFdWKsGt0VyDoCxFc0d99TVzORuteJZsZSNXBwJQtAL4QklECMXLT
         FbfxGSUobXqP+opiRPfehEIs2NY6c2zRELunBrQIym1HiWl3gkLF6TC1OfljM22R9X2o
         pzyg==
X-Forwarded-Encrypted: i=1; AL+hErHGlSTrqYvS3MtU32V8CvIpCeD8x+ST3sJZeNZ5AKK3rivBbWQiqjGrQi3YSdHD1tsRHBzHAE9gKmWFPwQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MyxKuyeSbo3w947jPx/IdH9xLJYdDXUK56o1g1Y/Kdir6xMb+
	We9cEswCOQYklBOn9tYQlO0gdLDMJXTS5wQQWVCt7gXbPzf06X3h+UwqaOndjb/5iw+KVscLKRf
	37OWkEbfegCPR8Vo4ZaUCAzp+7/l7KHOR0SjqvK0QgKJ450eD35MlDpI7zLuYz07ZyQs=
X-Gm-Gg: AZFdTZecdHBigxxVd34Lda87BjlKcV/2emlRTAb5ypjVboojDlP+/dWI7reNqqvGvSv
	nUtoAq9dZV6UFNnOtVU3oNilOicSO+y3jhPAbXw94Qg4LP7JrvKqGjlikAdL5F0JkvFdz+Z/PVV
	QObmtU5plKhpPZ1RVWGCgfFW9+cEOKXsu4UR2JzY8hlyLK+sMZQHY4mFua5UjH+UiV6Lg+AWYBu
	k+fKhnZ+Nn/0CFXxMX5DYjHquJp9blPMKsdX+gnQ3vsa/GaxNNGFqv0BsJuCLNDtl/DuP3TcWf1
	vtGRLs+WzIYwByNwRjGKqmLrFYqYyLbM+/IJ31fhgquEtpZf9OtHTYRU2xcxLFUJIciFxMQh0Oo
	m0QrcH4NiYXsQmhkozmIap1KRuaNkVgzy2FJliU5eHUrvqxu3bxduPcpUOU0dIrMozXS3jwiiW1
	XEcQkXNBvkiVyLVPtN6TaxU4YH0e2EEze0FvrBTiWK2GHQwFwyZfYhHELtxOHA
X-Received: by 2002:ac8:5752:0:b0:55b:a8ca:b468 with SMTP id d75a77b69052e-55e38d66470mr102836961cf.52.1796551859319;
        Sun, 06 Dec 2026 02:10:59 -0800 (PST)
X-Received: by 2002:ac8:5752:0:b0:55b:a8ca:b468 with SMTP id d75a77b69052e-55e38d66470mr102836811cf.52.1796551858911;
        Sun, 06 Dec 2026 02:10:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c39dac32f5sm45640e87.3.2026.12.06.02.10.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:10:57 -0800 (PST)
Date: Sun, 6 Dec 2026 12:10:55 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Subject: Re: [PATCH v4 08/10] drm/msm/dp: Add support for DP controllers on
 Nord
Message-ID: <qz5ku4sw6tqmqigwcwohk7roajrcwbugo33eummvno2r4tnts7@aap5czd2um6p>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-8-a899d23af07a@oss.qualcomm.com>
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
In-Reply-To: <20261203-nord-drv-dt-v4-8-a899d23af07a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX7u1+VA7u2pKy
 iZtKK6XCErcJmUmyXADDOTTnHXfbRl2IryT1r8v0LnhQIo72rPpUvRsNR6S0WUxhA5NrrWYvMr7
 DjFsLn13yw+G5B4lzMPq1IgSToBw1TI=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b1534b4 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=mroxFQsm661iMlEVpzsA:9 a=CjuIK1q_8ugA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: WoqsiEJY6Kc84fx3WCOppVKGcqvWh3fR
X-Proofpoint-ORIG-GUID: WoqsiEJY6Kc84fx3WCOppVKGcqvWh3fR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX6+j9tzAavxJY
 fb/YfaWok0APGTuZ/5Vg7vHiiMkZCI+jPulhroekqdThV/yRmYR++Ef6uBEpRHMwSQpeUDBbIgd
 VYoiU8AsCK+i1sIlEP3+q0OwzRxxYVhm0EchDaEaLL9A/5v2tcwEqCJ/VW/NzPbYr+D7EwO4Oah
 YzafYGmXu5Zbabl1Rjwh4RB4UIqbyd8ZzrAqEIhoJxphsqbJ6ZVnHfiXb/9nzjddwewRW6Qwfb4
 6cv0CgqfMpMFxZOXY9gs8O+Fp9H9yNkFNvITgAx7JrNvQ67YX9JWOKDHBDx1fl2BLjbJMR4znuZ
 tS9OQv3ojzel8oWKw0JvUMeT/nDdN5RUiY3jMP+q7QPfCZlq1MKQujuEadis1i3zxOhOBXH/5k9
 V4YvzB4YUSgcslu3DcMNTvqyYMgH+MgxLq4TP/z+x8EB5tde59oWrf2vlngGL/jPkAQind7rcoz
 HbdAR9BeLPDOSH2iqEA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033

On Thu, Dec 03, 2026 at 04:06:18PM +0530, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Nord has two MDSS instances, each with two DP controllers. The IO
> start addresses for the first MDSS instance's DP controllers are
> already covered by the existing SA8775P descriptor table. Add the
> IO start addresses for the second MDSS instance's DP controller.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/dp/dp_display.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
> index bc646d172abe..8b1b01af11cf 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -108,6 +108,8 @@ static const struct msm_dp_desc msm_dp_desc_sa8775p[] = {
>  	{ .io_start = 0x0af5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
>  	{ .io_start = 0x22154000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
>  	{ .io_start = 0x2215c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
> +	{ .io_start = 0x08d54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
> +	{ .io_start = 0x08d5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },

Keep it sorted, please.

>  	{}
>  };
>  
> 
> -- 
> 2.34.1
> 

-- 
With best wishes
Dmitry
