Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055304;
	b=l2Tnuq1vKUobZRDQafMl1C3vVqv0d1zeOc63caiJakMAUTjCnc8daKVoJYpgexOKnRvF
	 HaDSEw4ygwxVSilcnoLmgmGsIKNJmXhfkuwEk6UU5/MpLo1z4IgjOMv30Mc04raLO4S/B
	 c6ECWHsCMqN3aZ8Rfi1pQucarN5QEJDr6CDJeiiFRp462GCCrfS3Dgn+MPGcZiC89pQXp
	 CjjT4CVBFCc1u7r4xMhZ+Bd3FAcoPnM4A1bINHucUN6mhZ6EkdwcbCG6Xik3y8iHK/+XL
	 OwBOr+G83GuktUVwthNHYm06zVswzSzYP+pxGkMuqoZVgU6O0lYObFhusqvgTbexEtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055304;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fQL6m7i/PxMlqS3qqisdKOnAp0bFGbcD/N1BzLfasj8=;
	b=OzzT6yvcjkUWhCwx5QWlMBOmWHijLjr/DWc5dg0tzEBoD1lcqGSzY1sMXZYJmre8j9uv
	 oeh/v+Un+KoVAKrtdx8USvsXTcaq1JMLxmjiNvXFkSBBns3/5BHW7wxaI6L+snbKCzOR1
	 bNO2EB+3d8qMN3jWrkCNM0/rXxAYtkTwvZMmSaYrAQPW1JLkNlGsPWA2Ry7Xv+RT7TB+c
	 kaBNgtPL6AO3K9aTom49wrFP0+B72y9Ct7FnWxr664lEXojHobJl8RG9RA/wFlkWS6Z0e
	 pseUV6Yk98CyDVbChX7cRN8SQjKiqES+144ke3Isgz+WU6XPNJorurU8pHiKtH89I6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ODmdWE1v;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IhqLxtLT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF96B606A332
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF96B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ODmdWE1v;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IhqLxtLT
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjvNv3116362
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fQL6m7i/PxMlqS3qqisdKOnAp0bFGbcD/N1BzLfasj8=; b=ODmdWE1vdPEuQT+L
	gQRXJprCpOT4sX+YdNUKA+sR01VLDnYE93ZXFtR8i6WKY5KHafy+GCEgAJKOBo5q
	UOY5VwvqZkWtWcK7c90329k5AZIbowDEOXbNzKG/j68/VZVn6FIzn2iK3kSVP3/F
	o0fzgkmQevTPyzsc5n2X9v6sffLNtM//kuRlNx67l8K0HyS+2ADwMBSbh3b4AmPH
	ABqOCR1z75rj9d2uMAzNp5QifNT3g9ZhGP3RdFUveXHE1QW/7QBqE+juIn9cLZDE
	MRG3dtRKagFztpxaFtdR6P2ozOgbEyVOJFAGtIGMOSv9hEGfyZUDuQVlze+85jng
	zKhpIg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndsvsc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:01 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b8cef34b43so11657991b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:15:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055301; cv=none;
        d=google.com; s=arc-20260327;
        b=eBnq9U2TsUSJ1c1318KUsvQB+UzkZtnyPiwTNgqgkcyFW57AD3Von5vfZpWpK7lrta
         ZaIauSN7ZsezHhE/m7CK7xiLe+kt2JgtJG2KMGsWrGYUjhnrmKjEgZuSo7T8thwhYY2k
         Fg4lk3Q5sAlCeJcKlYpGv/PXaLlkV9gHjte6iNud1eCruO4Z9GLymdzCGY66+OW2fgUN
         1HoTlPOuToerCHo2Xp7oH2SinTk63rSV5IVx6OMMrGpHwFKQAbHcMbXUIexQm4pC2xlY
         ETToOkDGpGM6UAG+gJKeuUyUBx1Ctat7V0nizKQegUCazqHJ7jg65kA7TaFE6CmSj7El
         jIkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fQL6m7i/PxMlqS3qqisdKOnAp0bFGbcD/N1BzLfasj8=;
        fh=CEgJmN/aCc8/iPGJXMwYHl6309e1ZR3W5gRwYvs049o=;
        b=s7+YIVaFAMG+q5aVg+ucZ7RWgdNv1VVwKEf4enc1Lc4vddZ60KvZM8oIY8ueAI1dau
         aeSscEWaEGyYjuBS/Kj00rAnM7Et4XHfDRkqNE7LEMirQ085LUAMNx04EGwjGNFWuxxf
         pJ4oq7PS2OkP6WmY0WHgG/ST8xIexiM5RYs/k6wk/O0397I0b1NDA4vKdPBjfCpyfJ8G
         m0QPZ8gW+Rpy/g4h6gJuOBJl/rAwviKJf7ossqd3zLw6Zfji1i0QrsuTMyOvW3Zc6Frh
         imSGyUT3y6dLVsMYXSVQm9I2FKpPwyBWbIQW9KbFYC4BEAmtTUA4PyjoNH0MTgrRnVXu
         Pb8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055301; x=1796660101; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fQL6m7i/PxMlqS3qqisdKOnAp0bFGbcD/N1BzLfasj8=;
        b=IhqLxtLTKg2BMIBn6/431zlOE8Wh7vwFuoF+SsYlfa862VN0zqFj3QcCp1Rkq2lCgM
         yx3HdACfQkDPxtaJrVH26JZwbwQHVILcvOgtwwP91kAoPo7oU16DEk/FEgkSv1nx5EC+
         VicW8+d5Matvg+tgkjDj55bJRnZRKkcGaO2q33+qtiatXJru+76gwUQM4Tp43FWpJWAS
         MaBoXr4kY3EPeHgQCRxlX1KvABvkNx0H7nKu4f5eggHwEUKF02+zdmrWxWXpQ5g5lX2a
         fd+l0eKvjJUj997pdkrdFkoY7HqMGq+bBDHA3i4T3MUhgPCDejyHmu7xwNjZSoOz/5eE
         MSxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055301; x=1796660101;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fQL6m7i/PxMlqS3qqisdKOnAp0bFGbcD/N1BzLfasj8=;
        b=2RPjZCHIkZTfzcHMY3eB5LkdQZqUPqahgilCgJI4R+I+QPpBtniKj9k+1TdGd62T/E
         MHkPQMn0TQYkhaQXVEFYTCbeoeX7JY+VBWTbUV3cp1DXYyR3L6PdxfsJu4hoxpnGIZ/7
         H4r9t98BYmxsmjxxjHsFkyxVHdoEie6Qh1SJaLdlLJlcfbEFpshJrORkNozbOLHaN4Th
         YmVC/AqLcgrVclqrWaebfd1yfexETBy7yIOamU2QV8JVAoL4x5tUBQGH9uc4ZedcpZvJ
         zBLj0lF6Abr4ZDVuRVtGIlAXvHw4z/tpGxbMEOp6hx6TgYvHtHF6hQMYJXaDPqa/gB8f
         Ww+A==
X-Forwarded-Encrypted: i=1; AL+hErEVi4RLapvBQpg5bY/ZS6capXc9KtAV/kIAJVL3JISkesEJySvlp8vhnyXaASKWoNUDYMTN0R1wZQTWA/k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fBv0PZDij8wy5d8fV9S2r4HTnf6pwtmz4L54ZYa4ixEUcufqA
	qz60TwUbBfunQnLWVTwfCKp1/ru7tB0vIh951SYhmv9Ytdg/lirHe95w1lmKTwuCUMcj3SrNOqm
	vIQXPrT0nA1mY0k11SNhtKbW5I9Gc8ZS/9tT8WrQgqtKgNqXTmHK5bi4a7967oUaow8jm4EckO2
	eFQ1udUl9q32QBePoF7Ooc0KZ9BfY7qozrx5iWfklCpw==
X-Gm-Gg: AZFdTZe8VVylXGd9nJaAgHML2tE3z7GICoTFH5NjMYHs7IiO2C4zmVzsx0l+uzjMcV8
	9qO9B0dscuZUhGrLK4gIqzDkOLO56z4rG/FfavztAkXaoSUPVV7y0r+V4uV8wV/3bleIvzxcjlU
	Tf5HjVdCYrR5yiKN8WXkCUYn0ous77vmZV7Op/9gHTrkIZxxLTzik2/RnWFQ==
X-Received: by 2002:a05:6a00:a512:20b0:8c9:1024:457b with SMTP id d2e1a72fcca58-8c9102446b2mr25796756b3a.57.1796055300519;
        Mon, 30 Nov 2026 08:15:00 -0800 (PST)
X-Received: by 2002:a05:6a00:a512:20b0:8c9:1024:457b with SMTP id
 d2e1a72fcca58-8c9102446b2mr25796730b3a.57.1796055300041; Mon, 30 Nov 2026
 08:15:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261109153510.7161-1-hjf3108@gmail.com>
In-Reply-To: <20261109153510.7161-1-hjf3108@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:14:48 +0100
X-Gm-Features: Aa3M54otLssAxpxHgiZ3Rz2x58-sK8iihEykRlvYj5W53AC5FDpi4JiT7RbSWTs
Message-ID: <CAPx+jO-KfnLaJUN1m025CZpLh5CfHbQPTeY4uLqDMj95SYN49g@mail.gmail.com>
Subject: Re: [PATCH 0/5] memstick: fixes for mspro_block and ms_block
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Maxim Levitsky <maximlevitsky@gmail.com>,
        Alex Dubov <oakad@yahoo.com>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0da105 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=pGLkceISAAAA:8 a=ajcDkeojLPdPlX5bLD8A:9
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: wfdFVc8LNGWmmhr5NvKPJoRYYD7FCMjB
X-Proofpoint-ORIG-GUID: wfdFVc8LNGWmmhr5NvKPJoRYYD7FCMjB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfXyBCVOvHzDlT9
 Yu7FPvYCRCRLS4ozoescX1KsG9Q/Utr9CiLXbrbbFSi1qGoSfk41Ob2pA8SaDHFedTy98tt3lw8
 AvRMTRfHts8mfIJCMoBmDp6K5vL8MIA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX05QEjxgM0lA6
 8GydO5sDTlhmuNr8Lu/9UPqxySB8IjdWgOHFwMXC/GUM1niD9BfzmQmLl6IA2w0njtq7QEp43XQ
 Q4jm315q98MRaR8RIzr0eFChO2NMiuxOxuuB9GHziauI+3Sg5vGaA6O9bAvNM/I5KXdxfr+ROSF
 XJvqSwx2TpHNEXQmnf5Gdh/sQUYed0XX5ZpBXvvyBZIh12crKY6EAardLJEmdokfLtMDybwoxNv
 ZA3AcKmWij77rhVuvIjhpXL2BYpDkGFwPyul1Y9tOfe3vGkGClR78JDgtu/TD1u5CMFMP7SEHDM
 jD5MjHcrfV8KOdKJ7GT3E7/doukP7N+lCUgCRXBkxY9G2FiK/2+w2dxJP6Nv7IROkeS6IcnLu6v
 ZMyXpJPDk8UHeruIyqih+T2b67Eduna3nAsDjBKu3ytf1vv79H8UuJLvFe3aVdE7D2ysolNWqFN
 i3t1KWxpRJh4Vv5tx5Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300064

On Mon, Nov 9, 2026 at 4:35=E2=80=AFPM Ho Jie Feng <hjf3108@gmail.com> wrot=
e:
>
> This series fixes bugs that I found in the memstick core while writing
> the bcm577x5_ms host driver for the Broadcom BCM57765/57785 card reader.
>
> Some of these bugs were really rare, so I used Claude to automatically
> fuzz access patterns/events to reproduce some of these issues.
>
> Should I put this with Cc: stable?
>
> Ho Jie Feng (5):
>   memstick: mspro_block: don't hand a finished request back to the host
>   memstick: mspro_block: wait for running dispatches in
>     mspro_block_stop()
>   memstick: ms_block: don't erase the old block of an unmapped LBA
>   memstick: ms_block: keep the power off during a full msb_reset()
>   memstick: ms_block: add the missing newline to the parallel switch
>     error
>
>  drivers/memstick/core/ms_block.c    | 11 ++++++++---
>  drivers/memstick/core/mspro_block.c |  9 ++++++---
>  2 files changed, 14 insertions(+), 6 deletions(-)
>
>
> base-commit: 461294b587f6fa5bb17d5856e4404b67d666086d
> --
> 2.56.0
>

Patch 1->3 applied for fixes and by adding stable tags, thanks!

Deferring patch 4-5 for a new version.

Kind regards
Uffe
