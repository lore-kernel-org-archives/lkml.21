Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967284;
	b=VMDV358o94X/WJVX/Bc850Ha1uEOUTXKuOsttJZTTUuGBGcFzEjUp1E34nDlzlMqCr5a
	 +2XIe6HlmBzuy3yt43wYrsBovDDikx1iqSEKfxSFk9Y1lcHmGaZ7KgZvYE9jc7JMAyTa1
	 VsfKEWAguPf8HQOsynqFCN1ycqIF6s+bEjg2SMiwQKy1hjh6sncaB04zqxEtLFUURvmqi
	 FPt37ue+eKFcVRIsQg31fQD36TQ3jPV1311s/j3NKuUmoD3aOocYgs8biIEN731sWNAxe
	 eabfiW71JvKZ7DD2THTHwmdtwYJoAupsU97YhRaRAW+IUOUbe+/4nTG7p1ObtfsW4MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967284;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d/oNU4mwZj5yeZIHdd+8gX+j7Kvb1722BWmx2MmTCxM=;
	b=3L7SdclVIjHGGb7MGlXMNGj8Xuld4hoZpYqMk5IhQxsRwMMzV+p1DrtBQQ/b+yH46DjS
	 GUD/t+HF+7qeTuW6GUL3r53++z0cjNew8Z7a9rgZKPXE6BY0r42sqmcm+Xydla5YR0rs3
	 7y3u1voo/ronfFpSpXxwnprs4pt5sgbaEf9vMUEg5XfwC5M8fT3dpmwyQF0F6aZM+Vjqu
	 sfFK6av3tlStxVPZEZh1yS3UKdxTS2i+qc+Dx6eNkluWjrJd54ZRAAuBP/VZb0yY+XltN
	 RA+tdswmln8/AqU6s4BgQuyLvC4dnXE1SO6ISbQ/pttrUqTeYfVKfnOHSAOqXlAnyqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WY6AX1Hu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ke0V11H4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF13F606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF13F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WY6AX1Hu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ke0V11H4
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uBx43730540
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:34:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d/oNU4mwZj5yeZIHdd+8gX+j7Kvb1722BWmx2MmTCxM=; b=WY6AX1HujXOlMcDB
	9yhoqjBxW/cWdFTUHwT5yjUvdUZgiuQY4DXSmi1Oc9wBDyDgyfvWwArLPcO786Yt
	QnGpwzsaLHoaTBoN8qpQBS7vJcC1zVl6/VY8ZFXX8TjAO6VzBUDyDVFsgqJwVhpZ
	rpqKtHalHcYiHLY7Ocz29OaTaci/BpBulMEsfMyJ93CF48NURueAece+yvzfeFD9
	GaTK2sco4ZE4zaJJhMhSBFIJUrykP4TUVrX5BM8s0cobWcJEqobQabA/CRtKMWnT
	4/RflD+w5sHtew5uiZvfbvayUi65ScBYQhRHm8Qn4Yu5swz91rTl9FdgoPHZma96
	nk4zfw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcdbt77-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:34:42 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b58410c467so698473a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796967281; x=1797572081; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d/oNU4mwZj5yeZIHdd+8gX+j7Kvb1722BWmx2MmTCxM=;
        b=Ke0V11H4LquFET6R1mNnM92XriDEGFthykA7HPnEtbIT0gHUEk1efrcfy+AdsnChmT
         6CQ+g840DrCSfyNX80zkrr/SC471vKNtTH9xtZINjgv/vedTACGFP2XtiL9VTENeEvzf
         lRNdZpUooILPIfDBY+Ea2YwFWyS1mPP8a/Lc27YAb7V7u04RF5x8W5xwD97JvoaAVUre
         efTgUMoTHgfcwmXOZB53epAP6GoE4qV25fOB2yFq9Z6GVSEgM7lknFShqasNwq0rExrU
         OogV/0weau4rcbVi26zbRkF2A3CvEkF808Sjqi5wMfj/ccHSmYkRsZXXc8sQ+ni7Qw2W
         so0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967281; x=1797572081;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d/oNU4mwZj5yeZIHdd+8gX+j7Kvb1722BWmx2MmTCxM=;
        b=O7SLHNGpcHMSAXuA9ZMa22nPcQc3LuRuPsZnoSulV9O1tDxCHDspxWoFQlhCtmxR4N
         SbS4X4juI0ACA/0EdH9g0vUIUZw22avqCmDJNIZJxzb67oZa6rYsRsNGxs8tuW75pIJ9
         FBvONZNnwlmSWTcWg4biFJFmSLIFbouguhz5FG3gxnT4yCAoPmZndyOGn08p1DqaCWHs
         VE7GvsuctJjq3cC/25CxU1T5cvpXtDIicfWsUP+yieHUsXfwEJswTtLFOb95Di/bBPNR
         Lib81R2UxNMh3/7zBdcS3+z7eYVrzRfbWn9lSR73Ucs1Q9kRRfPfU2hN749aZHrP9cQ/
         StAA==
X-Forwarded-Encrypted: i=1; AL+hErHMixgI/fF81BQkt4r3hH6F7jHqbnWcEfsMb+UJ42I2D0Ct4o03XfbTXWajfCb2EWZj2WWcfqUJub4noSM=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/+cBGQ7h7dRqIYzu9TbXf6WKrO7O16nsuL5HzfxcmK5u0J8Jv
	bXa2ymi9gdJRZX0KFA+mnEc+YOpXzjHvK7urlVHtBOmrV4m+rflx8iNDlggNNtflZlHLTY2EQZ4
	kmyx2qzX10TIbVeHEDVHAY3dzK312NvwaXuXRe6sj/fjAsLvE1TpR0PwKEEdn+HIejso=
X-Gm-Gg: AZFdTZc0k8XI1HIxkfSA0ND5qH6MS+tE1l7RRYKHexrhsHmit/d1mG6MudWmUfS9XN2
	naOE/eoR0FPhlfGvDi7EXmH6rtslae/hEaEu/aMeXDk8pk0KKfQNsO7I+sgsptCMH6hZya7qY2a
	4hcCN5OazSUFDAd1txKrPx7PzRP6MiJHjsbae8BRAdZbqbreZ/8iUmaUJegWFPfpL9DwDH6DGtf
	JI3h1y/DnwSaqGGEDbuGtylVErOf53g4NV2ahL6iYxoG2vt87E7BSM5mmCHe0ee7FGKBVp+JdaV
	ePZXCNgIgXfaBpktdnuAJa3GcGN1AInQaeF7SArKjhpG8lxq99GxKko7RRf7wKrgtdxUI03q7CA
	v/ajqRoDkd8K1uq9sOS7N9m2c4qSkbTbmAImmLyjXp19bTomzbWSHKHv+hDSwUOrPYpSJryVi2f
	pg
X-Received: by 2002:a17:90b:58c7:b0:3a4:adea:50ad with SMTP id 98e67ed59e1d1-3b8ba7ff683mr1340589a91.27.1796967281630;
        Thu, 10 Dec 2026 21:34:41 -0800 (PST)
X-Received: by 2002:a17:90b:58c7:b0:3a4:adea:50ad with SMTP id 98e67ed59e1d1-3b8ba7ff683mr1340556a91.27.1796967280980;
        Thu, 10 Dec 2026 21:34:40 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7ee535bc1sm811898b3a.3.2026.12.10.21.34.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 21:34:40 -0800 (PST)
Message-ID: <cce13e40-dad1-49e2-8f42-ae2190fd1be6@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:04:34 +0530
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
Subject: Re: [PATCH v6 1/3] dt-bindings: media: Add CAMSS device for Hawi and
 Maili
To: Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
 <20261203-hawi-camss-v6-1-6a30cc09a064@oss.qualcomm.com>
 <179691312918.54960.12189951133144770045@oss.qualcomm.com>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <179691312918.54960.12189951133144770045@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: FVVm8xkVhlL_3u5v-hgFez3SbDYLOyON
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1b8b72 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Lxt2x00cCrbBT_V9EYcA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfXz+2Qt0+OlpE1
 CWdxQUqUwCJguzikJexaYkAlezGuzYyinolWgZk1dOiQTZK/QArOoSbG9bPk4dYHtLHJd5U93w1
 IVnXB2l8W10BenUq2Zs3z8p3TVC/eqA=
X-Proofpoint-ORIG-GUID: FVVm8xkVhlL_3u5v-hgFez3SbDYLOyON
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyMSBTYWx0ZWRfX2BPPS4RW5TM1
 6ouwHIxifQNTRDQHnymGmXYrVVqFNo/l+7FfJVN3nM/rgo0L9hkTJzHi6Y4F7fTxDucotJZECxc
 q/4P5DIjXNOegZX+D+tBRLEel2mp8T5S5VCS6RiJqgIJjVnguLP5DnwBJ0AV1EpeNuGt1kcgYcS
 YkQk01/iBe6QqD1CP9banlhe06VrxAJKLzjh4AG9VAtg/C4hX/z08AtBaxIMmSaXb78uDwI/MAN
 lSdS158DAOPkWOwOKKK2PW2ESo/5A3FwfYHvpAo+uxUASB5cqKGrdPJKn7MIfDjt+R7dZhUGJ8u
 1lYTtOwarSTWN7I2T0tQDHnWx/syfPZLVev0gCiyxHxYeeWd3I9uMAlnf3GQhB+7LV7xauugBQW
 MoCuFZFnJl5cOXeIgy1sB1aiUb/EeCToETHhfG2MNOKdEg9pF08CgiDybHE5PfshpzlCI5EUgif
 0NzY+5DCYOvjcrHem9w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110021



On 10-12-2026 20:02, Tyler Baker wrote:
> On Thu, Dec 03, 2026 at 01:47:40PM +0530, Nihal Kumar Gupta wrote:
> [...]
>> +            interrupts = <GIC_SPI 601 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 603 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 431 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 605 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 376 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 433 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 436 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 457 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 606 IRQ_TYPE_EDGE_RISING>,
>> +                         <GIC_SPI 377 IRQ_TYPE_EDGE_RISING>;
> These are the Kaanapali example's interrupts. On Hawi and Maili these
> lines are ESPIs: GIC_ESPI 665, 667, 495, 669, 440, 497, 500, 521, 670
> and 441, in the same order, which is what I used on the Maili MTP.

Thanks for pointing this out. DTSI correctly describes this correctly. 
https://lore.kernel.org/all/20260923-hawi-maili-camss-v1-7-cbbb42e534ef@oss.qualcomm.com/

Will address in next ver.
-- 
Regards,
Nihal Kumar Gupta

