Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347920;
	b=DVsB2Kly8+lFbdKkeNu3fqmFbF8uBylSZj3+bS2bSjobaB/kly0MSWiSY2pnUXmfQLcn
	 7K+1KIDcVjX+RZ2Ps3ucoaEhPsXYW1qSZcM0j05Avi4pg+TDhZWPvG2EDpuxmHdbKpVTf
	 Ktk1ZNWsMyrcBnlUI9kiz1zrusmae0PTgzklz2wQEVPvQSey1iKHWSX+0+HN2UJg4J5oT
	 VPT95LfJF/JDm0LFUCYfQtnVq7wphSkNt+hw5Qxb1fF5Gtif31vdnje8tuZ3nf1ah5isw
	 o78U7BJCpGBaQYwmk20VSYASiPcQhl2fwJ9sf+7kBZ93J3ssBSRxHpFUOH4d8HeShxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347920;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PqbckTJEYvPZhdpeWYJjcYVo5yGfCBylO8zkK5xuqXU=;
	b=BUh0V9gIqaJuZIpkArtd9CxcNC2YemS4AUKmSgv8YhFIpbrV1sEyQsUE5JPX8MFIZF4e
	 xipKyRR7c2jUvVloUZ5RNdbBMW09UwpfYRRZgdwi632SWWN/kF025fE43bH4w7/cxK9xF
	 PrExB0pT0GB81IoBmmi/2BW3gdz+vdBzpcfk0ENnXHJLeKLkG2gZ4Vfk5/6MybqM1UGv4
	 9OTwh1ZUD94c948aq5n9sZWP578PYDlVtPsVblF0qql3c1acc4gO2WwrZ624u7Xk9xsyk
	 vaTNvMFCvK24f4dVWMwo5Mak0a+XPt33ftCx8+HiYiXJ7FNRnTKlP3Hn3w1JgYDg33g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="mr39ML/X";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OShhJNF0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1807760A3806
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1807760A3806
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mr39ML/X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OShhJNF0
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFF6D0x175516
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:18:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PqbckTJEYvPZhdpeWYJjcYVo5yGfCBylO8zkK5xuqXU=; b=mr39ML/XSHDQMhSf
	eADw0O44OH1/su86ZY2BNhXrNBNIkj2xUaAZZif/9K/vdDl5Z3SHzdT68J2yKqpP
	96RM2dvJmojB2WbVTHr13H90FxdmP+DR8uphCym7nrl1oOUGnI/6XpfbUJVmpqp1
	Um+VuNlD+Q+9+hHF470lYnKVGRX+7E3z7GNaqvOJc9VUvU2djhpMezcLsBHHuGCV
	b5X/4n/sMQ0Or7Ep9zLEdpSEIXpl1YVzi/5JxToUlj2O8iDpsQJwmenz5omR+a9D
	RDZ2gRWT+lGJ9VbkQG1IPwgkypXNU1qrPw2cgpRpc74uhm7QiLpD53ibgSRSF3oH
	nJpOSg==
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8r22s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:18:38 +0000 (GMT)
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71dfcd9fa83so71438eaf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:18:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347918; x=1797952718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PqbckTJEYvPZhdpeWYJjcYVo5yGfCBylO8zkK5xuqXU=;
        b=OShhJNF02m73R9UXx8Si15GdGXlKRxeq32trSnsuMdQv9AclBDIzoMq+DczcM2z7Ko
         K0RGgCEURVFAVfRmti8KNSg3gmQgrUMa3K2bb8+BousWoY+H/l0KrBb4jzPN/3iarG1Y
         MTMHe9qvYHMy4MtkaQG5rFRl7yN4ZyGnkjgphx9FW/GXTPvx6N8W6vB/RaAxlgeT4uhf
         UaJwKxuU2Cq/xbI2qX+GY/5UwIQes9ZA8UYJ5xMXu9Ug+mGaoEhb/AwXN5ezwAMoTMJm
         sg2Ei8399RUOOcqs+h3DgicdUfhUrlifUuI8GRVDewG+xgt2ANAmUp3VxRJZwnaRdqry
         41LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347918; x=1797952718;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PqbckTJEYvPZhdpeWYJjcYVo5yGfCBylO8zkK5xuqXU=;
        b=IsR60uIRl/FntJyur5YxvRPRVim6HlZ3mm4YHDSW823aEIoKTfWqPcIgUrmWF8iYLu
         E/dA5Q5NB3JOCGz2fSO6T6jIxzBgTAoa3jv/nUV78VTe3An9ECwpTV51vYIZOnram1eL
         IzhLWEA59J1jtAEgN0HQqj42FpyPJOjbekKe6SonoerlcOQIQuPXvdTjlSHN9TNYHgDM
         U59RRlnoSlr2E6JtoarltDeFyfYn4nS9aILEufIkg+peyQ8InlXbBlASJjvQy5Uuuwkq
         TrBYososzAeBic4ljNXwqxB6eEjZu/8q2KNpLo/eF+ZqaxPEV8ZRzZkXyumPCoP5bTmr
         N8aA==
X-Forwarded-Encrypted: i=1; AL+hErE/O04wWzru8m6f0SvoHyznBAr+GyIGnPMj5ex48iV7Rx9tH75y9BZ/hTtLea/DOj7gH/tlSra0QeRJerM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIzox8cH8YxiF84KWkcXJXr2/UzW6CoMXvYeAWwB00fah90P7R
	CYMtGyt0GBPt/j1i42yjwlc/3a0ZwqV+igKm1AsjYGDc4QgC/vnHwwCTfOKemZOTSbgZ+CSigL8
	ovcx1uOINTIV4ER/c4SY/J9TOCpmRUduTkjQJhu1YCBpdUSccPg1io8gEa0pEhyXDuwc=
X-Gm-Gg: AZFdTZfE4sfVU6ILyTAQgeBs2uiGN3m3evXwC635FUR6qzATuXxJ6yfeoU5/hKgraep
	gpxYZZqw5Mtn59MjXLdBChyGFfrsNZB5ukjVdFSMxMClbs5cWOUuYYK4RqgwUCHs69X/MHx+Yp+
	m9MSyDDXsToqHXq86pI2ydDPWZAXUc9phxpSJMJbGfSj38aE2EmjfzXabL7D9h+Blh8oouYpHWI
	sdsfBgmdY0zRod9HOzo4TiiLUUp+Vs9g68PgoSjWOwBc7kFAui4AGMxGvJECozRddeQsKRBDGKj
	wBD6gYBqLhOAymzkfKy3sCxKiiDy35Cs3ZcbWhs0ODbyV0wLp6dNvPY9iy4nQcps26kKLOiZ//o
	4HMA4lBOMoh5iPZGPslKQSooigquwyxT/tMxb2DH9eyAQ25VTQNuqgT6tYpKweG/81OO9IEY=
X-Received: by 2002:a05:6820:a1c8:b0:71a:ee8a:5d26 with SMTP id 006d021491bc7-71c52873cfdmr16434162eaf.0.1797347918268;
        Tue, 15 Dec 2026 07:18:38 -0800 (PST)
X-Received: by 2002:a05:6820:a1c8:b0:71a:ee8a:5d26 with SMTP id 006d021491bc7-71c52873cfdmr16434095eaf.0.1797347917621;
        Tue, 15 Dec 2026 07:18:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578919fasm72347066b.51.2026.12.15.07.18.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:18:36 -0800 (PST)
Message-ID: <3be6b24d-2711-416b-a378-d87bc023fedb@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:18:31 +0100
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
Subject: Re: [PATCH v2 02/17] clk: qcom: Add Hawi GXCLKCTL support
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b215a4e cx=c_pps
 a=lkkFf9KBb43tY3aOjL++dA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=Ga9M1qVIIShf2dQ37SIA:9 a=QEXdDO2ut3YA:10
 a=k4UEASGLJojhI9HsvVT1:22
X-Proofpoint-GUID: TTrKSzQZ8N5_Ief4X7JoZ7QsJkPDEq8l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX2QAKkL4XneFi
 bvGoayDWdFVISjOCS8XZIztCBK0215TATqwUeHP3uTr33jBt3GSVpD7BYDfKFm+ukqz5ILk9gQ4
 Zf0Mmxc3JhliAsEz/I45hyBTXI75yxQ=
X-Proofpoint-ORIG-GUID: TTrKSzQZ8N5_Ief4X7JoZ7QsJkPDEq8l
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX7HSvvYFTgm0l
 rabYEMcMDTBepT3owthzySTf/Ko5VpoLwL2bCh6Elu91FAyyLRM/mPJXf906bGLNZYNAzvtmtDr
 dazo9EytPu/YXa4nr6DFiWwD6kfkq9T//XG/Hp4xttui0ZDtJxkZW50GqmgcjxxXX4awVJb1zjs
 5RzghyY7guxxXhgRhIJSzXu88M5khcYn79U1uCAwcbG64CyRAOg3M0E22iwoJb3tD25Vw2sLBMz
 VLMdcb214H7EXyP8i4zPjXpzpwWLxVq7/nm0PL9biTVAnThF/PSWK+VxbSDGiW2MkUVWqSkH+D8
 NCLWpbkNkkAxgK3/d6DHcp7daGNKh4lKE0N9MGfLfoiLpfVrfSaDWHgRshCvTv09LaqhqdOLPMo
 fy+8nvSzqDsT5pn2TSNFHcJ4mA1MigbPXXRAyywlQw4UDV26MYoZlXC6eBANQebhxy8FDDPS1IN
 eOChupXGp6Ds8TQ1NhQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> From: Taniya Das <taniya.das@oss.qualcomm.com>
> 
> Hawi GXCLKCTL has an additional GX Malu power domain at a different
> register offset from the Kaanapali controller. Select the Hawi-specific
> descriptor for its compatible and register both of its power domains so
> consumers can control GX and GX Malu independently.
> 
> Fixes: 96352d319e81 ("clk: qcom: Add support for Hawi GPUCC")
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

[...]


>  static int gx_clkctl_kaanapali_probe(struct platform_device *pdev)
>  {
> +	const struct qcom_cc_desc *desc;
>  	int ret;
>  
> -	ret = qcom_cc_probe(pdev, &gx_clkctl_kaanapali_desc);
> +	desc = of_device_get_match_data(&pdev->dev);

Since it looks like a v3 is coming, please add a 

if (!desc)
	return dev_err_probe(&pdev->dev, -EINVAL, "Missing match data\n");

below

Konrad
