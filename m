Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206540;
	b=mEKK5H+DrdooXUqq9Ozu+kalmYJ2IGKosK9xpTh5QG9o+pQF+2lexRWel2EqkPXMBCQ1
	 dei4GeyLuehDLXWtHUmJgUD1Rnc9IUCfVvzeHkn9LQSEpsMrk5ArDqaZh0Gn1757yA+Cb
	 +ztSj6JZ7rqclSGCzD9yWEti299JRpi0/RLPGzLQqKKIIJdg+MlTQtJjz1s2XbA+IFhy1
	 o90S4lp92f1S9t69MLm++OQJ4UlJGFUlBDcBw/sX9de5GUGrz3B/u5eYsNagWPSYWU2li
	 QfCZ9LyYugBBg4jTWAl1XFcVZeA94q3n66awGQMH7on8JdMx/3sMgtGZSWC6X+y+qJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206540;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=A3oZIflinS1ZejYDWIX3QgMcnwrBRGn/rI3MAaaDZRk=;
	b=VEl+ReOv3L/0aogSHM7WpUVOfZ7sVOg4ztnoVKtZXIRj11Onpxr2GDgYmCNhOqoS3oPq
	 ZhRPlWvnyx9axpAO+7U/1+YapxB4AJEKZnJWOoUc72KHa5Fz/elVouELRqakFR+L+4Ylf
	 kXinzta4XDLfSyI+5W+y/HxnPzv2qiWebRXqLvLMCcAev6U0ufMP2Jq3cdyvKufbtNv56
	 px4hlaJFKYEIl5lsXhLAYP2u2Nl1O3qpth3GFuRqBnkgeZMQj8NV1YZ+Ye5Q08BqehWSa
	 FHJ8uc99kBCVEfDYQhucagKyBnFeo0L69BFEKaz/X68eObVchVHBi2zAlJVRiizxL1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o1j0Xo6a;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jFq2foDV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE26A606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE26A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o1j0Xo6a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jFq2foDV
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qCil1566405
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:15:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A3oZIflinS1ZejYDWIX3QgMcnwrBRGn/rI3MAaaDZRk=; b=o1j0Xo6ak2MafTMw
	gJPF/MpqZCwP83hAbMt/ODG8cbDOdZ4Woano8bUa8PPJlVKkloAOe2CrGZ5QMF6z
	2lW5nbCDGVuTk7dEARi9qPf0g1JSu5VxiTyQWe3tgOcpXppLFRPuFckLATGkYjAh
	X0Ug2ufxlNeQ7pKIdOaP/Fl4ikne0zTwAjKLSuZ26fHn3Lm+J3zvt/u/9aywUEaQ
	EieizCwDZrbul6Rja+fFxHTTCSkg4r2guBWIvodL6FsCmrlOHmtngwo2H1fyTMIH
	TCatijq0nB7jprcVEn047C9SPMWX5rNTNbtDV1a6gQl6uEbvXdLfJM0dGqSzqpET
	nYMJ9A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8b0jq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:15:38 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d32f54d21so246361161cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796206538; x=1796811338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=A3oZIflinS1ZejYDWIX3QgMcnwrBRGn/rI3MAaaDZRk=;
        b=jFq2foDVIxkC6WR+o9D1YbMPBTzK5+IkW4QhizKREhYRgHJMcoKo6tNbjtvVpBff4P
         5y/cRDuUQBdym+lO9rhZtgu1TOLdYAQUy2slb2ngLa42aAzDqlgFqhbODnbnkTXbtk6s
         2J2jIa6ahewqXAQIxnMG45f+Mxw0cDta61h/Plv81YgvNhF5hyxHBoTo0ebjnz4F6FwK
         mkMdYHh46boHqeQcdbg7UeaY7qNLtAbIZ8fl7hpfwLcGJP9yEja5BSTRB86p08qozwjZ
         Fsq7iICBd3b2R570P4KXGxk9lEf/zdE4+zWMF70siU0HBmNu6S1RHrVlmbvt5LpZZ+Ym
         5u1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206538; x=1796811338;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A3oZIflinS1ZejYDWIX3QgMcnwrBRGn/rI3MAaaDZRk=;
        b=pqFTHC3cKONBoka2kw2ogAcNbKvfvMSBCwsmuR5v2+TQyyaUpEWJ1QajyHD7l3tav9
         yyTpUKqjTdtYs7aHNi1LfyeAEiNBAkVqHinTEVU/z4u7Vxb80sMsybEBPISmSZ+c35la
         LWZ2aPLQDS8oVyOfzkUWpfm4ARU9fnSAqoc7qzDmDxFVsUSVV8q+GVCbyPxDe7UBN2y5
         5Jdy6lRDmjHxIcnzKX6CFngZapVt2pCUro4RuR974cX4DiBoSlfoBtSpcsGcDd9SLtFf
         W6a6MV1QOvzvHzOUPjejAB522oeyIxXTfv+Na62R9NaBHoFabGOQ5Oze/5NMJSDgosw3
         fRag==
X-Forwarded-Encrypted: i=1; AL+hErFLQlPcawSDDAjZllmMSZpmwuXTMpe+aREBvOkaMRizcXUX4cdFjaqTNOq75nAIt9EcooP7JlZUzZUJuEI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mqtdo6TuwXRLP25aJm+rfMUOqujbIXUxfcKD2LYdSvR8jV6YR
	3qMU6Rjj7tYd7xbM/NN7S/2DJy0k+aGJMsiIl3T3M4XybVCKQyOVKnqIlQ0Xo+iRGuwwhGWB6e/
	0lk146Xo+3fbiFjzeIbD51I/DC3Xtr/gjGtcGY0vmm5rUboUjWV9aLfzPNXGSXhACbNU=
X-Gm-Gg: AZFdTZfPsPHz/AaU5LJTe5iLh/Gsh4TFiMMA3I8SeHCrQKzc0iHaiadSJwidVzwnVu+
	TdI6XdktzKqCRYks4qO0ipGfQkFlKOvGXRdauX3kaCG1qbVPMZGTzJIBp/qzC2hW8LVZLzBLwYv
	mXlfSIfI6UZ0ixjFOjS/kSD5XHELV3F6qYcqIlC1q8RDQ/F/t3GaF+4471IJX0h6jg/SQmX2bTc
	uIBuLsCO9FKVgFfdp1Rcnm1Umy+3CO7Q2zsh1ibKcVJuvL7yZk+PScQG8mD6629Capi/Sll0uq5
	UcOYR4g/IZMMJ+tnK45LHipr+BKw9E+Q1YKdB4L2Olrf/FpBSN7Bf7Ntm45jRTU/Q5AN8nL1Fvk
	+f78Iqb1izCSDp1Vl3YN9iFwj51AtDewqD/GmI0FjDLZOEbHuy0yKnhglAGrBvf4VMUGtkqoDt0
	Ig/1Am+w287TD6EX63NbyHdoW0oJlBRA43ENEU
X-Received: by 2002:a05:622a:8847:b0:535:a5f9:7529 with SMTP id d75a77b69052e-55d76ae6faamr782898511cf.72.1796206537887;
        Wed, 02 Dec 2026 02:15:37 -0800 (PST)
X-Received: by 2002:a05:622a:8847:b0:535:a5f9:7529 with SMTP id d75a77b69052e-55d76ae6faamr782898221cf.72.1796206537411;
        Wed, 02 Dec 2026 02:15:37 -0800 (PST)
Received: from [10.111.164.109] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55dcdd1a2c6sm140677331cf.20.2026.12.02.02.15.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:15:36 -0800 (PST)
Message-ID: <e10a4bbe-21e8-45a8-80da-3c00a8740653@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 18:15:30 +0800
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
Subject: Re: [PATCH v3 2/3] arm64: dts: qcom: hamoa-iot-evk: Add camera 3.3V
 regulator and CAM1 pinctrl
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bryan O'Donoghue <bod@kernel.org>
References: <20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com>
 <20261201-hamoa_evk-v3-2-d3dba76b3267@oss.qualcomm.com>
 <c5fda292-b297-40a2-b601-565b18fd1cf1@oss.qualcomm.com>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <c5fda292-b297-40a2-b601-565b18fd1cf1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX5eP0Xy+i5iOR
 N+NiACM1WKw0Nye+VFkHBQTkWreqLo4VqSYB1NOoQt+N4xdUrsRmkTewBHxbReHstYoGbkyCKbD
 IZhzIZ84Bgm+L8NGB5VVsT9BTq7iIlw=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0fefca cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=W4EikEscqvq4y0f-YOkA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: D4bxxFrWEQZv-MhnJm5nGGT-KX-H6-Gs
X-Proofpoint-GUID: D4bxxFrWEQZv-MhnJm5nGGT-KX-H6-Gs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfXxvlXv7mvwrzC
 3tOhHpbRtoMrVABBxNQl5BM/Tl2BLJtlhHDCJTjck0HBliUm5+ZtqUbHrMD/jk738bUlKe/s4AJ
 eIC/KwYKj8eezL2pwoiqX450ASyQp7pqMO1Tkw4xPXqRo/S3w8wcD6ziwwHz1eZh3deIPgvfBtF
 UmDeBqUTytnQCknjrF3K+W/u8Z+BTFTMAyBOr0dNFbTUdz/xPNGCr3A6GVWo0tFMThoJsIf9hrg
 fiTVd2etVzfAWYXfnTSf0iHpv60LytENcGCgu3WBpAC1ymS2WXuSN58hMjk2CBtGKWN82TZu+HC
 7FbMAfQSiB7TiPP5f3R9jklOV8ul2AEwGP6ClCMhJmoGQwF9Al8JdMUB8dpR5D/dTJtZHkRasJ8
 hLL/cP9cymVhN2zSa46kMysCchWE9GY8UTcqraNonRQ+leCNV5N3Hg6NDV+Jknad/89vpbV3jc4
 Hv6RntnOw2g5Y4cNgeg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020040



On 12/2/2026 6:01 PM, Konrad Dybcio wrote:
> On 12/1/26 4:26 AM, Wenmeng Liu wrote:
>> The Hamoa IoT EVK provides a 3.3V supply for the CAM1 connector, switched
>> by TLMM GPIO19. Describe it as a fixed regulator together with its enable
>> pin state, and add the CAM1 MCLK and reset pin states, so that camera
>> module overlays can reference them.
>>
>> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>> ---
> 
> [...]
> 
>> @@ -1249,6 +1264,29 @@ right_tweeter: speaker@0,1 {
>>   };
>>   
>>   &tlmm {
>> +	cam1_default: cam1-default-state {
>> +		mclk-pins {
>> +			pins = "gpio97";
>> +			function = "cam_mclk";
>> +			drive-strength = <16>;
>> +			bias-disable;
>> +		};
> 
> This definition belongs in the SoC DTSI, vide
> 
> fd3850cde71f ("arm64: dts: qcom: talos: Add camera MCLK pinctrl")
> 
> And please keep the entries sorted by the pin idx
> 
> Konrad

Yes, I did it that way in the previous version. In this version, I 
changed it to follow the convention used by the dependent series. 
Anyway, I'll update it in the next version.

Thanks,
Wenmeng
