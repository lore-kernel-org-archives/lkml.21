Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306689;
	b=ZNn2SrvID4eauzGJbcrYQ25G8Zuk2I0QN7FcKNXqRPJBPmzaFlixSSRD3iOpZbc5/8em
	 s4gLkdBl7g+SSb0eietFYXHdrS7t/XKbxYO3i2BDm8UmO9W4AEDXDE/SzZvA0WrkM9imd
	 O3XTbbElZvqDR4KJ0DK14zzeEEwohVLNVtFSDp12BltCsyJX8BAj6r7s3KuQfvvJ253pv
	 6C/1flAyt7STqpuiFSOxUFXf0xxWiAtChlXRcTvAOhJmdlhP+l0FDNYMHU3HtmbPaihdb
	 ImfSToRi5uy2lSwAx6Ka9UapgKhcUGNPmao8QOHuIoAzdpr5g56iovLOyFoczczWI8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306689;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ypskqcfJODTeO45JUDy54za0XnW0vnZM9pfZYRNAoKc=;
	b=uvsvrxpG6MPvO/yY4obxx9Nbj3iUpG6lYLUU5IDXX8Q2W065Lm+sDosFYc91Wy0zIhfl
	 oLbvKWtFv3hnMU3us/LvannOxc/QCtXUSQuvG/4rnrrXr6GqS9/X4iLOLwBJVVBTj/mCw
	 g/89L3ipjKWHeANsWwZRcOSs/vSaHqCHRPnPfoAJzzvgSD8ujMl/kL4ZzCm8KRxvFJYMI
	 P5BIqLEvfRRoXwISuQrIoYyqxsOo2b1jMRqM5VYwDqYGzzaU6BWSjp7kZER+e4LGQLsKo
	 hFQFRnLWhAbZ1z2zCy81S//59LOBq9LB2NM8jRZZH93N92GkLl+YA4Vuo+rIQ+LnSag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lRt9F02t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IG4vBCXf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21299606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21299606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lRt9F02t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IG4vBCXf
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmQGR2354619
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 14:04:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ypskqcfJODTeO45JUDy54za0XnW0vnZM9pfZYRNAoKc=; b=lRt9F02tspI+C6fg
	j7/ZYCo683rXv84jWKELTxUz6OVUHs0WCpVMZttMVklMvZNbbDR+5Kxz4U4JPOpI
	ow36UKrQ1uz1DA0YbIxXjHZNFgDn/lNXdLPyg5C7OmJvR4dacsf1Rpe+USntwplE
	0+Gy+FU3rV6H4sCbjUHAENgflky3A+mzWDs8FRH6LTBjmhkfirKSgEVtV+8k5M97
	Eg3tkVesUSzsFaz7SxJmJswBomQ1WD9e9YHS0twTP5UbQ8e3gE8SSbfCPZD9USsv
	H3TRoFzRKevPDeVZUbAgujuZN9krBjQ3l402FCz6JBibhcTPHg8o9UW54yXiTCwm
	ExyvJg==
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f29ska-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:04:47 +0000 (GMT)
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-573397e421bso2326181b6e.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:04:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796306686; x=1796911486; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ypskqcfJODTeO45JUDy54za0XnW0vnZM9pfZYRNAoKc=;
        b=IG4vBCXfFeHij/DNJlJXhyP4NRmG0EMfsxOv7lVV2s67BihlCPQB22gfriiTBkftgE
         NYm+XFfm8EBsrET9/akFn3YA/Hzz60TXkKTbQ85ItG5xH4fub3g3m8MxyHSB8l/YxikT
         15cxgFZ0q6UzmGEP73VchHVcBqOAgAhJtfQcajH/s057UvQZN+MPb+V8Z9YiCDrOsxKD
         mfo4PS8fvi5dV/yJTbJwvk5iogkvxuDp+3nXtszX4oZUQqkjUMkNY+RI3BGuWKfbNCTN
         sfmJOq4YrKUFfkC/RQSWrQsvog7gzR+VUytaZiOxk3exzZMT5Ynaga9llxtw6QDABJzO
         of6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306686; x=1796911486;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ypskqcfJODTeO45JUDy54za0XnW0vnZM9pfZYRNAoKc=;
        b=VqFYPbOedB4SREqkTBV/5HOwMP/9FDeKbN+jdTO6jesYsFG+kb/xi3AMSkthzYeu6B
         2UIpTcUVjVEpQV8X2pGLT4G1oCxoVNuTPHTLxR2FOWmJwz8EYLhzdycBz892tyHQBueS
         s5FbL89v6IgD3LRJN2cb25KeH+F+L+eqs6tWFAYtJ/4/n65LzHVhyBigFXZkhCtDg9So
         5n0YCTotQNMzkCqb48hlT0Uwq72bRzvDAfjjopIwslNd+dtXt6kjzF/lcOzkJugHKsr1
         jWlvXsBkgouRqQAN5DtMKnzzohL2hpDXWoYJCBibO/UZbv31f5M2ekNPt6g1ppPDf20u
         +hvA==
X-Forwarded-Encrypted: i=1; AL+hErGkO7+I+hUPs4+aL87P12rozhvVkncHxnQZi65NyPESBpsLAYBfIl0RaKc99AiBDYNmhqy0uyD/eZkkbPI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9graBRW3jLhNPXUcoJ32jpz+2OY6hhnvUM06+QrIjZIWXvV0sG
	5vAU+wW26kL2Uly4cqcUqIycz2k1ppH60nxLPGAmrOLNHJcvryVZ3L57bKJYo4Mbtl9BnWYQFJP
	fQWPCL0dZ29l3a2zNiG6XJPRmYUoN5JnaMBIny1jNZHKLs7OLyZjXAUFfSkAbBbMICjI=
X-Gm-Gg: AZFdTZfX6VwYjtiBX32m3hPZ06vWDFLm3+UxSWma8mO4NtcPNQ8r4ss//3cL6oFb2wk
	6ZcSfjYtq/WqHe+GH31fo2GOZ7i09aq8ZkfCghfzd8UwC/vMGRlncmkJWAfeRch65ld0yl0UU6l
	bDvfdGMOSC8kV2XIdBUTm9oEdxwLsO/CJM/wEQubSxmGwNJ+HMasSlALne8Bb7igV2rWKvruy2v
	kVavZxocp++h3TovU08QuiindLN9p5pwiqPS/5+iJ9roUVU+SM2OrT0lO4CUFk+DZkIMuQDfvCj
	YbL09KKWHvpp07HiXfParAPHiN1taxa3letdJw5lTwF+uOao+UAvonLQ8qcM8OUzh1UQmeF8zAT
	qKsIGEevUi08hZmvl+UgG8Y9BBBnLR2N9SrH2kIiVK40zmzKdSPk8kOX+eczA8PLb0jkXFQ==
X-Received: by 2002:a05:6808:1523:b0:572:221b:221b with SMTP id 5614622812f47-57f0d458040mr2279507b6e.5.1796306686348;
        Thu, 03 Dec 2026 06:04:46 -0800 (PST)
X-Received: by 2002:a05:6808:1523:b0:572:221b:221b with SMTP id 5614622812f47-57f0d458040mr2279444b6e.5.1796306685888;
        Thu, 03 Dec 2026 06:04:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c35052142esm3490623e87.46.2026.12.03.06.04.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:04:44 -0800 (PST)
Message-ID: <b037ab92-0446-40ff-872f-ab73e82232c1@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:04:42 +0100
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
Subject: Re: [PATCH v9 08/11] arm64: dts: qcom: ipq5210: Enable the PWM block
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com>
 <20261112-08-dts-v9-8-c34de4f78fbb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-08-dts-v9-8-c34de4f78fbb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX7iO8oNVtr1mo
 5rgUmgTIMDpSceqj6vLJzaj5b0umupb76P0dGwrvQKoiJe8tA7z1U92tqQF+4Ine49+tnSjStGw
 poxXNh/NVHQawsMWGQh4xqq9KvDnj9E4dPYPOYp1ifiGbQ30RwmRLRQITeJibhkYtSgvc/Zve5r
 g+5O+O9siCilc67n48sYX+Ax0mAaHOPwUXYd+vICPBXvkYHheiT7gpIakaPYni344nuK4/TmL/I
 XDYDdA7PLQGIFuyxdRrL0lgbW1NKYxoQdosAoJdr/gsQckxC93gpB76NQ62wuJYFIfPWY3UiaUJ
 MCbMgsWwA2bhoyMbkdWhaCNT4Lzpkh5Fy8rkkXkGTC/wi5i9u13qDibdXRbLLL7R4eJFWDuFN5D
 5lJYblNS8nCGFhKTWLuTAAiGO7uR+H/exUpSGXHkc6E9qYfISC8AQfaCHkH8qtqGyr5nky9uXuK
 V/HoH0+8cHkAqK/3p0w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfXzHTopP3hKWg9
 csKaq3hBnNax4dZ38AFPhsmUtRYDs9H8NCvlhxPNZYOV3HkPDof+VOZOlqP3M/Kozt4GBvYEUOh
 McYWwkQ+88jlQaPkH2YXi1h1c86xyjQ=
X-Proofpoint-ORIG-GUID: RCN1Zu698SMrKNHSqh3ssMYjgjLxMcjO
X-Proofpoint-GUID: RCN1Zu698SMrKNHSqh3ssMYjgjLxMcjO
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b1176ff cx=c_pps
 a=WJcna6AvsNCxL/DJwPP1KA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=kZuahOAhE0Mm-EGJNqAA:9 a=QEXdDO2ut3YA:10
 a=_Y9Zt4tPzoBS9L09Snn2:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054

On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
> Describe and enable the PWM block on IPQ5210.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> ---
> +	pwm_default_state: pwm-default-state {
> +		pins = "gpio11";
> +		function = "pwm0";
> +		drive-strength = <6>;
> +		bias-pull-down;
> +	};
This function definition can comfortably live in the SoC DTSI
and be assigned to the controller there


[...]
> +		pwm: pwm@1941010 {
> +			compatible = "qcom,ipq5210-pwm", "qcom,ipq6018-pwm";
> +			reg = <0x0 0x01941010 0x0 0x20>;
> +			clocks = <&gcc GCC_ADSS_PWM_CLK>;
> +			assigned-clocks = <&gcc GCC_ADSS_PWM_CLK>;
> +			assigned-clock-rates = <100000000>;
> +			#pwm-cells = <3>;
> +			status = "okay";

That's the default value. But because the pin has other, useful
mux states, we may want to disable the controller here, following
other IPQs

Konrad
