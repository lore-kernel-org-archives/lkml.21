Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535907;
	b=ztbMuSlTSvodLGlSjDmZSQT8gV34E/gdbCTFuwm2dKIbYsLCtAAUnDpPlQjtePmqO1LJ
	 xwzIGrAhPwMm914V2ewNNmGJqt9wJ/D0OGToQxJbhwEfFsA3UXF7Q1vZCItlkp2isseud
	 KwXzop6ieEadzOhUGkoJ/N10t8WO7BxiTRX84LnEG/586VzfuOlpn4Z2v5F1ZYcFXx6x4
	 hETXHO6fp4N6WAXNljWMZExnHA5h5AXdN0OU7zHNHE4uWEJsNVyUIQWiYE+pgkEyKgp5n
	 7WhzK0rJjeCrD8SSmBFMzq0eH3aZnipHK9iYmhdnBeIP/sqC0Kt7xQwMGFUIYPuYLRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535907;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HXsuQ8hnFfSx+p3gy9DP6gu+7xTdHlW16AXAUcNFGJ8=;
	b=vSnIedtmhwIDG/AsvgJF2UFalfidFvbHbmLJ0nDyJhRcVuKFaHrd2pbknXieoNcItXZS
	 l8Hd4k2hrprzhrJfFCghSFJPpbq+wf8xUdoVmulloWMyMOKSw/McZvqA4zeseBLhWNNVz
	 ngNU9kDIsZmpXNp39h9jZveZwykx4mymV0oYY5Pj2KV5Gbe2ZWj0AENlByPbiAtun7l57
	 g1kDaj6ZhPU3jg4Bs1Tch95BfgFg4uRL6/vFjp1nFzjdeB7h5+RMmUeA+pwTX1Svct9Il
	 4itR81mDkQJYulIb/gcO2jPO3MHM2hUb0ejmAALAOFbO4rGBygmzVzkQ8TxRKx5CS/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ovh3MWRd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZDcZO19;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DCC8606A684
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DCC8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ovh3MWRd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZDcZO19
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kUNJ2522939
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:18:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HXsuQ8hnFfSx+p3gy9DP6gu+7xTdHlW16AXAUcNFGJ8=; b=ovh3MWRdPXgmsW6U
	IctcE9o0n4b4kMnChXWLGfQMFV+v5OFVA6gb4llRtFaV5D7kLnbHyVG2KHbqRu/g
	8ggwPTGKz5Sul/uNGBHP8HK6W5gPBQMfQvU4GRhaSw2A3FRJ95jHTSViro+tkBzA
	DKKAkNJq1nZZV53h96gUSJ7rjQk9MT0KddcELZ24Mf72FlQThJ1JaJ2+xmNoMmxu
	XlWtSGVFT7xlQU6JeVDBQggn2EW6S2t7jR9WAeeE0/qMfD6zunKZ34u9E/30WDNy
	6wjmhnpLx1vy5RtazTwP2830iKx5tAiD9pv7QkRnWAnxL0L+nf9vxIcDtey8o08w
	TNClhg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juphn3f3x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:18:25 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso4956977a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798535905; x=1799140705; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HXsuQ8hnFfSx+p3gy9DP6gu+7xTdHlW16AXAUcNFGJ8=;
        b=bZDcZO19nHv1hBHkug/GzaKWy0jFYqKM2uAU0G2VMNjycIi0Cv4sYjGXJDitc0S6xu
         +zyIRCdd/nrQ4idnoAB1Eh3qauhUi7fjtfOA5HeG8JBJrbx/iQCc6fEmGfw1QsXNyRbA
         lkbovmfluvP2SPtQaW8POzVapyvCzXTXh0ZgWP84zStvaxMTW5z0XCZtu/Bl0jpfKVMR
         kd5HTRB5ESDoGeJkUnaluKM2cCzbwKNxg7igmH6abc1wJD3FXLwyxvQA4ORHV7tMRjsg
         +/vIIaF3hFrwuKa1RiZYnLEoHM9vlDl5Z3nxHbhHaInHb3Agq8f32PBI/yISWVkeKYw4
         TrUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798535905; x=1799140705;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HXsuQ8hnFfSx+p3gy9DP6gu+7xTdHlW16AXAUcNFGJ8=;
        b=UT2CYnCo3ODBx71TN/Xh8cJ2rwPzQnzsajafSGtJ+fp49COGtvjw0O3Im+Ia4pi8qG
         L7Fohx/Lp07CJF4b3iJkUdTy/22yHjspj4lTCiJxGLh8khiBKL4GO5C2SFKO0lFcsZ7B
         dWrCfjP+mrI9aXoQ7w1BnaSqWSkYjvqSV4TNFSKR7WWo9ae47Vww7ZAqSrjODIouKgsh
         rKeHGl22IYi+PH8lAGgiDYepyMFtLGUHGrDvI7Z07wOd9YGwqrRquMM0PVFDZxTiYuGU
         bhACYZrUX0RgaMa8pgschF5xkxN1xtsJpsdsJQ34/LqCHfjwettCeCpNZJMNfk06TEHD
         RemQ==
X-Forwarded-Encrypted: i=1; AL+hErE8a2DEjo6Amd+GUKiS+De4+TMjkVZrHm/hWGrIPaamX0m5iOyfzfnAStYEw2smbuRqtSC7nMl6u/3XNcQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrbyAunFOm/uudkB9HXOOC60nFJDIbs4bipXPW/oaLV1y0cvkt
	0UJvzwLxlB63zz/E48Y8zOXIvWnJDmiG7leK+Q95ThVfG2cI/CzuFCSs6aJrS4Fihu6iKUmsXGO
	o0simi28rd1xMh/HeLVOsYWjjFCl5aiFmwOkmt9n88iQZYKk0sslRNBox7NilpNVJEa4=
X-Gm-Gg: AZFdTZcN8NZn9uaz73pNpdkn0HMEN0QciuNMcPnDSB//bj7zonw0SLRQfJ6wGCBsjor
	+2iG5wQnwc4U0uHllYwybRPDdgji4iEVQQfeYiIehwAZV6eWfFYlxWYbqIWZ/444jKXJv4Ru9+y
	G2i/EvFCL2lfJu25OckFz/34pbOFq7L1V6guwHG80qUc3rgwpDOJWzmbOuY1+t8JhKV82dagDkd
	A/muBmpiA4CgVq4/U6bFNFeEM5JU80J8f1ke3CkjdPu8xONIugRqxileFU6x/kd1tjykqj5U4NV
	UBm1b43lNqAuwx1QqlvJoNLH0kZuwN9Q/x9Wq7yJtbWkpXtDc1DVY4ucjI+5TvL0NOV2rGkJNp6
	SC609UUGPQjlZlLkJPm60DXMDhYGo/8jtrUzsKGsCqXiwI5tz0Jy5TqRxYE/sB5yorv3gX9tLiP
	qmuUiu1I0JcolsvQ==
X-Received: by 2002:a17:90b:3b91:b0:3bb:f479:e25f with SMTP id 98e67ed59e1d1-3bbf479e3d6mr19215805a91.8.1798535904727;
        Tue, 29 Dec 2026 01:18:24 -0800 (PST)
X-Received: by 2002:a17:90b:3b91:b0:3bb:f479:e25f with SMTP id 98e67ed59e1d1-3bbf479e3d6mr19215780a91.8.1798535904152;
        Tue, 29 Dec 2026 01:18:24 -0800 (PST)
Received: from [192.168.0.10] ([183.83.136.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm47079670a91.1.2026.12.29.01.18.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 01:18:23 -0800 (PST)
Message-ID: <f524c20d-424a-4cea-b622-417b7a7fbf66@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 14:48:14 +0530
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
Subject: Re: [PATCH RFC v2 0/6] Add support to display QTEE/OPTEE secure logs
 on Qualcomm platforms
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: biL9PtDJQr0GlrqWPnqdUVe8bTpNsCmi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAzNiBTYWx0ZWRfX5QYvgQ/UXEqQ
 YXCeNUIWxaB6KfPP7a74b5OzLGtX6F9syVeJqQJnyCgbke5rnFkaIIbPYLdnICEZo5fPl1bt9h+
 by8N6FU7/w2KrVSzC5JcS2LZwxnrVFA=
X-Authority-Analysis: v=2.4 cv=OYMNnRTY c=1 sm=1 tr=0 ts=6b337ae1 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=5MaM5hWw0NzqqmtQ3QwGTg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=TAlGfWt_m2boPYDmJNEA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: biL9PtDJQr0GlrqWPnqdUVe8bTpNsCmi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAzNiBTYWx0ZWRfX6nJ+a1hif0iO
 f8oMpS6+x4AnlhcpbhpaH9JskkJQKKGQjra0nG3qY0e6OJDQkyeedfzwarW/boirjPk8uAAnhZe
 CCJBJIrATqko5SJXRtJO7t0JR44MGBkSC1x5WxNGfdXL5m2eL7IRLAmdzzOQSGbusHyc4ceN6qp
 Q3jq1WrqCMkm1TxFsLuIHa+4SOSJt9u9SdNM+61ztTyL5R4vf2957+QreZa5liQDX5/Yy5zC4PH
 ckT2VzX6vOvhBIHyp3xq+jCntC2yU5p1nD8zZxQTqKdR5DQOfESMq4mnXg2yZNmpejf7rkp0BNI
 W6xINKQnoOkcyWzAYsqwPBMU4wSgegeAWM28iX0Tt8kbk6g+YLxxu0BeLMfBDFGizD5T4ExIITz
 NNBySTHEKKCQFKSmWd9q10Ni8l1UlAEkx+ZH886PpEPS6eGqkDqnj58idAkhs5sMago5zCxKC/6
 fo2ts8gsYm71GPCp1dA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290036

On 29-12-2026 12:37, Kuldeep Singh wrote:
> Hi,
> 
> Qualcomm secure firmware maintains diagnostic logs for TrustZone and
> QSEE applications, which are useful for investigating secure firmware
> and application failures.
> 
> This RFC adds support for collecting plaintext TZ and QSEE logs
> through the Linux tracing infrastructure.
> 
> The two log sources use different mechanisms:
> 
> - TZ diagnostic logs reside in a firmware-owned buffer whose physical
>   address is published through IMEM. The buffer size is described in
>   Device Tree.
> 
> - Legacy QSEE logs use an HLOS-allocated DMA-coherent buffer registered
>   with secure firmware through SCM. The buffer is retained while
>   firmware may access it.
> 
> The driver checks whether plaintext logging is permitted and
> periodically collects available log data while tracing is enabled.  It
> tracks independent consumer positions, handles ring-buffer wraparound
> and overwrites, and preserves partial lines across collection intervals.
> 
> Complete log lines are emitted through the common trace event
> qcom_secure_log:qcom_log, with the source identified as TZ or QSEE.
> 
> Future work:
> ------------
> 
> - QCOMTEE CSecureLog: Explore support for the separate CSecureLog
>   IDL interface using QCOMTEE memory objects and SMCInvoke rather
>   than the legacy SCM registration mechanism.
> 
> - Firmware notifications: Explore event-driven log collection to
>   avoid periodic polling when firmware provides suitable notification
>   support.
> 
> - FF-A support: Investigate FF-A-based memory sharing and
>   notifications on platforms where the required firmware
>   capabilities are available.
> 
> These are not implemented in this RFC and would be considered
> separately based on firmware capabilities.
> 
> Tested on kaanapali-mtp, sm8750-mtp and glymur-crd.
> 
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

I've gone through all sashiko comments and it's not design change so
ready to fix them in next rev but before that looking for final
alignment on the approach and will fix sashiko feedback later at once.

-- 
Regards
Kuldeep

