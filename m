Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284306;
	b=Y/VGDVKJmqtHlT+tLnIHt/6Uu8AxTG96HZtL47ToMAQ2hPAq3Sn46lIoc5qHWL1IxcWJ
	 7uNRsiNnpj+3YviuqZNv0pcMV3Y3r6rgZNwAkv1WqYGwp5ppFvzIwhwUtc53DK42hk8vX
	 MpXzoXvoaPn+UdSrHyElZ5vSlBEqCRrH571rBz4acyFBC5ahfoWYIEnAJZTYSTE7qHR6Q
	 /tFyKQucHw48KItZOBgztswp44xpaOWQiQyL95MGe+hoQlQGCE5vfC4HnnrSOIWNsENPS
	 xfngY+wykPMsOw+xlrI3ZWbSfSfEiiULrpjR7jR6W2WYU6bQ4qW/QYKY+70Z5cs5+EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284306;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tQ2yE5FvVoACvuTYMZKvOixHtk8lcqKyKX1cOG6rAls=;
	b=BQQj6+o0u7wGNwOO8lE4FoQWmyByDUFy6+XXERQfwyzJ414LtYsDg0n1Akb2Ghe5rZvO
	 QFVEL4tmMb+Q+pzSttjiJuVEw3m/zWPnsW6llalZPH/7ttKdOmsmVcMGB0z/23+HF+qje
	 3fy5JQsO+qtI29VJUXE46FPcACJfaXUN8eMj/mMGjNqUTJDQle6Lcd1Jv6yy2QSagOR+4
	 MAiAOegzVDeJQ7/Tscs01Zuc12XyFcPLdLKlmR5vzpIeizOOfK5/6JVKwlFACfyonGi0J
	 dfYdUYPzln8Z7H4ev9Jlnd7Jp0CmRXLhvRhSfRx38N/xB56XLRnQty0jD9VdukidnbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yh7WpsI9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hk74RlbF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ABF0606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 11:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ABF0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yh7WpsI9;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hk74RlbF
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ7anxB2476186
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 11:25:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tQ2yE5FvVoACvuTYMZKvOixHtk8lcqKyKX1cOG6rAls=; b=Yh7WpsI98cLSL8v4
	bk5Gofv7jFpuTCZx/4PNEzzIXNHLn5SQlI3Mfje4BCyRKrqYKDPqswSttk4fzXA4
	CX1NtNQ0me1B8CU+XYqJIyuW0wDl11/K4aVDORJajuUwIYLw2ALMC4r3BXrg0NCF
	px6YMjamxcaBDf1TWwbJHAFAxO/HRk6RLFZGmhvv1KJ4EwBvJImVU0fHo1IaEYPp
	aW8Epz2EFiXJpE2HL4RB1ebV+TDLIWtvENzvLhUR+QJsbRaKJuroecL6P3jb8jjY
	Knxg5bNytM+1jxHhapuxw0XUECXDXHrSOFzwzo4fdfgOAXfgpUJkt7oBtThsLkES
	Ngb60w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55ygmm6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 11:25:04 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9308eafb465so643889685a.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 03:25:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798284304; x=1798889104; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tQ2yE5FvVoACvuTYMZKvOixHtk8lcqKyKX1cOG6rAls=;
        b=hk74RlbFmkyxVMawMQpPU4xHi55ejcZvMFeiadevBzeR4a38FY91HbZCnNUrc9XaLG
         WiZRxazxpIUkjmQbYfU70MAOuMLA0k+dW4KbkzFjbPGvEw9m57NJ1BUW1WH6uvfUc9xe
         vljndVjWsq8P+PBLuo1GemkvxdCBOZGzI+PKAD5+DnL4xcjfJrza+85rsv3uHDzk700R
         9nA0x+of/Vjb/EvlXWApdujKe1IUZ6cNAzbO2jFuKiGggYS8W8jV91gO8yRS+t+eyQE1
         R0/Tc98RqPnihwP6KaY6wJGhZ1CKVXh8ddMAe241j85Iq9ixWm/LjDxyOujzc6rrMJwM
         AWrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798284304; x=1798889104;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tQ2yE5FvVoACvuTYMZKvOixHtk8lcqKyKX1cOG6rAls=;
        b=wbkU/w/ot7hawi+A8q3gQDCW+gsD+wE7cxLiujvYfJgCsWL8sNc0LOo2640cZAfSbS
         /jlJyJtS12YSV3HihojYmSExRnTarN9Iz9sacueGTqHiR+Qly8uYeU5YBG3rmOdNI8Jj
         QXAeVgasVIQgIpiV/VQJaHE1uR5evHpnU8oKTTofoq6MHay0rIrsKv1MWMrzstcw8vMW
         Ej4Gu2gdG+GEDcSmzBj2y8LCHcy84n4rlFQBhzKASKtV7G9pu2hrOInq/FI7Hfkg0YlQ
         9JKWghWQLZ6hZ1FFTR/HvKNHe8KFkR7G0qgTK3Vi5mc957gcLdXPbBQdNHsbaMsv4Vhx
         vn0w==
X-Forwarded-Encrypted: i=1; AL+hErF7GReKvW+7vctmoAnsv3dBW4EykbwhODE9+otZqrxPVU4PM55BrIT9lNSrBQUCF0gF8k8MQ/AeB3Syp3A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlnZ5Kj14aiHpdDAeshsZ3OwWxhqdSFb3NGj/8i0kUkApyKhte
	cEv55NULUA54HB46ixifssA7kII/XY7fNkdfTT+d2kXiFyIN8SULQmnYp7uEV+YoObLtnj66Qg/
	SoH0JkDlW8N6t7pFGEzC8Rh7lg/WL8DNzL/KHILA5oi66VHh7/iiBwroqzvZm+KKZJZ8=
X-Gm-Gg: AZFdTZf0OQiv9tx0YpqEd92gKHKm4bKP/X7ciBBkUlpGybHbWwhceeNDD12K6qjE35y
	Km+ube+obEOtm39haoNVns+LGrcVpiLzqyF+oiogY4QrIdwXSWhcaZs+aekB0eS9lhRkghR8sib
	z74lJQmnDpD2Lvb7fR2g4WGVzSz3YN0J2zJ77h9onjaTJs2IV5ZwLPbCJkLD0STp1JM87T3CVod
	xkrnkx6pAHzXKbyoLOgsnECFRjMlPjnxTS+0MRoQTnhcfyRx7ydtgw/Q8YvVSat0pGDLBvhNFQt
	oJ65b/gZ3xvE0D0NQRgBA32+I0+N3baykxDflXVYTDvuxwnkX4rLpvgwcFmEozTd1ZvbVycGdWn
	OKmjZ9xXLC7rr1jgvNcZaJpW1zo5KXvvm8zHCA/lEJL+qJNUxUv/kJ87QzRYhaVzFo7r3JSGclU
	PHEV5R3Ldf7Sd0kv1Gll/KmlATw6DhzCxC05Q4ZRurJO5iYw==
X-Received: by 2002:a05:620a:408f:b0:957:74ac:16f4 with SMTP id af79cd13be357-95774ac26d9mr1982948685a.78.1798284303594;
        Sat, 26 Dec 2026 03:25:03 -0800 (PST)
X-Received: by 2002:a05:620a:408f:b0:957:74ac:16f4 with SMTP id af79cd13be357-95774ac26d9mr1982944685a.78.1798284303114;
        Sat, 26 Dec 2026 03:25:03 -0800 (PST)
Received: from ?IPV6:2a05:6e02:1041:c10:f8bd:c006:5314:1901? ([2a05:6e02:1041:c10:f8bd:c006:5314:1901])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm514432575e9.15.2026.12.26.03.25.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 03:25:02 -0800 (PST)
Message-ID: <5864ed50-5359-4e02-bdf1-a158305da7a6@oss.qualcomm.com>
Date: Sat, 26 Dec 2026 12:25:01 +0100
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
Subject: Re: [PATCH] thermal/drivers/tegra-bpmp: cancel update work on remove
To: Alexander Gerasiov <gerasiov@avride.ai>, congnt264@gmail.com
Cc: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Thierry Reding
 <thierry.reding@kernel.org>,
        Jonathan Hunter <jonathanh@nvidia.com>,
        Mikko Perttunen <mperttunen@nvidia.com>, Fan Wu <fanwu01@zju.edu.cn>,
        Song Li <songl@zju.edu.cn>, linux-pm@vger.kernel.org,
        linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261225123558.944660-1-congnt264@gmail.com>
 <20261225163434.1344057-1-gerasiov@avride.ai>
Content-Language: en-US
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
In-Reply-To: <20261225163434.1344057-1-gerasiov@avride.ai>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA0NSBTYWx0ZWRfXzZQOS7hjuRUZ
 uBSbxeLoPG5N8dDsnXOLP4GQ8UcMrgPpwnYI26YbANk8BuRzOwvfgAIseOuXEWelPeFcL7LJjK3
 1daxMRiQZA4/5wbMY64/cB9Ra/LWE0s=
X-Proofpoint-ORIG-GUID: 5_EVAXw_eluKgY5pxE7grWYCK1uSVCWq
X-Proofpoint-GUID: 5_EVAXw_eluKgY5pxE7grWYCK1uSVCWq
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b2fa410 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=2xWBe_leTdJ0asSSGF4A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA0NSBTYWx0ZWRfXy/6CgXa6FfHU
 +buiMFJ/w9Mm1oA6qFmT7olNbz+TnHEpS6TU7BL87+uomT1s1iV8qX8BZ+tey1UlbL28BB6jQ1x
 4PrN/QpN2hdnWWQAS9FkZwRc8RjaGAtk/5g8AFmzXe+lXRhv8ZbNx4pO/TiDJkpzL4e9R/K2who
 bUH3aJCDEVnys4q7ANhUapaVmjTlUJpzEy10WxjyYLw5bhQc+gw6VwjuiKtRRSmAjjcQCVdBnbJ
 ed0zFINs1fBFhxq8QPEPciNf+dVw8502o0S9hwbTMi4nSkgM4ojcaEHkrfA8VHGXA/efKCrKBDf
 7U+Ovpxo54wzDpAzqWJObHWjkH5c9Hatin9si8SA6GT2QBVH/Asr23jU5rYBCAsi8IzftZbF6Ds
 ENX/k8/Zy+0dbWlFFVMYhxztWSCYZ+Z8c818NuSq07ML73Fam6YvoplX5KM82OwXRRvGMzSTIKh
 A+EvMrKgLOCALTuNDsw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1015 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260045


Hi Alexander,

thanks for the heads up

On 12/25/26 17:34, Alexander Gerasiov wrote:
> On Fri, 25 Dec 2026 19:35:58 +0700, Cong Nguyen wrote:
>> Cancel each zone's tz_device_update_work after tegra_bpmp_free_mrq().
> 
> Fan Wu sent a functionally identical fix in September. I found no
> replies to it in Patchwork, and it is not in mainline or linux-next:
> 
> https://lore.kernel.org/all/20260909152505.712508-1-fanwu01@zju.edu.cn/
> 
> That version also has "Cc: stable@vger.kernel.org". Rafael, Daniel,
> could you please pick up one of the two?

If the patch was ignored it is because it did not get the maintainers 
review. We can take the decision to pick a fix without maintainer 
blessing if it is trivial.

As the driver is explicitly mentioned in the MAINTAINER file, it is 
better if Thierry or Johnathan can give their a-b | r-b

But I'll consider to pick the fix when 7.5-rc1 is out with or without 
maintainers' tag

> I can reproduce the bug with a KUnit test on UML with KASAN, on 7.3.10.
> The test runs the real driver and thermal core against a fake BPMP. It
> keeps the trip work pending on a blocked workqueue, removes the device
> and then unblocks the queue. Without the fix, the workqueue code and
> then the driver access the freed zone. The report from the driver
> (shortened):
> 
>    BUG: KASAN: slab-use-after-free in tz_device_update_work_fn+0x8b/0x90
>    Read of size 8 at addr 0000000061e63440 by task kworker/u4:0/7
>    Workqueue: tegra-bpmp-thermal-test tz_device_update_work_fn
>    Call Trace:
>     tz_device_update_work_fn+0x8b/0x90
>     process_one_work+0x6c4/0xf50
>     worker_thread+0x51d/0x10c0
>     kthread+0x36e/0x560
>     new_thread_handler+0xce/0x130
> 
> With either patch applied the work does not run after remove, and there
> are no KASAN reports. I have not tested this on Tegra hardware.
> 
> Tested-by: Alexander Gerasiov <gerasiov@avride.ai> # KUnit on UML
> 
> Regards,
> Alexander

