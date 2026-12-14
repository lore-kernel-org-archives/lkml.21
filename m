Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254446;
	b=48eEICFQONdmjbge2FbRacxGMNo5IScpwBjKDYiRY+sOotO686JEkwg/XP5b/GivD3dg
	 A0xiO1TkHQuUpaE6F0OmmYYBFJHHJ12nSAyTV4mvLOHsPc0kOEX3aXmJcdr+bJZtSBwHE
	 fd32APahUEM3SlRs85h/6FU0ye01jikqjJIQeYtVyn2Es5EnFhi2DNPAcERSuFFaI6FJJ
	 5G6V8QoUyPmpuqCr4yi0UGnkisipedCIRrl5xX/wHGRGg9OtvRqSF3SwRqvQH0xbw8mXp
	 Lq/5ASGhvcKiETpG7bn+q1LzGzz117NmZzOlhD/zvJnD8O8l67iNDSYSumsaLQQXWSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BrcdpdlrjqfwskiXQMAJ47SrvbT2ZI6XjkElrAGHRiU=;
	b=jNMzyRmWNm6fWpKV0zzVNCWn4VpKPw47EQRhUflibk3PVVgAR0rdY83AlO6TGqLRL10F
	 cl/epFJmgzTloKOpt397/fORRecPqK9bNM8vlBgEO4NzFj611rQ9rQgRx//TEZg5piIiZ
	 vIIZa8cNx604PUl3aOdZvhwlPRGtigtf2E3W+ayJyW25FZ5xRK8RCh/oupy+X5lFb4L30
	 BP0zoId8B2IU+HL+tLo73XcHyY/H9p6K8vNUo9jCHtXTpRNtUV3zzy3jphERECVamPx9D
	 dGMqBSYlTTE1DDSb458NsHyFn9fDM8X3DySjCJqiiLo3S9hPyU2DMb/QH108nv2Ugzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZXFT5AZ7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aKXBB0Tg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D56EE606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D56EE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZXFT5AZ7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aKXBB0Tg
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHEHS1586977
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:20:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BrcdpdlrjqfwskiXQMAJ47SrvbT2ZI6XjkElrAGHRiU=; b=ZXFT5AZ7Wf09Rt7y
	pvvq+ctuQOyKe9yyK1gwBYc7FJthpVtVSVB1OxTzayXA+OaT/6XKJPCGnjHxzReH
	+6W23FLFiSPBCjV25tYqjPGuHTKwHs6/kfkMqxLWxutHQScSE+zefFHTOTZpxrOD
	qahzWUdkLJVE2mfE0hsJltS9M9JJ720ERy1TkpeQBZQo0YmGNGkpIN9EpNM5BP8X
	XukG2St6H91ksj63fbm+S/1Omk+O58JHUpvKRia1hbrhf6nBijzSbiVYndbzqONy
	0nsumSHFs534+bCPZQ+l3OtFsPTATWvRVFEbeFev+XF0bWjXLAIzyceXE2/vB4YP
	La5YCA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje988ppg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:20:44 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso120754137.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797254444; x=1797859244; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BrcdpdlrjqfwskiXQMAJ47SrvbT2ZI6XjkElrAGHRiU=;
        b=aKXBB0TgbnX0WcNKtUaUW2meis/rzBXRK50iUPiLDmlo4CRLlgJp7xJjYI1S1Uk5kv
         Yphnp+f67PgSeij3WS5ZQ2Rs6++MyiSU5tGJRkjcFCQ+dgI8N6hHLXI9HllaPT9vtAzs
         +GK1ClpFLDQfUKF367KEHo0XQ8cOSN4KaMXrD67IDa/bnsQaa1OOrYxH0DclkXJzN86v
         Ll/eYd5SNhkOveLrZkjMrOhE7YuOjNfZhMkAqvwB2jzG8GQoPW77PCa2Xz+fcvRDO389
         vgCzkBJH+/ynFqx3axiA94+Hic+XYrsKFM2Ob3cV7YRYlKq2xPk34D7rIIrqZMi4T6rS
         uSKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254444; x=1797859244;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BrcdpdlrjqfwskiXQMAJ47SrvbT2ZI6XjkElrAGHRiU=;
        b=cBZ4Bi7NjQUEPWGre+y/HIi6cknijDXsrioLoemA4hOZ4tf3j+SyEAZ/bxgKOT3Cu9
         PNEaXEmBly3jo0stVskAn3KXOJD++czJWCmaJaXdQnlRv57w91/o+pyAj8Vp35ZzDDCe
         6mMiBfUVf5vc47TbeHlSkSTeGxzlUopsV0JUHXVniqao0scJKj0h44lp7/lgkYvpiAhA
         XBJql6zcyxo4RaDMPtgEGQLBIoQxTZq5DwdxjHQhXw7ks9EeCwKkUkripnC9ZCblMw+V
         Gee4FXC/41PX54XVL//mDaJs9dZhssZJDQzprXMsdkEjdpoJ8Xlh4oZxHjkYtwevQ9S3
         IwkA==
X-Forwarded-Encrypted: i=1; AL+hErHSKtOAshEWGN62BxsytAtu3uogh1fDeIFytU360MbxMWbwjs/TaPF0jXDk3o9prbb3TCPxntD4BdIkcjw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoT6gSDMMKW/0n5ncQ7fswyBuvU3CSkSPzgA0bupQPlbh+tdiv
	2I7OVnLcT2NTIfQtcDjYJRnJrhjpOEiasd3gHU9nHydKrdct2g0ujpJnBSgIS73vUg8A6CNFhrC
	HyAkVlZecAXtkK2ougOFEo+oQNgoXk5nTs1Wlr5WDYpuiUdwWVzc+vAjVitqXCKJnd2c=
X-Gm-Gg: AZFdTZciC3Z2hr9v+l9iWyV7CcMs8GeoVE8uLlJg3Al2JQRfM+7FoekDoSdvac5niWQ
	fuF1uUNChE2NIOc+/3MW+dVxkErKiXN14W+OzAvXJZ40N9eBALReFXisGEUmtunGg8bR9wl76Om
	Bnr23xQRVpvmFhRSudXCwqiFUJOQk+o5AnijO3NV0be87YVOc+Ue06bRv7zZ27Fl4NvAjntSHCw
	etMPahi04rkkSGYZzW44kXgER94lK9bTtgWmBsMDe+qK48bKFTpR8Lpgw4QuUnma/ezZSgUS0xc
	2hWKMy+EED8+UBiNGfnnbU2GNKh1wRQJNdapWwcbxoin6DBjlhO4X6qZ0jt/6b83O40lCXyvIbj
	yF+NPeY3LcaCpjO2NoH3cab2rZVNOwj72xYsxrTRPHv5Cu7y8Uz8lnZFd2EwQDy1nYG4Tm20=
X-Received: by 2002:a05:6122:511a:10b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f17c744d75mr3118985e0c.0.1797254444093;
        Mon, 14 Dec 2026 05:20:44 -0800 (PST)
X-Received: by 2002:a05:6122:511a:10b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f17c744d75mr3118965e0c.0.1797254443676;
        Mon, 14 Dec 2026 05:20:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560168125csm179435366b.3.2026.12.14.05.20.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:20:42 -0800 (PST)
Message-ID: <17984956-f65e-424a-9c74-c3289dd7f0ec@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:20:40 +0100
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
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: msm8937: Fix CPU4 thermal trip
 point type
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Dang Huynh <danct12@riseup.net>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Cc: Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261112120030.99510-3-krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112120030.99510-3-krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1fed2d cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=nT8EIW_gvmIwDm9hc3oA:9
 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: Xc0u85p9HVxBQzMAJz7y8BvEIUxS3h4_
X-Proofpoint-ORIG-GUID: Xc0u85p9HVxBQzMAJz7y8BvEIUxS3h4_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfXxbhB1QotaTKv
 bntGjBfkKHKvgjlOVUP0DcGFlKyKg2YqlUu5Q2NTMJRpUYHNmN3/Hz1gBT2CU1J2Q7/BY0ybvsl
 CvSJB7yv27vCWQupe2eLGVDllZGghY2Y4VDFPWRotKtAmgovsm17QRbb1fWNKx556gM9w4Up6Cm
 4sKBD+cl0nariGA9VLb3gxAXwCGcK8c31vhWAMXm4hgs76EGPBXL8M1yylusRm3SkpsW/KwVNCW
 gqFupjkvggyrnFD3XIqd3Ef9WPM5t4jiDCpH6xmN7LF2q4eQGKSXcg27PVwLibWyN8klws0m+jN
 /FPXqxD6PJsZZf24mjTh+fWFQwlFUB1B9z9pSlc5XL0hJ+dNgdlMtyjEGt0NkC40v+wdm32hj1u
 BMef0KBCUqzjYFcsLliP65RwF6NGQjKcDFNq/vGFdFPuL5/8q7hhMlFeaonokj9kdVwDeb+dc2B
 CBeHg+QHLBkNIerL7kQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX58EumBv8+23n
 L1CbhllZ0ntA+cZm1rTCs7W7d6ncOgPGhEsaaKsCyTbXY08nxYgA6lYx1LafoJWt9T8YDsje9O4
 +VQVme8HrWP2jio8Z8HaNLyuy3MfRUI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140053

On 11/12/26 1:00 PM, Krzysztof Kozlowski wrote:
> CPU4 thermal zone, unlike the rest CPU5-7, has reversed types for
> 75 and 85 *C trips: the "passive", not "hot" should be used for alert
> triggering cooling device.  Wrong types could cause missing thermal
> throttling of CPU4.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-3ae74c01-648b-445f-9a65-114b2d3b2ac6
> Fixes: a829f6f2e8a7 ("arm64: dts: qcom: Add initial support for MSM8937")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
