Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735149;
	b=gMKjAF32xdFj3QmTISibZGaOg7cVVPYaqWCuC/OGPFXBfcZbEt4S06jlty1vJ4Bmj2Kt
	 C3jfZcircbY5e4pNSZdzSOj6H66YoTEtF6Z84iH86QJxKWr2Fz3Ih6ATN8CKhKpRsIVo9
	 v4lLSFVtzoB8OyWHmztw9VswHLEFOyxogv4YpuDNKk1RfefX0lbe76QjjWtqSDNMLI60X
	 YxQd5zjO+4eFLi2mwgUfac4bq8cDslvkmtMDfQOKTAhsbNrzlkdFsindsYZDqmuZdPLWZ
	 z7hmhLCLEspL6+T/3XGy9lmq6i6cPxIUEx6I/FNHHoP19khgIOVrR2Jhd4UdwmBLnpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735149;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4pY1d/u3rvvWa54+WCws0pyZmIESXdAFOOYIYOrf67Y=;
	b=jnfWxSK1+lhohSOkVQZ7zZxTqEBO+0pt7mSiZ9Em9663KVIn7tvtPWA4f3vL5aCYWU2+
	 K+Hz+0Gd0BmfRngZ+n5rpoOW18cJkR33F/9OVyZpmk+44mdijDEcQyqn4n9SBmZP0xIIY
	 NjqO18NZZ1rXImLQx2Boz2RLaqYiQvBJNWAut0a/ASSgw+u+/uLPzZPlUqfFGAy0Syy8F
	 bO9NkmnJda49k3+MhlTNNcXufwNi/NT0gWxYp4y0iyyvsTP6bdjvgH64/YSAdGl8YMqNs
	 zKCV8Qb4jzvzbuUTAL4INagOjCRDObyUXuLo3TitbLI+XqSeialpX4LzPBYtOaApwgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LtBwOf2F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oe6rXO7E;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DF2606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98DF2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LtBwOf2F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oe6rXO7E
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CQUVG3460384
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 13:05:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4pY1d/u3rvvWa54+WCws0pyZmIESXdAFOOYIYOrf67Y=; b=LtBwOf2FXoYh7Oof
	oOk4TyfEeIg1eCVvF1lDbX2EN+RS6ammq3CaeLHYHMZFQ+VJlHUEOypxqn1Boj81
	D7K5cfwjBrZAyt1EAT241gfrW2vnYDrCrkx2bt43KvdnTrBh6daq8zFEH1S6kogN
	BoqsMNF/vqsWSB1XAz1DT0tkL2p+1NI+0kDEdKf9MGcZV+JDvIGsZA4gl2ONtzdk
	p57AMApyywOiHTSXP+4pe0gJKMQ4JECYMHhHNlhxBePTWYvnlhoqArkiCA4IHSdg
	ocf5gkkgxeHuIuMAcxyI4tNz0JJzuOoMVK/9yiKrWLKDYTj62hUq46/osDfx8m4r
	x2G5FA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3n90wq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:05:47 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e28c8219d9so1502967b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796735146; x=1797339946; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4pY1d/u3rvvWa54+WCws0pyZmIESXdAFOOYIYOrf67Y=;
        b=Oe6rXO7ExOtkULOn2fbHmTVyIPKXsmHNMwcNnVmCW7DEp6ttk0FFdPKsgE7I9X9s30
         1ilbTu8YknJs9xWJgX7eM4QJMj/+rsmOxA0JrTYgUrQbD9OGwSFNH6+ZjMFrbGKDEduJ
         nounV2kYfQcB/6jD5Le0NPZcV+qmylQuBPTNP8WhRhJU0rMZz8yucpkdQmrPfNjcy4oH
         73euKyx5Zg3B3TQfSD4ut3D+H3TLSUlS/EWWf0N9QuP3pbMbYfxsAs69GmXnTGeR77Oo
         C5Xl4FL2iQqrnLgwlxTgUwUKX2nykqm+pg3xuE+St69bQyeZQjlOI6+P3y19wU4yIwwC
         mlxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735146; x=1797339946;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4pY1d/u3rvvWa54+WCws0pyZmIESXdAFOOYIYOrf67Y=;
        b=zYvV02PpX43rmgbLtlbGLIcQdMHWykXrMklLI7MbYrF2U7hBWtNODkAwzQTXwdfkzv
         vm1dTV8A2m7s1RbVI3F0mfMdYnnClftAV7IusCtARlexgHuECFjfsUrwnXzmQfatUw4C
         lnkoWblfJUvyvC45WbSdADjtQ0fmSIp7CbRoHY2jhOtaPWIHnwy9JizZnUAcBn6PbapT
         QiIDgZsGCZmraelfKg1CsYKUck6RkB5LLjzHduPFP6Hkl/hglNFSzeDNYI69lkYAryUG
         NjCWaf4gvRaTJ7UqJfmiOVLfLri+9/KlEQc2xeu21VAzE8eUYhtglr0piq/PXB6sA/D7
         CNaQ==
X-Forwarded-Encrypted: i=1; AL+hErEaSwEygA5i7NbL4bbmiev7+dQr6VUeC0GeT8MjM/MTNZcYbIfXKxPQ/Hb5xis+sXZi1HqG2QkkTLmWuXk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8era6AhLAb1OzJzubEC68E9n4gPSj2RVhMZYPsD+Q7qOWPE3yr
	L4hYytNgsZjwccV/EpPgMg7ih5SOve5d8NrXt/fjQ9MzjWwQxjKHxscjv0lubcnO6zo2JdUhKw5
	syfND/5Ieh4kvk+FyvaKMJYq8azdbQhMGe0LZwL8PgRpfG7N6vtNKz7l3s87XJo5ceuQ=
X-Gm-Gg: AZFdTZfs+6DtdQdIxKBETpfqrmpdOw8QKnVtWPQob1AtYmQjhoSt0aLYnnHvEEL8mtP
	15b6FDKm1Y+2TLpDjvaGb/zMzqWv1+apndsz8IM3KPSPfU1rWRk5ymlbi7hCCz1/COzaUZsei6e
	eANVd8kZ5zJd7+VmrW0ZuAADWWgpwyYKQLw9fxTcgx9iuqQfK4irsiAypPdIL3q2SrwIR3jIrWN
	ZJX6+513lzyw46nDm0TcNZfvkrlN3w9y67h7eiDfcZPQFJfKw9ItPoKJhCBXzH8H1CA3QHzp+t1
	e/xq1L8uQyF28YkqnpNF2uXJyEOWcKtjGD/0NPoXIFGFSJI4FXRo4fbBoO1f1NKZJt7NB3KxczN
	VGGfqmyd5pI2+T5nSnfYWkXmm+ROtDqFIkGNsuWzoyZxiKlqD57LkFhA+WQYQKELp1050Mumymd
	A6Usgx
X-Received: by 2002:a05:6a00:301f:b0:8e0:6731:e686 with SMTP id d2e1a72fcca58-8e06731e7dcmr7610616b3a.38.1796735146108;
        Tue, 08 Dec 2026 05:05:46 -0800 (PST)
X-Received: by 2002:a05:6a00:301f:b0:8e0:6731:e686 with SMTP id d2e1a72fcca58-8e06731e7dcmr7610516b3a.38.1796735144783;
        Tue, 08 Dec 2026 05:05:44 -0800 (PST)
Received: from [192.168.1.9] ([106.222.232.26])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0d48f9ddcsm4359375b3a.53.2026.12.08.05.05.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:05:44 -0800 (PST)
Message-ID: <f90923b1-4e61-4dd6-9069-5f7bcdfb0904@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 18:35:39 +0530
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
Subject: Re: [PATCH] arm64: dts: qcom: qcs6490-rb3gen2: Add SPI3 QUP core
 bandwidth OPP
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, mukesh.savaliya@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261025-qcs6490-spi3-opp-table-v1-1-d0e0be6ed1b7@oss.qualcomm.com>
 <2e928aaf-0659-4bc2-b6f7-e2a0a5e8d3f1@oss.qualcomm.com>
 <b1097812-c7e8-4c02-9fbe-f95890425917@oss.qualcomm.com>
 <axMQPgprfD2-xKIT@zenbook>
Content-Language: en-US
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
In-Reply-To: <axMQPgprfD2-xKIT@zenbook>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: j7Sntn8MXPXiPwJ77e0N1kg2MVuM7IB0
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b1800ab cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=NxfvnvK+/v+XDMYcam+ZmA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=iAxe8i1dHaof_JN7agMA:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX3gvvh15x0Zan
 TDPbY/uAVTJgTyUqdeDHTbz/wZkBYzrbfetcRlKnOaDIukTbewPPPa/YLdNOemno2Wg9TTjqBDs
 +FTGJ2E7Dq1Y+o8Mkx+6+LPQFwBmveU=
X-Proofpoint-GUID: j7Sntn8MXPXiPwJ77e0N1kg2MVuM7IB0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfXyQdvnxXh9t5q
 YM5LP6IKHEyZ+2qvkkIl+fO7xIFnTqIiLnebUywmr5siPr6GKHMXyeGwUrean6JF4RaiTFBpro/
 46DlNdMf4svxafpIaVfnHdXHWRNNKEZulKzvABaCg8h3Z118rOhCz9VxtKifabrEWcYFxGrOcxO
 gZZRUWOTBoXHFddMmkgHljFqP02cI0H1m32lB2/Gc7BsHFWi8rMZwZq/Yd4LGwsNH6/ErTPv+U9
 K7czbkJzKdC3u582s9649erLcH+6j8L1feKBtn2yEFwHlQM0gQrgb1bsLEPNQWqxRQpOYc30tfm
 +OtFPMiljYxaXsMPGNpYPfUw5TvJEBp/f94EU2vVrNsG7yUCX0hy4YZdBol1vJreRAaltmMzX/t
 epq3MFXhYCDVsjwqNFfylUXWyGRSYbPoEsvm3pA5/VQjS6q1aPxkdTNEARL1kDoe9rRQpsjcQwb
 0rlUAl4nKaZC/ZKHymw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080044



On 12/5/2026 12:42 AM, Bjorn Andersson wrote:
> On Tue, Oct 27, 2026 at 06:18:50PM +0530, Viken Dadhaniya wrote:
>>
>>
>> On 10/26/2026 6:19 PM, Konrad Dybcio wrote:
>>> On 10/25/26 2:43 PM, Viken Dadhaniya wrote:
>>>> Short SPI transfers are sensitive to the bandwidth available on the QUP
>>>> core interconnect path. An insufficient vote delays Serial Engine
>>>> register and FIFO accesses, increasing command-dispatch latency.
>>>>
>>>> Add a dedicated SPI3 OPP table with the valid 75 MHz and 100 MHz
>>>> source-clock and RPMh power-domain OPPs. Add a 100000 kBps average and
>>>> peak vote for the QUP core interconnect path. This improves MCP2518FD CAN
>>>> payload throughput by approximately 38%.
>>>>
>>>> Limit the vote to SPI3 on RB3Gen2, where it serves the MCP2518FD CAN
>>>> controller and its frequent short SPI transfers. Other QUP/SPI instances
>>>> do not require this vote, so avoid raising their interconnect bandwidth
>>>> unnecessarily.
>>>
>>> You can solve the general problem OR you can do what this and
>>> create more work down the line. What if I connect a MCP2518FD
>>> on SPI4? SPI5? SPI6?
>>>
>>> Konrad
>>
>> I understand the concern about supporting this on other SPI instances.
>> Moving the MCP2518FD would require a board wiring change and corresponding
>> DT updates, which could include its bandwidth requirement. On RB3Gen2,
>> it is connected to SPI3, so this patch scopes the vote to that instance.
>> Other tested SPI clients do not have KPI issues, which is why I kept
>> this change specific to the current board configuration.
> 
> But the opp-table defines the acceptable frequencies on the bus and map
> these to bandwidth and rail requirements.
> 
> Is this really a property of the particular PCB? Isn't this a property
> of kodiak itself - while the selection of which frequency to operate on
> is board specific.
> 
> Regards,
> Bjorn

Thanks for the question. The common Kodiak QUP OPP table already
describes the supported source-clock frequencies and their rail
requirements.

This change adds a QUP-core interconnect bandwidth vote specifically for
the RB3Gen2 SPI3 MCP2518FD use case. We observed a CAN throughput KPI
issue with its frequent short SPI transfers; the 100000 kBps vote reduces
Serial Engine command-dispatch latency and improves payload throughput by
approximately 38%.

We have not observed an equivalent KPI requirement for the other Kodiak
SPI instances or their currently connected peripherals. Therefore, adding
this vote to the common Kodiak QUP OPP table would raise bandwidth for all
QUP clients without a demonstrated need.

Since MCP2518FD is connected to SPI3 on RB3Gen2, the board-local SPI3 OPP
table scopes this workload-specific bandwidth requirement to that
instance.

Regards,
Viken

