Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588438;
	b=Ay972YNykr0/jTj+AfofN4mVZknkeCS7ELINoKgaaVgwPEDy8h0+0pWcrIUfKcQu5XAZ
	 YMlRDWrFQx75t7tKgyij/V1gpI6JfU3igg4pSsGPPJjCrw3JlqUVPQAE207gdO1E2859w
	 e4TCuPdGYJ+3BxfHlMufsFHUadUB1mnMcjG+rHTYrA4Imvvinmux9je0BDu0o75zopyvP
	 f4Hl845xeFjZ4AdRE0NoWWO5Am+fR81EO/ZRQgoR0Z+nf65T1NdnOHxtCYKmJVppjZvaX
	 vmK6+uvPJLiHugmrr/TPPPmir5RkkqvqU7P+iqOss8ZiNfVAPwGlEfVkxO34pW0mHnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588438;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Xwb6k5saQO405/R0nc3h28phMsNVuL7yDRoZ1xXv46M=;
	b=hzjpzod9V4As5CDXV7v71huHT3C1C/MVSmYS3A886x9cnA61MY1YcMQXHDgcrLiLAPyI
	 jEXyLxTgLRjX36HSDch4IrcAuZrPfXjRKOenDzrMh7sP4weXNv5xZzuzUxzFsb9rOr6mi
	 ge/UIg+8pxls/4LsCXATeiVuW7k+hAA7rjDE+m0INtWS3iOpdk2FmG+XnNNbI0wWSuu3J
	 NtGAfQOgrstQmqlURvyFGeFXrudNhVc6WJRmQV3uX8DZNXr6vKUoCZxOQ2kp4SKF29PWt
	 +rmLG5wnsFyDjDl2617bExcDa+m6kxq9Obqd5xfb3jnQLJ0fHUy17WZZkG394Fz5dtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="cBx+P3/y";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JMJw0r1x;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA07606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CA07606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cBx+P3/y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JMJw0r1x
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q4nr3189068
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:07:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xwb6k5saQO405/R0nc3h28phMsNVuL7yDRoZ1xXv46M=; b=cBx+P3/yUJ7sWo6Q
	sauD3iSsk0BTSjMS/OyVwadID+Zz9mh7uWrIuTfxAGtXFH8PBhHOkh8+AfkDsJm5
	sY0Au8yqrVI86SzetlF9I8uBdbgCn/kOKqDmndx/e2WSPf5OyCtUpriCv2U4sMc6
	LaT7/bLB3CLH4OyGaisI2YpXS2/1efIk0rhtzm5Tam5Anlty3BGK/M3qo1uMFC3n
	Pb+k9keI5umRhK9s0Z+XLSCUin8dOnS1qbJ6GCNCKBA+hGKO+5sAymKmmfQvqPEn
	hGREcMx8+cSXs2i15x4tyFGJRUCftUx9f4eCuxzdZSaWDJAL+4uwGCiENj1b/HQG
	PaKY3A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313p1d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:07:17 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b93133b79cso1407855a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588436; x=1798193236; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xwb6k5saQO405/R0nc3h28phMsNVuL7yDRoZ1xXv46M=;
        b=JMJw0r1x4Mzlh7px3Z2/d6ZCo0mE8mw5TonU929qJ26aE7DOaQIgtH2WLOWhtZIKeC
         fhcsSrcbcmKGAN9ra2t+1Jwk7kbHBdlSbuUDVdiPU15GifBenjAWpFow0WjUAE68ZDhT
         0RKIykKu/8ICjQrbFaYYMK9/b6GG7cb+Zv/0FU6ma5DeIsvM2ngNmJxK4hilI35juB3o
         Qt3wY/DIgx0pL+9xv9C2bzXrEuYeNzG1UpGkkeL/pjFxxdKi6YbhtCGD+j368BfQXD0M
         0lDn8mWNURt8te1DvSXyNUrrmeGCw5CT8crRZc9w9feZgmzw93B0SIXeYDwaqH3woYzi
         Ea+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588436; x=1798193236;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xwb6k5saQO405/R0nc3h28phMsNVuL7yDRoZ1xXv46M=;
        b=HwNamiprG/9236oVTMTTWgfeD6HteqZNzl1U2sxO1szAfNDXRl/3aQtAYTBMWvGuym
         Y/fzmqVA73FOdp8Hnefczqaqgq+W/a3Umb53/8BSni7iZBUwBE1i3wKKBj8wJqYOHsQO
         mMK12rZ7Kr8E+M3ym5ENX+pcaAnl3U6n1Hk5g+0Ph95x7r/ealxebPny6Sf49LEu2/Fm
         HISvL1MtrTFtxQ8R/jnDr6Pn28r478NKaB8u6I8Uf3VMU/UP/Sd5UAc/nAS/bnCkUEN8
         CBCuZfOQ3oSIEwGZY64UJrb6SEBaYk1iM2j5lTtJMPCx4q7/P/lYuTtX9dKQpbBChNk0
         E4Jg==
X-Forwarded-Encrypted: i=1; AL+hErEM/Z8SLVkkYeH6wJPUBt31tSypVGRJ8BTezBoWaZKhCe8RkeM/p+KSdKqwzqgtsOUZNCLZyWgvzyhGW/U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeQSVTWepicOmFERVPPbeliHz8wzaZoYZ4tPKLY2UFg9npH4rn
	owUCPxq7UAc4VPQ/9gOIDr03uF7UOBFNZOnMSGNFjGh81OpGxsjsLYZy+fVBY42OIK1zZ5xvepg
	cgkDdb7SbxTEOl5xKi9cs/zgmMsJwsc68x542j/pNvjNXbvCuiu6IKKuoP0duUSZoOwI=
X-Gm-Gg: AZFdTZf/0zh6oIHEaq/pR19LtFgTlfDNtAH0m3as6adYW8+oH75kqHMS6u0LiRemKx+
	YbyifA9tA1sjR88JbFq5qWMyJfd1lx/pKIPOANz2B14L/7pzfYM4nelJHdNgamR/Z4Y44Ks7GGF
	I+k2FjiA/dUJvaZbb46uMhUEbqTBM2rdVb83JgiSNUJ6xKi3vDlum5DPmiH9WkEesbPFoaN5mfy
	x6KZx8c/vKId6iXk1F9RqbxgqX+gcpJzXRnJzw9PZnVKZ0j4FVEBIWbPVRsHYPEZyOTgOX7N6Cm
	us+Y4LwhLa8leznYJ+ui9Y3kFT/2c7ySodiMX72H0W1uV96xjqAjmlpJ5D1VFhWX0p1D3t4bxRM
	yI9Bnp1Lh+dv7OWhVOya9j8yVktVmMNvdsChgILOmBPZrKYW1gS0ebsXiMZYsjw0C2cXTacWBc1
	dfVQx2kDO9PcU=
X-Received: by 2002:a17:90b:1dc8:b0:3b4:d4a3:3639 with SMTP id 98e67ed59e1d1-3b97013b580mr3909065a91.62.1797588436305;
        Fri, 18 Dec 2026 02:07:16 -0800 (PST)
X-Received: by 2002:a17:90b:1dc8:b0:3b4:d4a3:3639 with SMTP id 98e67ed59e1d1-3b97013b580mr3909028a91.62.1797588435758;
        Fri, 18 Dec 2026 02:07:15 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531975csm21212413a91.15.2026.12.18.02.07.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:07:15 -0800 (PST)
Message-ID: <e7d77d85-9027-47e2-b028-f4c2d4f9d1dc@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:37:05 +0530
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
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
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
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
 <3be6b24d-2711-416b-a378-d87bc023fedb@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <3be6b24d-2711-416b-a378-d87bc023fedb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX5XOL+jqKa0ez
 6mdprflujaoEAvWUj26vT1iSaXmfqQFVWfRbE1G0uEHpw7vAR0cGrFIayAAy0Au3rAYnGvMQmco
 Fzu/wDxILRa1IGMS2XW2m2CDa/VfJVM=
X-Proofpoint-GUID: qw-OUdPpVjDUdOssjQfO8eGu7Dtlh_Dr
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b2505d5 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=xzrjMoarT9B4oULE4vgA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXyW3YMPmSkAnj
 2E+80qGIQHBFR/O+PFTQJNxa9YIxc7a7sFNgfp/S6wTXSEPv7/TJjysw+eI96jNRosVxYNQjgTa
 TXvyPteJZccYa1SXaSE3MvbDue3bpObkLiPR/8ODtQvdANmKi0Wk0JQgIqdjl9WnJzhPoYZtx9m
 XVhFEd28kFedKQQZxadNrWMUJenHHau0MVeL4G+uzhpQpwfmfW6jggDrCzZLpSs1uRWM3gXfwUI
 uNIIsayuqcMvu8XS2CtN7lqvGsilTsh0YD37l1yp7/DDILJGx52L+baDNNuFR/g7La0Rt5fEzSu
 csLYFiwp3bbt5Xr+lj28xiyNz8XYwqYQrDTdFk1aCImxLIeOn53Z+sEPrStg+JSBAxkDQfOAzLQ
 O8k1kSmlrn1xHndSxyO+8ulpTudw3bE5UkoDNRW9Zf9xisokVEOA8KJwGpY9bb4CJwzxMk1J7WK
 3WMKjAbE0a39UhA+Qvg==
X-Proofpoint-ORIG-GUID: qw-OUdPpVjDUdOssjQfO8eGu7Dtlh_Dr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040



On 12/15/2026 8:48 PM, Konrad Dybcio wrote:
>>  static int gx_clkctl_kaanapali_probe(struct platform_device *pdev)
>>  {
>> +	const struct qcom_cc_desc *desc;
>>  	int ret;
>>  
>> -	ret = qcom_cc_probe(pdev, &gx_clkctl_kaanapali_desc);
>> +	desc = of_device_get_match_data(&pdev->dev);
> Since it looks like a v3 is coming, please add a 
> 
> if (!desc)
> 	return dev_err_probe(&pdev->dev, -EINVAL, "Missing match data\n");
> 

Will take care in next patch.


-- 
Thanks,
Taniya Das

