Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998076;
	b=yvul0If/zyVR5glElgALsUF8YqyuFIf1OOgaDsShLVmZdwcWOOpjh17cJQRqg4OSeKxm
	 3owsr8gQ2RymyxfI1WobBaN7vg2BivyP30k5GL4KoC/Axy9r1NTJah3EgxJNjj7ZKFzQd
	 LjUG0vgvygCCCkTVGpjWYpgVN4jnWNX3xtMzN6RjgVJeV6SOAWpebw9Gudhb35ZSR+KhC
	 Ay+4kHBCO+5k/x4L7lOw4gs3CiNa5b8xZLNk9MCU2YcxyPLGQ8Jp9b0ZoUIMnItrfFE8W
	 mSDS9W0iyNzCQGgHdQd+GMT7+PISelpTccIe/SehW4nqVp2zlzox/3DDozg4JVAe5bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998076;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KjWAgIrnpr/qJNy8zncQNDFf3gPFD0EeQfBUnabiGrE=;
	b=zn6bttbWs9VkAoh70dinB5F1dE6rVaQFeICx2CrcSH0GFw8hKAroe5yU0/+JJ5DDp00e
	 W7gDLHcYdaaEm6lCnenKLSgi1Yve8Gs/dVVCYBXU4DSpAZokFaUsqH+YXX5S8s8u654uL
	 V7o/lbtmORInfGI3Ig8TaLCdDIGOQ3ieq8ENRhDRdPcaLE2g30Gi6atHy/ErCRm1Oal2j
	 kmXabNAUU0u+HSzW4fEqOXemnploAWmLz8jfuOvK6vIFsjoUWfVeS/Tb6KEhenR9JUEI0
	 KepRgBwafSBVQj2MpToxsgUmgiiSoyqqC5mnK/de6ovGfMMwI+pIDK0cqV5xTj4Jy8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iwPzOWkG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="DpBaM/ZN";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50DF606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E50DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iwPzOWkG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DpBaM/ZN
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qDhG3115235
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:07:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KjWAgIrnpr/qJNy8zncQNDFf3gPFD0EeQfBUnabiGrE=; b=iwPzOWkGZ1/uRUCg
	FGJ/Dmu8DBkRx6JeoafrkTA1bIuMmlmBlkTRqZp/YmjRub0Zm83/1TY4JlYpYz6u
	Z19VJ+LqjV5ofTTlpqrTZSo5x8ovY6+EHmUrGqMLpTebXI1D0+7nxxiEvGAWj/D8
	EnrJyHa77RsEPClF4khpMYQJ/9Bp49DJdw6Tbs9zZgWCJ24cQg9GITZelLfp/Wz6
	pFr+RlQysVPxS+G0Ilp2i/Bbo5CNnB3PTC4YonyCWxv+1yLihOu9wkO2LDxSmi4B
	3fqO+3FYeeShAa5JbXCtIytL3poDkOBrtWNsrKtCH0eWZNGvTENx7zVJisFPcr+W
	BYPdbg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htk8tc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:07:53 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dc507006bso2739571cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998073; x=1797602873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KjWAgIrnpr/qJNy8zncQNDFf3gPFD0EeQfBUnabiGrE=;
        b=DpBaM/ZNIWrtWqQVbcnFviw8rxdN+pZAYQVDqU0tvTFZZb240AuZuWvVOQEFSjzfQP
         bmAF9aZPVSvppBd09fpwUbk+0RQYROkGvhaXjrhgNPHyOdNFSipcgWZpg/xWGP10umxy
         aAcJvwW3KozyQ22kkNxxHxBZc4teKvkLi3zvsav4yZMCsLLNbjvMtVk2mEpAyqLgEfd/
         WvGIqGJJv2hPd7GQmZqoGeaJnSBwMc13t6rwT458AmYPjSQUrPSxVprU56zNsOxzB64D
         cQdBKEAWuA+vGsDkBTF4PczcYZazgahRFwVYiP0Baulg4xuApzg5unkvA+5aJUbo6zr3
         9C1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998073; x=1797602873;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KjWAgIrnpr/qJNy8zncQNDFf3gPFD0EeQfBUnabiGrE=;
        b=cxDN6aHdktzbNynSe4bzcc7ZpZMGvwUL+bNWay8THkDItOyzRif9ZW+9DNSRO4qWV7
         wggGJkNsjO3vhUUyZTnurxprhXAhU46Z+ewLiCjGNo2r9WcAZ1wqfIruhz/YrqbHMicj
         BH7TPGZlAsJK/28SGPqzQvqZ8yPkjprQ/01jRxdPyH93GdCP/DVjQ2VfiFpGhLH+VxEA
         cfKCI9c36jX4OnMKmwOJskPI82WCbHFvrzzTrI8oziIF1kqj2xeAECbhOjmB0qk59RkY
         lbXFSQFnAsHsUn5WvQUltemxYN6UbGT/YwUeoGIfw+qp6I+n14hH5egZKY4RKqY1TW0B
         gL4Q==
X-Forwarded-Encrypted: i=1; AL+hErFimCwDSPGmAqGNUNWp1UAexQ+ayebVWw5X06ULc2xmvyWsCF9YScfiKj2keDhgpuNLgfl4UHl0f+2QyAc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9B7O1tNfwEKRVtXrql/QTLvMkyTds21ZdptAl3ITHPKGAsNLPo
	QjHGWbKImpK4BC3o+0TURP7TG1Bg0w0F6Fm4JftuvaMDOgQ4zYsNJ9TiZWX1WzPlerWa/7/EYQC
	fqh1OZWxgNvvU+K3w/aLJzu48Z23DrCQyCCuRUL0pkHk/x54x3xn/76aL7MG+uAQDad4=
X-Gm-Gg: AZFdTZe3zAuG5RhgSCPYX4vI+bMEl9OnDiW4cwCBUMg9pdX7XWJHVJJA7tX4C5MI8XY
	chQiWM1MlXIjDeDZnDpFNEjen/4GAEA2fmuTiAhZffmDKpDbCrXzjFXcit02rE4u79h8Om3eSWF
	hExLeGRZSYYyTMfKNA4IBcglAmwTTdInkiZrjqw42H+Pu2WHlfsd74PdrvReJttd2EsC3kB1JbO
	2FBL/fjGbEbbKA8MuY12C0rAdH+Qdn372KUfQ1Z0Gx4LyGXddLVNOHUtHyxjEdzYXfnbb/trrpZ
	g4BqKfIKUY/lSmKX/tx82UmZK5GntsButsBfELL0EEKpqCHSj9dPFL6USuYEt6czWGFLs2mWfQy
	RPoGa2RVyle9y8+Tc5omkGkOYMVWOk1qbysW4A7pdqmmXXNw7TtYw0yJ2gbjQlfnDFN5vOM0=
X-Received: by 2002:ac8:5316:0:b0:55c:395c:610 with SMTP id d75a77b69052e-55e990f592amr43983651cf.4.1796998073148;
        Fri, 11 Dec 2026 06:07:53 -0800 (PST)
X-Received: by 2002:ac8:5316:0:b0:55c:395c:610 with SMTP id d75a77b69052e-55e990f592amr43983201cf.4.1796998072523;
        Fri, 11 Dec 2026 06:07:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950148sm87333966b.29.2026.12.11.06.07.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:07:51 -0800 (PST)
Message-ID: <d7ed41fc-44d6-4cac-958d-5a6e2bf0ca0d@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:07:48 +0100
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
Subject: Re: [PATCH v2 10/10] arm64: dts: qcom: sm8250-lg-timelm: add QCA6390
 Bluetooth
To: Abdur Rofik <rofikcoga@gmail.com>, linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org, phone-devel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-input@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Torokhov <dmitry.torokhov@gmail.com>,
        Ivon Argel <ivonargel13@gmail.com>
References: <20261118120714.31505-1-rofikcoga@gmail.com>
 <20261118120714.31505-11-rofikcoga@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118120714.31505-11-rofikcoga@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX+/qWo2VAtgmR
 +VJkhBxJOxJjYiSShbfcaX/QehnIgnOdo2TiJs6ivdSCsmcWI7UvEoAeF1UuRJSt6j3sMD9j2jG
 +YqPzQxbRcHXZgxLov/DbGI5MtVcVZX37kokN7IKE0dbGe0ApVTTCuR9z91qFNc24nSbwRZtQAf
 pvPD+s67oI8gAUvKkjVeDMOOOaFCu2qBVR60WPpGXLlgHrSXJf1tIAbM8CqeQo53g20GKy1Q1QL
 Aw+53dLbyUxRLMr71On97kRxhWW8eAI8lQlp5sL2CEwGCFu3pcf2HOLLQHbuJtuyXJ3+IZWqPZ8
 hmYaGxarGzSZpIw5QdeGLWggBJW8EEcOxKHkfe/gRGcn1DHyXYWSV3eAxujQEA1UUSi47UKLgfB
 z6t/o6RHSqlJRj2skW24ezO7hqzvXGa6uzCAzkhcAW6mQy6/8lVgPEwiiSYhzUEl63WSU4kiWQt
 63m67VTmMEIoseKRW1Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX6vY2ibmk/MHt
 bjnjxfD2x7izjCZplPetaJSRjcdjJq6+fYBbY/WD9mM1LIRtVpBdNeNEuhWmBqTpouzQng4DgwC
 Nd0VNv6i6HTHPCN/6UpgxK/SDqGwmLI=
X-Proofpoint-ORIG-GUID: 1GJYA873YyU7eyBwQ_rW72jScnKgC8xX
X-Proofpoint-GUID: 1GJYA873YyU7eyBwQ_rW72jScnKgC8xX
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1c03b9 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=YoArrGrVizIdNv8bYUsA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

On 11/18/26 1:07 PM, Abdur Rofik wrote:
> Describe the QCA6390 power sequencer with properly voltaged supplies
> and enable Bluetooth HCI on GENI UART6.
> 
> Signed-off-by: Abdur Rofik <rofikcoga@gmail.com>
> ---
>  arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts | 92 +++++++++++++++++++
>  1 file changed, 92 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> index 12ca5ea921fff..3356099696a5e 100644
> --- a/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8250-lg-timelm.dts
> @@ -67,6 +67,67 @@ key-assistant {
>  		};
>  	};
>  
> +	qca6390-pmu {
> +		compatible = "qcom,qca6390-pmu";
> +
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&bt_en_state>, <&wlan_en_state>;

Please match the property order of the pmu in glymur-crd.dtsi

Konrad
