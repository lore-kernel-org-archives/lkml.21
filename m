Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455096;
	b=0YPiiiE+G8x0lBSKNSEUV0ymRCoZEGKkqF65GyNdvwsROeVaESoaxLBKSZN9Nv91vIrA
	 B/LJdmxVHxYdFRgfZc1qO1GQ9v88LrNAuMlLZKs4HtOtYTCSiroSJUJOc7l2g5uUSxLWF
	 Qh3x2jc1mWAd4xCwcbNv3LQ2ZTaSYQtlCovIswL5NhQS2fdTONd2HF1eQWCkdQsp5cwoV
	 NC3YBPLiQT8FoKwD27raAx1JQLN5DDJMoAleDRqdWJFBLqoNDzVqxJD4F8zEDTfV6lMAY
	 mztvvtJIfQ9XxqjW2+RaButytg/W4nxPthaAp8v7crVulr/KEnrbrjQbZc4T+Ek8iHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455096;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9MxaS0RAD/qJU2aN1dVJb6V+mILshZC0+2zCN2x0ieA=;
	b=pelFJseaEwECUEOJnt2REKH510/ZTuzmewNAc9z4J1jFepSIaaA3XIasnmHEn21nzzeF
	 3scbKlGxk0DJjjfo0hF6LAPsLlryG9xhkdghD2EbFAtXxEOUTZL21uc8boFVK0dzha3VE
	 bmMRKBFaom8n0U1g7VlKzT4AMce6NEPkXsmt/7NnDFC+hG1bgblFLuQ0QYZPYN9pWJ7n9
	 hGa9mpu3RwBeelkN85Y8CAynRWOGxpFaqodixZ+ynV9NNS8WO/uqzFUo3FrzY+Ztf5b8y
	 AWK3GwMoe3W6x5iH+yrtEFijcOQcNV6CluByrkBlh9nwVxYagerinCo8UDRztoItn4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TjLadvqV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GQpcsHVQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E37A7606A687
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E37A7606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TjLadvqV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GQpcsHVQ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pRGp633270
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:51:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9MxaS0RAD/qJU2aN1dVJb6V+mILshZC0+2zCN2x0ieA=; b=TjLadvqVDkcSLy6I
	PL5IXSaW+em9RynHfBVnJFKQSGcwtsv+SPloxAqQ+CUb7hF0xomHGiC6Iq+2h2bd
	rL8tSMPgLWajeMS7sUcDiOiQYLBBmSFyu336YUoQSP2rVjVS68FLaWE1+4WiDLdW
	I8I4l3ZtGUhhKhpImX7ULLNEj8Ez0LqXvTg+kRmTFnwKyIrsqvhFKA5PKNAQYGY6
	t8E1CwMp4hrIWHDoS3h2kmfMpc9NeRO2OxqQ7vd019CeC1feXDBWDRAb5psWRuF1
	Y54AU84s8enxKozlsPGmM7aYzD3kJNUyuAleneUqFtJt1nQtcq2qhysHwcLKe+9o
	IzidSQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp567d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:51:34 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9c4f48a79so5765562a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:51:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798455094; x=1799059894; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9MxaS0RAD/qJU2aN1dVJb6V+mILshZC0+2zCN2x0ieA=;
        b=GQpcsHVQ+rlKBxDW+SJPeABin3/nDcgoxDilmWl3Qjtr2KVmUjeKsl4VRZpJRfz0EF
         GO4EdMt82jBZL2jsZ+Mt9NHzGjkBKjI8RArsMsfz4mxxPPQLRRxcImAdd4mUe192S1HU
         tRd9pqxWRDaWHlHf14KG7UVJzcCWj8sfT79ruk3ZMdItJowodm1/4Ee7xbmX4QTR5Mty
         2kKU0G/Ce04lD/oTiCr7hn+yjwtJfaKSiNZSzOOWSF6aHDphBFfW8qo/tTk0GUqe0STy
         46/eYE/AisCRKmS3/KWWGTuo73Em6FuBXKdSFjiib8p1W+MqA/rRtS/L+56OmyvPefpp
         J1HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455094; x=1799059894;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MxaS0RAD/qJU2aN1dVJb6V+mILshZC0+2zCN2x0ieA=;
        b=tTpBfhU9drV0xtpnQloC4o/rosl8e4haCl6yAvr5KrZqXA+CATlHgMdeawHKTKOQjM
         1KWV/xRaUwLDZWM9xALCWtwxver7bjGs6xrvtJMG6yhwH9EDymlc4wWP9lWoLTv/ZQ15
         7s5YMsxsQgQtxm6Enp3yasUxh0i3DnZiX5eWRFTifzcPd8uH+eoN7BZcv6ogmk7RL0tA
         GU4T8zJzmm7u2xGtFXjlnw1Az/LXA2Tv+O+0lgtTw/rzDBu+30QFs3kiScc5sIqdmcRe
         szeT652+21cavSvXDMBYLJd3iFA7Ai5C4YvkL9fzrSts4DdK/Q0nqkaZFLFNHXaCqcM7
         XiBg==
X-Forwarded-Encrypted: i=1; AL+hErHd7xKGMfV+rFecDzGTrzGsRlq51rv6fTpZOxMCxPyq0F1sirNoaKdtrAKNTold4E/cBI3hNsiT9a1I1Kw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEJo1edQBypsm6KeLQeCRTfaULpGL3eKhlKLQjMumbLaf4lDiS
	kv/4nP57Mr3jwd0JF9F9yXwxaOStGcNO/QxEL41Qfo1OscLTl6ZLiiT4VVgWt2SD5u12PQf/7iD
	HOH6ko+Ve+I+p1ZTnxnY6BbWK8HZx7wKqrKsGMhngIJ0sE+5YBKx74G02Bw/dJi97zCM=
X-Gm-Gg: AZFdTZdNdo+WgfnbhnzcHVFzpKU+Pm1a2yFkhvsXFPYsWuWxZq7k+2hXkDxeWWK0POm
	LIzLewg6r++bdl5bXoauy7E40320a5v2R0+iy5HHcTDoquHp1Nm6s4SJep5ZzblLyyOnv3F6CIJ
	Oi956J6MgCy04l1kFjs45bLRIf/oX+UK+1pBblGRLMXqWZVZJz+pXzVvPcB4WXTELo66pZ5ub5Z
	+iSUn7XR15XfZsCfBddCysR3g2cEhJXcfBPBatNy9xSO7J0V42/54o41v+4CXRnVWVHpcYhY3MK
	cu7nXVP4XX/mI+jpBbWLed8dYH+SqLdM9ZUdPBqAmD60o3phE5GhikCzs3YXM+p6IJwqvsFZr06
	ZEb7Y7up82TACXb2yKQj45DHmGO/lKfZ9YKT431Xkh76LUsI1fsCs/6x5X+O3+sn9VwMe23uJNo
	k+zWFHhFY=
X-Received: by 2002:a17:90b:3d8a:b0:3bc:2e3c:b7e3 with SMTP id 98e67ed59e1d1-3bc2e3cb8a3mr7432154a91.56.1798455093805;
        Mon, 28 Dec 2026 02:51:33 -0800 (PST)
X-Received: by 2002:a17:90b:3d8a:b0:3bc:2e3c:b7e3 with SMTP id 98e67ed59e1d1-3bc2e3cb8a3mr7432125a91.56.1798455093293;
        Mon, 28 Dec 2026 02:51:33 -0800 (PST)
Received: from [10.219.2.72] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb971ad0c3sm18050980a91.1.2026.12.28.02.51.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 02:51:32 -0800 (PST)
Message-ID: <9a9cafdd-f24b-4748-990a-e0a858867741@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 16:21:28 +0530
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
Subject: Re: [PATCH v2 1/3] dt-bindings: pinctrl: qcom: Add QCS615 LPASS LPI
 pinctrl bindings
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261117075100.272535-1-karthik.s@oss.qualcomm.com>
 <20261117075100.272535-2-karthik.s@oss.qualcomm.com>
 <f290ccf7-1475-44c2-8152-b88db79d46fb@kernel.org>
Content-Language: en-US
From: Karthik S <karthik.s@oss.qualcomm.com>
In-Reply-To: <f290ccf7-1475-44c2-8152-b88db79d46fb@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: WHyI0UEk6aonZONYGlNbHlSNiRb_xbNn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX5V1KZws/fJa7
 0L1eAAEo3Uzh1G8lPmRxLQc8Pi/iNm4z4F/9whdBdSXu27ONCMNpElEcvaVfab68c6ZijHZ4/Vk
 Hhb1zIU4sSNdXD/S0wbyx0j4VKV8gKniAgtOE4CuGvlkO1oKu8l0zh75kN9J39zJaD39N+o1N2r
 lyDuAM4RzK8yQyT5vitG1jKl8tz4kqHl/SNNk4hm+/nmNz03x5ypWm4cAPCAz0IR/o9ExLgeXlV
 pjsXVmdWmyg+H43OX3psflgJSih6ERT/m9EudBIFsnbraSvRs4Pg6ZcBLyiQ343XXUtWTRIK+9S
 9VrXi+61DSl3xpkdqhSoZTyz36kMevsrzQ5n5gxTOnW8zhOG3jgtuEcA2R1s9gYWw8fZ6ua6fje
 xwdg1EaZaW/iRKlbYMXUZoz/cTMJgJN8Ac3lrbjnweCwizu+hAo6rUMVN+E3uv0LOSVtJyexR/4
 lvWnJuPlznFzQPk7V1w==
X-Proofpoint-GUID: WHyI0UEk6aonZONYGlNbHlSNiRb_xbNn
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b323f36 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=RNBaOA7U7YlJmn67oloA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX9FEBFSOCSgwM
 sse4TkEx0hgzNcmeHvu2aM8OBjzRRZ9s0km2qkHp3S8rYqemkcVtLopoCKrWbkUZv9XkeGmA95F
 AmpmxgIe2hq8FYCoL5FffO0y8tpIhj0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 clxscore=1015 malwarescore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042



On 11/17/2026 3:51 PM, Krzysztof Kozlowski wrote:
>> +      function:
>> +        enum: [ dmic1_clk, dmic1_data, dmic2_clk, dmic2_data, gpio, i2s1_clk,
>> +                i2s1_data, i2s1_ws, spkr_i2s_mclk_a ]
> It's the first time spkr_i2s_mclk_a name appears. Are you sure that is
> the name of the pin function in the datasheet? You won't be able to
> change it later.

yes, this is the name of the pin function in the talos LPASS HPG.

Thanks and regards,
Karthik S
