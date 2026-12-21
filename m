Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860672;
	b=KKi80xbzkStxRdvFmTNSQmxZfNmJG9Rw84qjqXH4g8wKobw5hdnuTGzHtPQpP9xYxncT
	 hflnHVulG+0N8ryFkv6BgSd3ETilaru7GTCJgRDLPxEAJXiB4o61oY5CL573ZFa5pzJ0b
	 nWJ2jfjBQW5mMCPlf3OXRbGKccm3ja1GCs0LnzqgKxU9ZKIPeLVuvnHS5Ob31sKjf0K7w
	 mJjkINs/xH+8c2mOv2oGwYYODctiQ2/GK6vAdDrUhW9VbHecmwdPdnsYNng9mHOa/tjrA
	 uDyti8ryewIWU+5NLWSubhHMlrDzami9I+G3xWANqlIegHzu2Iky1u8PfCNNGTyngfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860672;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=18o8UNfOVEATsTxcz13axKtPPcnlxJUzFKxnQvYfhjo=;
	b=lUkkoCEGL00TzzbFnMc1Q/tCYgKbfFLzn8YagNWhX9apBXBzgnz/QV9GT35Hkzof6oeS
	 o/8WJe0zkOkrxDKAyLYuFI/fhPLklfxPWbNmj3wmN1wXYjUbPdNNRtEmmeOd6cQNF9OwB
	 ztkA3JLSUI5saV/G3jfC6te03ITy/D1dVPjsnPuy1HCRdbCNQwY+Gh5J9rxkwRaZzZKve
	 iQ/IqNqwqkOzAYVGc/3QJypRKwpSr3g5sk0/qcPPHfwzSquAJtvo3xI2KPXfJhSzfJddc
	 V/x2Uwxe3NTiwjlAX+nmsswUd3g/6ktOkyWL29DAmuHrJsbJX16KOTKfqzAySiq7pUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fkbakbW4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XIRLXvRA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F36A606A683
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F36A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fkbakbW4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XIRLXvRA
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUx5Q1885950
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:44:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	18o8UNfOVEATsTxcz13axKtPPcnlxJUzFKxnQvYfhjo=; b=fkbakbW485BblQRS
	NM5X4sglaBxm0ZtfJvB6Ux8TSdS4Rg5kLy7nJ2GzbtbSbLA8+27Bdg+3TV6XPtRI
	3I5g1ER84bP2VGeJWXXDfppYSZBgXbIjJrw0WTjmWEITNJBNj/AZYYi//jqsvxOq
	8o6dWf3hfYI2llb0VgtdiZgqHlCfB1kD3dio84BpnNTnY2zUAWk3wpQrUHpJ8fBc
	tubN4LbG8USZcJIpbCAS2UEWthrA7ecbjyPTa296Zi9kWzOKnmVKEMJQiIiVW6Qy
	OlUSJT67M5z2lXM8thCS2m8JdmQNB4NusFK2/DUELI1fxaTOE8XJQY8uKUCAPYRj
	7TpFZg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xgvrr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:44:30 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1ce9158e5so56050e0c.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797860670; x=1798465470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=18o8UNfOVEATsTxcz13axKtPPcnlxJUzFKxnQvYfhjo=;
        b=XIRLXvRA7Zf8w+DeKKIwDIZUoO5viXkX8P8hPGz3rEehIc4bKEj0gfvqU2Hif/cHAD
         dvpY1jwdGHRkIeXb3UCo/GGdg+YBcvOYdnS6Yd/8nQMd8TJw9vXzXGd8j9IFikrxUsIq
         C+atunqRJVXZv3oDum2TBpBOXpAe8NaF9W070phx4KWXayOaUB07zfid5PeUFD8gjUbb
         TXdxvMyTK8m1Tby/ItOyp3ZKnk044qnHbG2jA6zalHewBGtI9h+C/nJCZItyy5htfy05
         0fBHNYUEFm8K2slh/LRM/djOotIyo7t6Awkp3VtBVgxMHePID7eDThFVM3JUQks4RHhb
         PSpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860670; x=1798465470;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=18o8UNfOVEATsTxcz13axKtPPcnlxJUzFKxnQvYfhjo=;
        b=OONiCED67Mz2cGySNI/Gr+sJTZkDSA/pZRAUJ71nYsJf3Qf9olyNsJKjrrgbkyfZDs
         XwZ0Bh8DcYAv/ti/jVCnGS4KBIW53hw+vHYDcNl7WT2kke1eYScbZrNUrA7ihN88sy6g
         /Gxv7tcaaGlxSTNjgCrmuMLc1reyAa9IIZZ0JgyFvL+FCKiqCPrRvjH8HrKxeUF0jIQz
         NLNcaJgpI7jQ2piU/e5qMkUycxoM1sUH03e5nvMdDFZjN2pgx3psxnfG1WZSn2yQGutn
         e9X+e//FQ5GSpyxVlzSiimWKoDBXFrFxcSjmtY3hlxrCMT2E/+ACC8xUC1RWXfDGSUXR
         W7jg==
X-Forwarded-Encrypted: i=1; AL+hErGyx4wrLebBJumewxBwUEFQnZrEnYIzoiTlqGxmII+/xIR8tT2+WnyiARKSkL5kVuYM8qmfIskmPs9GB0c=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5dvNIo0SU9BlWnamGnxo6uQ/6BeAmxb7QZeG9Lk9g1EOQCZxq
	BsYHwILv8CtFKRzxxBXkxDCSUhxh7v2/duhM7r7UXtV5O+Ln3xlbWeibQq1IPqHIDNsgYFbdJjp
	NbJmrlDlejMPp4PBj8tDlwdjqqjVZHPXiT/JoS172t5nvN0alVEdY+agpS8yKlkK1A68=
X-Gm-Gg: AZFdTZf3igCL/2EYLlBqNc/9T3DK5/GSYyiIW+7ezQT5PczjpahRDNOJJPF0LyV7LOx
	o6h0pAatS4hpwpLyC5+shh6xPB7d8Y8OXdNhG260ujplbI0YRsEuZ2MJ3gdYUNZFtiZeM0mQ8Qf
	on+4O/6Ygii4+6D+j1Ah45It+q+HdOQ8H1h3xcCJyVHiDp5Fgs6W2LWuiLw7wFTqLXWeUazLM0F
	mrmb6ucdj9ls8dPmPmpQYtHFcjMpraCrtvq82AoLhoo5u90f4octrxWFFG1rHB3DWOOfNMDYgo1
	hXx9GIb2qiE+7DdamHvecXqPKh04n4h4IOCA/h1yKWY8f6nv4SwyFYRWLNGy1F+wddF1iDI9Z8m
	K7VDvV7JggQK5T0bMDMF+F4dinFsh2lnAhFww9U+YsVJkfFrwKtp2sqmSa1SLHsHitWm/3WktL2
	yCNBEJbw==
X-Received: by 2002:a05:6102:3248:10b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd9019a3eemr2066599137.0.1797860670321;
        Mon, 21 Dec 2026 05:44:30 -0800 (PST)
X-Received: by 2002:a05:6102:3248:10b0:7db:1a6d:5b2a with SMTP id ada2fe7eead31-7dd9019a3eemr2066572137.0.1797860669875;
        Mon, 21 Dec 2026 05:44:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm962527a12.25.2026.12.21.05.44.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:44:29 -0800 (PST)
Message-ID: <f076ca13-81b0-4192-80a9-b6d5a9cc4cf2@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:44:26 +0100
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
Subject: Re: [PATCH 6/6] arm64: dts: qcom: Add OnePlus Pad 4
To: nergzd@nergzd723.xyz, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Pengyu Luo <mitltlatltl@gmail.com>
Cc: Markuss Broks <markuss.broks@gmail.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
References: <20261216-iceland-upstream-v1-0-2476ee171ea2@nergzd723.xyz>
 <20261216-iceland-upstream-v1-6-2476ee171ea2@nergzd723.xyz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-iceland-upstream-v1-6-2476ee171ea2@nergzd723.xyz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b292d3e cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=_rQJ6ve5AAAA:8 a=Lsq1y_FD03O8s14b64QA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22 a=7rFmtgtqtz3bGJy_kAKm:22
X-Proofpoint-ORIG-GUID: kA4WumENy9dLOjXaw_PPMTI4zYKTa1PQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfXyv/Ehfs0e2WI
 oW4l07eoA8os4k2fOStDIOdGEBtmyTbaxZ7Q42LP+WVca5dDsf25Lf5gH1LzVQXTGgDF52YRINh
 WkZ0nnWODHOal5tXtJkGn6yUrJYI8Q2QZUT2YBJWdaN5ATwP+pzKf592gNqA/xzrehBfTITRLak
 wSstrBkJZjR2rJnjx3qObjHUzO5sOWiGy3ajiLAFJdKTMLRUWgkp733rdZhqnujxo0tvG5jOLAT
 WvpXYuNdNuVJxIu7I9ZNUcGrGVFVmBOJiFjKlMw6ctPSPCkAQ5695a529AL7zVMnyFwD1VICYXg
 ciissD7wKML2dWhxAEKHo8z+T5IlKuZ4Mi8uRfKz2yc21GZkTYjAZEGsViH41An5oiW8tbfdG4E
 OEM5zz3QqOPRCXdhScmGxZQ94WWRVhTDRAZChALjnW8IVio0uI3ZEUoGf3lNTmsr/f9QYTzv0On
 /w/4Jc0ap2pv2lF07xg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX+6haHKY7XBsw
 xz6Id3OOOfvjnkdbKIDPNG4mFqUHIcGnv3bruU0I2CddbYsAPUcJXnHG3mfPjNNKGmqtV/F89ta
 XNnbKGIAtpajXx/Epapp4dpjNMvE8O8=
X-Proofpoint-GUID: kA4WumENy9dLOjXaw_PPMTI4zYKTa1PQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210032

On 12/16/26 11:27 AM, Maksym Holovach via B4 Relay wrote:
> From: Maksym Holovach <nergzd@nergzd723.xyz>
> 
> Add the device tree for the OnePlus Pad 4 (iceland), a tablet based on
> Kaanapali (SM8850). This variant of the SoC has no modem.

[...]

> +/* Level shifters of the TE lines of both panel links */
> +&pmh0110_d_e0_gpios {
> +	panel_te_shifter_default: panel-te-shifter-default-state {
> +		out-pins {
> +			pins = "gpio7", "gpio9";
> +			function = "paired";

I'm not sure the upstream driver supports this.. although the
bindings contain this function

Konrad
