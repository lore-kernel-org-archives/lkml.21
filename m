Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250336;
	b=1YFMRZyHjujc3pgsOJyUQ7c3hPaNmaVR1G1pxIYdkkDUsADtbL1Ahp2SAj88OHrqOnbU
	 UeQGN54cx80INwvWiW06liwvKQfhMGEy2ReewtZQ10SFKS35g57Gd7u9c3H9p0EySYHG2
	 pY941zDp0v/ZLCxwJ7uFPFWE8L742c9ILxWDDUQnQyK5RzcYJ3CMUqVmsWCUiKxwjEoEu
	 xqgGfS3fxNpXDB8qrnUhCoMP24Nr1RvglNPkkgLEbxYm/GOXPmIdij8l4qPGbseGXt5YG
	 hqa0m0bTswihvKUE9KAGDeqFc704ogohwcsndwqP5+mSTDvWh9WUM3hm5uR7fPVMgoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4rmLZUOhUeTCfZEMLcZT1Fl2Yx1/BftCB+kzlN19vA0=;
	b=Zp5EmyqTzBLFzZg9xAPAbQ2mwoSwqZ8Iq3KWZGAGUCbAJWLnENsx37hQWDOrSPw07nQ9
	 3E7B39zuPv7NCShHmq9eRE0jyWxPvHT+Q4Qmulg0FwQ5PaslYReSsn8O3B5aQNG/RlNZb
	 ls7esrxD+kD4VQRTTFdb8iYyN2ygZWig4DqfrwSvpsvBCgwn5G6z0yQnTvSr4c10p1GIv
	 8+ie5OvvRDlH/gWV43eFTRE5125UVb+Ht72SuDcCcR6maGC6A1aOR7P3lNk0ZnmFm3kjF
	 A+M6CN1eiOOd7ofM6FRMCQFv1HoniVrG1mroVc2I2hz3PQrclBM8gEHQ7fpxrxWZbCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VE4Ahl6J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FgKyal+H;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD9E606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AD9E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VE4Ahl6J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FgKyal+H
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHCw6038997
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:12:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4rmLZUOhUeTCfZEMLcZT1Fl2Yx1/BftCB+kzlN19vA0=; b=VE4Ahl6JnJv04nxa
	NVac3mNlU1kxtwpSVmKzGuBCpsJRsOGKnEpF54pmssLjY41R5bdCqMKxIA9fPxMj
	6eSqn+h0c0qR0QhvnjXq2iexpzqoDg3K8FL1CYwe7qHo3AA5gzhOwBDQMR3pyg3c
	rGmJVD8BA18tTmxbt8F8GjkKDqpa41UgPGjGTTtCvFEjNwug8bfLh4Uz7hLoyjyj
	wkB2zMxlnN9evCDcZjVJjc6HTSvV6vaXnyWVAQs/gxHZUZiTiOlCS3v0lue6eAYI
	TX+nAXp+YBB8L7eXOGhJ1dsGwKkKD7JzFsvdKdA3yqdsj/arX1a0qOygggLo+AJv
	m+AP5w==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2gr9a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:12:15 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e18abec80so32687241.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797250334; x=1797855134; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4rmLZUOhUeTCfZEMLcZT1Fl2Yx1/BftCB+kzlN19vA0=;
        b=FgKyal+HJAmeSnQfACil8+mDrkcPUpcfZ8NzIGRS8wMm9ZUd9ZPJX19kSdBgrrIiD0
         jbq+YQ9NCMvxSfdcMOHLnrp/R+kq/V0wC0JwgxeCCCBFyMc7JSSW2vtjRLpvTNUpzUsE
         u1U87wbOgttkStsHV10fbiNigjJ8ZdQDV27uOHPTMft+iKnE6aU14KnKdyPm7Ay4o0Xy
         icfqiZJhAgZCJ025f/W+E8mRhhAZ7wO7cmyCx8BxoTx+Zu5D8qMU1ZiHWZnmSeo3YSlD
         L9O7jvA0ftiYpAqKruIq/L6Bs/Ar7S+jI1UVe8mcTcYt61aBbsNUP4BfpYsrVXc+cv8j
         UMng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797250334; x=1797855134;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4rmLZUOhUeTCfZEMLcZT1Fl2Yx1/BftCB+kzlN19vA0=;
        b=0oO0qCIkX6Nz00kLgptpVdHT97BveJfcGakRQh45ge4R2BmXiAyfn2p7hOR37yWbym
         lEmCR88e5l/jbQwUNfPuhDzfIurrtdekinpMMEADBXIVmv9l4ODrvFnni6eds5ECT3Yc
         MkucxkzKdMP7xVMD3VirDH03AUk+1TGyw3ETmcqll6lR5hvULOc3MMHORgAfF+ibolkD
         17MKjvkY9bDGqQ/d5fwbQbH0sZX9r09oD2RFSmgMFE0NYhhcczmhDIMo8G78qZLRPe4+
         35iWFzDCpvo5X5gB9fBOgPwM/QezIYPD8Y//2zzsEpKN/0k/svRZUQDJ+a1gETiSIddS
         4aNw==
X-Forwarded-Encrypted: i=1; AL+hErGdWdKZmK3Xro6wg57NYPWxcn3QjIMjTifKPjqOUm4t8USrQ5++ARRxAKnqDioQiquDV0W8XLh+xWGeio4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEoqJqyolZSkFyA1iXNe1dXgN2nXukqd257RBN7Cr5SwEJlXGXN
	h097UYJ9qO+IV/ANsAS9LZuQJp/ONe3GOzGzUs/5by13qqNCBnErbnodT8iG7CXANdITtOG9yds
	UExTdWBKXf2RToNtdiW/nLeKBh1EZ6P2+Cw7j8dJdM+ktfHamL4A35PqvhUf8Kp52/PU=
X-Gm-Gg: AZFdTZfEqbC1G+tU79I8XYBrNZo8PfbCgacZ3wW1QQWoWh4oFYaRSAvjpl8dBDP94vM
	9fldRqFFw8bZO/y9XTUo1kUOYglCIqDPlgQJ/BkJHgSM8DoszqGBu3qx/a0R8dxXl130UDEPfLE
	oN/0nK1aQh18RwIoUJaAlKL5anpX0bztoKI2yVhQ7+LONnApPXPAoGJAcYg9OiFHeE17wG3Ckj2
	yegOJFkS6QdSR9o2FpdiXuZDVrvqFgEswyEqzFzpE3OXzHYYtuqfcB9WsXr2FnnLEmdhPzNrjo7
	HqioqqxDjRD1pDJ+65FKee2ferOKu2+gu0UDkuBbkduPTUWJtiwadc1y2l4pI8BllqR4uwMRd90
	rCVUxUTx4medi3k5nO6zeVgySpi4m46ZxQV39FD/tA3oYAWlpmf2bVW9R0BO+FuI5tEHgHJg=
X-Received: by 2002:a05:6122:1061:b0:5f0:4e68:ece2 with SMTP id 71dfb90a1353d-5f06c798433mr4740745e0c.3.1797250334000;
        Mon, 14 Dec 2026 04:12:14 -0800 (PST)
X-Received: by 2002:a05:6122:1061:b0:5f0:4e68:ece2 with SMTP id 71dfb90a1353d-5f06c798433mr4740731e0c.3.1797250333601;
        Mon, 14 Dec 2026 04:12:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788ed2sm169053866b.29.2026.12.14.04.12.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 04:12:12 -0800 (PST)
Message-ID: <7b87eb2c-8ccd-4d92-b3fe-7c3cb4f6387e@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:12:10 +0100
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
Subject: Re: [PATCH v9 06/11] arm64: dts: qcom: ipq5210: Add ICE support to
 SDHCI
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com>
 <20261112-08-dts-v9-6-c34de4f78fbb@oss.qualcomm.com>
 <cd7ac742-3493-401d-848a-774a6dabd916@oss.qualcomm.com>
 <axZgB0dpQwCL7/vr@hu-varada-blr.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <axZgB0dpQwCL7/vr@hu-varada-blr.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fdd1f cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=amYJzGc4ktcQE1FsjAgA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: QZfCYplVFrKRvkPhspKQpCgKiP1ne0Gu
X-Proofpoint-GUID: QZfCYplVFrKRvkPhspKQpCgKiP1ne0Gu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0OCBTYWx0ZWRfXzcfIDuc5dfMD
 Mz21HACu9AOlfth5Jukh9pjmpraH7IiKI1lod1bZ7tGl7ONEtZlU/7LoSav7ue37SiSWpIsqteB
 M9Kwfna2+Z6uv3k5dplFDQHNmcVNZgo7lUR6AcpEfZKg+uex5VL8F+23DgyBBoXI7pkyYluxaA2
 8cw3T0UVtCxpwHp9ubRfOVU2rurKZlY9GdnrjV9biIBE96CbyHGU1KK8DBKOxpxNoak9c5SJdor
 wpiiD9TXr/tjlbKdoYydpmigKZ0c0toVWK5Ds2goODscX7cU76lLN1lBL1RQTog14L0n0vTzCA7
 B8eUTosmr9id7Jm0C47IVeO9YJ2JEZUTr2FSPW8hk1xwFzfZjY/xLGMegXaZR4I5XiKmtyKz22x
 Yortrl3P3UzO0wLNyg1PmxjUUGj4nrEK5U5Wz0DLzAw9kjR8U6vV9Y34GHisdycyBeTGGL29ttD
 P3rrD3ScUxIDRXKih7Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0OCBTYWx0ZWRfXx5JLmv94F4Vy
 StPNwgjXbn4UEaKK6khU/iiiE8LVVxoDDFHswLPNIlHQuGyUbUfi/DLb3KpFb+4he/7h7Hwj50O
 2AgxJBUrjCiCQKLJgwByN+7fQosiMoM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140048

On 12/7/26 8:28 AM, Varadarajan Narayanan wrote:
> On Thu, Dec 03, 2026 at 03:01:57PM +0100, Konrad Dybcio wrote:
>> On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
>>> Describe the SDHCI ICE register region and clock, and enable CQE support
>>> for the IPQ5210 SDHCI controller.
>>>
>>> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
>>> ---
>>>  arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts |  4 ++++
>>>  arch/arm64/boot/dts/qcom/ipq5210.dtsi       | 26 ++++++++++++++++++++++++++
>>>  2 files changed, 30 insertions(+)
>>>
>>> diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts b/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
>>> index 43cdb981a4ba..aa8b37d837ec 100644
>>> --- a/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
>>> +++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
>>> @@ -22,3 +22,7 @@ &sdhc {
>>>
>>>  	status = "okay";
>>>  };
>>> +
>>> +&sdhc_ice {
>>> +	status = "okay";
>>> +};
>>> diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
>>> index f3d688fded80..267255d2980a 100644
>>> --- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
>>> +++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
>>> @@ -164,6 +164,14 @@ opp-1416000000 {
>>>  		};
>>>  	};
>>>
>>> +	sdhc_opp_table_300mhz: opp-table-300mhz {
>>
>> Please put the opp table node inside the ice node, as a child, so
> 
> dtbs_check fails if we do that with the following error:-
> 
> arch/arm64/boot/dts/qcom/ipq5210-rdp504.dtb: crypto@7808000 (qcom,ipq5210-inline-crypto-engine): 'opp-table-300mhz' does not match any of the regexes: '^pinctrl-[0-9]+$'

Name it exactly 'opp-table' - see

1eb6c478f1ed ("dt-bindings: crypto: ice: add operating-points-v2 property for QCOM ICE")

Konrad
