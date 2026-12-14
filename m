Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255589;
	b=nzql1ftrBZVuzjsOOHE6ijw2csKqYCIBE9U6ErTL4ukUB4xxCSbWrVAYbeBdBxZuIVkX
	 cfyJNrZBIH1RrXGSCHK+1vzJhiOrtB1l30POvj4JF1J4LMyYZclrarTav/ppK8fer148T
	 wF5fy0Hug5Q9Y/y7/4GluC5c6d46SZHBtT9QCQ2ujVrXAzlIX+Ugq7z9hp39kwLYJ9fTD
	 zoaNaVqiqepXqpnUOzdze0L+Ilzas5PgyHHmGTJgUNbP2G4pZyhp8et6ylSlc4hBRb7Gq
	 aR9RaViZECMwUyp7VI7imPotvwATDUpQtOSSy+8Ml2JXgym64xiRTgL0jB9FW9ECeCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255589;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Mj0PwxT3mKQqV9WGs2BFzJgwmsFy182J9kFuopYR2+g=;
	b=Pq0BwUaCjbyKixND5qNPzMM3gbXMHBJR2Vrc8SLMdo8yrSSZur4AGK0wSOPekiivl2Ws
	 XanJo4yRjLEvlrycX98urDOZIBzomtGcGQOwrXzVK7vdenqhPQ/k/TLWn0FqJs0HMVJ6G
	 QBUk1l5E1XBZbc5fwVHoCtapCQKlims42sJ+caJHzLL0f49m+dxpgFDPHAzXL2yA8MCrD
	 XhWSndp0No1Ss4qefC7te+gkU5HvA7qvBFPeAU2Ithbb4JXXqFLm0Ds73C2UtfTfabylx
	 ug1yb81LehH2Rlg4GJ5hUDGO4N+NOlTlCiqdll1Je8Hba4GInMhcRksEuE347o9z8FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hBhSqA0X;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KZuV32mi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2FD8606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:39:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2FD8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hBhSqA0X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KZuV32mi
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHGiA1994965
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:39:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Mj0PwxT3mKQqV9WGs2BFzJgwmsFy182J9kFuopYR2+g=; b=hBhSqA0XIWXY2KHd
	R/Yt0mhzbF8sf3mDWoFMDZvHhy9TBsbustk00gCLjsAb+syDdG9rSwjWP+pbhu/C
	ns58hhul/b2f0fpE4/c3I78aKtQ/BMmVxzRPeAexiiBLbjUUEESfFRMhYSKPJEUy
	FTUXpy/si1qr7Zkwl9i0LLpxTZXH+G2SPLwifX5+3p49H+1KuJtiPey81fuiO+Om
	pIaeKkqfnuqnnCOX5TAe4zAr2+ULO8foKp5VPTWGgzwPRJBsW02BjlxdhnumQcNR
	DaeMfRw7xPOz0MVLyZ7qbFUwo7XINoYzkM++mSpmmVDZwcJnMdULRXXQg5dGmyCm
	1z8Zow==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw175t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:39:48 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5476f5bd009so13165751cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797255587; x=1797860387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mj0PwxT3mKQqV9WGs2BFzJgwmsFy182J9kFuopYR2+g=;
        b=KZuV32min0pAKdZkgya9Kn1+zMHctO7AkF+c8EIDQk3nle38HzcHHScevoNkXfmRW4
         A3skFHEdUUJvPEBOZmuj6tCAyJS/pFukdjidLkWgHop1y/UWis9OllnDDKFZS8LqquHE
         KKVY1pE/0fnvDHH0wFl+VuPJSslU9Q9Clz30lHdqyqa9flxKm4VJNbWGamfjHKdztYSF
         bO2lD39rDNwD5XfWRm/5S+0QZwyyqnR79Q3VPL/Qpik9DX9dUoz7xZb6jRgCrMmed/aE
         0TojWJLOqLGqiZ69oqj7Z4Uv8pExoik1NXDiEZrTl9dGaaquJ419RbQfEI7dCpPLq/oZ
         VzNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255587; x=1797860387;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mj0PwxT3mKQqV9WGs2BFzJgwmsFy182J9kFuopYR2+g=;
        b=PiZ6yZKe4GyB1NgZBWM4zjDN76m8k5iFhb+FDBseUZShTQzbjQ6sj1xPnYGeRj7Yqo
         sqNGyYDBL/TOlvDjOtZ/wdGJ9WKc4DH+mjy2WC9RJ5Q46QBT4qW9mXSPZNRf/AmMRr3z
         tlERdwrcyayW6E3MsfwaQeIEm1WF07XpknFs/4JLkQQLOtlVZqD2eV6fGp7ZZP8pJRq5
         mOXH97V+o/x17gAI0CJEX2A/YO1/7c9iW+MOPRw4lxqtWvqKtL99j7umreIMbyfX5AbA
         2alTxkjW8khxfAuEbYBsuKiqvlF4WRBkC2b6ydb2f8QqLJf5OVZxslfo9dBIbxnbmbjq
         VMcw==
X-Forwarded-Encrypted: i=1; AL+hErENdQ5NRMLMb7RTUL+7AmD2C8AQ242Aa7Gi+Gl1+WUQLkRRolze4B/gpKOJhtfWFyCMOMXxVmbRsxdImaQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LZXoVpIf2/O7TvxqBAClu07nbtWPC/4DoqQxmqD9PxnbJlVBN
	Rtzn8dytNGd/o8jZPpH8D5z5BRS7liMnrpT4QqkD6YtONjZjy03/7qcZHXgODDtgGJ7Ez8AXrRL
	CpdZOcMXOGGLGQOyv3HRvw1Cz8leHY9rh2XtFCC6snlCptiQz3B2SGPoWOKnOVbeDQkU=
X-Gm-Gg: AZFdTZcIOsNyaq0qll9E+cdYnuGMIodNR51Pn4cnXyWNwX2evGfEtMsE/hmN22F9VO8
	LR78+9tDf/20sk0OFsmY3J8efCLHS+DuVIH+pXwMiQC/X1VH8W5YjIqHr8fCXG5p0w8SFmQ0PGP
	XYHRkPWPuuUhu8to+vBaBojDR4qL88SSNef8iRoRS9oGGpwUIw0/YrMn3NhXxaYY3WAI1lUbAIF
	DWlc58Yr71ORWK93gLdte3FChHlItA6QJSjHAEFyVuHiB3XYcdHxJu2PHG1n/4x8I24BR3WSZ1a
	w1YznX5jpHTfbWE2kda+ip7X/hO7Pb3hpIacM4iYndQMrW9JOQnyRRnV/iEL9sYEltMj7Hi2HnR
	E+AQ2D7tjGGbcKGJFSxHqEI2QyaUyYstyZkKtst67lvegZMe/sznIE6k1dc60KEhsAhVU7y8=
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr176523521cf.4.1797255586945;
        Mon, 14 Dec 2026 05:39:46 -0800 (PST)
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr176522691cf.4.1797255586191;
        Mon, 14 Dec 2026 05:39:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acb9e0csm2054431a12.5.2026.12.14.05.39.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:39:45 -0800 (PST)
Message-ID: <02a962d3-717a-4ad8-90d7-ab4422de9f11@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:39:41 +0100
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
Subject: Re: [PATCH v2 4/8] drm/msm/hdmi: Add support for PM OPP table
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-4-844fad3d958d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-4-844fad3d958d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: EwVwLqVyTii8fx0VLBzHimuqbFYe2zR5
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1ff1a4 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=ILMF8DMdDITuNzN3PyAA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: EwVwLqVyTii8fx0VLBzHimuqbFYe2zR5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX5yl9VV5CtzUZ
 +gHCkhVYPRE2CWAVPE7P1avdPtreWwBCrXEY+k6ECybSg45PMGBX7iKNs/gaA/ApUURqn2eskVf
 O7jmLYeTLjQv5viSdMfI3ToOpeLXgRkhyfmLaw4e+YvhDaKy8KsBvkTkr+7uneNmll9uV/89HEW
 KpSGL/bixHDWjHSLFEBQviIv+VUYav+h54Jvl5HkwNZYbn2x+ssIYoBLBIyrNYYao0gbKJZgHTX
 Kj9IB73syD+wT6XW2oC/b/LdC6M8c25j+gHOb61aUpw2NgVd5VS767x7uaEwxN0tQGU1YG0R/oq
 kVeFHp0P8rUMkE3ScZCh1+C57lvkEss/nHmCG4+CTiOJALVi1i+BEr87GztX/cVMYxmhreqBAZ7
 2imj2RyAaOTc086nKnOCTmh60RwC2Ps2rCRDZXPz1iNk8RslU0lyHdKLj1dUP2nWpY71HEn4QV3
 xmqoJx+R2SyiTJm1X6g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX3f2AWhhO5JpZ
 3nybJRKhfydZNe4qh91yBSXDbHtGxE9tKKLL5cvjcuvLL0wndaZW+ayuVp+5nADgZhRVrkV0ZZ/
 Dvj6NGK2U4EqTwf8tA2jXiu1Q7zgs4g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140053

On 12/7/26 6:00 AM, Krzysztof Kozlowski wrote:
> Allow scaling the domain rails with PM OPP, which uses the pixclock
> ("extp").  This allows proper votes depending on requested HDMI pixel
> rate.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/hdmi/hdmi.c        | 12 ++++++++++++
>  drivers/gpu/drm/msm/hdmi/hdmi_bridge.c | 10 +++++++---
>  2 files changed, 19 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/hdmi/hdmi.c b/drivers/gpu/drm/msm/hdmi/hdmi.c
> index 6c41d064b440..ca3966b17a53 100644
> --- a/drivers/gpu/drm/msm/hdmi/hdmi.c
> +++ b/drivers/gpu/drm/msm/hdmi/hdmi.c
> @@ -366,6 +366,18 @@ static int msm_hdmi_dev_probe(struct platform_device *pdev)
>  		goto err_put_bridge;
>  	}
>  
> +	if (hdmi->extp_clk) {
> +		ret = devm_pm_opp_set_clkname(dev, "extp");
> +		if (ret)
> +			goto err_put_bridge;
> +	}
> +
> +	ret = devm_pm_opp_of_add_table(dev);
> +	if (ret && ret != -ENODEV) {
> +		dev_err_probe(dev, ret, "invalid OPP table in device tree\n");

ret =

[...]

> @@ -30,9 +31,10 @@ static int msm_hdmi_clk_prepare(struct drm_bridge *bridge)
>  
>  	if (hdmi->extp_clk) {
>  		DBG("pixclock: %lu", hdmi->pixclock);
> -		ret = clk_set_rate(hdmi->extp_clk, hdmi->pixclock);
> +
> +		ret = dev_pm_opp_set_rate(&hdmi->pdev->dev, hdmi->pixclock);
>  		if (ret)
> -			DRM_DEV_ERROR(dev->dev, "failed to set extp clk rate: %d\n", ret);
> +			DRM_DEV_ERROR(dev->dev, "failed to set OPP rate: %d\n", ret);

If this fails, we shouldn't continue

>  
>  		ret = clk_prepare_enable(hdmi->extp_clk);
>  		if (ret) {
> @@ -62,8 +64,10 @@ static void msm_hdmi_clk_unprepare(struct drm_bridge *bridge)
>  	struct hdmi_bridge *hdmi_bridge = to_hdmi_bridge(bridge);
>  	struct hdmi *hdmi = hdmi_bridge->hdmi;
>  
> -	if (hdmi->extp_clk)
> +	if (hdmi->extp_clk) {
>  		clk_disable_unprepare(hdmi->extp_clk);
> +		dev_pm_opp_set_opp(&hdmi->pdev->dev, NULL);
> +	}

Can we keep the clock lifetimes bound to the runtime pm state?

Konrad
