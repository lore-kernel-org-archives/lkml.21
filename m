Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102126;
	b=4Dtj47Hl1/qrbv2gbBI4a8jq5/txQ7/Om4GOpPKwp0p0mZ8HUes2NnOc1hlyydW3QoQ0
	 0XMYtSDt/ci+jzNIpA3kIZiA1n6oeT7hgS7jXejZIfac51MEBDjN/YfOMvboLrnc3scZX
	 cp1PJiw1TLrAHUUBOfpek4m+qF8+Fc1tvAYq3ssSWfYpzj8s6L9DtdL4W897XCC4TbRIu
	 UtulcfvKUDi/LEF9RvbXIq0C3QCZEGHS/agorxz0uX48gu4Ve9DZrAiCWN8jVs1pHjwZA
	 o7PK5GeroYy3kZBQLnY/PUeyxb1t6JTIlHlNsbT2Et0FndsE1tn0kmDIRR153du5wLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102126;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QIPnWA0AEXYf6ovG91ASAc8elAZAo7z+eXWV76t3ptQ=;
	b=LawZ27Ejn9C7UgQrix8gW3pJvEad+3AJyPVZNNr7DG6s0wpsyeMHte8WFQO2cbOGq2Q7
	 dZSKyoQt1umNUzRmnjImnp295jpW73Rlb3HD7CvK11/e0L1L2ALBd80opZJFPAZuez0gU
	 PKUOEKvF2x4+YP6FFMC9Uf7/vP8Ck7MrWgG+Ew1TwpdpxIQ23ZvajNtkPDcaZKKTEq3vA
	 wditVrftC/LtXRmY7yrUsKJUhu6U6BfiGEqRjST7xONJ9eH2ar0oPvJF1t0vqoVqKGBGB
	 hpeb92sqeyAbrbnMJo0G2Ha69pLwhrIGrZRO6LGgoMCw9ZpTd3gjMODeY6URO7HqitQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyiFWWai;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J4ioZ9P0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 233E7606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 05:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 233E7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WyiFWWai;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J4ioZ9P0
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B14tonk742377
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 05:15:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QIPnWA0AEXYf6ovG91ASAc8elAZAo7z+eXWV76t3ptQ=; b=WyiFWWai4rfdGgdf
	Jx8K6kErIMltNOESbNNqTpAX3rMXBVwMTM9zvsqa5ON1nrCfdWdKLOfglpCILnjh
	OJ8LQzWhaxaD7jLuNVoFt6RHmSHcH5O13oX1MeWF8D1HD8b9zjq9I32W7W4im5KF
	+7vsdnyErlwnZsaq3n2kNGjqw/fd+HhcHo29iAVysc7uUhYpSB+MTefcBZ5iBhM4
	GFy3ukZ7OsbnUumswsCJLb59MR31yuJdNmFM9D9CfEpvj++VFFCu8cT/p8EA1KXq
	2ZEOuK3TQdPAFYq3Cabsgaj1juQCmWbqSlw1cOAMHH6lTs1k9SiB64HqFGZFXGkd
	o+qKJA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4r220-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 05:15:24 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so10049889a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:15:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796102124; x=1796706924; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QIPnWA0AEXYf6ovG91ASAc8elAZAo7z+eXWV76t3ptQ=;
        b=J4ioZ9P0/AP9kq29/eQkwpJyp/eQ9cE0QHODBMGcnLDmsPBE9EhL75SyZgLy9CGIwx
         UZwQudAfJozwjYPvNbn1GHqB2te8VRhC13n1VEUElXKK2/qwfdnSS41m2MDdE9adag2O
         wLWalpus6MPQH26VXTEjb3vHpHP8AJHR8svS5GmO3vwYdGBNL9JXfTEcjrFIiVBCBbFA
         1ljICs/+nD2iD/p0zgZQdGVZoUi6kNYKPme2hs1gQebG0Rknzyi0HpTF8yZ3hMldGYfm
         sOHJPxvs8fzaoTl8k9KTRaHek7Ginm4t0d7iZJh/tAOTr5hSfBxcHhBMWpd3iOYR2FSg
         Qm8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796102124; x=1796706924;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QIPnWA0AEXYf6ovG91ASAc8elAZAo7z+eXWV76t3ptQ=;
        b=A13z8mZAvbLHVBoGHWAckCQjOYC4ptMq765G6z0HhC1vkx4LN2CkxEY1eDilSFL2B0
         2jaNjeMIVSWSRYK+SIb85L40Po+nWOCdzDt2nStBk7zlBrbhCCL28uZykZMrREFapKH5
         6W/EbsYNmd2Cb/gqaqyvtv6hHMqqEe1lbuKjT1eD1I1E64OQaKC6sx5gErXxhJetiqBi
         H8EZRnn/ghQDcUpezkfOZmW6FpNv+aG+jkFQuX19wlrJDa229wtW8GIH+PVQc1mPSnQW
         UOPVb3OzQMq+XoFcS2N5aDyrIPeWgugSZcSlP8TZJDuFCG6NwIKFXaNQ5LLqIreCqAyv
         /vig==
X-Forwarded-Encrypted: i=1; AL+hErFe0l7ULbk0rXG5YFnZWIffn8JQsa+3FT7Sk5v9gQYopYiFi1ceu/mMg2Z+MZ/WDXMLQgexJxl4WiPlTTU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8QhXjCAYnr5443Tn2oQI6tIT0dDRJXJZMEtqfR0pBNj6AJio0b
	5hNdqCbUY9pVD43BMd/S93NG1/b4ooflg6amn099aQNWFQDjAqL/1WwowIIiJToslIO6+pCqrhr
	3zkq+srvxju3vSTUXXZHscLDWPOadBn9WKWmxzmZjFrBU/y8epdZhHDONTzWRRCyfM98J7+3amE
	E=
X-Gm-Gg: AZFdTZfBD3bHacW5efo3i1OSqzeAGnFf3cEMMqdbuKMSd3WwPE1Yo6sN65DJENsh9Ct
	aVONguLya4eSHCPrmft89vHqXnfZqC2v7N/Ls0Ygd+NzIUt9rhpKzSTXU4rsCjHzGcCbRHEvQI3
	BVOFkyQ64BY0TaUbBJkRknZ9mw3xTheZ32Ndl64Pgbjb92EO5hTszk1lirZ2EEoForSdh334nUO
	ZcONGIrJM6fZgwUR+XlK0/zHCM0BT5MqSLDsCABMbXtTi33L+9Ad4LQHgybD/xyYBeNTHgTed3n
	Kiz3X471fd6Hhvc6yl/mHbNvJakHYlp8Gi07IoQLMpZysX9VPa6MHuxx1HhBVhSpk0EpESs2hzR
	NEc3zwfNv9+D6AJID4e7J+J7Ru6HtgqTt9CLei1wtY2iPKGHflnv554irj8ux9GC4qabC6Np9MX
	jgDJs=
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b71e:b2f3 with SMTP id 98e67ed59e1d1-3b41c95967emr36994984a91.45.1796102123953;
        Mon, 30 Nov 2026 21:15:23 -0800 (PST)
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b71e:b2f3 with SMTP id 98e67ed59e1d1-3b41c95967emr36994954a91.45.1796102123523;
        Mon, 30 Nov 2026 21:15:23 -0800 (PST)
Received: from [10.92.180.119] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0a33fsm56597090a91.6.2026.11.30.21.15.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 21:15:22 -0800 (PST)
Message-ID: <6a053fc8-d646-418c-b885-23876b617921@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:45:18 +0530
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
Subject: Re: [PATCH v5 0/3] Add TPM support via Qualcomm TEE TPM TA
To: Jarkko Sakkinen <jarkko@kernel.org>
Cc: Jens Wiklander <jenswi@kernel.org>, linux-arm-msm@vger.kernel.org,
        op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org,
        linux-integrity@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>,
        Sumit Garg <sumit.garg@kernel.org>, Peter Huewe <peterhuewe@gmx.de>,
        Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
References: <20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com>
 <9823faad-5ead-4a20-aa30-d887b2b6cc63@oss.qualcomm.com>
 <aw2nAsAvYvMolv3X@kernel.org>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <aw2nAsAvYvMolv3X@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyMCBTYWx0ZWRfX3Z7HzjIejvLg
 yTXMKZCu0bgoK0+qiaJ1uVy606+xdl24SBspTgaXc5YWzfVpJrgeuzdwzfwSlPbQ6kSXBzMMTUN
 AJxe2nx1H3hRl8TdRrW46Vcg9zhISVlKf7tC0UK6WIp4EKpYlaf6Orc18M6CoF3PSLWg1BcjkHI
 +Yu9KpKpSjlDXh1s5Rfgd1Evbcx8n+Rk3i3aQEAnSEJkrJfQRwaHWnxIklXRttUtUJlo0iXMmOk
 Se7k1GRj5pHncSwGeYNUDQy7do0dNfgRnDXrwKufPXR0ZCGGCXip5z2AO/r5cNm/QG1kR3ujJjt
 BZrgbzS1z5c0XwYdHw+1pnzM/5er0DkgKZoRBhr5BYS6vRXcMqWkfYY0BmIB50QlqmwKTbfli5h
 iifYEc/x7QoeFvLZ/iQkN/s9l091yXO4a2iHXpNG1Uh5peX26PNZrxDmIzm0b+T85qNf5awlDZo
 d1txY40QW6efb5vOcIQ==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0e57ed cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cmcjJ67XBXA7Fmqbw2IA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyMCBTYWx0ZWRfX5WIVefKdF74+
 xz9REipsgDkLHndGodKsafBjKMBouGuTb1g9BumBnEdNUDK7uydkXTT5SsVC4GQcyWTnnuJRnc4
 lhK7h50f9On59dgPdQ8jY/MA+wC+/5I=
X-Proofpoint-GUID: Vt099aIS8db_I6iGtGLVtAc1qaQOWYFW
X-Proofpoint-ORIG-GUID: Vt099aIS8db_I6iGtGLVtAc1qaQOWYFW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010020

>> Hi Jens,
>> FYI, The dependent series[1] and this series both are now in ready to
>> pick state.
>>
>> [1]
>> https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/
>>
>> -- 
>> Regards
>> Kuldeep
>>
> 
> I thought that I ack these and they get pulled through tee tree? Not
> sure what is expected but this looks TEE patch dominated.

Hi Jarkko,
Yes, you R-b'ed series[1] and this is expected to be picked from TEE
tree due to the dependencies. Likewise you highlighted in older
thread[2] too.

Jens will be able to collect your R-b tags while picking the series as
b4 will auto populate it. If needed I can send next rev with tags added.

[1] https://lore.kernel.org/all/awBEwJf3CIjTvtid@kernel.org/
[2] https://lore.kernel.org/all/athuhfkfGPZp_YXT@kernel.org/

-- 
Regards
Kuldeep

