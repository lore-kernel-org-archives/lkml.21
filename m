Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505374;
	b=T3ftk3I8H6OiDHqruvSjKE7+WNHP96mQde4i4Pxe2iHB5yNoE/oeljXG8jfhk8a6pUnc
	 Mq0qtN53v16L7TQYvgcT1Hxtk1RZEu99x9H27poh2Thz39/s4xyi8VaibdUKx3mPQAUWm
	 ftwSYiUzEjqYelAAF0wrxEGOmrwy+AcRmVij8SkQTuNElzmYeR/8MVKsujQ+Gm3Kd2ulM
	 eKM8oz89/5jeiWfGawpi/vTucWlqfbbUc1qxPhUmbl7B4U/hbxMnIpTr4rD2Wm4KBQJFP
	 6EzaBzZjvHxdG3HnUPtfKnnof8/PkBqtoMbIT0NYgTPjhMfHhq8Y7la6dShqY+d7cqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505374;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=amMo1IZ8rsF4RqaA5ci+QKDY0hx80fKp+Po2XGmfelM=;
	b=cIVjA5387W+lKgsQG+ZJGyEA9rBCZR+kOlCo3UzRVv3NIUG+jxBglSWbexkX0wxWrRAI
	 jnZ3NCMjE9QR33LwMzB8NcMjYoxLRNZj8ISV+aUPcrBuBfbOLYLJ6v4tFXsjIrKldxuVG
	 VrhQBp47P02eKB0nZDQt+B7vFWpwkeOs/nNCUXsQfnLBJsmyMunFWYGNtV3mcV9wGZ8n3
	 dEYjrbxAqotKIPmb+qdA20Lep7m9AY5U24/lVyAV1/aBjFLduiGsAv6PYAo+vywufQo0D
	 6svr3O0LwAsyawQGMukSLTxxXmQwXuNSG7KvaulQpduIe+SUYeKtFeW6amwdXElWONQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LMzSs3QZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XbiSZLfq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDA0606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEDA0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LMzSs3QZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XbiSZLfq
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAoQqk1240263
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:02:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	amMo1IZ8rsF4RqaA5ci+QKDY0hx80fKp+Po2XGmfelM=; b=LMzSs3QZKqe8z+02
	EQ5joH8Kg7dPuS9QyIxj2ymCLX2BzaOVKeic/Ik8uSSiHjPwQC+GJnw7clTQS4/T
	q2fcNoS49+Z2NhvyJDZC2yqFf6zhvQLD12oizxabytp9SV7DiBGTS6qvOr6Q4rIk
	ujJbJ2sAqM6jb54Umky/+LXQO7hwLEc0RTfh4fExG5FQfvkHZ7UdcLUSCvqrhwzj
	oT4dESL33VClF4B8u8x7NORMNdguOuzKzghWw48867Mf7wfPwC+/F4L9SswmVEjf
	VZ0VlzMRw4lXzr3/horHxKDiAzZ6kiQRFy7yEbp9cn2Wr+Ae+I3gIbSUeWIplpUe
	0V2Cqg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvegdb1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:02:53 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a17ec1fadeso12541241.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797505372; x=1798110172; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=amMo1IZ8rsF4RqaA5ci+QKDY0hx80fKp+Po2XGmfelM=;
        b=XbiSZLfqMIV1sjrOTI0kgSzcN8EJbeU3KyX6IV1+tscJAgbTbHqBTew6UNEA9JSDCb
         7qf3MPTuMMO4yOR12iQ0D/+3txZbo9i1cDhwb2bN2qlylrBlCGel5w2/r/ZC4VVbG9Y0
         GoNrf/GbyK2JR4NEmOg0YC5VbWGsvIyNJu4SAXFVlF05pYHycT85QL/gZUMQCveusiBW
         WApVAAifrao5JVxK1id6S/KhZ0eFWNZ9NrU/H04FYlivOir83ugkmiFhqTnZ6BnGJlWv
         086SvO9QRE3RwNgW+M5KIJf2ifnK71nJpjH5A0BsJe21BpQHHiRkreuhT5O8MICojK/Q
         xvKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505372; x=1798110172;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=amMo1IZ8rsF4RqaA5ci+QKDY0hx80fKp+Po2XGmfelM=;
        b=QjCw1nZv159GIopi40w9VBQacOpAhxPRZ8gWKLDzAgVPoptAx8RXJQFbxTeAAD09RZ
         lr/SuZ9owx+BozjNYAu0GAr5lzsCpbGGXpyVA5WQwp/RWnpW8BvL/Bs89SNCNUT598bX
         2tGwcpMClr8jGEAUseVuy6Rg/zwATl8qVO8edprzYrUJg+XE50PuKH3cryws4c93t1H5
         K0IkaxKfwnGUhnr0LD9wnTgZ3lY8nHTslx3g6c8raQbr5mAvn1Dg8Bz7ox2Db1U2XdPA
         FGDyJsPdk+MqSTNnOZptzl4TDYnEH89pfeHXtfukTY7Zy9SJKBhY3QLbBiq7zPNHnWMa
         eyCg==
X-Forwarded-Encrypted: i=1; AL+hErEJz4e+gtrnJIjNuMF5X03DC2Doh9a3qeK+xcKMbSlFhkCPdRBRP99HG/qcsTTcC/JAuGneaIsbPiM9tFA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFp26Ec8zMR7BhkWo4BbdgUhkRr+KRVRrDY1Bs2g1nwp6WFXp7u
	gC17C78dWfdjN8NsGebobnCb8mX0+n97zZ30f7dUN0R5TPlxJRz+SRUN9HLK5NzTEAlTOUX34b0
	/QPuolj0zwfHkHzwfaVRvcbvUG6NxyJ2sB1EIRQIxkdl9CKSCCeeN4WwkCVMpjeEqa1M=
X-Gm-Gg: AZFdTZdcQHw00ElkQ4jmeMuZZ76bV3YSS7RuOvjtgOPbGG2zMNvw1KH3FBGSPCm3rbC
	4A8kCxA78Ctx9DG9oUM/+dhX5NjK8HqbrB1qMJAUy0+65G+emG2VXVgx8wIhdoTcYyXLXTjTlnM
	QuH0YfE/jFZLgm/xnhus/qXt05PdGuz47UVJTogulh+ZwGhPA+qtgf+hrlNTGZ/WpRNnXRTCuwi
	q+NCHhnShxSMgXNLlpjEL703MLupz6pH9s7OIMVhhBxNwrjfJ5T7E9HOPxLfFDsYhlue8GF1j9G
	mo7v3vaR7WOtcFqtiEvPrhnZEXmneU5RHIztYLFgi2uJ62JvKp7C7OYSPDB+jfkj5/up/uKSLJG
	a6HGkcwH69PeHI6qcDdu031KYflbibBKoefIf4eQclT8sZeoBynhU4bHj3pyxTpUbLNfLygDZLK
	kepq+4TA==
X-Received: by 2002:ac5:c7db:0:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f1bfb65112mr245357e0c.5.1797505372166;
        Thu, 17 Dec 2026 03:02:52 -0800 (PST)
X-Received: by 2002:ac5:c7db:0:b0:5f0:394c:1d59 with SMTP id 71dfb90a1353d-5f1bfb65112mr245316e0c.5.1797505371624;
        Thu, 17 Dec 2026 03:02:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada42sm165025266b.10.2026.12.17.03.02.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:02:50 -0800 (PST)
Message-ID: <5397149c-5ce0-4519-975f-fadd8d94e2df@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:02:45 +0100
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
Subject: Re: [PATCH v4 02/12] hwmon: Add Qualcomm PMIC BCL driver
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-hwmon@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        mfd@lists.linux.dev, Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
References: <20261005-qcom-bcl-hwmon-v4-0-50b9a8c730b7@oss.qualcomm.com>
 <20261005-qcom-bcl-hwmon-v4-2-50b9a8c730b7@oss.qualcomm.com>
 <b7bc5c82-6812-4df6-9820-122a4c957036@oss.qualcomm.com>
 <f51b9be2-acbe-4d4f-9f81-bf5b289eab0c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <f51b9be2-acbe-4d4f-9f81-bf5b289eab0c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX3wmAQqhP24YH
 lhTEi8xlEpLHeQK4KfLtKxEqcXECBH1P9T6RfP0DyxFuNVSNo7kt/vElR8x2dNK9HoQ088+jbJc
 I//B6it+VkJbbGLgJCo45HiE0Pz7hVM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXzRIu8JDY35sX
 LHLOqYHVDvjeZB4Lx+gOv0KfgbTGWyOLhJDsVDLHyM0yRYo3fcCaeTUc+EnU8V4UBZHjqasDFof
 GsM/Rjp/pMvVFBJaMHsnJkeJw76uDjs+UBPK30/6NwD/CuvlSLz0NFuoKKtJnDHB/UDdxz/Vr1r
 wBIrysxA/+ppBWvxu8tHPQnQQx0r0rbCPBuGny6l+ZX2i+epKPbNf99OUvMShihk5VWCNZMcdIM
 45acBG9/HSvN0tLqIpX5eawPIx1p1xSkSW1tzsb84JZCZ8E+TIpo0EPpxs7IK9B3eWVjqJMmmcE
 hxkB57qoVdqgUkUELJm5i3k93cF781RX+Z0KM4veXoogI2YxgjEAa40tur8DBAlobdRU0mkIBKk
 fQm6BHGIa33tkZVcEIXmxpyd/DBSvEyOLdvdN5+vLHQ6d0T0j42ST1ZNDow8SZM+b2DqrtG7Syq
 vAv4Wb8TnWNwA+lV4dw==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23c15d cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=hG5dBH4lKWRV_VhdSXYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: a6YfYmWH4T_LAA41u0oqHvKdSZpVOyjY
X-Proofpoint-ORIG-GUID: a6YfYmWH4T_LAA41u0oqHvKdSZpVOyjY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On 11/4/26 1:26 PM, Manaf Meethalavalappu Pallikunhi wrote:
> Hi Konrad,
> 
> 
> On 10/12/2026 4:59 PM, Konrad Dybcio wrote:
>> On 10/5/26 2:24 PM, Manaf Meethalavalappu Pallikunhi wrote:
>>> Add driver for Qualcomm SPMI PMIC Battery Current Limiting (BCL)
>>> hardware monitor. The driver exposes battery voltage and current
>>> monitoring through hwmon interface.

[...]

>>> +static int bcl_hwmon_write(struct device *dev, enum hwmon_sensor_types type,
>>> +               u32 attr, int channel, long val)
>>
>> Do we expect userland to program these, or are the default limits
>> sensible?
> 
> There are some usecases where userspace needs to modify these settings
> like in different ambient condition.

Can you elaborate more? You're adding an interface to let one
completely reshuffle these settings, so it'd make sense to give
some background

Konrad
