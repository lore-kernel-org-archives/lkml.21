Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736131;
	b=Eg+iLEqSpP5NdOWSpfda4XIFLtIEZDdVUcZuLYZRNWa9BPAFWdMAqctxx13i5gTV2Vhr
	 yPH+MVq4yGclbX7DI9kigZt/BtHDmPqUq1R8uo1jGcPs/7Yqlz8aajpfIffi+CrxtOfPZ
	 0muU2vHdHWgw15bGOltZgH8+hHu3NdlkvS1lRH6+rGqVDKtx1FVwQx8g6ly6W6cu2yBtx
	 NfpFUcUVxuyhfVo4OpAklmSpoUga1Nlj4kJTq85M0SRKuImze0E9nMNudp2+yeIqjM2O8
	 /3ELdwLOpCvxDIaS4PXX+Ta3tVX0J+gAjdXf8fEAMAKUY4f/uQfuSY7H/YGF0rHqdVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736131;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SXcwEbwxRGK1cmz5g0DiLzNISCC8DUc1j4MZchpUDv8=;
	b=g0yY3DwrLzXpJB2jBrxwH/R4X1ZgOQzTou0J1yvjtA3OSzAIU7vudA+FJJxl3arj1IQB
	 U+OUzWt9vookzv2JVFCbbteSO6OwV+ISicSXKnSpKnFEzAXPkO9ggnrm/mqhM9pg684W4
	 o52E74YzSAfd5SIwB+np3fjn4GRXnm6e0chinxYHQfIE02A5OlHk25h/SCTwr88SgQZdq
	 g43kCnBoxSgvOA2Zaa4rk0oZaiHU3m7UXgYyBtgz8cmmKO9RFqA3OMN7XkPcq+y/4UnrQ
	 o+xIDQxP3QiKbC4yP+RIBKgb3N7OoMOS9h9YWHtyP0wbSvL6M0pl2sKU0DBK/9ngS3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VYaljjXh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RqVZI3Cr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3183A606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3183A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VYaljjXh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RqVZI3Cr
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DB27C884051
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 13:22:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SXcwEbwxRGK1cmz5g0DiLzNISCC8DUc1j4MZchpUDv8=; b=VYaljjXhbbEgT/tn
	pmYS3rRVp+qeOFMuoGR52+4ZmAgzpuxvriDHrQfPmhBymcCzkB7QwBg45taZgpFR
	Ls5gmG5oHI3qIKhwvmfPEMy2q1SABjkvZJAzeEmlYhvwvSUbo1zeH2e4qjuZDqpG
	3xB/fpW3s0Jxr0MYDm9irynD1lMXUcHmA4Z0efxAlAjf68QbhkBPFZ1PFk3uXZg7
	lCYZFTwOQ9uQNa9UUhwuKkCFKOja3eIoeu3Nq85GBlgLZOI8n3jUy15gqsMYC6jQ
	eKRZK6LVWFPU0E3kikI53Ll+K0HTWeHXGNRRdeXNERsv58UTK2MGEYNMBgUjNcYC
	aUaN4A==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7yh1e1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:22:10 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9210357af78so12892866d6.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:22:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796736129; x=1797340929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SXcwEbwxRGK1cmz5g0DiLzNISCC8DUc1j4MZchpUDv8=;
        b=RqVZI3Crep42ALmFqQmUcWHlzpqKi9uaxJfOrj2c9tNYVQ0wcDHfNf9UGOLVB6twFA
         miy7d/r1xWJ1Scgk9wWWMNl4CI/m7+ykolEn6jGVH/CtFrfLkFuGAgXkhdJ+gnHxrzW2
         pbaJ49OMgzkNeI5gHGmuR8zfl/QRAto2nle76cdGGXQjKMpSSdmBmhpkDFk/UWAByF0L
         nJ0XK7n4zDNkwtRJDWZMu5oeMhbqY5uXKF0uWLabqsyRCBKrDaIzC1D9ga5wEDIZFuLh
         yFTk79Lii7yWZR9WIaRApQYiOYfmqOYFdHPKItPJ0VTxu+3k+FMQ3piFIm32t2NEvAhd
         tHcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736129; x=1797340929;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SXcwEbwxRGK1cmz5g0DiLzNISCC8DUc1j4MZchpUDv8=;
        b=PKQrIEnLNXkIQDq1rMcrGvDLgUDgh0kvPlU/6NI6fxrEcZtqUVeL1AJzYcfjEK7Lmk
         QZv/p+KTYEQFBhz2W18+rT37P0BGrFYeeYSfopncYUZd227gTc4FjsmQwMmz2WMUAtfg
         BvkOwV9NrBGvBCaxjD3l0pBDwUwbM9czVckhecxpkIsDEjC02KA1Er8Kg2PixSLH938F
         lLLTHllvW45rw2BGkTTvKYXtxs6L4mQKC6cW7PGW8B7o9FqlCynBuxE4shNScu5P8hcq
         /Vc32rhKbkgknX++ivuDCL9SgehbIp/FhCJi+uCAkKcUSE8AM0rasDt7mSv5LicsgqbC
         6pAQ==
X-Forwarded-Encrypted: i=1; AL+hErGVZg1/CveXKcOI7tExNw/Pdmwru745rmV9kUwz37g3ZEP+3F9QU0MOhqak+jPxbBVs167cojWyFY8H2lc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXsyV3dbvaX9a0mhiW5qyZowykGPXSBSmChjk7Vld/QlMbAdzA
	0zAVkNWUpcgE8pDgL5KVsqpYRNojScrNlxWayeRb1lWgLpaYpLe4KCjlJp/nfMxOh4LuIxBooBu
	IYZ2FBx8BP54+g1npXiDO0cz3VCOK77SZDbezS+zuzPIBmROpr0qGFGOR6nvzcT8BHQM=
X-Gm-Gg: AZFdTZfK9OboNNVkzbFqfG1yBwOvkQ3hdeVVgH1n0j5u/ZtBbxOecaPGpPXUMBScOVh
	zt48va4oyMrCliKRve5Pw7zo/XeVzl4dTvXJZeX6AHoQRBp4UqGkfimdkxPEndVYmO0vUUTMCvx
	phuAi4CV4yIyQgJr9iQNSpd9ykDCnx3pgDDBL8c47Bam+vHX3vyDzD/0kNzpYeSYL/j2sUM6Y06
	4tow5TdA0u8dQPyInKPDWvofXh9k75gD2mrwRrYWEyX1BPk8jY3VAeFETXrmY2ftXVRYT7WpViI
	BCBcm1ZM4kvhJ3Dx9nb7hcDMtmR3MTH/BvdkuhhZcrdnM2lSPHFifI61jpeKUt9VTIZ1Ii34WUr
	lTbUiolgT7r+nqZXAZ2sNOFotlK1sWyvucbKllYYf4qkcp12Fbbm7Z6INlcuZB12OXRL4cpc/Ga
	3GUQx8pMFucD8gJUUIbxkbLge7ULXy3Cqw+fg=
X-Received: by 2002:a05:6214:f24:b0:921:ded6:d1f5 with SMTP id 6a1803df08f44-923b4880e95mr36446506d6.12.1796736129183;
        Tue, 08 Dec 2026 05:22:09 -0800 (PST)
X-Received: by 2002:a05:6214:f24:b0:921:ded6:d1f5 with SMTP id 6a1803df08f44-923b4880e95mr36445996d6.12.1796736128578;
        Tue, 08 Dec 2026 05:22:08 -0800 (PST)
Received: from [10.111.160.67] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e28c5sm113315706d6.1.2026.12.08.05.22.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:22:08 -0800 (PST)
Message-ID: <b4876847-1db0-4677-90ad-8392c3778f16@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 21:22:02 +0800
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
Subject: Re: [PATCH v4 05/10] arm64: dts: qcom: hamoa-iot-evk: Add camera 3.3V
 regulator and CAM1 pinctrl
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-5-dd77cb623734@oss.qualcomm.com>
 <525936a3-60c2-4dc0-acfb-3edfc7820eff@oss.qualcomm.com>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <525936a3-60c2-4dc0-acfb-3edfc7820eff@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX9OqeP+xa6VAF
 K6hWF6EaMYhpfys8vprFm0tf1kjw1w1sKMnGiL6hF45giAb/T1Gf5QJDluwQHOXIzim7Wm7e4n9
 aWAdGQjqlfkDkQzvmoBKf2sxmSuROEfPmSypMDiHlGw/no4VU97WeBX17Lay/z4gqe+yTxO2Ouf
 gOLscZWZuvLM59lANAmGtH/HTFJ2dxe4tvnQm/bh4XbCUTdMVn6GkTvb59roIznBp0PJUQOR079
 aMuLkKlwGatjjdChJayZ/MpbI2zpq9roPLL2n0ckDGtYGOlektj3fTUq6MzxQ4n0jFCgYC2OR2G
 MVs+6PeekEtpndgs4KoZSPPM1soxAXipzejttykkute4EM+1ioxVs+4aGLkD00z8eVPg9+DCd08
 o0rv9FJtprR6Sc9be303wbRQKfila2SStm/3H8zP3T/qkJgYs2oNkwjMAO4WLOw0SYVDry1cFY/
 vS+Llk7GAi+Qj08uGHA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NiBTYWx0ZWRfX2XuGLOoKBJSy
 JVsMqB+Uk060+K1ooImw69JeVoW+wUU1Xvnq/1Mf08yCalqo+PrxZpvEa8p06PDf08N784qrHYj
 MCI2n84Zz4nSf62zf1aA4rSeIFRVUDY=
X-Proofpoint-GUID: uEqnX1l6nv0bdKUZQRcMGy5oeEni4pbw
X-Proofpoint-ORIG-GUID: uEqnX1l6nv0bdKUZQRcMGy5oeEni4pbw
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b180482 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=5s9V_fkmAsUg-sF0SRkA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080046



On 12/8/2026 7:42 PM, Nihal Kumar Gupta wrote:
> 
> 
> On 08-12-2026 15:53, Wenmeng Liu wrote:
>> The Hamoa IoT EVK provides a 3.3V supply for the CAM1 connector, switched
>> by TLMM GPIO19. Describe it as a fixed regulator together with its enable
>> pin state, and add the CAM1 reset pin state, so that camera module
>> overlays can reference them.
>>
>> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>> ---
>>   arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts | 29 +++++++++++++++++++++++++++++
>>   1 file changed, 29 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
>> index 561d16b64213e180a375b1f73a7590a827f60909..86f1f86d633b5d9aba1e0638694c0fd8a88ae50d 100644
>> --- a/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
>> +++ b/arch/arm64/boot/dts/qcom/hamoa-iot-evk.dts
>> @@ -221,6 +221,21 @@ pmic_glink_ss2_con_sbu_in: endpoint {
>>   		};
>>   	};
>>   
>> +	vreg_cam1_3p3: regulator-cam1-3p3 {
>> +		compatible = "regulator-fixed";
>> +
>> +		regulator-name = "VREG_CAM1_3P3";
>> +		regulator-min-microvolt = <3300000>;
>> +		regulator-max-microvolt = <3300000>;
>> +		startup-delay-us = <1000>;
>> +
>> +		gpio = <&tlmm 19 GPIO_ACTIVE_HIGH>;
>> +		enable-active-high;
>> +
>> +		pinctrl-0 = <&cam1_reg_en>;
>> +		pinctrl-names = "default";
>> +	};
>> +
>>   	vreg_nvme: regulator-nvme {
>>   		compatible = "regulator-fixed";
>>   
>> @@ -1251,6 +1266,20 @@ right_tweeter: speaker@0,1 {
>>   };
>>   
>>   &tlmm {
>> +	cam_reset1_default: cam-reset1-default-state {
>> +		pins = "gpio110";
>> +		function = "gpio";
>> +		drive-strength = <2>;
>> +		bias-disable;
>> +	};
>> +
>> +	cam1_reg_en: cam1-reg-en-state {
>> +		pins = "gpio19";
>> +		function = "gpio";
>> +		drive-strength = <2>;
>> +		bias-disable;
>> +	};
>> +
> 
> Can we keep the entries sorted by the pin idx?
> 
> Rest looks good.

Agreed, will do.

Thanks,
Wenmeng
>>   	ec_int_n_default: ec-int-n-state {
>>   		pins = "gpio66";
>>   		function = "gpio";
>>
> 
> 

