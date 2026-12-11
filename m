Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796987550;
	b=EoLd++vLbNBVm8GqvVWVE8DiDZA24fc0hxFqpS3s0+f+yMZORn3uiR90EUHxJdXila1S
	 eON7cXP1AXzVm8NsN9kGlr/q0TocwIuX9uGDIfOPdahPQh5glJshdzl9tjgL6rgJm5G2R
	 2C1OC8dBs95sbRBLaflykDfDSdkzN7DXc2PKANS2jN/XETg/Fa5eiB7/B9B7A0Yl/6c58
	 /HaANcegqPEzSU4l9tAYiC/1x8eEvhQnWuMItoUyq9G0jpubRasCGXIupzBqXmQ3DrBQB
	 nlEvIG1Ts4xsyftFgkaoUDDMVjm4adPnLOTUKJrCVV44xh4+0+1wY/sSEGczdxsbzXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987550;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MsQZuBRWoQkdpxKUNxOqPNdYkvwVj7puSNd11SGNKfM=;
	b=L3uzH/MG6sTALfnCGeM7abFkQZJN7We1B/2rbOZ3qyavoTdEZGcs3JVEhOAKbLoZ2wqv
	 rL4h6QgWW2UYIS7SF8O9oPhRcu56o0P2kHlwqAvGJUd8ueC73Co5B8MrqAZWBCLMXJhs7
	 AVzIIY6+SIMrHp9BEGrIDGTdNwj6vltMj65KjF++EJu2lR3KrIyQybkmdHOfBeR9pU+Y0
	 EWR05l+Mzr8JMhLU1LHiF1P6xXnKU7IT8HLSsDKuS2qivIU2SvQaRhMsrPzoiQ+SmR0z8
	 m7BEq+aTCCFB2hLF/TisG7EXCB/SkcQZIhs6MwTQzej5JWsK8LHuHkqGQqfikTUY7iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XjKJM2ll;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W1tmM7xx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C017606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C017606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XjKJM2ll;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W1tmM7xx
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pD3K2380360
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:12:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MsQZuBRWoQkdpxKUNxOqPNdYkvwVj7puSNd11SGNKfM=; b=XjKJM2llumaH3vVl
	H+5kOvDaA3XHjpx4q3DN1Ax6y9lRSd7rQhGBbE/OzyMpgG2MvTMLNwzZAOB8/B2b
	lZk131nLMFIS89zjV57MnTt6JalugZkjXXyTwzTp0ZNrj6szXnLDA+Qkkna+7jY7
	BzyyfIg8VaGnCIgKKLD0uH8UOw6bb0Te4ZQ0YObVD/4RZHEexnsJ6Z5hH6gwy6p+
	3UnNwov/i+c47gPwMMHR81vgR/1f3WTUHdAVd8cpm91V4rDXcAaEPliHj+IV7wy6
	VFM9Vrvxwetqp8NiLk0mW6MuOiyN4HTbiLWUdOBtVHqJXnwpP8PtgscxrVkh5xmz
	Pqn7ew==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fba4fq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:12:29 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2c0e6653so148087085a.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:12:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796987548; cv=none;
        d=google.com; s=arc-20260327;
        b=d30LacYbuX0d5Z4Kol+4R8RY7C4k2SuHkzbrNgx/jGMh2/szzDLsoS9nShAzfXRDVw
         AsepZ1HfNeyHMj1riXVxdy6hJ4suyUc2sgHu46kEO7zE89V542MB94PzXspBQISz9jCB
         axoD/1glr8ZjksoeRBZLjXJo9Sht2dXZvFfzAhg+haoJwnIi7ndt3SKEWlmmeztCmX5i
         qqstZAqpI6mxvMqGJXhRVrg8wRZO36s2xI135yy0pwvZpzcp4wJ0z80NPmIzNvbi8pTV
         nCGnOphFLXDDpHKSZFGLbOd6Z9hzTNhno7tN7po2dXxgFGmvafkMc4NRvv9NQllCoPda
         PD8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MsQZuBRWoQkdpxKUNxOqPNdYkvwVj7puSNd11SGNKfM=;
        fh=cGPOAPDrYnfsu/nBgpqymnzSklawyvEXtkN9cMbC2y8=;
        b=ZcF2ffz1FDasUH+yBuxRS/nCjUC3KGpc3dFLSkgZo+LTlyKSzNxCT7igftn8J6445i
         XwUKw4OrDxxZczHQzX+1ji+tvgvtYpPoFn1zwaYdZ9r+uF/l8PueHK2UWJl/l/gntuyL
         Jf1XaUL42Xwx9zECjNJgixIHulgeWE3Zx6eExM/D6AAaID6rLAe9ooQk9a+pxpMvZhwz
         J44qVCnlV/M261i7Sp/XadoXJb7wJ8VIIffKjEP+XR1LK4J3TMHy4LuNli9DUia3ZQ+I
         jyopqZZIORK/o2d1CVUu5kCXfObd2swGcJExt6WpL8rMCfQQ3hYge6pHE9AyntEvBx45
         RpDQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796987548; x=1797592348; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MsQZuBRWoQkdpxKUNxOqPNdYkvwVj7puSNd11SGNKfM=;
        b=W1tmM7xxjP+a9bW6l9cP/xf/QfvlijZtyvWkeMsFoCvdsODDrqyEam3+wFrefYMfCK
         gJcsqiLfrR6eJpzGakjM1HCQcWBLkFL+1weS00cygFsAh9HUZ3ZT5ptaA0pG9L3Eis1J
         FvcY/3iNs9jbipSVi/1qW6m1G0NTdOWm26LSKExwCHI7Xqbg1NYoYWvLjFqWHiXYaWpd
         l+075ec7H9jybaoMrES37+khay6sWTvyCop64fLoc1uo668UGlgAeG8fkoN6WefXk3up
         DM9Krwj3qekmMAlUCy0bZumY/mTxTzEE/LLzROQ59mqvWf0IJFybH4FCovMmmdwd+7IX
         VbLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987548; x=1797592348;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MsQZuBRWoQkdpxKUNxOqPNdYkvwVj7puSNd11SGNKfM=;
        b=tkRBmvLfxRUjtncKRprqUkstBmfmbblz+xg2rfY5/08hZ6VTJSmcvfjJLSeVGKi5+Y
         u9FUG7lqZ2dHVyLAmI6L22m39GN3QPAZwlLmdP4sAFPkvAZxrCciv0/EQUmUruwTa/Ng
         8Nj3GzSARFUX4td2m8ih8zRIVQOHAzkDjjQVu3QfTYAKyJmJdwkji7NajL5B2RvUzNz+
         ez2W3JAFFJo6WuHz/uT6NGNzogjDC+xrKqMo5JRQ18nkvUYwVi6cwbb/I8MyozFir0K3
         fSvdNmRaSnr+hSaGSGobbDoMgKerP4MnLxPu7kQTcI4hqLcIrLiRZIBoU/szqRhOHD6S
         a8Kw==
X-Forwarded-Encrypted: i=1; AL+hErEq7zu/R8RoGo/4gzgTvx/5yPOqSBtLBaiAfs/XdpCvAkxPVqfmzaGBhL4sx4MZi9JbDApe8tGbnI6i3r0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vvHesqIzrLt5A2oIKqWehlcMxAcZRL6OHR8b0iz25dftifjKM
	MOdZ7Vt/JbM9PeSeUamD2uwhsYT+dPErX2lKWv+MAsdjTMFF0brzqN1bKcCBu9m2LffjlCg0Ye9
	tzNBVYEN9DZidh9bR9Xu/WaQKCUEotVQBonz1GPFgQYH2ICa5FBxFFhB6fNoNMpldx6AVSYd76j
	GBRgsW8Zq96vq+jU93HydG1OD9JwxMfZD+XGymfxkLFQ==
X-Gm-Gg: AZFdTZe5ZUJ8ZO3DpePP0BrWm5WRy9hyUJjjOHSFxBfafQZZB4goCWkca2jG4+alY/k
	9CkPzRull4gXC2EcIjmS1U7TLu52HTyr6pZUdLzo0OepqA/6Ba9v7sfZLUAWt7FkdGQ5bEeSbPT
	EoTaXQREU62O12Hpq1nV5AJwiOSxKeAQOzUSqzsJtVFsve+FelUYs0QFlJqSZsiwDzaNsyv5LQ3
	L1Q7IwxxAXFilDdAyZKI60sFoqE4hpRIxzjvZ7MCi5a++h4lKlX6fIICkopsT5MxRG6V3Q7+QdG
	Vgnvab2Usw==
X-Received: by 2002:a05:620a:3912:b0:949:a690:e658 with SMTP id af79cd13be357-94ae6e7c57amr290176585a.77.1796987548159;
        Fri, 11 Dec 2026 03:12:28 -0800 (PST)
X-Received: by 2002:a05:620a:3912:b0:949:a690:e658 with SMTP id
 af79cd13be357-94ae6e7c57amr290171885a.77.1796987547453; Fri, 11 Dec 2026
 03:12:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-2-c271022b4b0d@oss.qualcomm.com> <f52fd5c0-1a76-4147-8ba0-e51331c321a3@linaro.org>
In-Reply-To: <f52fd5c0-1a76-4147-8ba0-e51331c321a3@linaro.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:12:16 +0100
X-Gm-Features: Aa3M54r5bGBB01YascUNhcfrF9wK-y7zslsObQyuxriIRvv6VpSd-FZK1eLgF9Y
Message-ID: <CAFEp6-3kcR6RhjrFXRP522vmC1AkX9ACGJHxqkM+GMuu5RXCBw@mail.gmail.com>
Subject: Re: [PATCH v4 02/14] media: qcom: camss: csid: Add an operation to
 read the SOF timestamp
To: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX1wWElgChmr1h
 Qi+nLGTAV/4t3cDiBiuI4b7/pXvJP/2Ag1Fj/MzVz96Ph6HlwlUz4CROgUd+GIbo3VQxVF8ZCtT
 j7tzIojD+VI9SDSlOhGQAvY/YsPeQNY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX6MBQ6ndTLqH9
 BGlfEcS2f4fcedHPl/INhXwCW30u5QO2kwdd0YlHixiGSdKBL8S9Ne7+b0lLwxQoaXKx0jTVVeE
 TDC9ckf6h6iyt6VcWpMkuqBksXiXcCWMcZdlxxaOX+pG/w0fD88Kt4G+aoZdNNLdqqx74CX9V94
 zkXxJEJHTsx6PAwSoQrfrmZGiRIKbIfW/QWKjAWrHC+h2kAZekhvrLbd0awvk7GnlaPiSoVrfui
 jd9oc5YFFWQRCBrWesQTu/mh+4nNugQWruXO2wqZpv7JhvHYfVdquqeR4LyV3TjLc6VM1Vb0LaZ
 bCnvDCKxp8GZ1jJirdVUTrwg4A07noxSG04XFFhXOtAxfYkYft2+d9euyKY83HxnE9S9+WTZYuk
 JYBNSVHL91x3umG8L3zpBteKS+KS78KYelFGNv32xhQclzsaXTaXGYC2ytrS2bS54PjlGUGvylS
 R/0rnxG3NYZ7OBPpg+Q==
X-Proofpoint-ORIG-GUID: igQ3xiLQuxlMtzGSUICu7nksHRIYnYBJ
X-Proofpoint-GUID: igQ3xiLQuxlMtzGSUICu7nksHRIYnYBJ
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1bda9d cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=n8IlR8rfZ27013JM:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=HVAFQUdU2PzGIC5IQJQA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110044

Hi Bryan,

On Thu, Dec 10, 2026 at 11:22=E2=80=AFPM Bryan O'Donoghue
<bryan.odonoghue@linaro.org> wrote:
>
> On 03/12/2026 16:53, Loic Poulain wrote:
> > Modern CSID revisions latch the global timestamp counter at SOF. That
> > counter is the ARM architected counter, so correlating it with
> > CLOCK_MONOTONIC through ktime_get_snapshot_id() turns the latched value
> > into the time the frame actually started, rather than the time the
> > interrupt handler ran.
> >
> > Add a hardware operation returning that counter value and do the
> > correlation in one place, leaving a CSID revision with nothing to do bu=
t
> > read its own registers. Keep the result for the frame being captured so
> > a consumer can pick it up the same way it already picks up the SOF
> > sequence number. Revisions not implementing the operation keep reportin=
g
> > the time the SOF interrupt was handled.
>
> Its not amazingly clear to me from the commit log or the code if the
> resultant .ts is consumed in this patch.

Cf below.

>
> > Suggested-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> > Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > ---
> >   drivers/media/platform/qcom/camss/camss-csid.c    | 119 +++++++++++++=
+++++++--
> >   drivers/media/platform/qcom/camss/camss-csid.h    |  27 ++++-
> >   drivers/media/platform/qcom/camss/camss-vfe-17x.c |   4 +-
> >   drivers/media/platform/qcom/camss/camss-vfe.c     |   6 +-
> >   drivers/media/platform/qcom/camss/camss-vfe.h     |   2 +-
> >   5 files changed, 142 insertions(+), 16 deletions(-)
> >
> > diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/m=
edia/platform/qcom/camss/camss-csid.c
> > index 0f819c34e760e2df1aebf2215b8717521f11bb86..fd53e854454a6fc9d7cbe0c=
946a852a6f009cab3 100644
> > --- a/drivers/media/platform/qcom/camss/camss-csid.c
> > +++ b/drivers/media/platform/qcom/camss/camss-csid.c
> > @@ -8,14 +8,17 @@
> >    * Copyright (C) 2015-2018 Linaro Ltd.
> >    */
> >   #include <linux/clk.h>
> > +#include <linux/clocksource_ids.h>
> >   #include <linux/completion.h>
> >   #include <linux/interrupt.h>
> >   #include <linux/io.h>
> >   #include <linux/kernel.h>
> > +#include <linux/math64.h>
> >   #include <linux/of.h>
> >   #include <linux/platform_device.h>
> >   #include <linux/pm_runtime.h>
> >   #include <linux/regulator/consumer.h>
> > +#include <linux/timekeeping.h>
> >   #include <media/media-entity.h>
> >   #include <media/mipi-csi2.h>
> >   #include <media/v4l2-device.h>
> > @@ -37,6 +40,20 @@
> >
> >   #define LANE_CFG_BITWIDTH 4
> >
> > +/*
> > + * The CSID latches the global timestamp counter on SOF. That counter =
is
> > + * the ARM architected counter, 56 bit wide and ticking at 19.2 MHz.
> > + *
> > + * Every CSID revision implementing this latches that same counter, so=
 the
> > + * width and the rate are kept here. A revision latching something els=
e
> > + * would have to describe it from its own implementation instead.
> > + */
> > +#define CSID_TIMESTAMP_WIDTH 56
> > +#define CSID_TIMESTAMP_MASK  GENMASK_ULL(CSID_TIMESTAMP_WIDTH - 1, 0)
> > +#define CSID_TIMESTAMP_NS_MUL        10000   /* NSEC_PER_SEC / 19.2 MH=
z, reduced */
> > +#define CSID_TIMESTAMP_NS_DIV        192
> > +#define CSID_TIMESTAMP_MAX_AGE_NS    (2 * NSEC_PER_MSEC)
> > +
> >   #define MSM_CSID_NAME "msm_csid"
> >
> >   const char * const csid_testgen_modes[] =3D {
> > @@ -779,9 +796,11 @@ static int csid_set_stream(struct v4l2_subdev *sd,=
 int enable)
> >       }
> >
> >       if (csid->phy.need_vc_update) {
> > -             /* Set to -1 as we want to do atomic_inc_return to read *=
/
> > -             for (i =3D 0; i < MSM_CSID_MAX_SRC_STREAMS; i++)
> > -                     atomic_set(&csid->sof_seq[i], -1);
> > +             for (i =3D 0; i < MSM_CSID_MAX_SRC_STREAMS; i++) {
> > +                     /* Set to -1 as we want to do atomic_inc_return t=
o read */
> > +                     atomic_set(&csid->sof[i].seq, -1);
> > +                     atomic64_set(&csid->sof[i].ts, 0);
> > +             }
> >
> >               csid->res->hw_ops->configure_stream(csid, enable);
> >               csid->phy.need_vc_update =3D false;
> > @@ -1367,7 +1386,7 @@ static inline unsigned int csid_pad_to_port(u32 p=
ad)
> >       return pad - MSM_CSID_PAD_FIRST_SRC;
> >   }
> >
> > -atomic_t *csid_get_sof_seq(struct media_pad *pad)
> > +struct csid_sof *csid_get_sof(struct media_pad *pad)
> >   {
> >       struct csid_device *csid;
> >
> > @@ -1378,17 +1397,105 @@ atomic_t *csid_get_sof_seq(struct media_pad *p=
ad)
> >       if (!csid->res->frame_sync_en)
> >               return NULL;
> >
> > -     return &csid->sof_seq[csid_pad_to_port(pad->index)];
> > +     return &csid->sof[csid_pad_to_port(pad->index)];
> > +}
> > +
> > +static u64 csid_timestamp_to_ns(u64 ticks)
> > +{
> > +     return mul_u64_u32_div(ticks, CSID_TIMESTAMP_NS_MUL, CSID_TIMESTA=
MP_NS_DIV);
> > +}
> > +
> > +/*
> > + * csid_timestamp_to_monotonic - Turn a latched counter value into a t=
imestamp
> > + * @csid: CSID device
> > + * @ticks: Counter value the hardware latched
> > + *
> > + * Return @ticks expressed on CLOCK_MONOTONIC, or simply the CLOCK_MON=
OTONIC
> > + * time of this call if the architected counter isn't what drives time=
keeping,
> > + * as there is then nothing to correlate the latched value against.
> > + */
> > +static u64 csid_timestamp_to_monotonic(struct csid_device *csid, u64 t=
icks)
> > +{
> > +     struct system_time_snapshot snap;
> > +     u64 delta, delta_ns, now;
> > +
> > +     ktime_get_snapshot_id(CLOCK_MONOTONIC, &snap);
> > +
> > +     if (!snap.valid) {
> > +             dev_warn_once(csid->camss->dev,
> > +                           "CSID%u: Can't use hardware timestamp, no c=
lock snapshot\n",
> > +                           csid->id);
> > +             return ktime_get_ns();
> > +     }
>
> This type of discovery should happen in a probe() path and be a flag not
> IMO on every timestamp latch.

You mean the snapshot? the snapshot *is* the correlation data.
ktime_get_snapshot_id() returns the (cycles, systime) pair the latched
value is subtracted from, so it has to be read at conversion time.

It's not extra work either. Without a hardware timestamp we call
ktime_get_ns(), which does the same single clocksource read; the
snapshot just also hands back the cycle count.

Caching an offset at probe or stream-on wouldn't hold, the clocksource
is switchable at runtime via sysfs, CLOCK_MONOTONIC's rate is steered
by NTP (tkr_mono.mult), and suspend/resume stops it while the counter
keeps running.

>
> > +
> > +     now =3D ktime_to_ns(snap.systime);
> > +
> > +     /*
> > +      * Translating requires reading the counter the CSID latched from=
.
> > +      * If timekeeping is driven by something else there is nothing to
> > +      * correlate against, so report the time this event was handled.
> > +      * Below CSID means clock-source ID.
> > +      */
> > +     if (snap.cs_id !=3D CSID_ARM_ARCH_COUNTER) {
> > +             dev_warn_once(csid->camss->dev,
> > +                           "CSID%u: Can't use hardware timestamp, inva=
lid clock source (%d)\n",
> > +                           csid->id, snap.cs_id);
> > +             return now;
> > +     }
> > +
> > +     /* How long ago, in counter ticks, the timestamp was latched */
> > +     delta =3D (snap.cycles - ticks) & CSID_TIMESTAMP_MASK;
> > +     delta_ns =3D csid_timestamp_to_ns(delta);
> > +
> > +     /* Fall back rather than reporting a nonsensical timestamp */
> > +     if (delta_ns > now) {
> > +             dev_warn_once(csid->camss->dev,
> > +                           "CSID%u: SOF timestamp predates CLOCK_MONOT=
ONIC, ignoring\n",
> > +                           csid->id);
> > +             return now;
> > +     }
> > +
> > +     if (delta_ns > CSID_TIMESTAMP_MAX_AGE_NS)
> > +             dev_warn_ratelimited(csid->camss->dev,
> > +                                  "CSID%u: Too slow! SOF timestamp is =
%llu us old\n",
> > +                                  csid->id, delta_ns / NSEC_PER_USEC);
> > +
> > +     return now - delta_ns;
> > +}
> > +
> > +static u64 csid_hw_sof_ts(struct csid_device *csid, unsigned int id)
> > +{
> > +     const struct csid_hw_ops *hw_ops =3D csid->res->hw_ops;
> > +     u64 ticks;
> > +
> > +     if (!hw_ops->sof_ts)
> > +             return ktime_get_ns();
> > +
> > +     ticks =3D hw_ops->sof_ts(csid, id);
> > +
> > +     /*
> > +      * For double-buffered CSID registers, the CSID configuration is
> > +      * only latched on the first SOF, so no timestamp is captured for
> > +      * that first SOF.
> > +      */
> > +     if (!ticks && atomic_read(&csid->sof[id].seq) =3D=3D -1)
> > +             return ktime_get_ns();
> > +
> > +     return csid_timestamp_to_monotonic(csid, ticks);
> >   }
> >
> >   void csid_sof_event(struct csid_device *csid, unsigned int id)
> >   {
> > +     /* Read before the sequence number below, which arms the first SO=
F */
> > +     u64 ts =3D csid_hw_sof_ts(csid, id);
> >       struct v4l2_event event =3D {
> >               .type =3D V4L2_EVENT_FRAME_SYNC,
> >               .u.frame_sync.frame_sequence =3D
> > -                     atomic_inc_return(&csid->sof_seq[id]),
> > +                     atomic_inc_return(&csid->sof[id].seq),
> >       };
> >
> > +     atomic64_set(&csid->sof[id].ts, ts);
> > +
> >       if (atomic_read(&csid->frame_sync_users))
> >               v4l2_event_queue(csid->subdev.devnode, &event);
> >   }
> > diff --git a/drivers/media/platform/qcom/camss/camss-csid.h b/drivers/m=
edia/platform/qcom/camss/camss-csid.h
> > index ccafdbf3a9fe0c282da68ccdd04661b3fab81ff5..4925ea714aa74081a2b602f=
08696734b1087babb 100644
> > --- a/drivers/media/platform/qcom/camss/camss-csid.h
> > +++ b/drivers/media/platform/qcom/camss/camss-csid.h
> > @@ -111,6 +111,15 @@ struct csid_hw_ops {
> >        */
> >       int (*reset)(struct csid_device *csid);
> >
> > +     /*
> > +      * sof_ts - Read the counter value the hardware latched at SOF
> > +      * @csid: CSID device
> > +      * @id: CSID src-stream ID
> > +      *
> > +      * Return the raw counter value of the most recent SOF
> > +      */
> > +     u64 (*sof_ts)(struct csid_device *csid, unsigned int id);
> > +
> >       /*
> >        * src_pad_code - Pick an output/src format based on the input/si=
nk format
> >        * @csid: CSID device
> > @@ -155,6 +164,16 @@ struct csid_subdev_resources {
> >       const struct csid_formats *formats;
> >   };
> >
> > +/*
> > + * struct csid_sof - What the CSID tracks at start of frame, per src s=
tream
> > + * @seq: Frame sequence number, -1 until the first SOF of the stream
> > + * @ts: CLOCK_MONOTONIC time of the frame start, 0 until the first SOF
> > + */
> > +struct csid_sof {
> > +     atomic_t seq;
> > +     atomic64_t ts;
> > +};
> > +
> >   struct csid_device {
> >       struct camss *camss;
> >       u8 id;
> > @@ -178,7 +197,7 @@ struct csid_device {
> >       struct v4l2_ctrl *testgen_mode;
> >       const struct csid_subdev_resources *res;
> >       atomic_t frame_sync_users;
> > -     atomic_t sof_seq[MSM_CSID_MAX_SRC_STREAMS];
> > +     struct csid_sof sof[MSM_CSID_MAX_SRC_STREAMS];
> >   };
> >
> >   struct camss_subdev_resources;
> > @@ -271,12 +290,12 @@ u32 csid_src_pad_code(struct csid_device *csid, u=
32 sink_code,
> >   void csid_sof_event(struct csid_device *csid, unsigned int id);
> >
> >   /*
> > - * csid_get_sof_seq - Get a pointer to the SOF frame sequence variable=
.
> > + * csid_get_sof - Get a pointer to the SOF state of a CSID source stre=
am
> >    * @pad: Remote pad of a consumer's sink pad
> >    *
> > - * Return the counter or NULL if @pad isn't a CSID or the CSID doesn't=
 support
> > + * Return the state or NULL if @pad isn't a CSID or the CSID doesn't s=
upport
> >    * SOF tracking.
> >    */
> > -atomic_t *csid_get_sof_seq(struct media_pad *pad);
> > +struct csid_sof *csid_get_sof(struct media_pad *pad);
> >
> >   #endif /* QC_MSM_CAMSS_CSID_H */
> > diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/driver=
s/media/platform/qcom/camss/camss-vfe-17x.c
> > index 4972d3ab65078387735ef2e853bf1c9c3d82baee..75f83601da8ef671d8a9f63=
e8df264729bf256f2 100644
> > --- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> > +++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> > @@ -491,8 +491,8 @@ static void vfe_isr_wm_done(struct vfe_device *vfe,=
 u8 wm)
> >       }
> >
> >       ready_buf->vb.vb2_buf.timestamp =3D ts;
>
> So as I read this code the vb2_buf timestamp remains as is ?

Right, because we assign this from the SOF interrupt in the following
patches, but logically I agree we should assign it here. Will update.


>
> > -     if (line->sof_seq)
> > -             ready_buf->vb.sequence =3D atomic_read(line->sof_seq);
> > +     if (line->sof)
> > +             ready_buf->vb.sequence =3D atomic_read(&line->sof->seq);
> >       else
> >               ready_buf->vb.sequence =3D output->sequence++;
> >
> > diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/me=
dia/platform/qcom/camss/camss-vfe.c
> > index f9bd2367671f6e50c6948a6405f78b8c2b03e5f7..73320bffcd48936372a2b2c=
4f79b09d3575bdcec 100644
> > --- a/drivers/media/platform/qcom/camss/camss-vfe.c
> > +++ b/drivers/media/platform/qcom/camss/camss-vfe.c
> > @@ -475,8 +475,8 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
> >       }
> >
> >       ready_buf->vb.vb2_buf.timestamp =3D ts;
> > -     if (line->sof_seq)
> > -             ready_buf->vb.sequence =3D atomic_read(line->sof_seq);
> > +     if (line->sof)
> > +             ready_buf->vb.sequence =3D atomic_read(&line->sof->seq);
> >       else
> >               ready_buf->vb.sequence =3D output->sequence++;
> >
> > @@ -531,7 +531,7 @@ int vfe_enable_output_v2(struct vfe_line *line)
> >       }
> >
> >       csid_pad =3D media_pad_remote_pad_first(&line->pads[MSM_VFE_PAD_S=
INK]);
> > -     line->sof_seq =3D csid_get_sof_seq(csid_pad);
> > +     line->sof =3D csid_get_sof(csid_pad);
> >
> >       spin_lock_irqsave(&vfe->output_lock, flags);
> >
> > diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/me=
dia/platform/qcom/camss/camss-vfe.h
> > index c37526caf9a6fc052c3f4ab4215e635167f6da95..b0921e348f2c73a5533c196=
400c70da187be2cee 100644
> > --- a/drivers/media/platform/qcom/camss/camss-vfe.h
> > +++ b/drivers/media/platform/qcom/camss/camss-vfe.h
> > @@ -94,7 +94,7 @@ struct vfe_line {
> >       struct vfe_output output;
> >       const struct camss_format_info *formats;
> >       unsigned int nformats;
> > -     atomic_t *sof_seq;
> > +     struct csid_sof *sof;
> >   };
> >
> >   struct vfe_device;
> >
>
