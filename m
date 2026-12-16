Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418597;
	b=WFidbchDq+YhaLBW8iMmoQsjXSXBzO1x+7PMLqzMxyVjMd6e4SOGOgNsumHvImFrXxn7
	 TIEX7eyBmqgsWz/jyaH/jMBdQ3Z06LMU3xSln0R933pdNUAYZTVp31mGyao6I+nLVA3vh
	 gciFqRZhqslBTTEggFJtyyVMmaYFhWpLQuZF/hom1WsbYFOM2jSvtg+QGFRuskXfaeu8z
	 XwMPflTw+TzGoTzIlLUV8rCoUf+WZKrzMrGApvuYZaslc8Q8H3iMdqp15J5DML34ayPVX
	 oK2a4AUzBE2jQLwS5MHEyhIjMQoKYAIClWVNAZeZVvtlDJPiDIOReeq8z1xVOnmcprg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418597;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=avMTfc8/UjNVb2VYVyvT4orHUUp1xwrRTpI4qwPeJd0=;
	b=gUSCaXv+hpgewJY0WnR1QUwLDFKf43C5Jm0LuUAybmcIXIV0Rgrhv+80qFxzpoe5PkPt
	 UOYfUgpVyQZpckcjK1MdBP902EdV638nC8JPT3lfmrji9prnjsQQvZ722V66OvDNcLHsN
	 QTuToVT9Cihun5wU4D6zJ4IRQfcw/MSyYN/YJMbR+G86NZn1eV+/vX+ozRxq4T9xe64V0
	 ELdI/tLsBvug0YsBOp59ohob5QnAr6B+Wc8uFSez3qh59ltP7g98CHi3x7VbQukymr2Qq
	 ZGRVYr3+2kkj+6nPfsS7uceVXIAlIOnGvNCFCMSzIBHVHeYG8zMpHpLXD9oH6cZjH8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E1iGpUSt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dt2v91r6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF200606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:56:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF200606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E1iGpUSt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dt2v91r6
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8Awh33435772
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:56:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	avMTfc8/UjNVb2VYVyvT4orHUUp1xwrRTpI4qwPeJd0=; b=E1iGpUStuVZ6FmuK
	ZzDE3vIhmI6ZzUzLO5fUUnhN4icD/nhTvV5lGJRAAeSbaa/o5kmz/fP1sbmbWwBe
	AD6Kc6vtmIn/pY7W4+5LJ58ZpxpwTjRX/J9PlJWWA0vMXI9bFbYmqsk+3L6QxsED
	7EOBHA9eZEN1dqkfNd+bUH+LszFQSdGS/ZaU6UNqed/Ri0NarWrDgBSXX5PghfP0
	TP2KFdlAY1h8qeLmW67GsfwZHSF4G+B0FFGxOVdfZAgcs0AT6Lt+LU6NbGzjnBHg
	Df7JP3kJGJowBhgBmvR9VCfEbpWQ9S2+A9W/gsTvLHg7emRmTpAlcjnm2/LwdL+h
	G3j20w==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh2atf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:56:36 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e0f756c8d0so1501414b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:56:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797418595; x=1798023395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=avMTfc8/UjNVb2VYVyvT4orHUUp1xwrRTpI4qwPeJd0=;
        b=Dt2v91r6p+Kvbt8TMf5r/Mfqv2BU8XSQOHXjuw6vUKtbeb64vwmlJn2woOndICFqa6
         yQdmOK1dIW7kmAc3oaDkRo2b3KMHTFpR+asIbPOW2j2c3cbc8D/GOXMe72GiKU1H8+1e
         8QbzllWVx2EF0Umloi9VnzIQCqrz8+mRgIbesg33nOMw7ZQHnOK8mPQpi/Hu6zRAWKhO
         mvuyHxpp1MRc3lB+t3WkZgkvfK2FEpdudoF7SS6CtIIc+SbDtlFSfXzY9zBWZaVZ4mu3
         o7xSzfO3u/oaoJdWxdew85u+ekzXLUK+179nLOvRIudsP0RQK4oqu8dbPGrmNboRr3cf
         PPPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418595; x=1798023395;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=avMTfc8/UjNVb2VYVyvT4orHUUp1xwrRTpI4qwPeJd0=;
        b=DmwUmoBPYVsHFZoDmrWAnf+8tfUPaPlm1/6AVMmoQxnUobjx5qk6cx557Y4HuMy6Zi
         nNqgCS6WfxP8z3ZulBVwoqu6dG1yhFaBJFBm1MqvfxS0oRWltkVn5G+/a/hZb18ljjfj
         47ryzyeyNqCqQoKiMNcvg1xTNh1YPOcCBReJ0klSnYmddYN9GScPh7xqskezsbjw7rvS
         zEkvCMtUGJqYnyen9lYEFXrtUwqZQv+MpOLTu6h1i4cpXvY2DT+HJRjIBaLfbjlhdyqR
         smFOmiSCIApcK2QAqwDcOeSgie4iLzIKJqtC2t4Ay85Q8JC/JglfQly3/iNplGwrAcmK
         fEIg==
X-Forwarded-Encrypted: i=1; AL+hErH1Aq4IAsRHKnpDMNeNuVv4vVWQTRQHQOhab9yptokv7pbxPkmupb3GnK4X9BH6Nctr8aQgoJCUm87gpgc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAb3Mh/q1iCbVurJ8eVsHfPp2R8p/99YvYF99FzSQ0FBRza3OZ
	LbKuR2yY6NoXkZpgLH2lOqCszSu9dd4l2iSKb3IxrzmDBop9QXwmYhPCqHyk6BMwI4qcpQaezlM
	Z/lPHCIhcVFfDFL0Lxi2ErlMHPpNTGZDTHYRX4ZRNSziPl/jijqVIP4WZJ14G7PF8o2U=
X-Gm-Gg: AZFdTZdxHa8E8u/gUq8U7HpdOsGlnvkzMg+ufa1F/LWEnP9ip1neMDnYJhd+ft8HLy5
	EACuq0w0W+0u4lZIer7V11lnxlLic2RuwhNU8NBiD3/l0gqES6dUfOItWXhePwkoW3hNIVNH4v0
	SSJu99f1Pbko8RkkLijk1DiwZOupbisyxlfldEP2oum4opRQnRCguIkLiuCPm+lK0dtHrPvBsbz
	0tA23rBI4tsFxTzpNGegk36H+a2Ww9FiFOgK0hwsMVMN8ikNWyvmCZaGw0xRFBWbZWy4v41fOkO
	Ap2m0cwx3JdFnQiLHJwLkNI67iBg9auDosb4NdGlCLoDmDLgftGRz1FO5Ibfd1ymu2zC0035sOX
	btuKtGzq7O1C4YhC4Z+l63FivqlBjwNXp5Lb92/2n9rAjA1liEGM0NruUIV0euzc1LtOpldcO9Q
	tin+mo6kkrlPzYTvAjYZWcBXnKS8J2dlHcAyeHum7rMNVnggbUh1Nq/yblkQb/Z26lo9K84BpDg
	a/A
X-Received: by 2002:a05:6a00:909f:b0:8a0:6417:8f9b with SMTP id d2e1a72fcca58-8f0a287f6dfmr1162660b3a.32.1797418595299;
        Wed, 16 Dec 2026 02:56:35 -0800 (PST)
X-Received: by 2002:a05:6a00:909f:b0:8a0:6417:8f9b with SMTP id d2e1a72fcca58-8f0a287f6dfmr1162654b3a.32.1797418594811;
        Wed, 16 Dec 2026 02:56:34 -0800 (PST)
Received: from [10.79.117.70] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm4766638b3a.53.2026.12.16.02.56.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:56:34 -0800 (PST)
Message-ID: <7b753c8e-e976-40bf-9930-c56cef86bbcf@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:26:29 +0530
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
Subject: Re: [PATCH 7/7] arm64: dts: qcom: monaco: Enable monaco-sa7255p-ride
 board support
To: Ninad Naik <ninad.naik@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
 <20261216-monaco-gearvm-dts-v1-7-39a5230075c0@oss.qualcomm.com>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <20261216-monaco-gearvm-dts-v1-7-39a5230075c0@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Myt8hcGO18I_Ku8Sn4fzP2zFg-HgwE-D
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b226e64 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=-bEA4yYpntUSsZkInmYA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: Myt8hcGO18I_Ku8Sn4fzP2zFg-HgwE-D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfXy7U+v3bR4n4r
 8uGO5KR74PerBr9xewZCPnbrw4kh+oUlEDlxWddVQ4jAnQ3Af9eUrDSibEbHK3rB2PaTkUFNn8W
 JQIQ1gJLmmQ9hCUd/ztnkLvaCtBuz9w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MyBTYWx0ZWRfX6QaIowQp1/UF
 yNyHhKSl1JF6C+vSP5V67SrDt0paJRt5huv/V4U1bRf5q0zC/GJmTOOtBhaO6JyCOBjLZAaGR0c
 bjAqqTgRiAV7g6MGNHQmrdh4Ca+ZxFZ006zfw7RycCXu0xO2GUPm0OtsWZMhryBXYnwu82LejPb
 zQ/CpkNxK1b2nllSBdvOg17DyaYSMmFEHhaAgpGZQsDo1uUyeEnsl0q2atGZAY+YEz3MDJV0zEO
 J0kCMZ4lvgr5ZaHBF/du7aV9gv/zil5/AvBHtNM5j6A7iw1FrRb0Nc6WwUnEfchPiWEMYsI/6RT
 0PkrBkMfONi1LNy7yFkVvtZB0ws1pLvDAVAgU94d27wE1bukwumooODHoTzoarYE/eLyzEUvoPG
 rJZozDP3W2a53CuZDIxB/UQOayTaXIldj8/wU+ERiGBpVYMbUZBIivONxX8IawQar30EpURaLuZ
 4OJkqB3TAJwu1N+sOdw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160043

On 12/16/2026 1:19 PM, Ninad Naik wrote:
> Add initial device tree support for the Monaco SA7255P Ride board. Enable
> UFS storage, UART7 as the serial console, I2C, SPI and UART interfaces,
> thermal zones for PMM8654AU sensors, and SCMI protocol nodes.
> 
> Co-developed-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/Makefile                |   1 +
>  arch/arm64/boot/dts/qcom/monaco-sa7255p-ride.dts | 223 +++++++++++++++++++++++
>  2 files changed, 224 insertions(+)
> 

[...]

> +&gpll0_board_clk {
> +	clock-frequency = <300000000>;
> +};
> +
> +&i2c15 {
> +	clock-frequency = <400000>;
> +
> +	status = "okay";
> +};
> +
> +&qupv3_id_0 {
> +	status = "okay";
> +};
> +
> +&qupv3_id_1 {
> +	status = "okay";
> +};
> +
> +&scmi3 {
> +	status = "okay";
> +};
> +
> +&scmi9 {
> +	status = "okay";
> +};
> +
> +&scmi10 {
> +	status = "okay";
> +};
> +
> +&scmi11 {
> +	status = "okay";
> +};
> +
> +&scmi15 {
> +	status = "okay";
> +};
> +
> +&scmi23 {
> +	status = "okay";
> +};
> +
> +&spi10 {
> +	status = "okay";
> +};
> +
> +&uart2 {
> +	status = "okay";
> +};
> +
> +&uart7 {
> +	status = "okay";
> +};
> +
> +&uart12 {
> +	status = "okay";
> +};
> +
> +&ufs_mem_hc {
> +	status = "okay";
> +};
> 

Most of these nodes don't have the status as disabled in the dtsi, this
makes status="okay" redundant since it's "okay" by default.
Please update the list accordingly

