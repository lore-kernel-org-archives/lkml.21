Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891475;
	b=r4OufMgy8KIGzEqsrhY0G9qUq9uRFLlBUuBNAAHlRNYAnuZtr1hxOwWw9NPjyGnymAEP
	 vcA1LqjboQ1eB+MY86cLKTfXXAajX/GmPABDs8FBbGF7UFE0MTpW945pMlXx3o65VFlQV
	 ztLSTl5vEQ2oejKhzmEn7Pj+9DoGcOdzX9rkFgXuOS9rmkVQH5RR52n3pqeR0d0dNJJXY
	 sFnqTT3VUUebOBJDHyq1ElbR4xtE0zr8HMuzjE1It12w7qbDl4yWqkfYlQRjMq6QRmo54
	 Vdc0eU8DUU3+BVHRCTrcEZw1hnqa4JgTl+Ey5ZmAJ9WMqvDpYKPlCxvNrLeRtDiotiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891475;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KSaOfve6jobmeslG8jW1am61LQDiFgM1TsE4twBdIGs=;
	b=fMu+QNQWLBh80Karx7cmA0R03FJyFWRoALoqhA2dfKUAa21aN3jEvQOKKLDxuiIxwlDo
	 LDJYE5aTOjYO8lIP8olHlfrPxFfpEgSey6Tc3vOw6bLwkqv9yDmU8nNZufpX19/y9rGgS
	 PM8sMZf9aNnll3QsF8EWiXegL71JRannngzsbJlh0oz/bLQlR4fJfIlvFEcpKlmUGMwGN
	 ryDdvWSyVulen757MYqMLey9TfvZv7Lst6YEc+UhvL6SWa+ERP+lv/rh6xgZfVJ1oIkfg
	 n/l6SmGjfxKYzKsZX4LFpZrAVxURBZsNdeE7oOINUnr6IR38uS92eSJOJjjMCiSSf7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IXpt7t7p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GdcvoLH+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C23606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C23606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IXpt7t7p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GdcvoLH+
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA3nZrD3562441
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:31:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KSaOfve6jobmeslG8jW1am61LQDiFgM1TsE4twBdIGs=; b=IXpt7t7pGWAkphCC
	yPOKk0KsX31rVmmLH6Y1rdH7meFT+mqN4s00GNerSHjRiyaQkeECF9pVr4YSfOKk
	ENCYdNpkOrB0QEVD3MyeaQ/JYjeQkE5+Yd+WjOvfXCX7B/DdW6eFvWZw3bc0n2rx
	EpRvQlWHfyceOKkpQMowb38GWGaeZtzSa8Y3MAe7NupUJIA9CFCdEWpI1CocNRrs
	4S6CSdAnoEF6gWy3nuNXRWtEpd629C9Dv+CeHyzwei3OliatX06bdCCNk4r/8qNH
	Zlood9GhghmGe6bV9OWXj+uz0i7hnzXeZXywLKA8Zy94bYkf8YxsCEtpZm58QaM1
	8+olcA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbpte8h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:31:13 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e3d18c5d8bso632974b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:31:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796891473; x=1797496273; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KSaOfve6jobmeslG8jW1am61LQDiFgM1TsE4twBdIGs=;
        b=GdcvoLH+LPlVgCZ6re89+sHgqhsr47cnZhqfPSLtzJAUOU/3EZdjNt96peQrUmXrAm
         OY4uI1KdXmi7XmH0nRGaeRSMjCPCxAOZUnvhVVSO1I+B3r7LOle94wIFy/kmimblbGuh
         doFXlibceMV7K03bocioEul2meTkFIaq1nkwsz8XXf3DDWWl2KNVoUct3Zq/qJrW5ls6
         nV85QrDc0QrgWicruy/DM2yeT3wvLxU3+gW7BftrmxH4kFFWCQoAROK8Dd59hyRO1400
         TiZ0r3/eNhChv7Ikut7q/OLYhCBnD+d+ZZFZGKzhfy9x8EEam9az+55oTkiKt/zTZ5fp
         0aXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891473; x=1797496273;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KSaOfve6jobmeslG8jW1am61LQDiFgM1TsE4twBdIGs=;
        b=QPuTN48BBX+ofKygzRUXwHG5/kxaY3MjpGOoTtN1Rfw9fC5lpp+PUfWDWuLXxsG0uk
         /M9O21AuNjB4zpUYjGaGk1xvcJ33vSrFgKCf9s20kJiwlCWnVi9CN8t33VYgXO+t0SJc
         l78LuS5JUtNrR+I8kubC57Dklv/X/aZ4u+hRxdDzr3domEeQZN5O69VBLWCG8C5Dn9v6
         os52hlwvN6+//B8O2pdFBN4hd73AsxAu6mj322HqjsnjxntzKQbY+sb58Jr8hApIomLx
         3VfZ94SV7Sc8LWtA9Tq0Y6eFVO9UzPaErSOyxd5BWnIYtwcFaUGSD6VEGR6ieuBc3ebs
         niwQ==
X-Gm-Message-State: AB4q+uHEqSP5EEybuvpqWtQ+glNB/mgFtHlCUAzcAGuxP4Q+OfG09D6t
	mafh72anX0rjpVsEan5VE4ATf3s/xD2XRCS4uVgYdxl+QyQ47HrL+gM7Mrrzw9/nIA3Y+3YVKwr
	rrbSpJ32HoNVN7IFNV1hZkt8IzbrLshPWkfl2v52Di0hT4jKVV+sYmzzjMX9GZCN5O/E=
X-Gm-Gg: AZFdTZe3b9PWJ/rnckDmZsoa0He5IcoM5a5KC2uXKcxb6ehx+J1RY8o2WqZz09QKqMg
	FaHbQYYhL5sqhz2lQmuttBTvA/sUjErs5rM//pnJGVj01BK/UvxpB867JDDeWhH+P6KpLAC8vSN
	Nm7KT9gvC+uZwR3aV/6lZ4VRdhJBlC/qDrbvXnKj9ockM8/nPTi4NVIcHrLPOw/FpTkxaFI4wkk
	RKituQtC3AgTXx8QV9mJh2Ss5YENu0CrIEBDLcpawvoOx1TEh1aZzL/TtIzJ48zA7ibZbKHZMt6
	tFcQcqqV3lXjYhXb9fhyTirCvyX1yddzj+DV1zGO7V0Pk1iDer/QFcoe82E93z+MyHzL1Bg0++5
	f48Z1DSbkc3SMIy+y2ziJgA89FMt1qwwx5prgKz432RPpdrCcV4/bFQruXJ+ot5fwpzqooN+Cui
	RKcjs=
X-Received: by 2002:a05:6a00:4b52:b0:8e3:f90a:7b8b with SMTP id d2e1a72fcca58-8e4fb9a4885mr5326758b3a.23.1796891472987;
        Thu, 10 Dec 2026 00:31:12 -0800 (PST)
X-Received: by 2002:a05:6a00:4b52:b0:8e3:f90a:7b8b with SMTP id d2e1a72fcca58-8e4fb9a4885mr5326737b3a.23.1796891472394;
        Thu, 10 Dec 2026 00:31:12 -0800 (PST)
Received: from [10.239.133.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcf01sm3387242b3a.2.2026.12.10.00.31.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:31:12 -0800 (PST)
Message-ID: <89735979-d331-4462-96cd-416acc272553@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:31:06 +0800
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
Subject: Re: [PATCH v19 7/8] qcom-tgu: Add timer/counter functionality for TGU
To: Suzuki K Poulose <suzuki.poulose@arm.com>, andersson@kernel.org,
        alexander.shishkin@linux.intel.com, mike.leach@linaro.org,
        konrad.dybcio@oss.qualcomm.com, james.clark@arm.com,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, coresight@lists.linaro.org,
        devicetree@vger.kernel.org, gregkh@linuxfoundation.org,
        songchai@qti.qualcomm.com, Jie Gan <jie.gan@oss.qualcomm.com>
References: <20261117073305.3854951-1-songwei.chai@oss.qualcomm.com>
 <20261117073305.3854951-8-songwei.chai@oss.qualcomm.com>
 <f809b55b-52e4-4a45-baaf-92213bf8596e@arm.com>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <f809b55b-52e4-4a45-baaf-92213bf8596e@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX5SsSnA+QP3vV
 cfaOCHUo9+CNBkP8++v2gBvkTKdWs0283nAm9CeXBYGnvIY+/0MOpt9GM7qkKSu2Ncqapkfu6XF
 Gs5EstjNH45KWewxE2AFggtBwLioXBo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX9AGF4IWvQdu1
 MYYyIK7tb/6t7Dgm+5Rss7rc53sjH6BEgOMqodBzwZFR5l6VxINYozTfZl5Zu4vHhVHVifoXFhm
 pbj5pROamWZl22v8pceeiwrRfW5BQ6ujQzAfr0JyjToxkttvDbbmcir6FVSQjSJvuCCKj/ig4j5
 77/fPbYJjBbx4E4vBi+mOz/I1SUG91H/kyeYUo49judnZYbNEK0xw2B9TiJ4fPxbiMVrp0h7NBp
 MtQoOishZJ5Uuw/tS/MfX6yydf5XVwgK1rmPHRcy8QX+RhTjt1JsST1fWjK9Ix2xAoKqDN7tFUl
 L/JdhxGjTa3g3HMaoPsIr33bmOEY8r3DeYzbYr0uBnWcG00sbZNRj2JKYYUojJQuNLFrdvUd2Z/
 56snPQY250bsousdKTwDoegNgSTBgzUYnv9qvklj6r3VCz7RP1RIpaiTg46+yPheioGqsfFeHVP
 ySrRY0/FJq8U8o/GF8Q==
X-Proofpoint-ORIG-GUID: IapEiCq_IV-MmhYWKaDpreOFgwOHoC2g
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1a6351 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=ylUFzksg2o6YWs4SsDIA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=IoOABgeZipijB_acs4fv:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: IapEiCq_IV-MmhYWKaDpreOFgwOHoC2g
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100033


On 12/9/2026 6:20 PM, Suzuki K Poulose wrote:
> On 17/11/2026 07:33, Songwei Chai wrote:
>> Add counter and timer node for each step which could be
>> programed if they are to be utilized in trigger event/sequence.
>>
>> Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>
>> Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>
>> ---
>>   .../ABI/testing/sysfs-bus-amba-devices-tgu    |  14 ++
>>   drivers/hwtracing/qcom/tgu.c                  | 120 +++++++++++++++++-
>>   drivers/hwtracing/qcom/tgu.h                  |  39 ++++++
>>   3 files changed, 172 insertions(+), 1 deletion(-)
>>
>> diff --git a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu 
>> b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> index c30b58166a0f..71187071cbc8 100644
>> --- a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> +++ b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> @@ -37,3 +37,17 @@ Description:
>>           (RW) Set/Get the default next action for a specific step of 
>> the
>>           TGU. This is the last register of the condition select region
>>           and is applied when none of the numbered select registers 
>> match.
>> +
>> +What: /sys/bus/amba/devices/<tgu-name>/step[0:7]_timer/reg[0:1]
>> +Date:        November 2026
>> +KernelVersion:    7.5
>> +Contact:    Jinlong Mao <jinlong.mao@oss.qualcomm.com>, Songwei Chai 
>> <songwei.chai@oss.qualcomm.com>
>> +Description:
>> +        (RW) Set/Get the timer value with specific step for TGU.
>> +
>> +What: /sys/bus/amba/devices/<tgu-name>/step[0:7]_counter/reg[0:1]
>> +Date:        November 2026
>> +KernelVersion:    7.5
>> +Contact:    Jinlong Mao <jinlong.mao@oss.qualcomm.com>, Songwei Chai 
>> <songwei.chai@oss.qualcomm.com>
>> +Description:
>> +        (RW) Set/Get the counter value with specific step for TGU.
>> diff --git a/drivers/hwtracing/qcom/tgu.c b/drivers/hwtracing/qcom/tgu.c
>> index dc4e60380565..5045c0f344d0 100644
>> --- a/drivers/hwtracing/qcom/tgu.c
>> +++ b/drivers/hwtracing/qcom/tgu.c
>> @@ -63,6 +63,10 @@ static int calculate_array_location(struct 
>> tgu_drvdata *drvdata,
>>               reg_index = drvdata->num_condition_select - 1;
>>           return step_index * (drvdata->num_condition_select) +
>>               reg_index;
>> +    case TGU_COUNTER:
>> +        return step_index * (drvdata->num_counter) + reg_index;
>> +    case TGU_TIMER:
>> +        return step_index * (drvdata->num_timer) + reg_index;
>>       default:
>>           break;
>>       }
>> @@ -105,6 +109,12 @@ static ssize_t tgu_dataset_show(struct device *dev,
>>       case TGU_CONDITION_SELECT:
>>           return sysfs_emit(buf, "0x%x\n",
>>                   drvdata->condition_select[index]);
>> +    case TGU_TIMER:
>> +        return sysfs_emit(buf, "0x%x\n",
>> +                drvdata->timer[index]);
>> +    case TGU_COUNTER:
>> +        return sysfs_emit(buf, "0x%x\n",
>> +                drvdata->counter[index]);
>>       default:
>>           break;
>>       }
>> @@ -150,6 +160,14 @@ static ssize_t tgu_dataset_store(struct device 
>> *dev,
>>           tgu_drvdata->condition_select[index] = val;
>>           ret = size;
>>           break;
>> +    case TGU_TIMER:
>> +        tgu_drvdata->timer[index] = val;
>> +        ret = size;
>> +        break;
>> +    case TGU_COUNTER:
>> +        tgu_drvdata->counter[index] = val;
>> +        ret = size;
>> +        break;
>>       default:
>>           ret = -EINVAL;
>>           break;
>> @@ -199,6 +217,18 @@ static umode_t tgu_node_visible(struct kobject 
>> *kobject,
>>           if (tgu_attr->reg_num < drvdata->num_condition_select - 1)
>>               return attr->mode;
>>           break;
>> +    case TGU_COUNTER:
>> +        if (!drvdata->num_counter)
>> +            return SYSFS_GROUP_INVISIBLE;
>> +        if (tgu_attr->reg_num < drvdata->num_counter)
>> +            return attr->mode;
>> +        break;
>> +    case TGU_TIMER:
>> +        if (!drvdata->num_timer)
>> +            return SYSFS_GROUP_INVISIBLE;
>> +        if (tgu_attr->reg_num < drvdata->num_timer)
>> +            return attr->mode;
>> +        break;
>>       default:
>>           break;
>>       }
>> @@ -249,6 +279,30 @@ static ssize_t tgu_write_all_hw_regs(struct 
>> tgu_drvdata *drvdata)
>>                   drvdata->base + CONDITION_SELECT_OFFSET(i, j));
>>           }
>>       }
>> +
>> +    for (i = 0; i < drvdata->num_step; i++) {
>> +        for (j = 0; j < drvdata->num_timer; j++) {
>> +            index = calculate_array_location(drvdata, i, TGU_TIMER, j);
>
> minor nit: Since you are respinning, it would be good to use meaningful
> loop variables, for all loops. e.g.
>
>     for (step = 0; step < drvdata->num_step; step++)
>         for (timer = 0; ...)
>
> And similarly for the "prio" rity. It may be even fine to use:
>
> s, t, p, rather than i, j, k which is confusing when you see how they 
> are used in the functions.

Fixed, and made consistent across the previous patches.

>
>
>
>> +
>> +            if (index == -EINVAL)
>> +                goto exit;
>> +
>> +            writel(drvdata->timer[index],
>> +                drvdata->base + TIMER_OFFSET(i, j));
>> +        }
>> +    }
>> +
>> +    for (i = 0; i < drvdata->num_step; i++) {
>> +        for (j = 0; j < drvdata->num_counter; j++) {
>> +            index = calculate_array_location(drvdata, i, 
>> TGU_COUNTER, j);
>> +
>> +            if (index == -EINVAL)
>> +                goto exit;
>> +
>> +            writel(drvdata->counter[index],
>> +                drvdata->base + COUNTER_OFFSET(i, j));
>> +        }
>> +    }
>>       /* Enable TGU to program the triggers */
>>       writel(1, drvdata->base + TGU_CONTROL);
>>   exit:
>> @@ -260,7 +314,8 @@ static void tgu_set_dev_caps(struct tgu_drvdata 
>> *drvdata)
>>   {
>>       int num_sense_input, num_prio_regs, num_step;
>>       int num_condition_decode, num_condition_select;
>> -    u32 devid;
>> +    int num_timers = 0, num_counters = 0;
>> +    u32 devid, devid2;
>>         devid = readl(drvdata->base + CORESIGHT_DEVID);
>>   @@ -308,6 +363,21 @@ static void tgu_set_dev_caps(struct 
>> tgu_drvdata *drvdata)
>>           num_condition_select = TGU_MAX_CONDITION_SELECT;
>>       }
>>       drvdata->num_condition_select = num_condition_select;
>> +
>> +    devid2 = readl(drvdata->base + CORESIGHT_DEVID2);
>> +
>> +    if (TGU_DEVID2_TIMER0(devid2))
>> +        num_timers++;
>> +    if (TGU_DEVID2_TIMER1(devid2))
>> +        num_timers++;
>> +
>> +    if (TGU_DEVID2_COUNTER0(devid2))
>> +        num_counters++;
>> +    if (TGU_DEVID2_COUNTER1(devid2))
>> +        num_counters++;
>> +
>> +    drvdata->num_timer = num_timers;
>> +    drvdata->num_counter = num_counters;
>>   }
>>     static int tgu_enable(struct tgu_drvdata *drvdata)
>> @@ -487,6 +557,38 @@ static const struct attribute_group 
>> tgu_common_grp = {
>>           .name = "step" #step "_condition_select" \
>>       })
>>   +#define STEP_TIMER(step_index, reg_num) \
>> +    tgu_dataset_rw(reg##reg_num, step_index, TGU_TIMER, reg_num)
>> +
>> +#define STEP_TIMER_LIST(step_index) \
>> +    {STEP_TIMER(step_index, 0), \
>> +     STEP_TIMER(step_index, 1), \
>> +     NULL                       \
>> +    }
>> +
>> +#define TIMER_ATTRIBUTE_GROUP_INIT(step)\
>> +    (&(const struct attribute_group){\
>> +        .attrs = (struct attribute*[])STEP_TIMER_LIST(step),\
>> +        .is_visible = tgu_node_visible,\
>> +        .name = "step" #step "_timer" \
>> +    })
>> +
>> +#define STEP_COUNTER(step_index, reg_num) \
>> +    tgu_dataset_rw(reg##reg_num, step_index, TGU_COUNTER, reg_num)
>> +
>> +#define STEP_COUNTER_LIST(step_index) \
>> +    {STEP_COUNTER(step_index, 0), \
>> +     STEP_COUNTER(step_index, 1), \
>> +     NULL                         \
>> +    }
>
> Same as the previous ones.
>
> With the above addressed:
>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
>
> Suzuki
