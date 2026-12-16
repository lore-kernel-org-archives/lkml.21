Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385531;
	b=RMFxegMxVvSO4Qj+oS/j/57JwyGFq2dZI0JgbKHC7UdwBY2uxeb4swIjsaQ3F4RI12Ju
	 eDjA9fkyFPnWcTCP9jWSH/3O/c29hTq2dfriO2FhH/FscEYJoS6ZiH2AErB0twQr8V9nx
	 MPQP1UMIkZBERXuFJys/W2dEiFUTv7ZWNnryhaQchnlZrjmXboEM6atUkdKezjNSLcs+1
	 xRs6yFwr9ZgMvxmqcc86X/GysazxkjiF7uTWdNgWzC64TMhjYjyP1062VujW0YiuyvKqP
	 jX/uThzv4eb08CeA7rwim/cgpVd39iqHQXTBCZbPa7aXsGIIfzydZeh9L6s3GY4KTzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385531;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ULPvPbsb+jvkAVMYSWhn8wMJB59M3fCmH0EqiK9Y/GU=;
	b=wR4mVH+CWOMABw0umwth0dHLWRL9rfUWZgcrSxDfER22K+8rIZvHUjb5NyvDVETXx4cs
	 vN1WutR4BsMri7NHQjhfwZX1OelVPRxdi4mbhlPCvv3foEjg50kkr8LWIaB7nXixzNgC0
	 oha7F8vTW+/RbXjgCZA0bCCRyqUJBL7KfafQ9ycJgbDLJq7UdUiuo+NtMKRZ4GTnvTHGv
	 ttzlIFab5VYU6wP3f3Yj1QaVHO4JSZv3Vx0+TNP+/5q6YPsk74nS8tXlRo1MLbohFeQ0I
	 CNGSnX9e/LsCIGlcFzKA4HX4RXI4cQJUzWVgb3+h3FGt1IuzbMXDZGi7Fa7lFMw+P4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SJNVyBIQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MbIrl1nT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D765606A33B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D765606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SJNVyBIQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MbIrl1nT
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1auFe2548457
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:45:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ULPvPbsb+jvkAVMYSWhn8wMJB59M3fCmH0EqiK9Y/GU=; b=SJNVyBIQowjJFvbc
	UzzjeMMfi8lucnY28ZzSn4AIgr2BCyzsl6x3Ry+FnpL/A4vBwxE5S3TYJAwIqZTR
	CASsiC6O7IrsRNfKfvyTwFv5vGEdRix3ht13NSuOqpOB1mQF1EJxZ2HhyYMEVs1K
	OhcDhREzNX7Vbg93aRAVC9pONjJnrqUG0QbQ5A5ExCSTkgj9KiCZAckQ1fAQesyf
	rfn7L6PsqNqr+20tjjrDCMFVa+JHLPCQiy6fu4cR3rA3orN8pbZCmafaGb+j0XiJ
	mMLBewrsxwYgMt60g8p9XC3PuCTbzz/+4sE9AlyHlTaDyIsH20jSFuD4GZk4sHQU
	J+78Pg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh04j1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:45:29 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso1562747b3a.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:45:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797385529; x=1797990329; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ULPvPbsb+jvkAVMYSWhn8wMJB59M3fCmH0EqiK9Y/GU=;
        b=MbIrl1nTZj0fH5pkmkrKgk/aTWjGuOE/qapnhvB9mzcce0qnztpcV7wZdgGZkx+SxJ
         D0UV30FmuFqB100sfksqI1Xiu5Wthq69lmYgphgMH4yn+YuNV9AUnOlCyEV8U8ST1izd
         IWSoaFhzi9ffGFlL95b3Iq8oLLcJ6k2PhNxEIDvY5QgIQTGPzgOufUIHYEbCg6qpmfoN
         PVoybC7hKRsSnYYaDqUDkDmm2/F5XGJeMnZaqoV52LXr/OzLimNW88sSYK+oWZsjs6ik
         hMYL50mTCViwZHQA0S9z8NxgEGFoBoY/9xXfZfLkC1v9rcwpzC+yXgBSDJYF7Z0pfT4a
         pLAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385529; x=1797990329;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ULPvPbsb+jvkAVMYSWhn8wMJB59M3fCmH0EqiK9Y/GU=;
        b=WlX9qevkjSrsQwtF6RGJTKXcEOzVq+vKA3H32Xtx8aZAZ2paVhXbbctSKBzyDVDqhA
         qkc6qHhwB98YibP9mqTYWWo9x1dXWMmmLG5pv0Rkq4i8NcYnXs9PwQU3tS4Otep0OeGd
         8H4WjjP7UrufXrYNqhxYtwa6sD3dE52fQq9mbvIFH513XW8/h8qdFMxCr1v85mmioyK4
         JePIah4bi8ZYfHBqQsVptwBZ02hRMhVM7w/Wqa5E9C9zL/hHAWiCokul9fTAtWl8NKqP
         cdvMA+wXHF+Wb5hvux6yb6exCv0ZB92oKoPBsWwkzimy9eXvRrT5RRw/7mBpiKeP/7B+
         Rf2A==
X-Forwarded-Encrypted: i=1; AL+hErEFLBDtbscB8B21Rn75Yoac8h3PeIFBxbiLQM6ArGNtDW/H7I6j6EzS+0s4wBES68IVsQ3zWwe+12zVHgQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4CkIHAzUrOTK4TTznPWp523Lh6Iy/OZf0gcFdHCDnNW0LEBIo
	b4snbJGQJH0TVdfGHUfj8XGgFVkcQLyDQ4swg+qZZLLOetxamxC5B7/Tau9UtwzxJOSE2XgJfza
	MmqUvBrdK2cOHsAZPpmoer0R3xvhIfCBiWF23VW3KKVn825ew9MiOilDADeX5xPBcPJg=
X-Gm-Gg: AZFdTZeIbY1Y01jpGgXL82onfdV064WfXNBxjDLf+Fn3R/Vfn4JTUKyV7GaVhGapYOm
	rEQKnnwXy1G5RIMzT8Ikz/FGhKOku8gdXBA2hhTt6aO59IUIK4MBX2NnKv8EDVHbT+voaixuUwm
	ZNsFPE2/wtAIJO7UXzBi9dd+Lar9CcZ8Bw1Yq25j9GpQNuloJOVnoWcKpXf8lEgS1A3obWvd4y/
	rLdKNVeJEbqf7235RXA8m6yomZklHmt57xR+u8K1TGS8ckEcemsSn4+eKHbuRGppkPkwGOPH5GS
	f4eManROb8oTNvWTGIhkLZgUhoDlIAPmlEnaMK7mmFJL/fywTv+MhDxYLGEynYVKt5ZNHEvFgPX
	EC0EUU+mbFzRws8fTDwz66Ss8rWKqKa8/mt0OlQx38CYhcIB9OkpcGPpPXmLGqzLxx671eBTeaG
	J8T1fo1JSMuzlJZw0V3WMsFJF38GU7jpTglQ==
X-Received: by 2002:a05:6a00:a17:b0:8e0:5ce4:8088 with SMTP id d2e1a72fcca58-8f0a048eeafmr608668b3a.6.1797385528981;
        Tue, 15 Dec 2026 17:45:28 -0800 (PST)
X-Received: by 2002:a05:6a00:a17:b0:8e0:5ce4:8088 with SMTP id d2e1a72fcca58-8f0a048eeafmr608649b3a.6.1797385528430;
        Tue, 15 Dec 2026 17:45:28 -0800 (PST)
Received: from [10.133.33.82] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm3411831b3a.22.2026.12.15.17.45.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 17:45:28 -0800 (PST)
Message-ID: <f0b78559-bb1a-4b4b-bf81-c7c92b4628f7@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 09:45:18 +0800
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
Subject: Re: [PATCH v6 4/6] arm_mpam: Add support for memory controller MSC on
 DT platforms
To: Ben Horgan <ben.horgan@arm.com>, James Morse <james.morse@arm.com>,
        Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini
 <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com>
 <9edcc425-0884-49bf-8402-0f435af052d0@arm.com>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <9edcc425-0884-49bf-8402-0f435af052d0@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: K_MKfKg14NZMsrdTvZ0xV0Jfx6-8hv2z
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b21ed39 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=Ikd4Dj_1AAAA:8 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=auk_UbF8516wwjIPHRUA:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: K_MKfKg14NZMsrdTvZ0xV0Jfx6-8hv2z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwNiBTYWx0ZWRfXxYKiP/HVsQEM
 By1Xqp3+GtuFldNdMmfjXo+rbndCdFcUrp2Guf2B896lNoWlo2OJvnhRIBBF/vqVY51tvRSrwCz
 uPzOpoNfI+F3fCsoRDwz4VAwYv/g1KM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwNiBTYWx0ZWRfX+ksklZIKgFY0
 wdEwIKyFwdzdK3IjCuprnUj1YVXaqlBvVrGilhvHq6RJfb5qFWSn+mDXpGG8YCeAwTw5L8AUmpJ
 i3b1j6onkIwmHYokeS1pkvQMV5OCxrzgccwKZFTPMYUuAv0s/Rcp8PM8DRRIacZ71yl3ZhghuXu
 Pzpoq1/JeHL7LaHc+3xhf1KIXJjBKDoz3PgYz4Mu1LhuOSFGsqhKjKMTADwo8ICESjptSEQ60Bb
 1QgiLlb8NmZj+5ONeAFKd71XjwbBGOKsduU53Y7ok5U7Tp4wrB3t0I3RkBCng2zDCo3OgTszg+c
 qdM3mdCJooXlHls2+5bpOpPmMNI+Id/HwjkhrrbnGfA2c/J02+5np2o0NDhzffJQ/mvq5kbvVNT
 GmvSvyd9ZZMnCoY1kzGkosEuzAffm65YfsSrcA/gXWUuJZUlDU1lozHodT8bxqGvM38P6eATanl
 2LRTeAu8xlHHSqOW7/Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160006



On 12/15/2026 6:57 PM, Ben Horgan wrote:
> Hi Yin,
> 
> On 14/12/2026 14:55, Yin Li wrote:
>> From: Shanker Donthineni <sdonthineni@nvidia.com>
>>
>> The MPAM DT path only handles cache MSCs. Memory-controller MSCs
>> cannot be probed yet.
>>
>> Add support to discover memory-controller MSCs from the device tree:
>> derive the component id from the NUMA node and create a 'memory' class
>> RIS, and treat a memory parent as accessible from all CPUs.
>>
>> Signed-off-by: Shanker Donthineni <sdonthineni@nvidia.com>
>> [ morse: split out of a bigger patch, added affinity piece ]
>> Signed-off-by: James Morse <james.morse@arm.com>
>> [ Yin Li: fix context offset conflicts; use u32 instead of unsigned long
>>    for component_id and compare against ~0U; drop the arm,mpam-memory
>>    handling (a phandle to an external memory node), unsupported by
>>    arm,mpam-msc.yaml ]
>> Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
>> Tested-by: Ping Li <leeonion.muyu@gmail.com>
>> ---
>>   drivers/resctrl/mpam_devices.c | 44 ++++++++++++++++++++++++++++--------------
>>   1 file changed, 29 insertions(+), 15 deletions(-)
>>
>> diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
>> index bc8d45a3a392..51cb7e691e1a 100644
>> --- a/drivers/resctrl/mpam_devices.c
>> +++ b/drivers/resctrl/mpam_devices.c
>> @@ -366,33 +366,45 @@ static int mpam_dt_parse_resource(struct mpam_msc *msc, struct device_node *np,
>>   				  u8 ris_idx)
>>   {
>>   	int err = 0;
>> -	u32 level = 0;
>> -	u32 cache_id;
>> +	u32 class_id = 0;
>> +	u32 component_id = 0;
>>   	struct device *dev = &msc->pdev->dev;
>> +	enum mpam_class_types type = MPAM_CLASS_UNKNOWN;
>>   	struct device_node *cache __free(device_node) = NULL;
>>   	struct device_node *parent __free(device_node) = of_get_parent(np);
>>   
>>   	if (of_device_is_compatible(parent, "cache")) {
>>   		cache = of_node_get(parent);
>> +		type = MPAM_CLASS_CACHE;
>> +	} else if (of_device_is_compatible(np, "arm,mpam-memory-controller-msc")) {
>> +		type = MPAM_CLASS_MEMORY;
>>   	} else {
>> -		/* For now, only caches are supported */
>> -		cache = NULL;
>> -		return err;
>> -	}
>> -
>> -	err = of_property_read_u32(cache, "cache-level", &level);
>> -	if (err) {
>> -		dev_err_once(dev, "Failed to read cache-level\n");
>> +		/*
>> +		 * For now, only caches and memory controllers are
>> +		 * supported.
>> +		 */
>>   		return err;
>>   	}
>>   
>> -	cache_id = cache_of_calculate_id(cache);
>> -	if (cache_id == ~0U) {
>> -		dev_err_once(dev, "Failed to calculate cache-id\n");
>> -		return -ENOENT;
>> +	/* Determine the class and component ids, based on type. */
>> +	if (type == MPAM_CLASS_CACHE) {
>> +		err = of_property_read_u32(cache, "cache-level", &class_id);
>> +		if (err) {
>> +			dev_err_once(dev, "Failed to read cache-level\n");
>> +			return err;
>> +		}
>> +		component_id = cache_of_calculate_id(cache);
>> +		if (component_id == ~0U) {
>> +			dev_err_once(dev, "Failed to calculate cache-id\n");
>> +			return -ENOENT;
>> +		}
>> +	} else if (type == MPAM_CLASS_MEMORY) {
>> +		err = of_node_to_nid(np);
>> +		component_id = (err == NUMA_NO_NODE) ? 0 : err;
>> +		class_id = MPAM_CLASS_ID_DEFAULT;
>>   	}
>>   
>> -	return mpam_ris_create(msc, ris_idx, MPAM_CLASS_CACHE, level, cache_id);
>> +	return mpam_ris_create(msc, ris_idx, type, class_id, component_id);
>>   }
>>   
>>   static int mpam_dt_parse_resources(struct mpam_msc *msc, void *ignored)
>> @@ -2543,6 +2555,8 @@ static void update_msc_accessibility(struct mpam_msc *msc)
>>   	} else {
>>   		if (of_device_is_compatible(parent, "cache"))
>>   			get_cpumask_from_cache(parent, &msc->accessibility);
>> +		else if (of_device_is_compatible(parent, "memory"))
>> +			cpumask_copy(&msc->accessibility, cpu_possible_mask);
> 
> How does this work? I thought you were allowing the memory MSC to be at root level.
> 

Hi Ben,

Yes, this series supports memory-controller MSCs only as direct children 
of the DT root, as shown in the binding example. The existing root-level 
path in update_msc_accessibility() handles them, so they never reach 
this branch.

I missed the "memory" parent check. I'll drop it in v7.

Thanks,
Yin

> Thanks,
> 
> Ben
> 
>>   		else
>>   			dev_err_once(dev, "Cannot determine accessibility of MSC.\n");
>>   	}
>>
> 

-- 
Thx and BRs,
Yin

