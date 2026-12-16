Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421969;
	b=wlITDjmLxxNhfwjXADmblyupYz822Uh82+KOx6AIlT99Weh2u00WrUOnLkfrs246/mAU
	 GTToaSSZEG1CEdB6UNcUr7hamF1x7RsX9jMzti0w9jbi4T4LRztRxjUqA91cBqVwe2R9F
	 p+GWcWHq0z/7aVqWvaX5+ikYrSebQmBIQ4thPH1qGEs9UZ2kG0+eXp0y/pa6aUJIkdpEN
	 +v3J5fuIfoU23VVOSUbIP+Fg2kFjtpDTX2O9vMZA7C1GNzukl53DVNMBGQtIb1Q6jLJsR
	 GEA+wwpyvz1vnvWAghTXXpeT7PlYNtmNZ0xvbGD0+FHGvxZCu+w7FrMIetT3C85ZJoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421969;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iaKYoBOC+onYjjRnz7Rrx9I1ElDWaUiZTcISb5L6dDU=;
	b=ECmi2DuKssy37IYnvxMXdzwKHGTOkxJruatXfrTbTEYaY8Int11ZF210SGrySoCPugaf
	 XXMmGjQXpCOrokEpK8eu/iB8UHNZwhMi3K0L1/bZZNzXqZEnLsB2oCpZwqEqnFwDV3e9k
	 QZxjYrIFOik8Z2X6z9UNS+3UG9GpprjxcaQJ7N6b0ZEcZf78SCdL3iGyYV+OKgQAyuSKT
	 77OK0P9HJMqNc8LAcC/UBseLEz2cJj0rJOzVDvD4OVhwD6Xluahc7IZ+66rJC4SQqDjqr
	 aUqE7CYLvDORKoWKu2u0nznlKTSO2RahqdlJqYExvaR0wcKRi3PfEXlb0UiKWp+Supg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I+TKAmKF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7I36opH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C8F606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46C8F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I+TKAmKF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g7I36opH
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbGUB258820
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:52:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iaKYoBOC+onYjjRnz7Rrx9I1ElDWaUiZTcISb5L6dDU=; b=I+TKAmKFyGBLSqz+
	PCeZ2Hyk/ovYVyCXo3G9+5F3ngcgeJMoFcUvzZP+3IzSX3XnMNnjhesmEB7Yv+nA
	quXY6K3buWJ9ex+/xZOyCjFa53FwFOF+jco8wqHv2YW8jS/Mg61CTQzj+aoIhCB1
	V6UKmj/45hfa05aXcN+pWvzkyjVnLxgvuHk43/on8xc9oUzS4g57ViSeT7gIizc5
	A/kGHuIIQAPIj82Ym46ozTOyNsHlTxs17GA9WSbvLNgTui0y57dXu5badKlEnxbB
	R+3AVF0qHqgJUuHQrnUVR7UsN195FlgA3V4+QF33tUK07s/iyamBSZILcRPSd49A
	N5cDyA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gjr5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:52:48 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ea8072fc6so1393731cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797421967; x=1798026767; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iaKYoBOC+onYjjRnz7Rrx9I1ElDWaUiZTcISb5L6dDU=;
        b=g7I36opHX/d1GQZLvW/Danjs0dC0wnlyKcGsDaEg6UuIbSYCfzzIKczohrzIyvueO5
         BYJ+f8SCnVnlJGD9I2u6nuxuuYbXQ8ueg5zhbn2hp7/s3Ut94XDC+488Jz4QMCmkSiNH
         gXQYaatPyB80IfAU3bk0AcVvjaXk1WB+1V9OlxnqobfVD4eXGoCYsdAjUq7H0oVDdbX8
         Q7FYuPs082Yx5x3OOFvAtAUqNuIbC1q52EFabzbstPIzo+a3e5GdwZhdPT3y1mhKSR3o
         xRcE/QEjEZ8hTD2Wh2XUSxoKoryyGPxiA+QEFlSSCQJeLheyIAhlmVbAiZu3DrFNAblb
         /PTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421967; x=1798026767;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iaKYoBOC+onYjjRnz7Rrx9I1ElDWaUiZTcISb5L6dDU=;
        b=qLTcrNramSm4zS5EsD/C44I7+ar7eBaQj8JBDFl0odmWAOUqKkvWeBt3vv+1IKX00v
         VN/Mra0erowY19PFMJbjHBhk54ay1fTSpc0pk72vK5L46RDNgMNgm89wu9PE0ELv8TO2
         W45MDyHe1y5aYqEbedmXSiO6vBHh9L6zfu3N8SGzufrxVn7Ilb456JIwCvx5OCj2axK4
         wU40Qon+GbLI5HBe5kW6lLkeCRTrKQ+o2+LHhEtEyqbQJA69x1318SU1ISxydIgodlmJ
         F4GyKsQUpIaZql6gL4lX4X5kc3xnPWiIuf9miOGZXgZ66u9/p4ldYycvq/2fFP/VMt84
         8koQ==
X-Forwarded-Encrypted: i=1; AL+hErHuQU0InEIS0nxc1wv7RvbRbBtekMuudodxMO64rFHbADEm/iQJ3kpPTIwezyUsoKo23LtsSTklVsc6sn4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNk6SIzdVsbY9ezXkSmofuj8j4+0mdWv8ljgiC0ueuU6yW4Qv0
	Gey7vJeaDk7PSZsoTlt7QHhHWSvkW/eLS6qcToCboBGeFvA9RhLOquIX2aD6U2WAzSeaexOqIf3
	dMHN9j0rc2E6lrZF3d1QJ8V5Oe8U212Sbg9eEfondadQVS/8I5jvXUT8yrhJyR1lW0xw=
X-Gm-Gg: AZFdTZeA4ncoE1dz5lBKHeBz+cEUYhfIhB+SpbEesg7rVj0zw6NdrYVlMDebYKaFxLo
	eNA9CkhirSFNVa4X6kYzMt0z82Pz2TO9GwsDihD+7M840Yzf0KYnNj1JtKS8oJLb5TjGT/oay+F
	ghtuLJZtRCFop562wH4NNFaapw3OMqzNoO5xMQZYSuHQjxdfi8eE1hpkH2OZQU0d7g4r3PXYM08
	vhSAerxxye3MrVc3dfw5IpQjsTeOLEi83npW5uqZxs0+sY1KPxNxhYAps5YSutHVWIT+sGpxo96
	/08CPU+2Mw+PgbUV8Z1Wd9pyA1qy2CJZJi+Uo4SJPgl0yxVx6LIJBO12+dn2FLLnojoQ49BshQS
	9tq9rngs6D6yg6vstWvrCNyKiWbhgXTBj5Gu3WqGxKygYXaNRSHSZB/l8ip3BRkGFwMuFayybxb
	RBgB61YQ==
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr56651991cf.2.1797421967386;
        Wed, 16 Dec 2026 03:52:47 -0800 (PST)
X-Received: by 2002:a05:622a:4d8a:b0:55f:142a:f097 with SMTP id d75a77b69052e-5603dd0d5efmr56651431cf.2.1797421966772;
        Wed, 16 Dec 2026 03:52:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805651f22sm1801650a12.8.2026.12.16.03.52.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:52:45 -0800 (PST)
Message-ID: <a813a0f9-080b-44f7-b9c6-7d4b5474db76@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:52:42 +0100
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
Subject: Re: [PATCH v3 2/3] arm64: dts: qcom: add Monaco Draco AC SoM
To: Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Dipa Mantre <dipa.mantre@oss.qualcomm.com>,
        Sravani Tella <tella@hu-tella-hyd.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Ajinkya Inchure <ainchure@qti.qualcomm.com>,
        Kishor Buchi <kbuchi@qti.qualcomm.com>
References: <20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com>
 <20261126-monaco-draco-v3-2-0b603afa1328@oss.qualcomm.com>
 <48b1e361-abb5-467a-a9d9-1bd70d923c3d@oss.qualcomm.com>
 <3e69ddec-b96f-4c3d-b299-c92bfc1bb645@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <3e69ddec-b96f-4c3d-b299-c92bfc1bb645@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: _Tre8ROYGNA3pFQZfDcR2XM1-Xq2iEL2
X-Proofpoint-GUID: _Tre8ROYGNA3pFQZfDcR2XM1-Xq2iEL2
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b227b90 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=OAvgZSiY35_3xJJdquQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX6dtEgBkSzSY9
 v648we4DTQx/tSD7rrI5yX+SFBznefQnPlXD3DH9al6Z5SfJciqMbaeYv9w0gHnSP+HuO09G7qu
 q0iAHSQWhsosNcampGGiu9BW5AmPpqg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXxwGsYKNc98jJ
 q8MFiSRZf/1XTk7yDatlDWHZWzt470ZFFPzU7u5yP+VMO2Q935GsDRHfvAc/rb5HjyzZ4BUUOL2
 oBVrpEZJvYMI/mPTWe6x0PfZW238YN4+YRS9sk9hvit41PkV3XWG1VPKKVkCq/qYmP6abusN8dO
 Rc/oyca8v02PjuTf1OLRV2KB6OO3tw54K2ZJkjQJmQRgHoC81n6IeStWnPb1N7UBUjSz0952Pxg
 mjtUGmIDkozs4o/lv5Lk2icmcNNpSYkYOANQuqe6B59FbjiaCRsLD+/CbQmrJqKLGArWAXDkdPj
 YmBV1B+gd+sEe9fi6z8Bb3aL0DWKXpO8ABp3//41m7x8L7tuA3Q9pXZmRvolusX/bRaeuq9+qc8
 TnQou9IqXXfLc46qjXbPCH3Nhw0cu8i/9XAkLEL2urW9+SZUbcPjXNscimlIAmgYgeyY4fBorFu
 TO0C0bnNDP1ma1vuxww==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On 12/10/26 7:53 AM, Faruque Ansari wrote:
> Hi Konrad,
> 
> On 03-12-2026 05:55 pm, Konrad Dybcio wrote:
>> On 11/26/26 11:34 AM, Faruque Ansari wrote:
>>> Introduce the device tree for the QCS8300-based Monaco Draco AC
>>> SoM. The Monaco Draco AC SoM is a compact compute module integrating
>>> the QCS8300 SoC, two PMM8654AU PMICs, eMMC, UFS storage, an Adreno
>>> 623 GPU, USB and UART interfaces, designed to mount on carrier
>>> boards.
>>>
>>> The initial SoM device tree includes basic support for:
>>>
>>>   - RPMH regulators for two PMM8654AU PMICs
>>>   - QUP firmware paths (qupv3_id_0/1)
>>>   - Remoteproc instances (ADSP, CDSP, GPDSP) with firmware paths
>>>   - Console UART (uart7, serial0) and secondary UART (uart6, serial2)
>>>   - eMMC storage
>>>   - UFS storage
>>>   - USB1 in peripheral mode with HS PHY and QMP SuperSpeed PHY, and USB2
>>>     with HS PHY
>>
>> Why does the SoM DTSI limit the mode to peripheral? And what happened
>> to USB0?
> 
> Thanks for the review.
> 
> There's no usb_0 on this SoC. QCS8300 instantiates only two DWC3
> controllers — usb_1 (usb@a600000, SuperSpeed-capable) and usb_2
> (usb@a400000, high-speed only) — both defined in the SoC dtsi
> (monaco.dtsi), with the numbering starting at 1 as on the existing
> qcs8300 SoC DTSI. "USB1 and USB2" therefore covers both
> controllers the SoC exposes, nothing was dropped.

Got it.

What about the other question?

Konrad
