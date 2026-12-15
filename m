Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326565;
	b=g7Hs7grw+/ine8loe4sM4P9Twhc4pqY9HaGXM/3big6RRx6IFfaR/WmSs7vQNbxI8ON2
	 zKnQXI0BuE1ZiDqCw9v00xOOAXuLAXsOnb99AgsdslQV8ipfqzM1D7W0ZXSJCnze0KLzm
	 4SozyK88r/EOZSRCpO717+mGTdAiIL31f3SB4sngBtS/M0i/e/iXJaXadZqCUgAN6ytPD
	 z1WLlRD/zNR5/EQMnwi5derZvS678RnCvuZmL4ub11ZAbRXoBDidmoinV+YTrTmhfobWp
	 vuTZ69niuPTEBEFGGCpyTWFqhKqWBbkxN4zp5pe2IdikA7fd+kjipvtttJH673UK46A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326565;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZL2sUpqzWjoVCz7RoKJ7Y8++YmlzaM15PyYFSGphkZo=;
	b=HkdMuRdV+gJs2+Dra3H6NDDrJ5IcmcRZhRWAyzbbjgFZ1vGbNl8GdB8VuBJVuidCxuLt
	 OZ1RVACIlsmyau+pBLsJCJxphlyNXx8CxYsQiJ9zzOCdgCdZoRB5V+wgIiVDusUGg4hdy
	 0/7ulspPzQUPLdwwsxTp5rr+892hYZERxU9KjXpeeSeTDU5Qj5ry3S45OI9VH+4KEMT8R
	 cRoss9NA8XTHH+o/x9QXOdsAWL+1wpBkdYcVHmpfGlphlyRHqQFfPGUMDpi2MDxwI/u0t
	 hO5YxlRleepzbhHY5f6sjd4qtuE3smkKs8rv9+czXdoph6v4Opn1Jj/AA7xEZ9VTnJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5ZavCds;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PCEh1Llu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77915606A32C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:22:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77915606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m5ZavCds;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PCEh1Llu
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8vSSO2763127
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:22:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZL2sUpqzWjoVCz7RoKJ7Y8++YmlzaM15PyYFSGphkZo=; b=m5ZavCdseQiIYqJh
	nFCea/S1Fgo+ZfYl6PvjwQBAP+O+i8d5eChIcP3sNc9pDIIZiznSBfiYbr/JFkbc
	Jz/9BpWGMcXhzv8ES1fO1WIi/2pXq5QOceZlGL66Qz+j1Wqmnn2tSBh+s27BucNf
	XHEkOk3dHKQWe3Y9oBTdK/ehWOPuwWNH+pezDTKpSi4++WzlMNs46qRpfN8ZoALq
	/G9Loj9ISpQYJfyzOrK4HPydeLBIvnjeHPyDtmsi4f2zBzdgJJsdCLxobiLDOwC2
	N193fviIzbAazXgiDN5MCronhrMGdsYgMCY7zXnrr3xjdWxZw3cdg+H5fjDsCldl
	Mndy/Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5saf02-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:22:43 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a7401e7a7so16320285a.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326563; x=1797931363; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZL2sUpqzWjoVCz7RoKJ7Y8++YmlzaM15PyYFSGphkZo=;
        b=PCEh1LluY0z8OfwYpxdoJW9p6xfbWHzW7f+M4DP4rJkQ4mGrEmFe4WZVziT5BqN4Y9
         x4ppSB23VfXh1P6tJ2aBaRhah0XrnPdPxsdl2xbIP5l2JuNQpqGXecCFhEKPIOy7DL48
         vVrh7i/ZFKzeYktVGHT8VIUBHDhgTGVboreYpHKXOnsoEC9KDQAUeW4f3nuXW5feKORH
         FU8Yzx03yq9Fvytwpi4OVhOr3z/yhBZk2JpH5kkXYcxjnPcfoDgL28jOKvhSjqqqtZIa
         0QoToE8ye5bsuPZSePRWTTT6lYH3OQVzAYVxSs5PReJGDmQH62LywFI2gnuvCzRJmLTo
         LxTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326563; x=1797931363;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZL2sUpqzWjoVCz7RoKJ7Y8++YmlzaM15PyYFSGphkZo=;
        b=SsOZl+5H9Q5U0Z6mn+VYOPkkOO+dEB7N/AkAIjapkElHc9V/zKjdWhi94jSiyBb+bU
         Sy6trH5BuXCFJT3qnhqifAhgPCETntROuZhMhgCiA/q+WwS+7gOhdZ7FT1/k43WI3nwQ
         kHNTyaGIar5fhODX4WsijlggF/BAXiUFQNkdOBSxXhN0iBC+kk1Qk6C4xmXi97IBtz0r
         nAkIyXBYbUTPoWkCzZYVcZWUX2u6RFpcpeOigIO4KwafNHhycIv9BYW3lAQwd2EAltNq
         Q0We59I8moCZeI6mSmkWV5ZbXew3a7UYPuznmCFwe2urnITbJpnPZChuxQz/F+YIUbC7
         kuDg==
X-Forwarded-Encrypted: i=1; AL+hErGMEXoquOjUl1UWuxcHcOTMhPWhbMmE/4BDIMFK8KWgzBVmTEuME6ujMUux0bSlzRLPyy9gPF3vv1WDvvM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+R0Gg28ShVrwDh5ds39oG6YjWRNxeNjGfKcrLez+kcb99JY9qe
	iPWRaP/oYAK5+zLGxz8dEix1G9IxnhDgtGXGOZoKJkhZBVyhwp8U0151nW+Jcz+neOMAA8dZ4A7
	fhSmdSdqnvM0UIkBZ3MdLSy6N0QZ94L69sL9ZBrJRPQEQDN51V2fFFVPLq/ErYa6dKCE=
X-Gm-Gg: AZFdTZduwyVXHOpJyodMp4mIr/y/h3UvGw2JusDyn6aXlGQB4XbJMrjo5hSHlzxzJwg
	rSN0qL7Zmge6bcKKiQDywfsP1inoSF6B5yweynlliHTAHaZaVES7LPniOKJLrFJjDKvUUJAvO34
	B/zRP6OE0NFC/8vPXdMKBQrVRXhTG/bw+2bfa/GVKiDvwhQj/vIK8LYCr0bewrXRASY+b1jC7ux
	yRLY/eikG8aFq1X33KnDJX509vRoLCbr7dmtVhUKEswsJTomMI0v4Ojc4ZVqAFsnomgdivW9QdD
	8BeOCUYngElTRy8rJDC1hoRksD3QTe6IgUch7OszW3ZijcgEwQ+njfENe9iuE7mpseDx0lbSZ6+
	Z75bUwK5zvPKQDK2qclAxIoIg5GHSz0ir8hmQL2jAkFMYqogX7oSlRAAXNpbmjWDyd8E8tT0=
X-Received: by 2002:a05:620a:a190:10b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94cae4d0662mr256140785a.0.1797326562545;
        Tue, 15 Dec 2026 01:22:42 -0800 (PST)
X-Received: by 2002:a05:620a:a190:10b0:94c:8ecd:ae17 with SMTP id af79cd13be357-94cae4d0662mr256139185a.0.1797326562050;
        Tue, 15 Dec 2026 01:22:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625f9fsm515430a12.5.2026.12.15.01.22.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:22:40 -0800 (PST)
Message-ID: <49bab2fe-c887-4df2-9449-4ebb1f7018b6@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:22:37 +0100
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
Subject: Re: [PATCH 04/10] arm64: dts: qcom: pmi8998: Add fuel gauge node
To: david@ixit.cz, Sebastian Reichel <sre@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, phone-devel@vger.kernel.org
References: <20261209-qcom-ported-fuel-gauge-v1-0-44e9c345ec53@ixit.cz>
 <20261209-qcom-ported-fuel-gauge-v1-4-44e9c345ec53@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-ported-fuel-gauge-v1-4-44e9c345ec53@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX2sX0XI2erqPV
 2BtngSpu/Wsb/xZJCQ+MagubPbjS4bDCkueViOYa7/PNGZXPrcCC+vj9QIK7Ni/BcJWkrmBLdc9
 rRk/HBvJTpgmlH1icWISB/QW+IoADJc=
X-Proofpoint-GUID: A42ZJIkju5dElFPmtsmQv_2XJ2j7fAvy
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b2106e3 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=6EoV70mRT6BXGxSURMQA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: A42ZJIkju5dElFPmtsmQv_2XJ2j7fAvy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX4ZKrvqvviOz5
 lbjcUO+XNi40fOToOGWuOOP4yiGmLF6rS/duqv2iAhC30AWanHvUwztCSDFkCnduRYH5IFLVEeX
 FIGB1etyfT2FpuIrmLSK7sEcfkGs74A+AcowexPBbIHXUhg/fAE4vup+FouVkwyaBtEoX/MgQIk
 QVM6GWmAomeJ27/ZRm9EExHTruX/j3/AvFc3X32T6CIrdekaLIC1WXSa4Tqji1W4ZGIv2igPbDc
 7I+W5xnKccu3qoDMDlfTEcNsJTXhHrPbTiEVYS05VJ6SoIT1J6htTVqSEk/+ml/RxZDElLB0YP8
 yFoaw42SXeHzD3NGn/yEmOGj7KEPsl8eF43n1K6Fgtz7MGxqDG+iUsgEeu1sK0rCFop1bnCU53E
 G/aiMM2Bif9GInY1vpMUYj5nu3OV/+JDv5iS1tKQvGce6pBIs4R1YKiRuOl+ru8W4YMEC4jSwqh
 2U8WitKiWznEx7z1jwQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150037

On 12/9/26 2:15 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Add the full Gen3 fuel gauge node (fuel-gauge@4000) to PMI8998 including
> BATT_SOC, BATT_INFO, MEM_IF, and DMA0-DMA2 register regions, all 16
> hardware interrupts, and the RRADC batt-id IIO channel.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  arch/arm64/boot/dts/qcom/pmi8998.dtsi | 38 +++++++++++++++++++++++++++++++++++
>  1 file changed, 38 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/pmi8998.dtsi b/arch/arm64/boot/dts/qcom/pmi8998.dtsi
> index c2e09179b1770..08002e18e4685 100644
> --- a/arch/arm64/boot/dts/qcom/pmi8998.dtsi
> +++ b/arch/arm64/boot/dts/qcom/pmi8998.dtsi
> @@ -33,16 +33,54 @@ pmi8998_charger: charger@1000 {
>  
>  		pmi8998_vbus: usb-vbus-regulator@1100 {
>  			compatible = "qcom,pmi8998-vbus-reg";
>  			reg = <0x1100>;
>  
>  			status = "disabled";
>  		};
>  
> +		pmi8998_fg: fuel-gauge@4000 {
> +			compatible = "qcom,pmi8998-fg";
> +			reg = <0x4000>, <0x4100>, <0x4400>,
> +			      <0x4800>, <0x4900>, <0x4a00>;
> +			reg-names = "batt-soc", "batt-info", "mem-if",
> +				    "dma0", "dma1", "dma2";

1 a line please, also below

Konrad
