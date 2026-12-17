Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506540;
	b=SrJpqIQasI984OGwhcCutoFLATtN4UQDRfUtkAJJXMg32dKwYN/XgXb5LWtA6KlmNmUP
	 yyknN+T0Z/hLp79qwLXT6vnzPuIgP1MkEznQiMbdKMbMlGy25zP9Z/IhCGvB20MpobWxD
	 dkmvlx4UsIVVCoVgRd60XSlHLveuEGG9Nb/ZAtBt00KpYjRONBEwaFtJrS8klRo+8C1Qf
	 OFuRhk5JTdyvb2GgUmQClrGhemNoGpHq2s+2ZHbpLMxWfkZoRJM22E5mLk7ou2DFAbOvX
	 KLbhdlIEZGWtDZ4ZjXweQ7bAEOJppRNwTV5psaRoX1s+HKgOyRfibRTU0k/+i/KZrfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506540;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Ruc5FMbNT4t01bNGWVIXSBWlVbzxNBgiIVnKFCqWXdQ=;
	b=scRS6BbWw5xnnhjLnf5gBnXj8HnZHWyiNAcgan4qfQkz60g6GeyzHT9K3kUkWajqgvOt
	 4l19sZioS4KDw9YP39tseWM/qNpArHtCNWgzPBnwfjacIILDV7/5moWedcowT/kXOa4tK
	 TnOSqRMMdeVczw81RxsPxHn1NbWDUyg4eqai9sT/IzKLta7Dd35cfSY9xFU8SsrLBCovo
	 HMmq2Hdy/oLJDIj9FHyDmkqdSfK1KCM4oMET1lI6SpattBIcRZyez+t5pPNg+XF5ol2HZ
	 YtINWq5YS15YV6VZ6tTBjLoyCGUxoGt4XPzIGcGFM06fqq2az+bnTPqj8Nw+qpqvlXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="BiXF//Yg";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EduXaqB2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E309606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E309606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BiXF//Yg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EduXaqB2
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBAmvR1285505
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:22:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ruc5FMbNT4t01bNGWVIXSBWlVbzxNBgiIVnKFCqWXdQ=; b=BiXF//YgCtQ21XBv
	hUPaf9NeftAodTmfzuE1xJflEWPZZi2MVOcgcyAMc4wBPVF7+HwLA0/rfy4w0erW
	NoSfNbJSK5XKQfNiCxhW3E+I3e/DMUfV5aBqNHJ86bn6MJR+kP44Ls0CA+/Ng0LJ
	Lp3qGpGT1bBQ44sZw/wwRjqBplVkj5LKl7cJhHOlO1yOVe8hEwCxmY++OvaBP78Y
	3CK1BwC3pQ7gQyDnw2xDEPJKPBr8fuTFv0VTk6MkYugFQf9qL1T5Db7P+ColYpm4
	NTAHpsWiocfZkGtt+GwCtzxvxCBnhQOmuxDOaXvYbLwhF08j7qR2e5gRjm61lR3F
	BzGHpA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvegfat-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:22:19 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso646682a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797506538; x=1798111338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ruc5FMbNT4t01bNGWVIXSBWlVbzxNBgiIVnKFCqWXdQ=;
        b=EduXaqB2Y2CzHNiS4hYFVx7Nz/82k7VAjJFGi5UlLtj5SRtZSbv5FXHfY/ZM53oGro
         4nOeOeXjKsg5jq+ZkR1aEI3Da9kZA65BYnw3vCx/RJh6Qf5UO8YhmakLhAMDAN7h1DNV
         89iBxW52GO1qUHEk1wplf4Nmz1lO6jMO+SDdg1kdxwZqGFUla1ZLYnnd45RcZ0/lTN+5
         J4JOxzvaAswgKn/uP2TgVWv8qFsVE2fH0wmfbN8L6fddO9qbF44HXUr/Z5foH/VyM4X8
         haFPhyBCruZZg8JLtTq3mCIRHMudtJVb1S4P4XgPd480Ny6GeC7qTeXvk/Sx+/qmyyb8
         KaXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506538; x=1798111338;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ruc5FMbNT4t01bNGWVIXSBWlVbzxNBgiIVnKFCqWXdQ=;
        b=QRX1Q6Tnf6/ncJplVdi0qcXcqYjwR7uD2E82/rwJnAstKwOlFMzMY6MA6dwl2Yyr5t
         Vx0pJeRQsQKSNCFnX9JbXN8Y+CK8oVwB5brFA+LTCt39jN0us+cOyNp14u4ZkgXQjgeM
         VBK/ZMTUcI9jf+8R4ML57n4QcL94vtMNtLpbz7Cm+H/BxBLsGIsU2wM6sd9durYnGEBp
         d+l4gXO6z97akHDyOZbFZ2Jk1IrkubMGFPFlOkDQHeCIRJ4oTw81fYlnH96MuKSrbzx9
         9xYEFdUrCXKaJfwZALsmYwiiG8cbyVhHtvNZyV0qWHPIbIgB255dPaZl1ulRiC+gcEd/
         MXvA==
X-Forwarded-Encrypted: i=1; AL+hErEfhAhsLv2DFRpOlyky3nsBno7I10NYJkXrmT0iHWcrg+4iu9yJDqpXbv3hDyCtMaMgayZwKp24gqSqnQs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAlQ6R7SKp+f1eN9xxt0iHp12ENj4Fsq9SupmLDCPqw7qOCNlv
	b8uTQLeEurDW5uzy9rB0/wyOETUE3mPZCmmZjq+KR0g1K79zOzvdkNvzgxeBphMCq7qYyM2QKQD
	vZR2x3QAAn4IS8IQc09eA41EQA6tG+Ouds+RPKTkPCgI/FFeeJ0GXhUpkprBfoc4egp0=
X-Gm-Gg: AZFdTZc6uhK90SI7ZSituDPgEk1bdMm1BORByC26njz0srkxLoSTdF4MXW37fjLpifb
	UmoYi0AyY0+//uvMj0r1VpcS8RwN98WdwAKs3OEfl+9mfgSaLKuWpmo1f1IFZ/XNtzmEV4e62HS
	ZEaxvE4W03vApBE2T7TZSrmjbqnWa8NQIcxPQfoAKEi2S24q449DnT/qUX2W/CRk+72WAqQ26CW
	Cq6szbUKpHlUpHKBkpl59qE/sT5ht9n8xMVa5yM6LBtSfmjT2wDoIXObNomIUIbHNC9JZscPr82
	0wiGZiHW54l0epvc0iOV7J8RuFiA49GLxDRi8OV0c5kWn8QXw9XKd5F19UmAz0ysj/w1gF2Y1I1
	7GSHbs/Bf0zNIdJTX59PndgikGi0k4MEy0qSJGUlUy3V1xao7LVhbYNifRbQ6dBRkKATtxDB46v
	KCoXXKVqCZClq5
X-Received: by 2002:a17:90b:50:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b97013ddc8mr1353955a91.18.1797506538409;
        Thu, 17 Dec 2026 03:22:18 -0800 (PST)
X-Received: by 2002:a17:90b:50:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b97013ddc8mr1353938a91.18.1797506537893;
        Thu, 17 Dec 2026 03:22:17 -0800 (PST)
Received: from [172.16.156.216] ([106.192.238.143])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm16082959a91.5.2026.12.17.03.22.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:22:17 -0800 (PST)
Message-ID: <0bd3f995-6a9b-46fe-80d8-805ec6fbbc28@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 16:52:11 +0530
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
Subject: Re: [PATCH v5 0/4] Add Glymur OOBMSS support
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
References: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
 <3fc2b7c0-0e5e-4c99-b592-9dbf91028c94@oss.qualcomm.com>
Content-Language: en-US
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
In-Reply-To: <3fc2b7c0-0e5e-4c99-b592-9dbf91028c94@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfX2Vxf4q9SE7/l
 Xn1aCROKpFNj4h3B9ylwbdeOK66fOZ2owICsbURA7DDsMn8N8DFoo+5BSk4ysAVHGzcSXbAedjn
 LZXijrJ1FU+ubyHbVqew0dUomTIVUOM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NSBTYWx0ZWRfXys6XMoN6F4O7
 6v2jD1XR9NIDmHmSpxITr6hRuN5XXx8YCg4AIyhdi1IjiBUfAC5V0n51b7k/VVcXNg9P+broJex
 zMYkmFdlKQhA4P+vdRKdGrC6lJgZS3O5ddURb5H/uJftoMeSUUNAhVMledz/91a4gLNk+XcsxAU
 CnFsV1bcXHtKPnx6Slo2vdNJdzir6dr1DPqXOrC2zeSVAdUhI+rBRqtfZisYx2dNxf5Ya4PF+AV
 Ek/9wc4tHamCrFoWKiVhI27sLa1Hrqn8A92L7h/I/hFDsxlVNWpw6y+o1nkeQrG0YJlpUWMx1Yp
 h9Jk56P+ozT4utHReVQoj9mN1aQtRvxNZljcIcNuh/udgtIw5qaSK4MOpZ72FXOzSBt/ZY8VnhH
 mdX2HqAcjYq8nVFDRpn1+zvdqL3dy31sxYxMnY31oNrBgCVk7E9MEDHSOzREaGe5vkOQbnG2M46
 IwtJbvVXf3uM7mvlIGQ==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23c5eb cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=34DJf/1Gc890QmEutP7dog==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QH5xXLB-KVDpLDTo57cA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: UKGpc5pFg84NN1xZzV-AVrtZciaJUx3l
X-Proofpoint-ORIG-GUID: UKGpc5pFg84NN1xZzV-AVrtZciaJUx3l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170045



On 12/16/2026 8:55 PM, Konrad Dybcio wrote:
> On 12/14/26 2:10 PM, Anvesh Jain P wrote:
>> Out-of-Band Management Subsystem (OOBMSS) is managed by a common remote
>> processor and consists of two Zephyr subsystems:
>>
>> +----------------------------------------------------------+
>> |                         OOBMSS                           |
>> |                                                          |
>> |  +------------------------+  +------------------------+  |
>> |  | OOB-TEE                |  | OOB-Non-Secure         |  |
>> |  | Primary processor      |  | Auxiliary processor    |  |
>> |  | Primary image and DTB  |  | Secondary image and DTB|  |
>> |  +------------------------+  +------------------------+  |
>> +----------------------------------------------------------+
>>
>> The primary processor is the Out-of-Band Trusted Execution Environment
>> (OOB-TEE) processor. The OOB-Non-Secure processor is an auxiliary processor
>> that depends on the primary processor and cannot function independently.
> 
> I was thinking, can we reuse Shawn's work here and just plumb
> the driver data in?
> 
> https://lore.kernel.org/linux-arm-msm/20261201070137.360878-1-shengchao.guo@oss.qualcomm.com/
> 
> Konrad

Thanks, Konrad. Shawn’s series coordinates separate remoteproc
instances. OOB-TEE and OOB-NS share one remoteproc control path and SMEM
interface, so splitting them would need extra handling for those shared
resources. I think keeping them under one remoteproc with separate PAS
IDs is a better fit.

-- 
Best Regards,
Anvesh

