Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796222590;
	b=GbIiQQOJ5N7Gz8yBmq0ol1F4T6Ksq2qjd6e3ujgwS9A4pMEbCQX/Ot/nuCYWXQ/qnMsK
	 1I+X1JwOawZOhSGfWfMq3tjSPS2TsRWaA7zaPJoawaUCPyd5pDQw77Ma6iu2zWg3oGJS5
	 QzrM6G5pYie14YEsiDMZARHhNHMHGTtgJ8hu6fr8A+OgjCDkS7LJbjeFSKHXiABuaTLe9
	 35kpH+OZTC89K9k6R3JfYli9aqLhaeRk+TRtO22R3bd+rt/ncMHoFtq+7A0hzYf+gJmSv
	 CMIc2ashyvZ7JTWyAgCR+9MPc325afPpX/HTvGmu+CDrou19WjCEEwfFe4J97nnXgNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222590;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1Yzr+YANq9pgUakmPnlzqclRjDmPsRwHuRwkfOrHZjk=;
	b=vx6anEC3I9fdLk4y2vQ7UA8zkqpntxPXc5OHu2pMczJU6qB7blT4eishdOFSK1P37pod
	 5BSo2MdPEMM2nJCpIvZu03ZW4uqTJYmuNKdHj+jLCZNzaAlOKEm4HKlt7PkBGbDVf5pQu
	 lrQ/IkEXqKtS4dn+FDGT1gHZ5gjMELF7+u3YqZYkdH9sTyjqinpR9jdnw9XhFXlrN+suW
	 MwRCav8h+2KqiATqSs8WMlaLLaUDjyNBKKWi03fPyqOo0UyMWUYFSMZJQFqqOaQsfqABk
	 +vf2nqvqXdQCUfLUcDJibMK3GEqDm8zSc4dFQB/SIowH0UDfOj0HvShJmY22cNUsFQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpnAe1xe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Gghm/XB7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1086A606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1086A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpnAe1xe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gghm/XB7
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQNLT670268
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 14:43:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1Yzr+YANq9pgUakmPnlzqclRjDmPsRwHuRwkfOrHZjk=; b=bpnAe1xeZsDQ+GmW
	5x7H4li6oUE53J3yTkC6eJozxzFrwLkGvGWXJG7mMA+chez+r5AvUAUsi+WtJpIT
	xKLR/uSAGl1hEVH1Qb0v0Pwe/dfTBG2GSFCwYZovewTIDjPnzT+nmcuGuPnD2Eme
	B50K2p1uP6Whz8wN2RK4veoNhlWcBT4edfGCg9G5C2vrdtyIZlo65CbW+bz9KGUw
	2oBf3I5PrkfD5I4J7CRw6eo7pxYA4FgK/CzvfBgrfMw7GBsJ1LdicS7D/qOGtnku
	w2P9DFBFE6YjrvAhb2t6NaSaaOwmN1uCblXBnQUD+93Q62kR0qjymH3pKgy79QHE
	bVxiaQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jak3y0mmu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:43:08 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94961511b61so2087687685a.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:43:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796222588; cv=none;
        d=google.com; s=arc-20260327;
        b=r4wMChxNQUio0r4fTuQxoGLXuuBY34XRMfxXcDFbRbEMjyVR5ZfUAWI1DjSpaor+mr
         isfsR3QS8CgGTA+ZNp4GPe+reRqLB4pIdhiki/etY5qTqxt1TgKskQtUcGUjYS+oB3Wj
         APdVb0MJexMWGmQ90p1jIClG3ElMYbDyseNPiAZQKQg8d+25OtMZGB7JzpThL3iefcpo
         9c7wIR9PQSL5MQIZSYEr94WQtJXA7Fl/lrRmWG7ZDlYlaOOf7HttlaO1SrHg2794+AFv
         rOwxvoMld3LVtcP7RaGqUhGgJ6IxD9k68iT7dh+ZazcyR+ah4fJnzCmrjKVK2HxpjuL7
         r+wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1Yzr+YANq9pgUakmPnlzqclRjDmPsRwHuRwkfOrHZjk=;
        fh=wj310AP3pr31dl+y/dv+FQur29oarFaPPCeVr9emALo=;
        b=QkFFrY3fsiUgy9JY8kBhVCEIOMX4wWC2oQEJ7i0h9Ji034Iz7KcKDZkWIwP8wwMrPw
         UKqnMlbclO4FCsnxVXtCPtbwaOwldx6J2lnfGvWGwMD3Ij9nqXSzqB5DDC+B1L3q2T+4
         MHCu65pIEB9ldxitmpwEPG7A0THi4/AgKLtXz3wAlMyXSYGJrtR/MDAA059ftwG3iqpZ
         BHbR05zt5oB/BLyXiPzGBDB3QQLvnk9DL9FczQeLTEREGk6sJQ5U82DCQ+7HoLGzPXht
         aUYnGwM1G7yH8hJjd0Npf+KMfiCqEJhWfo+qK0v5MK/qLDgeReSecVL3r1tmLcJSwoSY
         Vlkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222588; x=1796827388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1Yzr+YANq9pgUakmPnlzqclRjDmPsRwHuRwkfOrHZjk=;
        b=Gghm/XB7eO2OY+EFt5XHLLgFloZvvn2F5L1Kj+AFQi9Wfef1T4bIFYRl0u2wvik8kz
         2IdvPNuxC3QD2wk+SJAMnyZyUMs2z/ZOCOriDL0N4mFjOmHKRiUvLZ/l63kAlYSfmKs7
         arGwOG4eSjnZp1CsiT/vw9qM5KR/q5fqggL/y/pfVhI9D5dHyp8QKXQh3J1Z9OQZbVuV
         dUup2H+u11Mzi9mmhKnUlRHzlmgGpk8XM9H33gpRlV/qaqhNs9nCmS/dzpfvU6Lj3IqR
         JvciVWJu4oiB1xGYTZBqCwJZEASLDjDYeH85h6sgWRvreRopbR/qNqxTA3M3hHNocDz0
         13nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222588; x=1796827388;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Yzr+YANq9pgUakmPnlzqclRjDmPsRwHuRwkfOrHZjk=;
        b=YZ204ejDIsUnd797w89mdS4yQP53mWX3qK1qHr3MrlXX5TfWNY1Pxz9v1YhcGobjxU
         6OqAVopvsQsSggvN8EOG0dtd5B2TZJSP7FDtt2GBqHvWk/GnOxXlc19F9UwVcgVYsL1F
         PcDMa8DMmTcXvoKd6BwQ6lpVO7ZXOMx0p7QTcNebQhEIkBh1NmgNV358R8VWQDIQC/H/
         dfBVnMsyHszcypPLxmXJI6fgj62rwOKEnRZkT3hQzLOp+X0iPQ0KIZZw4C1O5NstemXW
         ELHWbZdnT/iF0x4jyhA9b83QlgJbGwcsPeU+7HXTfOwhyggl3LnjuGkJTp8gYK1pNNFO
         4NeQ==
X-Forwarded-Encrypted: i=1; AL+hErE+caZd+tdtzIHLJja3cJsVnA+LNKwQITGKRcVbOvLKoFPABvr2qkTWvMYeNwymGgbaaMY1lLRniwKYSyQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9x6RtlBitaCbOWrTCdsWb6rpjVb3a2tgdpEbbLR1W1LUCORefN
	4B8SJV3wXAOOhaRW5pJK1BP9b6mGJkMXADM52Yyjle/9/qSSuwTLbnnSc9AS3A0QDPqrXiP1ru9
	cn64LIrgD1g8qL2crNjQStacdyA4sMXPC7JGXPNq4r7Wbuk0+l3b32MvkPIoQdczBSj6YK7XUN8
	b4HEVLdVXY/plwVddeaawza5ZprVqjBo3WrjJZiq3KZw==
X-Gm-Gg: AZFdTZesAtCJb08Da9JlFI/6mxXwlAULB8Eqf2I1ZSsM/+14s6K9EYGif3eKUPpCH7L
	0dyEIqjp6O7P7X3w/N0w9S3Feqw8135miUnLWebwGdPqDbuDw1hsW8l66UjOO6weutUNjv7tXGK
	C+dCdPfOqks5IJh+ftQA7YoSx6NhQvD8LTeBN2LQbIR6oQfuIy9CFNByMDsHnIVZ58S6z6AuUz9
	rW7+gSPiOLIc0ZJ97BwF7M38a6vycUBG8lE3JQGE4hB2tX94bcS0khYSex2yRTSlhOlECTUZV0=
X-Received: by 2002:a05:620a:4408:b0:945:d852:1618 with SMTP id af79cd13be357-949bab14280mr7459873385a.70.1796222588055;
        Wed, 02 Dec 2026 06:43:08 -0800 (PST)
X-Received: by 2002:a05:620a:4408:b0:945:d852:1618 with SMTP id
 af79cd13be357-949bab14280mr7459866485a.70.1796222587217; Wed, 02 Dec 2026
 06:43:07 -0800 (PST)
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
 <20261127-camss-hw-ts-v3-7-e4b6ad98ce9c@oss.qualcomm.com> <a1b8fc8f-db33-4bce-8119-2bc2bd652906@oss.qualcomm.com>
 <CAFEp6-0r_Q8c2neRF6=ttA94xwNR_HD27jctX5-yGFpS9Zx1rQ@mail.gmail.com> <804c1f0b-35cd-4a82-b67c-8c6397db8ab8@oss.qualcomm.com>
In-Reply-To: <804c1f0b-35cd-4a82-b67c-8c6397db8ab8@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:42:56 +0100
X-Gm-Features: Aa3M54qJEVF1lS-TIEgHaZa8vXIL8H2GX_h4_qOyp9pUwqrUnzUvFO7uMOhMNDM
Message-ID: <CAFEp6-1KO0XNic92xqVmgorw45MprqSDD6bBN-+W3ZTY_wL-EA@mail.gmail.com>
Subject: Re: [PATCH v3 7/8] media: qcom: camss: Timestamp buffers at start of frame
To: "Gjorgji Rosikopulos (Consultant)" <gjorgji.rosikopulos@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: hmLHZShyxF0vJcuA1tsIXsXDiViVZZ6M
X-Authority-Analysis: v=2.4 cv=NPdAaE6g c=1 sm=1 tr=0 ts=6b102e7c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=GDF0doifCFUwQklwMc0A:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX9NL0Zierbc27
 T1P+ZzTY681Vo4oJxYtgMGiy9EvkpImcqYtXanZF89AefbbJ5/gPWXj2zeyYnpN/3LG/nPtYkzZ
 9V2xJNbUEOI5xUo0wQP66GcdR/GHwEeYe9AIlNT7l3hsUR6PIyfqGe9FQ12K9Xvs+FCKoD9y82V
 k0kSk7eUYn+aYBt0trGCF2NUlCLNL6PquFWVNn0iEQeVlLaaVjk5dz7KAmQXLdyOaW4OyfQT/VY
 8X23WOKga3u+gyAEqWpc3RfCpuXj/B0JI0di5DySfidJStdbtWo+MiXtyFanEjM4y1NL+aHE502
 t2v0Jr2RsXbev86AYwWS9n8uM6LXtB78hKusu6bp6iC0pCpGvRqqolax8GdFA0R5UxdWyB2k+5d
 8kudIqMqSG0RHuMMbnkCmm8VyIlK1WmPVyboygGdRsE1+qU/dWH2LU3bwCZQ4t29L4EpYeSliaZ
 8KgTOqbkbbFJ0xOwibA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX/BOudpFl2kQc
 eTYn388N2D5lFY7ep1MOfvWOEXN9bzsH/Mmmwxg+J37Bp1MWZAOC9waSxgEG17SGe4aV95SIfru
 OH7BbXZsqM/x7pM+Kxg5jQlIsfN1cxA=
X-Proofpoint-GUID: hmLHZShyxF0vJcuA1tsIXsXDiViVZZ6M
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020058

On Tue, Dec 1, 2026 at 4:39=E2=80=AFPM Gjorgji Rosikopulos (Consultant)
<gjorgji.rosikopulos@oss.qualcomm.com> wrote:
>
> Hi Loic,
>
> On 12/1/2026 4:41 PM, Loic Poulain wrote:
> > On Tue, Dec 1, 2026 at 12:53=E2=80=AFPM Gjorgji Rosikopulos (Consultant=
)
> > <gjorgji.rosikopulos@oss.qualcomm.com> wrote:
> >>
> >> Hi Loic,
> >>
> >> On 11/27/2026 6:11 PM, Loic Poulain wrote:
> >>> Buffers are stamped from the write master done interrupt, once the fr=
ame
> >>> has been written out to memory, while V4L2 defines vb2_buf.timestamp =
as
> >>> the time the first data byte was captured. Use the SOF time the CSID
> >>> already computes instead, handed to the VFE the same way as the SOF
> >>> sequence number. Hardware without SOF tracking keeps using the buf do=
ne
> >>> time.
> >>>
> >>> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> >>> ---
> >>>  drivers/media/platform/qcom/camss/camss-vfe-17x.c | 7 +++++--
> >>>  drivers/media/platform/qcom/camss/camss-vfe.c     | 8 ++++++--
> >>>  drivers/media/platform/qcom/camss/camss-vfe.h     | 1 +
> >>>  3 files changed, 12 insertions(+), 4 deletions(-)
> >>>
> >>> diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/driv=
ers/media/platform/qcom/camss/camss-vfe-17x.c
> >>> index 4972d3ab65078387735ef2e853bf1c9c3d82baee..6b8df1f6e2a731ccd0e73=
9edaa82221c18203f74 100644
> >>> --- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> >>> +++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> >>> @@ -472,7 +472,6 @@ static void vfe_isr_wm_done(struct vfe_device *vf=
e, u8 wm)
> >>>       struct vfe_output *output;
> >>>       unsigned long flags;
> >>>       u32 index;
> >>> -     u64 ts =3D ktime_get_ns();
> >>>
> >>>       spin_lock_irqsave(&vfe->output_lock, flags);
> >>>
> >>> @@ -490,7 +489,11 @@ static void vfe_isr_wm_done(struct vfe_device *v=
fe, u8 wm)
> >>>               goto out_unlock;
> >>>       }
> >>>
> >>> -     ready_buf->vb.vb2_buf.timestamp =3D ts;
> >>> +     if (line->sof_ts)
> >>> +             ready_buf->vb.vb2_buf.timestamp =3D atomic64_read(line-=
>sof_ts);
> >>> +     else
> >>> +             ready_buf->vb.vb2_buf.timestamp =3D ktime_get_ns();
> >>
> >> I am not sure that this correct thing to do. WM done can be received
> >> after the next SOF in pixel path. I think that i have commented this f=
or the sof_seq as well.
> >> The proper way is during SOF or RUP or EPOC to check what is the curre=
nt active
> >> buffer (which is filled) and fill the sequence and timestamp there.
> >
> > Probably yes, The assumption here is that, under normal operation,
> > WM_DONE is received before the next SOF, so the SOF timestamp stored
> > by CSID still corresponds to the frame being completed. If that
> > assumption does not hold, then we likely have a more fundamental
> > scheduling or throughput issue.
>
> I am afraid it is not scheduling or throughput issue, it depends
> on vertical blanking of the sensor and output size of the IFE (IFE
> has some delay because of the line-buffers). So there is no guarantee
> that you will receive them always in same order.
>
> >
> > That said, I agree that explicitly associating the timestamp with the
> > active buffer would be more robust and would avoid relying on this
> > timing assumption.
> >
> > Now, the question is to find a reliable way to identify the currently
> > active/filling buffer from these events (SOF).
> >
> > For example in the sequence you describe we have:
> > SOF0 SOF1 WM_DONE SOF2 WM_DONE SOF3...
> >
> > When processing SOF1, which buffer should be associated with that
> > timestamp? Is SOF1 received because frame/buffer 0 was dropped, or
> > because it already corresponds to buffer 1?
> >
> > We would need a reliable way to determine which future WM_DONE event
> > should be associated with a given SOF event before we can safely move
> > the timestamping logic there. Otherwise, we may simply be moving the
> > same ambiguity from WM_DONE to SOF.
>
> In the ife implementation posted we have used the:
>
> bus_wr_addr_status_0 which contains the
> last consumed address and can be read after buf_done.
>
> bus_wr_addr_status_3 which contains the
> Current buffer address which is filled.
>
> With those two you can make association of the buffer
> filled during the events.
>
> Even further you can monitor what is the hw fifo position
> in respect to the sw queue and keep them in sync if some
> big delay happens during the irq handling.

Ok agree, we can handle that by having the VFE line register for the
CSID SOF event and tag the buffer the write master is currently
filling.
Can we do it as a follow-up though? This series aligns the timestamp
with what is already done for the sequence number, and the per-buffer
association can come on top, especially with the vfe/ife/line upcoming
restructuring.


>
> ~Gjorgji
>
> >
> > Regards,
> > Loic
> >
> >
> >>
> >> ~Gjorgji
> >>
> >>
> >>> +
> >>>       if (line->sof_seq)
> >>>               ready_buf->vb.sequence =3D atomic_read(line->sof_seq);
> >>>       else
> >>> diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/=
media/platform/qcom/camss/camss-vfe.c
> >>> index f9bd2367671f6e50c6948a6405f78b8c2b03e5f7..ab4edb14ed7486724f12f=
bd024e0600d70f8355d 100644
> >>> --- a/drivers/media/platform/qcom/camss/camss-vfe.c
> >>> +++ b/drivers/media/platform/qcom/camss/camss-vfe.c
> >>> @@ -456,7 +456,6 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
> >>>       struct vfe_output *output;
> >>>       unsigned long flags;
> >>>       u32 index;
> >>> -     u64 ts =3D ktime_get_ns();
> >>>
> >>>       spin_lock_irqsave(&vfe->output_lock, flags);
> >>>
> >>> @@ -474,7 +473,11 @@ void vfe_buf_done(struct vfe_device *vfe, int wm=
)
> >>>               goto out_unlock;
> >>>       }
> >>>
> >>> -     ready_buf->vb.vb2_buf.timestamp =3D ts;
> >>> +     if (line->sof_ts)
> >>> +             ready_buf->vb.vb2_buf.timestamp =3D atomic64_read(line-=
>sof_ts);
> >>> +     else
> >>> +             ready_buf->vb.vb2_buf.timestamp =3D ktime_get_ns();
> >>> +
> >>>       if (line->sof_seq)
> >>>               ready_buf->vb.sequence =3D atomic_read(line->sof_seq);
> >>>       else
> >>> @@ -532,6 +535,7 @@ int vfe_enable_output_v2(struct vfe_line *line)
> >>>
> >>>       csid_pad =3D media_pad_remote_pad_first(&line->pads[MSM_VFE_PAD=
_SINK]);
> >>>       line->sof_seq =3D csid_get_sof_seq(csid_pad);
> >>> +     line->sof_ts =3D csid_get_sof_ts(csid_pad);
> >>>
> >>>       spin_lock_irqsave(&vfe->output_lock, flags);
> >>>
> >>> diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/=
media/platform/qcom/camss/camss-vfe.h
> >>> index c37526caf9a6fc052c3f4ab4215e635167f6da95..8eda4592257169d04027a=
9a3c45233ac937eecae 100644
> >>> --- a/drivers/media/platform/qcom/camss/camss-vfe.h
> >>> +++ b/drivers/media/platform/qcom/camss/camss-vfe.h
> >>> @@ -95,6 +95,7 @@ struct vfe_line {
> >>>       const struct camss_format_info *formats;
> >>>       unsigned int nformats;
> >>>       atomic_t *sof_seq;
> >>> +     atomic64_t *sof_ts;
> >>>  };
> >>>
> >>>  struct vfe_device;
> >>>
> >>
>
