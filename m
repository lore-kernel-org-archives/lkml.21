Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797844880;
	b=rO1Dc/upgWdJycWB5vRZboHhwcc6zpJDY+5uNwLWDe3a87i/GtUsE039PIvrFRpNVbId
	 msmRVde/JYXguALR0PF1ubju56DCT8pbUV+OQ80nsnVNKU/OmWNBEHqJmXueuryvyT5tH
	 V9H6Qe5kkFqZ47FJ+LSrD6LMgOaEPLx0saz0WLCqQJAf1JpU5nD3/6Q9BktOGIuTmKEnh
	 Tgqk8TX7UNeo4bVspK0Hgm+IxfriR/8RUKdWzEhh+4tBe5xDBtyZSnp9PxNu44c08d2Zh
	 x42KxIxP7fTnBrad8mZ+aCf7Oro1AsUfhNUSppsr4+3Rvv6Cq+uMHPCwaXDlqy2XZdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797844880;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=;
	b=X30FQzhAH+xs25Wr3EmfK6kxdMNcCyVVEzTJaEV4o4gWf6pIFdBwumzLZL63UhOthTGC
	 j8fkt5hmZiEE81eoeDtEimQs15HMYKT2jIke00f0lXmxJDrCLbejcdh22iYINYmKzYMCK
	 kjJfY1jWANHvWR0s53NsSJA0bgsMYqC1vIL83Q9yHf3SehY46+iXTAZdXS76ddu0gousv
	 0BcMHxNGcRlhJMbXEUvjgXkkSh62I/xyXJI1F5uolywN12IoK6BIxisJoqYsMTaBumpGP
	 O7qyosw/NZ3S88wzE+nq2/T/BhXD2TSiTXP005AW2eq72T0qkLbBmAnx6JxNAU5PuGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IC3qfmLs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JjkKR1hj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC2F9606A336
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC2F9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IC3qfmLs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JjkKR1hj
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7p9iL2742471
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:21:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=; b=IC3qfmLsEzJ9thK2
	4Zg6m4AmAYihYx/ddHc9NJW1yVKx41Wi9vjWZ8uCY4jzJrZ8ItX04F5CdOwNnPMi
	d1zx8Hx/ctKszBvvCwwcNVgLjPbNOS2qQdi6ncCqt/eldngY6K/n424UCHSvzRih
	xoIwoevTurb1N32s3Dk64VJtYwHxvqWuoXqG7FbBo25f8z+3QYqB52DVinQuzIoN
	uCDfby3uZUgM3oIrOkLCaZrRuCz+ZkxV6KdoiRvOC7zIhBh8qFI4OAf46vM9+YgR
	TrdrhSo2+I7zCcjADQrDgw7Ypg4E2cjgR/cOrB7BW1xIbl2NCXFtUl7ACmHWW8Ku
	nObXYg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy188jyj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:21:18 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5608667b2e2so706321cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:21:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797844877; x=1798449677; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=;
        b=JjkKR1hjVARlPOmGiYxCJsmMEmD93cXaggmjX0S7wHfycS9qCgFoa7g9KBfXKlCgHO
         c6e+wFHVQ0FiNH2PAYbpGlAEN5wftuiNxh7vJCLisEbQ4OncC9VKYwVqcGMO9GF7Pkyc
         XGH/vEYRPkB2qp5bfx9BE1VHtxUeHeuS0gOnBhCQmXP8SDAIbVkX9HiRmJf4Ps83rTif
         vDWLHHKooWPabABtrb6aJNc32QJK7JXXYQXGqA/EAwo1IpFKiTcUS99h3VkfTJIC3W1M
         gQjv8kRlAtoCLZ2L8mJhh8S1cx6+3IMXFMWIB5DJfQFh3sWc/G6oXS/vT2+oh0UxUwai
         SPsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797844877; x=1798449677;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8U4WgWp2SXGJY0FNPpwUBPyOF1Yf6wrmB5ikiQskReE=;
        b=GxsiO2yQ8R3Q9Pr5prOW7gfHadUawZUAOCTs6E8+/xOGnFfq+dZQIxT9Iy+mRYKBok
         yx9V+XX4AsEKVkbXUV4TtOvx3sqBLQWP/yEd0WfWFinwTHD+X+gk+7XMKi3D0ISgQ+M8
         Sk7S3YrgcS2q2wt5A93FxewKgkTHLnWlEvSF0De4Y+qepE1AdylwwCMvpcUq3o8i/ie6
         HwcdgmLfuUcVZ+RERNQAsE+nR2Lg33dGUXnX+LjgXzmM49yutlpdKmpXqKbvVbKgr7FH
         RGG2uRJtW4pef/UybxtH7AxeFG61Rz+y7MG+rMSHBc1yupJU0L2/+ePB1pg3Nb19hciV
         pbOQ==
X-Forwarded-Encrypted: i=1; AL+hErGudr9N7Uf74H7xUuUU+U5iXit579RwxAvhGdEFO2MYQuS/W3Fw2P9bfGwPAqhFp+DeDD6xLkcKSUB5uKY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdZBc4wPErRsyyR9UfgS1OJfKXfMFfUS5Xvgp0zDQp7i/bg3k6
	SMgXVZ03/kkMOQknLYQy8xdmmt2pfMI7KCmKLlB7oZid5xm1z2B4CSqvAtiXkaB3POqcPLEybVU
	+vYIpgv2/jNM+pXFh3rXYYAhoRDOSuugmfDROrWXSJTxiU8YhaTRx+wKgiKaFrqgZMxI=
X-Gm-Gg: AZFdTZffkPfKhmsfz1iJ+AcYVlhgyXtVpcpBl47Qvg4pVEJoTrzizIYm3iF+Z5fUMNf
	BkPL7roO2ZdQ7MZiFwPi0j1FtL9ZBX28i2qTDhmD/E3KFA+dzsq0vVVGSuJENxb8pl4e2LknLxx
	W7I0ga017nrB1z7emQLk/wFUsMcNGq4sVdyqDqkNv7Qcj7XGDfWWxV30eKm1DwLrS1HCZkV4Nm6
	zHPDPlqW0DHjKxfIrfOzv2iX1GlyfEUXHBNw/bvCWx4VELkssPFgMEMRRQrJR4m9AXG7pNqamJC
	oLWspbJhBk2DA1ZGs8CnPtdZrQUHVnwGg2WbF/WuNr5bIF0kj5aacIm2P4Gzbnx4T9G2k+QP/Hw
	4RW0sOziIzeTXRYxPx982mvBFdEj8RBu7rH5Es/wNoKjKPcfbxoATW95vbCGlWtJ11KWYbF9+Cn
	+kh8a2oA==
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr123768901cf.0.1797844877155;
        Mon, 21 Dec 2026 01:21:17 -0800 (PST)
X-Received: by 2002:a05:622a:7549:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5606a42b106mr123768581cf.0.1797844876679;
        Mon, 21 Dec 2026 01:21:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm820365a12.25.2026.12.21.01.21.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:21:14 -0800 (PST)
Message-ID: <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:21:07 +0100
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
Subject: Re: [PATCH v16 58/70] arm64: dts: qcom: apq8096sg-db820c: raise the
 GPU rail limit
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 8ZYbk9iW6iPfWsme1Xi2Up0tIB8eF317
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX+k/HPNyL3+7F
 63cfLLwCeF3ucsQ6GqCNW34A4mCEk0FkwD49YOQL2nJeUzG+q+lMqniC0F2wC9MZzniKYssm2p5
 ikHB0i7HQaAiluZTf2bPF5qoyxPaWZ8=
X-Authority-Analysis: v=2.4 cv=CK6/zhrD c=1 sm=1 tr=0 ts=6b28ef8e cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=WDuCb9DdE7Rc0gkkoWoA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: 8ZYbk9iW6iPfWsme1Xi2Up0tIB8eF317
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX1GJ+vRdqje2w
 x/yGbwhTc2Fi4lkfsw4qDwi+q8svyvgfg734rV1sU7CzWQU3Uhrwt7ukYDU3Mqs8JQLZ8PCERK5
 zPoTkRDOrrBfeCKQJr3HuXLW5gyq1fDeL4GBo4csWLTZmCVBG2Qaab57s9++eEQ6zz8dTgMT3bn
 3EOluE6UPYJ8NyWhNumJzXMuOSl/dyzZYUQ7Z/3JrCIaAR8inUSPoje+op6uzlz+AAijh6kpJHz
 a0ucBU9s5Qt1/xCngJFEMVMd2JvrBM/3MrcoY9GvGIflXVr3IYM3BlBJKEB+Cg0vLwnoVUeW8ZN
 O7lMrL6v7239q804TOsIs7oiYG5lgO8eUySaPr+w83DzNlQ+gWUKCtpr+F7mTkijjdLxVRocUf6
 dXFRv9uN5dwT/RKUHNmbnH8FF+J/K6mETEJluv78J2TnEUMCa3uknS++g/ErBcfCQlYIzh1oC5e
 sQnB3XGC83mu9YQ9gZg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210026

On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
> but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
> corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
> scales the rail, the top corner can ask for more than the regulator
> allows.
> 
> Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

This belongs in pro.dtsi instead

Konrad
