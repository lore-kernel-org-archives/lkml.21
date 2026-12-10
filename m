Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891274;
	b=OHLVQn0Ly/6cAUNE30iFrLvG1FkH+m8ewKDh7qINOi1AEmudPfGzRLIehXTdMMhvKnoL
	 X9oDirUl9TwYQNwA2gRe017i7ZKcesEl+V7w7R5nMqDizEcl82dM2rrVi4CBzh+mDv5vc
	 bTjPXjiFeR5zpcVpcAtS+ejJoP0CibvvfP8j9Rmy0sLCCz9gjpqGEh6z7uoVzApuOH+lE
	 ArHPJY+o3P7dHmhOxWCaNlU4b5AAAVt+YjKw+IgN8qbMtV0+Yhexuc84LKSveTPfDbt9j
	 ZXrNfRGz5NfaTJW83RGHo5MiAUj2/lYFjPsXh+EgGX20t4d+SHXHTxjcw+RMxHdNR0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891274;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y0LI1pBV9wAXU8zvzblQMobiShm064AWionsLYhddhU=;
	b=J9UVzJH8b6gL1VWN0apurFPqakGUDZR9Q/lQhEkjDgWzDVC8x/kHmur0z1bJDcdgsUh8
	 iHj2ZMQbC3Wu/e4Fl9AzllY940BjM9d8+oqdFNzMrSUXq4BUMYT9/RDKssQ49uxSNWSYL
	 gNQwp2iXaef+ZKIs7plfaoiO2fmIC5onWay6R+Qfst1aOlP9w8fhsFY/9/hVHotilG4wB
	 IK7G+OumJwBxDFScQYhUjEWibMHgp5uRkSefCXb7DdRyBbeAYw2ATJHk++pHiREOcv5nY
	 I0ipDx/lwPkfbP3uHOifJH+n7SmvOvm1qV1w2BuoSZRO7vV6+DCzfdbk6SlgBSU3VHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nWLTRrEo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fE7xY6cj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C459606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C459606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nWLTRrEo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fE7xY6cj
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6AgSg2749118
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:27:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y0LI1pBV9wAXU8zvzblQMobiShm064AWionsLYhddhU=; b=nWLTRrEoCSCnESoj
	+oxhXs44jt0O0O42SRJNe86ZeOKlkG6QcE8HCx8f6VPndFf5MIJ19wS5NMNi8VTw
	tmUoNCoZ+4sc5K+LHOs7QpnLb66hrD/QG72ZHDsTe41fEgAuNCTKmKj+kr4FCoDn
	o7UoESBuUm3umVHGhP2pfVB9hbDppqi5M3+gua3fbhFWfxp3KWEo6izWSdhC5M/2
	GVMCYci1tfn88y6RimIPCGLeJgYO+Jk7tMnUhiNVu8t4JIxPDwIZhgkdgn08Jv9U
	SJosF5GslcU+kEWU8gfmEdZ3D4X4k8xPrexs4Po9UgtPnkSzEqHxtp30vcQhcr6+
	WAs+xg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bb9d5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:27:52 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so607386a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 00:27:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796891272; x=1797496072; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0LI1pBV9wAXU8zvzblQMobiShm064AWionsLYhddhU=;
        b=fE7xY6cjmPqoukOy/p9DFnfow/5MEEZqw2qxQwopfp8ozEydszUQorqf2g0T+XQqqq
         fqNnavXu7c5HWMYyk8EX0lEH2bb/c+4lw0aDB6McKbhKQvLbS6i3iSROPEFJUFmhqUfv
         8pItAYvxlaohVeaQYeZZPhm1MjNiMJUJp7swlL4+TbZdQAidxPD5s2rHEORUg6rqTKO9
         T4ufqQnDK49vWcdyejuhFp4nAf23PcWuaDQkY8GM3DooSrYq0Z7zjsmphCocXAl3Hmuj
         i0w4fLqxEuhp/cPLPpEeL5Pq9emNchovR/6AkuBe6cdLc4RYgVGqwfpkqGpABIyMF/71
         6k8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796891272; x=1797496072;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y0LI1pBV9wAXU8zvzblQMobiShm064AWionsLYhddhU=;
        b=ffNlTEZ7rMMng4tgFYbv3eerCVUW7su/7N9xacx7ZW97UNYBFF2B6UaKOd5JXnBx5z
         XjLF0fkXizFROdCq0WQ7WpNurOLFkOscUrPtK4x14h3rmVpC8tzBIqJQSN7Dzz7swrpD
         +uK5HIyvdRiZefFlfzFhvmfBtdsotAxOhn4ndJmP0k+e5j3CCHC71PfDISF1QcpwTz/T
         xYuIC/KgwBcExkRH28iv9ZN041nINRDoOhuHJyA33ZFiXlUAXDp0fWnq1EZQb4qwTsEp
         iO6r7vm01cm2Y22PQSl/2SgAfpVLfp3YhwDHl6MjMouU32LEdllnavMlxt17OlsREkv/
         5A1w==
X-Gm-Message-State: AB4q+uHOpxfcUkx1R16vFMn0Pr++84kxgUQr++JXeHG8I+XFX2WILR1p
	nDYIXXAmf16EibbFXVWJ0zrJFUf0mvuvEOYqG9+M70Q542KbDeTA+AwF6Hz2roFZD0AfDU7feL7
	4wMqYPSr5CzX/d53xsV9Aeal+A7nCbCj/Nl4HSQZleXFCpgcNrUQ4Lpaq9MSP7BQTTI0=
X-Gm-Gg: AZFdTZezN8l+sw2YKaYQUvoYJC/ya3k6/W7vb5xtroGKUXgRh8DQ6qG1MNatBAlafuD
	FJMg3/GfJz8WFy3gz3XWHjYwel6ejVL7gFksrpwXsoLuY7o0n24DQ80StcT+I4p/vPtzEdxPJf9
	Z1XzkytiFYtreGLW4ss5VTqQ38Zk6N5VhSep4pxbDFe9PClXecq+GHSDZT0hvqWzDsBEX1RGTAr
	hd3dm6VpG2IXrJ7nlJuRPbZH5Vx/ZZWt22H8HG+/SDRcLLkLkqBUn45QunT8r5ZmbPnZ6VRFKLe
	Pjw9sg1aFUNol2IVblRAxZDL7eSnFiLW+HYYWavvGb+46tkohef0Cc8iEtrwcr+6AYGoAunTwn+
	pDiS4+lbXj2H0o9prglkqX5xjv8CSJR8HUlrZAVCN3w44cT4yrk5bxveF0NKpQsVBsQxomHQvkz
	0zgJY=
X-Received: by 2002:a17:90a:4ca2:b0:3b8:adcd:d078 with SMTP id 98e67ed59e1d1-3b8adcddc8emr35798a91.8.1796891272004;
        Thu, 10 Dec 2026 00:27:52 -0800 (PST)
X-Received: by 2002:a17:90a:4ca2:b0:3b8:adcd:d078 with SMTP id 98e67ed59e1d1-3b8adcddc8emr35778a91.8.1796891271520;
        Thu, 10 Dec 2026 00:27:51 -0800 (PST)
Received: from [10.239.133.243] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b826sm2888227a91.13.2026.12.10.00.27.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 00:27:50 -0800 (PST)
Message-ID: <f0dce641-b990-4cbb-8ee9-b848fcdd09be@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:27:44 +0800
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
Subject: Re: [PATCH v19 3/8] qcom-tgu: Add TGU driver
To: Suzuki K Poulose <suzuki.poulose@arm.com>, andersson@kernel.org,
        alexander.shishkin@linux.intel.com, mike.leach@linaro.org,
        konrad.dybcio@oss.qualcomm.com, james.clark@arm.com,
        krzk+dt@kernel.org, conor+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, coresight@lists.linaro.org,
        devicetree@vger.kernel.org, gregkh@linuxfoundation.org,
        songchai@qti.qualcomm.com, Jie Gan <jie.gan@oss.qualcomm.com>
References: <20261117073305.3854951-1-songwei.chai@oss.qualcomm.com>
 <20261117073305.3854951-4-songwei.chai@oss.qualcomm.com>
 <3dd2526d-9970-41ad-bcf4-594566c7837b@arm.com>
Content-Language: en-US
From: "Songwei.Chai" <songwei.chai@oss.qualcomm.com>
In-Reply-To: <3dd2526d-9970-41ad-bcf4-594566c7837b@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfX5lHslw/aSwx2
 8/s+0zvS8qDJnl0dvnquqXhV7rba9XBQ25JQV+Xp+e1SykG/vo5wKiL9pb10Qv51I8suuOp031l
 mEmSXHazh2EjwewrzVpSZxZCtjgfMts=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a6288 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=ZDCVP6VgcaMs57-pd70A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: Q6DdWSYlV9IaCV35nykGNNbYcPLZEJnI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzMyBTYWx0ZWRfXyCjGnwz3M2mq
 m1++eyUoA1vFkPjYNHPomxfeHuMBwQHz/oFzLbm33rePoWONCQau2Zmkx/BzaROzVJnxU7Y81au
 4DF5T1xGNwHg20XDzyS+zjPBtN4XWTgyP95/GScrkb35Qt3oTCxZjS1V8zWQis4HklJQfqfVdYx
 sJysVxDBKloiX81D4JD9I9p+jm5Zi9nl9LtcwCzZQKWuYAyfoS36VBNH4dCBL0JbsWFWK8Fd4uk
 mVErKYmHBuWMaSRUTaGbFXmdcyIdKx6qNcgbahfoqsFzuDi+CTV0u0fzxXaGjvwAxNWPRxqza7b
 Co7UdcICbod0A1T5V9H5X0PwrufoY77HkyLx9AGIMpvjvteERzSK8H4xEacbaRMUJtACcGCQYho
 AGeBFZNP8WkRmKpLQcHSN2Dm5VZwkLDCv6HxmigpAzqWCgbTLoZLfj0Uk3ivvz1azur/S7s6z/i
 Bj8Br6rB0IVfPJA8Y1A==
X-Proofpoint-ORIG-GUID: Q6DdWSYlV9IaCV35nykGNNbYcPLZEJnI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100033


On 12/9/2026 6:55 PM, Suzuki K Poulose wrote:
> On 17/11/2026 07:33, Songwei Chai wrote:
>> Add driver to support device TGU (Trigger Generation Unit).
>> TGU is a Data Engine which can be utilized to sense a plurality of
>> signals and create a trigger into the CTI or generate interrupts to
>> processors. Add probe/enable/disable functions for tgu.
>>
>> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>
>> Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>
>> ---
>
> ...
>
>> +
>> +static const struct amba_id tgu_ids[] = {
>> +    {
>> +        .id = 0x000f0e00,
>> +        .mask = 0x000fffff,
>> +    },
>
> AI review complains about this :
>
> " [P1] TGU can bind to TPDM devices — 
> drivers/hwtracing/qcom/tgu.c:821, introduced by 0463370b7707.
>      TPDM’s ID 0x001f0e00, masked with 0x000fffff, matches TGU’s 
> 0x000f0e00. If TGU registers first, it can claim TPDM and expose the 
> wrong register programming interface. AMBA does not use the DT 
> compatible to disambiguate. Preserve bits 23:20 in the mask."
>
> Please could you fix this ?
Fixed with ".mask = 0x00ffffff"
>
> Suzuki
