Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894925;
	b=rIWGhBbWGWnKOwS7Msgdaz3bU5MjuHs0Rn6QUOSX0kzYktIQMS9IvkTIwzkn285Nf2w/
	 R69Ikw47RIXNWWwK6mimgU0tGPLS6kI+uV4PVLGTvde8NE9WROdzkg/b6CBi362siZoho
	 mhwHjVy/CKCKId54DnW8GhzsOjBW9SO2TSyoNZCBYhDBqYvDmZZQt5K+neNarvn+c2TZh
	 iN7Qh/hfMJmiCCCuXM86CJGBSXblOtVCk+ggpnBbNnBRUKQ0QgP2fNSKkREj7GJ3kHUPn
	 inwo+6EaNltloKmdA8MQ/mcc/8VKft+4UG2+z+7VlYLpt8w2g+hqI3m1t+j6XAOmxGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894925;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ARQlQ02FaMHOaTFD1N6F/jJyMG8Go1eZZH1KK+76TtY=;
	b=wwxDXPuSHhnBxDJ0QHYdP0LYamBLDm4BLnSQaCreKUltKXzisCYTqa1+1KPV7wVHApLF
	 CxhrFj0TfAvjvymPD8hpv6Bg/gxO89LslcX11XHFTVpu7emlp7LvYfnbsJ7CMdMW8TWks
	 0aRezq8wrpwnnV+tvZAmYP3eYQFAfaKbcKZdENOh+UmksBeEbASrpd0jFCk3k0bjnS02a
	 7aUmI5QEIA/uqPijEdS2GoRM945o+e9o2Eh10Qa53TSOSYMxHr70DSyb+6ukfdRDK3mIU
	 wa0AWuUbR4NRL8EFFKlfHJLvQFv6KdsIXH9c12UnNXgibLQxWTjXdo6NdePy5IipU9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="G2R/ruIH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D9fFl84H;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C7CC606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C7CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G2R/ruIH;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D9fFl84H
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7J9HG3178419
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:28:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ARQlQ02FaMHOaTFD1N6F/jJyMG8Go1eZZH1KK+76TtY=; b=G2R/ruIH0+dmkjKw
	iePbB7osz1NwTeoMsRgucQbLj+5Aw/ClguRsEZlB2n3BEeRBGDfDVjSDAe3ngv7A
	w/Qj3VkpFz6nC4s6r7l4y5qZ1iPqwRd1vrb8eeHe7fZa/Ja1HSccIKUNrxRCSk3m
	2QhKi8CuIQDTktib++72XzfiWxKLHd1reVeHJ1TGbKpDxOzBHWl1NqhZBn2FC6fj
	+Fl8nh3Yf0m40bpWJoOu9vLopN35jxZPi/t02DpZPMoSsDZFSpZuqs38Qixirf7u
	mXFti16+rBYipxajDqnDqh/Ft6RkV4ya2q1Hw3c7i98lbFGfmI7Q8OFimF07oCHF
	KbMZaw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8gfcw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:28:44 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a39a014daso23736385a.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796894924; x=1797499724; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ARQlQ02FaMHOaTFD1N6F/jJyMG8Go1eZZH1KK+76TtY=;
        b=D9fFl84HvUtB97VzQ5kgmPaMcC1t7sdi+kopdtf01UtalnUL7zdecWQL+/N5aejRco
         tNasz8quWAYrVxWdOVUpMv29cO9wtklVXWEJud+RTWdY3A4ruUdjeKmxIyVG2MgTb2DB
         T/zxUEgmRfD38CG0ty03R3AVgYuukFodipEFR7/VF0sNsT7un9F6aDt8a51Ir4EKlmXL
         FFgpqouO6tBYFF68xY20GcHUC95Q6TcJ4VZHNMFR4Aju9Og74ONeEaEZEowcfRvoMwAS
         Zj8NAdZ54MQpTj78FW2+ErnrHh0OMc1nP4QzUVdPitL04yoBXU0Hvn29m3rZf5gzhjI5
         oCOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894924; x=1797499724;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ARQlQ02FaMHOaTFD1N6F/jJyMG8Go1eZZH1KK+76TtY=;
        b=FKnBI6YEV9jz/60BvfP4ywxc+l9qmfLwThiqom9ZAQdw8wMf5hSLj+JsMc0np2aZWl
         XE441P9J/gTm15wcoix0ze1WPq12nHZGmlvtMbRUFAULJxdwbj9j9cC3BK3AY1tYM/oA
         4/bpP9yytWDqZYBObJqds7P3NSkoG77D7isa+tE8GOFIqCDkS18674sbPw0aMuqU83eI
         tgMjjliAJ7XmBVEXOL878Ur20MBP0VaX5wkybCtjXlVYKudxombryIjVtDDtZwohpglz
         3Nhl2GH+H71E1zHqfX1eK9o7CNBFvH227tQM49By9qCYjeTPvr5QD5EWhoGa4NxIJ6xb
         S0+A==
X-Forwarded-Encrypted: i=1; AL+hErE+RCZAvP0VmXB7ezCwXRsRikQwjF7uHyd+JYK6taAYuek5izobwkD3qJ1uNqk6Pd7EIlJS8k5ZfAkpuCg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0Wrj+S2utXJcFazLXo9USTDA1meqndaYYbowp/jDJPtx5ewIU
	OsxzfkNe0INU3Ii5X90qE4V0c4zbJzyQO/ssu31Zpb+0bMYN9nXBXo2L5ds5dLQsPssUgPF+ykz
	4OCoxJdV5pyMjLfNyUzzdrFvTwS6aJxmSU97kukPpJ3eRJVyc4OUigouoAK43D0i6ZlE=
X-Gm-Gg: AZFdTZfR5N2VlwCo5qW4LdfgIz1KYjrOpLAmtIsy5YAF5/g08dd+E9jSb9P8p/pkWJk
	R3jk0qf6QNcsEVIbrJge4qIR1gKGUOtrkBWw468d5sEntWVYjvoTbhPZ9iDBB/liweKkZt8iFS/
	o5VxXEBOekJT5yDE72RLw/ZZcc92j9axb8ty0oB3jiW26Z8jVRaByj9mGPjd8cwjTUuyfUtpUMy
	cJEoFuabDeNRZGmiRGGJd8i8s1NwEn0Ox6ZeTrTuCdIutiePc6HFYCu6eOoMK9N1qWn7i5NQcBn
	Wjmt9l4fgHLw09nXI59aHi1Lf8TiK6DRpzcycOWqB3uwNdjtp+F9rEuHq7aUyjv5jgqedofzE08
	1eZ7NxsyfLOXoszetlhB5IDChfx2g6VCx8/O4Hr539gNg5Hvqh3UrdZ2YEWg8emGiVxtcpn4=
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr603427985a.2.1796894923578;
        Thu, 10 Dec 2026 01:28:43 -0800 (PST)
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr603425485a.2.1796894923159;
        Thu, 10 Dec 2026 01:28:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66640960sm1551009a12.16.2026.12.10.01.28.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:28:41 -0800 (PST)
Message-ID: <994349f7-a759-49b3-9095-2faea7d1415d@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:28:37 +0100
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
Subject: Re: [PATCH v4 03/12] arm64: dts: qcom: hamoa-pmic: Enable BCL sensor
 node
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
        mfd@lists.linux.dev, Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261005-qcom-bcl-hwmon-v4-0-50b9a8c730b7@oss.qualcomm.com>
 <20261005-qcom-bcl-hwmon-v4-3-50b9a8c730b7@oss.qualcomm.com>
 <43a57f69-caa2-4943-90a5-729e0f378b21@oss.qualcomm.com>
 <3463f5b6-e498-4d06-89e7-8b0fb873f3da@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <3463f5b6-e498-4d06-89e7-8b0fb873f3da@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1a70cc cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=AW15i_MncHusRlzj4UIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: VjR-YVpP-mXxBih4lCJbhSCXNMPhR8PF
X-Proofpoint-ORIG-GUID: VjR-YVpP-mXxBih4lCJbhSCXNMPhR8PF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzNyBTYWx0ZWRfX1EMWOZ+vZLfn
 zGFxmdfl0renw8nHokqpGDMw5dXSCoPJtFEqW0Sxr5Ny5A1cmXtB4mmzWnD0m5957Q/uEbgtJei
 bIcgjuGS/8rrXeW75RMmW9ZXod2jc0ToGxAugJbHDc2bTj6bFXwZrbRABg8DMMwalC8v3KVOYnJ
 cjxoBncMcoeHthRPExXCgKqv32ng+AEUFLoPwWXsFRh8U4nU/lCFf9jdagePIb+gjRZv0y66rN5
 FNyHtqOg26CrZZ9pMT5jC1Qm9VnZUSqFo5SB7qrW7iSDHUZw9Dn+r1grLST+CDw7gUIZdHILLT4
 uWIiiJNaRY9WMJK2nHFy9hsxASaol+Tsew3C0XeDZZerGL31jpIe132NoQnk1nJm3dLQDhz5KVG
 zrTlqwvW3CpTQtK1Wz85ILgmux0lMNZiCJgaBG8QRe0vHHpaDG+ojcDdApqpVrw4UP1qhGsTmc0
 m5xPjJTmYBl2qCUUSzg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzNyBTYWx0ZWRfX+em7/aKTSE/N
 uDwfTkk8tF2BgzNJZ2LNVbTq9QFd5H6sqiMbHTbNkh58HKMaJWvFVWHBuS7o+az5Ii4gUGSHoPp
 B3/rcCivxPwqsmoO2u1pFIml28UiqEc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100037

On 11/4/26 1:40 PM, Manaf Meethalavalappu Pallikunhi wrote:
> Hi Konrad,
> 
> On 10/19/2026 8:21 PM, Konrad Dybcio wrote:
>> On 10/5/26 2:24 PM, Manaf Meethalavalappu Pallikunhi wrote:
>>> Add Battery Current Limiting (BCL) hardware monitor node for
>>> hamoa-pmic. The BCL monitors battery voltage and current, providing
>>> hardware interrupts when configurable thresholds are violated.
>>>
>>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
>>> ---
>>
>> [...]
>>
>>> @@ -674,6 +685,17 @@ smb2360_0: pmic@7 {
>>>             status = "disabled";
>>>   +        sensor@4700 {
>>
>> Is it not there on the 4 other SMB2360s?
> 
> No. The BCL peripheral is enabled only on the first SMB2360. AFAIK, the other four are used only for USB functionality.

But the hardware is surely there?

What decides that? The hardware topology? Please extend the
commit message

Konrad
