Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604986;
	b=3oi7bDvsBFqqrNqVWpukq2j3H8rtx98xyriJMnZFB6q438BbAN0dZ6FgElP00nNWGZBq
	 PCiwh220VMMY1oU/wKzKNSZphDJkhvlUucdNzeSXDs3dBGJDCE90c6cWOk73vVDuhll+m
	 Z+KGZFIO8ZFFvl5xsWsLbN7hFuqCjPBhlAdI6z4gupX08BuGKSqmrxKnUONma10KvZhwK
	 xjcDLoIV8ZhKODViAfKjYRuRPoK8oGKHkrXokX9VAR/7ySbIWb7SBsZRGEJ96lrLJlojz
	 TUnducwYn5VDINmJCZSbto9vnu/NzWPW6v6sGD22QGh7wJ7DrsnsXj/JYZi9ZHEdYnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604986;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3cy1SXld8CZVgSFeXGZjQxzAd4WB9QQYUXcKen5CSls=;
	b=LoRTsUcn0Su+AzwYTDg/wMXoGN8/QfAz57N9l2Si8mvB05SopMA8SXhUwNWOnA6oVJz4
	 oXkYDk1n7qNvMZhzG1GiZhjrf/FC0FkZVAe7pcXmLVpB2OXSq0cgOYoU+IO6Wm3Ykd1TE
	 amqJKMHeNKMvQnz+Jh7IZGGKIrcEkYB6FAUinc9I/lxDndIZvOloQQXtYgQIwIxLG4jIC
	 8gmSc+d3HTfRrYAlLAbfUelHMB9hRhY5TSWseMia8IZgW6KE4ne2ehhnBtLpc2bA8YonF
	 6BHkBAUAU34KEK2ZPa+MpHdUt6BZzdQ6lp1Nzm2k7cJAHsdMD1FP+zN8W/E1Vy7Vvkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="i1VqwC/d";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MM9snaIn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24088606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24088606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i1VqwC/d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MM9snaIn
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEbnoa4129507
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:43:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3cy1SXld8CZVgSFeXGZjQxzAd4WB9QQYUXcKen5CSls=; b=i1VqwC/d355Gylze
	C3DYzROeuX5EI1erENMykpH7DPOD7U7jhtEKgY6+AsFKuFamyLhNWYjRuEqDJfbA
	KGIQ2NqBjgofaVIjgKb6SPW5RgUXV97EEF4f1cs85870A5UuiiQ5oXcnUW8iXL8D
	yJPSNPGzPpFKzG9hJ/Hm6S6MgU8ZPZulCJG7VDYv5uwPlbea4RqfyKG24p/OjSKA
	zYuo+/Rs/vN1rRArChHfJykSB4pVjLawlxKHW3Wu8FnbNoJb9o80q9EyzYwCSEoI
	w9H5LnCGZ+RPZl45K2tpqITzUefGg92K6D8+i9y2sDJfgidkZwd7Fwz6McDGZgZV
	bHpKYA==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea9ww9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:43:05 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9833e1390beso48587241.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797604983; x=1798209783; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3cy1SXld8CZVgSFeXGZjQxzAd4WB9QQYUXcKen5CSls=;
        b=MM9snaIn00uzIVusCG3TVTXL84+waTa8APm65900/y+WOu5tCo1GHChUss2e6uTAMy
         zphhecD6f/29feBGGeFJEbAxHMviAImB/Hz0VbxPkZXQb1uRkYo3GVELInVQaWXuYj/F
         6taRZW6IeLWubb1xzpWG16wPcEcMG4u7ovTILjCMHFtSuAhCaGtD3b7T98I7+iAn2niA
         agLCQIjLsJVIKbPBH5hrJ/CnNTlpDqiaom38iOe3/ZQ2YEt8aMHXtYMs7BLHE0evoIpw
         G3R8LYELqNhfWyRUPgzVo+ke2S6ypDS/oMBvx68XF+GGvM3vivwuAtV2+PRiesqeXGPR
         SNvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604983; x=1798209783;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3cy1SXld8CZVgSFeXGZjQxzAd4WB9QQYUXcKen5CSls=;
        b=2fERi4sCWH/PrtycFQSExzmsuYJ8ep93T4xAqK5XdBRt4A7TXjVXbxJA+FmhQKn9pU
         +pSBm1SZofDUTwcc2uDmSx+G4wXafd4+d+ulxHM30NvfJKT7eGneFHbh4yWI4QVrCAMc
         cpwXlP/zNDB5kRz8hMeVWGYHe+eLkCMM0xV/2MfcK4dwq8RI+O9eJMmNTSHn555UeU+U
         V5IuGiiKKxWiWNe286PbxZ7vyBedEPMw4gWbiVyiCsQmRMK5F5aHUXJ14QPrTNlEu5f4
         XIhV12vlxtHxJMiOFJzLFnHAce5tIkVW5xFW55iQB55KXJ/tSggtjj+EZWrni6ERMZ+R
         YEdg==
X-Forwarded-Encrypted: i=1; AL+hErFNykcpI5CH0Pq+yvjf+jMfmKNMZLlRdmQnQLFw6XAi5d1hz6gdElm+fZ+R8Zf8pUIjPvR8zVOo9TvLOlo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGP7sxC4KZVS1886E5+C8E+DfxM6zOTGCQYgvf1m2AYn/gAlH/t
	ZD+CCXXZyeMq9OW9Oml1s9p5xaexULfLAFtyi92lqD+YUx2uOfL20J/QqYfdRlg9H1zQpVmOSis
	1JH4Wdu2EU3KCM7bCi2Mz0fIVdNu8UO+ZQ5vvHhboBx01Wk3W4OOe0D+z9HvzGHTmKNY=
X-Gm-Gg: AZFdTZc7Lu/whYiMNhdVPYXBYFAdVkhYrhlL7YxjHDEgtDvU0p23495QaGwa1Ma+FGR
	51fV69uveLkwcscrHY9SR4EVjh8/+CCWpnxkhLgLmSf9TL9mUOy/f8wnyPi0xH/UjEUW9XWJQ2F
	okdtibrhUzZshJLDTWfS+Ldoe0BngKczDoiRUGh3mI5WRqv1cvQp4MXnH9eYPTs1RnRPkQbG625
	wpw4RzwJ63eQlLBB1QSMSlFsUDYR3YJv2sw/uMmlHfF/1175lcweM2TLdt24uT9D/1tG6IFb9Rs
	ea7a7BiQW92975VOPGyFHfD3t4i4JJzdnxvY/1LxC7mUFyAhGWOaxOwz3fwLtKAqLQneqHN1Wn7
	1ZX6j7zC/X47qalgBpwa56yfT9Ighfsvs4kv3PZG+UU6nVtwO/niymBJx52Pi05vS8yswm/ZVph
	QhZ6Z1TQ==
X-Received: by 2002:a05:6123:420f:10b0:5f1:b04d:dfbc with SMTP id 71dfb90a1353d-5f1bfaa977emr2970794e0c.1.1797604983187;
        Fri, 18 Dec 2026 06:43:03 -0800 (PST)
X-Received: by 2002:a05:6123:420f:10b0:5f1:b04d:dfbc with SMTP id 71dfb90a1353d-5f1bfaa977emr2970774e0c.1.1797604982671;
        Fri, 18 Dec 2026 06:43:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed40aesm263042266b.65.2026.12.18.06.42.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:43:01 -0800 (PST)
Message-ID: <8599090e-8c92-45ae-80ea-5ddaf90111e4@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:42:57 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: glymur: Fix missing SMMU stream IDs for
 ADSP
To: Iranna Mundaganur <iranna.mundaganur@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Sairamreddy Bojja <sairamreddy.bojja@oss.qualcomm.com>
References: <20260811-adsp-smmu-fix-v1-1-a596d284c455@oss.qualcomm.com>
 <40c85916-6694-4976-95be-6ce2a2f19732@oss.qualcomm.com>
 <6ae07fc4-fa79-4c05-9958-67154e850563@oss.qualcomm.com>
 <apWp5vxhRYozKQ7Q@baldur>
 <7a73d847-ee43-4a8f-9149-2471230e3969@oss.qualcomm.com>
 <a8de09fc-1703-42f6-8a45-20a31ac7d470@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <a8de09fc-1703-42f6-8a45-20a31ac7d470@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1OCBTYWx0ZWRfX+Elj+LCx7br/
 HQz/cvD+DBsLTkm3KZahpy4IQVHCAfdiTaWw9FbX9jV5rWjUUd5qbOJ2pj5hVyfRbvKuUeY3sOn
 XxLToJZsXpIkbv2YePixKlSCunn56nO4cqwVv+qa5ke2uQ+Pg+0CNKGLMNQ9PU9zV9sjXd6Hs2r
 fZSnq1eCIU/+YK4JLlcFNw9HfJGFRQoTLF1y/lF2GwQBr/X5Uq4/rMvjbViG+4Yv3XzjZh8fU0R
 fWxG1cDGz0JBPbRzeZtjWiTkJUI/74Z9gmrOpkuAiscXeIUOEd7eEhWJ7zxwr5RdAXou6yjX5Wn
 34JyJHtDHXhAZq9GNLocfuM4opMphmeYkpPgv3JVc9qvR9UQLYJ0xlLhu3+P1r45SSKYURN6HR5
 9zTECdlWP2k0A8yYOIWefrNZx5DSOhs92nfZu8Gcm2M1bB4GmhaHcrHpJL12ffTMj4VArvghf/1
 ZTK8tsCw5OXDaubNUSg==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b254679 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=MAioL6xkPJsH6kv9ze8A:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: pWwGffunswJUaplo1zpk2jWeUfbAkbRt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1OCBTYWx0ZWRfX0xq/P5uYzcZt
 GCv0YS+tLGeh6bL+6HhmnGBYoKBBrSQNvc171RtnGV8P6SfbSRDIsFcbLRLOFBBvlVGAQvOVexb
 0GCxw/2Km1ZRR94cdeE7UoLm8+Ax31s=
X-Proofpoint-GUID: pWwGffunswJUaplo1zpk2jWeUfbAkbRt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180058

On 12/14/26 10:58 AM, Iranna Mundaganur wrote:
> 
> 
> On 03-09-2026 09:47, Iranna Mundaganur wrote:
>>
>> On 31-08-2026 21:55, Bjorn Andersson wrote:
>>> On Fri, Aug 21, 2026 at 12:54:03PM +0530, Iranna Mundaganur wrote:
>>>> On 19-08-2026 17:16, Konrad Dybcio wrote:
>>>>> On 8/11/26 6:44 PM, Iranna Mundaganur wrote:
>>>>>> From: Sairamreddy Bojja <sairamreddy.bojja@oss.qualcomm.com>
>>>>>>
>>>>>> Add the missing SIDs for the LPASS eNPU masters to the ADSP
>>>>>> iommus list. These masters are exercised during audio record
>>>>>> use cases where Environmental Acoustic Intelligence (EAI)
>>>>>> models run on the eNPUs.
>>>>> Could you share a bit more details on how we can reproduce t his?
>>>> This use case is not enabled upstream yet, we validate it downstream with the
>>>> AudioReach application where EAI models run on eNPU0/eNPU1 and need memory
>>>> access from those masters.
>>>>
>>> Even more reason to provide a proper commit message, clearly describing
>>> the actual problem.
>>
>> We are discussing this with the team and will get this fixed in the next re-spin.
>> Thanks for the review, Bjorn/Konard
>>
>> Thanks,
>> Iranna
> 
> Drop this patch, as the required feature is not enabled in upstream.

I think everyone would prefer an outcome where we get to the bottom
of the issue and make sure this feature is enabled instead..
especially since audio processing sounds quite desirable for an end
user

Konrad
