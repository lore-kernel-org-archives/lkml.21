Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597286;
	b=XnBjGnHpqSmEpHe8BqisbHPr8xZTUpcpffLDu5FddcKGLhXon+k3t/7mkbcR2cJMApFl
	 Qg0H9qkjHNYKmZBYypZPBrmtNeqFVK7tkfDdN+n1JbVQFEB84wOLcD6n1+B3/6g64lT7X
	 FA1huCeEeOZxhELJDwI0Zt1tEyn4FH87Ob0KG8w44JCHYWF2yM0cB1jjLLJ2YF952nrWi
	 k67tCsKUWrlWrSdvCTvT/rP7rv4SmlDHiiE9Qhn4F0ZPeILYl3diWOJqGamRooe2qrVbI
	 vA+7sFSkzFK/NP/zE3vN9sYHXBlOa6wQ1BcMZuZi0keVDzMf2Z1SRZIGylYHc/I2O4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597286;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5ngdolEnOfdLLpOdcTUtqq4LXKRrb1ib6DpMytlYRM0=;
	b=4S2tJ/ZD9YlmV05wnZzJUE0OW5V0G/5uQh5uh0xJ5wJgo76jouNeI+Zx8GMJviHkZlF3
	 WM9P8zt6+xCnKDwp7Ocv6YgXCKbUVnLm1tmJT64Py0id/a6Ncl5FqeyxoNzpBXduYuucV
	 VZ/5tz2VEh/U7cDL6vS4FdhfVL1NtSi6VkefBsYgxxwaiN1dK7lhWQ9RopzMM8l0EWyF5
	 M4x5CdUGVY00AQNe/02hnIsZtapRUIL65GPUMemw5Uliq+pWKbZLFQRQbJ1x0arlH1JV2
	 tSKG+CUmV9zSQmZPfrBXOZJqw8vH6RgJoYwJJqOOnNieGH9mif5f9hc1BxE4AEgoDTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GALno3+p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jYXk4B5w;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D0E606A33B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63D0E606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GALno3+p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jYXk4B5w
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfdOR471305
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:34:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5ngdolEnOfdLLpOdcTUtqq4LXKRrb1ib6DpMytlYRM0=; b=GALno3+pjbMgGPGB
	ARR7qy6yCHIw9iL4Lyu7rEaBZOR5JuTLd5SE2kHjHwmmCZuJcnXMxVU0WQAVN2vl
	5xRJKCY3tCefPw8ElC6opfjQPGPMtG4HQrRU1pAuXFkDvRUMniJbH7Gzi1DnpBN2
	hBgdlBw/XUbyzDvG0VXgghbL3mnoBSjuRX7iwWUv7l8PEndiruhRYbmSSEn1Pjj8
	s7Khj1CdBumj/LDiL5Kv2rqwA7S32XobXUhaog6pKmIFVytaQzh8bF5oo57yd6f/
	aBl5YyWxee+adHU/Y19dr60GQGLX2PWA++uS7DJa7m5Bx2jT+bW4VzwONVyVc0db
	SUcGeA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp9ypv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:34:44 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9243e09e167so5366986d6.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597283; x=1798202083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ngdolEnOfdLLpOdcTUtqq4LXKRrb1ib6DpMytlYRM0=;
        b=jYXk4B5wUxi5WrsSnCif2jUEBqs9Izt83rskaR2gosgEVD/E5nKJNeWVkp5grTo2FN
         Ia+9qZV4tfvljrRFYAYiTbAfsEloAqW5AEpVFuvxjG74sSMHVNLY0mxGZlKUm/y437uQ
         LsjGtnJ90pdQsYUVaTr+QCuXFeLxbh+tSF2dyx8ZbcjQV0erCok5oZ1VeI6/mqnbVN5p
         5mBQ1wcrHedVNisRJwvXNpFqbwFYY8ESARPXW+ddUiEQleDDoaVeW7RWOlIvPoeSIAyc
         IL6C6IpO9V5sAMwABWDT7Bk/zsc86p33AC50iWcHG114M+D4VIA6E1L9+nJanyB6a3sL
         oK9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597283; x=1798202083;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ngdolEnOfdLLpOdcTUtqq4LXKRrb1ib6DpMytlYRM0=;
        b=HLYbOilGvmJJKP5WHG0SwM9xPXkaB8hrDVPZnv5MdiinEhbtoHD83DKMcKT8OFnr3j
         SY+bYiI9SlhwAckIQTSSTrFt1wWoIj2zRjt7yfunw0HiHsnRnKh/7ALBLi3/QTyPjs0p
         bQH1aXQFFjxuaohsksBY9H9JLGfngf3aqr45jFCuEzj1ofFMZE/lqvbn3eZ4fLg2nAhs
         8L6YlXM6qU4oBGAcj9p/beJp4w3YxsU9tVkoV0dpuAgcJk4dEF88hCy0HQOlvXXgSd33
         oEzYfQ09NDz3qNmFUdZF2NIY8bOMvlAxLGtJfN25yHCNBxPzF8lV5vuosQslRUvLThQI
         ElSQ==
X-Forwarded-Encrypted: i=1; AL+hErEO4iqvYiMLtSeuItwndaVrkqx8gfl7WmDlV8Q2NJc7V1pmNd0FQhBV4cyL87D6wD4X/kJU+sSl/KZcyZA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMXQJwVXZcZ0l1Cs9wi3SZ28lthD1HvVIB97kWqIPHl3EqFU8k
	dA2pLr8FTQYuJokgwR7KskeNzLqyVGXCE+TBb4Mz4aeRgubILbFVjN2vNDdxFk7MzPUn1G6WY+9
	wdYOG5/flaYag9GjzoqiwBWfBobrrvtWwrSXIlkARGnjjK4RMv7Fycb5Wy2Ocdt8LWkA=
X-Gm-Gg: AZFdTZd4dNrFmPD2yfO4xsMDRlmwETdvF+w7/jlXjazf/nsMj6t0ncJTOB3hs0DlD48
	zaxuXjDrpuZc9QqcKOJoN7OtlYFJpK/s0j8V5rryVoj/R2+icqIBmmfy5ysl1HdnsFcqa08nE0W
	7KBRfpxqhlL4iCQXe6f2SuKzWdreTJItD7oBJvpQ1urc7p1GvXPRTya7fnF1tX7If1hv617wJv+
	Sj/pABtcRlsXq0E8qGqrT3kyitlrtAl+74CTJXvMm1j2gSkO7mo7IXPgP4/kCOy7DmAlxaQoitS
	daG/RZiMPlG0xDMdmSLz7qqIFL8Q62UiC2+APJ1i77lzG1R4Vivlil0vabG0kZG09SR6gVuNf6p
	LbgRLas+7pk/LFMs4ltPONKCO9GEckwDpkrGQVTOmpo00bZuhudxhYowAr/QgtAGFmi/RKHVM9K
	/BKN8Fcg==
X-Received: by 2002:a05:620a:aa06:b0:949:aa1b:1243 with SMTP id af79cd13be357-94f12f88cdfmr886127385a.5.1797597283329;
        Fri, 18 Dec 2026 04:34:43 -0800 (PST)
X-Received: by 2002:a05:620a:aa06:b0:949:aa1b:1243 with SMTP id af79cd13be357-94f12f88cdfmr886122185a.5.1797597282752;
        Fri, 18 Dec 2026 04:34:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef6cbfsm253910766b.80.2026.12.18.04.34.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:34:41 -0800 (PST)
Message-ID: <15569b91-685c-4f6e-a11a-b326890e33e0@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:34:38 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc7180: Add GPI DMA
To: Erikas Bitovtas <xerikasxx@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vitalii Skorkin <nikroksm@mail.ru>
References: <20261112-sc7180-gpi-dma-v1-0-2a8eceb49563@gmail.com>
 <20261112-sc7180-gpi-dma-v1-2-2a8eceb49563@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-sc7180-gpi-dma-v1-2-2a8eceb49563@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfXzD+FU0B09RLy
 SQTQeOyHIEQzlkaQtI4QKVQ+CvVMVHd9HEV50ILX+15EZ/+napXDW63mdV7+ZFah88mbJG2p5PP
 +ErxW6zQ4GFU7RraQAhp36qaqYiJG2s=
X-Proofpoint-GUID: lMVZdQUsFiMMUz0QbVdHDNrNARbsSdsd
X-Proofpoint-ORIG-GUID: lMVZdQUsFiMMUz0QbVdHDNrNARbsSdsd
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b252864 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=RgBw9RmQAAAA:8 a=pGLkceISAAAA:8 a=mAKMas4A5tUi6cI__mwA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX2mIaXWD8Hib2
 qLTnznuyoL6MX0/x3Hk1Mo85ypUBEbhRQHLkuXA+tRKDjyZ4Evrg8kYYEXlamWjmlfPnypMUozE
 BtYzf/qKu/pNkr2TskR+LGgrQv+Hm7eeTGlQqAgQQP/o3hCffanOe6W+Fp7rdHdEtwh9Y78wrbM
 Cmp9dNgKUldQbqEsIQIcJ8oeOIjuxEK8N5Eu398F26BKk4vvRmSYnEvM+nBFRO/Pvfc3lsngBBN
 qQ5SJS8pgOxOaTLzBTg88QDZgvQvus9ouO/S+8PXX7jser44o3lIz3VjDWzWopoSGU1C2qV8TUA
 dG1nG8bP/nJ5etE7BeZb8bPhh9LU+XUqDHZPe9jcmw2eZLBAL1sOSGBV0jKa1cuYjWOlsB3HNex
 32oXUxIpv9RXFhft9Qj/2tUFQwbGXjoF4KTzKk6AY/Uhn6g4j6WueCD3qJdP3jHuQoGqa1fiNjh
 AozTgvnmeVOHmZIftkA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180049

On 11/12/26 1:23 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroksm@mail.ru>
> 
> Add support for GPI DMA on SC7180. This SoC uses the same GPI DMA as
> SM6350.
> 
> Signed-off-by: Vitalii Skorkin <nikroksm@mail.ru>
> Signed-off-by: Erikas Bitovtas <xerikasxx@gmail.com>
> ---

[...]

> +		gpi_dma0: dma-controller@800000  {
> +			compatible = "qcom,sc7180-gpi-dma", "qcom,sm6350-gpi-dma";
> +			reg = <0 0x00800000 0 0x60000>;
> +			interrupts = <GIC_SPI 244 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 245 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 246 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 247 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 248 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 249 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 250 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 251 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 252 IRQ_TYPE_LEVEL_HIGH>,
> +						<GIC_SPI 253 IRQ_TYPE_LEVEL_HIGH>;

Please align the '<'s


> +			dma-channels = <10>;
> +			dma-channel-mask = <0x1f>;
> +			iommus = <&apps_smmu 0x56 0x0>;
> +			#dma-cells = <3>;
> +			status = "disabled";

You can keep it globally enabled

otherwise looks good

Konrad
