Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347834;
	b=zgwPvk316JucUFCvofV+wYNnmGFWRV810S8UqBwZiMYzf5+nwsxE9qhddK5mJU7MDyv8
	 qijy1SD7naFFuZiu4rrf4qJGkzGj/I5wDc23KO6ZVDGbTngGrLF3V6P3A/kD8L9WWiCHr
	 1bo5amsf2eQ8iuCVwh650KUALhHWOjwINxE6rv87E5QPvQL9ZtLrP9FkqyRpZQrhzzp7j
	 g+JR4U9RUPaQB3xw+0H/GEop0pjoskqRkP/1XlPr3Ecjn4pzW1sdnjCY5ztbYZ80JL6Hk
	 dZvb5X794SIsv4I0V7sL5D2bQ2PdM6q/Xl1O8Y3l9fseIuw4OknIsYlv96m+c6+WCVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347834;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8Og4qc1S6neMSEsdREDgq19CCPkMu1VB1pTpi+8ilXo=;
	b=iIvbmByxblnpkS/p9cJzN9bQBazoFVDtL2JOwyvicBGi5y6bfzwvSB1QdzZ0rTZIGAaU
	 znX3x/0aJBUJZfMB+8S25mDUyuyl+KpjUjjHv9CnpEB2dFofNVijl9Yge3KtdY7y6BB5+
	 p+uynat3XSlRzKIvxEFFh37mOhIVYvq5PYIzLzqxUxMN/XhZKPZvOxXNQsG1Y0tSD2/hw
	 zm/t/QjSzrz0qO8UGZ1RUu8cOjL7n2049InXLrFzlMNSl81LIQKKaaEg5iYl4rG0rFTX1
	 CDO9ZodoDB33YXGKKCG77XoWaLjUOSUJy+4fPLuHI1Df2putm0LJxfHzAvjba2fe4SQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qrl9H3qT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cYo4HAIw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68F7606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B68F7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qrl9H3qT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cYo4HAIw
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1qCN469255
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:17:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8Og4qc1S6neMSEsdREDgq19CCPkMu1VB1pTpi+8ilXo=; b=Qrl9H3qT/Hss/6Ik
	/Q/aSQfePxkrvi1671Oc5nUJFimsCGqlQuBupaHCEOiGBzdE/rRV3Z4XSfpXRP4+
	QP8Ba8245S7a0/KP+WJeazT6RgO44u7ATwPZGkaHJAZcYMysq9Y60nruUetAVCiC
	UlqO7/hSwqyzV+xM6LZIHGJTHIJ7ZFZU3m0nydHJKHK1pajXfhzPSDotMF2lQ+9q
	NOMP9WU1B1fm0KqBskjQhxy97sb81gI+Kn2ZfZeYiqbpu7SyTesgSJDx5GH1Ja3P
	VeQ/SInZNJFrcOtNtb7jN/2rdoAEW/zJfi3QESbTwOk+q8v990FKhAhE2oDk3cz/
	YtjNRg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgt292-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:17:12 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdd97f89731so519429a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:17:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797347832; cv=none;
        d=google.com; s=arc-20260327;
        b=JPL7v7GT3YaQ5XCo4QtpPz5/9go8m45vsVZcf0CCwGEkgOjKC9jn6Xs+oBWXF9g9Tr
         qVoAIRfL/O5scTFyNBBAVos1UH5UWLS29pH1riqUeVTaFs7Hkh1JbpHdJ/WV28kBhWJN
         Oi7Mj58M6DAUTHWZZHG9V1L6Zp89nS7xSLmTT+GLKKNXZWXkF0Tn+X4LTqb0euzg6uBr
         644+Hs6NwfJRawNtrEnZN5okkhC5DARQiB7MqIwUBk223jK+vTD8U16HtQgv/A6pcRBq
         SG6suOBA0HgBSgGNjJLMlpGrROIz460ag8xxvEyN7vsnDgMGzX7XLRItT67nPuAuWWLp
         HykQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8Og4qc1S6neMSEsdREDgq19CCPkMu1VB1pTpi+8ilXo=;
        fh=PYIEiunT0wYNZFlcNgqv/nGzwwo20suA5M+58s46Sg0=;
        b=ZKSqKd8fDwiISsmnUoSWdSpLcSo+lapyvjPZ5ayxZj5tvqe/iavBjtQOdaZ4BWE2GV
         YvRDj0n0bZep6F+nLaHk+l39BfMfn5a43xYMPzA09JDdrRbbX9tqJ/ZU/JNia5DSxkiP
         cEPlOpC5BYFIMImJxP8zVk574mmnuAA0OhnzfPHzWEfTjMDz+JMPNR6j0Xu40yANUrPp
         eO5EkKVJOkCsI4ogDLJYzjeQEM50lukuXVStseFmkSJYH2wolXkDKh1To0osUDIPSs5x
         4TJ78Kykd4NZdOrcRwc+ecKugwhgTgfqHzk96CJc+XTENDWYcty8rR7URuURp8RyOXZK
         dkEA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347832; x=1797952632; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8Og4qc1S6neMSEsdREDgq19CCPkMu1VB1pTpi+8ilXo=;
        b=cYo4HAIwPPl6aPQQssbA6QarfT2XuMez7YCP92ZMG9vRuvxG+L3twEeao29jBW8R8/
         GL3nxFr0Fry4cHBMji8f7M0ju5POEuLgBlId1FcuoCC2h4lK43lM0zxHpkOAZOIPZr7O
         lw0vhY1JRQcU6+Mo5hberZ6+J9C3+Sl6HUWIi7BggbjI+oWiFWYuGZqsjpuKFPySBBxu
         WRH4YQ/yULhuQ7mYeJl/F/rD9Avh9Ljt3hvazcUl1ocGBqrOl8dGMkt7OLkRmBHSAIvp
         yoiVSnGJ5hQO0lmrGQM2EkNqTRgxApwFcxjrNTBNCP7q/C1eO8vdFff5+KW59V8tXiH4
         bizg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347832; x=1797952632;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8Og4qc1S6neMSEsdREDgq19CCPkMu1VB1pTpi+8ilXo=;
        b=gdJvNuwpKQHdbPYK2UOcEOw3AUdVyVfzW04i4B0RtH8podZ+2ew6AzGDp2zxJeMXNj
         DVdhT2oyb6zfLnPyZ9VRF0xEJd70RAMiiJyadJOsqFbwtHmteacmbqwNjKK8tFp4K85y
         AS0WljGmbVjUxE1exVIqH2S6CrDItFQKtyoCfQ5wkf+vbabcqEENPjzq6xCtp2tuPIO+
         G5nAu+TSYIpz6PxsUpIi12GaDTT/UfBtiOn0/vOnaxah9lldcSiPsJpqFSo4BhnLqm3n
         94j0Dj5qi4kRjjjMX45kO4M8ueH6KQHrd8gU7qvM/Yh8UxZRdBJqqrdo+gZIa+Q5fMq3
         ex0A==
X-Forwarded-Encrypted: i=1; AL+hErHeYr8PwuMBg4tGJXxQziozFoUqsyxaXk1f4Dk1Ln+/OOA/dAQwDUSyMkzk3Yq9e6byIQ06xV+6fg8WqRk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaPlIOSELf0xKGDon9aTGV58Vf+JkNq5GT13SHy5w6bxFP5RRh
	FAU76sZxA99k4kvGawxsXiyJGx08Td5FL2E5TLSI7ACfdat7jIM+EDtQe+4kre6mQukP//k3LVT
	XfAF44o7Jr4NAC/0lLT2qmYV5rWwkjwzOhruIrVbFB0jqYUdgJ3x7F+xmvem6E0zjQZ8Auvz/qr
	9W9/TNG9OweJW24CCt0i4iY6sUHiJUJstI7ATgFWoK2g==
X-Gm-Gg: AZFdTZdOWvFUxiAgi352JMXnodUm2DHeab8Au0QzaVv5AKHa1kZlTLDzxLEDsYqTVPl
	aOwq336iMordy2dbLNFy/rB0rL0Ftn0Ayj4hcuicXxdlaEeOl5YaHPlyb1pVW6vXEToJUcgMjsG
	DLAQwgTE+sicDY7s1juee8EzeONA5Q2mwfDhJrD7FAachV4gwrFgSuuDKIHRV3TGD/NGA7
X-Received: by 2002:a05:6a21:2c03:b0:424:f94b:5067 with SMTP id adf61e73a8af0-426e3981cb4mr1947897637.26.1797347831503;
        Tue, 15 Dec 2026 07:17:11 -0800 (PST)
X-Received: by 2002:a05:6a21:2c03:b0:424:f94b:5067 with SMTP id
 adf61e73a8af0-426e3981cb4mr1947864637.26.1797347830902; Tue, 15 Dec 2026
 07:17:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203164240.31581-1-hjf3108@gmail.com>
In-Reply-To: <20261203164240.31581-1-hjf3108@gmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:16:59 +0100
X-Gm-Features: Aa3M54rVB17_A2EdhMQ4SnbvLo_Uo6f9FRasoZrW_lH7pG1Jo7FuytF9Bmltng4
Message-ID: <CAPx+jO8v0XYXt0S3qqkcGhTWkjcmyLP+rx+0btJPodQtGAmT4w@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] memstick: fixes for mspro_block and ms_block
To: Ho Jie Feng <hjf3108@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Maxim Levitsky <maximlevitsky@gmail.com>,
        Alex Dubov <oakad@yahoo.com>, linux-mmc@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: MzG5xmBZ_i8Rcm1e6CRvQLIBKAkYBfhN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX+zeXgI/kwqT6
 qKsBcTJjBkLpRWvLTZZjDGpHuSaRMesZZN4+wGPYFd4cQENmNwdmDfmd9HGMkaFZy8qAACW7ukr
 bSell9WyLq/PzuKajIOadqr9P3/1Rhw=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b2159f8 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=09gzkfxKSoLnUtGNvuUA:9 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX/hOb9ryXLRGe
 NAn85ZZ4uoECFjZKAWuX+/dee2159KaOmjPxw7+08ijb8mqjXJR+xe1xy9GRYSuQLO5Rk9FCa6p
 qhNhIh1vt5VrVHD+4EMbGc79QQ/wOoOfBULR3CONu0cuE5gEHgPwBjkhA4E1zjWSOOS4fbhPNAU
 I21BG+9a//4pwSAPxTbriQE2YPp0I2kzOotPTu7TMmlflJMPQIENIJ702Ij+I25pILD8fap9lnr
 0qx24AC3mCOmnLjQXDhqY7ggsY3sPIgne+JJmTyRYpa6ki/Wl0HxxBruUbFcMmR/8tECShpbiP/
 21jRpz0WlyHAEjN45wEjC3cqPQn4ZsRkGNbT0gyCHg4wgPP8dNLJLlQsxqvSa30RwG34V96zYOu
 z51EvQinQYslGFwtcDhMp4AqDlkA2Ch0FAKaeMC2GBO2YoJJDr8/drczY6Rz/sYUK/4QAkBAkQ/
 JSHh1ofSm5V4g15AsUw==
X-Proofpoint-ORIG-GUID: MzG5xmBZ_i8Rcm1e6CRvQLIBKAkYBfhN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150060

On Thu, Dec 3, 2026 at 5:45=E2=80=AFPM Ho Jie Feng <hjf3108@gmail.com> wrot=
e:
>
> This series fixes bugs that I found in the memstick core while writing
> the bcm577x5_ms host driver for the Broadcom BCM57765/57785 card reader.
>
> Some of these bugs were really rare, so I used Claude to automatically
> fuzz access patterns/events to reproduce some of these issues.
>
> Changelog v2:
> - Remove patches 1-3 since they are merged
> - Add cc: stable
> - Make the power off delay a #define and unify with mspro_block
> Link to v1: https://lore.kernel.org/linux-mmc/20261109153510.7161-1-hjf31=
08@gmail.com/
>
> Ho Jie Feng (2):
>   memstick: ms_block: keep the power off during a full msb_reset()
>   memstick: ms_block: add the missing newline to the parallel switch
>     error
>
>  drivers/memstick/core/ms_block.c    | 5 ++++-
>  drivers/memstick/core/mspro_block.c | 2 +-
>  include/linux/memstick.h            | 2 ++
>  3 files changed, 7 insertions(+), 2 deletions(-)
>
>
> base-commit: 428260df6b8740cfbcbd83c6279109c996366d08
> --
> 2.56.1
>

The series applied for next, thanks!

Note that I dropped the fixes and stable tags for patch2 as I don't
think that is required.

Kind regards
Uffe
