Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797255261;
	b=dqxX5crusPmpVW+i0AVF2yySrRgu+FGxnwptzWamGAlvRqcc7s4XMCq2Hytyzx1mZra7
	 k6Xm/sBIWJ1Nrg0HYPpVKP8n0kiwNFYm8w8IwkJ14gpJJIn0/d84dW38EPCnuWDeZJbvO
	 tSyWfLLhqpOQDFEDE0WLbWDjOelrcW99ZIqqSDmyQreihCLoJuFCJbS9f2STqYa1nQZs7
	 GOf+uRQT5jBKD3Swz/qZ2YOFGwVeRK4sAl4Zwmv/Ay9HUyF2pL61SoAT8ItcNI/vLqfwz
	 +Sy2ugSig+15g9qIfrSnTZTiOpgZEYpTA7AXV5wovroSf9r2FHhxCHs74T//PEzVMCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255261;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uHHVaP5x4mfrEXmg/orW7RAIbYYOHA9xJDxU+OfF80I=;
	b=SobVNiKfcsnaLl47U/7DWGFT/gDSBRuSV4UDnDCmJMJZybt/YIwsgCyYYZQwfgWLMKkC
	 kk8QyYpHY27VTLIsAgToYOE+ncILo4/QsRdYJEl/I0EG/C3h1gCjWLYXy3vP4Gk89VbAL
	 xRLXeKxsqmFXBgT0mtUhISvgEjj3ltCNIF6NhemSrLZT00M/rNwzNB7W31NTnypu+LaCa
	 PYRVcT9ahuRdWl9pgwbgG6tbJp+XyGclRaGx8DnNM7FZOGQcao7QmlDWY9xT3l8mh+V41
	 QOUzqixEtEsUKq2zwU90DUzAoTszbN3wuMcpmvNzRkpfvHV1Y2ln/NnMq8L9moY+XyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="WLntJ5/u";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TNHbWbzX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA477606A330
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA477606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WLntJ5/u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TNHbWbzX
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHDZZ1586939
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:34:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uHHVaP5x4mfrEXmg/orW7RAIbYYOHA9xJDxU+OfF80I=; b=WLntJ5/ux8sGSWSy
	aS/3nA/dAh5CzMC+SBdYc5/XW1yCHDhyTWaQtNYpT2hC83nuB4ivHKBgCQk53fuR
	/LrkcWzbF/DVaolO38ELZLyQsPmSX8PsraddouLi9gUkXPLrC1yLBukvOzlF4kmp
	POdFd8Hnc7yidf5pIXYS8qL04UdQ0njMsmY+By2w62TvgO+QqWhjHBAp1NwQbNmo
	Fq3lCXE5bJkYIYiEz87q4ZHV7L/u9dFCA1matfDALknS6QGNZQlCBL6WsvgZ9fS6
	SY7pCKla0Yn9yZXTJwDnri6wPn6veRXe3qGA2T8jjbTd7aegtFLy2BehHPLGq56+
	jB27Pg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje988r6y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:34:13 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9308eafb465so855613285a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:34:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797255252; cv=none;
        d=google.com; s=arc-20260327;
        b=pvwRDmSjHqySmtuT8IinrLaAXTHD+5dh9L9GQwpZ8ddDWxoM3wQP1Htj7obimhQTCQ
         8tPW8UWW7HnwhW4Ki5yQUdCJeBkQr2/0LNMXYltxzSjmNQ8sfl0aaf1fl5xUN7a/iton
         ttfrVcB3mPpCQ85KPAKurtEFO5unl5Q+m9A/Hcwo0+amFynoE+eqiCNEYnXBTY0t3hxR
         D23DNPk2142K4N5DbKBFQn3dSOg0EeRFu44Q74B9DSKaXh6ULSMTT0vTKeo4+YzHkjH8
         X+sXvF2h9dsYgB65r+zD9ucKBeUsxV3Ald5pJWpqmz3sTypCAsJK4o1t9jkxpCJvD6ak
         V42g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uHHVaP5x4mfrEXmg/orW7RAIbYYOHA9xJDxU+OfF80I=;
        fh=v3fI2Sw06WLIeOFQqnNdC13efadYye27xXz5shFoaiU=;
        b=lwdUziS95VnsQmVdDMnh3h1VqfUtvBzN1zw1+jFO5XHZmDXi7HiLlFyhqNExHO8/fe
         MRm4VQaxqFcLXDQIkLrkltyX4Fzx3/wMvuHAnWepTDJNCzVWG005hbHJtI71I/mQwMDV
         YWJ55gkptq7JDsTs9YhoCKxh8+XRG4sTgiGrjMJay6Af0dbEq26z9TMgXpgQdhE18hjH
         tVPfLXnapR+cyaa1b002MdRIxPaZv2Eqo28Ff9i3MgZQke4tiDrOgWVnyjslhxkHclSO
         7DNfi0weAaL7F6OvUS5oJMnvNQQorCzox35T6tMKauKvsIxuw0IS3zuDRtD/VhYFBL6r
         zXzw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797255252; x=1797860052; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uHHVaP5x4mfrEXmg/orW7RAIbYYOHA9xJDxU+OfF80I=;
        b=TNHbWbzX2Hpcs+EGSOB5lq9iDwcbqmjMCPnc8TjTiJaQfvjTDogg2Ev5A+q3i+LJhJ
         YqrSk/lPiJJ1z9qlAV4uiAJPj2sVIm0ak3qNvwT2xOEEO8NXXNDyPhw3Z2nLXnqGnbQZ
         mGrH71clIjmfeIVXQjBz5p8iuUkWUT2cY206lVSIHIlL3QfByd6jhnrGxeULoRzpBIkW
         pin2aMSXE2WKL9wJv1WHMjOYKEWTwF8OZ5zyuph/47NshNVM/yLYy3PpRzxmut684NWd
         KNIo7uvUZ1AQt8hbQXErespv2cRdPwvb9YlfyL73E51bnuSF2FBRHUp8qpAq9PCfLgtb
         TI7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255252; x=1797860052;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uHHVaP5x4mfrEXmg/orW7RAIbYYOHA9xJDxU+OfF80I=;
        b=yX1lXMWZ3hrjTTsxCNJzkYG2rBkYsr7Db0GnqoF/TVH/YjSPcAiwAUbFyE9TY22T6+
         Zf4NsO5X0xp8ceaLWM4KhoFzg/mvjJIfpC+mE45xN9jpTuIdqmdR3ZotxBmsxee/lxc5
         Gf/5KzbSbQDyHsg+VUIPKR2v7DkWd3stWGEIjz94SwvrpQ8AxKvM8lXW7u4d+88I/sgS
         YaBLGCKY0xj5SATMZCtoWsQS2898Aj0l6JnPxO2Ey3EwdBn1pFYT6GiXwcieU3m/m1ge
         GMMqYGFHzQu72mq19BPQSLvGjQ7JDo7yZuRdYWM+ZrhQlK64YZaqS6zkJ5Uq5LimfFaf
         IJ/g==
X-Forwarded-Encrypted: i=1; AL+hErHoZrWqQoQ4kz57+I9pK9SwzOdkP50G0kppcgNuuJ60uDrIp1a7Tc9nU1cmDhRGf82/OhsvmNeN9iKqRnc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KFPUqBc68ueh+joBXxkAku6YU71/TZIfA2kKBaQ6mA/NDhzTq
	5gath3tA24DLsTtLcs7UDYgJSIVFuHNLvQfKhXWTMVvc+x9fpar77ol31NkgoBxqcceGgjpn6ec
	ioG5j92ybodFAsT+2uEF+tgDmFjwQ1deXpWIvBRFmvhmsfQP9BTTsW1QjRag64gi4Kx2HWWsyvZ
	ofcL0APb2rDuyVGC9D6/AjIaI2xjpe8tunanpBaxsY0A==
X-Gm-Gg: AZFdTZd53H9EubjIQ8id+trMH+twVVZaekC81w8S5RUl4pHJOTAmzFHL5V6dSJcyqy8
	+j65cqFekCJGs+AxKs5s+tjTe5N4+ExHPz4jlUop2F72vGqicclffQYIrVeb4PA7o/5Y40m2G5s
	umVQbcGYsyX9j+zku7jC1lyY8zMl/5BA14IzQNBiVsdQtxdThEnXK/8UBfBdqNb2294Kzv9Z3qo
	+0r1jsTk400QbuZBLlpgFOdBSu/50o7z+T+jbTh9rtN7zbRhIGMbGVZGXj0qTmFJiXQmQUv9b9+
	xYk96tghYB9F5UjnX/sYN/rLg/XMsgm9qoUvTg4=
X-Received: by 2002:a05:620a:2ad8:b0:94b:3ed7:1ffa with SMTP id af79cd13be357-94b3ed72709mr804921685a.51.1797255252331;
        Mon, 14 Dec 2026 05:34:12 -0800 (PST)
X-Received: by 2002:a05:620a:2ad8:b0:94b:3ed7:1ffa with SMTP id
 af79cd13be357-94b3ed72709mr804917585a.51.1797255251895; Mon, 14 Dec 2026
 05:34:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com> <DNKD8O8YBEAE.1P53T18JJ5ZQM@fairphone.com>
In-Reply-To: <DNKD8O8YBEAE.1P53T18JJ5ZQM@fairphone.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:34:00 +0100
X-Gm-Features: Aa3M54ok07u6XrXxNkYvTSSUc5FWS_-Y3_BosVW0YNU0IcYbiVmBpqxZPNfzYyw
Message-ID: <CAFEp6-0dYU+oMYhzxE3_cXfw9jH50jXi6TqwMF6GnX6jXVSEEw@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: Use contiguous DMA buffers
To: Luca Weiss <luca.weiss@fairphone.com>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        David Heidelberg <david@ixit.cz>,
        Allan Siriani <allan@fatecpompeia.edu.br>
Cc: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b1ff055 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=40pjNWuwAAAA:8 a=NEAV23lmAAAA:8
 a=YAyIRdgMAAAA:8 a=6H0WHjuAAAAA:8 a=mk_zdDD1Y3Vk6S99NqsA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=coQwfJANHVg1YNGTr4By:22 a=o1rO4XtwZBNj6n05oSJ_:22
 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-GUID: IF0TkW7liQaL2Ivn1wTC4V-AJm6yqZHf
X-Proofpoint-ORIG-GUID: IF0TkW7liQaL2Ivn1wTC4V-AJm6yqZHf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX6opDDhw8p8yd
 Lcb4TiD+2ZIjBErB4P3mS2xkaYc7KKcOrqas8+7zlMj3bM8YmgS1nYsapm1WOnVg987TIqBhX+n
 41ULUJFDZvF9s9YLIW2UsW5JJ+flhw/cwoNZAhmJa2BlMZX/46TJag/WmtdmLe0nXCe/xNi0GmB
 3XyqMaDbLwGwIGdd32HB1Z5ulrtQ4L2+/5Dt8U3MxlCV43beHPNF5ce/JBp7rrbo11BFy+37Q8F
 hpzXjhexiEa2QxlYhNPW33jt8wQV1VaSD4i4c3AkcpJsPXgfYhL1Sks6G/WKQDv6CfEmE64Y5RW
 lhnAftN2aNNEIbC6pAy8+syZFZyOyrhX4LPUrvl904sgKnardL+BQ4buZBq0FQwHcm+KKbCf39+
 md4BvGCWwVw7l1p2LexvgKp+KhU7lL/j7roSFu9v1hemCa30n8KbXJXZXGKFbxM0syhOf8896Wz
 xKeQ92SBmqIqr8j+Fyg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX+exWWlgn2nui
 rDzOS54PRQZnzcCCVmhIYRKFwOw6Xfz6t/vH1/eUm+6HMK8zQlPi/4twih9W+XZpMQYoitVGfoY
 ClTyrQK5W4T1BV3dbPgUFkS5rPspog0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140053

Hi Luca, David, Allan, Bryan.

On Mon, Dec 14, 2026 at 10:59=E2=80=AFAM Luca Weiss <luca.weiss@fairphone.c=
om> wrote:

> Funnily enough, most of this commit is what I've had for msm8974 in 2022
>
> https://lore.kernel.org/linux-arm-msm/20220522162802.208275-15-luca@z3ntu=
.xyz/
>
> To quote myself from then why this change:
> > Taking a photo without this works but is offset and doing weird stuff.

Thanks, that's interesting, this is kind of expected as we don't
support non-contig/segmented buffers. So I guess the write engine was
writing some lines at the wrong location/offset.
This is also why I'm not super comfortable with reverting back to the
old behavior.

If anyone wants to try this kernel change (allow_cache_hints):
https://github.com/loicpoulain/linux/commit/19228c3d9c57a21928b7073a1957fc4=
a34df9ece

Along non-coherent series support for libcamera/softisp:
https://lists.libcamera.org/pipermail/libcamera-devel/2026-December/064440.=
html

That would be super helpful, it should fix the performance issue
(non-cached buffer) we have with contig buffers.

Regards,
Loic
