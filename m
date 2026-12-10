Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891533;
	b=bkK8WRhpkMJBfg1nlk9iXErsYhAw8XzRSZofR785kdvo0rjIUMrBeC3M3D5UoXhQ6h4G
	 zQfTI1QWyZhFqoxwT+3olAqzY5nRs/XmBphYY+nxvmCqIEi9ElHUPPKoAG/3O37DRm5b+
	 BwByEHT1TadTooCM3HLm8Wovfn/p6NQq8yKNNZiccSmVZZBfCpDBczs3QomQ5Nh3G4vMR
	 wrVot8AqtRU1bDDm3BHgpbKTBMWTCqsbg/+AVJmDBsrCINVNdo9unqHhcpMJxtiWLgXhM
	 QhOIidN6otCETnMr3wt+74mNV8+RmyAcnYrJq8LtMMif3pN3T83B6Z2d9FJWlsSkN8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2g9Z/rKULBrGuk2QHEMFRPTt3aTNtjnw3//1dKp9f3c=;
	b=ABFjqjH8SqwXoHVDsLLi3LeYE2RpBGWibYanZegZNkfuLDro8Z0b3Ebd0P0Y1wVI2HoA
	 faeZFZfpnt/CtaorADBAZ6FJet4ieMg4RuAhMeM3+Y/HGQsJtr9h54KZ1g9Ap/IiRwTzU
	 l4LyZejfJlGXW4H61w8tvWYnkcjgQN3dqkT1+1N7refPaSglMUrEtR2biWFooKmuCnGwt
	 eSMp8h8fqMK3QjSkKeSbertNmAPU/6umFlrZqdVUiw0xSz0RdD0seUQCMUNR4NhtUMXck
	 M6hYQR/ADgBD0q6c8W0GJeD0/dXS4pWUUkdQMKQ7CcSBNdBBMMLqQ1aiSd7a4fgCw2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EkjI5m6T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kje2elxE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F768606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F768606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EkjI5m6T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Kje2elxE
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA697wm4013013
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:32:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2g9Z/rKULBrGuk2QHEMFRPTt3aTNtjnw3//1dKp9f3c=; b=EkjI5m6Td1YMBxl/
	Nd9+5vhbN2wv5g1i1oVu2LM2pugnD+VSNKt0EGdynuTd6ZMalEoQT+/SItbEpXSH
	9DE1VOoUrfKkb9V9gASFelfWdAJPk1m03wvjHTsmYoqlmhoWxxUgmzQ+NGpWAX8y
	hKix5Ih0uFdLF7RzPviT4k67WVCCEbZzhpj4pLhR8QxmN19BcqQLO+K057bBka14
	PpciBNnrOAHz58u7ZfTdPV+xk9D2lh9AuQTGG6T4z+iHurmW1rb8Hpujd7yacGS4
	C+4cJNdhKg8ZhYgxQ4/y0nMbv/aWUD/KsKJObEEqZZTz3a8N6QyrUcScJO4uvmj9
	5apXrA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje8g90-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:32:11 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b930598cf0so3636971b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796891531; x=1797496331; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2g9Z/rKULBrGuk2QHEMFRPTt3aTNtjnw3//1dKp9f3c=;
        b=Kje2elxEuMYApSmEV4pGJsTkdidcnDmpuQjqiw7tJcsOR8W7r3E4d+kehOLSH6x8qR
         V8u0v60uOvxkFy8Clndkd+jNhpY/v1ax1g2nOVFxx0zbYqT7hcm9BkG1D+FPLrCoHswU
         qMSesq3CUlGBSS1tJhTyHSoQpE9azVCohXOGLlw6Sfq9SmNIWHbzr7Qs03XSOkgDhSaN
         dDGUmb19cG63e3q0/qeg5Qj0/aUvdRaJML5vQ/LNT5aVqsE9Tf54qpoEuf4sK3OUe8gM
         IDkO3jiNNRETtMjXH0C7zTvfIyUkAP6PQzxLaKammakiGir9H2/yE95ImR8ZuObrslB0
         Z8Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891531; x=1797496331;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2g9Z/rKULBrGuk2QHEMFRPTt3aTNtjnw3//1dKp9f3c=;
        b=KOUpuNoPSfl1cLx8t9Y4SyEfoCcpVOaqKB9SIpsEqLc0CLUTRDUH3X5xS6mTJExzVD
         IQAlAg9eFKyOcnjuXTtBWgmOjLPcNgMzbPmESU4Z0L1XgbY9zXSK9etuYinr6a4Z3OWa
         5NvUshjIF9wrjohFqZv1KXsyxrG9yXXoTjAE37TfkO3y9xHTVd9EFPcxofeMFT2+ZA21
         vbDGEojP7g89OviV+bAXznCAMKkHw7nMlOae4H9v5kzHmRY9avONohP4KRp4yVCtSVhp
         o/+8PTSZ71kzjoWs0fPvr9+kF262TrvrgkfSXGRrXzCq+h4BTt2x+4KPzRBeoWZs8oXe
         d4dw==
X-Gm-Message-State: AB4q+uGDzm2qd3gDCtq5V74XFgA2I9hUz223vHt8PdivhPUivbRp/00a
	FzH1j2wY9iIQz/pzPPeFOWE7pz+tERdbYtMy6V+0GoNX9hDEF8PanzR+TV8jJav6II9irRhjVUz
	VFJnXgPdNIO1TmdE8N+gLUymCQ8k7DMwLsDSWr0hjd8H0bD36BF8TZXrFD4OfiskBPuA=
X-Gm-Gg: AZFdTZfiKNcY5YlEZTLOkMj2jHg646Kyf58eiewJXhU5I4SNcyDKSDyz/IiU3DJFpke
	PgIvceomE7btQe6ezVPND3OyAAj1kQoAQNKQUiou19eUqh1JSP38BgMCv93I5Jhavu/jrdAlzXE
	F8a2NM1uT62fAgdNwUjgFHEAZCDgVUbHhTntwmiAZxQ5r0ezPfgRqAAzq7cfE66s1TJe5om+Kfz
	s+Dyk+OqP9DdvwD3Imac1ntW+0ER7lR4mhPUZGdZg4/gv4ahVZM7lvUlNQnzdpFTXxzA90bk6jT
	EPAgheqVx8MQSIa43nYXGZY3/vT00wpCERXqtNldFoXE0S6ox6pnUCLSjcnI3gI7Tlr13oYi6Gt
	nsJb2cPXnySy8yoGxgI+dvizdUJmFJ7AA/4wsTdj3eEVsnKuhUUpevsyEYRDq2TNZEbaiNLEuUe
	Aw0jg=
X-Received: by 2002:a17:90b:224f:b0:3b5:67cd:80a7 with SMTP id 98e67ed59e1d1-3b86f35a65bmr5389715a91.17.1796891531103;
        Thu, 10 Dec 2026 00:32:11 -0800 (PST)
X-Received: by 2002:a17:90b:224f:b0:3b5:67cd:80a7 with SMTP id 98e67ed59e1d1-3b86f35a65bmr5389691a91.17.1796891530652;
        Thu, 10 Dec 2026 00:32:10 -0800 (PST)
Received: from [10.239.133.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fba11sm3409303b3a.3.2026.12.10.00.32.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:32:10 -0800 (PST)
Message-ID: <6bbad323-7701-4712-a4fb-0ff8f5273378@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:32:05 +0800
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
Subject: Re: [PATCH v19 8/8] qcom-tgu: Add reset node to initialize
To: Suzuki K Poulose <suzuki.poulose@arm.com>, andersson@kernel.org,
        alexander.shishkin@linux.intel.com, mike.leach@linaro.org,
        konrad.dybcio@oss.qualcomm.com, james.clark@arm.com,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, coresight@lists.linaro.org,
        devicetree@vger.kernel.org, gregkh@linuxfoundation.org,
        songchai@qti.qualcomm.com, Jie Gan <jie.gan@oss.qualcomm.com>
References: <20261117073305.3854951-1-songwei.chai@oss.qualcomm.com>
 <20261117073305.3854951-9-songwei.chai@oss.qualcomm.com>
 <22588319-72eb-4cfe-8034-4d6bf17d9969@arm.com>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <22588319-72eb-4cfe-8034-4d6bf17d9969@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1a638b cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=aO9wjV38XZb3NMbED0oA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: GKJFwAHFMDC1BlaihwLG20qAXkSHrQ0S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX62iFZqUeIB5x
 g+2VpSCSkGSViKt9ISB+oFl7nBeFYady96aD2majuas2UCMLz/8MHUx5rp17F5cHsikxKKxgzXN
 XdW48tSBPNSBHc60bmjKWf/79TeHU4dihnXQAdEMUH00mSPvuRxDbAKlJYTf1/nNfV10nCpTWJT
 e0nwxpYGKNC0taiJNhQ7shVhr64Zx/BQyCRISE4O/Rkdu5vrelMf9byE2QKhPV96Thp4GC6FuLD
 eLTCiq/FAGkMnCBBK1UQfek6kkJUm5agMsrhykXZVAkO9pKg0gecRH9Xz5AHI0KLb5vij3CgiMh
 LooxTNPQ817GDOA6kKJvpJnLiP7NRj0Mw757MQqLkIwVIEhoHs/bkgdT4e5Aq0sI++okkS9NMKR
 62yxwIIY47kTV+QkiaChGZBiOZLeC9pYxpRtlnUcNE6tPvTkdTpTQWIufYr8/1HVVDpd45hlLYg
 PfHdBtjfOFDiEsOj2pQ==
X-Proofpoint-GUID: GKJFwAHFMDC1BlaihwLG20qAXkSHrQ0S
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX9smzrUBA1w3m
 9p9YdDg59TxycZtoGhoXiBAVUoUH6h1gCRmFhfh/UTKb0R9k/ezN/a6akTEh9piskZ0qx2Y8jLG
 crmP4JkFEx1Vu89jrJpxZaHuYi5rZ84=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100033


On 12/9/2026 6:53 PM, Suzuki K Poulose wrote:
> On 17/11/2026 07:33, Songwei Chai wrote:
>> Add reset node to initialize the value of
>> priority/condition_decode/condition_select/timer/counter nodes.
>>
>> Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>
>> Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>
>> ---
>>   .../ABI/testing/sysfs-bus-amba-devices-tgu    |  7 ++
>>   drivers/hwtracing/qcom/tgu.c                  | 85 +++++++++++++++++++
>>   2 files changed, 92 insertions(+)
>>
>> diff --git a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu 
>> b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> index 71187071cbc8..b3a2fb9cba6e 100644
>> --- a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> +++ b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> @@ -51,3 +51,10 @@ KernelVersion:    7.5
>>   Contact:    Jinlong Mao <jinlong.mao@oss.qualcomm.com>, Songwei 
>> Chai <songwei.chai@oss.qualcomm.com>
>>   Description:
>>           (RW) Set/Get the counter value with specific step for TGU.
>> +
>> +What:        /sys/bus/amba/devices/<tgu-name>/reset_tgu
>
> Minor nit: "reset" is good enough ? The user knows they are dealing 
> with a TGU.

Agreed, updated to "reset".


>
>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
