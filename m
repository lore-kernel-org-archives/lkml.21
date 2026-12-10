Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905757;
	b=REqsI7XSH0AFzdB3CdRO0LcxlVDnnCRK48eMEd8TAxvJ6GE5KswaK/YPkIj3UHEcpKU6
	 eAfNL/HCx1upOLsmVFs2VXl0WpTHd+at/I/UL/oVwCynJgHAWtASzgTS4A3vKhgndgjqu
	 VAhcmoMYd01RdoIX//fBARjceX9Lk5W4VmUbraPC2rmYP7KXR7f7HM3GRpv5PijJYRyHR
	 nLxBCXmn5HSFTBGSedqGL1urxZgf6bN4t9fUnHKkljAdM0YuKm3q2QszV+LHMU/b6Ua4v
	 fGDJukXuBXLpU87nyeCIEa8QUclmouzKc4S3p3PwwXOY/X0FWADJau52nWIgsAJ0SeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905757;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ub9On+vu6Wm6Hj2lwZqjIZ14Lce1u7K3wOD18eLUw3A=;
	b=QE39tDE9Rlc+P1sg7aK+abIAGuGqdKKy0kGb8fLvNFeakdbxW/mgjJujEIO6sUiBJbA/
	 zNO1gePvLgUk+SXYzZmHvCSdtnM1rjaH5PGk7xQMOQPOPMknIjlW6hXfQOhVBAXhn4VhG
	 llgDwg13PfztirwBxlAZLccQsaayhdLIbLbD/1H/Mbqzmqw/ud9OVqRRJYzgP1dKCMRFY
	 7kCEAagL4iIx/Ss8aH9bMBPqiNjOvCSZu7Q7ebi5MfhtZ07fdzV7+gDieLkLFQBmT9w8H
	 PFyiN7YVFCa3LtmNAVAJLb2PtxohDwGBVXXq283eMTKVRk12DxnfCZvX9avYw7NVrhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dVCU0m3P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bipE4YZ7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC54606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DC54606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dVCU0m3P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bipE4YZ7
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7SChm3900573
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:29:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ub9On+vu6Wm6Hj2lwZqjIZ14Lce1u7K3wOD18eLUw3A=; b=dVCU0m3PdgUASMXg
	oHX0MHvKgBhj6pV5n0d9d1mGnqQvbWNty8WQK5Sq15onrkCPEfxBYis7eqs2ovwf
	w6gLETOKay5vJX/+svNB3ypJzSpWFUBAhRogKqNJEUWEdgTf3rFWovXBXgBTesy7
	xohBjxPMKEquJmKjPEpIy6CShFA7tKkRTG4OFrXRZmbA9ypvxhAnEyKrL/gWQ2Dx
	3773tNtMbtaEMDkATawWidvxXTVSdXbmyMMek+5TTyCI80mBE1izR2dq9cu608/x
	suFYMOLhP5uz6Hl+mveOf9dzQr/Bms7AP9I6DczB1X94hMLRSIJJb164BCue1GQd
	LAT2Xg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjh41j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:29:15 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-537548d4bc0so39735051cf.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796905755; x=1797510555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ub9On+vu6Wm6Hj2lwZqjIZ14Lce1u7K3wOD18eLUw3A=;
        b=bipE4YZ72x+nitNldUoSK8YNu79MY9kWt4GluLG7v7+qhg/CmghDwRWIbJ+rNJfEor
         OrOKCwGX/w0RKXDfP2RzyiX7Pe4VuI4kPAlOl1INx91m1/Ex6FfIhfeYycmRpHA/0AKO
         XPk0qtB9ra+Uno55X13v1HyNvivmHAyH6mn60usCVHYaiGI3E2CA9BXt0o+OluQUnUzA
         +Tnj7hPCshnZbGmL6CKhvnL0/sYCn0GuZAwkmohWNqdX43bPtLIYdOlEm6GQFJoZfyzs
         Fu6zKdCqKgSAyEAfuw/gjR9s6Rsl/EQKZeCTmGhO0jQyJfXlpsNclKqPVOglXwmY3D9Y
         Uksg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905755; x=1797510555;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ub9On+vu6Wm6Hj2lwZqjIZ14Lce1u7K3wOD18eLUw3A=;
        b=B0wEQaETMhG45c1pSW5vCEwzks/FtghYjgy8ywgR7MLsoR8AUXbP2627nQrJdKyE5c
         TMUUDKzItcopBRt89YMk/od4bJF7OS2zGVwCN3LEc7fh+MWgz3tkQ1CsfgxOqZp620MX
         UYmSgMDQ32Hiy1CsiMANYQB3VWMr2RW/PSkEditKeluAjhHqTobsqK+2cjTELKcOw9lE
         tg4NbEaTv+pmEA+eIliwp3MYzdAHqMb+pzd0ABCWHc+VJYyMILPjT9RvpmxS9SikVVRq
         zREFGAgvPS2fd1ppxZwgsb/IHJx3Z9R9P24lxa9Ga/fB6aSIcD78AYv5GZMGPt16bJGr
         46fw==
X-Forwarded-Encrypted: i=1; AL+hErGtNKTqT9uSoUtqRA7kXXYNJpbSCoR2RvlYOVc/56N5qU0c7sigrNT7KjApAro2BFLMKVu/hB+/Zv3M9J0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9FcnE3B2o4ouZtoStfmuCnqyaZXMlSGW4jK7nvktbGbq34E9ou
	fhidNLPiKwo+SEciQQMgUzFSCfYnIMLrwKPRFlWL43LUTTMh8qVeQHlDvdAD+hEP2A/QgFasa+T
	BA8Qvvy5BffPSFuvYGfms3LKjmyqI7mDqPHtsC2DmNoyYc7NsRpHwAUseEoYDbHcrq+g=
X-Gm-Gg: AZFdTZem2VL1CYCw1IOLg56snp6NOQuMZRKuTUloxj1LkQj7F3B9lmr7Q1GDZrYz7Z1
	D5pIzca9Fb7YrxGsXi/H0KH31KZbnBvAbQYGInI1V64+fZG15y+gqLrBLRxTMh/vXZYSnJ5Rvlv
	6//IAxBm0cgiVGeEzEar/hzAQOeIALJrFV10Gd1djPw0gKIm/apUV7zzJwN4B0DZ+Ei9uJFVEXu
	1L1qbxeINaKzbONdQFA1XrlBgvii2+Reim+IpQzVi3cog8f1j6hsE7Hea2A+DWj0Mi3o1an+h1X
	VXdhIXlk8SdFiCi1T8X90gK9Y6v1oYKvw8qnT9cxcG99UkDV6CNRRu/A6m2Sh7PV5zN9S+c7CHE
	KyisQNIwXmYdB8CqkTbnXcKaUsC0fdJkvDO5e9U0kW2i3PXdZPmcfEXd+cud7QDXTqqmlXDzFik
	LKmMKn
X-Received: by 2002:a05:622a:13ce:b0:55c:b800:ebef with SMTP id d75a77b69052e-55e7da59ff0mr86003631cf.50.1796905755250;
        Thu, 10 Dec 2026 04:29:15 -0800 (PST)
X-Received: by 2002:a05:622a:13ce:b0:55c:b800:ebef with SMTP id d75a77b69052e-55e7da59ff0mr86003061cf.50.1796905754607;
        Thu, 10 Dec 2026 04:29:14 -0800 (PST)
Received: from [192.168.1.73] ([92.247.57.178])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4551dasm61371975e9.1.2026.12.10.04.29.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:29:13 -0800 (PST)
Message-ID: <9044ba77-b985-4f11-9021-99d84657c73a@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:29:11 +0200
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
Subject: Re: [PATCH v2 03/10] dt-bindings: interconnect: add the Qualcomm
 SA8775P Titan camera NoC
To: Bryan O'Donoghue <bod@kernel.org>, djakov@kernel.org,
        linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <aQxahBTYfnNKvb-vJJhSHhtPre8fdTAfRXAjhtQPqITsNUsf3qAdqn1sAxnufb3NxKpltXZ0D582JnXzOR9mQA==@protonmail.internalid>
 <20261204075339.4077387-4-atanas.filipov@oss.qualcomm.com>
 <ad6bde39-fe0e-4c02-b41c-3d75797396c5@kernel.org>
Content-Language: en-US
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
In-Reply-To: <ad6bde39-fe0e-4c02-b41c-3d75797396c5@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: BZBQ06lArx3uBBYifpW9d6Y9pg7cdi5s
X-Proofpoint-ORIG-GUID: BZBQ06lArx3uBBYifpW9d6Y9pg7cdi5s
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX3wUNAWG3+lEN
 zFyu8B3SKJIJn74JZ7ycx6GBsk49vl/H+5EubYOqfBw/hafFpFk4pJS0C054kjoeXJ5qaQavH7J
 LJQDqdyU8RdZ9XqdNRsamOVNGgL8GX8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX4b8yRPB8MoAQ
 Ipj6DK6EoS2T5M2ZVoAE4l/1EZemnYidEZSpesvzypm5V2oAoYO80abu5uyZQNlM2wAr5jo/nRg
 G9U2opb6uOwwcZvjwFGfRiCNfoBx5/KPWIW2SGySKFIa8cvMmwpFtWn3IJFRqwV/SQ1uyQLXcks
 Ts3FM/bLRRl52A7wgzZ3mvRgGl6Xi3l3LMrttyIXvJ1uSWs1EtWMGNuNmw9jDeHHj9TzNUP4dMh
 ZC1O7g4SvVKKy1pP+TBU42DctiT6n2cL+OkLbdVmPE2qga5PAgfyQRFBT6WRqLjNnilYVZs/7+e
 cu/wv3nE9Q0kIbQjBGokW9PJ7RPvmNjNjGyRYmQtjPM1vyD/OZ3OKebGg5fR1HquunVvj1ELSpF
 HwypXUFdkAsFHXIsXbfPjTyiVvWuOXOBusKcbc7Y+7vaO+MaR8aWIbcuDmKu/NrXe8177iIbPdG
 EPGCUdF2WcVrnh2JS1Q==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1a9b1c cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=ybD9qRDIDfZaXNPQ7Ca20A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=GcbJ7pkdiHHq6avSSUQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100049

On 12/4/2026 1:14 PM, Bryan O'Donoghue wrote:
> On 04/12/2026 07:53, Atanas Filipov wrote:
>> +  clocks:
>> +    items:
>> +      - description: GCC camera AHB clock
>> +      - description: GCC camera HF AXI clock
>> +      - description: GCC camera SF AXI clock
>> +      - description: CPAS AHB clock
>> +      - description: camera core AHB clock
>> +      - description: CPAS fast AHB clock
>> +      - description: camera NoC AXI clock
>> +
>> +  clock-names:
>> +    items:
>> +      - const: iface
>> +      - const: gcc_axi_hf
>> +      - const: gcc_axi_sf
>> +      - const: cpas_ahb
>> +      - const: core_ahb
>> +      - const: cpas_fast_ahb
>> +      - const: camnoc_axi
> 
> Right so this maps back to the comment I just gave. I think one of these 
> clocks is the core ahb/axi confusingly core_ahb is missing from sc7280.
> 
> So, I think you should have an ahb, axi and cpas_ahb clock in 7280 then, 
> based on this list and I suggest core_ahb and camnoc_axi become "ahb" 
> and "axi" here.
> 
> ---
> bod

Agreed. In v3 all three bindings will list only the two clocks the
driver uses: "ahb" (cpas_ahb) and "axi" (camnoc_axi).

Thanks,
Atanas
