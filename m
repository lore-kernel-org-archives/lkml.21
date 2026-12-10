Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891425;
	b=W2DnCO+ToNj8OjuqDKsMybbSpyPXMpRhcLJ7xehqOQtxIvEGW02zWUfcZjql0AZeq6kY
	 iteXoQpwSpPg/psienoLJ/cuRjsYfcIFuNDbXXX6me0z2tr9LVc6fQPJGpFvkQjAPTYL7
	 5UTjDDnsB5OP5zCcC55zosKDgIHjgpIN76IVxmjcEGG44w5OVHt9S5Vt+2sROryVCTY1p
	 w2kL1wyRusb4yk1RsaNgdMt0P1VQ3Bk+wXO4xw+nqlmEWys3k06bp6cFlcyaT+KIjQJqi
	 pQGjzJwB5yf1VicfbEcvefRfwqqearjK08QeQDxWhw+NOwCEjmTYiqwdDPtfPc015qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891425;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T8SEjlCL/Ujjk2hQCOgUwTQ35tvCEfQdbMLiXkviKy4=;
	b=lFQgLECPYzZC7pusn4vag+rrEcuhqUttVnonCmhWaxJft/cRiVspPZSzT7TtSqXVNOFB
	 YAmB77s482C2L0T9QsyR5dTNRCbLt34AOBGJbnR9lGONibSDbvxnzBcd7PDG6wzuR4zvy
	 m1ci82560tx/RlMjRr9Uiiow5RSiKNWQdEIxe11aNo0etoauy4k/+bzfnldlHXHpXWhEZ
	 Dpd4tVKV3XgsB9QT2kNioY2S3DhcXygPQT3n6m09PUwGK1/EoT00Qi5JIh0tm2Z1SsCX9
	 rkuQRcBM3URuNH5+iQ0d3nJ4WFx54DmIn5RRdJJx8auie6DwpdvYJAXhUiRU79nkrYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Bw3wcTC/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P8fmm3Zj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BEB606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:30:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1BEB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bw3wcTC/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P8fmm3Zj
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA69CqN4013303
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:30:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T8SEjlCL/Ujjk2hQCOgUwTQ35tvCEfQdbMLiXkviKy4=; b=Bw3wcTC/axdT2zEx
	fNzNntHhV7y5BasMyB56KiGW1tSd2floj5tHZ6AuaiNgpNqCCEASxOrbxQbhe73d
	ChU9Rz2UlyRrrQDzt1dBPA18Sk0enqP21Pw7xgeegw+BfGP85UdFWym+vNfz0RBn
	yF0IBEQ9iJNEkSIhvO5oTdDY4RDffaTTxXz8UTqs4Delq3OwwNLSWoeTb2lvXrga
	119KB2RcvM3C1k/RbCPRNYZIOcp3ouHQMwqnS6HyOB+h2lNV1DHlGpg1ta+0Tf3D
	V5C9Q36B8K0Zz3+/MVA8rMQxYrDhZQurAFpBzVHB7bbogqbaHaDn+w3Wv+D+FPUH
	pnjx0g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje8g0r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:30:11 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b63224f15cso2570705a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:30:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796891411; x=1797496211; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T8SEjlCL/Ujjk2hQCOgUwTQ35tvCEfQdbMLiXkviKy4=;
        b=P8fmm3ZjqssvGd4uyojCiN+IF5nMCsmMCuBwrWr+2A7h/iJfJ4O1SvUXoEEYTEXc+X
         OtTDhGa9jpT6mOW5ZtsU9OQozd40L3PZmxqHrhfkozxQ7/8+xTMHhG2yWC6NOYN+17L6
         88HfRzQ2aLUqanqR7I02q9hK13KuVnetXr3lwdrPtB28JEO+5oeqa+beGcU21HyNPgVn
         SJwsLULSzzUYVlDz5RZ5IlW3qj11McdxSNC5dxNcMhWjealtaE2I7xjYYdyPeTAIXzXj
         TOAZ7oLwEJnCcKlS414SgQkuuiKu3scXKHjBzLn1TOxfg0ZxWRGdirVY9rq8Ye6v3Li0
         Y7uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891411; x=1797496211;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T8SEjlCL/Ujjk2hQCOgUwTQ35tvCEfQdbMLiXkviKy4=;
        b=Ei9O3L9aDmmISddgx9w3YVHH9d38a8UuR9wiegd7MkOLLrgc+6MKuDULEfNQEiryJo
         TyjBZqB87FG3UM0e8J5UufV8maApb9QQE6rsqNjwjnhXF1VPHHTL6sRvwaDCd+1gqryO
         nKeYveU2BBHRobSMsGyd4bB01/qlEAuipQsSE3p5qXNOXzNwjByjgo8A178LeK3NdlVf
         KvViXMDfUMsVW1veM09yDhmvT/xO71Qmd3zV0u3i688xx9cJMfsZQoxVWpR9ackfpWhT
         6Oub9uG56KoF22wRLQeU2d8HCjxk4YIS5cFssobxsHdnAseSX3lS0394/9TXccGrkSxs
         saBg==
X-Gm-Message-State: AB4q+uH9nZ0nhK3FpUcPPltyvwqruQFrf9ha3hZ4SEjBJodA/d66O/MA
	xEbiqD0f+Z/+87YljIGjfdfw3U+UcZR3WO7zQuoffEDKdTPfcprrnklFJXu7pybB4e1E+CcVO8D
	0TtvXxo7znSTB3jP4Fd76i8r5tgJ3f5i+QC2dxkVTKcHkbrC2T5Vejvs4ZH1vdtIn8Ak=
X-Gm-Gg: AZFdTZfMT7PDgNXmakVs4IjyMVpKmwBJQPWiZWzJts0y19iVnGkdYDyOzEwKohNRqTD
	CMSNJRxM4J9xadhyfxVO2yQBMx73T4clR4DFhPWytAc4gGGs0qY2gM1URNcSp9ZTkpA3JKvMvvI
	2SNAOmgVkd0weME1z5EqgkT5Ccn3V64D3LU80FV460kg2KPBtMmXX1ufbfHpE0jUhWpgoEQ1zVj
	IZMLdwzWY0LjCZOkoTHnzOPqHgtgoTX0QzTEji6y1s17RlnCcoYMDYz/Xk5DWfITVPWC5iPzTc6
	IpCsza3kDN4Lr+MTWw8MUC3jBRFnKZEFciGUXba/hVnbQgrrRCz5GsMZvOV5tFkiSYaH5GcabXB
	HxLxUsMTSitWjP9ySqzvUXREkW67Ky+KOSPrH9R2ujMgehbVn4ZE+snBkLSfSdA9zEW92npa5ze
	DSGaY=
X-Received: by 2002:a17:90b:5886:b0:3b7:e5d3:2f29 with SMTP id 98e67ed59e1d1-3b86f555e56mr5422988a91.58.1796891411013;
        Thu, 10 Dec 2026 00:30:11 -0800 (PST)
X-Received: by 2002:a17:90b:5886:b0:3b7:e5d3:2f29 with SMTP id 98e67ed59e1d1-3b86f555e56mr5422946a91.58.1796891410101;
        Thu, 10 Dec 2026 00:30:10 -0800 (PST)
Received: from [10.239.133.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f9436f2sm1327911a91.4.2026.12.10.00.30.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:30:09 -0800 (PST)
Message-ID: <a03fa0b8-6112-4982-a96b-5a609d334ceb@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:30:04 +0800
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
Subject: Re: [PATCH v19 4/8] qcom-tgu: Add signal priority support
To: Suzuki K Poulose <suzuki.poulose@arm.com>, andersson@kernel.org,
        alexander.shishkin@linux.intel.com, mike.leach@linaro.org,
        konrad.dybcio@oss.qualcomm.com, james.clark@arm.com,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, coresight@lists.linaro.org,
        devicetree@vger.kernel.org, gregkh@linuxfoundation.org,
        songchai@qti.qualcomm.com, Jie Gan <jie.gan@oss.qualcomm.com>
References: <20261117073305.3854951-1-songwei.chai@oss.qualcomm.com>
 <20261117073305.3854951-5-songwei.chai@oss.qualcomm.com>
 <d299db24-c140-45e8-b712-700be8ef2324@arm.com>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <d299db24-c140-45e8-b712-700be8ef2324@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1a6313 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=g0MoZ9GjrM9kK2AaFwwA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: gpy4Rh4OQoMlHpW-7w3YILbRCydopafg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfXzALSWFfzh+ef
 I/SiXI1K3yAlVSfphTveWx3KgsIjMdb2OxXnGVh39mBGm4dHR8/0vguE7MAaggXTcAWa5i8yUOO
 qjX3hiN0OSA8QHrx3QargACQmt28qGwGpjWTXzV65VmFw9BVUL/7zqDCEU6V6pqEbhtPj75nanR
 YIXGL636Om28Sco8+4KwxTiHstc+IfzX2CKGxjwVMIphQ/Pq2Mw+nfo/NxinIUL1pVqlMQPHD+s
 JoZ7GfhLg0OrEr26/ueUvZzZx/AHBcd2l9h5NpqRIjqoJfhTXGqD7WMEvL8dLfNdkSGFEsZ67zt
 PeUeFKijpeQ9cCcHdydDNzTKs33iIUoi9yjUMgMQDffEezlXIj5jbECBTZVGeLAF38zWN4JJ5yK
 Bl3YkSu6lDqGroPwmBfH5r9+6aJbqXeAGcP4wwZAffu/hPJHvXFVkxdP8IweEzQMT8tCvl/X2Cz
 A7Drylx431DICXehjRw==
X-Proofpoint-GUID: gpy4Rh4OQoMlHpW-7w3YILbRCydopafg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfXzd07r70Kkx3T
 cQhtNPNdjE16SC1r82t+L1eCmX6+DbWlSuvGALqb9QynGSeI7Y8sAm9RI780KPTGoxU4LdiUHnD
 6zZhHJykA2arU6wpN4jPhZnxODdlzns=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100033


On 12/9/2026 3:20 AM, Suzuki K Poulose wrote:
> On 17/11/2026 07:33, Songwei Chai wrote:
>> Like circuit of a Logic analyzer, in TGU, the requirement could be
>> configured in each step and the trigger will be created once the
>> requirements are met. Add priority functionality here to sort the
>> signals into different priorities. The signal which is wanted could
>> be configured in each step's priority node, the larger number means
>> the higher priority and the signal with higher priority will be sensed
>> more preferentially.
>>
>> Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>
>> Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>
>> ---
>>   .../ABI/testing/sysfs-bus-amba-devices-tgu    |   7 +
>>   drivers/hwtracing/qcom/tgu.c                  | 211 ++++++++++++++++++
>>   drivers/hwtracing/qcom/tgu.h                  |  79 +++++++
>>   3 files changed, 297 insertions(+)
>>
>> diff --git a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu 
>> b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> index 798a0e51e27a..3be0b912c937 100644
>> --- a/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> +++ b/Documentation/ABI/testing/sysfs-bus-amba-devices-tgu
>> @@ -7,3 +7,10 @@ Description:
>>           Accepts only one of the 2 values -  0 or 1.
>>           0 : disable TGU.
>>           1 : enable TGU.
>
> ...
>
>>   +#define tgu_dataset_rw(name, step_index, priority, 
>> reg_num)              \
>> +    (&((struct tgu_attribute[]){ {                                   \
>> +        __ATTR(name, 0644, tgu_dataset_show, tgu_dataset_store), \
>> + step_index,                                              \
>> + priority,                                                \
>> + reg_num,                                                 \
>> +    } })[0].attr.attr)
>> +
>> +#define STEP_PRIORITY(step_index, reg_num, priority)              \
>> +    tgu_dataset_rw(reg##reg_num, step_index, priority, reg_num)
>> +
>> +#define STEP_PRIORITY_LIST(step_index, priority) \
> > +    {STEP_PRIORITY(step_index, 0, priority), \
>
> nit:
>
>     (struct attribute*[]) {                \
>      STEP_PRIORITY(step_index, 0, priority),     \
>
>> +     STEP_PRIORITY(step_index, 1, priority),  \
>> +     STEP_PRIORITY(step_index, 2, priority),     \
>
> ...
>
>> +     NULL                   \
>> +    }
>> +
>> +#define PRIORITY_ATTRIBUTE_GROUP_INIT(step, priority)\
>> +    (&(const struct attribute_group){\
>> +        .attrs = (struct attribute*[])STEP_PRIORITY_LIST(step, 
>> priority),\
>
> and:
>         .attrs = STEP_PRIORITY_LIST(step, priority),    \
Fixed, and made consistent across the other patches.
>
>
> With those addressed
>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
