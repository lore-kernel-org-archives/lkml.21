Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799827;
	b=hr/bz/6dFrZew5AJ7CS7V3OMwV2nHSszc3OC7qcynQGU0+HONamT4CN4R9QdXCpPx3xK
	 s3tLNjtkwoWh+sp/idXqEjRdvk0m3Gbpz98pILW4IZPmDqMvEQaiIgNGn+WBWIMc03y0A
	 6eMwQ4DPjq+UvJqVr6GLXm8kHZM1Be3RY5vcqzY9i+SfQbmZpH6RXwGnayZwxRXW3GM86
	 fhEYUmQySdrP1Mx+Fe83Ov2LDNeoT7g81mpnQRiNWnVfNjvgNFKsYgLE2YV+eiO7SLBJh
	 2yzz4W5j/Bm+6h7GEKJEpS16l3zDzOxUzfNiaSj/PGCFob+zrnUQ+IX1qQFEMGwg4og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799827;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=kOTmJGgde/fSq6/YRkfO89FmO8+yAUOMM2UAxWMTPMM=;
	b=o/qpAJAl1opGZzPIQVFZGni6iY/TUE88hhKbyIADlJTlGkWBIoNFgwe3HSUISHfd/hLZ
	 q36JWtnw/rxhjVJ0DOyOXj4WWb3xyqBHEN0IDLdH9hX5NgIrdlaRrlz/GQW5Tt1bGDEcu
	 J9f1O6//Fw7Qxq+O6n1CycCC1OOgxaZbbSNNQBRFNwHkoG0ps/89xP990XIbudpQ4HN5+
	 +mbU7mfIa48VcFggG4t8d5BYTvEQTgofc4lC1Kfw5od2j5HSXCs+HcLLyzqNrStjYQush
	 dMzuAV4GhRJjb8nUASLw0nqmVbAA6cqKj6f6NDpiTv3Hc2ozPPLvGvebUhunWpII80Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KUI5X0Rp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JFVWTCP5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC2B606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FC2B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KUI5X0Rp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JFVWTCP5
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94Ivc72796151
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 07:03:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kOTmJGgde/fSq6/YRkfO89FmO8+yAUOMM2UAxWMTPMM=; b=KUI5X0RpnL1579TX
	PQ5+Fwogxzk7nS4DkAkGeXnkfaBN4DE1pBpHtsBVeyAGAHmkgZ8C9WiH+6ucPrLA
	QRK4d9e3kJb5lBvgqRWsJx30c6psc+iqOsgT8Md05MlFdYckyPmMzWLQmWa5/Mj7
	y2QAyw40axdS+PgIP4/D+a7eBkCSk6kIZWLAjcKYjFqMr23NqLSUp1dXaFuUhV7N
	r2aotNzlhiuNjt7HfHcTJWnAVHOC4MMMzeTKBoBDSiH0jx7V5FZ/CO5Ydj/WJeLp
	jotya/9Z/Xndfp2fjBugDhX8byijQPBztbkrpHFagXEcggRtCxJ2rDyqBNH902A2
	T1WMPg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv2cmg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:03:46 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41f4ca1bfso635068a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796799826; x=1797404626; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kOTmJGgde/fSq6/YRkfO89FmO8+yAUOMM2UAxWMTPMM=;
        b=JFVWTCP5wuvAWdLFYreMtzBH3EhBUOtqIoxEzwVoerg6KiOTfoUsqYIsgdJArwXhIh
         03pmoMpgR+byUaO6cMDio8/R8GL8zutGWGeOip1zeZ5/VcrXuinHOgRULFMz/q4fLb5e
         F2I8GHO6cTZkR41p7JxRyJq2RUwBvnKGw4NIT6zq9pe1xB1jzx3efm/9njw9fzBq9vD/
         m4DJq6JSi/7evXnDNWvTyF6hh4JKzXmoUgSQ88cZ1cULe0VHZLvdVzZ7V8W6HptqvnPJ
         WMpCDg7gK+rfOmzO8QmBnV+BT9V/Sq8vSqhMB3cQypoS6O05xjEgx/BwYJYSpGODjOLD
         xF5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796799826; x=1797404626;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kOTmJGgde/fSq6/YRkfO89FmO8+yAUOMM2UAxWMTPMM=;
        b=GPqi4YD2f0KKuT4C6ln1GSL0h3wLKyHi/rpe2cXuW8rqkkilPZPzoe2GRzH/EVJYyC
         y418SvQySTw+xPkgQLRtw/V0CWCiyq7r6V/TqGd9Ddw2rS+DRTX0YRclHuQkCQnAF6Az
         EIKBLo9Z1xyThUcLUVuRppd4+6YMGSIP0C1EqbyOd/oKwJOwF0MwU09gL/iAC+rDY4cW
         6kYDOBCk4Y+Mf17Up6qrQOC5kFVT9FWXIkXBEjl8T/5x0R6nxVtGup1iw2/Ni8xE3D8n
         hshFJuf5IPt3+Gk/Kir3yuMLqZsstR68//K/LQRWHJ8hEWrX+Xw/ACb5cAUVIHAIpdJ4
         ieRg==
X-Forwarded-Encrypted: i=1; AL+hErHMEPZrc63xqRsYUQ42u54pwJV8C9wq/wNfTxLItiHlQJYW7FLiwD6QUvXkNwvfS3VwUNSdg5CcJ9+o70I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdakEwUYqOHldV2t/ECKw0f2A8Kkc6ThzarAU9CzNXcvpJFOoO
	zUp4r9NMZ50lAtbsO/IvuRWAp0BJ66LtwAvh0sop5xL+ajCHRPK+tFsF+qhdAmf5AIqZ/y49Aa3
	Ls4mcvR08jjHmAmUj8RXEiwSTrXkcDy8DwwD0V4MhXA2VP33TkrrtasusQ3rWXqjmbI8=
X-Gm-Gg: AZFdTZeu7+IzvftMqKVet8ftOqW1taIYLqnQYWKRqVnzEr/QdQtiVetrJUtew17j0Eh
	oaGfwHcEiaLuS5tMleb3v97wKMw4nzLCzqSLaKqmwfpquZZpSJaO6egPsxVlLo7mQvLjkF54iQx
	wnoIa0xuSNn38IAxBdkZccT9glq10dG89RskieSHLPm6PDKaQ97Nxz2DporRLSxtzmF0xTB4qhn
	TJhs3MdGi3PUrdTZkmaT5PQKFVETvJPSVI21cR+6nIq2nI0DIVt1kw2UMyd5c8GDDyedkZNTljy
	X1WvPPfGy99ydY3MsLEZhqVK5mc5V1qCnzyZJOgMwqMqggLhWzoSWG/dNOMe47Htl8AagkvG5gK
	DelWpCRrseSBHmH7PzYQHSXw/HsxGDZVwSJGVTpDMZVVazP3C6stKa3xNnRMS7z50+Y5OSWN9cg
	==
X-Received: by 2002:a17:90b:4c52:b0:3b4:c9f8:abce with SMTP id 98e67ed59e1d1-3b86f3d13a2mr2267212a91.35.1796799825641;
        Tue, 08 Dec 2026 23:03:45 -0800 (PST)
X-Received: by 2002:a17:90b:4c52:b0:3b4:c9f8:abce with SMTP id 98e67ed59e1d1-3b86f3d13a2mr2267170a91.35.1796799825148;
        Tue, 08 Dec 2026 23:03:45 -0800 (PST)
Received: from [10.204.78.80] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0c9fesm808416a91.4.2026.12.08.23.03.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 23:03:44 -0800 (PST)
Message-ID: <1a0b5d95-3d48-43b7-a0be-2f7522ea839f@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 12:33:38 +0530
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
Subject: Re: [PATCH] drm/msm/dp: Skip IRQ_HPD handling when PHY is off
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        robin.clark@oss.qualcomm.com, lumag@kernel.org,
        abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
        marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
        quic_riteshk@quicinc.com, quic_vproddut@quicinc.com,
        quic_mkuntuma@quicinc.com, mahadevan.p@oss.qualcomm.com,
        saurabh.anand@oss.qualcomm.com, yongxing.mou@oss.qualcomm.com
References: <20261127072055.2144407-1-naidu.nama@oss.qualcomm.com>
 <b041e147-e27a-4080-9585-df99ae2b64cb@oss.qualcomm.com>
Content-Language: en-US
From: Naidu Nama <naidu.nama@oss.qualcomm.com>
In-Reply-To: <b041e147-e27a-4080-9585-df99ae2b64cb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: jYJKL8MTBIbU4NVWP3FciHJucItgum-a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX9HavT08anmB2
 cuhItHN/kToaDMqiyu3cFEEx9O7BHwCT9PUhMpuL2A+o5asJ4ZU9sQvRl+/3SbvUtTdhEI0EyxT
 WCsQsZkkedgNvEmTHrH+fcuBTvxVAI8dJHSIaxRCa5w3DxHaT/PXTaPaN/X2R8VKl3PSDGwKC0J
 XCmyxK27fqWbpWOGhdHS1uHS/eeA+7nPqqBh2SCutN5kF5+33Y9HIcdu33n45kHh+HcKQ2jfZWh
 WoFQ4OZukoh29R32Smy1MTQHqP8CbUw7MErVOcu2V9QnJhzY0TAgQ6huHE/VXUFp2PleB1OYhQ4
 CJMwwlYdBUxCipy986oAPsEr5qGp5YxaMyZeBCqwtxlztk/tEjC8SvWXX7nfS397x9nlcy+6lln
 CnlkQBZdSWrp+cuRAXTprfeAq+3A/M65FE2CvvOlsvTWMv84jyop9MXf9IDZhR+8WMWkopbFWs1
 RbGo1VsJYyEHlfjlkRg==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b18fd52 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=ZOSiu7E6OmFIafZOK2AA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=iS9zxrgQBfv6-_F4QbHw:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: jYJKL8MTBIbU4NVWP3FciHJucItgum-a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX5dhicJ8zaj5W
 PyBoA+7qD9qyBu1rTCegL40bnP4nxhVRqgRMvDxO/acDOEDpXEMrksqhEPn9qPEvRm+3yqQtgaI
 YolFSdCU/Qh5zKqPa1J0ZTtig3mXOqk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090024


On 07-12-2026 18:26, Konrad Dybcio wrote:
> On 11/27/26 8:20 AM, naidu nama wrote:
>> When DP is plugged, IRQ_HPD is delivered when PHY is in uninitialized
>> state, In this case avoid runtime-resuming the controller and
>> attempting AUX access for an already-plugged, while the
>> PHY is uninitialized state.
> I'm having trouble parsing this. I think I understand what you
> mean, but I think the message can use some more clarity.
>
> Also, sashiko has a number of concerns
>
> https://sashiko.dev/#/patchset/20261127072055.2144407-1-naidu.nama@oss.qualcomm.com

I will address the commit message and sashiko concern in next version.

> Konrad
