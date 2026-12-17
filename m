Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512424;
	b=DYuKlKvMfTqI1eX10BGWNdZ4/rhbFyeL9Fa9EpQecHN/F7n0GvvXlCJ7dML2C1I5sShF
	 CRO6LzcBkHoJcR2KU890hZLU6f3RxwrelLSyny7FGfZv+IC/0VZD1FHEfgPZxWyK+eN89
	 RZ1g2iKCKFCMhye9nRIXMLpICmzkGPET+boAqA4v+QAe669h3Qtel2IxwHCJkvVVI8s/o
	 mBFkTZe7Efp8f4Jk93iNOabmRtQf/0b4ArxN6GHBBEraVPJp0lI26xV1+r9NiBlQgs3Ey
	 rBOmh0xl2dsLSkE2uCwgKIzt0RSvzfmZOTXbnYMRKT3DRq+ya3Y3QksyMNGbJW9fLUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512424;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0jB6RKl58m1Sz3CFMGyW6ZbL8AF0aLk+4MpELWG1JVE=;
	b=T3k2SeTv4kzo3+YfuREROn1p7DyyzGEFMFr2uEYI4RyI9hh9TpZkKGabzDhO47NYQzVS
	 G5WXnUAUb4idULAkvdXordJcTD8yYf712d11/84B0FUD5FhI6ovUaEerei/ZdzHp8yb2l
	 xvQuifXrnkJ36iQWgwzMGqY/XfDpNWz8jkBiJknocOk5nrpZHj3FjRQcUJFGoEvEz4TL2
	 yNLAnsnpenRZthOJuxVqEZBf5JuY5XD/MZvpMd5q41ctZdbO638OUeiQnk4dj5L6rAhS2
	 8i5lWkUdqPZXfK85BaDBkTLgH1xW2XVwUv9HSpG+PVxovyGS5pNcgrsDsiy0TwGuPGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlM0ZhLK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OTeunShK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB80606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EB80606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlM0ZhLK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OTeunShK
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQTYD109740
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:00:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0jB6RKl58m1Sz3CFMGyW6ZbL8AF0aLk+4MpELWG1JVE=; b=ZlM0ZhLKSBWCHLsS
	P/LNhby9RD5VM3aby6PhSSFIxHg2PwOXx9EJx3CQhXo5wgGF3wvbkLgmYgZF5xsV
	hCh8jzBv2xGuDsBKbSEMCz97JmkocQRCJPIKqUtMBDGTNUA13vsXpz9VL/8cTx8C
	oPfMoCO8GP/DCBcU3rjJKlyzbbrVnnvZyrJy+ZoG9QjEUSpnyc3avKvknyAeUs9Q
	dadQmJY+5Oa5WwtSWcSN6JNY6pKdBUymdYIVnVie+AFt4rPw8HlX+s4LfE8Dsxr4
	ra/HbhDH6Z07wTGisRP/DwVKrtC9nnv4zulwZlH4aOS5CEjdfJi5ATgx3Sc7SNYG
	xO9FhA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s0egn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:00:22 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55eac84f7b7so1971461cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512422; x=1798117222; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0jB6RKl58m1Sz3CFMGyW6ZbL8AF0aLk+4MpELWG1JVE=;
        b=OTeunShKf3OYfXGrf0ptrp1HTyTEO4oG0+fmTHGEY7YFQWXl0VTLmVaDO4bxos8xHi
         iDWNCj2qhAI3vSbyoPGWdAsvuksWCoEYtLoPE4oTLtV/KDkZokFYk1/KbkiLsqC9kwma
         JKhSNo9zOdxJpa+Ba2v9zDDkTtkcJAf/Gu6eWbKuHxaKqwdEslXpWzMkJTIoyTOzGoS4
         Er2qKrr+YJFm2FmMer1/fJXrh0MLEbtaKovd3abTOB9HC9GmyxXcWlx4ceu0r9oB4TDP
         ++/l4oabB7lvB1FAF4C2khn/BT2WYWMSZc0vikEKBnOw3AzubBBaBDvZ42qxVC0UXXjm
         XQIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512422; x=1798117222;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0jB6RKl58m1Sz3CFMGyW6ZbL8AF0aLk+4MpELWG1JVE=;
        b=hZutH43Yzwu15itrwDvj/J1jZ3vCfWvGrlJkesM6c1Gk0QlSFGaEpbJ16iq+SLVs/h
         hOq6wKUYkVrPkhDC2k2Ez+1US3MUPWvUtLRoZGLapYmjiSuNOExLzVZC6YooI91uzbxl
         w8TuFW6e4zpc7MmVBl4VJJacPD47KCH3N6SaRjn76a/o1psOirZ6pzgyMe7kdS0i0ZpS
         KRPYXWy6t29y/2kHy8MXK1S6nW+3G/9DsU1zWDWIJarjKamEpbfNCUOZSWymu63labPS
         OcUPYKKEYWIo5y5Wk3xk93/F2USPDez9o3r8yIY0FVIxQ6oB9m+6XIH60ZuSY2pFWqr6
         0qdA==
X-Forwarded-Encrypted: i=1; AL+hErHIgeu9mw5VQaBNnoAzqIKwVRbq3ON3rNFD7vIWXXTdNIeeFCeFPQMGrCQ7r+/CMEYJmjVg4OFdKFgb5uQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGByxsfGnCOUCcbaKG5JrEqtwywmyyXgBNgmLobpH7K/v14nTmi
	PXKqtC6PCnzAs6asvm8Riw4FFmh6Aem/QtnNQ6DzWgQ7fWL+wO47j2dWBJVulrV/XbP6vsujnEw
	Y45CX19rvm+MtoPeScgMNPsYW1DC9XBjuPKaXNKz869xgF75iNgEWvNiFk9zd14cyfRA=
X-Gm-Gg: AZFdTZc8Z7Sv9HSzsbOE+kNh6Vfp3ueT8HlIfydWLKEkhGA/2AIn7n9FqhChhkTosGy
	5tYhXrxl/8m3oImchGLQGimHGJxorjM/DplGFJKZlFxU+7JVEIMt883ohRGC64rg+0ZRy9moXaH
	f/n1ecdtNbp7P5xGLsoJq8qapxA8+lA+LVYd9lJg7c7SAVwBMaauQP0ofiIwQUA2JKEap9Q7oYz
	YiJW5j034go5RAMs4yc0Og4pg7MKI1A/siXOsO1r0T99apE3c6HJ/9rgrDfnhnv56XsVmuFvWrK
	RVncyDShnLiwNt047gv1VaKkYqqpMYhuMFzv503RpXeiEO4UJbtC7zjSCjFNG/jD8aQEieE4JCm
	ME9VFjfGL5XTCRv5ACmPJ0Mmm3ZxlP74wE2GRgqA6MlrNG0LEjRWKUGEStKGJ+0KakCQwMv+iqm
	bO1rr/dw==
X-Received: by 2002:a05:622a:8353:b0:560:4026:fa88 with SMTP id d75a77b69052e-5605086dab0mr27456951cf.2.1797512421730;
        Thu, 17 Dec 2026 05:00:21 -0800 (PST)
X-Received: by 2002:a05:622a:8353:b0:560:4026:fa88 with SMTP id d75a77b69052e-5605086dab0mr27454021cf.2.1797512419799;
        Thu, 17 Dec 2026 05:00:19 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f0030bsm167536466b.82.2026.12.17.05.00.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:00:19 -0800 (PST)
Message-ID: <099684a6-d121-4814-bf8d-1b6a5ee832ea@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 14:00:16 +0100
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
Subject: Re: [PATCH] arm64: defconfig: enable the CoreSight ETM4x driver
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261217-defconfig-etm4x-v1-1-f4b32cf52fd2@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-defconfig-etm4x-v1-1-f4b32cf52fd2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: KoXbjAGGwPdr9T-6YNU5_IoAIhdqn6F_
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b23dce6 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=MGFXocrLrzF6y3C1hHgA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: KoXbjAGGwPdr9T-6YNU5_IoAIhdqn6F_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX7ci5j3lTovsj
 WIszSH0FqvLRdDySwnyf9NKIJm6hA/4fbHZ3aos6cbdz1/ibHvwfin3aUjMyvmClsn3rTjPPKuF
 S4eyhAJ5adwcN1DAdbw908PCXD/MqCZcLIH0jUML/vkSARHhGovxFjilb2ObkdAehkIdCCW1d3Z
 3S4dMiWgrp3wll90YwMnzrmQMBPDLiq5CZkT2nfqEzo+cCKSWa/XoGY2QGdneRDAtzAaTrVpGFQ
 au/t7JLwsvWLbq99h3eCYbH/uDVpSifzWY/YlEq8QEFkjX9N4KmlvWQoHlOBcQeUOJyjXTlGJaJ
 x/3+hjMVq6sJuK8iWtOCV4pobbUOk39EoW6NSLw+H7VYoGrdL6YoA0upWFrxBwgmZ9vd7LGV+AR
 JPL0c3XLSlZRkynQ7jzfwiZY9SteKXw5pSr1jr2u+0qdBTUlMcN3HccWNBCxtVxXTynpWhtQFfg
 KmW1Tuk+rDY5J1gSXeA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfXwB/x4yCVdYA0
 532f8pvpVPCYqfgeVUoGDBuYd5Nuar8bzagllT3eg2r4/hETxyQSZ7sMgtZZWxxntV/f/OjjCiP
 XEuvEKJUFH2TvWzqXFj2VsArCnH8fwo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170051

On 12/17/26 1:44 PM, Dmitry Baryshkov wrote:
> The ETE of the CPUs on Qualcomm SM8450 and SM8650 is described in their
> device trees, but defconfig doesn't build its driver, while it builds
> the rest of CoreSight.
> 
> Enable it as a module, like the other CoreSight drivers.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
