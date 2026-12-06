Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551826;
	b=03obDq9zBTgmzBAd2f+sIkGi5uq9gYSBIqKFUmaBHGbdOAg3T3prJoWZJi04S9hsDhuw
	 4l7wne3ZhogfSxS8fXcc3/5OvpQyjZZ+EfgP2eVJdGd3CA8snJ9Q/rp1EVds7kBHTsC/U
	 S/vdDLoe6vwE73Q4hgtiOXk9GIJHYAA6olGHr4am26Rg47pIlEBBFPcf63Py1bHGqBb2m
	 m2LKF/pN947RdPQUgvBVCfLisxpRxxH+TsDH25hjrGu+w9KnUjlom8Sugl7iIeDxmZPWd
	 POvNyxLstCnyzMzz3DRHCFJIecEwalzolcolDWEhYhVwm1xoqc+xURTwr4b/gjz4uTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551826;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cPhl35MOwxYvA1RQlbaeZX9kSWdm/YmfILaFCLxHtNE=;
	b=n4bcpk9rtYH0O5ex/ePPPZsVXBlTEVcuW3K8yXn0FpDvZ3Z09sjiZK1V6BfpnToIvvNE
	 mk3CQTAb55Y7Dsr27G/F6Hi+jIM48SzYCxrkgu5TeHw7YABaDfCbQmW7JRPQNyQgFxihy
	 MfWHh0tvZBNt8Pp91bG+BU1VSxRR9x5i5icbOSdQRYErGnVyQ4FI4TfWPOjeY4UqusLlr
	 YJynscpt0b2HsLg7OgerLzKj/BQS4iiZrQ/rHaybtBXjjta2R7vtW/usdRgFgoF2gRVj4
	 hGe/MJSL/oN9vZIhxDnNI6OflKZbEHEaeaj0DhfBaJfMg+bOTbrT4ahxZgZ6rfitjeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cPt9pshR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NQZh9rwd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53391606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53391606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cPt9pshR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NQZh9rwd
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66a3vN3070234
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 10:10:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=cPhl35MOwxYvA1RQlbaeZX9k
	SWdm/YmfILaFCLxHtNE=; b=cPt9pshRAlNkWwVoD3q/OqPp+COat5+1yrrlqQLU
	X/XW5UkFBbuQLt8OVXzHFCrWmlVu2Ynyr3SF4T4BF+NfWlXVFiGEasrBUCC1kFpV
	hVzN0FCoL9XoyfiTD9t/pHexxA5jSOUL+Clvlt7C0titQSxygaOlQLA+uj50n4Xa
	PbxMTkyFFeE2bpYyZ8FTIXOHdOvHdPnbl1g1W1aXBA9T1liihdbM5jRZyd9von2r
	PNlRPw/nELaQfYJOa+p7245jI80jJKulRJTPlIvZBmhm3kcdIgcY6vYaQ1Kv4loF
	OD6tNc1l6zYe4CBF33YGu/daFyY8/sBZ+4Kmq323FwOR/g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbw8b9gf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:10:25 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2373e9b4so264304685a.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:10:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551825; x=1797156625; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cPhl35MOwxYvA1RQlbaeZX9kSWdm/YmfILaFCLxHtNE=;
        b=NQZh9rwdVXQHOu1Dxhpj0s21gb03CIar/8507GG+T8TZHEdwt0DUXtQp0uLTz5zop6
         QH2ZbtHBKc8RnQPBI7dRDHljQw38MrsHJeYxPEZo2zMhjqoCCmx9YC5cPNn0S2g9yhJj
         UZkmxdFXkPgTB6iT7yZyQFaTo+F9Z2SliyA8R/OzgSRV3mlWevZv1MjiVDEcFt9m/5XW
         TNmNQvFOVh/0xmfVjgGqLSfuuRFE7hfsGkhUWf4sH9rrBf50iDNgRzeEaQU0myK60ZWf
         vBL5tZhzC0G4Ldv30vT6x+Zm9rE4RC9Bbn71+D41EUAUzPm8z5gBnE1ehla7xcFhqvNR
         mIIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551825; x=1797156625;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cPhl35MOwxYvA1RQlbaeZX9kSWdm/YmfILaFCLxHtNE=;
        b=raJUm9bC0J3kuxjWLwv/Rek77Nz6Nj3XUzypoht2Ig3GWDLhO9bXAycAeLEMpmuYLp
         MYTBz0DI9t8Tvtpc1AQh5/o0TFaMmSGb9wTuG0jJgfBK0YfRr72xdhxdAzT0xAZsmn35
         7R/M4fL1VYpSMfy1lA/N2Kg6F2hj27xKTKULcy7isOYbz+WfIwrCngZk7sc5IlFzIuDF
         kDKaIIswa6y/JZVAehKDmdmnpJpUwQ14qeYDzPmF+A/gzMcfYufYEM4klk5fDg9cJvBA
         flH0oX8jNiJCy1qQQY5Bm+vqyuxJN3t+j3AvhZ6dNhRpNiNELtxw/DRYq9DlHPfQ3YMt
         x71A==
X-Forwarded-Encrypted: i=1; AL+hErGgG6DDw4Yq2c+UeezPtMCvbPZd0TdB22qSQwyy4ixZKXqVO2dmxzW7PdzzAEBwvT9Hi5YYvifEgf7mVj8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8m4U/6f8XFPVLpIKpJVEypsIgSNqO9kERyB1UfLFh16e/JYTDm
	9pDMRfpZ/7X55yKDWSId3KF5LfDKGaYjh3LxT6V/fnqWt3beoKPXLJrURijZZZGGJUZOcqBoi/+
	r6wWoU0gVRKGjWzCSYszvZJB9NS1/EfYO6B0OuSNsAWkbW+DRMSj8d+NBTg5qWvWqhZE=
X-Gm-Gg: AZFdTZdG5z8o0Q/qt3NCynYBVLZwIpdZGBIql91x8dqwP8HSE/9O0mukQAVcXpDQRZW
	ceg7YgeJkldJjFiOPNZRG27BLJ+VhZxXjCh36K6irnRc4BOVrjEGWXgKle8JDfaCu4UK1IYXuao
	fRp4qX+BS1Tvae0N1AvE6ZbaYqI5WPw13MYXGedW6U5gk5u4n+e/KAUHfrkMxIoQKTpJUQg4Gxj
	aUAHtJ+tbp5hCWlmhfnzjQjIC0CNaN/DmVKC5jUJC7ZjJOZe+aMFdx4RQGuPCmapDd0qiIbfIdm
	VIA0nWme0uoFUpQ0PRgiyIVrTA6/oOAYhQt+zA1hUxLdgwg0XadoI9Vr8Xr1HMRmTuDv4PMz+cv
	spC3HAKFJ0bvEedlGnFPVYZbafjcNT+kFMn5BVwWLIQ097WJx5M/JWJxY5ur5BwiNXAgqFZH3zk
	GoimmxgXxyJZUzmKkYs59/a/WRLLhxces6h9e3toUCLUgotKOa53ZGGSvd7ogb
X-Received: by 2002:a05:620a:26a4:b0:939:2d77:d6a8 with SMTP id af79cd13be357-94a827da5a0mr1101362285a.34.1796551824616;
        Sun, 06 Dec 2026 02:10:24 -0800 (PST)
X-Received: by 2002:a05:620a:26a4:b0:939:2d77:d6a8 with SMTP id af79cd13be357-94a827da5a0mr1101357685a.34.1796551823958;
        Sun, 06 Dec 2026 02:10:23 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c391b01c3dsm1043042e87.36.2026.12.06.02.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:10:22 -0800 (PST)
Date: Sun, 6 Dec 2026 12:10:19 +0200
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
Subject: Re: [PATCH v4 07/10] drm/msm: mdss: Add support for MDSS on Nord
Message-ID: <km7wcono2bzc5r5o374pjq3nbyyhykt3vkbltfnnx54uxwnhaw@mkbjszmddbey>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-7-a899d23af07a@oss.qualcomm.com>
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
In-Reply-To: <20261203-nord-drv-dt-v4-7-a899d23af07a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfXwG9Q6QWJooEy
 mdRGpv0+h3mdA/BcTbPDi76zLFpIQ8DY6irL9Kp29FukqvUQ0CBHjYLiOOw2vjgtVJ0LXUUQc6Z
 WctDTF7qrqtGShoB3ILeXNHy+KZZd3k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfXz765KVmMUjOA
 KlbaY8wLo86IsGShe7OW5HdVy7mjMzL4fuhEusl76DALFvB86Y1wbPOgwAGqgzkEqyu8VJRotkU
 UsoD323cTja6lOoLR3uWrDMtlPg+SpZL6S6ggTuIgQ7t8ej+g9gvvFg05hVj0ySMRB+u4m7A6Tu
 CSBBgbSoBWB935/R5AoJ1akVKBTbs/shxMGHeyWLYPOEPN3cM9bn8qUK3OIyiAEQAS8GHLE+J2h
 nOvHM8WBFmznoqRUmqa9lA+4/zDcb6KWaLGeFOiuZcgqEaXpjreCt2jQq04SvgQMtF3z/FcVUix
 wFfbuYZAul/AvKPWbomrtWSktC9yT/+geicptr703C/c0twVPpvHT8pcUXG9TrQ9RzUfAbj6pFo
 dlOS4kUJkA+eGu1+0sQJNVIiysH4BSS1geW/cgbAGCP7VtvoFYxuj/j4xNeadS0lH08GYkcjT6X
 cpWQERU+kfXwukrYmDg==
X-Proofpoint-GUID: jA6MUnQiJ3os5GqXDQc4ofN1p7QZLVst
X-Authority-Analysis: v=2.4 cv=b7cncdGx c=1 sm=1 tr=0 ts=6b153491 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=q1PPgigc7BF8OTyXO64A:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: jA6MUnQiJ3os5GqXDQc4ofN1p7QZLVst
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033

On Thu, Dec 03, 2026 at 04:06:17PM +0530, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Add Mobile Display Subsystem (MDSS) support for the Nord
> platform.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/msm_mdss.c | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
