Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793266;
	b=250MwjaCo+Gpw1YqjvfSeGcRk60nIWbbjGTAdX7J6XqSQeTB4/feRtLAJ8yTxgJTYUCU
	 zupJ4F1VaSrkZu62edRZ2Sf1L3NVY8+xqO2pFPJvieiBGy/NAcDz4REzjbx0b/UoKVib0
	 hl1jYBqesd87joJJp9GwEBlCzRDxh8UHw2v4WxwNU3dcNxYjUUNr99mZhPD7k0Xh02T2Q
	 +ekS+lKg5IR3CHLE0EXOMiAXqnZ/Zlz1gqbWXMGjD7KOg08jeRnYwTNSLCEFCPV7esJFV
	 IqT5jne+6RgZYlgVqbNJx1xvqpjic7AxWLMGcRZsix0xRN/oFuh336vNJTrFRd9RrNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793266;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9OfVuFIphZb2CODJO4ur4Tz1ZCWR5WrhPlk/ibbdaD8=;
	b=yS/QqUY5BI8VprtGb0V+YC2MyT8M98s2XPzuj0uG4q589gJGhNz0LbATpf5WT2867WG+
	 /fTR5UbHixCSBCDfhprOV8oKUdGEfEEzAEyFiEYHpxAwU52jEjp5M2D5balMipkt2S2Cf
	 t8iI28HJ0WQHUPirmbkLdsCXKYZQMcc6M6/4tgnP5qmFStSKPIsHVvYyi+5YhxxWLFpyT
	 1wk83wzD08M/IDKG3AYCnw3d753t0EX682WjBbfFf4Uj3tFTVlGz7NKD2Ipd3gPFqXFJv
	 UAOpCBjd59pTjYmFSY4BSX44EhTSORCTlHlgMMHH2GuC0cqohav9UwURGXEXbhQqmFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SjfR+EKR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XqTaXhk7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F4B5606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 05:14:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F4B5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SjfR+EKR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XqTaXhk7
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94JU8P3324646
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 05:14:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9OfVuFIphZb2CODJO4ur4Tz1ZCWR5WrhPlk/ibbdaD8=; b=SjfR+EKR2y/hgCsh
	rARa/rlpBxDJjW1AGe0lcKmLJ4JoXsRcVarS/1xmiCPqKk9cWG6sibYssDEylO/U
	MPgW8bWQSFtfWYu6pJWh8LJDmeSJ+IFihAAJmg/Rfa6RDmyY1h9//H0P0N3qlV1A
	7Nb/xvAR7LhuM8ZBcqq/hDENJF94sOyXWUmVqZBFGz1ft+H6wi4rbXbRTl/bJdOf
	p89rfDSq37IP9FMYsnGOK5O6UbKOG6WDUKLW5cRMsOjv23NwiuGw3UIxxEVumU3U
	daq5EWe8v8Fak2TtULHpg12A6Z9WfbZv7GXL9Q5sRh9GkTV22PdwZlz5+xGATmmH
	ZqieGw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerfh1s07-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:14:25 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3875029077eso2130338eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 21:14:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796793264; x=1797398064; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9OfVuFIphZb2CODJO4ur4Tz1ZCWR5WrhPlk/ibbdaD8=;
        b=XqTaXhk7ASyc90+6EPRdSFsCZ6TbsnLA6NSODbJK/nx6FGcKR0Sr6LBePxqU7q9r39
         B/NAXx90MsfkymZOSQ+xLRvjDzskE7xVB2/Dp8xpU11RYzuSZs5WMlkOqU3RkZ9ZzcuV
         4rfkgIbIvYfbvYumocuJ36yJ46Us3c3g76gEXvghyyRX0B+R0C8mQU0jHofgepqLbWLM
         FIxvivYdB07IdX+UWPMl019Q7NVIPBVTVCDlhEamG/aXAnKQtXlr6qiauDMN9+48N9sg
         sZBxqVY1dYKGKbVOyma1dG88sQkCaPoEHNX2Ub7OvRaoqM4sG1OrZqAFgbeqsgJo5lOY
         H61Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796793264; x=1797398064;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9OfVuFIphZb2CODJO4ur4Tz1ZCWR5WrhPlk/ibbdaD8=;
        b=Eabg/5PCHn/rtkaw78tXDDX5r3kCg/iPSySQK7nguUyPqGztqdDSYKHXFuI0hVqxdL
         LZq35n4CrGSC4VazivAZ7pMrQvXYixQSjPsMFDfiDiJmmvgKn9vVky4FPAl/t8YaWylT
         KPwyR6dinY3ln+Cg/BAwqsuV15sFQg6Kv+ZSU5u7tq7t64V0xz1vVFda6A+FREhgjMfu
         7MQkyAiewbBrT1KfOwEW8dTnbHSwLKZlHEeJYEyz9AupIHnWCwfCqIcVYaKm6PJFGd1r
         vwFk5//Z8gSvU3QHQrsKnXOSMEMQdOCHM/RoiII2Kw9TL+yspdVT62UeMbmt1eVBeMVm
         6DcQ==
X-Forwarded-Encrypted: i=1; AL+hErEbQkmni13YDiviclX4cuxI040bwID4T+Ea+iAGOWt31Q14bxhhihv2MI5/9wiLVsFFQiNUnCVLj9b3Z6E=@vger.kernel.org
X-Gm-Message-State: APuU4Z8po8rPmKu9MvE5Auh4HrWolrjCUg+awnYqOJNTyKNFhANUoJf8
	AdInKLrHLdBg1WyE95jXFjh8Va1YQaRl/5lopRYq22/banZn7aQQpMmmMvWdTf1m6S8L4VZZo1f
	bJgd0eszqY6D/Q+HUS1xUyxDtqSD7hg8EC6BqIBgHC3Enhx67MDJ7214E+b448e1eudQ=
X-Gm-Gg: AZFdTZf1evJ+Ms9vaW+ohBIttAT26h6WNSUH2veccyVcBM4J4rYKyp3zbz1skTsHcXb
	H0pyl5RbX3zh67O2xwuK+aJaLsWMSclZw/MQ1ElkcQ0BARQFmRStZo9Mct4b7WA+dMd7IXSGprr
	H+CPAkSiqko7Mee8xOm36LgCN3p2+j/sj2PTNW3gM7VgNQhbl1N6Z5w7bRjUUqto7A6qdV5edVz
	3dVC5nyi/UI2sxCa53/+pkWf/jh5W23sUgyRbBbA1cActHtLMdUFfdgDhfqbgr0uh69tapsiA9U
	RBaHqidEg92EpOrit5wt63eXiE3J9ghm1UQlUQoqbFvlrM5a8uNfTED/y3WEI6C2zQaD7sGcIWP
	9Q7OOUETXI+JuLrUKoRU2V1i5DwNexA//g+U39rvhmMTVL9Kp+icOFyK93cHzUB2IpuBzj+CGYy
	CVhw==
X-Received: by 2002:a05:7300:8249:b0:37a:cafa:6d78 with SMTP id 5a478bee46e88-389bc393359mr1860644eec.33.1796793263923;
        Tue, 08 Dec 2026 21:14:23 -0800 (PST)
X-Received: by 2002:a05:7300:8249:b0:37a:cafa:6d78 with SMTP id 5a478bee46e88-389bc393359mr1860608eec.33.1796793263261;
        Tue, 08 Dec 2026 21:14:23 -0800 (PST)
Received: from [10.217.198.242] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef23cdbsm3620246eec.4.2026.12.08.21.14.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 21:14:22 -0800 (PST)
Message-ID: <b748d9cc-1f5b-44e6-9653-40e9a9796469@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:44:19 +0530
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
Subject: Re: [PATCH v2] soc: qcom: rpmh-rsc: Write the sleep and wake sets
 again after hibernation
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208-soc-qcom-rpmh-rsc-restore-hibernation-v2-1-c615ddde94c2@oss.qualcomm.com>
Content-Language: en-US
From: Maulik Shah <maulik.shah@oss.qualcomm.com>
In-Reply-To: <20261208-soc-qcom-rpmh-rsc-restore-hibernation-v2-1-c615ddde94c2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxNyBTYWx0ZWRfX9qKiJE/JlrzW
 bu+FkGGjMG544pk9RAQLIliwxoLb0519uF+yNfflJoSnhxHzzVnk7BstumYk5eUDBJXiKkKPqPv
 FL6ZS5myX71iSv8wjujsJLOd5NX3o8mU/kRGSb65gCgwJdw0swllJzR8OscsJF7cCEuutHjREMD
 us7Jb2BCuNAEgAr6Wetsw4gsANl3EnoKy3nCan7AWPNjfDbb6V4hTqwe/XWRpSRRVGHsG4W3IaN
 l/H0bCItvn1b2CB7CdXDP2t/LRq0o/VkNKPXuzyounRm5c5c66GIQ1KMaUzOwaPmVvdomcMO1T7
 WO+KATHkHZqmBpkroEwBbbhJegPXOjnzvQsBDCVsms85/pInNVF01u9P1WFiZU58x4S0LL/Ohzl
 9uMsnqDctPjHGJP0OPtnp6Kv9CuxooF9kbPx/msNbBpZyR3Edq+uiu+xXv5AK+UMdhcjB01dLaj
 aiU5Ti85jAlTWZRdf/w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxNyBTYWx0ZWRfX0jzTfABRfU/E
 nNmpouMQx5dKDEV9BteLFQWGm5Vo3wpIBJ4rv9Xi9cT4k2xOtMS3pFDB3W/Rjby1A62r348RZs8
 mFtN+ZXb+vkywQgPSu36v+kUliNsZn4=
X-Proofpoint-GUID: pZea2CeLxPdltQs5PDFP3dkDtxZ7_0iy
X-Proofpoint-ORIG-GUID: pZea2CeLxPdltQs5PDFP3dkDtxZ7_0iy
X-Authority-Analysis: v=2.4 cv=Wv++otfv c=1 sm=1 tr=0 ts=6b18e3b1 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=9W20NOGtvPnDf_pXYe8A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090017



On 08-12-2026 15:33, Abel Vesa wrote:
> The sleep and wake TCSes are written by rpmh_flush() right before the
> last CPU of the RSC power domain goes down, but only when the cached
> votes changed since the last flush. A hibernation image is restored by
> another kernel, which used the TCSes for its own votes. The cache of the
> restored kernel still says the TCSes hold its votes, so it never writes
> them again and every power collapse after the restore applies the sleep
> and wake votes of the kernel that loaded the image, until one of the
> cached votes happens to change.
>
> Mark the cache dirty from a syscore resume callback, so that the next
> power collapse writes the sleep and wake sets of the restored kernel.
> Syscore resume runs before the secondary CPUs and cpuidle are brought
> back up, so no power collapse can happen in between. A device PM
> callback would be too late, as cpuidle is already running by the time
> dpm_resume_start() is called. The callback also runs when resuming from
> suspend or thawing after the image was taken, where it only costs an
> extra flush.
>
> Active votes cast by the loader kernel for resources the restored
> kernel never votes on stay in place, as the restored kernel does not
> know about them. This only fixes the sleep and wake sets.
>
> Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

Minor: all changes could have been kept under  #ifdef CONFIG_HIBERNATION,
otherwise its few more instructions to execute when hibernation is disabled
but syscore still ends up registering / executing for deep suspend/resume.

Looks good to me.

Reviewed-by: Maulik Shah <maulik.shah@oss.qualcomm.com>

Thanks,
Maulik
