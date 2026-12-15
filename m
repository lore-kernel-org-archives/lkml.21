Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343025;
	b=LshmgudBoXZhmQQunsLL+VH08GHc835klg3MhK/IcVBkNKiJrsWJAhCiwCsTtmCCYi3K
	 eE84mJUPyOGTbFGfpR2G7wCDlk0Fjl74FHXRaNZRK1SVkoP0BJva/OTY1R5FaN9xS7GhV
	 VbmSplpr9jOwD8AnIu/f+20YIQBRyJj0ZRWIrIUFGv+GP0BmLevyNefo+rNh32hImX0b9
	 5+1epBMbifxImfStuZS+NWnjg4YLXg6eUi3QFxh5IUhy5BsEHFlEO055szBWUb12QHP5l
	 cJiiHkYzJgpJuziV+w4AIvksLku6Dvn7YgcyGvuDiQeaHAwyg2tziB2gZD9ksDiOBnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343025;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hRnSpjkpO590/vblYXb9/z4ditRyAsnQvkCRtwVEELs=;
	b=mQo006AqgZZQ29lQCdKtCDj+VZLpnZkO/xoJILkPMHB9T6THEAxODGmFjQg6c5UYNJYo
	 sEVGUXAQPEWwN8ec/8tSxCsMSFnScqZ5rYg2/pjGTG6hTeBSPZqOkJ0/nkUNsrI73PwCr
	 7RuassHk+EcEe3hXJ/r2Cl0NiADKeChQVQHwvWX1jWnPBRkoWfrrvpph+0jL186hiNmZk
	 pIGRzZRvFrLwBjtRPNRRyI/36NLTp65kIpnXOxMCHBV/qLA50vh7KMuwZqbiIfjaykqOQ
	 L88Zltj6dIfWn6ko9RkKh7ZPYk9vi/W9Sp1OZNTDsTUiyncRsT5bdLNmjN1Jfu1MMBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JGiYAxeU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GUYhqqxB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C5C606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6C5C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JGiYAxeU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GUYhqqxB
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD248f2573061
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:57:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hRnSpjkpO590/vblYXb9/z4ditRyAsnQvkCRtwVEELs=; b=JGiYAxeUSTcUD2Lz
	ep1kWjyn+0OWe9F09ZZCnynHdC3VwHSuWfcWgcI6+LdR1lXefFgBMdNRw32+/ks5
	ghqUCm5iirc8cI2AKFh6pBSDXH3kwJY4MJUCPg7M7uyTx72NWi8VSRwjT3Njrbo1
	IIvNt6HsOBToK+HpsPTEzwGNFC7VYlDo03z1YjPHjmhPPXnjs0L7u9G7OjOpu8Ip
	nhP34LW/Rm0pYHx1YoMEKLgHG6RFrNAKVvnKapnE1dyBcyM6AEkagHUsEUmswZZ3
	cduvQW9CDN2No/u07cJP1A+XGN+bzgeY/yRcOCv7U0DXCHKAzqJXdwcQBhQ7mPCk
	tOW7TA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy427v6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:57:03 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dc507006bso2009381cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343022; x=1797947822; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hRnSpjkpO590/vblYXb9/z4ditRyAsnQvkCRtwVEELs=;
        b=GUYhqqxB+TyUvBTqG9/RO4FfFhSjR2T9v3sjUye7fgfirqHGZTNGMaBIoeYYq0m8uh
         9n0q5RN+V2gkmAp36q8O6WmpRASrNKIbpYxtAyqhBU4gZFXRu+Kzw+sPy6D8DEei8xcB
         9BxgIbH2TApkwyKGe/BArojO+Hnq8+sGIWHiKvouJCfX61Mh5Cr4ELRhyBIxqJfmBg3/
         1rwJT73wYC9w47nnj1rDMamdLFH7rCr+8PZBR+3lowkZ56xaezGQgTnEbZrm8gOnLC2K
         T850xfavs4JuB+ogBRYpFzMZZYthAujl4lf3/4XsT5x6wIkglOZNRAx34L9vLOs9fU3v
         54Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343022; x=1797947822;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hRnSpjkpO590/vblYXb9/z4ditRyAsnQvkCRtwVEELs=;
        b=dMdePugr+axkFaoEJvwu1/bb3L5ssSOU/Z1sNMulu8EKxtas1Po/mDegyZw6MXLaRC
         Jj69bEp9bt3S/pccHcqykWcNOg0dXyWvK8QVzCoblnipgoQMx19o0yKTLiPJrF48U2hE
         KESaeQgUccLbPrM+GhPDFja6wbleYlWYq2SI+pnOr9jd1wIPndb93ocQjhC5o9jNEcFb
         8MokdUOZTx4cEEHk+cuPhXvuRh9ChEtC3bwwV8J5isJjDy+6v9vj4PvNwhDt8VShlo2x
         wVjUztTtKrMtd/eu1/M90K+IjE2vMFQ+t/GjUjY5BKaaPVctjYVdDAaR5wacE9mq308q
         mqJA==
X-Forwarded-Encrypted: i=1; AL+hErFKpVsQ4BmXUu6rdELpyE9uvWJfrle4CROjqyLgTDgXN/BaEQeZZwoeuPjverzgvgM1ZuQ2mK58e0Nup5A=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+H3Qp4E6fBkvL4p3Y9KuECwks7sT54D2SZ8dGnQ6r8nd9Ih8L
	0QtPBWGJu5QiZ21MD90G17roxkAHtwPOpyWu2mQiZ0RMJNZAkUqwKwigNPMj+f5S5SslUKmH4ri
	6s9NLjSCpp/EUuy4dCdMBZj9kWFi3LKpJgv1pFci+YrZxenVuqX90NKgtzsdSFd50jAw=
X-Gm-Gg: AZFdTZfIBdXHQ1Tl8vgNJuxSW9FDVjqFbmR7rEO4ss/S8SYMAKFqvJajgPNrkGjfLqO
	whAF76UD+JOpQvxX637Scz/mxNBd5qVfwapFLRpqpyeNlfIV2PWBqqc7LVMbdmYPVF9o7IoWs8J
	RHZRhC3avBMU2V8PKTPq3CP4ymvA24EODRccC79Eywqk6sYAsI35e+wzT9vhSl5hNR1eqWASb2j
	9tgaIKF3JacBSrf4boh3FYkHR1LCCiB+IVOejRfR9D92R2cG0BwRQXH8w1RKbgJijF+wGW2QOxL
	CDKJn9eG/0HCyD8sC+sdJgUlYQsQJQ0NasSs2hZoBPhtt+YfcWMoPICeov4lpIMvTuXQ4IgXMU4
	GklLuQxt8F9zuWzRzDBAwDJVTHXqdSA+K1+jQ1um6PVAtzCgcDDBqU6IopwxYD/QK+UPj6aY=
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr36556541cf.2.1797343022134;
        Tue, 15 Dec 2026 05:57:02 -0800 (PST)
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr36556111cf.2.1797343021710;
        Tue, 15 Dec 2026 05:57:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ed80sm64907766b.40.2026.12.15.05.56.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:57:00 -0800 (PST)
Message-ID: <f8fe91ae-45a9-423c-9c4e-ab00357d5a6b@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:56:56 +0100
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
Subject: Re: [PATCH v2 03/17] drm/msm/a8xx: Fix crash with devcoredump on Hawi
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
 <20261215-hawi-gpu-v2-3-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-3-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX99/L1g7/KDxD
 1pFOsgErz3w3mfQA+WzsrIfsvUAUWOyCSa0u0RDWKB5gBgHQJkRBMWSTraVFhuU34EyXqUDCdTt
 z/2UCy5oyqWB2jJr3TY974ma5L29m2U=
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b21472f cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=j7bSIOAXblkTJh34fMgA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: X5RAx3PRUgkhGFiu0brV9EQ5K3oq1sKG
X-Proofpoint-GUID: X5RAx3PRUgkhGFiu0brV9EQ5K3oq1sKG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX/p0R6npKi90F
 SxZ6VCLvc8fq0ktNOFS54RXW43ICG7rkS1NQF7X/Im+pxwUDZ7ZWhh9zNM7I7YptlSw26YqtwLq
 4d+2UE+0jA5rvD0vm2+LOmTwqVFXZmA85LG1DVi+KXjtj0UCvezjKwl1ldmbg4Ti6P61StsJPS1
 NXu+7jl9IDTAkwjIMe4QhZUWWdwE7DCyKBZ10EgkbMorbGCq3imf8nlnB5SitoymH8uImoCyfy7
 syoW3K5QujdQCvFb78TAIlF916NbgixcGb/rIDISDkV05mS2IbC6Q0UjDD4tAmURoWzXQTRMmoB
 AmTPTTMBNSY0K8GTHZB97ppQFNFO8nsUZo3r/tZq6eituxUUDU75E8LstH0WL3c9ZseDFrqt2nP
 KrLFyVP124ie3SsnMghbYkbblxhfeg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 suspectscore=0 malwarescore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150055

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> On Hawi, devcoredump capture reads GMU CX registers 0x20415 and
> 0x20416 (byte addresses 0x3d81054 and 0x3d81058). These registers
> are inaccessible to the kernel, so the reads cause a synchronous
> external abort.
> 
> Remove this range from hawi_gmucx_registers and update its register
> count to avoid the faulting reads during capture.
> 
> Fixes: f3816c62a065 ("drm/msm/a8xx: Import generated headers")
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

I hope whatever generates this file was taught that fact?

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
