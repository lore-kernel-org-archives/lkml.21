Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551810;
	b=vjM9LW8e9aMMaFLN+az0MyOXkqegErM3Thbn6uacTEaxWDh3ynUx1Qgpg7kLX236b390
	 A7NU/9uzHX/+lYrRE4LG0wNl4NFIjUVKLrEsKfjKyX0e7rJyRCkZcN4yJH4l7fjRpPeD3
	 4wG7ywPTTKESg+y0C9qroNMleplr/XuGYLOfDihdy5E4eOXrWV310x3YAqisteCu9ItMP
	 dg0USGqGXc2qr1tBza2ywWELIRb5tfWbeWExAq8WKhn3rnvD/IZqfkc8HL8Lvt9N6ViH4
	 +GlU4HwZ00xnNJ7eATfIR23a6ZlImvr9PWPLg1c1djinkP3cisVkVgh2ahABhF6dcqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551810;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SJUWLfklI85YtJVx7BFKtEfczSYqsQq+hn8cMYohO+Q=;
	b=1Tfgbn6PW1DBtH8K8CTEhyWirhpgHx10FeDmGyO9TQWW+LuR0oPZ+xWs6/Pw8K/rCP4A
	 2J+XoMTDThFLOWz4YJsuiRI7sqSyJAlEU6O70ODmxt6fOiGWttxz+gl60rIhFvrd8qPiD
	 A9rxylR9oW7w7mj0BxFeyDje+SeCharNubewwww/BcT2uHGGFAnbKQuVuHMJ5ZSmO4OY9
	 qyjBwSPwzUDoKLSNzJV3LTC3eL8lVJ/1wyEx+im3akpElTAL7tdgDogv+4BYEoCAU9Eyr
	 I66WCHaNngAbJmXBBMt9Xu39JH+tlPIEGV1GKfFUb7xpK/YZmYdydSsaIV7oh+qkfeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oR8cVUcd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OLZcgbUh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C6F6606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C6F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oR8cVUcd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OLZcgbUh
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66aXf02202081
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 10:10:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=SJUWLfklI85YtJVx7BFKtEfc
	zSYqsQq+hn8cMYohO+Q=; b=oR8cVUcdSBSfmUdIj6q8spGl6B8r0MbF+z7mo8kx
	PszekVic+x4b7T94HkYz5/lmgAn4lZLKRSxo3SSnfs2lDUXae2ricxwwYv9sasIe
	bZpnmE8+wyPAiSR9+F7qNsnKEfUKUmocETsEtmItlIh6mgVGgaWF74/nTXsHoQdg
	Ko7CH29xDCrWF2l7YlXE9wouzjCVwIhN8ZADbH4Yr4b1C7/1QvCUeXwGHncjbhNs
	6juvdMgbgW2JlrcK4KJ3RbI0ELZ+w0z11bDCBpeaNXqqG8nAjrFRO9Xn71xq5V9e
	FhnTjMMQQGDTtHqnj+AKLXGIe+mOKGvaURYOb5safxnbhg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbshk88c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:10:09 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921dd642509so65983296d6.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551808; x=1797156608; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SJUWLfklI85YtJVx7BFKtEfczSYqsQq+hn8cMYohO+Q=;
        b=OLZcgbUhL+3uSbeVNZg8G0QhZGuZn47qVxkOtAV20/r51zvxyapufL7pM7Sy6er/D7
         D7yKiGyjkuxQ8TJa3KFd/SdHWjJoi8qpctuQUWweHepBagx/DMGSg5Qn5nCkJLCFZIKf
         fUw5btr9xXs+6c2thqz6IBcvGc/R6eg65QlOhBQoFq2eK7aIVcivn9GsgEn3fGVEmt87
         7Mnm3qLOaBAKaFXM2Y+bQDyzRjwSfyJ1jC0Wh4nNJlxIMIfPdoc6YJtkR+EKhY8PUAZz
         9h/iSvdBt+SCIxbiwWRNsnscpFp82VEUlEhxbbkyNPuZ5c8o6RBDvyKeIEVG6xZ+yyZz
         uUwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551808; x=1797156608;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SJUWLfklI85YtJVx7BFKtEfczSYqsQq+hn8cMYohO+Q=;
        b=rcQ5nMVrw8w8GsImzOBvVuttYk4WJUuGH7hepZe/HKvJBv60nJjBntjpsnjgGwLsEt
         2mlIUttORjQnm605kzG3Qbs31dFTbtDuseqtYasYlOZnLDErMZe7bguCj5V5gY0WU3MT
         QTQXT9U0Dx+cQxcaI84KJ6zPthSbi94O3fv0JOw1qj7wvpXIVizcONocRb1gzU8jGofW
         P1qnMipHdRbdfy4p56Fey93ApBohw29WTO8F4utx6Dw2MszQZlJerf9SnjcKhXd4wflz
         2C2qsKV88FW5KdqUX7HZKFdkuiG2xE6AMsBKfl/qijPhkC+08D5qEavtESRDsbbt2RzK
         4yng==
X-Forwarded-Encrypted: i=1; AL+hErEiHzOvmVdtqZopmM7v6XlW/GgK4N+M8urOr66SzyfEK78hGPLZWmLHNGNj4UnORWhZwXp/qq3SDwKa7/8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5HeIYEgMZoZBDZsOactiQrywxa6gQ+k6YlwMPNfbRkohuiS4Y
	2h2DiYGJ/o720h07LgPeUdbJr42SgQkWjez1R6L1bSMH5ZcCTq+8J9xYZZasd9rzJB7SBHhptbP
	n9I4P6nAkI672IsPCOU/52N9kmKkK7ZzzVNvLqDM1tilGVe+B7LbGhF1brnzIAEns1z4=
X-Gm-Gg: AZFdTZcb7XONiBUB0/md6NRr0Q9PHVQdzg0vs4+WoLamZipGmVpYCc3uCap3vR8LyxK
	rupNQlRDvTtW+OFaGX49RX6Ti9hriubxAZYAuQvEQOFYxPapxQAuiEL0vp8BXnIyZWk83xM63qM
	AgoJRPA9mMd2+DFVdxrcA86sQXpG+ZFF2mhl/7rBWORoCwW0EoJBcRmDOTBMU3Smr8Qyxriy89S
	8atY2o40j5v1IwHOYucaSqBlge3LEt7Rf4rNhZE4tpYUOZraRKAsZi8Pk5SsDN6qYux8xsC8Smk
	ipILoBB5X1W9gXLp++Mbq53z94RfpZKGws5C9UEECDS9WiQBMeKsU2vggDiPLKL2kIsN2K4cQNL
	PR+/ez5rTfAtkD8PNgFk14KTGaXVVoqOZDdCwrsGKpgEi+2MPD8OXpJTabOUfxJSvq210RbMJNW
	xtuSiGNw0zlIEWhmk4cUPYAoNgCsMsSwQ4NVm6AfVvy84R5SEDzxh6PI9vtCfp
X-Received: by 2002:a05:620a:271a:b0:943:faab:a149 with SMTP id af79cd13be357-94a82f1198dmr1162930685a.63.1796551808360;
        Sun, 06 Dec 2026 02:10:08 -0800 (PST)
X-Received: by 2002:a05:620a:271a:b0:943:faab:a149 with SMTP id af79cd13be357-94a82f1198dmr1162927885a.63.1796551807955;
        Sun, 06 Dec 2026 02:10:07 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a8a255sm2196741e87.57.2026.12.06.02.10.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:10:05 -0800 (PST)
Date: Sun, 6 Dec 2026 12:10:03 +0200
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
Subject: Re: [PATCH v4 06/10] drm/msm/dpu: Add support for DPU 12.1 on Nord
Message-ID: <nyo6dzsnbvllghaggdtvircfm4s4sf2c6m7mdflcacpkmluu3q@pj2u4ljm2kvs>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-6-a899d23af07a@oss.qualcomm.com>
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
In-Reply-To: <20261203-nord-drv-dt-v4-6-a899d23af07a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX331fsbBXQDn8
 I1zd2DOBuXW1iX+entphWLpFbw7Dq7k0SkfkTfP33CjG5aS2veDBTsGdFBilJ/nSVBLBhhyTthI
 r4D+nmU+j7yLY2/uMObLO9z59lEm8e0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfXzFh+dv0e2D1D
 VaSCHbJ0vmHJFv9LgDAVgC1wvHOSRCyJqg738rvXzJ3Nd7piBd6QALDqM3axA5H/Vhe1wAjYgEJ
 4h9VbJi/Aq4aok9C1XL6RKHse+fzpihsEFFuVlGhsn7B66hXQkAhlzh9JR8eIdk5dnL4gt70Rf/
 FrLaibGLTopv4/KonNCrQuxxFUcwWjaZ9wakD3DhB9oTY1Md4MDcXDKzPsELt/8jzfYp9bDS0eb
 +jSb63HU/m7HMTD6d9B96YQM5PXsTQEzaPtnw9c0wgNUsddKknotNbv6ApGgur6voYZuq/2K3js
 B2xNHlGeuGHc5sN39G1QCzpbzleEQzlb+MnT8HrnxsvszReJaifPHNm/Nh8GbNmu4vK9uwVwSlX
 F/DWSQjd2SCA/zfj525I6EnKnWBBEG1RG1RHw/cvtlRIgD0g/Ckom60zYX1CSJUspqooq1/GlYV
 O4t6p3Qm66sFy4JlSPQ==
X-Authority-Analysis: v=2.4 cv=ONiyTiaB c=1 sm=1 tr=0 ts=6b153481 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=cOZtzArcTNplVGBWLFYA:9 a=CjuIK1q_8ugA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: HuDAgyBDbb_CPYjKFJJm4eLNI2WcjUAT
X-Proofpoint-GUID: HuDAgyBDbb_CPYjKFJJm4eLNI2WcjUAT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 impostorscore=0 adultscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060033

On Thu, Dec 03, 2026 at 04:06:16PM +0530, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Add the DPU catalog entry for the Qualcomm Nord SoC (MDSS 12.1, DPU
> 1499A). Nord is DP-only with no DSI, and provides 8 DSPP blocks, 2
> writeback blocks, 8 interfaces and 2 DP controllers.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_1_nord.h  | 544 +++++++++++++++++++++
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.c     |   1 +
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_catalog.h     |   1 +
>  drivers/gpu/drm/msm/disp/dpu1/dpu_kms.c            |   1 +
>  4 files changed, 547 insertions(+)
> 

please respond to Sashiko comments.

-- 
With best wishes
Dmitry
