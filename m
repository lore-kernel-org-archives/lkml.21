Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145354;
	b=pcXN1DJKbL+ZSKGf5ZUefIUgGcNojXggnp9lyIY/tQ0GqQY5+G86VD/zv4Ie5X8Vg+Ex
	 wn00kXdUj2PoqWw0bgVoGskZ0zrbi0OqaRiTtSpvwL0FrSLJF91weMcNj4wxqcaplo23m
	 I/onfx96k569RidsRlpvuju2rmQ09PUGEKwUTkOEk3tgfL6XMQ4BZUGVDOOgNy6zMoogU
	 3xtCJA7BQHvZSpOIRuzy8RSfTkGlp8k4jBpoFeMJDwfZ8HfROgJ5ROKkYfyjJdLQhnsFj
	 WOsBS5EuSpMrrjixeRZ5bQ3AJ1I3dMY7LSdVUVvqbINw1HCVivyeerGEvO/jT67Gr9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145354;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eiahGxIvbE+cnEPHRIp0HcG/Md4a0xhfuKXFLsQJYuo=;
	b=x2VFxcjVG5RH6R00m9RIG4VbpZQlUl3RBBXtIksvwLoLwsHXdG+2vQvOvTxxDXieEPJs
	 ugqiNp/I1AvPBxfJjrKcBXyDqfeYunSK4nEKik4Hmhsqi2wIXKtPQf0tx7ESnxhg0pfl4
	 3VqsDv71pv4nUw7XBFeSJ7X369FvA14aFAaxKG+WZdMxXDxMg2KQMky5oCFphlFYoXJbX
	 G2CaWzZ+moU5wwF9znXqHEULDGQVvuHDy5u+JGO2G5M8wY3v5MJkNY8/MzF9yHVab0W7r
	 /azD5rrGnuJPhFtPm8J+6SJXZZ62/KuoUzk/ANYonnKdejKcyviLyATlOYq3Tms8KTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j4HQJTc7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dmBa3YXh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E44A606A683
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E44A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j4HQJTc7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dmBa3YXh
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6te81079616
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 17:15:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eiahGxIvbE+cnEPHRIp0HcG/Md4a0xhfuKXFLsQJYuo=; b=j4HQJTc7YCNrpGId
	1dflENbntGm6tPJKZ//XiVQSUj3aeCswwWUCR52L7vGPLTumUvTC6V11FLoZrXdc
	KlJ4tsebHbmbRSa+/sywawdxX95PFtoKi+0UVJUzoVXL629N4Wv8cEE+MeiODcbK
	4kqt1wPHvD0Utf6spoAGR1sjLJTuvT5T3NL0hV/m/U1BuJbJt5SY9YXVSQWZjNKs
	2KWGdXbV0FWR8cz55F+1uWGIlvNNmOQhuvvV9UdvwgcphO/14z8uibq1R5PJaAGn
	xbIABJNzpAcZ2AUbA0MZ2hRMsDWulWYOI+AzlL5p9XizQEale0z3yyMPDP7kgeoo
	ngsI1Q==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth31xt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 17:15:52 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b587ffea77so3566659c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145352; x=1796750152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eiahGxIvbE+cnEPHRIp0HcG/Md4a0xhfuKXFLsQJYuo=;
        b=dmBa3YXhKQLtwDtqLkJXGDG4GwE96wjVvvnuqlUUIH2YdotFejemNsZMPdzt+W9SJE
         RDA4yq2zyyNL4MwvuPqH0YxrAHsnpcvrwoTvfFD49rGVy76iWw4NihmSdOM1004qDR9u
         yy1a+pPEsr6SwQ5tnZgBpE6hrmr8uuWniJEfIT7UV7bFCDFRf3xl1vgMZE1bcTkM1XrV
         WOMyxJ6e3MSmnm3Ah33bTRr0qTHj5sencKICGH1pg/vMSksRQlmn+j1MP9D+0RBmf0tD
         o95WnmjoE8hy26rDJIoOPU9u4SQKT2d/jOpRi3UfRxN9il7xIHgt9C0SBIZfGGfFjnIE
         dZeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145352; x=1796750152;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eiahGxIvbE+cnEPHRIp0HcG/Md4a0xhfuKXFLsQJYuo=;
        b=QccLDe1Foqfvqx5DZZdUjx1Pkj00FSkKIXSXzQkubdw9Vud8oz9TD1TmmxyzBAZZYD
         h8JXUt6vt/VRvvPUSXUa/ZarcwM8CYABPlcnXuUM7VSq549zb/7s1MphpJxoTl85Rzbe
         k4ZwHizSR2EHnxP9khp879rKZTH1AfG0xHoP2IkbOQTEPgcjI71hP5EspRS9dks9DxRc
         WIE1VQp4+aLX1ZERqqE9DiMkI6PmTybfUxYPFd5wj6JkMNWvoeihuJekn+qpbs2lBi2i
         lirycv+LrLZgTo2NdDfDCZPiiFY2TwSwKV9LGiu0Y/aK+S1YnZ8ZVMXX2F4NDIKjluM4
         u2ZQ==
X-Forwarded-Encrypted: i=1; AL+hErEkOBrIyPQF1cUi6VcNMu4SMgJh+qZQRGaDpx/VwelQz1rpnwTKg/Vk5Bfh8aEWTruDbbj8TTtUGjQPw+o=@vger.kernel.org
X-Gm-Message-State: APuU4Z/uesrnEJIuVNJaYvdUCX1X7VzbzTz8GyRW2XYOXEOfeoLgfg+x
	7NEVXkaFXqiqYqirVSKuok6IOVqMZVVUUZ9lh1nWWNRf8YfyuvTEYJRbVApf00xXh/5rEd89YsZ
	2046oPu4TGr1xHTJpheTxcfS5ieS4o0sivL0xG5k4bLKQWXydO3W1+B+Zr5FXrzKOlM8=
X-Gm-Gg: AZFdTZcHvKV4nFEvm14KkInQIufVQjEVxxya4kY+Wa3XvAiaKAWneorBjdd1NuSmybi
	TJIh8HVYGtkabG/msQNLrr4wijjl7kw2rEsi1t4Xf0hqqXXZ5/UCB1PZJ98IzYlNglw8+tqdFbw
	WIhnCzVRQ6TfQd8f1NUuYdUBvGzsHIfCmMB+21vNRHynT9fIPisRPD9SPF+kwcajHmosSoL8O52
	9ra1vbOz7dIrDhmXX16kq9NQXyzqfCb2s1GnWqHW0aaPhSm4FWRiK5jPVF1YUtWsfMLdjrzJtZP
	qcvlYU+YwcGOfwaE+B/qv0go6f+QXO3nUiKtDmm4Tkjufy6CC87fUKJXXPf+Vsj6VrAOvrzx+/+
	XbipOqgAqb96pcdCXAkp4C5KaB9qvptHqjHiL7ncqMCg5g76qI2W+0xHRONaEsxEUmTN2Jf4I1Q
	Snz00sO0KH
X-Received: by 2002:a05:7022:3c04:b0:188:e51:e86a with SMTP id a92af1059eb24-1b5567dd1c8mr28637403c88.2.1796145351956;
        Tue, 01 Dec 2026 09:15:51 -0800 (PST)
X-Received: by 2002:a05:7022:3c04:b0:188:e51:e86a with SMTP id a92af1059eb24-1b5567dd1c8mr28637378c88.2.1796145351244;
        Tue, 01 Dec 2026 09:15:51 -0800 (PST)
Received: from [192.168.0.112] ([124.123.195.248])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm46001219eec.4.2026.12.01.09.15.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:15:50 -0800 (PST)
Message-ID: <c271eda8-41ad-4113-a7d1-8e7b5eb7ab8e@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 22:45:42 +0530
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
Subject: Re: [PATCH v15 1/2] dt-bindings: clock: qcom: Add LPASS VA CSR
 HeartBeat pulse clock
To: sarath.ganapathiraju@oss.qualcomm.com, andersson@kernel.org,
        abelvesa@kernel.org, sboyd@kernel.org, bmasney+clk@redhat.com,
        jbrunet+clk@baylibre.com, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, srinivas.kandagatla@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130-master-v15-0-274a1526c9d8@oss.qualcomm.com>
 <20261130-master-v15-1-274a1526c9d8@oss.qualcomm.com>
Content-Language: en-US
From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
In-Reply-To: <20261130-master-v15-1-274a1526c9d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: vjZKD7BiNH7XJLFz08pxvbRAshR6irta
X-Proofpoint-GUID: vjZKD7BiNH7XJLFz08pxvbRAshR6irta
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OCBTYWx0ZWRfX8ctNDLQaD+KB
 Zd8+evM+D4JRbMzVmLYeSHi8F07BKvK82MnOLn9faaiYT0/FgdmcY6Ha26DWT0lMjiuIFT4v5V1
 hCuNAGjquaqYe4fz916uCUK7Kc8W1v0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OCBTYWx0ZWRfX9c8snOUkxMaD
 ElEhT1ZlaN+UW6YRawAaK59S4kkdNC6oueFTs2RRa5kPlrhnvyVSsrGZwliONGdhlcLwhWlyZKX
 E+8WFwDAIyovfUmtyTPZAdK16w+V4ovrv2omtvew7Fiy/0mGtf56O0DKViZz5rBABuPKYeZfWah
 Eqr3HRQsuerJqHAScOnyXOj6EjfxQJ6+xb/essAwl6DPMIrf9prAt3slr2kv95dZvvU0mhC5ma/
 QC5XW8X7A9l8Nu3SuX3jqlFENZ8CUx5BQ9njCzc0N3Y6SyH2HXedvKBpDdy2gO5YhLMr7frdHAS
 uWw+mEUIxF+j5Lr8ru6RApVrKzDzpqEkx/seRuc9/AgH/nlmJdVFHRrXtP0ZfQQEdXyCbZ/XGqB
 In49gqWaAyh6Hr6f21lPOnb/kKPt5kL0wcwOuIkzP4qBWlxB0fgNApWA7sz5cBfCqZTzggtB0FQ
 Hu2CmEa1FCNCbUr1E8w==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0f00c8 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=qcU+i4YklDz4WcptnmC1vg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=Y4doX2lIe-IihnvZzhwA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010068


On 11/30/2026 9:04 PM, Sarath Ganapathiraju via B4 Relay wrote:
> From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
>
> Add a binding for the Qualcomm LPASS VA CSR rate generator node that
> exposes the lpass_heartbeat_pulse clock on Hawi.
>
> The HeartBeat Pulse, also known as RateGen Pulse, synchronizes the
> start of DMAs and Codec Interfaces for the audio usecase and can serve
> as a periodic wakeup source for the DSP.
>
> Require the LPASS LPR and audio vote clocks to access VA CSR register
> space safely.
>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> Signed-off-by: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
> ---

LGTM,

Reviewed-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

Thanks,
Prasad

