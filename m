Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350829;
	b=IDTwCyTdGZrgZOn9Sof1M10CFX6GBynvjd/zwPwQSR3YETwsb5ifBDDrohcUhKLqeqd4
	 oqNXHJ7WaTk0Vnad8i8AMYSxcth0JFUxpSSGslZkOdlMWwSi8dm68PIr90culut3eS6wY
	 cPjNAU5+o0bX1HjNZuj1YMZeefgJhy4uN9S1boFx/ZpFtK/hD5EgdUjH/Wx/e4uCqbe5Y
	 QTxIq2eqJRqMYWry6UXjofB6wSLr14VF4Q6gHF7/s+kbF8QbGupX1gLeG4uu3MmLJ4U8P
	 /PrJgw1zpMseesOCsW15PN4gBcAhLdJFTLUO1DOKJhyz4ZX8chWr+BT3IAiH73IIadg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350829;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RsX5I5WH01aygnXcbdN1IydgaBbZLs47kJUGVszt3ZM=;
	b=TufsGWc0v/ptTNA3LQ02wkX7TaEsrqx3nJat35ultumWkr1ZloyjaHSqmeG8AtEpvLj0
	 NiOqwcL1aC0696Wh/1tEWYlP9f6NPae6nUl0+HdDkZ9aEAP8Pl8zzlbjiqRCW4Ik61XtM
	 LCF5B85QH+LLylcJ/nuVa5ZeTpPbLe733d0CQZ26VjU0DAIZqJxC2SZZ+kGNd2LtQ0bo7
	 jgnW6UPQwzUyC6Zv0wFp7HDbOuKDQxHf0cTQacfiaWLtkhWOHkDqWWhTL5D81KG07n3Kq
	 MNzIylKR/98i9qqnmDKsCe6E32mNuS+mi5bOGCsgCwBRnxpFGCubX79GB9JUGkSPFxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lCJ2NKxn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gDrP4Cr0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEEC6606A332
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEEC6606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lCJ2NKxn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gDrP4Cr0
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD27VH2573192
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:07:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RsX5I5WH01aygnXcbdN1IydgaBbZLs47kJUGVszt3ZM=; b=lCJ2NKxndZiYFHJQ
	G8pTq3BQIh2V6YqXMrjOPVCrKQdvOyzgc7TZ/gvatYHtbZIZaT/ZH9cTH99GMV+f
	Vvd2tqUQDhuuN6u3hJArIKqkDs2CfzhvR/Vlo4IpFsj0R30EkXgK5gaHObYj++F8
	YpNxHAmzi17zf5faDd0P7mVay0KQlp52Fdi0bKQUywJaY0iCMkJCtoMi4sKvldqT
	Yk+CPg+YHE+J15U03kXIQR+IcRbW7x/BW5pY/D8oMkZef4ZlrfNWnZnC8TlAv4Y9
	jkb8vQR0YnQeOKGUO3UfHQ8HJMh36B1zOSTftJfLAVpP6aJZ1uZmSj6Cc073txv7
	hu4KTQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy42u6v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:07:07 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso2099671cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797350826; x=1797955626; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RsX5I5WH01aygnXcbdN1IydgaBbZLs47kJUGVszt3ZM=;
        b=gDrP4Cr0KYMhMwAC6k0oR5BG9Y6GYEx2JxbMTwFc0LiUskAEU9J0dOeF25Fz9Owg9m
         V+QmnTKyhP76z0W4fHEvNdlUEldz+ipYax1nPB4mYO+lSolXdzg9SyXxrlmS0eho73p4
         8ppJf/Q7dKnr8d55TGNHfjoLwehrqt7mQgVkvgHyDtNnGu1DkRLMt/R7Ky7YQ8I9NYOz
         /ZvalKKvtDJuSKhiJ9p3n6ZfrkuHCCk4utmCF3vvHM5xcmvFbABT1hhYD5sKkKu5xes2
         waziLIl/wa0Nyp3W2cW5euKmZVO2dpXbF1G7pgKaMpdcm0wW+uoBpiygefLTR3FFXsav
         eptw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350826; x=1797955626;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RsX5I5WH01aygnXcbdN1IydgaBbZLs47kJUGVszt3ZM=;
        b=za07Ls/zXlVzNMbDY3M8SKUx12PdUHj+yyaWcPcL3vel5GaWeRqfcy3YIdnsDq+Fbz
         /ebqQ6LmSgQUKqY08yFTAS2EtXOd2h8vlzGj4Cstfd8/j6u1gZV783b8OftTieNUTnnc
         WvbTr+Gg7U0Fgh9w9ZhlC+Th8D9yL8bV+4NAT1I0JULlivDxtKRJrRg6Q+dvdi+0Y7Ra
         wm6YxzQZst4khIj+vhJwHsAha4F0RkD8495FIQRWlQvzRHW6rKH48o88b0OQNP2riAXK
         SNmYyX8dnVqwzLnMguEuI5hkn9fZlPrpLa4rFIQokMF5PE3BQdih6xWBRRqrZKfYzRxW
         hZOQ==
X-Forwarded-Encrypted: i=1; AL+hErHhDWdAY0ztYbl6I+J97nWjk2huIfFAdbOn0bnRCbosyAnn41gn6Up6UUTpJdt0fwRRzVx8+6vJB3WiQcY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEh81Y+LX52Qj1nWu3KMxUa1FqBqlEKq+mC/A2jDqrWZtqoZh6x
	hma7TGvMwufrx32wNtSly4kXEtaxnAdQTG5v3NtyGgR92yTdFwA9Pz5vdSQCs8nRdiZ+hSRQFND
	JZ48a+gzSZg+zgGXwPet+mVuK/HPftTfl8rnC8yJkY0gy0sdepxAW7H6Jbzzn1b5BCCyWFj9zwY
	8=
X-Gm-Gg: AZFdTZcFBhsJtb64VQqh2kMiLk1ZmNIQFWzEBDZSRhsrUvFZUxR1V6p4v91PYzSxQ2S
	1gwwqf1uUrFK9h4Eg8uiGAurm52ELzxGOes2UAWfVgjZ8VQndHhPWGkwp9Gy3RnbQNi/+cKvLum
	QZ4sS4W8IZzUAuyL/5ZaVRW2nGLrq9bi7q0vxHENcKJzXZBh2EwdHjgSEWN3FbL8556z0PeZTKo
	J3xT8Bb95vkuU/aZML8f4DlrewjH0XLaMRDSYOQxyqS8KVHMD865X3KGHcgtK33rfxASLleDzY/
	cHhP2mBPZPJI7T2HE8vdeoUjGwk8Wwz6WYJs4HI/NBmYzfpPrWf6G1vSEllfzH/FKTXQJSAo5SX
	oAJckyHeNTYtXHMR7cq00DqRYMiMmrdlrcM1uAhcMXsbfqC1c23Z6UOz6C2adptaQos6OpSs=
X-Received: by 2002:a05:6214:2589:b0:921:de0b:11b1 with SMTP id 6a1803df08f44-9242362f6famr60596316d6.0.1797350826302;
        Tue, 15 Dec 2026 08:07:06 -0800 (PST)
X-Received: by 2002:a05:6102:a20f:10b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7dbbf341aedmr1067591137.3.1797350464563;
        Tue, 15 Dec 2026 08:01:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805f0f282sm854189a12.23.2026.12.15.08.01.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:01:03 -0800 (PST)
Message-ID: <a7a6f38c-17cb-4ac7-a54d-ce2b8baf4d7d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:01:01 +0100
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
Subject: Re: [PATCH] soc: qcom: wcnss_ctrl: validate packet length before
 reading header
To: Juntao Hu <hujt25@mail2.sysu.edu.cn>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261215155957.95877-1-hujt25@mail2.sysu.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215155957.95877-1-hujt25@mail2.sysu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b2165ab cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=o_oXbkabq4FJkw2IoRIA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: EEbPB2UpgCebVSf95V0ny1AA_wOX6N_V
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NCBTYWx0ZWRfX8SSbloxD2PzX
 qe9YAUXp+wlkN5k+Ix6AYW1PZPhNA64nG1+y0mE9lNWkh0siXxQsY9N/i8pVwI2z4X8oBg2QFJF
 O78Jdj2CBBrk+T/z5TsJki5Xa402rI2oxmQIj1ccMelXU8wOpTqMd3e6FfjtoQh4aLrtRgGIVlh
 lBiAdFVjfX8NGnoc0ixF+dLzSAKRv6sonduaMSJ+YFXfe3/DevsX7zUAR5SmnYuqrNr/R6APNKJ
 bMvNJvjrusZok6Jxgcvp37znWucNSL+eQdFw3i1XjF/DpBM7bq+6sfHpvye2O6aS5q/7X24pTaX
 u/SIRhlwsFmi2lD0g1z0tyRJ7s4djX+DEdCeCwAdRfnJy/VJTbuVMn1q3BLLIb0AHF2GUhZOPV7
 0XXVJioS9s96pLsaqIa6mPnuAM9y5N3T5OUsOBYGFaHtlkTwP0wi/G+WSJwi00k5kywUoTEV6Wx
 1QvIdxLtMaO4CKR58Zg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NCBTYWx0ZWRfXxxYt/PFr/UfC
 tkh2awbjMq8DwBULbphYYYv1X0e3IY8K/iwEbL45QpqUfcaKlAyw//BKRTV66hGQtaS0lfQJaPz
 y05xv0Kv6KN5d4YYjjZxmQ36FXz5YKA=
X-Proofpoint-GUID: EEbPB2UpgCebVSf95V0ny1AA_wOX6N_V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150064

On 12/15/26 4:59 PM, Juntao Hu wrote:
> In wcnss_ctrl_smd_callback(), hdr->type is dereferenced before verifying
> that the incoming RPMsg buffer contains at least sizeof(*hdr) bytes. A
> truncated packet from the remote WCNSS coprocessor causes a slab
> out-of-bounds read.
> 
> Return -EINVAL if count is smaller than sizeof(*hdr).
> 
> Fixes: ea7a1f275cf0 ("soc: qcom: Introduce WCNSS_CTRL SMD client")
> Cc: stable@vger.kernel.org
> Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
> ---

Someone else sent a patch like this the other week already

Konrad
