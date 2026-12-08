Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796752323;
	b=w/iZJOe7GHGuOFDCxf2tWicxhRTXrFoW6p4mo0wZqkZibHqBi4wKVQy4b4WeQsAV2m48
	 EY59GPGbq5+jG6NJhFTij2xbTSOvODr40TxKkdplgZ6CZCMT9wlnI2/FGDIWzLqWgZCUR
	 anQqD9GKzt7yvGIZ6m4MEN6NB/+Ko1FDVJHV7GeJDhbQqjVeOvrhgR8VRFgGF1NlQlyDX
	 wVF4Z4UYXUR5B7DsSt2bwSy1GEd353UVy6Y8BU+asGUNy7Fji8Y6PmRpTwSvdJH21vY36
	 e5pRFQbpWp5ltlWPF+A0/wSLmESG2im37CceeE8HGRPp54CC+i1DHamAci3c2Gj8QVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752323;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BiY/MLHc4wdF6P8mbhr6LprUmHiPvoSYLVaBOKtmY/0=;
	b=gAVV9hG/0VzKlydKWy9fdF05lFlbJ8iMqqoRkYWHIAAtwbUXUQRyCq+JAlf+sL9Y0QMN
	 gJRPA6aw2eJIuXtPVW8b0GwQzjR73gBkx4UiJT6qz+0Y53u5nSYSIZY3P6UsnfEe3fZlj
	 8MmyuohSkUtu8fvTeHUAaFnvqpMtUMwG22eosagy3n/SHHCpaH+hJUDSpow2s9ck10iMe
	 jePTxrFi8ZWKmwiVApS6DZvqYYqxoNsx5mjbAUesXt8xpUTZWNJalKgAjFK8aKI+j6cF5
	 2t5dY7UuumwxUR1P/wfRqWqdMftwBJCPdcm0THKqWAGOH/226yFdT8rPo6x/dF5HgdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fYM6BY0Q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K+bQaWNt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38830606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38830606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fYM6BY0Q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K+bQaWNt
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8HLMJk3743752
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 17:52:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BiY/MLHc4wdF6P8mbhr6LprUmHiPvoSYLVaBOKtmY/0=; b=fYM6BY0QzgVfkjYk
	sAaNnzI+kF7aJTus3rByERN2u1YD3zKH4xwrNKooa1kS1wJPz1QlGf3RNXvMTdDc
	5Y2rVKAjBYEUb8CE1k45JV8JnG0knKjI//aNw4G68Pp9Fx83ADpFN7ixaaWE++hj
	6vaY9/BXUaZJHdIM28ppKjF3t55nbrPIm8mQ2jo/qqg1aIl9hJgZ3KK6Q/BpVPVW
	CCoUfAXjI5KRyzaWP3Yt+g+bAFwq3H/szdPcGg5cELj8sXt1R5607EP0WhdEybVV
	HUveJvmjiYarNEB7Rn5bkVrj3WFXhAqBx0b1Mw2v5sJP83Cx4TP05tH4PjkwxLHJ
	DwJ+MQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv6aatd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 17:52:02 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8dfc23cde93so68267b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:52:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796752322; cv=none;
        d=google.com; s=arc-20260327;
        b=IN/ExHGMckJ4McfPDDtoXLfh8Qcv2livy2DzF9iaLSYT6ViKreeaZMvKqux2iuF+Uh
         dYX9TVCd4Iqyxf0VPLQP5jnGpxFbbgWfwparfWPDgwWqW7ZJCZwaQmW88QiFYswje2Wp
         kXUpkJuOxeM6hF7PUZIt3HplUwE3oGCpb71QRXDZLc4B/ut1t1LcNgNpfnBVPxm7fNR4
         dUU4005k+88uTyqhpG63I3m8OSZHQbm0KlXSa2xSNMjwkmd2rxwipKCax1o5NTA3jZnu
         SXJkcK//5G6hm3lK3vHMa6t1qyXSXEH3Tde4I1FYGsV1TNRlQzp+oKQYCt1qrXDYAIVD
         ZwAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BiY/MLHc4wdF6P8mbhr6LprUmHiPvoSYLVaBOKtmY/0=;
        fh=1LI3bfeSA1J6WHm4PiMc8p6CD/uPCFTzbAjs7C0VR1g=;
        b=kkmgLfoikQr3xLI1BhHcPBlZz0qvKfLoE4Vb5CXVCYj/Km1i9SfH63f0ivFTveX28F
         QEFlzH/jnVA1BwqSYm3nEluRpakjkS2VGqCeooJC/Jrv+kCuqTxfJGydVpBWVZIeWrJr
         k04s6nzRVSnOQ6mWC7TWR4Q5v7OyjWCTOWbqaK96cuHnP23mrIX7UM8jhQMZzPoXMeKt
         jh6TcfFSEI8c3SIEJeUBTItSLj7TNtgAtP6Qss8lsvkkMH0S0JiisdPGfkwZL7AAFms4
         HCk7b3zvJL9lCr0x4x/KUU5wAzIeouLHv5QE8lAlmyXO1kJlf4ItLx3ezhLEwyED6u27
         d7/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796752322; x=1797357122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BiY/MLHc4wdF6P8mbhr6LprUmHiPvoSYLVaBOKtmY/0=;
        b=K+bQaWNtYSeluDIVRP/Bvgj+KJSEQOHjEWrW7z0/DWtTZf2Q9xkiBaGsrzzb4Ja1WG
         kkWrWuab7pI0EhQOuA+B4oO8Ntau2SLv2KMlkgeC2CgrGjNt5MmwGWKyjHGegGHyTGwV
         fbRHidat2iRvbCGQLoXYL4LxJ5H3sFJsk3EIWN57PRubZVqVVNXDLSZAjfbr2CeTemLU
         Xn042r2i8PeUsUDsLwivY/mjh8pVV4jcMLTUgrfaF/yXVBIxn2+VBoBo82SdI+7HpqeY
         bu+f8Z/oIoQlJDmzHW0xOe20b9JoVw4H0dGR4fTy9pVFLIGu2fYGGOZT8qNWK9dVmwQv
         VaEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752322; x=1797357122;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BiY/MLHc4wdF6P8mbhr6LprUmHiPvoSYLVaBOKtmY/0=;
        b=g6uy7BMLK714Dr8+5xOUQ5upkgEs2zTaUAAaQ3S/YCy41cN0xCumYYmiPNAFxzBdQc
         irGEuWEaQk/8TlpqzhKsZ1zgxkwP3C4LgIojsnCymn79/Pa/g6Vr4iGff0EsUTh3H78x
         zZ16pJYRXwmXrcsdkzLzEvG4y7OX7EqcO+EM5TMHQFzoof8LwEFEdqAyBsrFwYDOUmFQ
         yGMVaEb7Ax9EeBV/FSHHw8aaZIcH2LlG+41KNvMQ5OHQcxlOwH0Yyq9KB8hLMr4KRs7m
         Rh2qTemD3jkR/hk42sZ23y7U3gliUwXR69CbkQ9X+xBZkV2p0wzpJoN7R+nEwlbN5x1m
         IyjA==
X-Forwarded-Encrypted: i=1; AL+hErEI6so6W74flZ/J+FN04rKGwphEcMG6EGn3VV0um2B/c2L8e/eH7Be4m4YjjMFF1929kxQ2OurtTIi1NBE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH65+uYfMx+0pI3yX7tBYyXaXIIsiiLdBAa2xB7QPE7XOazEUo1
	/qI+LGrw6vBXjrrGfczUxP/etpabT6sl9uBdPs2TC/RQGjzHsgzvkbmbJOLVJB7h1csqPN4UEmZ
	HHkQJjbTxcI8J9UfXjRtD11zSHSfp8iD5+oaCUjVxs7zZn6c/cWm6pPyL5dXhBUFbqc/RvQJa1m
	X/3hivqP6BxNiPbhNXA6nQdHlgg+m8RJtBN8gFplFl0g==
X-Gm-Gg: AZFdTZcaVWZAvTZsC37B5bCl5j2WTWj2Hn4GlVfP/Ymsa7eCIK5ESfb+ARhj/mf2RFv
	l5whWYOphDmSYRkgk7d9nMy3RACYEPvZVDnbLyKqblvOa1Vujbbb14yru/xHcFwbRXfOIzlKDmW
	YzKU89R3/VH6Fsc3evp1q8CaAoUuIrPPvAVatS8Auuove/uVXjNYgWRDAwjg==
X-Received: by 2002:a17:90a:d884:b0:3a8:a1f6:3b32 with SMTP id 98e67ed59e1d1-3b86f70bda5mr302742a91.38.1796752321652;
        Tue, 08 Dec 2026 09:52:01 -0800 (PST)
X-Received: by 2002:a17:90a:d884:b0:3a8:a1f6:3b32 with SMTP id
 98e67ed59e1d1-3b86f70bda5mr302714a91.38.1796752320936; Tue, 08 Dec 2026
 09:52:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208131828.68566-1-ulf.hansson@oss.qualcomm.com> <f6c68205-8d12-4175-b516-e43667ab7538@app.fastmail.com>
In-Reply-To: <f6c68205-8d12-4175-b516-e43667ab7538@app.fastmail.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 18:51:48 +0100
X-Gm-Features: Aa3M54p6by5-1iJB1OPnWyw_y9dDNx5nEmcpE4Hlid440_A9WUe3V8gu5s8x730
Message-ID: <CAPx+jO-uXEgMr7LsyKgZJCBdZJUs6_yV0T5Edtj5A5kTxXR31Q@mail.gmail.com>
Subject: Re: [PATCH v2] driver core: fw_devlink: Print supplier's fwnode for a
 pending sync_state
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Geert Uytterhoeven <geert@kernel.org>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: tzqA8jPgF9f2JKHJfSHBluduoynGVedh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2NCBTYWx0ZWRfX6wL5+Xq4D3pZ
 r9ZgslQKrFBdKxfa56ylEOmQBzlQzk/qeP+43MBxQ5NINOY8err9hlJ/La2msmY1xXXIWjtR+ho
 vGCvOT35T8gwg2e/YEO2rcmTv7OeAX4=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b1843c2 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=iGE4LVcldBFdBkTZIm8A:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2NCBTYWx0ZWRfX+SwAtoNeqzfa
 UOQv+eE2T1mvAqEIc9PFSgVeq9TxsysczFbxXnHYAN0mcqBcY5FVNkPN2wiGtxQJI4yJm9oEuft
 BuCXT4tYpV77QK9gRS+lRZpBXbyBLP3IdrimaNdXcvhFgcRu/vzm023HHsiivAGd68MauuDc/24
 xaDUudU5zvf7u05ESlRaZr9KgGizBiLBWL8tc8KrgPjCbbV/g/jo54TIIPMerUugO733q+haUPf
 M/6rAhuoJ/OyHvElEhgBLNQc4IcRRHIhJdAOkXxZEQ0VB7v52DIElr19mm7Sk5K1bAa9E93LrYX
 /IqOES8thKmoM5zA7aLDVXtk3ofl4VA0yoCeIMhuU2cfrox8b7LqKlPRgx3y9icPRlEJ8rnU9kH
 wexXHPWGd6LViXGCCfC/PttXN8Lx1OB6LBT73JJWcKWZD8e3GRkfjEO+r76+ggap/idAz4aykFD
 QTKklSnF/CWpphgteCw==
X-Proofpoint-GUID: tzqA8jPgF9f2JKHJfSHBluduoynGVedh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_02,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080064

On Tue, Dec 8, 2026 at 3:22=E2=80=AFPM Geert Uytterhoeven
<geert+renesas@glider.be> wrote:
>
> Hi Ulf,
>
> Thanks for the update!
>
> On Tue, Dec 8, 2026, at 14:18, Ulf Hansson wrote:
> > The message that is printed when a supplier is waiting for a pending
> > consumer may in some cases be misleading. More precisely, when a suppli=
er
> > represents multiple providers that share the same OF node, one expects =
that
> > it's the provider's device name that is printed, rather than the suppli=
er's
>
> ... the actual provider's device name ...?
>
> > device name.
>
> ... than the first provider's device name?

It doesn't necessarily need to be the "first provider" that becomes
the supplier, as that depends on how the framework decides to assign
the corresponding fwnode that is used for sync_state tracking.

That's why I decided to use the supplier/provider terminology. In any
case, I leave this to be amended by Danilo (or whomever is going to
pick this up) when applying. I am fine with either wording.

>
> > Unfortunately fixing this accordingly isn't straightforward, as we don'=
t
> > know the provider's device at this point. Instead, let's improve the
> > situation by printing the supplier's fwnode, this should at least avoid=
 the
> > confusion.
> >
> > Reviewed-by: Saravana Kannan <saravanak@kernel.org>
> > Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
> > ---
> >
> > Changes in v2:
> >       - Moved to fwnode instead. - Saravana.
> >       - Updated commit message and added Saravana's reviewed-by.
> >
> > Geert, I didn't pick up your tested-by as the patch is now using fwnode=
 instead
> > of the the OF node. If possible, please re-test.
>
> Same result as v1:
> Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
> Tested-by: Geert Uytterhoeven <geert+renesas@glider.be>

Thank you!

Kind regards
Uffe
