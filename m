Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247116;
	b=fxvFSf+IiouBYeOZdvHIYuoCX0uvSTFdy5E/VdJ6E/GkFo4rwrqsNfCveuGKhIUZmtmb
	 SofS0OwyM8bn2qF6gX/isgcspt403GISgHvc+nrQRLjUS7l9GJj1+Pl7QfQ/fPeJMyxn6
	 YmWIS4Ty0aP0VI/ybcBCBzZCa1Xx8OcDJ4DRQNV65Q6YZhKUGRZK8lVpN6HjRDsG8Vpi2
	 UEsrqsHuHHeyJXIC7e8tlYbHYMG/BLZmfk4BkeliuZWoId/jx8AxczxjE9o8MsVeAtIYm
	 xtuToZiXZGMe1AnlXQ2S2HcYvDWD8Da9hwS2j2bM12HH0MGaqrjzi3kMV7N5uqIEp7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247116;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ef8bXvTR9EZYVr4erU3ft2k3EKwrlp7mgagdudqRVMk=;
	b=GBJ+j/Jxu88/wGCkMpYXgUWtZrPzdU7xySMd5TmEekdD5V0E8TDbhgtWTU6tduYAyREN
	 6r6Mo2OGDMMvq54mrZrI2xDDPOTCSjfndFcGh2NQeoycoMb7ezSvZQhPoQAFmcmZ4eAkU
	 Pi+IV/msYoh5qc4Pn06ZrE8HL0yVvfxNtH1R3yKRbdKbMjQfOpK91smPoWr7iiPtSGF42
	 jnuJ8R9A4/toEhlnnUJOKQkxzT0ccIQcsr0l/Cvt68Ssw0XYBKg1/Gtc3AGd6PYviVZRV
	 0xtke4C82iXQ9inn/Qwf3ceNpHZLyM9kXt7558lo4LTWvnV92iNFrK/Ii9HBJI00Rrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LtESam9c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FCKOJpGW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D273606A6A8
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D273606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LtESam9c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FCKOJpGW
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHGNZ1994965
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ef8bXvTR9EZYVr4erU3ft2k3EKwrlp7mgagdudqRVMk=; b=LtESam9cf6APeiy8
	UFfil6Icdii4ZHl/yfzpGkOKSYqW+Lr6qzDoqlND8S0/KLlv4SnVGq61DQvQ50rF
	kVDNYYAOIQqoH6dT2cq6UpiNE99FI2Wu4vAPc3jqoFnph8DH8mI93DZnU9+MhRoi
	P4IV+Pm0WenEtiiu5/tgwIyRuz4KfIP+xAYDsvewvdX59OFzWyvUqgf4BwjtGAdP
	yBmLfV6Ph3/l2+2r26UaJCJ8jRWunWtTmtph9WCjmPkHIc6R8OhRd0foD3JYiqMx
	asF3I/W8koqc+LIo1hQwcvP0/Bac9fr/OMztD1gjFTURYLnOwga3ILXhJiqzmQgO
	SstT3w==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0qru-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:18:35 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-98a829c43f3so367917241.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:18:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247115; x=1797851915; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ef8bXvTR9EZYVr4erU3ft2k3EKwrlp7mgagdudqRVMk=;
        b=FCKOJpGWMQdVLg6Q9joSd3P3MO+DZcu7uO43JY7moSq/XcOIfpc3fm5ISagRgRHzKV
         C3h2FNQMIW6YPmvhHBxoewdRWT00MjGamlNg1YtatFITGpKOlvfQM+SKfWS+4ULOZn42
         czRJI7+SYM9Y6raL/jlSMId+rv2h6L3eypyIjwMzn/FfaQ4w0sBvPBpcq9IOHkDXuScP
         mczjA0piSMlacASYrokDey+VLsZghu0R7SFaHVdnpNqAB/seSdeI3NSbzj6gkMt2dbmU
         MIR7XCbYBRrZdknqzrus0pJaXVaVPN2V9OYZiwwgHA+eZT/Wc5AVz0z8gREQ9HHhwRLF
         MOfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247115; x=1797851915;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ef8bXvTR9EZYVr4erU3ft2k3EKwrlp7mgagdudqRVMk=;
        b=zDJc461QlYZOvct/Gsskp+o9Y6VfKFVRb5kMY6tl+uxZ72Wbaqow3NXAtTZwFfyGI3
         mQcwYjUG2+i1YqGiRJVwSVuNIiBdlBvYuRVZsd0yI62c/DyQFHy9K4nA3/uSCpxauGZZ
         1cFiBugT5I7FsEZdTAAQzNvBP0MQuqDE5n49PiVPZt2mlGiSZp8TLaxpnrpvg8a++DTz
         Lnw/pDv4Ln+7usjd0cYsa42ktFkTENqGPY9kP3i9agOIxnWE6C/T2o6dYUyC9FVkWCeR
         ZCn5PNG1icmdWcvSz8lqwjbMO+2q2kd4fXw9XjjZG3QOEefyBg5BxT3dWqtQDM3WHqGf
         P15g==
X-Forwarded-Encrypted: i=1; AL+hErFbqGO4NPXrWHXJfDxpVz3sJNOIODyRuMaDErhS+BevdwF8D0fc1MU4la6ZxmpVGbFomB6ViiQoFjnEEJg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHj1GX6Yi52iiZQEk/loY/7RW9NWLgUVM37amBjhMDmlksjbs3v
	tMGJ+SD0Y6hxxR7O9W8PLnxrn2WX09ZYIR/d4Tpqa7dsQzGHRq2vIC7TbAQJ6XmyAfGfgLRLtFz
	/p9SMjpqYTJCDMEl60kySS/gCLsa59BPoXknGI2b2PQJXP1G4NNxOL7rU9NgNORiuGF0=
X-Gm-Gg: AZFdTZf0i04Euc69ayiO9ubq50rVPKcPRvjpFrQ9RwM5Y2zoMuxSgo4MxafxUK5DLj5
	1wH07hv8AjOoAmbFs1sZaPOA0DD214q0OcV8kH7Jhg3ztRR6EbomVCPhrHHwJjXZozL6VZlFzpX
	RbjlkSIWk+M7vcag268o08VIEAGwufLefAb4D2tWAGm4EJMB0Xi8gnGpaJQQr4a1MK5oUHBrR3V
	3PmmJoKNMXzTC1NWRSgd5FeQ3z1PUrXsdl6XeVS1HBi4t39mgKcGDgXq8Zb8CUUPBK1uZSpjxXg
	pSKiP5oESi8N8zEr10PDdq/OMoSWZkYns3IcMbC0xD8eKJDZB5FLimnabnlQKTJS0IlB0E4mcql
	XVLdGZ0o/Z8k4PuCG6HXn0b1uSqQVu026bXaeMaZZlDRI1zmDT8e7X27KlbBhsHJ6YbipYhphaU
	tKcGDIwyCB
X-Received: by 2002:a05:6102:358d:b0:7db:341e:8da8 with SMTP id ada2fe7eead31-7db8e14cb4dmr2733602137.21.1797247114603;
        Mon, 14 Dec 2026 03:18:34 -0800 (PST)
X-Received: by 2002:a05:6102:358d:b0:7db:341e:8da8 with SMTP id ada2fe7eead31-7db8e14cb4dmr2733587137.21.1797247113970;
        Mon, 14 Dec 2026 03:18:33 -0800 (PST)
Received: from hackbox.tail37bb1b.ts.net ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15289dsm9895417f8f.2.2026.12.14.03.18.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:18:33 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] spmi: pmic-arb: Set the interrupts up again when restoring from hibernation
Date: Mon, 14 Dec 2026 13:18:18 +0200
Message-ID: <179724681407.601956.5193226743276137146.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210-b4-spmi-pmic-arb-restore-hibernation-v2-1-3ab6baab6d3e@oss.qualcomm.com>
References: <20261210-b4-spmi-pmic-arb-restore-hibernation-v2-1-3ab6baab6d3e@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: q7I428c04kF0e4GNu_B-iwpr4ZOlJatI
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fd08b cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=s4KH-N0nZzJVHsez3lsA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: q7I428c04kF0e4GNu_B-iwpr4ZOlJatI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfXytw8UdVhldIP
 KGIJwfyt9ZaR7e/crQQ8CXm9n6xp12eW91dOEK7rMy3lacMPdkpPFM5C1iGaJGFDmHmnq0r0GBC
 dsLaaDdkbIXY1kF3XdZ3EAnE5iGhTCMy52KFSudrpLAYLGb1J6h37C2bKrKZ6eHYvSFdfnH46IM
 avMQcZA/qFDNGIpIWj7784h2HEljuYTsyEG8udj0zHaCrmPk2/M1AfoicTVCK0Jb2LAmXDyTDwp
 nYr8aQ7bPiOlrZwxYonuO9nEyk0gl5H4zpUMG6j/BqpCvTm7FLdb+9bL3v2LgDd3DnnuMAiaW/Z
 EfJHpVbGTuc9/8bLnFASK3jWe8htwO3FTurCbgPIm9GjtA6o59caXgyXqXnCcS9yKlXXCet4hQ8
 zBqOzfNtAhrUEqrVwH4xZa4iF4fiMpxByXdNfmgg9VPvIfrey2PsjSpGja+x52WbwsvJ/AhHwFK
 EqzgTwp59DrBTcWt40g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX7NRby6p53q24
 c/J9DGgF4/6onUecekdEUu3pFOQlv/PQ7WqLNeGegkYfHCjoNfG9NBElUj7igH6Y+9uZgDrkK2l
 Db5fGlUvF95p6mE7iZxa4rsDlBJVMs8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140044


On Thu, 10 Dec 2026 15:13:08 +0200, Abel Vesa wrote:
> A hibernation image is restored after a power cycle, and after the
> kernel that loaded the image has set the PMIC interrupts up for itself.
> Neither matches what the restored kernel remembers: an interrupt it
> uses may be disabled, have another type, or be latched in the PMIC from
> a state nobody acknowledges. On a Qualcomm Glymur CRD the temperature
> alarm interrupt then fires forever once the restored kernel runs:
> 
> [...]

Applied, thanks!

[1/1] spmi: pmic-arb: Set the interrupts up again when restoring from hibernation
      commit: 2551c8abb488bd037285b4678399914a4ad1566f

Best regards,
-- 

Abel

