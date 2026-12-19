Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679757;
	b=4ptBaWGYg2EdYPoC57i8nW4mq2LmkMo+Apjx+1jq7oXODNXyD2Fm82FOI5x39CrzUvte
	 5bNXh7W2ApFcJGev50GBRz5bHjR1k1jtue5+89iqjxvqR9tPLLMyUxqDQNbGGIjEBzHdW
	 LXxf8G8n3x0vjiFZ/YosN47bwgmV7z9rxRp6SIkTjgOo9McrzS6bLVvaLWlNMvJBtrC+O
	 zSFWyWJne0zvolBQZZ0LZVl1e2dEpjKKRLQm+AjDfZYFAshFrO++ZPKQjV8y2hzyOSXdV
	 6hEH5xDRb+t9droy9teK/HAz7H1DgNhXYN6oZz8hUi28kX6+xtJPJUJ+E236O9WIuKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gLdRSbqCLXLZobaiiAXIoqdUhPrsvKnqcZnqvULmjmc=;
	b=nbKb1U8+UTcVvpcIiqgndrVVMGOJDue2zPhaIWnon5gVvzyhKnykkLoEfiw1PldoECKG
	 bBwpvyGYrppGURJS+MIhIQw4eArG8nQQraN2cWiiIBimt889TjRgtSJhhBl17dPgG7vDv
	 76Z0rOX4l5F8YVZJ7DoUENIQSU4qA5JfUGKPv+DbUOKBj2dwFtyull62KPgRDkM6o+Fzp
	 yp+1msPl/4Uc/4s3lq/L0xQiniAZh69xzopJwsbr0/97AgwF8DExGUi1dKjy3nuP2wzKP
	 jndW6iWxyVWH9mx4djYA2/ak8iLivVd7C3so9rDUX5qY8g4RZhJEAAVuwimqhi80t4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORqJrWsX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G21PAA7p;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6201D606A334
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6201D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORqJrWsX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G21PAA7p
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u0M23004462
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:29:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gLdRSbqCLXLZobaiiAXIoqdUhPrsvKnqcZnqvULmjmc=; b=ORqJrWsXXMDaMie0
	kSnPOWeVWuEL0k0e8vcEXDuaiXeYdgW+oR0nAZ3gycR9avy/SxOTKJhKtJTPWpYs
	KEGanJ9apD+pYoMFkDu1+WC6VIPUujB56AiM0Z1RSqM/1RyeXYaa78GOM7NTp+ZQ
	0UFlpZyWh86SEasaHqXW7XU/Dmc2Yk/IoOSA1+fGv22UCU2sjMWdTFiz/tTScGKt
	niEoj4UAG51KYu3o+p77uKBE80ECwbWSBP8eU9n2eJOOGQjhlB3xJss4rXIGKZd6
	BFHdULWkf1zsDRNmpaBD5GRZakagXJvH4lN0wc6JRR7cpkjsuv8HGmqDw4IUp5pC
	ZhGhSg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rk59-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:29:15 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b08c7a969so77968585a.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 03:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679754; x=1798284554; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gLdRSbqCLXLZobaiiAXIoqdUhPrsvKnqcZnqvULmjmc=;
        b=G21PAA7pU+b4PvsfVNyiQofcX4Hj/UJjiVBaPAqQ8KJnMtJ+VrtHE2M77dfOPCHQlR
         sXIZijEeKowUqi24bdIzqWG2A9Mlcb94lfJEH326rnUTg7MDnRdjE5IrpAigye6cZqNr
         GLO7pAbBz9gy8ZqAw7rfsi5ODrMltL1tpaNZXafPWxZxIuEpEUzXbTfm0wclA4xApFgT
         9pCM5P1n1b5m6lVM9uc5Xzf/UxQzfZdYlMLg1UYlN9TB3+rhAmiPH/MoefD34fE5VcRh
         kl/JJWPu6i1569WOIOodmDwlzVgFqOlfNs6viNTTZDBux3YT6yXMNcCZtNWPl7jzW0pM
         J+XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679754; x=1798284554;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gLdRSbqCLXLZobaiiAXIoqdUhPrsvKnqcZnqvULmjmc=;
        b=ZCiw8yCc6KMskHwHQr1exvfRiAi74bNlJ69tGL1VNi8V/da04XeG/eNMnZeLlVvTIw
         Oii6x5RJZ1dyRQJ971bDON1szkBgMrQD+/pql9Ji72ZaqGUoTbgjivIyPyiDv++i0JM4
         ZR/D+7SywXymIBbSq+ZoQSraqmaQAGEiZS9Nbe1dIcWRDqAMpP5k/6fgc/aZpUXBOG0e
         UczGPIxstIFNuGZ15758qp1qSAE6DYH7yJfbmOWmKnSxoWIvWo8pGT/yIA7gQzlWCNB2
         tvqd8BE+piHTofyyOLm3uho7xPTjNLTedfn2D4co6Jhz1x4BgTKFCdzmeJuArLx7cOJM
         Dpnw==
X-Forwarded-Encrypted: i=1; AL+hErEdlPypIGUys1wNKM8YqFsXU31HwOSX26pmfLq4gh2jNuHV0DZD+UL/XGhnQcaitmwxGNGIHA7r/EhyfTE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDCQoBN27ex0i4lMecQm5C49tvHr0CJJqVbkGfMV2WQSBf3HLt
	T9xE0AQ7+J2wHgmbhC4EkFFnmm/Mph78sYOuyEs3Wkb3x8olY+QBrsgIH8yn8oGs1ETdXbzC4Uk
	6esnLfEEUliUdONyfEXgKu7j8Ig24FDYwqgTp7OYEXvdcgji2m+zxv+d156kErMd/g8Y=
X-Gm-Gg: AZFdTZfDuooUvuy3Mib99ACwwu3MwBCCdLx2BvTOg1VdeApGMgO9iuSQdpNhgv3yyJD
	LpUfit47Rif/Ao8pIdqx1f9aIiK2An/riR4nlMyyTNEZMe5EYM550Zb1PVO/eibIgQAwVMluX1C
	qy4mr7ujRIPkzCf+XuKKO/PhxxGFQhB3yuNIOCQIs2eDDNrQMq9HimDvbc1snkVQ0+IRb+lO1YC
	yld1YYfgx82Om7vMKHiLwkqQ1hWENBva+XlaKbVw17SeEodmyKOsoZaIt+7YEYjDb3fdr+PV7Rm
	I20vjjHCb0MKWBBYqQ3fz5gYQoXl/5icgEH/m7nn6KCZQWJglQD1ENVTneThaW/h/D6iyFmGYau
	PQVT3B1v/TluirWK9hrJjV2AqZcfHUliuCxrymXuHNnNkzQElFGaUJKX/Wx9Zi3aHS/Gt2swwuq
	5Pr2Ki0w==
X-Received: by 2002:a05:620a:8c96:b0:94c:b836:6ba8 with SMTP id af79cd13be357-951da1e170amr245738285a.0.1797679754531;
        Sat, 19 Dec 2026 03:29:14 -0800 (PST)
X-Received: by 2002:a05:620a:8c96:b0:94c:b836:6ba8 with SMTP id af79cd13be357-951da1e170amr245735985a.0.1797679754139;
        Sat, 19 Dec 2026 03:29:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f618c5sm357453a12.9.2026.12.19.03.29.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:29:12 -0800 (PST)
Message-ID: <274f4eac-9d34-4694-b15a-2229bf58387d@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:29:09 +0100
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
Subject: Re: [PATCH v6 3/3] arm64: dts: qcom: talos-evk: enable ethernet node
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Yijie Yang
 <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>
References: <20261218-qcs615_eth-v6-0-540d2af629e1@oss.qualcomm.com>
 <20261218-qcs615_eth-v6-3-540d2af629e1@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-qcs615_eth-v6-3-540d2af629e1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX/ABfPVE2y9Er
 tLwG9+4W2tcF/6Bm5sTO0FWyhRpJfyzRUJDzY9olGmbsygDbbUMH3ehCHyQP1zAsyfLSsY4t+pC
 D1ZvNRRMcJlSyP3vAI5y3ogm5A3+hbc=
X-Proofpoint-GUID: -8sxXecueM9BJwsAwsJM6yAnu6_dLF4w
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX1VuDwI4usyEn
 po6BwCFPqdWh3lr/p27Y1eKJo0im6/Ta6++NVCOjuu1kRWSg2ZufNmJuaJzir2nZ5FB1PmMHyJq
 hExEFSYqH8G0jba+xV5OgX15W9sd564TQkPGP/RjIlnosV+xvzq8aern5htoLEZjzoy9FONXd+p
 X/DBvBDM9J0eHfrGVy6w0ohV1sqWS2Djukp+kib7iRNP24oaaKkCeSJUOf+zvrv5LHmsz6G96rc
 ahuWzS9CzRH4Z/phePfm4V1eOpp0n+qtz52Hd3JQN5E0uknoDeeT+jX/hJoZPum7xH/zxt3x2jn
 RVwTR3yrmdW0iqQE/VJwgIQwyRWnY4wrkryOdKfQZWN5pg4589dPcWakwcrq4BLo8ho+/uHVaa7
 Ur3GMCn9IyDgzUtPBUa03auQRyFuk4zQpQNk8pI73zcdJsD6q+xeHrsA4FZviapGX53lLBrWfRS
 emQwXtEA2TvBW5bHpJQ==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b266a8b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=bVJd_MHG0ZOnrdf6twAA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: -8sxXecueM9BJwsAwsJM6yAnu6_dLF4w
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/18/26 5:52 PM, Mohd Ayaan Anwar wrote:
> Enable the Ethernet node on the Talos EVK board.
> Configure the RGMII PHY, its reset GPIO, and its interrupt.
> 
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---
> Changes since v5:
>  - Move PHY related pinctrl states to the PHY node.
>  - Roughly sort Ethernet pinctrl states by GPIO#.
>  - Use "ethernet-phy-id0022.1620" for the KSZ9031 PHY on this board.
> ---
>  arch/arm64/boot/dts/qcom/talos-evk.dts | 45 ++++++++++++++++++++++++++++++++++
>  1 file changed, 45 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/talos-evk.dts b/arch/arm64/boot/dts/qcom/talos-evk.dts
> index 2ec3710a227a..c95ed55eab6b 100644
> --- a/arch/arm64/boot/dts/qcom/talos-evk.dts
> +++ b/arch/arm64/boot/dts/qcom/talos-evk.dts
> @@ -112,6 +112,35 @@ vreg_v5p0_out: regulator-v5p0-out {
>  	};
>  };
>  
> +&ethernet {
> +	pinctrl-0 = <&ethernet_default>;
> +	pinctrl-names = "default";

Hmm.. my views from patch 2 are challenged :) is there no eth PPS
on this board? Would muxing that pin be wrong in principle?

Konrad
