Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428626;
	b=k9HZXmswS8diN+xcflQBKhp74tjKOYi5OMqe9MUOYhq03II9z4NgHZNwY1SlDWyVd7NV
	 oWU5HfcScOkiNqLsuUaV7gO2D7QW9FgUZL1kMwDlA4dYvE31Ou0AQthpriMJY6LGjPJXX
	 0honSDyFQ8vVt9rPkR2wmWCYZO6IsDDMrQgeWTQUPn0qqZfOWLgnhGvZRW1673/tTGLiR
	 825BRNQLbUPaLKs7v6VdijFwu9dtWhM9dYr9nDKY22gpxwQhv6ljLRC+YQTOuBICskcT2
	 qYWlrdMdhRetMF9uvdkZzaO3x/y1yyrLZliDLN9grwo+KeO4D660q6VLVkb/ZawBicg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428626;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MWCEXKU47hWC6tPVzlZZJtxsne4x5Z4hHKBz+KuzX2I=;
	b=O4fBFhf2E6niNPOjlMsofTGEKi+tPYEaZMb0MixujM2n0DeaLbBgHQQf4kmAYZALyjex
	 1NxEyF51v6RkZDrCYApOwcKekBfiNEFdXB0VtXx9dc3oUSWaaASi4XjaqF0x0usseSakA
	 9hk5GoGh8AHFWwFcOzS4CimaDP9JBu60QylT0PwZ9uGYiOw2U0Ww1vnxzK6ym6x/2M4HO
	 c7BqjvOd41TuhBjvNYgewg7eZIplBnrsdtyJ4nC5VBEa5XivAujcYWtLm/0VPxK0i6JuT
	 k1LdNJd28WuI83/gDUBZ6XtfvGSFB74PMZ7K6uRpKZ/wys5rZ3XqF0QGuexey/h3isQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ctn2HQTb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HPzNx0ah;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E735606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E735606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ctn2HQTb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HPzNx0ah
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbLCq2331257
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:43:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MWCEXKU47hWC6tPVzlZZJtxsne4x5Z4hHKBz+KuzX2I=; b=Ctn2HQTbjvlUeBZt
	zrMgOZDfRG3VrQa04zdG4mrUlWxovaCnqCfnnemaB435No+ckNyw4v1wLYmXH12F
	FFWgMg85k/eRANjo+96rjlQrBVxmcc4n9D9sjwy5717DwGASfK1rkYBPC1Bi9Bwm
	ctW+UQfSmfRfjlGYDmcY/ResQSFdCUnHr/WLCcd/wz9flpC8rdrsozBrSCltWVUM
	p2nbcssCq+vubKJgI1DgUq68zO01nsFfSsdvhhlKdV6flLxyZLm1gxcY5YjtNggg
	4u/QJ2Rj8ao92l/SKGIznqmbteUH6XwTCphkydlHhsY4v+KbWh3ql1DkuRHME1Sx
	RYGbuw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn5415c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:43:44 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f01caa8ab9so3482385ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797428624; x=1798033424; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MWCEXKU47hWC6tPVzlZZJtxsne4x5Z4hHKBz+KuzX2I=;
        b=HPzNx0ahf8FMp60bEU6S7yYBvtQVllr0KVw/ckbfW9HDLHmhAcWSzT2FtGp9GGs2IX
         XG7gzzHihwj4WZwBIVyNw0S7ECorkSRUMkNUk6yHGMhxcQgttV+5SZunKTYV6mZX51Fg
         5UTcFyvIWoov18LxfQwGOpdwuNEgbc8J+xYG2N8szgCl3MKqPWFQEtYsdBtUcT2c7mOj
         UX9XP06mVvyYzdcF02PzvpZHJnSq/39XS4ylMT6E7b0GsyoZWpGlSm1ZGcpimJrmVydg
         QM40mJK5564Hy+9M8WJwfoXas3KNGAgI4hVeu6uclbxb7RUBYk8pnVuMIcEXhfPnIH0C
         XnBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428624; x=1798033424;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MWCEXKU47hWC6tPVzlZZJtxsne4x5Z4hHKBz+KuzX2I=;
        b=ylcLGWt79adYtYzMsa6CDxZoQfsSkCwKHWGoUG4lS/PBFq7q2vAVHFtNgoHR/ltPoh
         c039uVNFpIf1XosJjHNBAqFoV+WcoTCG9bZ0+403cRCBdoy3zTnrPy2HP8FVknXGhJu8
         8nbyZB8kheesxdEnxMvyOAddIkez5OXhzRsTjXesI+KXa2eJS76PZC5jKVMOTB/FKnbY
         CxHFj492CTmJtu2uEkDuHb8LbOMioB9EZnXfoQFO3RfBkERHAh+a7WstRqRcWtO1RXNA
         vM6QhzwXdsNLOu3Rp36dZr3fQUmGwhEtraLRcilLxrgHo7l5/950PsGtzyHscpPkbyW+
         JdPw==
X-Forwarded-Encrypted: i=1; AL+hErHQpbl+LI9DOuqZT3p/4rcRKW8X/eM7ji3h1EMT16UP2WRk61ZbiRXIx+cZBHTeF2ATLplfmxJZ+ODEgs0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLuizUkuPmis5KzvcxeUlQYjcDSNOnwALJG8OiXkl91yUwggao
	iO/8HFZC2ucS5AlKeSDUO1IxY9GOQsfBV9yPt4DWKxSG4JwD1ORMOPv9w2Sz5a7nP88d01IlESe
	6IzgzDop6w/QgmDCHeQ4U7IEBugD3njGFwQJzBe/HUlvd65BS0fbUeY6iDPpxx0d/cyM=
X-Gm-Gg: AZFdTZfKz3Krl10du4yvP29Zr7ksADnu6MlLIogfzbppGQITYKSjkxkQF37q6HzgKkJ
	qr6yVt0c//4uiPEbH3IcOsi2BISAt/26JC2EzNXAlMNQEZrBPQbZKNHYmE/w8WGojP7i1tWQw2/
	+2JJMPZ0RLNuAyzrXqCqEixmMkN4/2GSadjpzt30RYDDhinE8I+zjLyGDxog4x6LFd5CUcEZq4i
	YTVmD5udjizzNf5Px32p98EJGbyrn/6RHpXEQ1UWvpzkyxIw8M2Ig6udThha5Rd+OdkvgafnFQC
	Sb1Vh6/NjsJn2/mAEF5RZRONM8FA7SRcAUmXqq0yRi7abYhamDaR2c+7Wodk/WYcyD3GX7v8K07
	JKXlBok4my6mwsAPLWT7xgwDqJWOzT9HCvvMBJp1iYMABX4xqOfiehOfkEk2Rvya2c/3Dl5w58u
	Im2djHXl6JICsw1sKR5XeehXpIbBZfwhg1b0XJtstMe1hvqKUPals518u4VFJa1Fyt1X6TjX4Nk
	+M=
X-Received: by 2002:a17:903:2cf:b0:2dd:b95a:e1db with SMTP id d9443c01a7336-2f51f245806mr39749635ad.3.1797428623713;
        Wed, 16 Dec 2026 05:43:43 -0800 (PST)
X-Received: by 2002:a17:903:2cf:b0:2dd:b95a:e1db with SMTP id d9443c01a7336-2f51f245806mr39749175ad.3.1797428623247;
        Wed, 16 Dec 2026 05:43:43 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509ba4d97sm47623305ad.52.2026.12.16.05.43.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:43:42 -0800 (PST)
Message-ID: <40820567-6b02-4060-b161-e2017e5227c6@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 19:13:37 +0530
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
Subject: Re: [PATCH 4/7] arm64: dts: qcom: monaco: Move pinctrl states into
 monaco-embedded.dtsi
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
 <20261216-monaco-gearvm-dts-v1-4-39a5230075c0@oss.qualcomm.com>
 <34d91dae-214f-4937-baac-c64d2ad766cf@kernel.org>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <34d91dae-214f-4937-baac-c64d2ad766cf@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: ckf2u7Bcbjqngcs4InP6SP1scABlAI3v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX+ZU7GJ6K1O99
 Sx4hpjbBDSKvArqJluafsQWh2noi/w2FtLbw+Tan1S3T9GzJ28Exg5YUhWA+dnkw53+drMEHFNH
 wWql86K+ADDWcfNowE2JRRIIvIIoIdo=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b229590 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=QCeKszHkVpQPmCEfrlQA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfXwQK1MbZZpd4P
 mdJMqU36OIbG6V16Tg91Ha6Kd47Z0zyeYSyKqFZhUKyKnlQR/IerXh4oAEWVGOIquXI9wguMK/b
 lfp8rlDStMy1bUo/SVK9s1n3JPUnnj2S4vdZF/pIE+jAiqSXOza+LAWA2B4Vrvnh6nO1GE2IL15
 7Ln6uA26bPZkx6FKBjNBPqEmXOQk9UuKZm6Vxeq6mwJSPbYeod48/V+djGvScvKYg+Hlojpfjj0
 qxbl1d/2S8D/Py5SmAWXPs6yXhVaEax2dBRqfmoArSoJjQHPWgMX+8yBUNaW1MqSd8Qas1G+zo8
 76REo9ip/fOJy37RvsnNWi46krQy2EN4PQaaILeDrjE66+rV6e3xivJwwQvTz51jpSNc1sxVU3T
 zw3erFny70wWCiO4QJeI9JsCxilkZEkpBUR9liY5Go/CsJnki36Kvx0tEafc7bIf1CP21DlwZSs
 RXrrRTOmGz02wdUyFHA==
X-Proofpoint-ORIG-GUID: ckf2u7Bcbjqngcs4InP6SP1scABlAI3v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160054



On 12/16/2026 1:31 PM, Krzysztof Kozlowski wrote:
> On 16/12/2026 08:49, Ninad Naik wrote:
>> monaco.dtsi is going to be the base device tree shared by both Monaco
>> variants. Move the pinctrl states into monaco-embedded.dtsi, as only the
>> Embedded variant uses them.
> 
> Why? Explain reasons behind.
> 
The SA7255P DT has no pinctrl properties and no pin states at all, and
the LPASS pin controller is disabled there, so none of these pin states
is used on SA7255P. They are used only on QCS8300, by the QCS8300
boards, and by nodes whose pinctrl properties move to
monaco-embedded.dtsi in the next patch. I will explain this in the
commit message.

>>
>> No functional change.
>>
>> Co-developed-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
>> ---
>>  arch/arm64/boot/dts/qcom/monaco-embedded.dtsi | 990 ++++++++++++++++++++++++++
>>  arch/arm64/boot/dts/qcom/monaco.dtsi          | 986 -------------------------
>>  2 files changed, 990 insertions(+), 986 deletions(-)
> 
> 
> So you previous commit was complete no-op. Don't do such commits. The
> point is not to create as much as empty commits (non-functional) as
> possible.
> 
Ack, responded in this regards to 3/7.
> Use proper format patch arguments to detect the rename.
> 
Ack.

Thanks,
Ninad
> Best regards,
> Krzysztof

