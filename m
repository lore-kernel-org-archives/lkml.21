Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306772;
	b=aGE+U4jeck706Cz5s5wvrw2gdX/6LcE/TSYiktfb4K4ezYiRA1Fov+REbO9+8I87nOq/
	 3S6zFbBM+ld/G/2ZOCg0Y8+NGzTRrnJFMPaTkIfIVveg/lH/FJSFKNr7qLh0ZkYaBhMaC
	 dB/feJRsOUx3h8ywKrjJuROr1GknEG2VrSnE+e8rXWbqoUQVMCiVAVLMc9RoqxD6l7EID
	 ElU3aMXMXc4xO4Jbfkjx2LlSo22t4PRS0hTlKkhbc13joRFUa9D22hm3wSM/SByPTZAm7
	 Gw5H8VJDfjWDYig3E83PtyGpFAAwbL5ozYtgcZNpOI4d1FHS4QR1FR2fcsDT2uR97LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306772;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WM5h1rU2B1L1TEiRZ/RMQOLEPJfgV27UmL8zeENb4E8=;
	b=GSNvpyXMcYWClQp+rTRNJv2hGKiEs4uk3h1UdDIhsojINGXt/Ce06Z2XUU4/vpUOwHjI
	 5viXDpFiuKUZUdQxKMYboM96u8wtFdbbd9/MVNXuqK2l9/fkofP7+k3bBgEq9UoaSjeDs
	 s7sc0R3D9iUxGsguJ9TNjxgS8MHIsSKFEFEcSwMqNR8Jd63hyY+zJTd5Ef40Catrmrhqq
	 fMULLjU7ML93t3UdmxQGVL6SOFNLLrUcqaqvUdYAQTR88CMoRQzmDIScP15CNzObviXKA
	 e4JgCknVttJOr27XHrZy4Is/ftixof5FXI7N7Cfal2rCCt8rvc3JG7KDQPoyvueF4cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D+JUwPdu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZUHfudyp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC64606A33A
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BC64606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D+JUwPdu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZUHfudyp
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmTTQ4187783
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 14:06:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WM5h1rU2B1L1TEiRZ/RMQOLEPJfgV27UmL8zeENb4E8=; b=D+JUwPdusks7SYvn
	/QpnnScaD8R3/aakanfdk0JomjMKoQlYaio/hM1EcxEuRG8w7UfcU657u+sJNPvp
	TVmgqFSMTEU2wVb59Cr3Z8zKtHqi1tcllo5oOUBexCPjg7cTfVJGOXP5xOrSkq9y
	76XAfpX6btxISjkv9+hZbBOeeTp5QJzICeNuqgbyaYI7gW7MF3BBF6L2Er8RDqOS
	3BHwx6reQZt2i0xCPmWuAmJxLpAdpeUcm6BsbK+eWKNXaC5x/jR3EjY+bfuhEG0Q
	hD2PkUvX8PCizxoOi2vnJwEuWAbjd+4nhpO/6vKC+eoNa6do+9y5AOmw0fWau3a4
	eY6oEw==
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb5q5s63s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:06:10 +0000 (GMT)
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-862bfe16ce1so2027603a34.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:06:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796306770; x=1796911570; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WM5h1rU2B1L1TEiRZ/RMQOLEPJfgV27UmL8zeENb4E8=;
        b=ZUHfudypuzqN662EIuBNtKVfIF7h8a3hwTTXTnLiYiyJ9aPdYn3AB5PZca11UL8e1f
         F+MpUJ+avVVl9tN/6bt92gY8RL1ixuL0ywFzbUCJjH4XDzyVGOnGaZFXe0j8IzFFvvzm
         m/qamHctxX4zcIRa6vZ5QpWVb9kK5mP1WMo6VQNC0Xe6fyafobur9clBqr9111i7XFpO
         Qr4GCqeHHUvR+TCAv/lZJ2v6q05HnSRdZdXZ2IIy2bts9J7Kbc5qxq5c3ToMpDPCrFj0
         nxQCclbTP6EqmU6tE6/YDf2F3dxQBoKZZiLS89bPn2cUXy5LZfrVo2QA9FcY9I46Xvma
         2cEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306770; x=1796911570;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WM5h1rU2B1L1TEiRZ/RMQOLEPJfgV27UmL8zeENb4E8=;
        b=c8qS9xg/K1A/V7AWnd+Dh/ZtWhssloV56c4TXqJ2UD8tkT/xYJwthLyngxlK6KctTI
         CgBAWi3DrMiutCzuN6c2nQECImWm7GX3+o6ewIZ1D2BOrGC9vIC4xXW3/jZFXeXMnC+R
         roTbSKAwy5smT2F+yxu+6FxXOIf2jtBOPHjDu/yJMVxydj2kNAiHWIoVga005bBw6VrG
         EsV7VpgLRqU4HX10gxv19WQYs/N9bDpPN57pRdaq0mMNg1YNI/eieHYkdp4DAoeHkwYG
         10Zv8aEgGq426mtI4qPUCbdGHGrUMxpYRhbH7CfZMiuD84nIi+CWHTa+nAhu4cCXjvU3
         3NWw==
X-Forwarded-Encrypted: i=1; AL+hErFbI6GBm4Xm4hPYK/M3nSlqHeHtNxwBA5lZqJUCnoMcSYc3hsT+HovEuVY1ftKCq3lTLKqZFNoNr0vJ7WI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9e6cZFG6DgJVFJ2T+SFB0PirNK8dRV0d3VU8Am3ijR/mVJpDWY
	Pvlj7sO1V7SzVxy9Fq4SvCl0MP/fFs5qyGhVY9uluHGK6nWHJe6WjcO5M/ie+GihAuJVBLb181D
	dAbxMpQz7yj9yFXCVyUzXnSR9n1ECNPcLlCNt/cn+AZBT3rbvx8rTNneowpwbyJayh9M=
X-Gm-Gg: AZFdTZc9kc/JIfrWAbc09AbbM9IaWcpnC42A4VKrgslld7SVKkkw5fQdQHQSzVxHBVH
	DAJxP9F12euSXIq4QkdAQLZwFMtWeAJMUCQo4DwFk5ZHhSr4ajBxYVOOL6wrj2zDZjC0u+r1zEm
	g8vr6RYjLVpd5GFfe9mkAntoFBGDgnxtVYLJW+FQmKcL2tPPZbkpVb+MhcXIQXwirwYS47iJtfB
	at4ymlRKonBGPlQ3rarDpsz0QDQLOIxyVLHdaQd3Zh69XgI3S6zheRHtIpjhUNNxBL+FIUV6gnb
	AN+sVzK349eFdgRsPpkFqEEWGOURJ0SSqxXEjTBSqalMYUtnEnohPFOGX6weS1bFa+vPKw+FcLK
	dpAwqfYQblnz+5k0l26mCVFXNfRMH/+zSf7bwAcq0gGNvt99trdLMT+sVxInQOzHn+MuAXg==
X-Received: by 2002:a4a:e4c6:0:b0:6d4:d6ba:c744 with SMTP id 006d021491bc7-71be28e9710mr1765670eaf.0.1796306770139;
        Thu, 03 Dec 2026 06:06:10 -0800 (PST)
X-Received: by 2002:a4a:e4c6:0:b0:6d4:d6ba:c744 with SMTP id 006d021491bc7-71be28e9710mr1765624eaf.0.1796306769523;
        Thu, 03 Dec 2026 06:06:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3afea8c66b6sm10561681fa.37.2026.12.03.06.06.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:06:08 -0800 (PST)
Message-ID: <5fade12c-0ee2-4ba4-bd97-95c0e75a5311@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:06:05 +0100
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
Subject: Re: [PATCH v9 09/11] arm64: dts: qcom: ipq5210: Add I2C nodes
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com>
 <20261112-08-dts-v9-9-c34de4f78fbb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-08-dts-v9-9-c34de4f78fbb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 5s76eyzaIDBWooU8Xr7e52fjPEk5Oxtb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX+38dvo1FYVak
 ZTPVULN3LBGydLO/essOR8E4m037FqTdKG5Tg7/jk9nFaxxm5FMyPCwaeluPhUMd5+z3XLcFnjP
 s8JoDYPMUkALq0rYKrsRVFW5rruH5vnfYwSuJjo5wkGEuIIbph0Hh1tGqJAjJ0DNkzEtHiGhZ/3
 xdAPPBJeYXHW12Psc+ptb8Y3Hf35IBm7QpzAzcXKFZqG/pvAeeUdukoVZZS1Uvt92INoEjCEzVi
 twIyod1RINdBJQENwJQCnxfDx1J6oHRZv17lNOWq+s94Hkxn4DOSg8DHVPdJQaazC4GUZkffKXT
 dt3v+5Vj/WhGUAHjoHEKw0nLwTruQWqKVIugwJuY5UqAlSdGIJ0PKlSkEgzjuCgubn383qgJbu3
 vcljqiuphw3+5FnpE1WgMGTpbR/anaZ+wcZp11HZMrUk+njcHM/AkiITAyolJv3oRj0ta++h9jN
 zT7FzqJUADdLzAS+Drw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NiBTYWx0ZWRfX6x48lrZ6xly9
 vO4vno4ZZVjUyCvRlhjAp91673b3kLvvdN8bqKp20aqFIyV02/QvnmCImtoERzj06PZsvrUNNh+
 FnsE7wq1JQKMnef6EW8nP92wFrjV4nI=
X-Proofpoint-ORIG-GUID: 5s76eyzaIDBWooU8Xr7e52fjPEk5Oxtb
X-Authority-Analysis: v=2.4 cv=Sa5i5fRu c=1 sm=1 tr=0 ts=6b117752 cx=c_pps
 a=+3WqYijBVYhDct2f5Fivkw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=m4Pdc9zuLdz4joCG-9QA:9 a=QEXdDO2ut3YA:10
 a=eYe2g0i6gJ5uXG_o6N4q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030056

On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
> Add the QUPv3 I2C controller nodes for IPQ5210 and enable I2C0 with
> the required pin configuration on RDP504.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> ---
>  .../arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi | 16 ++++++++
>  arch/arm64/boot/dts/qcom/ipq5210.dtsi              | 47 ++++++++++++++++++++++
>  2 files changed, 63 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
> index 87a7e625a2a4..7cbdcf58d946 100644
> --- a/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
> +++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi
> @@ -59,6 +59,13 @@ vreg_misc_0p925: regulator-usb-0p925 {
>  	};
>  };
>  
> +&i2c0 {
> +	pinctrl-0 = <&qup_i2c0_default>;
> +	pinctrl-names = "default";

This should be assigned in the SoC DTSI, as it's the only valid
configuration


> +
> +	status = "okay";
> +};
> +
>  &pcie0 {
>  	pinctrl-0 = <&pcie0_default_state>;
>  	pinctrl-names = "default";
> @@ -202,6 +209,15 @@ clock-pins {
>  		};
>  	};
>  
> +	qup_i2c0_default: qup-i2c0-default-state {
> +		qup-i2c0-pins {

Drop the inner subnode - put the properties directly below
qup_i2c0_default

> +			pins = "gpio20", "gpio21";
> +			function = "qup_se2";
> +			drive-strength = <6>;
> +			bias-pull-up;
> +		};
> +	};

And similarly the state should be moved there

[...]

> +			i2c0: i2c@1a88000 {
> +				compatible = "qcom,geni-i2c";
> +				reg = <0x0 0x01a88000 0x0 0x4000>;
> +				#address-cells = <1>;
> +				#size-cells = <0>;
> +				clocks = <&gcc GCC_QUPV3_WRAP_SE2_CLK>;
> +				clock-names = "se";
> +				clock-frequency = <400000>;

Let's defer setting this value to each board.


> +				interrupts = <GIC_SPI 140 IRQ_TYPE_LEVEL_HIGH>;
> +				operating-points-v2 = <&i2c_opp_table_32mhz>;
> +				status = "disabled";

Let's keep a \n before 'status' for uniformity

Konrad
