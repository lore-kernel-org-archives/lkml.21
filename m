Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128930;
	b=a0gXyHaeRFhkTJZHHnDsRLirNGKTFgVBoW/TTa6rZrcJvXH9/i0EWNc22i7xe/D7k45J
	 Kl5gMW6VVGvhzVoJsV6+Bqei3JHnDeElB+6Rh9KKx7IorJC8FwlmPGK1yhI2aBBmS8xDI
	 CSGfwl5sAkO451qHcFLeLMvdWQj5AfdcmAU9SEowlOBKVXUo2jJ+n2OL9LNtbGZj7sDtc
	 SQID4P1XMhtSdBr8UJQ0QmaMazgSiiyze0jTyjUHsKkEOLBhLBQPXEl6ye8hGvTWBrKQb
	 aq7F5zZ84cgM7Uj5JvfResOQpe7kDnjzIb2UCs9eVYbX1hJo0K8ZcbZSAmCLpXwQjFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128930;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vjCDzW4BNYkrn295pRvy/QT2NykCj2j8IsBqOTCEkLg=;
	b=a7N1K70MmZrgjnB5ns5CFpe3xu70xPqKaN28IqhZyHuKoLs7L/nXPC6bW/vjGldESj1d
	 6QSHB7HGweWQy5oJ1gxYS9UaWVFcFjOIqzBLzKqpVFEHmDEB/jPxc/jilvN5MuVejr1nZ
	 y5IpkHBr1kJR3CVuTVaK/KJN3z61jD0Ffy5q8J9EEJQHaLGGG3qoywNxVp4t7xVcpZox3
	 0r0wetdxdyAAw0R3jlx0sjmBz5BqoCAFmKnMd50Hj+2GAYM7/URRtFrD7WnYbbIHmwGCP
	 faL8TWf7ZytXp9vsAL9PCJWddZvIBrGXAZ/1ylWtqJrOgrq7xEjaZTj61dKMLxI+x3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KSKqkStv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eV7GVSAg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC130606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:42:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC130606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KSKqkStv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eV7GVSAg
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQOdO2313318
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 12:42:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vjCDzW4BNYkrn295pRvy/QT2NykCj2j8IsBqOTCEkLg=; b=KSKqkStvMBY+Z5xd
	fsp+yinA/0X2r9cOJS9g02FJ+S+g25R2bgJ2GjnzN7WauTbIN5zRQxj2vRStrIb4
	AbWLG9OWuoNbGB56XVFLjlz15jGVFE+oVxQ+oWFyNkUazIXq+o4Nf9oLcogd5ZPF
	5h8OihLiP+8tsVW4y7scc+76k5EIvuoUjKqUD5CrxPQGp7FbYuUbAQ4iM8omLFLd
	snu8mqW72C/+E/0WuOVPMBljmc1kZGif8OnveBWS7jjEUiaRAX7BT55Yt5b8jc6f
	Xne7gfQg4lvYmzZfjXkToQDGp9rIKz63FBC787ejPowAQdJqbFzTQmhLHgCYUiJH
	20kaBg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62bem-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:42:08 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5edfa1bf94cso240423e0c.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:42:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796128928; x=1796733728; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vjCDzW4BNYkrn295pRvy/QT2NykCj2j8IsBqOTCEkLg=;
        b=eV7GVSAgkdN8u2gCE9aCryUkv6WnQwNmp/OLtsQ8v1Cb3Nr34nUmpv5CoMNIjMMMUf
         ENVXQbGxkBfcQodLQ/YKRw1xGcLZNe/gk2/FTwLJRUb126J1ZKR4JRkWTuHxW+Axn6CL
         QBf/8UJot1QKQURez4LlcZNDWJuumRFHp1lGpib3/rfymo2lWQEtlKsXkJ9gygaQc2qz
         DzQcK75l6Se2K997RkHu8zgsdM42wUEVFdHD7y/Na7LzIhE6aOdeMUuwnX81d+gDFdEm
         LQTcdID6myfPONnL9y08sCjvgEXvgtwG8QY5Tx4RJb6FGhwSzliAgubufqJDKZ+T239x
         +Vdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128928; x=1796733728;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vjCDzW4BNYkrn295pRvy/QT2NykCj2j8IsBqOTCEkLg=;
        b=VMgv7CKv6VPEC6wGC4EjGrKNn3tohfcmD6DTpQc5BxG8+SzbBWpzTvIFnClaPLUA/a
         HvWz8R/klzIGeyhI7Hu4J9UwookTYotKI1N3ADRywvyNSb+WDX0X1T4jAgEV2BvEtX2x
         8Cw37aU9Bs5ugNx1n4Qqs7K0njnpaAmoeEOlTu7NyzP6sjxcP5k4ptNyiTNIURWRGUWx
         lut22EmBFPM9w2OCdVQNEDn4Gc1eP9r+Oe+H0zMiAmoq3zh4/Y40tOeUd0XefybOIgDw
         s4wURHRvsOs7/Jkbrg4Usl0XXWK7M1lhyb0TQhaYyqhCDy+ebV/7VmAtakdIk6Sa5DNP
         ousw==
X-Forwarded-Encrypted: i=1; AL+hErHBaWYMAHf/c9X8R+O7XCJpHbmfPrVtESEEMba+WXAgiNSmyaPf4vnJr8qJcqScHtH/Qf249aasJHIKPmQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hW+9HHsB2cD2YNMS8CDe4lGxOodn4aw3DUWm7+G6fSC9c7ypz
	UR3NuOvQ4Bsdl7oMhddu89eRCyu723naflCQezc0LWR44klMxDeKS/o5G0KtUSVvNKxbx9TjxXq
	StH3iryGrkODTwO9vdsxWnYz4jEzGxqcdXcpfl+zgewzd/Oc6KOYo04sJWfa8gG25+a0=
X-Gm-Gg: AZFdTZclnuEdxLr2GaX0tK56kyFzRSWfCjoDDR49R3Bj1QyoqpShgXHrrzl5ZITIGWW
	kMO8KAbb+w5cUr6o0kYEuImdj1qjl9oV8+sEyFl80fS5nT7/LdTUuwSIBCLlFl7gGc4CE/kMCZ2
	p63vzTzDA2+XemaMBQDzeSIYkg57k9hqAM+EaAPiZKBNWq4FUBAUp6+cH/X2o7p/c7aSGwXvoEY
	yrfPPmhe/q7PyTXH68PZy5BRG/jP6CdkEhm6mfhKxjPLNequH5ngFt0+alq4bxdnHn0qURuUhuc
	iLr0/hbgwafzXbHO/+63a92WST5gnGfVSUoEB9ZWTvCajTHmbCk/lxObyUoaqt60g43uMqZ+AtB
	KIz3FdMAX6svQr9DEWe7cvIW5nVemNUODA0jqWPkQZbYnqP+U8YbDgWIJZz+jZ6nPslrY8A==
X-Received: by 2002:a05:6122:6107:b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5ee8ae0f76bmr27190541e0c.2.1796128927959;
        Tue, 01 Dec 2026 04:42:07 -0800 (PST)
X-Received: by 2002:a05:6122:6107:b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5ee8ae0f76bmr27190509e0c.2.1796128927404;
        Tue, 01 Dec 2026 04:42:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51a161e387sm745302566b.47.2026.12.01.04.42.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:42:06 -0800 (PST)
Message-ID: <8a09362a-9af9-4bbf-9f79-0d9e0b97e9a6@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:42:03 +0100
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
Subject: Re: [PATCH 1/7] arm64: dts: qcom: eliza-evk: Enable HDMI output
To: Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <20261127-eliza_disp_all-v1-1-a18be7f65fd4@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-eliza_disp_all-v1-1-a18be7f65fd4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX3FYlImuTytOt
 oY1lk1hXPquaGUEI6a90qTCMdf490cSbUhk44p0C1RLOqJ1olOV3DNxpdoKZD9ShVYyUHeAk8zu
 h/bCQUswwjrdsA7WzBWjXTV6gxEluns=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXzD1+z0QM8TBP
 KJImedZyJbvdweNTbx89vIIt7sQDxcQkh18Vj3wMQ0OE83uGilxJ8fVLt5p8tnOBHDgGTejTFSr
 egwRghDA4nF5TNU3ts1Dojjq3lnNaiMEzPFx54j9BbJ+iCJrIPH7b5MvJUhd54yGU25vSaU2dwk
 Xu+qW3PCs6jGv1gaI5TQL+FAOrCMtsVMR/t4p/dyfVV3aJJ0DQKKa8v5h66KGaV0CF+PGbSYOxc
 QVBQE6Rjt/sCDYcnF8F8PW1l6jQBns4z5nduSu+OG2QTuNXzwzJp4inmvQ+m8BLClDisd5CABzh
 zTjXuY0VwOpnBWY0fcoaX9i3PQGOeIUvt6Bzedsyk4iA67GlwEBUdU8WSazijnzO1suZ4SoY950
 dDiouqRO3Bh4zTCZ2RvQITRud+0eGCGwLAwZYNKi7Pd/2MCAO+8fOmz2LmScZd1v2mIPf+v/cb7
 0juWtc6rWyYnSeZr+iA==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ec0a0 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=XAHeFqa5xZcXBYcoSkkA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: oHQCX7mOC-igsYfXyYDv59ZKu9mUM2pF
X-Proofpoint-GUID: oHQCX7mOC-igsYfXyYDv59ZKu9mUM2pF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

On 11/27/26 9:49 AM, Vishnu Saini wrote:
> Enable HDMI output on Qualcomm Eliza EVK through the LT9611UXD
> DSI-to-HDMI bridge connected to the DSI0 B2B connector. The bridge is on
> I2C8, with reset and interrupt lines wired to TLMM GPIO16 and GPIO13.
> 
> Add the HDMI connector, fixed 3.3 V display regulator, bridge node and
> DSI0 endpoint wiring needed for the HDMI DSI0 B2B connector path.
> 
> The HDMI DSI0 B2B connector path expects SW3.5 to be off.
> 
> Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
