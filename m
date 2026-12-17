Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500538;
	b=TeSIEBGK/rikc2tUGo7QhopOgDwZivNkx6lAY96nINi2+TMNVCV5T/ineshOfae8hMdb
	 rGIIef9kiefHM8Tl8S/fw6MmmgXhvkaSpX8wgCQdmX7e5EoC7GQtIzoXclTICTP7U+qOo
	 rkVjZ1/9cA1bFIGkr4tWGNBBTikKmzLz8jl7/4hduHyq9T0FFSiOk6g9hxjV3LTgsnXwe
	 7/2dLgGaNZvYTe7pJMzAdJhcTjTOG534Kt52V0RcdpQsTij41YvT4T8DhCZ93XROzM8G+
	 V4HrcXOdkWwCDFnK7lzPLvZQ1Vl57tWyn9Me4zr+kWSH75Lk64LYuw/SVo4/DRgLjFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500538;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TrZZ6JozxKGkRQScxKvMQFrHEIuJebOGQ7CNWdG3RH4=;
	b=VJkwkaN1tAy3f/HuuWn7uwgq09+/rqn0X2GBhGAq6LUVTZYOYJWnqiYpcHQ7iM3xnDjg
	 YmSWidHJpg8XxayDdr6dyzkOgVXHRkQDl+/XjI8m9oL9z8DYi5InME+Kh7q/PeKmWqhre
	 8QUWKwVPJMjn7CPqu2/lcDk5Io9LteDX8aZfjrwxnHpNzHNma7raaFnKy+C+GP9iTP67r
	 oLUo3AXXteNwmtI/jLDSjuIoHl+pHeNJ+mHTpXasv71Kr0kQa+A5se+Sj5ZIVb4x5vMKa
	 ILZqro3pSTAC9Cw3oBO7r+2nh5LzkfoDXL/8496CsRj+IMC8PFGYdtUl8puxXDSRhxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pzm5ELll;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F7h4Xz8D;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA8B8606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA8B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pzm5ELll;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F7h4Xz8D
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cDsJ2395795
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:42:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TrZZ6JozxKGkRQScxKvMQFrHEIuJebOGQ7CNWdG3RH4=; b=pzm5ELllkWTjWVF2
	C4SAkh2uDIZSNTSnHxKJ1bXRxLmAgAb1BQmMidckIdjPqfEcK/fZ5YC/njI94xMd
	y8A2Q9E+gWkJ7tQZ+wNQud/W3suroPOI4H/a2TvuqrsNj6qgsC49E8sdrKFsAQDU
	FYLQ7/K00odp69OWyU6Vm9d3INkTaP8aEt99IOEepxIM8airHwBlxhAZozmM9HMF
	PTzsb4oA4MUJpEtwi1gzCVYbLRB2god5o7KGIyVWWxhlIDO1ao7uXJO5bc4Z7rOg
	wHBWV2OVGCakpfsEl1c/c1lpqyxfA3kYFGyAUW/zZ2gnLMyjP38dbnUvu9U/20gf
	E12cIw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxkmmb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:42:17 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-550b1b21674so1383861cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500536; x=1798105336; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TrZZ6JozxKGkRQScxKvMQFrHEIuJebOGQ7CNWdG3RH4=;
        b=F7h4Xz8D6cVEyhiiXR7b33+iAN8GBMeqiG4d3bm8vQc7bqncBu7cajXqjQlAAlyzec
         0RAdk1tZskYWQYQTY8YUYh5EmhjspU3VY60ZQOCI4SYN7Wt7T7fvwm1KppDuv81wUsgR
         dSidDMAHG3TYq0gkh0FRRBkUIg86ZRHd0rTH7Ii++lV37DUAuWA/585I0FQrqM0ezYpz
         /hwVwUCP76OW96asuOO9OY1LsKLCsY4AcdMcacyPXMbhmKL4Hehk/yxAkQtY/TNF0yR9
         LSzcGIZkeTCNomst6d56sh+BuWLLwiMES/c8PpWxb4bh8WzNDP4a981gYf5ZQDxg5Ngb
         dgZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500536; x=1798105336;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TrZZ6JozxKGkRQScxKvMQFrHEIuJebOGQ7CNWdG3RH4=;
        b=QH8BMiXF9EFfjEyin4r3JQjhe4TKIJLFr/05Eyl4EctCSj8KelO2gFKXX+bQiZ6ruC
         qhwH3BV118n6XqDgXH4OiL9AJuZUuyM4F+MxlAcgCwxGL+GmV/J2ngXpQtAwKPNpIshj
         hLa1cM1Gvi5Z1vtPFw0kHUyIU5HIuQqgYs5b7M2u0BlgXEk4QidIpTFAMlZLUt89Wujh
         15IME4l08zdAvJsO0xEQB323gpRvRYhCMrhhGkagAwUaUf64VW2clwRUCvw9JOBRa9hB
         75ZQ8wf0OKp5dj4fZueZCF5y0bKBo/AoWL0Z4YnoudBavlwloXc4yAc2O/yNZJpWTSFY
         RMJA==
X-Forwarded-Encrypted: i=1; AL+hErEOaDP31AQVFhX2Qq148UIH0f+KgfTYHRjTltjzUd6Z8e9zBM6UIEebUqOyM0VvoO4XKsrPZ0bQGHq8cVw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSg5kQ7XSWqpJ4w3RAiJtbe/UNmT7LQT0JQqt+UnF+ZcpR46K1
	WAis7iaDaXVZXzr+NeXt6yxZqxEjOmxPD5So1bkJOUiyOI/xHdzRZFP9bd2iOjhOAVc15IQelcO
	gjqTuP3WSIkykoATQNyOs7TAx3+zNq3+qxG6nZrFGVW/OynFGQ4Bbv3VYfFIdmVJuqW4=
X-Gm-Gg: AZFdTZfOZdMGVGde+GqMZhaWF14pXGcS5me9yoycSzE0yg/RyJO44t2GVw1v7cY5vBY
	zWhVUHrSXitAHeh56POBbAtIP1v7G0D+2qmaYXHaeB9fW+4cHBX2XVEbxTECqbQXL7xc2cmR5w4
	Qlwg62Vf19L2dvIgktVJs+/0VFrmek4x8r5A3FafNY7Uh7KFEYq2YUi1bRrqfyC/IIaXQx6ET2T
	uNG90HHM9j4gl41Vv/qZajxaVDTx4auhL/84JIw7En8klK84YeO4ZyxLtLUcOMri6b9TOUpm4X4
	Evu3KLWxI2bSoy/B2TMTl3RF9CXUWprBqMpK3yUNCpqlhJkXuWZS6DjCu8ka5cCRGZuc+0dlZMR
	2/N5w1LeUpiqGtGe+H62GCrSRIHpKUzsREMO7vItuCEVqSApcB8yzCirjVNYCeJ30Zqrz7EAKVW
	6XnV8qYg==
X-Received: by 2002:a05:622a:4606:b0:55e:af8b:e726 with SMTP id d75a77b69052e-56050a55edfmr15929721cf.5.1797500535935;
        Thu, 17 Dec 2026 01:42:15 -0800 (PST)
X-Received: by 2002:a05:622a:4606:b0:55e:af8b:e726 with SMTP id d75a77b69052e-56050a55edfmr15929431cf.5.1797500535483;
        Thu, 17 Dec 2026 01:42:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada42sm159365466b.10.2026.12.17.01.42.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:42:14 -0800 (PST)
Message-ID: <3fa3b80d-8f72-43b9-a6ed-9a338a5b3b15@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:42:12 +0100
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
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: sm8650-valve-deckard: Add the
 MAX34417 nodes
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261217-topic-sm8650-deckard-iio-max34417-v2-0-ed354fefd742@linaro.org>
 <20261217-topic-sm8650-deckard-iio-max34417-v2-1-ed354fefd742@linaro.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-topic-sm8650-deckard-iio-max34417-v2-1-ed354fefd742@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: JoMIkJjnD525Lytlq7egzrokQFBQ3JLn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX7cUGpxQ2NXvv
 WNUka3iVU0YbT1thDCmrsh+a9KHd7RiSVXGj0ZzWDoJue3ttBTi3dA5k4RzT+RF1iTNHokU+4yh
 3wG7oZiE7d/Pp22aA6Q4G6VLyfz++qo=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23ae79 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=VmbudxjlqgfMiwqeeWUA:9 a=QEXdDO2ut3YA:10
 a=3Q3lADbaBCgA:10 a=dawVfQjAaf238kedN5IG:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX/rPYKlMgV9bi
 xb0IXqMONU9vVsQepzzTTb+mMbc9DWt9reP65LJRM3D7qT1zqsDDdQsLxnIA1NxHFmrWQ6qLPsO
 zYOZGToPznVj/qt7D3UnVsxOH8KwRmSKDUtryIxzk4Hgp1Kn38z8lhKf9tWPJtQFhvec1IVuRZG
 +P78ui2GMhkqi/mZoQ0HHQjPGBZNUBuVYDknXsYhfiY+WflHEWuYBv+rTrjyaJzCNwqBLozXa/Z
 ChCVdp8oa1RKcsR8MGm9WhTNe8sfA/iwaN+9h7Dkk37VQv+Y4bussypRsZj5IPUvb9trKRRIXqw
 6wXxklb0noNF+mfkuhZTZFF7dUsPqPTxUjxVfgQs+Hr9kD+a4sODEWZHuHFKgXj5mfsEyD7ZQiq
 qXOP0btkF31EQ3HLR3YbduZkrngEjM0gqOu5UqTLYqjT0Wo98DluaV5wmV+SEidisv5SoUgBcRv
 nrJEtsnpJLjkZHHfS5Q==
X-Proofpoint-ORIG-GUID: JoMIkJjnD525Lytlq7egzrokQFBQ3JLn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170038

On 12/17/26 10:37 AM, Neil Armstrong wrote:
> Add the 3 MAX34417 Power Accumulator used to monitor the major
> power lanes of the Deckard headset.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
