Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981471;
	b=P0Z/X8UWVaQsK0SWJa756EDqBlGczboUIriZ0e9ExXqOHoI+nDejWMdSgKn+P5ky8rag
	 RafAcEHVgLAFuN4zvs7dIoJp1AIL8HbRCUW1uJ3dvQqmjFcyS+utGWmwWe/cdBE+PXmOE
	 bi6bn7HT0pJayY9csXodQERboAXTdQB1kbiWcwGjMb0KGs54VnxbBbUxZ+X22T7lEtoj8
	 Q/XxSlXZV+7Tt+uZ4SbqK5Qatj/xfc3NyiAqMGpnsLr+/v9J9zbGN7QHJRAzxtcV5z07B
	 xnesANy+cGzePJAupU1nSHWJfH3x6JyJk0AQ3EkdKCCnnTl4uKyzcRYdUf/FI46K4Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981471;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rN4EgKdTBfpal24RQjbc43mRFzX07nO3B67YVUpMX/M=;
	b=rt4YpNgp9xZp5+bZdj+OuPKOEaRdo0XvAM4ycAw4akUiDZ7z3V2uV5NwGHNDpXJf/kWO
	 ffddhkNzetJ6l62/uLcOC3KoqAElQAv7OABna0KhvzD9Bp0/xCPKvYugoE36RjujeAkMn
	 gYcL7f8gwXjFroNmemg/SI/4af0Iao79Xp/R8QZSpowwrvxMegrNNSmkJuvKJxRyeNpIA
	 EIqvI3uqwiVozWyiuLsX5PExFeQWstGVkhswwWizE56f12VzBXc52WxUeLxImqzRp7MUx
	 VVz4BnXTa7Yvo/ySBab39SWVgdUxI8URY1E8LRzHssz2MGNeOg+kxzMbMQtGc1/YCOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DGOwI9PA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdiMi59Z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7EB606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C7EB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DGOwI9PA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hdiMi59Z
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8prJT904784
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:31:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rN4EgKdTBfpal24RQjbc43mRFzX07nO3B67YVUpMX/M=; b=DGOwI9PAW0vVYj+Q
	7E6GxwMou6DHl6dzZ5jKgLYNS7Qj69ypNf+TZJ2Q++MYd/J5nuR2RVQhEeuhfA2c
	aUUpiXadrxK+Y3KBx1mPsJtZp8BevIgWKv6I/BDE3tKLD1V0vjLO4LjH8B8UCphj
	Eh06VsnkbyGXlwlKE7fAB/7EzM6Bl6tUm4j1d7wVoLbM6StVAOjamiDd1GwyNb6E
	z+Q5DCwYSfwZC6Yl0zW60bO9wWrUQP7JEMwAirLInIGhjO2hSy5lQZWsEEn4FCUm
	J6Uh+ywoRKzIVaw3IijBITmApLJMDBOZQdq4Y+Vtt2dJnHbgtY2goDLqvmdgqmYT
	BfQ2YA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6bp9ta3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:31:09 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e66b88b31so8027021cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:31:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796981469; x=1797586269; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rN4EgKdTBfpal24RQjbc43mRFzX07nO3B67YVUpMX/M=;
        b=hdiMi59ZbNJObOMblKB2AixaxHzoCnceo6lijxtaIRnp0QEyT4K+jPfQhfQWXqUqhl
         VuL7592/PDOkvKSxfFIE7JkMkPPSHvMUgtWgafCj1ZI1nHkK+6iULWofU2JG4oF/HAaw
         Y2oqTKXrP0DRMRYJMjtOXpPKZmu9YT0ve7Ud05v/FD0J0x5ySQvYX3Z1fmkGokunSvHk
         wY4bd8aBMeUuZWoOCW9yRN/JOvqcdZ0cCupnYDrOyOJo1HMKVUU38m9yYhhKcQVcK5Ku
         5mWK35FSzDTxGJdNHNjZKB8rLCAXgI0zKo83Jd6RQ3gQ7jGBbndGFOTRtCyeBofu0RjG
         /Qnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981469; x=1797586269;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rN4EgKdTBfpal24RQjbc43mRFzX07nO3B67YVUpMX/M=;
        b=K2u7K9HV81CGVVe1mdmiVMlvxTr6hBSJLIciXLLDQHK9qenWDS8aNt2ZsFLbG+/V0C
         b09Fhr9qfPWwYVoPH8G5SKYiBvfD2TFiegC+S6hPMXUUk1evGoX2/SOyYyVuODnaV0Rj
         UYFbCvmCua8ZVUhdGo4Gc6anyI4tKnoCowiv6JAqvwJW7QncykXs+1PNFDVl7q+oIgTM
         q8YumMiVJBgth7Va/cu6xfwu4ZW9ARg1dm3EJyI1YswVExB4r1uPz4PbQL7aJLEx96YN
         TxrH/o9soNqGkn07frF/epV0j3rpLGvAfE399C0G7JKuUjA4a0o9pGjp2Q/9LK1U2rtn
         CwnQ==
X-Forwarded-Encrypted: i=1; AL+hErEthYFnbRhLoOLTVEeGQaZtSIuIXGFFH9Ny/hYz9G0rwCWpdsZ7vRwc0NiLdoTXgWnBjSTw+hnXWT5L+FA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GrszXukTLAv9vvuHThBi7HBACjXj3JZmCayhPIWzockh7RwUK
	0HuDWl5QIoeJHXblMiQ/iGZupFxcb8KNEDyD0qpTyRVGsvaIa6bLFwYu1wfo1d5ZCCPZ/ZwLWkH
	IIGyc31JMyDtf6q0G2PDPCK3Kv8FNQ45e1dbK6Rm5Yr3B0Fu9KDd7RYm7U36KNE4u3co=
X-Gm-Gg: AZFdTZcq3EWGndUAA0ffgJhdyncjEJEArsnjsdeobxiJlP2vGiqza8CmMzHbCszfbQy
	4s99B4O/MbhDe5koIahX3XO6JKK+YgyNMbHdcWHuJKdsyrzU9y3ZBROh4BlpgstvyriuYCEVoPd
	KkYRZGC0zJWDSpmDdmRr41GYOimJoSz3tfmc/i4YT4MkWNwAuotGySI0YpJz5bPf8sHV9ppu5hp
	D/ndNfWEI4JwUkwBNjDweplBAK8QXpBhhDRpkybDDZervsvaX6ChS4Q9cGJbx4MGK+cojiLJe6J
	/ZXxeAplpcyG8riK0SAyP8PoxmPEUgBDsX82hL3TK0XDTfSVtIiBUZ2wSZlawmNtLYTKrD+W7Zk
	mUAqTdSIOCh/3XM57wmlLE0KABoZlYYspbHswMM2D0l6g2zoKPf3YCEts9LaJyVDgzFlC4OkX0z
	sXtWrkFr7DEE34Cg==
X-Received: by 2002:a05:622a:651:b0:55c:9c2:f3de with SMTP id d75a77b69052e-55e991f26fcmr38463401cf.64.1796981469141;
        Fri, 11 Dec 2026 01:31:09 -0800 (PST)
X-Received: by 2002:a05:622a:651:b0:55c:9c2:f3de with SMTP id d75a77b69052e-55e991f26fcmr38462981cf.64.1796981468512;
        Fri, 11 Dec 2026 01:31:08 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7836f4sm35132935e9.8.2026.12.11.01.31.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:31:07 -0800 (PST)
Message-ID: <72dee93a-ee97-41bd-93aa-a6a423e322bd@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:31:05 +0200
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
Subject: Re: [PATCH v2 04/10] media: qcom: cam-icc: add the Titan camera NoC
 driver
To: Georgi Djakov <djakov@kernel.org>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>, bod@kernel.org,
        linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-5-atanas.filipov@oss.qualcomm.com>
 <bf1acd88-83bf-4c33-aa81-d38ac66285b8@kernel.org>
 <e91858b1-0282-4165-8f51-b9e9e60ba1a8@oss.qualcomm.com>
 <271b316f-d99e-4030-b2f7-f5bef880cae0@kernel.org>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <271b316f-d99e-4030-b2f7-f5bef880cae0@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX0QuDwNtIcgLp
 Ef/XH+F/tSYHqeioXXwbZkMw04coYDu57o/tz/ZG+gAzFNFs8D5wC6AVg2oPn4sYugnXBuB3Qk6
 ZPE/r4h9EWipGFyej+Sxv0lrdhoSMQs=
X-Proofpoint-GUID: nu21ZWpVdWDlM6E3UnX7bUnK-xS-5B3Z
X-Proofpoint-ORIG-GUID: nu21ZWpVdWDlM6E3UnX7bUnK-xS-5B3Z
X-Authority-Analysis: v=2.4 cv=f7Tdl+yM c=1 sm=1 tr=0 ts=6b1bc2dd cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=9kV24CoqPET-6cmp8SkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfXy1DXGTrPGvAy
 6A03MOBNb+8c0L9qQcsk0DVkeO9jK9L7K09Tvh9FHJPV/J3IIsEIGtY6cTtR5Jb4mQ8YMxxgS9R
 xFJQnthJGE5xpOzeRzd6yGYI6zInKKaXwB7LvS+VXAgD0VUpriqmbL3pcl4plSBHmqvOi50LfWI
 lqm0HirkIle5wrkmfSp6Gq9phXpKocQF/Lk6423BW3XvD2zCCd+cKq/yo7Z/8mgH9HTnYHU7s3G
 c1lgIIndp1yNfxk1Y1K3ysQ8m/Ta15V3miHRbC3dD+pNas4onO9JHLDof6+5tJn6os2CfIfbxQW
 7ZNY0ofkcRCOuIIGi7t/p1ukZ9o1bZPT5QxGLC0AbNOt0S+EW1cN/NY19U0ffmu2+Te6HGdIG6E
 Lsb1+4GxK5+Iury/mgmWwuNbFB/ig3B+XW1Z6J6Jlrj+oMkzH6RJbMCSC2oiBIEIF+1IBU/R2tO
 MdzTmEUzZc3UuP9/Ukw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 bulkscore=0 impostorscore=0
 malwarescore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110037

Hi Georgi,

On 12/11/2026 11:12 AM, Georgi Djakov wrote:
> On 12/10/26 3:33 PM, Atanas Filipov wrote:
>> On 12/4/2026 2:25 PM, Georgi Djakov wrote:
>>> Hi Atanas,
>>>
>>> On 12/4/26 9:53 AM, Atanas Filipov wrote:
>>>> Add an interconnect provider for the Titan camera NoC. CAMSS blocks
>>>> vote bandwidth on their camera NoC port to DDR and on the camera AHB
>>>> path. The driver sets the camera NoC AXI and AHB clock rates from the
>>>> aggregated votes, and the rail level through an OPP table.
>>>>
>>>> On every runtime resume the driver writes the static QoS settings and
>>>> enables the camera NoC error interrupt.
>>>>
>>>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
> [..]
>>>> +
>>>> +static int qcom_cam_icc_set_axi_rate(struct qcom_cam_icc *camnoc, u64 rate)
>>>> +{
>>>> +    unsigned long freq = min_t(u64, rate, ULONG_MAX);
>>>> +    struct dev_pm_opp *opp;
>>>> +    int ret;
>>>> +
>>>> +    if (!rate) {
>>>> +        ret = clk_set_min_rate(camnoc->axi_clk, 0);
>>>> +        if (ret)
>>>> +            return ret;
>>>> +
>>>> +        ret = clk_set_rate(camnoc->axi_clk, 0);
>>>> +        if (ret)
>>>> +            return ret;
>>>> +
>>>> +        return dev_pm_opp_set_opp(camnoc->dev, NULL);
>>>> +    }
>>>> +
>>>> +    opp = dev_pm_opp_find_freq_ceil(camnoc->dev, &freq);
>>>> +    if (IS_ERR(opp))
>>>> +        opp = dev_pm_opp_find_freq_floor(camnoc->dev, &freq);
>>>> +    if (IS_ERR(opp))
>>>> +        return PTR_ERR(opp);
>>>> +
>>>> +    ret = dev_pm_opp_set_opp(camnoc->dev, opp);
>>>> +    dev_pm_opp_put(opp);
>>>> +
>>>> +    return ret;
>>>> +}
>>>
>>> Have you tried to run this with a real client and PROVE_LOCKING enabled?
>>>
>>
>> Thanks, good point. With PROVE_LOCKING on RB3 Gen2 (SC7280) and CAMSS
>> as the client, lockdep reports this chain:
>> icc_bw_lock -> prepare_lock (clock calls in set()),
>> prepare_lock -> fs_reclaim (clock registration),
>> fs_reclaim -> icc_bw_lock (icc_init()).
> 
> Right, this is what i am expecting. And there is also an OPP call that makes it
> wider than just the clock lock. The dev_pm_opp_set_opp() under icc_bw_lock also
> takes the OPP table and genpd locks for the rail performance state etc.
> 
> Probably the best would be a commit step in the core, outside the icc_bw_lock,
> if all this can't be handled in the OPP layer. But actually can it?

It seems we have more general issue :/
The camnoc is real hw block within the camera subsystem and as such it
shares gdsc, axi and ahb clocks with other camss cores.
So per my understanding it holds the requirements for an interconnect
provider.

However with the current icc framework and the things you have mentioned
it seems we have an architecture issue.

Maybe the main question to be answered is:

Can we have icc provider with his own clocks and his own opp as of today.
And the next question will be: shall we support such an internal interconnects
in the ICC framework.

~Gjorgji 
> 
> Thanks,
> Georgi
> 
>> In v3 set() will only store the target rates and queue a work on a
>> kthread worker with SCHED_FIFO. The worker will set the clock rates
>> and the OPP outside of icc_bw_lock.
>>
> 

