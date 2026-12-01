Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796136080;
	b=HYgRRagRKkhwuC1t6PSdz6LOd9nApUT1Sw+9fwBvSlOhixh6DgOLj/TuqcjjrpPH6Z2T
	 nQYUp1PDg/B4sky3WNGsP3L0/LpfDbbVJS/eRKDLvy1KbW+0JDjuYgro2D/WT2Shh1C27
	 WsmuPP51HLgFWWpJC6+ooKNPbR9+3g+irxGxeLTLT468ocpjbJYi0yYc9b1yBiXM5aDMl
	 MgmX1hdPQ2rtT/UG90x9V+M6vSnWr/jOfdLPmv86LzlH4T+tr8B7bjzMBKoef1R2OHYpO
	 ba6BVD2jWPbydIWRiysUbkD1eKHlxmSP/6NT9luHDO73wWBioENjYpX5J0Kbg6k+RdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136080;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+zyUFgOUxL0062eGT+6Pk259NFxoGkNiZHNgRI+XPy8=;
	b=W8u4cyy8+lYwixueTZjdBdwk2WB7akRaj3gKWoNTzbtZRYExpZqDk1skafLqtHRDgSZy
	 IE7LAWPzB2BNdf+Vwl87Em7IPTM0coxdTUhN9c2IVX/hKNiuuyrGE55n0xQ24OqRyNqip
	 m/fykIyEDdTm60P91qBiUorHhgMElCLFztVz/lBBQjUgxyxJmCn9s4dimpv4Ec4ixEKu2
	 C+d7YnVmpoPqAOTzf/P8u35XrXaFxyUxz7/gH4PQgA9N2xruC21V9wICyp3gPCBg+K1gq
	 pArV9oNwbAUqGbXkCNBgjMj5EZRgwc2arnA1VhNMLnlQEZVxXR1egVG7v7QjqTUbV+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATYGrrvv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O6Ku7bVa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFAFB606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFAFB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATYGrrvv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O6Ku7bVa
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D2PvK1444236
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 14:41:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+zyUFgOUxL0062eGT+6Pk259NFxoGkNiZHNgRI+XPy8=; b=ATYGrrvvpBzf4coU
	sIDd+1uZWeaESShxgVenyzimWsZfLumL1gFAuk8osXkEh6U0r+8iZ+sguiPHk2Z6
	vzRuxSzk7tbXkOIXs5IktGMYlsoah2jKcOP/t32wKmZvSpWPdy6/OEuRctaqo8qa
	rMg4aI3E6QFLHFxhSOWM0ujjM1MjToCxHHw4VJ/o+cOhJEqP5Jn99J18Brktas3m
	6CUEH/uZjvcmlvyvGhLAsKkj7uBNfQSENG2Z16ONu6f2Ga5jswldzCConQJXW4iq
	vp1B1myxyaCTHcVfmfIrKBz6WM4WEIlUcY2g8cLWa98MuZYolzlmJdaKgt9okvwN
	w94V7g==
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg9ew0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:41:18 +0000 (GMT)
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4ab8b4887d4so8156058b6e.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:41:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796136078; cv=none;
        d=google.com; s=arc-20260327;
        b=W0gJ8y7+7EvUktAjEITZsNemGqFxeoLWV9dvN+9rbqI3Asqu5a2m83WoyLQl33IFxW
         34S8vfFHVQdhJsXDAoQOzDtW+Cg7TBfC6dpdAm9+6gUeS91ZFHaLcIyzcwaL+z17sFfm
         wH1gNJVOKJgKMGuvG796GBodSQKhYyo+q8d8rc3eDoIBTrVsZSkbuTPV93B+eHHRYQfB
         985k44xUtcUhnA3JzEeQTTz8drujMDz5wI8txLtx8LYedXyNsNXtPu+e5gDnWSeXDXiM
         LJqNY6CG8lXoV0ZBXppwG8iNsVPvNHSC70e+YidFJt0VsMdVisjS5J8k+IHOb5S2/piv
         I9SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+zyUFgOUxL0062eGT+6Pk259NFxoGkNiZHNgRI+XPy8=;
        fh=eLmEVfXnmSVK7v9/Yp0kfEcDTXlFzfg9lAXe/BiNbX0=;
        b=ChsybvDRTrHxysG8jOTxdZdcBxpLVwhp1fBekBeh1O1wIFQPm079SFFNRY9uu21o91
         nTKXJGYkzucb7JRtWt5YwTmSn34/ni0N6haOfGaD3s6F/As7BNxligJ/G9F/cdUSsPrY
         jsehikwBFB2nmyLnU/ljrDRm221xhFD32196B37EWHgFsnSa411vohe8yLeOTMaBjjyp
         rGNel2V8n9ftPxA+iigYLHeIZmUF2VDbpRt3DCFkfKp40uemBvU14AyOlTcphk+gRdjG
         9M/eYqA0NPe20kci0Knrel7BCFifzeWtrpn/9hqGUw43KCKiHbtLVxBpS7eWSj/ANi8o
         xFng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796136078; x=1796740878; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+zyUFgOUxL0062eGT+6Pk259NFxoGkNiZHNgRI+XPy8=;
        b=O6Ku7bVaRHtsoinj2uFyecICHltilmkEdmnPShD0qFXXQIN/6DfVGffMFRwy9dqUeo
         O9iuC6vuuG637zMhWQjBb8UMTFfr1H7n6VZ6YsQgt2PG81jGTCoWvsFmWuL5OzVSCeQt
         Cn138LWk9VYNKAdjcPw2z+IIM0jvj6b4B1PFoxUzzJHaO1W2Xye0lUy5JuVu7iXL6Zqa
         B2kAeGZJH0m36YqtA5JXIgh2LZPX19KWn7Z9UdK/H20Tdi2/e9S9H4vsSh1H7Z6g/XaX
         MSTmtKAHa6qG3Qkp6HbKvYt4cBlWlXlUZ+DkOcUEoVohEshX+wXTBl8RN/0dAex2EDIF
         iFhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136078; x=1796740878;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+zyUFgOUxL0062eGT+6Pk259NFxoGkNiZHNgRI+XPy8=;
        b=lp3/hqLaIIJinpS3V9c2zNmhfaR6X2SIeh7qDK7xHMPsw7EJX2hUCfmjoLjBSv5ifG
         vwOHh0OdyioxpWDV1alS4IeGRgC8FP2/Fpi2b+yOH55uCR4fi2G0ESOqXFOYBMwD2dn6
         4fJeCSuc24gEEvxAsdgnTlz7XwuN7lBfy+G5dzDtlE79x/fcvAFwsJQ0gyUk/t4xrdoQ
         eYMzwTL5O6NNc5/l2Syhs6osb1SdMhxJxAlL1YMS2Qhviqf5/kw6OTk4QCULwxdZWIms
         6YYjyjH3MhBPZMzLhNfmD5CNlPVD4rcFyeQJMBE/E9uC+p5meagG1ggwvW5yC/hU4Hns
         p0dQ==
X-Forwarded-Encrypted: i=1; AL+hErEmV/unfWITC9zRKCkgdXVTzjoNkr4g1sNAptcGaJFFn09Nqc/uggJAdJ6MDx2ak5PkzTsCCZgPqky0aog=@vger.kernel.org
X-Gm-Message-State: APuU4Z/I48P9Ps/o0CRP7EZH74pU/V3k7YgpPd50VvEIuUXVa8B5c8pN
	rppPzfb1SDpp8r4dJDOzc0bd8ryuBauhhuY083oTTIqXmYWSaNTMoH4ixFM4Q6s2PhSR9SAhVTz
	tN+gKAs0XjuyjogKYdFveQZpQMTWw/Es/XOC/v569qHvJiQA13vYWHpntnZlCtjK9AEVbUINYma
	16qVaRvBXr/IiiIqrgNVkrwYYLEfAVefDqQrvk8ENFSQ==
X-Gm-Gg: AZFdTZcqLFRNvcGDl6re55yyNmmqyDRe0CIA2rWLyGYivAirfns7eEHy2Y7ejrLOT41
	yG3/9MoEwoxtZB456Cb33Mb6d6q4qzpxbyax4oOXV5ujO3BNOKFn1f17e6FwNpAhPOayXhwrPsZ
	HYqdQWbcNNS9Fnr6Z+niYkH3/jSBQvofiImznJN5W3I2tdhdZKgo1igM9xwvsl6ngw4hnhfndpS
	V3afkPTZXiI7ftNR1RVg5Wwy/cHcDpZqGw5wJslo5TtOYOwgBnla8+utPX7AxHpa5mHThxEgK4=
X-Received: by 2002:a05:6808:19a8:b0:56a:716f:e239 with SMTP id 5614622812f47-57a0a10c7c8mr38267286b6e.12.1796136077724;
        Tue, 01 Dec 2026 06:41:17 -0800 (PST)
X-Received: by 2002:a05:6808:19a8:b0:56a:716f:e239 with SMTP id
 5614622812f47-57a0a10c7c8mr38267266b6e.12.1796136077233; Tue, 01 Dec 2026
 06:41:17 -0800 (PST)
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
In-Reply-To: <a1b8fc8f-db33-4bce-8119-2bc2bd652906@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:41:04 +0100
X-Gm-Features: Aa3M54rG77FoYU5y1n3Jms9UV85iR-q-nmPGMtO09rU5yhjpGlBO5IWCA0LQeUc
Message-ID: <CAFEp6-0r_Q8c2neRF6=ttA94xwNR_HD27jctX5-yGFpS9Zx1rQ@mail.gmail.com>
Subject: Re: [PATCH v3 7/8] media: qcom: camss: Timestamp buffers at start of frame
To: "Gjorgji Rosikopulos (Consultant)" <gjorgji.rosikopulos@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: Zqpm_jqmrlMn9N_tqk9tjCWZDbUzkQ82
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0edc8e cx=c_pps
 a=AKZTfHrQPB8q3CcvmcIuDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=61eosLWR6pIHzJddI_8A:9
 a=QEXdDO2ut3YA:10 a=pF_qn-MSjDawc0seGVz6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfXyq9BEY3ULObP
 +qw6fbqxdii+uUEHsidna2UlAys6W/Ukhj82jL5rb8X0R/GA4bM3NMHlPDkk/QxjnoOhtDyfldJ
 Tx7jhR0SA/yTe+6TEUGto91aSwxrBAPr57t4fa2SYjJR6H/amztF9wtV2I1PXRqj87mSVxFPLZ0
 ag5Nr0y6+UjDbr27ktIDUh396U14nMHeQ1MIlmWh8ATczQbgvCDWOUuAZd/k/pYlj5VsS3yQZqT
 tjFg/3zd/4ubWTJV5nF2/YQww4PNdhtmQwg+UWiTWv6SbiMiN/KJ5IqSWGcaxvLNnwNcrMBUzqw
 b94jHgmdRDgi06EENw1qO7ppjZPwsvduTtR/vQ4GfXHgkluGI31qNbZ/umCy0FOEdjwkPHQkKBb
 Q8+z7mgMuFzGmmWDf7rZhVKOU2E8Raja9KuJETX+V0nKdZjlEzzWLdXLdOYkTmTc+HbElROAiZF
 YOfeUdAm8MayitUq0Lg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX668JfVpGjMNW
 Twls0sQyUuhZmpVBWW4Yp41vUbalkVL7A1yJxaxc4ZR1qLQiYA4joumfSMd1yee5RFTX89qHcmD
 UyisEwSCEXdLZ6zOxsXtXTziKzJf9nA=
X-Proofpoint-GUID: Zqpm_jqmrlMn9N_tqk9tjCWZDbUzkQ82
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010058

On Tue, Dec 1, 2026 at 12:53=E2=80=AFPM Gjorgji Rosikopulos (Consultant)
<gjorgji.rosikopulos@oss.qualcomm.com> wrote:
>
> Hi Loic,
>
> On 11/27/2026 6:11 PM, Loic Poulain wrote:
> > Buffers are stamped from the write master done interrupt, once the fram=
e
> > has been written out to memory, while V4L2 defines vb2_buf.timestamp as
> > the time the first data byte was captured. Use the SOF time the CSID
> > already computes instead, handed to the VFE the same way as the SOF
> > sequence number. Hardware without SOF tracking keeps using the buf done
> > time.
> >
> > Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > ---
> >  drivers/media/platform/qcom/camss/camss-vfe-17x.c | 7 +++++--
> >  drivers/media/platform/qcom/camss/camss-vfe.c     | 8 ++++++--
> >  drivers/media/platform/qcom/camss/camss-vfe.h     | 1 +
> >  3 files changed, 12 insertions(+), 4 deletions(-)
> >
> > diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/driver=
s/media/platform/qcom/camss/camss-vfe-17x.c
> > index 4972d3ab65078387735ef2e853bf1c9c3d82baee..6b8df1f6e2a731ccd0e739e=
daa82221c18203f74 100644
> > --- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> > +++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> > @@ -472,7 +472,6 @@ static void vfe_isr_wm_done(struct vfe_device *vfe,=
 u8 wm)
> >       struct vfe_output *output;
> >       unsigned long flags;
> >       u32 index;
> > -     u64 ts =3D ktime_get_ns();
> >
> >       spin_lock_irqsave(&vfe->output_lock, flags);
> >
> > @@ -490,7 +489,11 @@ static void vfe_isr_wm_done(struct vfe_device *vfe=
, u8 wm)
> >               goto out_unlock;
> >       }
> >
> > -     ready_buf->vb.vb2_buf.timestamp =3D ts;
> > +     if (line->sof_ts)
> > +             ready_buf->vb.vb2_buf.timestamp =3D atomic64_read(line->s=
of_ts);
> > +     else
> > +             ready_buf->vb.vb2_buf.timestamp =3D ktime_get_ns();
>
> I am not sure that this correct thing to do. WM done can be received
> after the next SOF in pixel path. I think that i have commented this for =
the sof_seq as well.
> The proper way is during SOF or RUP or EPOC to check what is the current =
active
> buffer (which is filled) and fill the sequence and timestamp there.

Probably yes, The assumption here is that, under normal operation,
WM_DONE is received before the next SOF, so the SOF timestamp stored
by CSID still corresponds to the frame being completed. If that
assumption does not hold, then we likely have a more fundamental
scheduling or throughput issue.

That said, I agree that explicitly associating the timestamp with the
active buffer would be more robust and would avoid relying on this
timing assumption.

Now, the question is to find a reliable way to identify the currently
active/filling buffer from these events (SOF).

For example in the sequence you describe we have:
SOF0 SOF1 WM_DONE SOF2 WM_DONE SOF3...

When processing SOF1, which buffer should be associated with that
timestamp? Is SOF1 received because frame/buffer 0 was dropped, or
because it already corresponds to buffer 1?

We would need a reliable way to determine which future WM_DONE event
should be associated with a given SOF event before we can safely move
the timestamping logic there. Otherwise, we may simply be moving the
same ambiguity from WM_DONE to SOF.

Regards,
Loic


>
> ~Gjorgji
>
>
> > +
> >       if (line->sof_seq)
> >               ready_buf->vb.sequence =3D atomic_read(line->sof_seq);
> >       else
> > diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/me=
dia/platform/qcom/camss/camss-vfe.c
> > index f9bd2367671f6e50c6948a6405f78b8c2b03e5f7..ab4edb14ed7486724f12fbd=
024e0600d70f8355d 100644
> > --- a/drivers/media/platform/qcom/camss/camss-vfe.c
> > +++ b/drivers/media/platform/qcom/camss/camss-vfe.c
> > @@ -456,7 +456,6 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
> >       struct vfe_output *output;
> >       unsigned long flags;
> >       u32 index;
> > -     u64 ts =3D ktime_get_ns();
> >
> >       spin_lock_irqsave(&vfe->output_lock, flags);
> >
> > @@ -474,7 +473,11 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
> >               goto out_unlock;
> >       }
> >
> > -     ready_buf->vb.vb2_buf.timestamp =3D ts;
> > +     if (line->sof_ts)
> > +             ready_buf->vb.vb2_buf.timestamp =3D atomic64_read(line->s=
of_ts);
> > +     else
> > +             ready_buf->vb.vb2_buf.timestamp =3D ktime_get_ns();
> > +
> >       if (line->sof_seq)
> >               ready_buf->vb.sequence =3D atomic_read(line->sof_seq);
> >       else
> > @@ -532,6 +535,7 @@ int vfe_enable_output_v2(struct vfe_line *line)
> >
> >       csid_pad =3D media_pad_remote_pad_first(&line->pads[MSM_VFE_PAD_S=
INK]);
> >       line->sof_seq =3D csid_get_sof_seq(csid_pad);
> > +     line->sof_ts =3D csid_get_sof_ts(csid_pad);
> >
> >       spin_lock_irqsave(&vfe->output_lock, flags);
> >
> > diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/me=
dia/platform/qcom/camss/camss-vfe.h
> > index c37526caf9a6fc052c3f4ab4215e635167f6da95..8eda4592257169d04027a9a=
3c45233ac937eecae 100644
> > --- a/drivers/media/platform/qcom/camss/camss-vfe.h
> > +++ b/drivers/media/platform/qcom/camss/camss-vfe.h
> > @@ -95,6 +95,7 @@ struct vfe_line {
> >       const struct camss_format_info *formats;
> >       unsigned int nformats;
> >       atomic_t *sof_seq;
> > +     atomic64_t *sof_ts;
> >  };
> >
> >  struct vfe_device;
> >
>
