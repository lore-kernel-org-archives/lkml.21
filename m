Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797609627;
	b=s5DqKKCqiPzzjemeXPZZ6hZl72NcqH6mNyBu6bR3eEPoLYxwoobaEMRmNjnsoKwLAdjS
	 rgd0gySyofghlQYFYOB1fzl7Mn+b+nRhnTNMO97bVi+HTC381C6IYhhUsz1jJBfEt/Ybi
	 d5TIszlapmBOHh6POMiAZ8areglSNAJZW3Kbs0sRSPu6GohTcb+5H78ooDVHZyVTvkRlH
	 3zhkr6O1gw6QXhWA9QxCHRnG6dqDKf4mECRD6KvSqrg8FkB6sLce0Htpzeh+eLr35jIAV
	 OhPsiYgSYBndh8qINMZ8fM+0y1EiUMnnAL/3L9lamApjChUuQuYSZgBlit5hNFH/Qkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609627;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=;
	b=iuEMr68A36aM6C9HP6CJVUxLHvn1Px/iiBRWX9pwYWKXafUQimpcc56L5JhQ/UIwblLk
	 /AtX6I7OCUjQfPYFFfob6eZhFRE5pev9Oeuzh+xI+yIeId4NXe/AXVB7wCpWxkQuTtPlb
	 OsCewe79LW23hTbUidkAyuXzv84zPiiRwNsqxnQw+npu+kl5pLCLjSPGaygTdgM5oExWk
	 LeoTdKac+a0v0n4bV59Gem9uu0Wh9n9MAVr19vayed7e6bIK8lTP9lx7F+t1uYXGWyphw
	 eLVAdDxbW9psApEMO0W+VSoHvHxd0XrVN8G5SFh3QiJ5BaPKzxtqjdJCbuvRPkW+irw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OtqllZ28;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D6bQtNZj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 644E9606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:00:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 644E9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OtqllZ28;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D6bQtNZj
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFu6qs1661569
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:00:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=; b=OtqllZ28QEB2j60T
	cgzgxxGz05auzQa1HF0OkBkVXS5Y3/BWq+WEOVAXw5xWyOzx9hihqOVumP6kHLCd
	Y+EUo91UYWFg7fc18Dy+NDIMsn6GN+o3g1UNJqUh/qAu+KXcAIf0H2YEzL4Gsz2w
	ZJyvLsxQ3KQS54I/ms5/KuBQ2UZA6CbFwWwPOUC4bDPTTVmhMC6LcgIVvPKWBWvP
	ajsEi1HqAvip1hO4+GdW+3D6p6++ty4DB6LOp75tzoua32AYavGACH+WJXbUcZi2
	SorRBeMzFMqeFCDZgPf1HIuMOiuegg+wDOZ0b8LAAHCdGy+j8TpDXjz9nckueZCb
	OXSZUg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn7ve014x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:00:25 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94960131b4eso449489485a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:00:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797609625; cv=none;
        d=google.com; s=arc-20260327;
        b=NrXheKWZbGbF5CFWT0VDzoTn8iFAiVgf18IVR58v3BMj5CX335BdVOrpIurb/HQ+Jn
         5D3xJPxFIefHGJuRCy7fMOi2DiadDMsF/igRjYumLwzt2TxICqa4f+tFEd3nC5/8cOh4
         lZ1ZNaC3N70t0+gEAtRyw42bj9DONEv97abUWR2EEzjIKTTkkWo4HHkL54PWVngkEOS7
         m1VaUryqOD7rqHEzDpnkL0d9SA2aFICXmmeKazp7TfO1jstOYO1CfqqNdjmkJyY5GSI1
         Hl8ydqjTp4UVMpRsj7RALTZOfT6rBB/UUtzZvbfJHvEXriR3+/FD7ugYszRsAycswrtT
         cVqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=;
        fh=MvznDFg8A9WuEZLdmREu43OII7R7ASYv7IwmhkV9aAY=;
        b=L4jLLck/PUwOOrPzVEfGOu1qocows0/9Fz4+TKN0otIx6xohq7P9MRonszRYgx8DjA
         IRtoJoqMvBWGVXBz8kO+CucEt0swbRDYZ3Vp4cuDq8fw1ynOuT3iUIE/5jmPYZgcVcM1
         0RnmTWSFtUyWib4i+9jTAn1q6GkPfKjnwalkf3293TIN5B7NN1Z9AUec5iE5Ai6XXQ9l
         c7XdJzkN4OBDYWF8Wki6x6MwRX/rGEPsGiXHWgqYJjyj0I6RvBfU7TkzEVmyiNwX+Y0E
         yJvYTERKuCRsoilNymCkZv19zxB8Lz+Oxky/ptGzbyPMmV98QOCWBWHlCTcZ5f1wKiy6
         84vQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797609625; x=1798214425; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=;
        b=D6bQtNZj1rpUEx6L27yPbYXc8e5O9ad8bAesAaGZcqyySrT8jZiwr1U1cJgRWWr/MN
         ywfLXqpw0GPzcagCrxXk3mcsYriqSV3GJFiF+ljQe5Fo1v3ApyrQzJBpE1BZcEY2Sxct
         VKsjcphSmRVqE8U/rsrNmwLzCwp18CzRks3C0RAWL4LhR3IVMcn6bDDQVNhEnTkDFkVu
         W5CQuYCU6dcuj5iYvdnzQh+Um2p89G7p9iEHFCMojULr7m/RjLgKKGWtWr98fExkk5nx
         qXYMHL0KMxre2swApwCqM8GbwHVIqTDjhuGowqTMY823nmK2vTfP15LLBhvu8cmo/kNJ
         fB6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609625; x=1798214425;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FQkwr+nza0yN1JlOMk5zBNEHDcLzFFO8+kbwtGFkOx8=;
        b=ISIoZJ8jsqB3S3da4FTM4pv9jL88XNTuiI29dKVbTVqWYUOjB7iQ6EQC6Sf6+R8tEz
         UGGDAR+DxXZchTXlpQ5RusYY81/YywC7NLRwRW8goMdMGk03OvjFj6mh/9tuTu4/vapl
         9C9m0plYNS/2Gr+VPFbOzCGJ56Y6Oad075qAcU4zaXq9EM+wNSi2cu9YhCQSYrsbiL6b
         1Tcgpji2WRFYNnx2aTHNWKws5IKjZnov6UaLSab0h85N/NqaaGx3+j00NcGoI8f4MVZG
         Sxw5UImdAEBK7CrwRIF02b7YF49yP5UwBZjrQOm5h2EnYwce0fGlL/ZYLXpuqe487W0N
         jd9Q==
X-Forwarded-Encrypted: i=1; AL+hErEfRtsMMd16h/0cDGxP8pYLUI+S0mufcIuiDbGn4hQKPJyDVMR52k162fgO1vCrkoSA+80FvS01lT5Y2dM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIFx3tMVumNUFHYy9WNWUuYo3sBgTpeFpSmpjtlez+x3xvcM2h
	p13MSOMk4C23MWFPRtswXb8SC3Cr6JknZQS3gQRyXompQt1bjagPvHCWq0t1EDrVGJT/8mrEM+/
	h29wxH577HOS873mlGtxi5LCHgggurvnOHUFv7Gzkt2jjiNLAbctrtrmccUVz4txYiHqX9jbiOa
	//xsm3Z5RXiE+KjGl8M0pxatTe/Vk9tRxPdxdPzUvsUw==
X-Gm-Gg: AZFdTZc3NO6d0vZEjEOekXiB7pQq9vLCKnXp/HJ67MLOxLoaWV9ikP0H31rqrPeilcG
	KT86WSCa+Ao+17j1XutJIXsX89wM/TuZ/l+K3VVKq+ZUtrBZl+HgZ8ZWvQG0OolnFUau2fZ77ts
	jKlKKGkKXfTm4FINeWprCaq8L6LJk0F+s/qH9IX1aggtl5Loeguhe+buwm6x2QPhl8SmGU0bRhv
	McXEXPuiXcfxTnc3C6Rs76csRj3rfYb4GwaOF+8XJi3j2/TEH0mUTkUBoIVmeQ06ZsdVl9pdtHU
	LiRTV/6aiqEpywh+5+mV2jz4wapNg60Q9AnR6fo=
X-Received: by 2002:a05:620a:294c:b0:949:6d95:f63c with SMTP id af79cd13be357-94f12e8ed94mr1022361385a.56.1797609625034;
        Fri, 18 Dec 2026 08:00:25 -0800 (PST)
X-Received: by 2002:a05:620a:294c:b0:949:6d95:f63c with SMTP id
 af79cd13be357-94f12e8ed94mr1022350785a.56.1797609624413; Fri, 18 Dec 2026
 08:00:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-t9xx_driver_v1-v15-0-14d1ca382e75@compal.com>
 <20261209-t9xx_driver_v1-v15-3-14d1ca382e75@compal.com> <CAFEp6-0_k21HmvWbGbLCGh6+RfyHb-MuzHf=2P7Ns_X-v-dA6g@mail.gmail.com>
 <90b01206d7754a3aa45c1978cbb45f8c@compal.com>
In-Reply-To: <90b01206d7754a3aa45c1978cbb45f8c@compal.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:00:13 +0100
X-Gm-Features: Aa3M54qH8fVtYXIo2-0QgjZGEPcmJHI2BA6a4qrM2UrNv-ExNXYeXIOdCG3OgD8
Message-ID: <CAFEp6-0whC3MU_c2bFLDrBnU_MgRbQNYMBsscT7VpeW+SbGSnw@mail.gmail.com>
Subject: Re: [PATCH net-next v15 3/6] net: wwan: t9xx: Add control DMA interface
To: "Wu. JackBB (GSM)" <JackBB_Wu@compal.com>
Cc: Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Wen-Zhi Huang <wen-zhi.huang@mediatek.com>,
        Shi-Wei Yeh <shi-wei.yeh@mediatek.com>,
        Minano Tseng <Minano.tseng@mediatek.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        "Yu. Robert (GSM)" <robert_yu@compal.com>,
        "Chang. Jeff (GSM)" <Jeff_Chang@compal.com>,
        Eric Dumazet <edumazet@kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
        "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
        "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>,
        "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b25589a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=3D83DlupAAAA:8 a=EUspDBNiAAAA:8
 a=BNOLbXI2znTtrP9slawA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
 a=LLo2LcjZcqwTTUQ_I4Ao:22
X-Proofpoint-GUID: -6wrgY79NFXrvH1NS_g4P0Qm2DrF3sew
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfX0zYxzNq5EQnO
 JYIaqs7jAZP6BTeEdaOZjr7dHZT4OjPZPHvg66+9IN30vHuhvyGBVdzY+Qy+8TwVlOvuha59B7T
 Dtqxb+L3bnlMW2nNI5quqLCGnlOqCMDpybl25ZzYD2tfLCJ+dgLQe3zoWPwmVTKIA9iYpjx/Hxh
 H5KW3HSeXWIJQLF9b8j0AEok4MKHR6QLYpl16s/DDoP5/WCo8IKmPD//i5mzCtz1FG6AzUAcz6u
 UP0GuV6/wXMPb7h0eTmP7UG7sxsEvYq7cmR9HkbjX8/y2t6oOjjKXl/zRHhktLF6UYT91cApf9V
 bB7Mx0jpxfxQ6gMkjTKqDqAMnsJGB3v5Rm8t9nSkECrHHeKFi/HdD3USsNHCe7T93pJy5dcx5Lm
 UyLdi70aqzMkTZB54N7evNJGjr4o9RMFQXJryFOVIvHqM8K5+kKlyM6+LbmC1uYF6XCjxRg0f3B
 VOfMiTA0me/OKbArUkA==
X-Proofpoint-ORIG-GUID: -6wrgY79NFXrvH1NS_g4P0Qm2DrF3sew
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MyBTYWx0ZWRfX2BYftC0b7hBE
 RBw8kF6cXfiQbTCXyWOo6om1CvOIOYIWxyFKsWi9BLIWXTY4FvW3FpSqqqmERzS9zNjjuvNUHGp
 nEXIaJZ+87fjaDpgBVb8mOwat2TR0Xs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 spamscore=0 clxscore=1015 adultscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180063

On Wed, Dec 16, 2026 at 2:43=E2=80=AFAM Wu. JackBB (GSM) <JackBB_Wu@compal.=
com> wrote:
>
> On Tue, Dec 15, 2026 at 8:20 PM Loic Poulain <loic.poulain@oss.qualcomm.c=
om> wrote:
> > Took me some time to review this, and overall it looks good. One thing
> > I'm not entirely sure about is the need for the intermediate
> > cldma_hw_regs table to store the register offsets, but maybe you
> > expect some hw variation at some point.
> >
> > Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
>
> Thanks a lot for taking the time to review this.
>
> You are right that the table is not strictly needed today: only one
> chip is supported, so there is only one set of offsets. It comes from an
> earlier design that was meant to cover more than one chip.
>
> I would prefer to keep it for now. It does not change how the driver
> behaves, and it keeps the offsets in one place should a variant with a
> different layout come up. But if you would rather see it removed, please
> let me know and I will do that in the follow-up series.

You can keep it as is.

Regards,
Loic
