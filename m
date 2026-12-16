Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422119;
	b=DS1jg+sZm4Di+yrRWyAAsgd0uu87RQbWYZsDvOiUwucA6wKmeG2sT2qYhN24bUjdeF1g
	 NkqJKjdFO9uzDtk1tXNdO9y6Ww7TvZu+cvYK7jcbHB8VkvNXORBspoV6sSNYwnCCkXldE
	 Q7PvI9F2v7gYXQyS/r0Cpt/QFQ+oFF3y/fcFaFjBBSTeoCtdOFkcbK/ujWqpbkZyQeJH5
	 V57MsjdyEBassRNmTv1CcHXhVjA3TVqRJ5+fJUNiUqzHZThjCEO9J6YEi6JlUOsLTiLry
	 IEvGrZvULRYyLiW0A1wqGc+eSlUhax3bmnHJ1aiPcaaXwETJpj62qgM67NKZcmL2jiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422119;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ri8SbrHT3vODJ+YppPJpLuxVDRcDl7L1Y7yw1Bb/QZM=;
	b=Z60+B2p4OFkQDlknoizjSfzPy61kYKdB8p4HKfiZlafzX6NG0lXpOXCh57L7+xuiaTBz
	 GiJmNVbn+izrIULtWFQcN1xgDbOsqz9DajoIJYnfsEJKsehIVvYjxLxN/uTwHvlE/vN7m
	 aShem7Ws4SJuQlh5drik7Dhu3xLAq/bZBx+3DDvEHYagXxs4M3+NoEwK4+bKzYgkqQ1Pk
	 yj7HV3zZNg5rNIxliG1lGdTUIhIKxL4ot5noXYcy6axGb9d2Xdi4ryQzXoziKi06G1pjS
	 nPbYL2XmOyKEIbaxojU4W0YvQ7kHnDb1yug97iFDYEh8TBf5IBDHH/awF3/+ggDSy+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h66qhqgW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DQcAFYNG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC23606A32C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FC23606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h66qhqgW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DQcAFYNG
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbX49259549
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:55:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ri8SbrHT3vODJ+YppPJpLuxVDRcDl7L1Y7yw1Bb/QZM=; b=h66qhqgWzuSY+WgV
	3K/ha9d/w6xgA2Ga/dfozYZWe3N2QSqRx+5bx00CQq5LIwOe9Kop/gEqwdmzciOa
	JY+Ff3MEDswVkgtm04nkbkRH5zTjh0jJG7+WayHRZFYUsR/+CR5Ql6QbCsxPNwlD
	i1c1t/RnnlhvbJw/c636kGT3BRxN8PPz8MYE5X6QIVEhEeJqJ5QOUvMB7A19po4g
	hOSLRI4lPZCeGWiKbQxexLiCpcZdjI6yscc+mlHNtRAmZYgczyPdvpqNGTu80DB7
	Y5xcKZvyL4c81zQdSZXHrtUI/h7oeU76p1zEZnZ9uFTWyg6s0QRJO92onWsLHG/H
	rUw5Wg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0gjyr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:55:17 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94cb06009daso32380185a.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797422117; x=1798026917; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ri8SbrHT3vODJ+YppPJpLuxVDRcDl7L1Y7yw1Bb/QZM=;
        b=DQcAFYNGj/im9S5MJ8x+a+JetAYm7x0yMvonKN7PP1N2qLu1WNkUXb1FAB9bsaxzQt
         ZK68TVnhBvVOa0qDPLhfu7ERKSzQ7Us9YnCOqBK18OwkTJscmT3eDdV+XYTpH3jUnHGc
         m2GMmbno59daamwot6Gr0Q8lDWMERcIbKsVCTxfHpcBsdcozuUZjZqfE9kbLsA13/zFX
         9ZSTK0bMtBZwZWajaU0kBqmBAwBCijZk3QIzJvWvKSTWFXGmndG8S/rt3NwGz/8ca9eE
         zAvDkkdjCAue5+ClsaE1Jd1wMsC6/UZJGlY5t3aZpCqgXOjfDXLr6lA4yJ68wESxw++t
         GeHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422117; x=1798026917;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ri8SbrHT3vODJ+YppPJpLuxVDRcDl7L1Y7yw1Bb/QZM=;
        b=iC6H9KuwippoQcAB3MWJP2XQ4JHaUab9y1TrwqRn4c8ANRMrffPLqBMlGOTSohyFq0
         jFvuGI7OveE117xW77ykINsUAk6X4cJpkioa6VJcJypEFkmTdHgoiE8zagHmg8d9/JU5
         K6G/XpQVPR1gLcv50GSXWxduiGP7xNdzqfWXcpEjK+q9sPXwwKCPmTIc3RuaxCpkHqzf
         9KNSAhcWxqMKi6SUcd0oFr3U/LstQXd128C+oWGfD2BPCqH5EUQeV/RmzRV/n8nnghJB
         /FGOhmrD8njBscG1UI0YPwVKdisYW/+oWYAF9+it2OX+PAzoi50RftNv5rY8WLdxOFF0
         Cjfg==
X-Forwarded-Encrypted: i=1; AL+hErFakRvlQid3KnMmHpPbuN57y+0v4gAU+FDl6ipBTCpfARI/h1EeCxlyP6taBDmyPvLzn1r9ZjnD/czb1r4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/PpNkpEPLra6tTCqA536A0mMhne4kJKQbnxrExm77wdMWrlus
	q3qXExk8lTn0T9O83yNHsZnQpq2gzg7qm3EKTpW5s6RGvmfZuYq6ht+I4fbaLC5loEnLpt5zPqY
	W/AAjF85WbaqR15AWNx8pJwfbf8K5H+WqG7aqQ3hSFCsUOjSNrKccpz5HczwbQ5hil20=
X-Gm-Gg: AZFdTZcZBmXpLRosvlq18orQWXMw9yzW6BGXxeOKKpTPnx42RjCUbX2hYbEYQnooDjN
	DOwZEJgQGaj4ktXIWh8NjUz1CuQjCt02zo/WyoYoFmdu55CFs8PMXWyx1rUR8EyIYVDkjidK/Vy
	U5WEhMzIP3Nd/GFTOkyFM6F6Jg35EGAGV7pbDckdPjGXrztGajYjhinKk3xzZabZOAMxQ2DXD+X
	gg5spflV7YMs0eQwSR3Eun3E9GrspBwgv4vKjWHM2tSDXndFkr0XiTtlEjjIXJ0MEupV/jm03aU
	1hXtY/u2rGPJh6mC7YsPJdmYLzUbbwodlyh0IDt6Hc/2IG+I2iPpHBut2+0vXbfoM/t/ju3+w2s
	YG2SBGWy6lggw5FDOET8ROv1AAh9FDKnizBM0NBuJLkIqsYXb2dSDDD4NsLvnRixXe/w41Fs7Cg
	SzGguphg==
X-Received: by 2002:a05:620a:a8c5:10b0:94a:ff6b:335e with SMTP id af79cd13be357-94d437f4151mr379942885a.2.1797422117227;
        Wed, 16 Dec 2026 03:55:17 -0800 (PST)
X-Received: by 2002:a05:620a:a8c5:10b0:94a:ff6b:335e with SMTP id af79cd13be357-94d437f4151mr379939285a.2.1797422116627;
        Wed, 16 Dec 2026 03:55:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7f8bsm1654724a12.31.2026.12.16.03.55.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:55:15 -0800 (PST)
Message-ID: <c9317bdf-c2e6-42ea-874c-aa7bb989fa46@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:55:12 +0100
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
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: add Monaco Draco EVK board
To: Karthik S <karthik.s@oss.qualcomm.com>,
        Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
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
        Ajinkya Inchure <ainchure@qti.qualcomm.com>
References: <20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com>
 <20261126-monaco-draco-v3-3-0b603afa1328@oss.qualcomm.com>
 <5826e50d-d1ce-486f-a3ea-9310ea660b4e@oss.qualcomm.com>
 <13afecce-9f5f-498d-b820-9e3ee0546759@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <13afecce-9f5f-498d-b820-9e3ee0546759@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: wP-u48fmIuFkEtVDI4HyF35kiqi41srZ
X-Proofpoint-GUID: wP-u48fmIuFkEtVDI4HyF35kiqi41srZ
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b227c25 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=qgzyzCSUDnQUnFa6LEMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfXxUg2LgSVCfo2
 EK8EN8GQdIOehLMhpTnKwLsoMWuaUdR2N4qjYrRVyYUxqmPR9loOq/2JaoTq37rCh0A2nvoTxj4
 QGHPu8xtxNXgLSsn36XqN0IFbMMcukg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX7k6fRI+vEOSd
 j8+B/a+x4lDrkMRVnmjqDtuNvQ5JE+elb3JYr10RY0JsrL5frOeFBu/30lA+Voa4gAWzK3m3xKl
 gF8Qlt2qVlPLS4KzAGVK5a+yQLItl1EaHM4NtBb1sjZd7osgHE5XHOBFG/P24z8GiM/MqZsUJwK
 0BM6CNl8LAQQJeUwifJTsTTnu701MBSlPiuZd4pneQnw69JAwYbMzKHKxNCJwOlRHn4isu34rGl
 ka9IwdZpWzbbXc86jIoCtKPRAiC4Np7KcGNwEC+3hJxXIaqosb4t1Bfc6Y3yCvjOG833KCzK34q
 TM1yLTnRODUUnF04VntQQ67Y2ueyhVB/TF3QdWgOKBQXHAGRBugkF6E32pPHv3zdRq8jmJ1OA+x
 XH0Y0Ptha4tFphIKlcJ2cnYGC8yEqf4jk725EUUhOi1cAz+0bW/CgqhBRVHvUQBi42bYaJ1yYLV
 W45KruCTHvtPfUFejqA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On 12/15/26 12:11 PM, Karthik S wrote:
> 
> 
> On 12/3/2026 5:57 PM, Konrad Dybcio wrote:
> 
> Hi Konrad,
> 
>> [...]
>>
>>> +    sound {
>>> +        compatible = "qcom,qcs8300-draco-sndcard";
>>> +        model = "MONACO_DRACO_EVK";
>>> +        pinctrl-names = "default";
>>> +        pinctrl-0 = <&mi2s_mclk_a>, <&mi2s2_data0>, <&mi2s2_data1>,
>>> +                <&mi2s2_sck>, <&mi2s2_ws>;
>> property-n
>> property-names
>>
>> in this order, file-wide, please
> 
> sure will fix order as mentioned above, across the file
> 
>>
>> [...]
>>
>>> +&soc {
>>> +    lpass_va_macro: codec@33F0000 {
>>> +        compatible = "qcom,sc7280-lpass-va-macro";
>>> +        reg = <0 0x33F0000 0 0x1000>;
>> I am not reviewing this further.
> 
> codec@33F0000 will be changed to codec@33f0000
> [reg = <0 0x33F0000 0 0x1000>] will be fixed to use 0x0
> lpass_tlmm node will also be fixed to referencially redefine rather then overwrite

No, you missed the point. a board DT must not define hardware that
belongs to the SoC - that belongs in monaco.dtsi. The board DT
should only enable (and perhaps add some specific wiring).

+ you must use a SoC-specific compatible. If the hardware is
perfectly identical between kodiak and monaco (which I doubt it
is), you still need to introduce a fallback compatible in
dt-bindings

Konrad
