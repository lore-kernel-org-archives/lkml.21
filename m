Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551704;
	b=XP8QlyioPH0hogJQjpJrs2jMO8NfH3gDX4vPOC51Motdup6Az/jsrgkKxQRCuTboyAov
	 ja3FoMh9719ui8jJnG4bds5PaGtXIIuXSOqaMyPX6A/TmUlDOe5I3vm85uYmDvI/4LIaw
	 hLp/1PcMKTUu6IyyVFQZ4E56TBVgiFGAoUBNet2WtuobrwRutkHRnSTNlEmI3DmVYY7og
	 xBdFrS9LYlvPN9p14Y2ElK7PpR9tecD0BaDJv7ESObJ+XverXoWr4XDxlAezpF8qZ5/+L
	 iPyW9Hi2TSFGqIr4caK7Nq1uVdjK49mHGj26dWsY0RqucoLJVxLK9+YqJWV5whfpyOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7MbRIz3LjtRSyryrOExXlE+kBpRrwcrHRPI0tzoHPgE=;
	b=x4g8h4C5NgWhk8wnbpNKayaEFzXzmeoV8WJynIsOdGP8Kn8DeA83Bo4fsP8MZcV7JB4b
	 Oh8O9ftvqJEOpEHLHsThAqcQi3QfG+t/T4VBQ7etS9+ffP3Er30Nh6AeTBilss/TOPA2k
	 +eZvSVI4G9BeVI38Vr4haOzbf75joreq59m1z45TOBBS6E9PmJv5BCozejnSbAhYDvcnn
	 Yzsbx2og+IqiWmbVmtQ2/Feg8U/YMs5ZCN3X+ZznWF5m1oRh9u1I7TDoH1aLLOVeVcHaS
	 VvreB19/rGyrRipqPPnk4LNSixGEOlKkPJfQB/smtwj0xSzsL/4GnoShSSR83Ix1ubA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ib/Jtz02";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NC+smT3j;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72742606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72742606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ib/Jtz02;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NC+smT3j
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66aoCR2202796
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 10:08:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7MbRIz3LjtRSyryrOExXlE+kBpRrwcrHRPI0tzoHPgE=; b=Ib/Jtz02Z47NOQqd
	+k8JeqJ12j6Fgs2/qReZ4Lh68ALgpdtkZCK+8crmPP+NZw6Lz0zgG+5zYSscAP5J
	ZVrxEMKffwwYGHXP+hwAqvdx1njXr7mnw0ZSzvE2hA4+nacz0dGygfeYW979wAZY
	p8Mvgn9V5nFwAKySM06GZtlqlqCTgdqQKBA/ScdqQ2fCSC2jmp3JoSagE8YMsZu2
	rPR4cEUgeFVwsITp8I2m0QD4uteYdIi3R4zaJcDiBKS/+HggKeDav8DVi7nYzjL0
	WDxlbx9RoWaHPpTQnHBoOmDZ3WKbJCZshGw18YXNKIJmbhFFevQGhlJjb1VR0fye
	igdAtQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshk84u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:08:23 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f26dd2165so651791885a.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551703; x=1797156503; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7MbRIz3LjtRSyryrOExXlE+kBpRrwcrHRPI0tzoHPgE=;
        b=NC+smT3jfm0ABBI3gFpqvDz6LlX1d2m+icPRrwjleUC90++GarikYlYR5z/A/y7oSX
         DVrV3Ti9PwIDQT3R0c6qBE8roLjJVEnmvePV5OnikGTxSzIu0J7P7kX3wnBvOS7N15fA
         ZblE2VZ1Exh/Hdg7NhESSLQu9vnrH9Qj7CbGUg8f63xaQy30lk8UhT2Ha4BgKXUtds7b
         fa+rOqaO3nCTWBoJnA7dJBg2VzF7RVrHepf7vNxX5KpQfJKPWEfaVhpzeE3ruvEN7Xdz
         BKVIZ4oljQa+RZY7jqkDazHWwHfog+wWy3BGg3weNXkjwWDgSMUGuUIMjvtKG31fvBhD
         x6Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551703; x=1797156503;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7MbRIz3LjtRSyryrOExXlE+kBpRrwcrHRPI0tzoHPgE=;
        b=JIzqGQlX7wICZXMHf8jR5mlZ5f4Q+kqUkp/OKsu+H2lOWvCjw826Z/UW7yWTPlgXr5
         Hdv+Ro767xrx2/7FiJ+OXXkHRyMR6CQPyXBAvgBrtje+2Vv6yBhor5AKudw1YLmnCwDF
         yDWSodc+lNQ3pS3aQULwovZ0xskR8BKNo2siHdAswl/CVR4P1pkpXVrbttSavhuCDkC8
         d6cG0JmnrGQPjZZ2f+gMIPJbPH9H1PA8K6q07SsGhEbzXxTlyz/f48YuwTynnTdWYaQR
         HLgiCeoBFtNPjjfPsPbUHTCXMfyVsJlQgz2pVRJJfy9q7NxH6bqEguUbecrc7IDalPny
         7HCQ==
X-Forwarded-Encrypted: i=1; AL+hErGW9Lewzmk58kVfdSrYLxfFf5tPHhJEgBa39NsRj+kGwJq7l0ssJMWXhipKTs2hImfFUfWqP3UPtM8A4k4=@vger.kernel.org
X-Gm-Message-State: APuU4Z92jwgbpr4OuUfU8MOSVSXsBd1kxg1hYk2ViCY6pK9rRQN6uSK0
	I2PgMxyFWdwOMN9moX0z+RjIavcrtVCAMFaMu5TE3iJFr9hBgEw2wc1dXq6eH8iDch54jTUMRmD
	2B0Ts10Oi0XsiKNd7f547pjejXwPnPPyWkL9afJtiFf2WrN8oBPG3IYvPMR/JMkyjth0=
X-Gm-Gg: AZFdTZdIcJkwBI1HgYDWowjNXYAGtTxV1W5UAWrs9ky/+ys7e0huC9/cngMVsBKyKzI
	dXqZvXzUlH1luIIj5dUAi9YKBkPsvOeXTB+UiKXA1WqOJoprUn0oMN+quZY1G+xYaLIP9z0fe4F
	WQQ1PoamSauzeKljO+3LB5Me0zGmtm268A9WaecKD0enpeqheVhfJ6ie5BhTitZ5rQ3Rj+M+DK6
	BTPuw1vdqCH+qedBpwC/Yj1dKB8y/lKtSDQbhDjDk+qXtf1rSY2a6vGi3XHFn1d4SZbR8h/lffu
	LANtn+iK1XBUcf6coUD4K0LfGWZs6PzGTPGAT2JNy26XfFCMQBUiHfNGr5N7sWaPVtTMw9eo9Wt
	K54GocFnY7R0yQwHCrkaOIWSgpTDD8NJBdr0z3VDx1idqS4BKkBT3/yqynAnXRqPA+cGr8Q6KSd
	pHIse/8c/BmoKf/G3ncrqjBccPt+G4Q7C3cEnSSzSbORLLIzGUj4c7GVJ1JVeD
X-Received: by 2002:a05:620a:8013:b0:949:64c2:1630 with SMTP id af79cd13be357-94a82de8753mr1113428985a.47.1796551702720;
        Sun, 06 Dec 2026 02:08:22 -0800 (PST)
X-Received: by 2002:a05:620a:8013:b0:949:64c2:1630 with SMTP id af79cd13be357-94a82de8753mr1113423885a.47.1796551701825;
        Sun, 06 Dec 2026 02:08:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b01f9bb0c9sm6808771fa.24.2026.12.06.02.08.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:08:19 -0800 (PST)
Date: Sun, 6 Dec 2026 12:08:16 +0200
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
Subject: Re: [PATCH v4 05/10] drm/msm/dpu: Add missing INTF_9/INTF_10
 interrupts
Message-ID: <sm7gng6nt32eyhpq3ocbbwdlbjajxeik3lsdpmhhxzolauhizm@xetm7i5jmcp4>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-5-a899d23af07a@oss.qualcomm.com>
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
In-Reply-To: <20261203-nord-drv-dt-v4-5-a899d23af07a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX7xDzI9bCKrOm
 PUXrXee4r4WUiZ/sRMrco6UakSaPhpilQ/ahKQep0eHES3ND7JoQRi8ocX6tZsLPgtXoQuSFNjT
 iKE9cQ95aG1X/5b7ByqVYSyRm/zjJ3Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfXyremrXTO77JL
 8+wSMb8fy2VuPpT5n+g+5Pxdtkq5BMe2dom2rv2GMg5NLw6KKXe3yD37WYh8CFqMSPp9NTsxOI4
 7y7Bi3ehSG9k5nz659k/GwbO7e+26W2T0lZ04HoHTdmdjuY0fN7o7n2Rw/Nm+3vPE7ZtS+rc5JV
 Z2d25aiu4Vw88Te980TYXiuEQ6zY3wU8jqNzRzy/x42L0GMFh8SgHgWz0WrGGBWVuCiQXou+ttX
 L0S/f0SpxDhmRP3ppsFaVUj2jrJSBtRFr7e1S5owyBHhUMHgZP1Q2jJgbhrm4Eztf/AcbGywMMQ
 ERIWgVUR2Emr3vbD7BLIAVxuKp6U7Y/9ZR9yEcuzpfagc6ZRx72KWdx8AVOuWaEimWkgLULB0EM
 PUCNPjxpznzWm3aLKjxy8wZMrwJJmHtaisOfs0E0UUaNPqpr9GzmHemTajweZFFjOp5AXNIyw7H
 NAwGYwRRm2jLulz+gkw==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b153417 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=axwNCnHJ3kynPT85DcUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: ONXa5vimWpxXrM4RuQXDqa7vKPY_1h7y
X-Proofpoint-GUID: ONXa5vimWpxXrM4RuQXDqa7vKPY_1h7y
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033

On Thu, Dec 03, 2026 at 04:06:15PM +0530, Nabige Aala wrote:
> Nord requires INTF_9 and INTF_10. However, enum dpu_hw_intr_reg relies
> on all MDP_INTFn_INTR entries being sequential — MDP_INTFn_INTR() macro
> computes the interrupt index as MDP_INTF0_INTR + (intf - INTF_0).
> Appending INTF_9 and INTF_10 after the tear entries would break this
> assumption, causing DSI tear interrupts on existing platforms to map to
> wrong interrupt registers.
> 
> Fix this by inserting MDP_INTF9_INTR and MDP_INTF10_INTR before

The commit message is inaccurate, there is nothing to fix because
INTF_9/_10 were not defined. Please write a correct commit message.

> MDP_INTF1_TEAR_INTR and MDP_INTF2_TEAR_INTR, keeping the sequential
> block intact. Add the corresponding register entries to
> dpu_intr_set_7xxx and dpu_intr_set_13xx.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c | 20 ++++++++++++++++++++
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h |  2 ++
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h       |  2 ++
>  3 files changed, 24 insertions(+)
> 
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
> index 142358a105c5..7b8a04f8d209 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
> @@ -27,6 +27,8 @@ enum dpu_hw_intr_reg {
>  	MDP_INTF6_INTR,
>  	MDP_INTF7_INTR,
>  	MDP_INTF8_INTR,
> +	MDP_INTF9_INTR,
> +	MDP_INTF10_INTR,
>  	MDP_INTF1_TEAR_INTR,
>  	MDP_INTF2_TEAR_INTR,
>  	MDP_AD4_0_INTR,
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
> index 0e65bf5ddc4a..7eccb4d2c65e 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
> @@ -226,6 +226,8 @@ enum dpu_intf {
>  	INTF_6,
>  	INTF_7,
>  	INTF_8,
> +	INTF_9,
> +	INTF_10,
>  	INTF_MAX
>  };
>  
> 
> -- 
> 2.34.1
> 

-- 
With best wishes
Dmitry
