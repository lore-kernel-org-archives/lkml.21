Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797947539;
	b=A50Q1iBqFpBtan6JGRU52f/IUcTvk1GGndehSfLkIx7PLiZH0V6xs92K0y0qc/2W9muu
	 YqHw11AAE8FZi4LqEsiQM8rWbQ0c6oNKYalRAYXlROsSMloCwbBPVa183cxCrbUCoKtJJ
	 Co4lvUALUJvKgAe56YCWB62MwS7BA5k1tFkOT0AFrc1dC6QA9w1d2+KoGxIaxjfMebavZ
	 VX0Ro2DW5yGVxOU3JF+YUfbXbfrNMA7DiKNYIfp7pLzxbIRL+crAQ5wH3wKe7Q1FdvYCR
	 LoFz5EteHWNLXkv7bu0cNOU1zAJI8TxQQGBE6BuZju17Wie1lM4KI5IR8t/B+N45dhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947539;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rD0itumyaipZCH1+2d82AiFhHTn1uPLzo3QWUqKGqho=;
	b=34sDn2tO87rKcz337SyOboFwQzgxXVtqUEDUzg+uTPMApWTx6VWusbxYbEHm5xjAjRKS
	 ukMD9z0NNyddf001UdWED8o9Skv8K3Ael2pHmr0Sjx7dHqByT3qHLReNeZ888kKfdBYdH
	 g+U29r4QGc5WluiD5TTkEXdOxB7+gJ+xNBCa4+nKXHz+GyDPqwFUO5OhC7rsZkg3N+AnW
	 zGUT1Vj2/Az/QSiyApYLmHh8rPWWwJhj4Q3MZlVJrsQ5kikuskcD4J3IhcBIhT76UeIQU
	 bkLG3xPimJQlMiWEztHAlOjqZwdjXgA0M34Wn2BYNTY4GSAgpx7nX4wlm7bZHivhvAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOeDjarM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PDPn4PBd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE569606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE569606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOeDjarM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PDPn4PBd
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMDXWZ41669147
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:52:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rD0itumyaipZCH1+2d82AiFhHTn1uPLzo3QWUqKGqho=; b=SOeDjarMA1aes/s2
	/MvTjHFHU4raDgWpSpXCNxWor8U1SJTHr/Hy569Y4zkjqtodjJLioD9NLcT8GHR6
	w7VHIdm7XijTv+7Xj12jaMTUNa5RlG60AvtHqimexMAKmY7sOm83XfhbBMO2K3Nc
	OTiNbbVVwcWQz9wxkj6oKp8ElNyCgJfrPOYrfSbp0Sy18W53Q8ikPW7d7xc4fRWq
	DWg/3bR02oZCJcZ1mX1uotptm9JvGvayQ2t9NCHAuvQqdD1Y2PdCokx/iUrl/F2+
	O+yTlmB150ozjj0tXM3gkbwHcpyWmoV/V0P969ZFdrHXjTLYuYF43rRT1bq/lQe6
	daAhvQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqa0ubg9n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:52:17 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94c91069873so135443485a.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:52:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797947537; cv=none;
        d=google.com; s=arc-20260327;
        b=H74YIdraR5mQ9PYkGQ6+3xrf6r5d5YhXY562c7zv4XHW4M4Ajt7kGqtZxV+Cq48Qho
         DEafCaOKkecbBoVicN52nV4ddc910FzuT+DuzRIdj6nPCMsRa3xZwUci56U3c93jS/GJ
         Kj8ltYtePgPlzrojbqIle6JHrga9uCRRdHm3Ldcf+XLI4opJ/n/fWlNil2XVeldvkrDy
         m9uA4FOzvwDtT6Hn9v8fFxf8g+95yxnT7Om/bPYRw6BP9jFfHU4gT3riC5+QixFMmt0F
         XFcm4SXHqlK0+kZJKRLq0b+eDOLOBXLL8w8IhWlKRV7qKGE24MwfUf1ny8gBun5ufQYH
         mVsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rD0itumyaipZCH1+2d82AiFhHTn1uPLzo3QWUqKGqho=;
        fh=OQJywiWRphbpIstN+QoYT/+DHeUmC+Rk3CZMGsXRcwc=;
        b=VkRIopW1Md4qrxlzWwRG7PZT0clMg/GTMww/jD57GWF/bXIMVs2vWUFDkMJD8KcU2K
         p3lYhfu7tZ1D7Ac+dK9snBWGBYb3+qzARdDLkQ+Tm6xLNUbPfebDEZtLs3H5p1jz3iHN
         Sy6VCM8C5SajBUefdS4Hoj7E4/PtenvTtmOICju/fELEIgpLZTP8LwpXX2ZeQBaEeyDz
         Tfm870Bfb/WUNGPdfsHSSiw6w8OO36lN/ceO90GYCyBVikcJD4ZX0pSIu8d60b4FiCZ3
         MJx7GgtfodhGykm6iLRC5lUv/NjVPU9MD8c0wzoPEsnQdsbWfwWMUHSkxzFIpoiQxkkN
         c/Ig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797947537; x=1798552337; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rD0itumyaipZCH1+2d82AiFhHTn1uPLzo3QWUqKGqho=;
        b=PDPn4PBdX9Zw8p8F7mqZ05fUrHvJyYc1y+Pc+fWrd3evK9o1Xpwu8Rukp4lkyANEee
         wJgqfQQ2yfsTJXFUMWkd5GlCqLPQEUos/XHrtPJNtDCrvYxMdcjef+QeQINX0cZg2zj7
         ETFBvEGz1zw4SceaJoj1GD/EJzgRsA1I+E2zQW/ILDpJgL3xIRTOAPi/WLmgoGoQ7Efx
         fcrauwRUxURC6qRU5JJhw//zVBX+CSdbnNtbGGGQ15ZlWeuCu+a7ganRfy78ByIjybVs
         5edROTNs0fkz1e8tnHJPrf+WwZWDC/2Sa9dyXa9K0BvD/K9xIHg1kAY2K/Ovxu3e7EMu
         MJXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947537; x=1798552337;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rD0itumyaipZCH1+2d82AiFhHTn1uPLzo3QWUqKGqho=;
        b=HcM4IBpP3MVBEpm6qnBW2kiH7SHzngYo4Xw8WXnhIPBAhmMET4bPl2ECuFxe/5iw9J
         2gF4gT3RGVkIYkOnyQmG7XxXBGNjUjgplcHPWc+ix58HNd9MphZTBR838tfOq7wyXCHq
         +l0Suun1XKu64P1PcCsF8RD5Nnk+8qICnwTJZYbbXBEvSnYkYeaVHe/Gyc6NYnva0w0a
         RkX8p11mOyUueFx8FLCsgwawuAwkcMqo2xBLi1YuOE/eRuvN91Dej1I1H5jaDajZVDcW
         Ci62ZLiGeksgoJCId95YH3iZrQ09y7gY4ggi9hRo82ppmX/6hYxlNBws9JL9/WcmnBf1
         4jqg==
X-Forwarded-Encrypted: i=1; AL+hErFD3Mh/9K5G/Ln8UYf282QXQeEQisqcPkcZPI4TrQ9+FVpaDVDoaj/4tewm+4ra0oGn/Q2Obj29OrlgjVE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpIPfB67Bz+jeSDIWt5t3I+sy0go6LBYv/UX0hN1PLki4+Yh01
	46jf1tkPqHx7MFcQyz/tTPenk7J5Jgqvy3bovcfzS+r0ZtlSB38ItWGp3DiYS7S53UgRd3HnYEZ
	+0o7JSvKufAyNYH/uL3O9fVdQM6UrxMMtdrCc/GcCKAoS35d2jZy70G1tE6atXlFuLEdpA+tdKi
	dGvZfvFMN2n1Ba8UJA0CN4ezaR0S4F0NV4cE7VMxfw8Q==
X-Gm-Gg: AZFdTZegmKBZf7I/o72fL3mm/HYXihKnPDMxoIIsF7XQr6WP8HOZix1so675HzbAqvR
	ejfmcfxWcDP2lm7BBMj2Wanq0eAvNv8dkb1/tkIJ6uJosojuwS2R5JNxkGY5xWLKo8tLNeTkLc+
	d0GfYI99oV+l7pYw1WRVvkcmn1qIQX+4/wOFoxjqIz8SnWAq0AFrfT3KTDyQOwGq9qzC7ncBWul
	E1DnsPV/E73JbPsbhr10ibV9W1fDKBOfUhxvXo6CArt0IflXKRu1cVGKh3nbYCzky5LQEk7fYTH
	V6O4sRSH4lQStEBFNhkD/QS2M08ebU9xhWRY07g=
X-Received: by 2002:a05:620a:4512:b0:954:e28a:f9e3 with SMTP id af79cd13be357-9562d1841afmr335435685a.67.1797947536861;
        Tue, 22 Dec 2026 05:52:16 -0800 (PST)
X-Received: by 2002:a05:620a:4512:b0:954:e28a:f9e3 with SMTP id
 af79cd13be357-9562d1841afmr335430485a.67.1797947536338; Tue, 22 Dec 2026
 05:52:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-wwan-fix-remove-abba-v1-1-b46ee0968956@oss.qualcomm.com> <50540063-43a0-4bef-bb99-b65692f115a7@web.de>
In-Reply-To: <50540063-43a0-4bef-bb99-b65692f115a7@web.de>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:52:05 +0100
X-Gm-Features: Aa3M54oSrwPTot4OwfqVjltmLe2leM7HWlF8Y7a8nW9nX4yzSJ2fjgIFAmP5_IY
Message-ID: <CAFEp6-0jwp7QddULxH6_8SnuV5uM8kCpgP6LuRhR--5tWNkDBQ@mail.gmail.com>
Subject: Re: [PATCH 1/3] rpmsg: qcom_smd: Abort blocked senders on edge removal
To: Markus Elfring <Markus.Elfring@web.de>
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        netdev@vger.kernel.org, dmaengine@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Andy Gross <agross@codeaurora.org>,
        Bjorn Andersson <andersson@kernel.org>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Jakub Kicinski <kuba@kernel.org>,
        Johannes Berg <johannes@sipsolutions.net>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Stephan Gerhold <stephan@gerhold.net>, Vinod Koul <vkoul@kernel.org>,
        LKML <linux-kernel@vger.kernel.org>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: UZcA0YMWlGTC3e6dTZYmR9mgr_SKKnrh
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b2a8091 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=P-IC7800AAAA:8 a=625-r0rHC-xZLXZePDEA:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22 a=d3PnA9EDa4IxuAV0gXij:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAzOSBTYWx0ZWRfX0aGVIzQCtXGt
 M60RuSS4pMD3cbZLt2LwfDpflW8CocCB+nWFgC4qEd+E3Of+II8t2GCFXhX9JaTdsFqk2AbRayI
 l9dfPthcFx4cEALgEjEfMeIMay4U73s=
X-Proofpoint-GUID: UZcA0YMWlGTC3e6dTZYmR9mgr_SKKnrh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAzOSBTYWx0ZWRfX5PS6xtL4DfLa
 786gGApiKGqfsulmEK5WFC4idfbFCNywQXsc5HM6rh0ZdosMWHAL5MIWL2SbT3Nj1A8VLaWR81i
 lBY25AE2+4KOePPiFv/RJltEkWArZUFl0zWxwuEhxJIfN211BaXJcp3Xh6rm0WfBjk8iBKyKI6C
 jcob5L2IpjOfULOhlJPSkwuG4s8kMI+/gIcnOvhKZFl87/Cm6reRhv8e98hvhjbUqVgamk1rESn
 TKiEkkwROMh+9JPzO+VgU+emCojzlIcxtEEOST40rcwcrbSU88Yvc9Gi+rp5xKw7rhIYiUTv/9r
 o2uIW+7BY8ffJJSn2wyss1AiZC2iPJwGxKnPCyMcVwEd1tZlQ3zjy3mIfWcb9J5UdUSq+1GWj8e
 whSiO3dAfC3av3CH0Cun1okmVrisvcz2f4YoULhUWmloFSr3vY07ACb2u/aQ3FJ/sE/3vlWfXn5
 ftF48iO0odTa1q4B8JA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220039

Hi Markus,

On Tue, Dec 22, 2026 at 2:24=E2=80=AFPM Markus Elfring <Markus.Elfring@web.=
de> wrote:
>
> =E2=80=A6
> > +++ b/drivers/rpmsg/qcom_smd.c
> > @@ -1540,12 +1540,26 @@ static int qcom_smd_remove_device(struct device=
 *dev, void *data)
> >   */
> >  void qcom_smd_unregister_edge(struct qcom_smd_edge *edge)
> >  {
> =E2=80=A6
> > +     list_for_each_entry(channel, &edge->channels, list) {
> > +             spin_lock_irqsave(&channel->tx_lock, flags);
> > +             qcom_smd_channel_set_state(channel, SMD_CHANNEL_CLOSED);
> > +             spin_unlock_irqrestore(&channel->tx_lock, flags);
> > +             wake_up_interruptible_all(&channel->fblockread_event);
> > +     }
> =E2=80=A6
>
> Under which circumstances would you become interested to apply a macro ca=
ll
> like =E2=80=9Cscoped_guard(spinlock_irqsave, &channel->tx_lock)=E2=80=9D?
> https://elixir.bootlin.com/linux/v7.4-rc4/source/include/linux/spinlock.h=
#L642-L645

I would generally consider using RAII when the driver already follows
that approach, to avoid mixing different resource-management styles,
or when it significantly simplifies the code, for example, by avoiding
error-handling paths and goto statements.
Also, I would avoid introducing RAII in a fix (intended for
backporting), especially when the original code predates the
availability of RAII helpers.

Regards,
Loic
