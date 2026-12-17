Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515175;
	b=T//LWn9sGtaxDtlIq3UWv8aDszMfsJlPvqNRFzS2lsKd1QRKZi8nVfNJYDtDqxw6Uvp7
	 z25rK2ptHIgaDmpQgvlVNsDeLLl2Jayc44OiWEGDQRjKDgmANB0NF8AmVzE4YQeNXUSly
	 Z1WO64s8t+zgecnYOUhmcq3IvbvWD+RTMJ0CE9LDIWV4rIsGS37fz3niL/cwgZn8cH5ug
	 KgrC33s6SGoMwyMH9W0+b+QXxQaXapYASN2QeCArd6bX6ZgQ+8PcLz2c04APxstPvV+CB
	 Cp66WNLc4CtrBr+5p+Jj3lqxci7XmnMx3fgWwI6Mqzbw68w1w7AWabb5nSfG1CJHgLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515175;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=J7AbIdEfh/OW1tLa30hB3V6aWPHXwROIpXt5FnTk2MA=;
	b=R0Nsbyxbcl0h+Sj934csBgcvWb/XICOFX7G0hPy5NZfTlC/qRHILXPPXRJA6Mfwgc533
	 D9+DxOjHnc2ng9fYprZp6Zbi9X6gWYnkZcEtLiV1XOjzs7bX8+ZQB+znEGTXa4hQR3ymg
	 RPYRq0Hdt07bYQUqsvktM3vDh/wI5/RjWr1FL/PupspN4aSQE4SKgCRvdYEoO3Q3ezEiR
	 EuXsyDPifT6TrHBoIerbR6+YXtheA032bSeW98T32QOzEDgyLp4faQA5HE4b2LC8B62ql
	 gphyp2h0KP6viMkyF9M4HhiOsJCOeG5Zp7raiLAx4XKc1mcoq9a79y4NLt3gS0ZLZmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n3gC8syz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ep5nHc5r;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7814F606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:46:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7814F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n3gC8syz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ep5nHc5r
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBR4sY3290145
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:46:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=J7AbIdEfh/OW1tLa30hB3V6a
	WPHXwROIpXt5FnTk2MA=; b=n3gC8syzIWHFxI+7ETJFYE+GzCR4MCnOvxIieyJZ
	0i4XwsxRBRdRH4veEVqqspO1Cn9Ti5iViLqwnJC5Zf+GNVbtGRvDnK2gA1jQ2cal
	H1eks58qIdolX9MHoNiujMfXk+djjXl7ANpqp4UVp7mDYS03xaJ31haGtrgiRkxf
	es9LDYhqHgP4TayuRTKrN9q6es3/PCgDUM9w8dWTmvET9C0CNJKxy35wDbvN3T3e
	froVKcUomM0+aAbpPqvdH3j6SH/YJopWXRG0VGIBKYfm569kgFktyJDptQ/Lvxh1
	26kxMwjcogCAsblQlWO/q9r0TaLvg4tbAqrG5JnNIeruUw==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yhex5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:46:13 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f03e1a0f55so485876e0c.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515173; x=1798119973; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J7AbIdEfh/OW1tLa30hB3V6aWPHXwROIpXt5FnTk2MA=;
        b=Ep5nHc5rjHdIPCZmoOJpuCZsB6qVoD1etzEMtpIF4bKO9lR4upY8QfQVrfHxqy7cEx
         wI7ra26PRq2b0e6y2WPla7r5IWFooT1g+iW8aNHFejAhEwcFY1I49KCoYBoQl8VhtU1X
         M2b580FxQTNo+hfsLVhX/YO6dTwa1k1kWO91vRqn8E+6oPI+PUv/FsgBDitVde8Up77u
         AE95oyuaPUOsXtZpfyhTMQvq4kvIwzo6PDgR2TZjXeRL2xNTbYAq+xQuk7ZNujGsRDD2
         CYLgsihfZ7Yq3j1scvhmvJoQI5Ckj0Fj1Z/RiPRWXDqVoYsFugKWwztG5Rave6vP2Wm1
         TbKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515173; x=1798119973;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J7AbIdEfh/OW1tLa30hB3V6aWPHXwROIpXt5FnTk2MA=;
        b=PFnuT1Mf1dMoaGf47ccCY3L58mbUnjGVaj6mhmFBqz2EWAgtN2RASfB8HnTeqhHi5Z
         pYsYP1Dmqc4SWyRMQTGgPnLi+K3UQRWfcjfyLcgchom1wnrl3Q6g7mtxkna+Uv4Yix8U
         Gc+H6tiwgU1HMN61y5l2IQ9xNgnyktyF5Ytb0u9GmA9ZNDDD8TlAJ2V1xo1J9vjV+6tN
         FQPB+0Jh/8jm7d5Qj0erhvYQvqA2Wjp1Giylg2zUeyjW7dF2OpaKZgWu4YTsgEnav3zU
         yRYf3dvIl9QfLpp1VA7FHFA6pP8dNZVxu39Xb6a/PYItvgEN5q+MsBaAahbjXP51kMIp
         cpGw==
X-Forwarded-Encrypted: i=1; AL+hErF6PFAZ5/TSzhJLWbeEOqWj7S7k6jPbsQR+ytmqKvcE65vEOB3+/ihD0vgwVE93yMW/7yUSDn6wwOeGtrU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGn7TSuZI53ZewW4gjfxPn4+ZjP7pzQklzjBJupOWCNKRJ4vgv3
	xvpKsIRSSSXHWdf+dyDMX25TVzue8CvzHg5114DBxCwvmpkOUv5JYH37ly/QRXrEmJ7aGusd8Hn
	Yf76C4EEdTTJf1zOVAOc9IOj9lu9w+M85k6AAP3F+nQyD2W06qXcTrAPcZ2Yyq9pxM1I=
X-Gm-Gg: AZFdTZfotalO6elPrDjanapBZ4IkOY3VdUbDh6YBH6EYiIsrUBWjkfcruMcATcpisxE
	1zxqt5JGL0+L0ZabJu1JloSREu2e22cDr6FBmpjFSiaCNG4ys6IwYPKK02c8/aLdyTxRsgoH8+t
	L/OtMw6nUZIHZpILEKBV7Slk2lGQS1cK574lNIQqU7yfd2tfu7/IWqIjLi8GX2u1xS5dYmEKcgn
	48WKfgBTFFU/WiCPxhTThT0ObabZDH5IdmPI8BpIGvT/uvusrtNK1YaOA4osJJvx6Imk5QP5TcD
	8iNOY9RrLLnxM9EnTotbPtMzcm+rEqQGi1tllTHu43x5RPoVEc/hgXkGBtAPl7hT3XcS1HuHUBn
	sOUbVJM0c2jzoJ5Yzz6woarbxHpXCurTeJu0DrvPBPkeYPsSrFywL6E1jzlCeMbRsWKwgQBmAhp
	Og
X-Received: by 2002:a05:6122:e46e:b0:5f0:875:15fe with SMTP id 71dfb90a1353d-5f1bfb7d0dcmr714535e0c.18.1797515172592;
        Thu, 17 Dec 2026 05:46:12 -0800 (PST)
X-Received: by 2002:a05:6122:e46e:b0:5f0:875:15fe with SMTP id 71dfb90a1353d-5f1bfb7d0dcmr714478e0c.18.1797515171984;
        Thu, 17 Dec 2026 05:46:11 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm12569109f8f.31.2026.12.17.05.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:46:11 -0800 (PST)
Date: Thu, 17 Dec 2026 15:46:09 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 10/12] clk: qcom: videocc-glymur: Add support for Seca
Message-ID: <jcnaegmnnbq7wjuafhi2fafykpj3ugfjrnbbetklrz62yxmdet@szupchvxner7>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-10-9ecfc2684fc9@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca_clocks-v1-10-9ecfc2684fc9@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23e7a5 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=uSIwgPZ6QGnc4qaO15YA:9 a=CjuIK1q_8ugA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX4SF4daG75I3U
 WmQg9Bmta5w/vTUdVtEvhpH8JKZvh4SrAh2iQOzrO4V29qbigv+Tiv3/jqoeQWL/0P1XFIOf4t0
 BEHqnCV4vyTlzxD7BeBP8MNFrO1JKGI=
X-Proofpoint-ORIG-GUID: Fvaf3buUBitGbAN_XzBUeDDbKNoRZPln
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfXxzwo/2S7IAIo
 VaqL4m7GCEWjjcJPMyPZ7+0H7opJNvPuO+iZFywHebsrVkb9VcIPHf778R9N9KlIBeb7R6JKoPr
 lCfIyDjTcFC8lut/maUSdv2hVNLqwS0R40/i+rYWI0BOcs4plBPFcPPHfbgssPQEeYZYeo6VeVd
 8wQC6WWi2YzCnGBIMmUMfM1PQ6lJosnUA41VdBvbDmYNzi6bOhgwSAdC9JeWWNmIuOrRZMLbir1
 tqaayqLienrH8gNChzTR/PyYMVO83u1yuU0hl/2/GizN4Xo4MBFdYvVyLBBFnO+vmq3TaSb3ebR
 svQKro9uEPiaq1rvD4OwJcgmTAfyWG63aVmMqT9hP4gkB+oVc5orfdXH1F8Dvwipjn6YnUiKBun
 STvH9atVFjoTntZ1PWeL6zDy8goaBJYXjVOC7Jevhkj4GqzXsmctIF+kto8dA1ZBWIg7g+wZ3t9
 GK6LGO5nU03Q40iaMsg==
X-Proofpoint-GUID: Fvaf3buUBitGbAN_XzBUeDDbKNoRZPln
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

On 26-12-17 09:26:12, Taniya Das wrote:
> The Qualcomm video clock controller on Seca shares the Glymur video clock
> controller register layout but drops the MVS1 path and drives PLL0 as a
> Lucid OLE PLL. Reuse the Glymur driver and apply the Seca differences at
> probe time, selecting a dedicated descriptor.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/Kconfig          | 11 -------
>  drivers/clk/qcom/videocc-glymur.c | 60 ++++++++++++++++++++++++++++++++++++++-
>  2 files changed, 59 insertions(+), 12 deletions(-)
> 
> diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
> index b728ade0e3edbd65feb42d9c7bdc6a58dabd8c60..0db68115a9ff45f4818be10693f5d53a71363ffb 100644
> --- a/drivers/clk/qcom/Kconfig
> +++ b/drivers/clk/qcom/Kconfig
> @@ -363,17 +363,6 @@ config CLK_SECA_TCSRCC
>  	  eUSB2 PHYs and votes the QREF supplies of each path.
>  	  Say Y or M if you want to use any of these PHYs.
>  
> -config CLK_SECA_VIDEOCC
> -	tristate "Seca VIDEO Clock Controller"
> -	depends on ARM64 || COMPILE_TEST
> -	select CLK_GLYMUR_VIDEOCC
> -	default m if ARCH_QCOM
> -	help
> -	  Support for the video clock controller on Qualcomm Seca
> -	  devices.
> -	  Say Y if you want to support video devices and functionality such as
> -	  video encode/decode.
> -

And then you remove it here. Why?

