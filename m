Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543788;
	b=4xMvBm/nw77ZtwPWP1uk+9AOXYYn2suM+bK9dtib+mGWe60hckf5RWbIu+R7MVuQm0ms
	 A4i8h99R0mdDEhPv+7YJcOruy0SHYmISA8B4JIFzUbkXp4w/KNjq1FNtxXKi4hePVZWcN
	 ze9oIxqA5ytIBoAvrMWIUel04B8il2Aym/UtZDWqEK72GnaAZkIMNYItbn8MlCtf+pxn/
	 RjClWBg9L99ly6C6eCtvPwdDygakM7OsQHbgTaSoJbkXfrCQfiWf/nn1bixuyGsAg5N5s
	 WiL+juPEUoZK6XQMxqz+BNNuNd63bwaNjwAaskE4Q12QyZ0Tdyisd0fAdZYflvBrnKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543788;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GftTYxFGrIozA5Q6vY6RgBopDzfI1wTcC/5t4RJnXHw=;
	b=fnfI4ctP+mwKoj+kEZJDnof5EpdWOcT6vBl4EvXyFgforXSGszw4as/02wpVle+XPFju
	 cLsoMArLRv3fYksd8cDWl7t1ToKAAjnh9jAvA3Y835P87e8CaOo1q5A3HyWxmQwcYGgGY
	 +4zds5Eqx8NtUDqgcyR5kUhKIGOgFrvrM2HtmtVZqLEJjqOBhavk7cglysmAXPLn1HI69
	 ngG8EtHNZ7DhpsINW81ZLSNNS7FQAjt78nyXlgulMbpq3zxKZNaI/2NYIThXDKyfSh2SO
	 fksQDTSkqlU8dEW/aLYKLHYBVayl3EFwZ4hrtsCTkvBUlp1DJ1mDIhgZXscq469RUGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iy+LJxIR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VlLNiiue;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A1B606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82A1B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iy+LJxIR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VlLNiiue
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJmNDR3084754
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:43:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GftTYxFGrIozA5Q6vY6RgBopDzfI1wTcC/5t4RJnXHw=; b=iy+LJxIRY4zkqj58
	AkT1Eiq4QfZMhRcCRosVSKHGIqDtpoqMwT281ekJYk1N7fykPpqnsxh/Rg0JFBwu
	6oOyTyoJWRW3QgSGrV91CHUnwvWfiXUKFTG7qncqd5vggAL24nmu1uwZN8xmnnis
	CxMt1SEq/gwSKQEToqyzJA0QxC7ZFg0Gdb7FJtLU1fqr0w+stMFMKu9H4VtBHga9
	TfP+cvCQz+Pc54GFJlJPsR1h3OjLnPIjPxDWRfG04qU4Ga1aiEBUY1HCv1TVJMSW
	AHBcfI+Wv55bvalM1Dogk468+S3Tv9/DdoAQaeKdU6GrmFCu8k6ce7y/lbYRedkt
	gKAC0A==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7h8jm7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:43:06 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b4f7d6b98eso20277847b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797543786; x=1798148586; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GftTYxFGrIozA5Q6vY6RgBopDzfI1wTcC/5t4RJnXHw=;
        b=VlLNiiue8Bkk87O0qOCul9PL57pyaeCMlr4kJEuMybp24v1V0MhcQJ2mmqk+7dfXE+
         NlN3k8droJEMUH6v+mTIFe8d8/pb539cOZ9/x4sKOKl5hMo6nN5TT0nZUSTbTA7EEQ5H
         h7+ji4rpwCssd/+iWnY1O3ZtpypgqE6xd6xOs8tQiIBf/fDnc/22NdivIDr8nMJ5t+ma
         INdbV3BiFD535iTsyXFNBsvTPaw6cQ0KX8fG9hMDmxrpLgp+xLxhROJfSDmsPduV6ZWY
         Cpvfuv7r2BuSyKRH7miDsJCBr4Ase2Ia+dXhvxO57fwFo3mE02cqfge6ikZOTO/j4RRO
         Nf7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543786; x=1798148586;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GftTYxFGrIozA5Q6vY6RgBopDzfI1wTcC/5t4RJnXHw=;
        b=KCpXPtaYsGBtseIZV5BY9A6Ubr0xC9uLBBMXONlRBLOJQId6zkD6neM8t/0o+FkUC7
         GM6TUrZSWUcrmwPhTlv4v1dFn0AyCjVLr9PAnesdwohPaq+GP7skFwro+3KLHt8DiRoe
         XQqg7Xv05dwyM3JqHFcmPlMB+Cap6q2BbN2heJ3XJI47X7eU0+lIkZgfMdT5ij+OHvlT
         7r6CRoJAHdIhY53Pn4YT6ZUUNFQ6M6GfJTtsD2dBJghpkfA+mm8+bmjcRdcL/pKPjeQY
         2dSqQvTtOqG2olbTD3tu8vUbpiwQGrmhM+fCXz18qxPGhy0mxV5DLsevlpS8MA6EUpsd
         DEFQ==
X-Forwarded-Encrypted: i=1; AL+hErHsPzYA2RWXHsFSiR8X+5WNpzZxbQ1nDrQhrnVN7omjOwQst/qKobxmzrOqCpvJ4GZM20jixya5yLZSOz0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnNVc2ZX2oMgvlrhWHXGaaMFvR3y0tGF7bK/jLRFUFU++VQrC7
	C2oU5SRP2pbm+AANhjWEFXJdNYUEg0pVPDx6a9nRq8T60znr+i7GOv0iMI/4VaA4jGOXb5Oh4Lb
	5Pny3TOPwAt1BBwceYGgDy+4vQ5cKOioKKYBM08LnbzWuWr+4bJkG19uhlc7lFNY25S0=
X-Gm-Gg: AZFdTZcxogGNBS3vV3cY6u2voYRrWlYfq+1EMcuA0XP33nJ5tufj7fkioEfAf91A/Hh
	Y8QADtlna3gmdkAwz5bVpTDDWdH4h7FN6PAvXdo8flxCbCLFYDY6Ya++TGRV44pB0FkS02GM2fa
	fGf5ApABlmT5yaCWeX8yeRYbbjWUOsvuc7eoACWafQXN983LK6pGYj4Tz4snSNrDHUw7HDyqlgX
	+pwbXTNDlFS5VGlCoA+TqUQJITnwa3XVjEAUHIgXJkf8H8un2pRp46N21uVb3iWZt/S+/ZYahxr
	gcGMRb70GhITkGfIpyGPhRXoym8r8IsiFLKHTDfhuaoQgWeXzht0a7Niq3+NSziK6TV4DlGac4N
	aZR+Gm1jQDcDUMQ/Lt3hOEo3+ZVWm4pJ0slF2wb6ACLzdIIlnqsR5oSxpGfrulAC6V1eLYmebAf
	1FyGNifhsdU/4DCi/dz4SV1t4wMMXk783A+Q379YxsXQ==
X-Received: by 2002:a05:690c:c511:b0:8b4:c9f5:523d with SMTP id 00721157ae682-8b7d89c0648mr11505957b3.19.1797543785708;
        Thu, 17 Dec 2026 13:43:05 -0800 (PST)
X-Received: by 2002:a05:690c:c511:b0:8b4:c9f5:523d with SMTP id 00721157ae682-8b7d89c0648mr11505817b3.19.1797543785129;
        Thu, 17 Dec 2026 13:43:05 -0800 (PST)
Received: from [10.71.220.122] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7d57f799csm15453457b3.31.2026.12.17.13.43.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 13:43:04 -0800 (PST)
Message-ID: <6f18c41c-c978-4577-b10c-620f7216157f@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 13:43:03 -0800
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
Subject: Re: [PATCH v8 1/4] usb: xhci: sideband: fix ring sg table for
 sub-page TRB segments
To: Mathias Nyman <mathias.nyman@linux.intel.com>,
        Mathias Nyman <mathias.nyman@intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Michal Pecio <michal.pecio@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-sound@vger.kernel.org
References: <20261201-16k_offload_v1_b4-v8-0-aad08c457d7e@oss.qualcomm.com>
 <20261201-16k_offload_v1_b4-v8-1-aad08c457d7e@oss.qualcomm.com>
 <da3e53a1-1928-4681-be07-7c21a87d1caf@linux.intel.com>
Content-Language: en-US
From: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
In-Reply-To: <da3e53a1-1928-4681-be07-7c21a87d1caf@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4NiBTYWx0ZWRfX5DdEtX1oZByz
 qNfINJByIT4j0CECez8GfR34ykbMLLkPDc1msOWDDRAjBIMi9Vr6ShQ4OBFoYQpt7Sf8MugCRNL
 13XAPR/Gh/npfs1zJlJugSpJkfwE6exDz67chzKmR4HrEs6Z+oQjCwerCxKLiXm5TUSMx9RHuQG
 MyWBcjRXQYaYzDz49HfQH8X6YP9npL+IdKPZ17sQol0S9vv/G8RRywVxvuBdxPymodQn2R+shbR
 +uJvVusEw9TEL0vdrl/xhBIzSLTAMlsnkpHfZNgaHohY6Zxx4qMrhhteyU9iUxpxvw2yASbbvsl
 xddpO2iTtaYUWw8d2J0OGwf13kdPp5CvEm+HX+i069BAXoUN9LV/ZlnJ5CraGLc/algjwxWeudd
 kc2wGviHloaGz9yvjtGffWAlQ+F+i2GqTGdKjuJrlbdbkNy7Yv48DyNTrZnRJLJOfpoaXaJLVjo
 6DznCfKX6n8JOwb2yNw==
X-Proofpoint-ORIG-GUID: f6TX9nNc-4MJZGWIW1pordGwfpd813gN
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24576a cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=AagnfZ7cAzwbSeKNqbUA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4NiBTYWx0ZWRfX0ODzy+57ce5y
 Y79ml43dF1kmMPKsunaY47X2JMMOOGcyzoIppPHAOx3a0WxXiUCQzP8ZfJ2Nic6VvnyzgRzBBvr
 hoBe3DZWPp0eGGWyXZYZW/j68Arluqc=
X-Proofpoint-GUID: f6TX9nNc-4MJZGWIW1pordGwfpd813gN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170086



On 12/11/2026 8:01 AM, Mathias Nyman wrote:
> On 12/2/26 00:56, Wesley Cheng wrote:
>> xhci_ring_to_sgtable() populated its sg_table via dma_get_sgtable()
>> per segment and sg_alloc_table_from_pages(), both of which only
>> operate at whole PAGE_SIZE granularity. Since TRB_SEGMENT_SIZE (4096)
>> can be smaller than PAGE_SIZE, these helpers describe a full page for
>> each ring segment on larger-PAGE_SIZE kernels (16K/64K), and cannot
>> correctly represent segments that share the same physical page.
>>
>> Build the sg_table directly instead: allocate one sg entry per ring
>> segment with sg_alloc_table(), and fill each entry explicitly with
>> sg_set_page() using the segment's own page, TRB_SEGMENT_SIZE as the
>> length, and offset_in_page() for the exact intra-page offset. Walk the
>> table with for_each_sg() so this also works for chained sg tables.
>>
>> Fixes: de66754e9f80 ("xhci: sideband: add initial api to register a 
>> secondary interrupter entity")
>> Assisted-by: Claude:claude-opus-5-5
>> Signed-off-by: Wesley Cheng <wesley.cheng@oss.qualcomm.com>
> 
> I'll cherry pick this 1/4 patch for 7.5-rvc1 to get this a bit forward
> 

Thanks, Mathias.  Let me know if you need me to adjust/revisit the other 
patches as well in the series.  It is an important step so that we can get 
support for using larger page sizes in for offload clients.

Thanks
Wesley Cheng

