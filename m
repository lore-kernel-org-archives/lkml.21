Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636148;
	b=z+LXisobmj1GskJtVwOcSn94mqJQTbN0Cqf8+fyj5py0Y9swPVtw+PFJy0AYr/p1KbTl
	 a+2evZWAuRRD58jLPkdxeM+fbGGadpBbtOiF8js1E9vFO1GySoROLXkGUrHm2XNyIvbRa
	 7KaTvKAClyCM4tNUan3UBqdx4fHYHDkjgkHqKk8oPrBDHIEz7/Y5HGaRp5LeiupxodPv3
	 AJ6nGAwojb0PjMfqWqKl4fIqSByiP3Vq8nl3NMdEjEzhrnrXlbiSiAFip4s6Tqw0N8aeh
	 K3MKmFMyU0KdWvX0hV6Joq8T62OqYDG3Tc9Z3Ie1h2VSybfq4xdxMwLEWhDfROClIVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636148;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5x197m08FTKyEnTt+lQru5b0j84PYMY5T65xd2DUj5o=;
	b=k9o8LeOjAf3uvyJzEFGUAfctky7fMyNiXzsREibOAfCA2Q7iqAr5mwqaNaCYBIggn8LL
	 RY/ZLq4AakTZ/NIYMKsPBf5gILkYNldoZ5OE5CoJlO5FtPR06Rg4d7hcAdl5yE2uLf84q
	 9arf5kMfDSWRJEsPiMSg1u91ZycVuxvWO5n4h8wF7XzxjXkiPEJxuIrd67PA9cuKLtY4r
	 FxPIFSeQE8q0auxOjILJmRPHQSYJvUVjAL6+WC1nTg9Ga5G0CphIbMhAvV0Ecqb8CqzZ7
	 zBZnYje7c+Vk7pErzu1mObQ2W9hGqaerGgeiMctSS8sAXM8BVsc7AtteCRC2YjuMsQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGXY5Cth;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CISaICmY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A408F606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A408F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YGXY5Cth;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CISaICmY
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k4H52839842
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 09:35:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5x197m08FTKyEnTt+lQru5b0j84PYMY5T65xd2DUj5o=; b=YGXY5CthpeOazf/6
	OYwOk2AhbFwIREZYdj0eXPeY0z3ZEtd+bksl8Cjeg9F9uA5ij8bU1hlLjec4+X+I
	6YXLnEDFA+KgOclXlK5AXNPiU1D2IhKWwbTToDRrX6VGWXMGt+w0QyDknHPq6Nb2
	adYlTfRIiMHECf/JW2FpEK7b0Nfa2n7COzFwrVZSp3McAgZEXuNbLnmI26WWOf4s
	Fc8uEavnxRBhzZPC6ldTftUnkrr/o77chqpm4tAmgdcNAiMZJTM9NwrkSciBIT+u
	pJLbcjxAlHEaj4QhuyDn06jgMnBG+O6ntCbAYFe6nUjrHr7lW+1beVDM9K7aq4o+
	5qzPbw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk56px3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:35:46 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdebc913d7cso1777221a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796636146; x=1797240946; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5x197m08FTKyEnTt+lQru5b0j84PYMY5T65xd2DUj5o=;
        b=CISaICmYgD3LEWbeFdCWO/q4VYV8H5vigfstE5dxmlIkbqfRZmMDQJOLs0SE6C117K
         cW6Z8GFLRuNem35qKNSErpbyGg0oFQTRNRNtgtd2lc5qWbDh/MUwjNphitkqh7S+dh4D
         aZQ0t2XJHA9ubNeuTZT9s+WeQe5z0Y5DlKp3KgUNkY6ti3z4J92XEUXb4p58Oyi4WPOy
         +ZXWyP/C+5G+p6ZFgEeUx+lhVlwZzQ4z5J0T22IbnGGzPuVArNfp2K1TuV8+a70V7rgJ
         cyYpy44I13dOvs62/9yo7drr21yQEol9U6bXYN1SkPfkM/6fnt1NoukrO8xr5yI7Xczf
         P/7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796636146; x=1797240946;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5x197m08FTKyEnTt+lQru5b0j84PYMY5T65xd2DUj5o=;
        b=SMQ7DKQ0z0Dq3S4SdLbtWG6uha30l5U8lO00L9i74Yq0NMArnk7djWv7ENK4Yyclxo
         5T+xq59r5+SWO5jNFKsdjcHdiR40c24gfgaaxHNevUjGRyTz/GTzdtIGPoVM9Gt6T5hM
         t+EHH9CI6hmEy6ZYV4Visk7xky9S/rSSjsIjRE7/SgBd/XGQDQ1Csb2wrG+/K5UYiKHY
         XgpeAMycYA1gGxzF6uQROtPt5zZFsBGn7gqPPInAI2Kevf+uUvuU0kPktx9sN/ap+zdw
         oZhmvJk49LH6yIGSf4Ostqk/LVXij5gbXzIcxDMQDkL22rIlJ/Yz5aTNRC8Y7bwxKdKZ
         wM9w==
X-Forwarded-Encrypted: i=1; AL+hErGHyABfLGVdlqMroGORCzpya8HDb45AeABwJTrWnK5JiF7ZHC/8H0yTqVvcMk1WYs8aA2iiOHgws2skAyg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgLlabtp/UgmOi4l4oODNHpvVmj/AP/S9q6ZWhg6GiVxudbY3F
	5V6hB1+PlZPgjd1Zs+lIR0o8dZP37W7cLF4Q2M7Hdw2Eg1XnP9fC6UQtzVdiPxmvMXQHkLtiAq1
	P/W9IjTxZs1DDn2dkjfy/Ps51JoHC7Gl+quJOHAqFNhGDnLqMmMSnQyvhTcPCkjvCpV0=
X-Gm-Gg: AZFdTZcLplriQao1kY57rwJ/mj4dKZIhN0hzeb1sJz8sbij2gmnj3/0L/tRqqO+PpYW
	tRTY/QJuD/SEQP08WW5WgqXfq+ZGkzkAu6nfHqx1ocDLBhQpYW7fnhqDI0RhEtGbM62QPQYleN3
	dh+d3MBuwvRuWqMk8hVSv7A5wQmmROVoCWuScRyDVecVEKvCSvjegJBja642oJ01kfr4dwj41dT
	wVb8CimuLk3YQZ8aDv8T1oHdyPCGcAUxjNFaFA563O3u66gzO/OSxetIMW8ZywmkpahMSXgHvDz
	RfbiLXk/JdSIyrbUmo7Kw0VLBAWdXw0t3pcY6/a4VsaCh1bFDhgVKFQK5Xllf+eelyVSN6toje8
	AvuMPzco+YZqhD6MobCwBHOid7pXXMpdjO+K3H/Sv66RWgx7Ha5xJcj4Y47zohflMZEnPalwm/V
	k64w==
X-Received: by 2002:a17:903:450b:b0:2f0:b7be:24ac with SMTP id d9443c01a7336-2f1ba0c83f6mr64137585ad.17.1796636146113;
        Mon, 07 Dec 2026 01:35:46 -0800 (PST)
X-Received: by 2002:a17:903:450b:b0:2f0:b7be:24ac with SMTP id d9443c01a7336-2f1ba0c83f6mr64137455ad.17.1796636145679;
        Mon, 07 Dec 2026 01:35:45 -0800 (PST)
Received: from [10.219.50.126] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7963001sm44963435ad.62.2026.12.07.01.35.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:35:45 -0800 (PST)
Message-ID: <4ebf1954-75ae-48cb-b6c7-5320b1800558@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 15:04:38 +0530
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
Subject: Re: [PATCH v2 0/4] Fix Shikra q6apm DAI under KVM/EL2
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        Joerg Roedel <joro@8bytes.org>, Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261202075512.3112173-1-mohit.sharma@oss.qualcomm.com>
 <6b7f9e87-2929-4976-b77f-de9fb482409f@sirena.org.uk>
Content-Language: en-US
From: Mohit Sharma <mohit.sharma@oss.qualcomm.com>
In-Reply-To: <6b7f9e87-2929-4976-b77f-de9fb482409f@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfX3gmxI41xVLZ5
 CtQcTjcIyiEjxJWYW6EUMZ1i/M8XdiXKAHHZXcRNLIGJucPjK/EfBdQRr3Nd4R8/7zo07GeeaUL
 yjg/6wF5jv34zBPqr/aOp10KUCpchy0=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b167df2 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=V1-wt2J2GonCyJzUp-8A:9 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: mXYEjws04G69Vu138m9TXD53f04uAkKP
X-Proofpoint-ORIG-GUID: mXYEjws04G69Vu138m9TXD53f04uAkKP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOCBTYWx0ZWRfXzpDZAQJoENp7
 EOCsRfBa92scjPExPJ1cwjbFA/L64KWQZWQWJGDSjsa46rULgd5fMFpfHmF+2pkBj6DxUHs/rQd
 76sAArrD5Y9fxhCN5WJGjF0PAH7Zmj1rCEbUp6lF5Mdn7C3In4+XDnSOqLcIOGRC5SvptKL2FVm
 iFRU2GE7Qpu6LGbhCbhw6r8bLmhecSLd+Ik2eP8KcFoUxBN5whY8CTvDLEK9RhBq6z6aSazW9aB
 R7pB2Q2leN8nCuuD/C/a7Pdvs2KyADyEhiAK3ztK+QMrae4yGGo2ikWrHVX90BcGS8dXwJoEkpk
 dOgdUa0vtqGxH6Y3Zqtum63qhzzRRW7tGNs2+tlQWSNz5C0eHj11+pj8DByNoE0ML+tmgPZ8WX9
 BuR5TIkUIhFlEBUQ/40TL5XHOsOBYC0fIZAlcX9DtlEOwbZZtQOFKXwRJYQxy8ul3H4vxBpY86i
 RhpgdDq3/ZW7wYZz86g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070028



On 02/12/2026 16:04, Mark Brown wrote:
> On Wed, Dec 02, 2026 at 01:25:08PM +0530, Mohit Sharma wrote:
>> Shikra's q6apm DAI is hosted on the modem DSP. In the hypervisor
>> configuration its shared memory is assigned directly, but when Linux runs
>> at EL2 it owns the apps SMMU and the audio stream must be described and
>> mapped there. Using the normal translating domain causes context faults
>> because the firmware consumes SID-tagged physical addresses.
> 
> You already sent a v2, if there are changes you need to send a v3.

Thanks for pointing this out Mark. I had already sent the v2 series 
before as a reply within the original v1 thread. The series linked below 
is the same and does not have any changes compared to that earlier 
submission.

I sent it here only to correct the threading and post the v2 series as a 
standalone thread. Apologies for the confusion.

Thanks,
Mohit

