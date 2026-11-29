Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795946387;
	b=hU+LEeRzRFfLZqIQhjyZK+W4DeopQDBBJiiSfK65uAYOEkINYagScMnIYXelQMFuIBzz
	 m8sj3CCrgShdjhsztXqqfj9ltLU1K1e7W7GDrm0huY6UWnuYpvoagM6Gjg97Gm2kaq7q8
	 KwhLqxgREqKxhtXTwdlBS4ZruNUD+VoQ4F9kDJEnqbBqmKoNb/AV8d0bV0n8Fwc0MXBke
	 LKQeOJdoKYSk6DHWuByObKYY0WAhB58FLN8Ymi5w/5OJiRGZAAZS/Ha4zM0UXA2B7B+xg
	 SoFTqt4LyhL74Jf+ZhviB6IsmpL6f9w4wZmT+nNaY5mNK6TlgVxlKoTkGSk1ddoLgeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946387;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tPHNRkhbnsYywRw4Bj2K9uk816zafrMIKxwt3AIlp0Y=;
	b=2eOsyhGUsQITl/pfKu6DNaknBJsZ2/6AUMjUGdTSfFW4ZT373yNGtZ6ixtUsIAkVxgi5
	 XEECgrbtOdZCFxRkiFV+eQTj9DSRJRYffJ5fJ9W6zc2LZ6Lh897BHQyYgvN6aWSIZlRCI
	 vte8okLwfva3AMd6u3tHi6UmeRFbajaiMGKaGjcWsfCumhNiEqgFlugt3vVv8Hh9RsLbL
	 lBKhbeaVy/j6tcAdHzqHGMoVwHvKFhfpwvnxCs/fQGlcYaSu3iA9B6aHpzYuxtSCcH+vK
	 O6eta0wy2ERcYo2NZNmDTTxIjZJoIic6m9kn6w8omKr+fRLIb4Bl+LVK19C8zATTPTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="B0d6b/sR";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jk5Abz8a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B6C4606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B6C4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B0d6b/sR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jk5Abz8a
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AT4IRMd1156293
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:59:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tPHNRkhbnsYywRw4Bj2K9uk816zafrMIKxwt3AIlp0Y=; b=B0d6b/sRPPeNm3hk
	WSFr24GbY7JtIN53KZL7TvBkwPMkDFMjzG24NGI0KiFyyiBw5mVBJR1V+yygxnaw
	GSUWpOGROx24iLPxKw16rpF87y3F4eCiwjp/x/NDQntDr0ufES472bKRPV6s9EB4
	LEvtX1s6lvayPjQ4Oh1dyCaln96TVUdfHdj6uu0mYrsN9FTFIspRaa0uZrZrE4ci
	AixWHZIjQzotKPI8AhqMJmcjzEcMu0sMolulVgd40vmwAhvcdFOrRhNs62EPH13t
	0Fjxxae84PPtYJkgpSk9mfxlCNdHDusHdiqaBBgh3J5MNFqOo6Q3xX3C4ZEsOZOs
	aajquA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r4jahc0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:59:46 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-920fb8b9859so113074986d6.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:59:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795946385; cv=none;
        d=google.com; s=arc-20260327;
        b=Opiu/vxrobmtZ8BNMMzazrH4JmX280Xxr3OjbhbrzyJIfjXj31sDusWTG+0fuzqHp5
         fLPwy95VFUaxoz7oyzzjyIHK9m2HezL5X+Tys0I5dr2ziqVcCBTNI+FrpDk0wLVQOK9l
         F8LxL8twdmofEFcEn756N8cxEJ1Sc52c0TIdE0no7EJKVKPBYMOEukuBI+dRj0PpoKjU
         ywCe2jGv2gT9xl0kPuhwGBGx5CmEx6qRsSS31IK+UlEZJOdwBlYO5BO+8tRgd0nfmEiW
         cdRKHeqt1nwdbI10kcoWNLQlxVd2E6P2Hch5sGpBKHl/AP70Gwk+hIyAZKkTXOsMn4Yh
         91xA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tPHNRkhbnsYywRw4Bj2K9uk816zafrMIKxwt3AIlp0Y=;
        fh=S+a3EdFfseIJBxke5IaNVOCHhgsHIWWFEGYUoR+YCbU=;
        b=Ho6EDvF5+fBFd7yGwjM8dtwnEYf3GOUWor6xWCu6CSuJ9OEqV/R6i+uMBThHqlatNS
         ROtPGBj7Uylj3ncXpKOklX95bLJw7kvQEGR4ROyG8iNbuYJHKE8MOxFgPXVRzTppnpqs
         7xamPlI5gt4HzcqWnnxTYJ0CGk0FyffFJ8zK41iGGIvPxBO9BVbFpW2tveuAkz749yJF
         eMXGX5f8cLu4kTn81M52L0fmcmEtWurub4AGLaIlJVOn/D23CwDbz3NTXMucRNWF8uWq
         bsjVqV3Q+WmEuMYpmcJyB9G/Xqp4HsAfQyacpctIQcA0zVuY2W8MGTX/OIQLJwNzcfaJ
         sS5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795946385; x=1796551185; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tPHNRkhbnsYywRw4Bj2K9uk816zafrMIKxwt3AIlp0Y=;
        b=Jk5Abz8ajmK7kA251N/RIh9bYJpqB99H7QxJ+bA/g1O6U9o7C1pbYIwJcdZHV6B+RQ
         NEOE7fYG9TH72ROVs/7vIUiPkSy28pCbMThnoQ2fZCW7GHUnlWClaPs3jd0I09+/rMlX
         EyOKKYdBER4ktjtnP50v5Jixr4XYqCWGHg3GeCgcS9InM/R8qVj1/GQGXra4zwe/qaFt
         FrxPsG64x88huqcah6wNPv+YcBM2fpPI54wlM0izg2FO9jBi2tFNIJY3eMIxDkrxkvhx
         ryYMBdbSVQU0RNLvFOXSjvZMhnZMBlt05howLsUY4+yozO8mb9Ac/vxFvc7Kcx/zdITM
         HeUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795946385; x=1796551185;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tPHNRkhbnsYywRw4Bj2K9uk816zafrMIKxwt3AIlp0Y=;
        b=izyddOIbIWRH9xM5YAgaX/5VZffMbgBm/tLAHyqFqKRnq8j4q8PrZoBdv7glN4TiFV
         ysX8K9Kt2R43ThnIUQs5H66RRmpp1BTOdzGkr1taMtK9K7tBe7sTFBe/aS7wL8ClNfeC
         MBp1GBFfnk3tX4PKPFHWB3FHPCXocYHx1q1QSdyWOyJNe2tiaECWhbuCs6jkvK8mjv28
         Qz/3K6Ka728y7RJoZD07tNleyJP5lprT3V8s4oLPctpk5AT+rYajpLDTAMNXBegcgp0/
         86fc2lHLn6RIcKnq0BTz0TtI6bTEiZX32wesFJQkFYHTomejCJh1A5o8T+3iq6Dm88KU
         MLlg==
X-Forwarded-Encrypted: i=1; AL+hErEiL9UECbv1OPNtyuyuCbPyIPiO0PcIzsjRt+OeVFWAmTUcZjmNuEwcgorTXYTeL+VdTRfnmGrJwiF20eU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MWQoJljKnGUqpJ3RgpOYoDJhJcgctT3R/N4oTR8gCwsGjv1y1
	2Y0puESMJp0PY/yFmVkZ5++YSQCVfUvZIq1Yy3qZRiPtrWbbVdyJoO6JY3rF9haoglWna+pd5oX
	dEBuX5Zk8S9NOo3DvxAmEHd/6yIeUtVmN5yfTw5+d2yfVxAjXNqMLFqcvPMfHNfMlDOgXZtHu77
	rLbYW+MWG9CHLGGlDxBTN77wpI1+dwxjfw2lxK2VLsig==
X-Gm-Gg: AZFdTZehgEs7rRdjURL+SpChQh9wJop8gzvvxbaxmsoWTwy0OS32ZeS5b7TZwRhBSv7
	d0YxA3ovuvjhArTDCCMlRIkHlKxXPtrHr3PYGZGfrLTfXvdgPrSFoXtkGOAv1JfvUcKUzKQIh6v
	Kp8xhQfFtqbq4HF0BdRIGKxSXZDb0RiSIO413VE4Ie5EYU6WW2VflJwQFVcyYkFsd2zxMEIKqMx
	9ycO8iObMHDtXpYBA==
X-Received: by 2002:a05:6214:5d91:b0:921:9b01:489e with SMTP id 6a1803df08f44-9219b0148c4mr107007326d6.49.1795946385420;
        Sun, 29 Nov 2026 01:59:45 -0800 (PST)
X-Received: by 2002:a05:6214:5d91:b0:921:9b01:489e with SMTP id
 6a1803df08f44-9219b0148c4mr107007166d6.49.1795946385046; Sun, 29 Nov 2026
 01:59:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116040049.1795610-1-anup.patel@oss.qualcomm.com> <20261116040049.1795610-6-anup.patel@oss.qualcomm.com>
In-Reply-To: <20261116040049.1795610-6-anup.patel@oss.qualcomm.com>
From: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 15:29:34 +0530
X-Gm-Features: Aa3M54qPKfdvta5FjrhqB1dydEJc1xBmCshP5L8GEuja2xUh-lxiGTypLLpzEmY
Message-ID: <CAFR3w36dQ_qdPH-oj6z+E7zojK=51bWvoDQfHtocXuarhV1sTg@mail.gmail.com>
Subject: Re: [PATCH v2 5/5] mailbox: convert RISC-V SBI MPXY to direct transmit
To: Anup Patel <anup.patel@oss.qualcomm.com>
Cc: Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
        Rahul Pathak <rahul@summations.net>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Sunil V L <sunilvl@oss.qualcomm.com>,
        Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>,
        Atish Patra <atish.patra@linux.dev>, Anup Patel <anup@brainfault.org>,
        Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: IoztLRPQEWq9IqPSGaRCdVjSw-fgz_ZQ
X-Proofpoint-GUID: IoztLRPQEWq9IqPSGaRCdVjSw-fgz_ZQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDAzOSBTYWx0ZWRfXzdJdPPR1v9RI
 2DM9G0antpiQhFitruFfBXBX7qJ9vM6ILJ2LftjPHAT+R90TRAqz+wDAwQzHSyiitpzCqelWVgc
 TI+t/g7gR9rxjsRI0GYOCY6IBC5aXHHFqH4eBUOShc9F2EilpVmEZZUl2PKic9VDDbsmro5mzPI
 1966qAscNSB44hj5iLS7sTmEBaU4HDUTFjUaJ6dtm2jAT42fAsUqPE98N/Z0thprvq93kP9LDO7
 UdjvpRcTA0SkSUV5c6yc/7gTvPXI8jX4r+RETKaXJyWojwp49jmDhpTnoBMN1C/kkAaVphD34kJ
 DfqGEb64KJVp8RBRZYHvC9noXJmPQMuhphzRs9Gl+NKi6dItxHC4UbdCsqHP3KkQTFKbiV+qtMw
 sgdFQ8Yz9fYkJM39u5AnHq6m45+NKgdTS0CRqCX7xjuM1xJMBvZw1hFaKC+bPhvCPOnodUL5asj
 b7O8IfHRFc1TCx/Qhsg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDAzOSBTYWx0ZWRfX4JWGA/MTZak6
 6UCY0E73hzr6sJ6S+Ly1CSMmhXhInu5cRkhSyL6M3e4/dkqtSYpEryWk952v1Ho3sgc+2sOuPRe
 slCVAq+rHKLxzsMIswQlRSk2gVRX8eg=
X-Authority-Analysis: v=2.4 cv=Mdr5KJ/f c=1 sm=1 tr=0 ts=6b0bf792 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=1WrXTrsCRSv6DQLbkZMA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290039

On Mon, Nov 16, 2026 at 9:59=E2=80=AFAM Anup Patel <anup.patel@oss.qualcomm=
.com> wrote:
>
> From: Jassi Brar <jassisinghbrar@gmail.com>
>
> The MPXY controller completes RPMI requests synchronously in
> the caller's context, and the RPMI clients currently use the
> tx_block=3Dfalse plus knows_txdone retrofit.  That retrofit is
> tied to the single active_req slot and reports the wrong result
> when two CPUs send on the same channel.
>
> Advertise MBOX_CHAN_CAP_SYNC_ATOMIC for RPMI MPXY channels,
> implement send_data_sync() returning msg->error. Switch
> rpmi_mbox_send_message() to mbox_send_message_sync() and
> drop the mbox_client_txdone() side channel and the obsolete
> client flags.
>
> Co-developed-by: Anup Patel <anup.patel@oss.qualcomm.com>
> Signed-off-by: Anup Patel <anup.patel@oss.qualcomm.com>
> Signed-off-by: Jassi Brar <jassisinghbrar@gmail.com>
> ---
>  drivers/clk/clk-rpmi.c                        |  3 --
>  drivers/irqchip/irq-riscv-rpmi-sysmsi.c       |  3 --
>  drivers/mailbox/riscv-sbi-mpxy-mbox.c         | 29 +++++++++++++++++--
>  .../pmdomain/riscv/riscv-rpmi-device-power.c  |  3 --
>  include/linux/mailbox/riscv-rpmi-message.h    | 17 ++++-------
>  5 files changed, 33 insertions(+), 22 deletions(-)
>

LGTM

Reviewed-by: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
