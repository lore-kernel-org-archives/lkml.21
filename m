Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428883;
	b=MI/NgxVyf824mOwmOc0SqtQFpPsTQc/amv30PnTnjC8m7cyUsWFLXVzbLhg0Zu9P7lvW
	 CbS9gqUDBD8N3lt66LPiby7cUA/cfs5VnXVUB1BShWLU2XmN3qhJ2t6Q6CTFu2cWY17/z
	 T+IQwCYuUOEVKvZzglpA1dIKQ9jWEmeM38iZwFo8anLlcAnoLUf42c8P7A02SNq0b3S/m
	 dqPQdvtN4a+dEFfxQ79ecCUqZBqF+TRU5AGSrCdssMIM1JZ8iaPkGP7c3GmUMC+hO0tLX
	 AGSdgxC5LonNJbJPiD/ZHbnShnrSZ2rt7KW8qd1qiohuZ6ICnh5VsyxARRuwG9J7+7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428883;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GMb/YV2G6BzaSETPcoIDp4D1Sb3D9wmf+j85bMP+toI=;
	b=FLb7Ww0n3JbHTaM9ersXSfrdfeXkSGkCYt7dg0koQRIwx1osxqRqJiplmGMl6OdcaCIT
	 MdqSqQdcrLE4czHqduO36b3I6PORfT0Y0yQEkYbSOuArQ4oNhXRZ+BXx1r7ofUEU3/Vym
	 0wxYfAABqlpFhpB9ogJs5VEU0aLkm5/f/q4CLpoFQBRJHpyDC4BZA0RewjNjlT9z5fLhC
	 SrUvrRvDMk9iOmnIAo3GexJ9Nf07ZQDl/kcZHS5loed7rPd5wOduK5A6yes3HkoX/x4DF
	 BVuZn93d98Lz/ZrBYhy1L3CLhK+dDuhFIWJL14JRJgmwgD+bKGc9iIESg3pK24I15jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GbMaNr4K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ifCPevkk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EFC606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:48:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9EFC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GbMaNr4K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ifCPevkk
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBb2xM1449661
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:48:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GMb/YV2G6BzaSETPcoIDp4D1Sb3D9wmf+j85bMP+toI=; b=GbMaNr4KedyqForK
	TeXvXtksnZYyezNKvmhXYrlT4e/4MNPjMZc06vX1j8qfKiLFSmhlYE7TZiWpICOj
	ickjPryIueWM+13UZZ2iEePF1XzegJC82CBS/i03v3tIcN6DmmNHljz9bbj+JhIl
	e//4+ES85ZAPnKK5CU+ycXA7KTipU1ZVKk+BppKQEyeGES33myl35r2FyUZaNvHu
	yc+z/W9nfBtwj0A02qJ44WRWgWivMDMGzTio4pNWcoHtbrTgoomMiPNPFpAKqk4R
	zfUUJmI8YJq1oxW/zPFoGlxQOSK3yEsjq1MXRI8iLv8SpirnputmXVJsR156Wrdx
	f2214A==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse70n74-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:48:01 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db061f9f1eso35910137.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797428881; x=1798033681; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GMb/YV2G6BzaSETPcoIDp4D1Sb3D9wmf+j85bMP+toI=;
        b=ifCPevkkOGquWRKw45RuXHRuJ+p9o69PtfAHZgAHAP0IQ6zwfOwtfyHHUBLJAoUejJ
         qdri5ZVTxpAcicbuFuaohMGbqW7QYcsuO3bjIpBUDNILzKnASEkTFg/scD9fUTNSjzD7
         tuEte5Oajr3jKH+litlKPNwFQpc/ZjMp7BWL1YqGSg1k6Dccflw7xcLI9cBKE8C293bx
         EIp8+dbnCNrG4NJLW2J2k9eSCbZiNPljdYG05pJuUE/M2ZKX0iroqlLvBPQ6ePi18F+3
         T9ALb0uyAiTvPAGQgRv1RfqxXs+LPmQTShYx4g+tYIykPglsfHtOxqxTfjYWOyul6JAY
         i1gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428881; x=1798033681;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GMb/YV2G6BzaSETPcoIDp4D1Sb3D9wmf+j85bMP+toI=;
        b=qIoqxd2aeDdM1gx79mlTj1s8tb6MYsMV6DHBBlgmFj19D9X3MEjAsO9DQf7lhQdP6Z
         R8nlq3Pcz4ruhTUu1fo8BA4VNLxrUjQnLw7wE815vfhEgLez+h7qKi89zULXKWbFaaXY
         KeGKnVGhIuQUwyrR96nsMywHPqc1rTWMbEm5edimseI7xSxxDHhklnMGx2imCMb6XUHG
         8aHh43LmUA4Z+Pmkk9iPqLQni2rWk6sbiDMwKQBbEKURx+a8YRvymLj6Ak4zIWwmbg6P
         gaURx3TAWeRG+Lj4qayVjCew0g6OLXqb3ypIMVJk+PSWtFJW1aVVzpMl0ynB3feNYzbq
         Wqvg==
X-Forwarded-Encrypted: i=1; AL+hErEaYRLVTkvsXONa8Pup8fdacbR0F4zR8HcslSIlU+eFTqbPBHtOZgD/aqum1KdvP+ImKvFNTKhrYyWJKig=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/gvMq+AOiejEG97NymOx9M4MoYjZYaJWAoJDImu4JZzGJdfUV
	rOmJvbaZoYWWzZDuqrNk3nNDaGtx0u2bG8tGio9MEB+h4Ac6LVFcUEsctKXzGzJ1cKMPi6LMErQ
	RHu54fQi5dSy5UyONeBaNXi+8+2LkBnUso+ElLk2DqN8gn26SCaB9IU+bKVmreqcSt0Q=
X-Gm-Gg: AZFdTZdNKJsygbZnfFJKrOkHw5+kMe4P8VOtwB5mr3xX0gSn1dpVK5vPTJpyJG7pMjQ
	IN478UlNZuGQqXzrHO09z/sTA/J+wgexT/mGqKSIDiGhhtTGX92mUxX6sFKpze8omEZMizObHl1
	pF8TOItyscjIXIXuWt2dqcsK4JlxvWTACAnaRbwkh5Faix4XT2dbhXTTE8klEFvQ9IW/oy53nl3
	Y+6EKi+HVvAJkv8nOyKdfhlHidz2EOBzv4crGOFmRhnGVwEe3WDbu22Jim6beMfhysfShzYgRlh
	jyLrh8D7Owc9fIwaXp8MNfDZ082HLjH1r/kyuwYkEfQfuvxg2JQh/XFwN32MIVE8HhaaJyqxqNp
	eZOLKfqBFdTHfQRb5QCqD5SDQlZr4yNCC1aj++fk/pzL9RkilshxjxQ6v1ld+AAyqVy9NphkIyv
	YnARpXyQ==
X-Received: by 2002:a67:e406:0:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7dbcfb8c192mr1282124137.0.1797428881121;
        Wed, 16 Dec 2026 05:48:01 -0800 (PST)
X-Received: by 2002:a67:e406:0:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7dbcfb8c192mr1282095137.0.1797428880566;
        Wed, 16 Dec 2026 05:48:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805f0f4ddsm1770776a12.24.2026.12.16.05.47.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:47:58 -0800 (PST)
Message-ID: <ebdd8c4f-19ea-4015-b425-edf0819502ab@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:47:55 +0100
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
Subject: Re: [PATCH v2 5/7] arm64: dts: qcom: ideacentre-mini: Use one 3V3
 rail for both M.2 slots
To: Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Mostafa Saleh <smostafa@google.com>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
 <20261216-x1-ideacentre-mini-prettify-v2-5-83980f537640@oldschoolsolutions.biz>
 <c76734a3-0321-45c1-a3a7-b98493604966@oss.qualcomm.com>
 <a88576dc-2842-4267-82d5-7f0ea6bbaa65@oldschoolsolutions.biz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <a88576dc-2842-4267-82d5-7f0ea6bbaa65@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX8QzkUKvvmTpS
 77KnU9LYeaTA2n9QAhZHsKQTG2Tj6Ka58+gX5s9FO3bzAc49x8CzLKwK1hfJoKUDEbq3OdUZrlD
 BPFymenvSVIYh+jP4OA8CVPlEJmWAV8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NCBTYWx0ZWRfX0k+W2Umfu64Y
 3rCFWXauSX5HtGOEqQ8EqjvsrCD2jwZBaJrnYi45jaZhH9Aiw41s7WVohZoAmWkmUOUk/XE9QH0
 3+ReHqdBEQh8QHs+eY8eMuNzWYmK1noFv4zBqFcFye4zadeao+mISY1hu4ezA99F+ej2HrUFw2f
 jR8k11YunR2uOyMuzKzJBfxWHiptO9ESLkm/ZwEcBL+1Zxjw9a2KA+uwYRcL/Ovdq1ki0H0lN0T
 1NXST8QSgxFUysk3KtYiY633Op+6FarAcWZ0iCoAMAdzVM/NrDC5GwDD5Sx+De6kQ3roi+iWSDm
 2BY4e2EZW6ixKlRHELvmkZyo28p6rhz4zT01oyRwSIbNv/mL7cmPmOty3R82yRqzBajw3ee3KtD
 vZAaIG+i0iUCSO/VqrRW2+5o/93DalrPNjgWsnukqEaZ5YDUW7YZbj2i4Rxw6dqQL3vQGwJoW4Z
 GnPkz2v3lCWym0bKVUw==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b229691 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=gxl3bz0cAAAA:8 a=EUspDBNiAAAA:8 a=nt1csgh6x0J-i3dElIoA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-ORIG-GUID: eAl0wGEZiWQZ2QPokAD-U6Z8zRjZzk2s
X-Proofpoint-GUID: eAl0wGEZiWQZ2QPokAD-U6Z8zRjZzk2s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160054

On 12/16/26 2:08 PM, Jens Glathe wrote:
> Hi Konrad,
> 
> On 12/16/26 13:31, Konrad Dybcio wrote:
>> On 12/16/26 12:23 PM, Jens Glathe via B4 Relay wrote:
>>> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
>>>
>>> TLMM 18 switches the 3.3 V rail for both M.2 slots. Driving it low on
>>> the sibling IdeaPad Slim 3 15Q8X10 (same q8x10 board) makes both NVMe
>>> drives, in pcie6a and pcie3, stop responding within a second, with
>>> completion timeouts on both root ports [1].
>>>
>>> Drop vreg_nvme2_3p3, rename vreg_nvme1_3p3 to vreg_nvme_3p3 and use it
>>> as vddpe-3v3-supply for both pcie6a and pcie3.
>>>
>>> Tested on the Purwa IdeaCentre Mini 01Q8X10 with both M.2 slots
>>> populated; both links come up Gen4 x4.
>> More importantly, did you do a negative test? Do both fail if
>> you toggle the leftover pin?
> 
> Yes I did, TLMM18 ->0. Read I/O was running on both drives.
> 
> [ 1330.516273] pcieport 0006:00:00.0: pciehp: Slot(0-2): Link Down
> [ 1330.516292] pcieport 0003:00:00.0: pciehp: Slot(0-1): Link Down
> [ 1332.772808] qcom-pcie 1bd0000.pcie: Device not found
> [ 1333.844677] qcom-pcie 1bf8000.pcie: Device not found

Great, thank you

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
