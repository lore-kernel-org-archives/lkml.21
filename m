Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328022;
	b=o6Ze8SBWJGnjHldL/T0hORLFYU1vxUkaXjSxgqur/nfWvkEtFK860FUX+X0i0A7gpRwo
	 0ZSilCPxQG9+VDXM0JxCknt1uFSWOdP/MYdSJETzuORNJptmwi3CzzfYg05pJwvbGIvg9
	 17clrxLDfhaZb3Q6OX2ENNmLI3/bBxKLx0sUozZpJYVHHBbY9dd/53DA9FW5/0qaWrGmz
	 H8SZPeai+C8pbMdI1gzAT5hIqAmH7l7CfzQ6SF1MNdIHuYwvEF0dc3GXLNEjr3hWMnYEw
	 oanWlbUWV4eeG23eVrsK1yVHH4JX9juOyOsUUHtfyLtAV4rGxoo2tUGsyGPcH0Q6oCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328022;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=;
	b=ONF9DUVQ9+5pXEhGpeDxefOzKeoa9qK/TXFKQYpGZVlVkqXal2m/d3x9J7BYDMY2GCuL
	 ljpoMW+W7BDW838g4vpB7v4hIQWOOLrQuuriL1Z2BurVJyMZ1AFRxEhADfc4dfwHJJLUP
	 Dn75ZLKzcAiVi1j5/BpwMNdDTOZjPSUay2zNVBd0lEp2WamIcjxl50K7azG7HheH7HFWZ
	 fW6kObKM38cioQcdPevyUXhsJ6AxmktXA2ETopIEvwoEEOgJeP7v+mG4k2GsYhwdQJ4M0
	 laAxfvrjnut8APN2jZPg0vWzdxghapKEJ47P+VYlLSCBuLaTG6f8vsO4L+KLLh1KBzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSRCJ0qy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="S/q59zJY";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB451606A691
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB451606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSRCJ0qy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S/q59zJY
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4tv391465466
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:47:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=; b=MSRCJ0qyZmPy+DSu
	oj5kpeENZGagHjPhDJAPPavRkU9TuMMz0KhaGRHHKgMjS01im7ZkzAxR2sE5K3rI
	n3HcPhpHMLqc2rTePGWmbT8IBSN88o2mvyolUp09mryfsa1jRw0GTEgWF0qnI+y6
	OloLpQVav6FMhFGwbGkNMbtZAIHV6EwbG8VBf4B5SV42xA8PZWj9vMeV8xVaeTcH
	ac+pg3Bywyup7soR4414IvWs47vbP13GXkFVF7C2v+qpc4XbPUvnqyUWB0DkaDto
	ywWaaMVSwSfldhG81dE1R9l9wTyrrRHB960yizDpWcIMpc/uvAVgvD6YBUwxXaTd
	MCyOPw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy4150h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:47:01 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5360b8cf8f5so1077701cf.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797328020; x=1797932820; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=;
        b=S/q59zJYeT6lO5rEoN/B7yFg2Hti7V71+Jo55DGkwuUZroJsxZ2NEWNX+FIum3xyUq
         tDj5f0e6q0K+4/p+P/ORZxGVrHg/o9TWbsS71gR74CLIPtZgVO6TnOGMoVk0smTtPh6W
         ES3U353xS8DukuKhsnib8gfQxnb9W4Xg7kBrp11P7nzo4p1ZkwYNwMO4XJT7rIBxXzf7
         5a4ZJBBpu5SqJYHSCP85RIY9+RaQjsXx4ZDSSEnIDaPCd6KqBLGoVmC7DThLgLdu2/YY
         DZ2yhBdtKztPZ6toeZMBog3EzpUSh7ZFJkj0pCfCXfs1BCGF8e8ASNINeAffbl2XafEW
         XpeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328020; x=1797932820;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=;
        b=QR2WhCXsOuAMI3GKllHmZv3hd3OIyAtSZnfN9tZwid7dxnewEAoqzvrr2X36ys8c3m
         zW4Iu/cTKdob8YmqEv5DpMP5QLHDanl7VYkCF2UbBbU9IjjOsF4WyDGzxde6u852KgON
         jrfT/liaEQCbf/IYBeE3Md9nT1t2Jh7ZOEqE+I3PSUWQB9wqcy+/OHGhjSkLqr5FmVER
         ljsV42fjm7CRWjoJTqePdY3vI/cReolPznqP32wJ0fUz4wn01wor0gDpCDSERr5VQMx7
         i9fXIdan1QZBqur5aYtDbXI77s4LqkEEQ35JSMr6pxernAXwuqYiivEBeyNAmkdREszI
         0m3Q==
X-Forwarded-Encrypted: i=1; AL+hErHQjlzqgVMwDt7pE/06ri+1TQHJFWV4EWLhqUle0rZVawrWkegUkYx5788G1NHx4z0uqXBQlsEeCn124Q8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/HJVtC1Z360m7/XBrL+xI5oRk7TwFoqw2VpDh6Hxw54oRekdi
	E8ZlZ1+vyLnCGnNnSTaFrr3ue9IwP9LOvinukBO7la9QRsrGo8I+/yh8MjMtQt3sMzy8mNVHz4G
	LJfQiVc561VFaCMQgpuA4N4Ad0+qyiAa3JYXWX+k+OJrlrnlkqWeOYYZ7amIX+bk/I68=
X-Gm-Gg: AZFdTZf1/4k3Al++oed9do6vffRGDfnTVNh6PkukJowd0x43qs5h5GInW2vCLWPgoZf
	+od/htgPaG7LHtXwmb1pK44gYgoLN+MJ9NzvdXXRIEfdfsp+zPdo4tGCJzwpq9vfNqCIxZwTBSD
	Zr8lW6SyHOqjCv3pqC8JKkqzHNXo0zeoFa9tT0vUTJWEDZSSdl8ft3bkgD3RbGqPY3xTg+ax4Q+
	lgRAzn8aYkWd6xEf1nglMBT6Drt5o0CDcGhpcl/MXlpdagTh5GrOM8cLDjdjuwLOqvgZp5UIR58
	xoW7VJMFsbpyDKOSq3m/+NSE/wzWcr1GGid8qAwBBuFSd6HLQSqeUmZ4SUVG29uZKnDyxy2gka1
	LkeSVqb7gQRnMf1aDZtK1k1G9L5zVkG/mjanTVLD8jWAs/w8P1qeQ7Y5shqFBhcqIop2fxl0=
X-Received: by 2002:a05:622a:4d87:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-5602ff82c0amr35945811cf.5.1797328020059;
        Tue, 15 Dec 2026 01:47:00 -0800 (PST)
X-Received: by 2002:a05:622a:4d87:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-5602ff82c0amr35945071cf.5.1797328019478;
        Tue, 15 Dec 2026 01:46:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363e80sm39882566b.7.2026.12.15.01.46.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:46:58 -0800 (PST)
Message-ID: <b4d5a964-2f0a-4091-89bf-28b1b2287257@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:46:53 +0100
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
Subject: Re: [PATCH v9 7/8] arm64: dts: qcom: Add initial support for MSM8952
To: muzafferkadir@mainlining.org, "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar
 <jassisinghbrar@gmail.com>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
 <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b210c95 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=WdQf8cBVrmNyLlXc6-YA:9 a=QEXdDO2ut3YA:10
 a=TpgoBOgV9RAA:10 a=uxP6HrT_eTzRwkO_Te1X:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-ORIG-GUID: nZlLFK9hqJinCz9EoC5y4fkUlxTHOthj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX82tSF8bND5uH
 C6dzlV7SJxeyDo1vcgUkKlWyptaryRjd6RNL1qA68g4KOZf/QL96V0qOYS/4COxuqzf1SSt4+/2
 jHWUZH5hWhXJPxaj6hSaOoeyLB4jLHCpzvKrpwyOCkWb3GCGKqfrL1PhKAR4v+zoH9n+QU9fV1k
 Y1e30+IkTAXchxJ7mthuKtnKX11QJdnidVOY7BX7uYLXgRDMM15oxVyzifxs28PyYLDUP9aTBuz
 TLBTbbd2e3XFI/PNVHR+LwGBR9I0A/EMebDNn9QlSAb8DMvX0eXul7rp1mvzezIiyhsKyJt5Vd0
 FJ2w8TfG0rKBtZqpvUjb9BE9SAWA7ZzPamihljXD5JzDuKAI3lK8xoLqx34eKyNnoypGAB8zo/f
 ovaBZiqeFZFgxf11Qz03JelZhjsrFRqhhrg5gVswGm6s6DA2n/xwCIoX6j479r8sakD2ZijGlst
 gDm40YYHJ4xlCAe+7yQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX5o80xhI7Qt98
 R94opKXMBRPI0C2waBfsfcCjnGazzqzqFUWp8tyhH7ckh2zTFzUesWeJ3IF8DkNre9ayeTatPKL
 XfakWcBwqbgkwiiyZ1dsESAe9FvBtZY=
X-Proofpoint-GUID: nZlLFK9hqJinCz9EoC5y4fkUlxTHOthj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150038

On 12/1/26 8:43 PM, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add initial support for MSM8952 SoC.

With the other comments taken care of:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
