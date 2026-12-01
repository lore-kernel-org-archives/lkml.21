Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796134843;
	b=49N8gUWM8cukHvilHhUX5ijSxpAmb1OIQkjAVE4jZIlYBgFJxPYLWNE1AZi4kU9XBQQl
	 R45fR1MpXkhaAiLZBvCC87/jA4P0SvgQ8iaNA5mh+na6yagPd117MqhdLzAIvdflVsZG3
	 mC+9GjwF+E6Lu1d1Z7etH3BPnQ50p+h2NjQ1KtqzPdJ5hETeG485aokN04/50bSAqtzTY
	 qe5/1cdMQjivqMBorbI8ZqkCBE1crgAghUDKxhNYl5VzMyGZ0LscpUPLzXYYWSTBxcWw/
	 E7mZT52NKr+ZGcQAoo9yHzB+cDMRnk3uiaxVZvpuNPY1tPOIdqC+Xqrxvqkl7PnBRxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134843;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OqgeGgP86vlVtrd2ecug2GvrhjZo2ayh88y89uLFTks=;
	b=KKlH8PhHg6bJQW02YaLKrsiSBa7jIeQwvLjhxqg10SFvJRqgwn4Dh/PDiZNydVS7XWi7
	 ebip1LlficeD00lPPy7o5Ew64t5WfAR1npI9sRgY6tOfXWt9dA4xY40Tp5nkDneosufKc
	 xK3oD3myMwVU5E3sADplrYJdNSUhitsc245scU4rpTnEai1OcUMrajWP10J45J5nw9j2d
	 rBOXRS+iu4/x5PpBbbJUTY1yos+eJy8xDwnPj5HCA76z0qx4sMHUlLPgKyFbcClzB6hM9
	 wtnB5sm39VKEQYxU6/cCGxfbILX7K6BcyTyzCuJixGralFCo9kh+SZpaLbcTDgOy8Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ASbKrcu0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gbPrQXf8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D30606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0D30606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ASbKrcu0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gbPrQXf8
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1RPJ799918
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 14:20:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OqgeGgP86vlVtrd2ecug2GvrhjZo2ayh88y89uLFTks=; b=ASbKrcu0UyvDYpWG
	O5z2rdEyoLz8CW9JyWCjHt3ZbRxqqutrBl23DFTdIEsMhBe58ZQM9pcuAog9VF7E
	71j0GZQIc1bBfb8KTibWs7tTLfQrk0nDAsJeMIApNgqYG6KqtM3foEkYwha8BLMV
	DV19ko4cJ9CHCM2YlzWwQ00We+sn/WwXYA+5197GLicRnVKElWxv30mfIg8eNAdO
	vmjtSZ0hsFa9pMCvD9xX9lTeHszRex80zi+E9vKgbO5GYuf2+VqWIq7Ll0JLrAZy
	FxEGyaPaPyOmqGD/6OfnJj331DLqMB3wdodXQgqKvfpFFumyrWyDeEMfqf/39qkP
	sMnPWw==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth276g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:20:42 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4eb0b989f0eso14083305b6e.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:20:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796134841; cv=none;
        d=google.com; s=arc-20260327;
        b=s5zTXa6SMP5eQOlG5D8AZNgaNkGtViI726rv51IVqot2jM0amIjXLrWymJKgIzWKgK
         Orr/1yBfTRPDBg5UEXFOrZAd29cL5VXGAof3z0kR193W5eWjtie+vN1GUALpL43Z7O2s
         Eypnxlzg/tElR+icRqHMAISmkTsIzlNXE8j5QfQRCr2Kfs7lSOFewZJ7fq+hLo3BUuXX
         CxxPuvS8MAohKB0cAe7QJzfuw/v6JWce3PPjpJpeq8tKlzXGqKhVON+SegacqmXKyYGC
         g8VbQM30BZlPQPVwgX6PRCsra/4r1zjqU4dVfTyHU8xwZY1aMr9JfBSCzRKpXRVjM3Wv
         jaEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OqgeGgP86vlVtrd2ecug2GvrhjZo2ayh88y89uLFTks=;
        fh=OiuitGMSiDqtxWGbVuj6OVc6VBSNbRXzPq30AAqf+sI=;
        b=XUaOygcJafIwlvMiKLY3zVXNSXBr25s3GQMTUsvTzExSktjFWzkO5nHZ9BkWdqAajh
         HHxIM0vlxT42MWz27cXd/YeZfEPrmdOU6d1J3HD7CwhFWS2k+8HlPV0aV+HtLQVaaS1v
         sVikC/gl8Pyrb3syUKBiK2iXx4k3Zi6drCIQHb4O8FBKZzh3BU6O0NoeXetxRdUFQFOW
         et/at6DqjSFu8q6rSRtBY1Li2UlavBFPbCZCQ3MYaXnVcpESsUtGJvTnN0jtLPRTZKGj
         I3fN0KGzwCZI+k4K6VMUZ2T+dOQKBkU8KDHrmhhmajJsTvE/0jAJk+hIiKzXavNUfULa
         AWMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796134841; x=1796739641; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OqgeGgP86vlVtrd2ecug2GvrhjZo2ayh88y89uLFTks=;
        b=gbPrQXf8oXULIfZ9Oy7Gm0GF4vyH166ap5M/8X+mbZV4yaof5tKONfRUNjNiE/31gL
         +sjLmau+hD8ugstA5idz0X5zsNC+hgLqv4a6zMwyhSq0cR2n/KoqweQG/ctprKDlexKv
         JSbsp1h5b6flLgPLjU8BeabBzdDPb2hLgaCxjzVEYeKrrRblFYXSllyRTJyv3x04a0e+
         hu52PtvF1nvD+DX5zBIt/dHg3WolJFf3nfEtxwOtwUYSbnmU97fQEpN6qy1Wx/zFVDjF
         /Cll7NTfxsV+avBolXTtcDQ6pqnVYXeDqCueFPUFtuEhMA8R6R5oLjN1INpSAOOHtwG8
         Draw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796134841; x=1796739641;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OqgeGgP86vlVtrd2ecug2GvrhjZo2ayh88y89uLFTks=;
        b=QWhDro8rmmlW5jnlneRJtz71YJILwduCwtm6HMQI7K4j6UYj0+s+IdSgVaYrG3YslP
         Lw1OpUVO1K1JJxMHFEh0JVM7EBrAtH1hWX2r0zhsb5qD1VkXL/qjjfPfsfL3+2BvkUA0
         CNeZC4vV6m137jc6SRC6199plAIY2xpQ5LayZgFvOswFD4pVf/j5B7jvsK9J/xlgHP6L
         avW18bo8LK87yUzgrPIgPZBpeJJN4UCIxfNSENttp4MTfAfNxcIcSUppNGD/FAy6/WiT
         Uc29qS0BIxXlJT3tNpTbYZtuz0ZmlpBbqdw0Uwr+Bey5Tth8PS2MxEzC3GEII2dI4vTD
         vv6Q==
X-Forwarded-Encrypted: i=1; AL+hErF3sfmdg3X5j+igkQokPBrtZ89JLSkr8mgNjv8B0BOfqdwOef7J+WVlUao4FPxfvcWxlS7/8BCfMvK30j8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Jn53jA13LBbhIVHFdiXU50KlacjPxZUUBWLhpt7ZbvZJrY+Ga
	unX5au5AqY1uc0ennIOZBa7qCa7QkA7guUk2iTxwKGzMT6sbO5BnNqLqUA5ohyOS4jtgP4yMNs7
	cIXAgz2Tgk4sLlpGoChuc38BozZCJS2prXnWMUHmFpk2HQ605heKuLgetqbwvbhQm/wYQNiiKWP
	OlYyQSTvLo0b9YkfA/pMrAlmWpI9HBpGGkd2ZtzaK6Zg==
X-Gm-Gg: AZFdTZfQSozt/4GrHMUv64FKDW1af9FVh6+3szKJqm5n3dalJbpCdsbJZ9CEYeVE+WH
	3dk6FF6UEUPeObktD/8cn8QEzs6JtgFhqWuSZZi5xwpToj6qNErUM/u3KuBivKhH9FsFogoTvyR
	xSzCmeaAjFqarmSwSwTZpk+W/xYXCpe/oQ92A92mNJQleGMYNHFp/xznCZqNT7JddsOzAjiRYGP
	NOCH9zp3ynu2lUC6J1/K7Bwti+k5ThjKAfl3evWkMOkGftumSAt+aqWXwoLj0p1dslJjmTXeqs=
X-Received: by 2002:a05:6808:3026:b0:571:d883:d551 with SMTP id 5614622812f47-579789ceb9fmr27247507b6e.2.1796134840941;
        Tue, 01 Dec 2026 06:20:40 -0800 (PST)
X-Received: by 2002:a05:6808:3026:b0:571:d883:d551 with SMTP id
 5614622812f47-579789ceb9fmr27247475b6e.2.1796134840253; Tue, 01 Dec 2026
 06:20:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127-camss-hw-ts-v3-0-e4b6ad98ce9c@oss.qualcomm.com>
 <20261127-camss-hw-ts-v3-1-e4b6ad98ce9c@oss.qualcomm.com> <db12d1dd-d4dc-4272-858e-4a338410e352@oss.qualcomm.com>
In-Reply-To: <db12d1dd-d4dc-4272-858e-4a338410e352@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:20:25 +0100
X-Gm-Features: Aa3M54pFzHBA0OmLCCSuBhvFqnH76zp-LeSEb10fXzUELk1P6sf7bAPyQH2TMMI
Message-ID: <CAFEp6-1J5_MqRR2_dsTYPfuUK67xBKDE0vku+QPrsw8p7373Xg@mail.gmail.com>
Subject: Re: [PATCH v3 1/8] media: qcom: camss: csid: Add an operation to read
 the SOF timestamp
To: "Gjorgji Rosikopulos (Consultant)" <gjorgji.rosikopulos@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: Zc9rLREQnpAb_sxzS2d_7qDGPfi9lx5b
X-Proofpoint-GUID: Zc9rLREQnpAb_sxzS2d_7qDGPfi9lx5b
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1NyBTYWx0ZWRfXxR+h8jVQG03l
 SOeKJrAqE6YEBmrBhd8B1fEcQnsqMUzyCDCkNBJxlgpkBEa4y6Gkkme5IGRBf3sI7u3t6j+nF3r
 IBXioB4jzwlMEGdWRJ0xxJG4is+xfdw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1NyBTYWx0ZWRfX17Zyl4yVhJbj
 LMKpewk59dxQIAP1kWbwOtG5Z5CdW7XAfqa1XIClFVaowEje8cEdcdG79tc0kiImAlhoRFEvF0G
 kZ6yqlkBMCZ8MmR+DFmGySmVUV2uGRdIE3/NDxorPuyulRJbZPdV6NiBvuSG9+i6D4+Jx+1z0SJ
 BbtRKdYMtLf0fytCymxKIP6HXzOqW6E00Sm8pJe1EhfKVUe9oL7jkEv3G+K3H2HknPKaeXhYf0L
 1AP1k9lJIiEfQudOVV2mlW7Ik6A4N/S1zLQI/iie2rqrMYpnJrLGg3oeAfFdJUptuUeRoMHyuva
 /03JeiIFOfkM6dye7If7Df0fJljoALzFQkmR880oMcEorizV8vdaicqYC68MenYvWaO0QoUcIfT
 Kvnf+adDoAHQ9ne8FPtBjV+PxeGS6BFygEj/eSj/4UJ4YSz1OqX1WdhAc+0416OYfZB/W/hyg0m
 ZWzYrmjwYiEGrCyU69g==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ed7ba cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=n8IlR8rfZ27013JM:21 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=KKAkSRfTAAAA:8 a=i4Wmwefv-WSC_MBCiJoA:9 a=QEXdDO2ut3YA:10
 a=efpaJB4zofY2dbm2aIRb:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010057

On Tue, Dec 1, 2026 at 12:19=E2=80=AFPM Gjorgji Rosikopulos (Consultant)
<gjorgji.rosikopulos@oss.qualcomm.com> wrote:
>
> Hi Loic,
>
> On 11/27/2026 6:11 PM, Loic Poulain wrote:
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
> >
> > Suggested-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> > Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > ---
> >  drivers/media/platform/qcom/camss/camss-csid.c | 112 +++++++++++++++++=
+++++++-
> >  drivers/media/platform/qcom/camss/camss-csid.h |  19 +++++
> >  2 files changed, 129 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/m=
edia/platform/qcom/camss/camss-csid.c
> > index 588122beec854ae5b78de9997b68c7a81d4207e1..436478fe1f65642ff11ae37=
07df726d619801a8d 100644
> > --- a/drivers/media/platform/qcom/camss/camss-csid.c
> > +++ b/drivers/media/platform/qcom/camss/camss-csid.c
> > @@ -8,14 +8,17 @@
> >   * Copyright (C) 2015-2018 Linaro Ltd.
> >   */
> >  #include <linux/clk.h>
> > +#include <linux/clocksource_ids.h>
> >  #include <linux/completion.h>
> >  #include <linux/interrupt.h>
> >  #include <linux/io.h>
> >  #include <linux/kernel.h>
> > +#include <linux/math64.h>
> >  #include <linux/of.h>
> >  #include <linux/platform_device.h>
> >  #include <linux/pm_runtime.h>
> >  #include <linux/regulator/consumer.h>
> > +#include <linux/timekeeping.h>
> >  #include <media/media-entity.h>
> >  #include <media/mipi-csi2.h>
> >  #include <media/v4l2-device.h>
> > @@ -37,6 +40,16 @@
> >
> >  #define LANE_CFG_BITWIDTH 4
> >
> > +/*
> > + * The CSID latches the global timestamp counter on SOF. That counter =
is
> > + * the ARM architected counter, 56 bit wide and ticking at 19.2 MHz.
> > + */
> > +#define CSID_TIMESTAMP_WIDTH 56
> > +#define CSID_TIMESTAMP_MASK  GENMASK_ULL(CSID_TIMESTAMP_WIDTH - 1, 0)
> > +#define CSID_TIMESTAMP_NS_MUL        10000   /* NSEC_PER_SEC / 19.2 MH=
z, reduced */
> > +#define CSID_TIMESTAMP_NS_DIV        192
> > +#define CSID_TIMESTAMP_MAX_AGE_NS    (2 * NSEC_PER_MSEC)
>
> I am not sure if we need to move this in to per csid hw implementation. B=
ut as of today
> all of the hw use the same timer/precission i think i am ok with this as =
well. Just do
> add note.
>
> > +
> >  #define MSM_CSID_NAME "msm_csid"
> >
> >  const char * const csid_testgen_modes[] =3D {
> > @@ -779,9 +792,11 @@ static int csid_set_stream(struct v4l2_subdev *sd,=
 int enable)
> >       }
> >
> >       if (csid->phy.need_vc_update) {
> > -             /* Set to -1 as we want to do atomic_inc_return to read *=
/
> > -             for (i =3D 0; i < MSM_CSID_MAX_SRC_STREAMS; i++)
> > +             for (i =3D 0; i < MSM_CSID_MAX_SRC_STREAMS; i++) {
> > +                     /* Set to -1 as we want to do atomic_inc_return t=
o read */
> >                       atomic_set(&csid->sof_seq[i], -1);
> > +                     atomic64_set(&csid->sof_ts[i], 0);
> > +             }
> >
> >               csid->res->hw_ops->configure_stream(csid, enable);
> >               csid->phy.need_vc_update =3D false;
> > @@ -1370,14 +1385,107 @@ atomic_t *csid_get_sof_seq(struct media_pad *p=
ad)
> >       return &csid->sof_seq[pad->index - MSM_CSID_PAD_FIRST_SRC];
> >  }
> >
> > +atomic64_t *csid_get_sof_ts(struct media_pad *pad)
> > +{
> > +     struct csid_device *csid;
> > +
> > +     if (!pad || pad->index < MSM_CSID_PAD_FIRST_SRC)
> > +             return NULL;
> > +
> > +     csid =3D v4l2_get_subdevdata(media_entity_to_v4l2_subdev(pad->ent=
ity));
> > +     if (!csid->res->frame_sync_en)
> > +             return NULL;
> > +
> > +     return &csid->sof_ts[pad->index - MSM_CSID_PAD_FIRST_SRC];
>
> In the multistream patches i have added helper pad to port which does thi=
s
> conversino maybe can be taken as part of this series since i belive
> will be taken before multistream implementation.

Ok I will look at this.

>
> > +}
> > +
> > +static u64 csid_timestamp_to_ns(u64 ticks)
> > +{
> > +     return mul_u64_u32_div(ticks, CSID_TIMESTAMP_NS_MUL, CSID_TIMESTA=
MP_NS_DIV);
> > +}
> > +
> > +static u64 csid_timestamp_to_monotonic(struct csid_device *csid, u64 t=
icks)
>
> Some comment of the function will be good to mention that if arch counter=
 is not
> available it will return just the monotonic timestamp.

Ack.

>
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
> > +     if (!ticks && atomic_read(&csid->sof_seq[id]) =3D=3D -1)
> > +             return ktime_get_ns();
> > +
> > +     return csid_timestamp_to_monotonic(csid, ticks);
> > +}
> > +
> >  void csid_sof_event(struct csid_device *csid, unsigned int id)
> >  {
> > +     /* Read before the sequence number below, which arms the first SO=
F */
> > +     u64 ts =3D csid_hw_sof_ts(csid, id);
> >       struct v4l2_event event =3D {
> >               .type =3D V4L2_EVENT_FRAME_SYNC,
> >               .u.frame_sync.frame_sequence =3D
> >                       atomic_inc_return(&csid->sof_seq[id]),
> >       };
> >
> > +     atomic64_set(&csid->sof_ts[id], ts);
> > +
> >       if (atomic_read(&csid->frame_sync_users))
> >               v4l2_event_queue(csid->subdev.devnode, &event);
> >  }
> > diff --git a/drivers/media/platform/qcom/camss/camss-csid.h b/drivers/m=
edia/platform/qcom/camss/camss-csid.h
> > index ccafdbf3a9fe0c282da68ccdd04661b3fab81ff5..f7c0935ea25cee5ac87cca4=
70803a7391c12f9f0 100644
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
> > @@ -179,6 +188,7 @@ struct csid_device {
> >       const struct csid_subdev_resources *res;
> >       atomic_t frame_sync_users;
> >       atomic_t sof_seq[MSM_CSID_MAX_SRC_STREAMS];
> > +     atomic64_t sof_ts[MSM_CSID_MAX_SRC_STREAMS];
>
> I think we should group those two in structure
>
> struct {
>         atomic_t seq;
>         atomic64_t ts;
> } sof_info[MSM_CSID_MAX_SRC_STREAMS]
>
> I believe it may grow in the future. I am not sure if _info is needed it =
can be just sof.

Ok, looks like a good idea.

Thanks,
Loic

>
> ~Gjorgji
>
