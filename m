Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798222677;
	b=Q+gNrcywZvpImo4i+YgoGaIbKYrgcH9y2iG7gfOwqoKYJ4ByN2fj1nI9rbmc70A1eMoe
	 nEJC0dG7wjuk69OgnBI+Ij4FGph7allcAvCA8b7c3shcb4Nyc1qHlactzWE5g4ky9Hppv
	 feiFTETP9bk4FqefCgz/AlfhB1OBf4ZrMi09YQKPcenAz2hIb3oBVmM8MR1LMedHxyaks
	 KyNwxlJCv+Y3XHK5iLUpGlKLqgh8Nl4bkD6LHF77iASo+kMiWettRq1lqkQuml5SSciiN
	 /SUz2GyjOPOlL4fTBxUA3rLNOT3RMBYUpmyIATj5/KjSO2HZGrAjEzn/0C8VvaSJjtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798222677;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ibGUq7MGpMtF7CYpm+tlt7FgvrizsWQrS+6b8Mti7Ps=;
	b=zQRHZM69MCrVxUvQM0+UE/kGGQ3jHh5rGl9SlyPLF6J/Wgp5xT7CB+Iu/0Ds8kbwn7aM
	 /GyvT5RSbq40T241FCBhY2o79+IyfcSZiOpY5pTeW8h6+PspR4F+uL4Jf5RrV2suO87P8
	 t65RDWbBqFj+BjEtTbcbFbD+qyrfgFdJ6mbL99qdYV7CQdovRWF0xFhNJ7NS4nCdBhbz0
	 Ue8tVAVw2O2P0iA/M5Hie9VeIUS+TjzC4e6h9bRTKz6XuqwzdB1uXSxLCFzCAeeOxc2aU
	 zoQ781vmhdgnDKob1t67hVdNVT73y3RTlUelRHQ9lmuPdwqj4LfuE1AIwO7ET4HDpNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Swxv6dkA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CJ6f3ZLU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1436B606A323
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 18:17:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1436B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Swxv6dkA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CJ6f3ZLU
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1TaZ777294
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 18:17:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ibGUq7MGpMtF7CYpm+tlt7Fg
	vrizsWQrS+6b8Mti7Ps=; b=Swxv6dkAF3nwDd2MMIahxYpm57JLa2Ziz+cnsxhu
	b6yIY6Q0BqOYw/LHh17vydhYzung3PUvv3gqKdsUdbZmXKfDD395C5pUb7Gjg72c
	2QVg+mBY0mMSL2VXOXYWcyBqdUvI+IM7p3VF18z4pIRtu3JPtNemcYhDDp08+hal
	vv8+Dtif2R6ZHLhVWP5KoWuLBrJgMTrIomzIp7iYB/y41g4YL8pf2ha6/yW3LsCl
	arcMyfP4pu8h3Aq9vv1gbg+aA3SXXLl0cDIM62S7HAJpagmOM8XDlJkwEHeEZm5g
	aV95mGrUWjPodYT71l06I2QZIbWGlGI87GbhanzpDnyX2A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3v9a7h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 18:17:55 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94c91069873so702171085a.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 10:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798222675; x=1798827475; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ibGUq7MGpMtF7CYpm+tlt7FgvrizsWQrS+6b8Mti7Ps=;
        b=CJ6f3ZLUdl/Zsf1aqYx+9C2suwFCHR6AegYzw+NH5aTvtTZhEb+SOdtzzLEUG6UFVm
         0RJeDIfEbNOKgON+XVaP88XzGp6NCmOtGibDtrFxXVl1s/clcc9XbwisFMt1vRAAvw58
         bFfkO3eP1k367/zBAmkOP9EyfrgVcwdrNquP0CbzEw1TlrHv91RRW1lI1HYRcb1ehXBc
         +gzIWgExz/2BZX1CCZGLPc1NRNJwqUxOInXQAt2KRAuZtoi8WifWF/QfKx2eg+r9MEab
         t3RDjinT+5SCMbHIe3CPCXWs6U105K8Ao8/Hl6rpi80p8J/Q7jtQHKETSQpzRZMF+DtD
         4YjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798222675; x=1798827475;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ibGUq7MGpMtF7CYpm+tlt7FgvrizsWQrS+6b8Mti7Ps=;
        b=IGo9bgmFVx1k4rnijOThZfgAx5tM7FWpb/DgHnZ0KQkpfBxGerk3Qpqg7tjLBUlNL7
         L+OQ7vxmm5C7UvxPTtZG74/2jBBVLYPK6g9o081MU+DeYGuXhXs3FNaAnz4L9V7gcjvW
         AXByN3BeeXkm+o+dqBC4dMz3wHvQYpgR8N71hwpcwNunKC5CMtr5qPngZNCFiLfPS/cN
         Wwfva4D7/dwLS9Ac7rJSxDy63vz11O947UxR/ve1y9bABQrqSrCsBblqQ1o1NKYyfoVx
         zOpHJSP9jpCuSC82UR4hcxyjOpmzCTRDwoz7CHGGL4p3nXTEha5eYcLe3SuNpDjQKOFn
         h1gQ==
X-Forwarded-Encrypted: i=1; AL+hErGJ/8p9Y0Eu4yi775vXPqAc0pJjGbsQQ7JCy2coltJcOvzgtDfimmLDHERExraPCGNa2jvR2MkpL4JE0jk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8N5hlkOOixbQw4rrAj+t8IG+372e95YWOPEyu9sUFDGWmY4R7
	N4dkQCS6isJ04+Yi7kT26PbSjc2BoIgafF8D6r1cnsQiawuZQhAGLZcUy1mqIoDMl9v6Zfv+L/Y
	kAT6LfBk7Nvpsq/zELFdzIRkboEK1yg6yM7y4LqqSOViYUovEinINqmcc8lmeCBZRfrU=
X-Gm-Gg: AZFdTZfN/yeXTGGotZRmGQf7+bLqmXh58bHf2pPmGM7o4AbxxjoPo15K0iD7bgDZwe8
	mQNEdTMr0n/YVbt61fsVNDEoeVFRdY4xEjf7MLmAHy9apa3/7KdFGElU1jZytmkGBOG5eAF+ZIY
	InX9Oks1qW4HX6g/cN7W1Yv6tPnHhjLEVerxCJYrPaSIqVTbH1BV2wNZiZ5TAnFD6MiBD9BEzVX
	XCnVkL0H2sjzu+Y89jE94pjt7MKG6311zlpG+kb1dKDbhOwIHZEM/Re0z9gJX1627MQZvdmtZA7
	lFfXjer7A2sCfll8VqTfVysI0iw0JFvwoRZgiriJbthl0QGk7pDuftpXKoaNqvlld0JwRb9V871
	/BhcTjxW827R7GXLHqwNa4NTC9NrzKH7smsAPAEoQSvl0vzgivpdQTlEkKK7gOU6y97+y9GhMhp
	Dic8JEI/IIdYF6e3oItn1LwlvZBGTSDOlbh3Izi3gCsV4gt8T7FUGU/UTd9j5nSQpcXNjxIaf1
X-Received: by 2002:a05:620a:430b:b0:94e:54ca:2d4d with SMTP id af79cd13be357-9562d36e0b7mr1790303685a.76.1798222675146;
        Fri, 25 Dec 2026 10:17:55 -0800 (PST)
X-Received: by 2002:a05:620a:430b:b0:94e:54ca:2d4d with SMTP id af79cd13be357-9562d36e0b7mr1790299385a.76.1798222674680;
        Fri, 25 Dec 2026 10:17:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm46779461fa.16.2026.12.25.10.17.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 10:17:52 -0800 (PST)
Date: Fri, 25 Dec 2026 20:17:50 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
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
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v16 58/70] arm64: dts: qcom: apq8096sg-db820c: raise the
 GPU rail limit
Message-ID: <4lut2jhxecojshrkaxqzwpgzvwsdvapz5k2hetikxl5l3rn5ly@uhnwpw7iqsla>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-58-34de6f321794@oss.qualcomm.com>
 <fdd3ef68-18ec-474c-a907-0040c42f054a@oss.qualcomm.com>
 <09265fe8-21ff-42b5-94c6-bf0e001d1a5a@oss.qualcomm.com>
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
In-Reply-To: <09265fe8-21ff-42b5-94c6-bf0e001d1a5a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfXyQY58wSVByvC
 bEoQT6+jDD7tJ9kruI/0+rwgk7zj1tIvldP+/F0md1tN9Vo9StZSIn7d9/ONjboagAtTSy3K9N5
 r80gd8/KR+VHER+/IdQUheS1x6jbqqM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA3MiBTYWx0ZWRfX+EKbaz+bx65z
 JvwB0COkdxnL0JQioQqySmkFR4IKjXHjyWqfQWzeqmG9li5Z7EN3DO6TFzP/Q8mPa0EYXgyaf8q
 lTsPwL9KPtNhOeYfgmTsme3q2gVLjBq0nj2rqA/Wm/yV62zI92AwWX1YRzAVoma8WEdm5FgtVLL
 X5W3e4UdQtVlaaK9sGbfLK41OgXUz6mHjLUcnfhVhRJ9FGC3vugU+niEil6UbeDKa0gNp+gCzpN
 wDKKejjmAytfeXWw9EAuBnTTL7uziXb8oqKNBd7u++ZkCkI75zce4G564cgGy5Sy0rkI7s4llrH
 UFdJb8TVAZ/vXLXISG03gWF3IfYNszSYCy/ke9PBapAY+B0K2Q4vT0BM6bVHMSLOO5RWwo139oZ
 NHevIMgAAypXkhDL5uUDFvlrc69wrAbbQc2DnhssMJIYF2TIzOGkXYT4oA4+sPaaazWf8s5EXLb
 tTbzwhW33jb7Dh294rQ==
X-Proofpoint-GUID: dDcL7152wMhpwD5jFhzNAwjSpqTQBvr2
X-Authority-Analysis: v=2.4 cv=AsV7T+9P c=1 sm=1 tr=0 ts=6b2eb353 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=JtnVyXTW4uUqAZC1aK8A:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: dDcL7152wMhpwD5jFhzNAwjSpqTQBvr2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250072

On Mon, Dec 21, 2026 at 10:21:54AM +0100, Konrad Dybcio wrote:
> On 12/21/26 10:21 AM, Konrad Dybcio wrote:
> > On 12/19/26 12:12 AM, Dmitry Baryshkov via B4 Relay wrote:
> >> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >>
> >> The SG variant inherits the 1015 mV VDD_GFX limit of the APQ8096 board,
> >> but the MSM8996 Pro GPU is characterized up to 1065 mV for its 652.8 MHz
> >> corner, the limit the vendor DT uses for that SoC. Once the GFX CPR
> >> scales the rail, the top corner can ask for more than the regulator
> >> allows.
> >>
> >> Raise the limit to 1065 mV, as the Xiaomi MSM8996 Pro boards already do.
> >>
> >> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >> ---
> > 
> > This belongs in pro.dtsi instead
> 
> Oh hmm this is a spmi regulator.. perhaps we should just create
> msm8996-pm8996.dtsi like with glymur..

Or like msm8916-pm8916.

-- 
With best wishes
Dmitry
