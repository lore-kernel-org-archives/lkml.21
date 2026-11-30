Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796055336;
	b=y4M5zusX29Bw/VoSjFoZzRe3BqdVDSW3aJB7VJnl6CjGApXiGMu8IhZMB5lnRqM9+DEJ
	 FLnFCIAt1q6Z5cPXoLKKpuVi8KyHevMLaAQYKwHOWUAFjlpk6g4KD5SDV5Q/KeYh10Aa7
	 YqyccrQ2DwD1DRbNN4PMkTEaSioFRAU46S6RrktwKWqkItnWILGzrORRuYhQu1sVPvLOx
	 U1gEXO9qNpTtC5jDHFdwVbPS12mrampLB/jsnX1vodFtict/PHT31mukhbldMTtoyXNms
	 id/k3vNsmTZsFq8hooJ6/GbACi0A2uLkS/kY6BfGUgrVaAxHFRMWqvb5qbKdDygm4hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055336;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7lr4KCo4SUPd3AzOIftIG3zf93J8AAnMPMmhXgS3sBQ=;
	b=iD/u0ZuPCTh3/uQ1Kdw4XzrGVkuYwxJgwOvIvYThgu3okHXQU2SY517GLUgHEMUyjKf2
	 rKjQhCEoPiCm6kYddj6nTlbGV3lEqeAfYQXbVKyAc8wncqRjeXF6rxS9+RYYHoczhBlkB
	 3ot4CSinTY++iA6T4dPOCSFo9mU1qF45uJMKPGt0mb0LBPBX7se5SCjrOklDkghZGXuCF
	 4SfnQ1A+YtRylBYNWdqojeRdCPXJ3Dt79T9nc2z2OdKM4bDdt4v32qJ7RRcgzISCdU1+S
	 cXCZpUp9p7FYZ5PEXeZCDnw9R6ovdYVUUiv0Lnlnf8WzUHWLroqt9lR/mQFrCCwA2/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S4EUWodo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dpoJWXC5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C420606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C420606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S4EUWodo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dpoJWXC5
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFjve81406645
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7lr4KCo4SUPd3AzOIftIG3zf93J8AAnMPMmhXgS3sBQ=; b=S4EUWodonnBv/t96
	UDpUmNl/Ix/tRTIrQhLhBoLqQZKzL+/l1fY6Pw23CqEwFJ8DRZx4RPa7JW8FLUi5
	lzB0iHTjswTPTrlf1n4Gt77Fv/DcH35To3pNsTMnKFo9/l+CIu62kBWBAX8gocbR
	wpO7wLZFusDhStlgtseNqcD6xXprQ3IIbWdARugpzMTMNw0ZzJmhuZnFZCi91IOI
	TSmdMZsGDoc5M/igiFd8oPokdDoTc3fR38kRNvT6feZK9olbUcifwdGEpagnCDM0
	y0d8i1AH7mR/hmARIpk5cheOyEsx1ZtRhrrAPCFbYJ7IoHeM0/WH137W7xj0mJJ+
	nn1WsA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrj5my-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:15:34 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41b099809so9058395a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:15:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055334; cv=none;
        d=google.com; s=arc-20260327;
        b=hE0VIBIDhlPnk/7NMIzW8zOvoI+L2cnIQyWFx1m6n837QRoRDllSQW1pthQF5MHzOG
         YjpywiLoUh+1iNVQsvPADXEFnpzV080SJSiri/uIBTzDG4TkLpYioldotzEXe/hX6Spc
         v5VoZSKNGbD0CvTsFpvCGS05p2cmPf8CANlOZ0281mc/KAup6Q8NQVAgrpHpEhuyTQpr
         M5YG1Trk3h8pdRb6KeNT1mZPx9xCDSjc1qFV0tPYfIMHSwFu+F+8HCTk03lfgu3qtrlI
         UG0AgOIWDUp5MnHsAyCkvcaJeuWdR5dSKx3wHVWVEV50claphQffXxy5v9tJpbyCvmOd
         RXcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7lr4KCo4SUPd3AzOIftIG3zf93J8AAnMPMmhXgS3sBQ=;
        fh=xhXdfMf5S2NLFYooRiwobI5vCVyYLUW4UwtqFG5d604=;
        b=n+gcXFr1YbblCIrfVzR6Ehld9K4HukeUIiUWOi95WTU5kgpUJurMPzD9ChPTn+pTEb
         BO90TiptO59LAC9GWWH+ViJeZvjAA4at72HCuMB5UtQzxwQ43OH0jXCaD2eV+uekfGq9
         yf4+LNISB1OURt2TrCDzBoDinu57TnLzDqY4mp5oqKPcfwwrYLMg3BrAEw2a2X00Bs6P
         iXIBfIDiczMxni3vviX3NHVIw36fgIvoNwahBhgAshorMBrvpAr3pAIJto0IDWLQTCPJ
         0VEq578IZZpCEm7Yx9EFxyeX+KEknsHNWkaVfjD9DeP8QPHKYOEk9uEnys+9AtHan+K4
         aC7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796055334; x=1796660134; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7lr4KCo4SUPd3AzOIftIG3zf93J8AAnMPMmhXgS3sBQ=;
        b=dpoJWXC5jaiX1MPa26cFFmzr0RolfhpmEpg2cyIH/WbRni9NzHtE1x8Q+esq6uGc60
         3G5bDIYhGf2n2oJg4g6MrqOkP0P/zpUf0Yq2zeu/3mLi354cPTIs7kQhY0e4MJImt5CH
         QAoSSuWgJNJ2REonC4cNucRboYy1Fp4+WRdkPIGko/yN1O/9YoMO5fthjxjmuuy4QSgd
         4BgHbG1yeEe9opewMj0btH75RTlNZyufGeVi553We4x/xEuBYBw9g4w5OIsTIB9qm5WJ
         0Ul0pUltwaCLi6sM6c8g5wDvPoOW0EHVplyMcHcvLX7cPdHeNnu2AYEPmkzN6UiFaAbG
         2xnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055334; x=1796660134;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7lr4KCo4SUPd3AzOIftIG3zf93J8AAnMPMmhXgS3sBQ=;
        b=vVj87+VZVTgkdf2AYEZcI78LslkDp/UyIdEd9AY1Uq0HX+xnqFC4B5Vv9EXN9U/10h
         lpKe06LUt+yPgv7sItgXbcgX/VECfkzCzaj1yf4DrIole+srkFfwf5FmaaLpvKw7iflb
         Ic8UafgBUY2qrkIhOYZTHJh8jBtUCodeTuislx55Vt3yl2NwMd7kQQIQ2xssS+dpoUfr
         o7DEBGQQzdUh9ryjJynupoGTP/nOrwGzQ+Jd5iPVcEONepqU1KTiASfmw1neD9cJmrKT
         MNvVQ8mzJiBOFHs9hMoTUJTPNov+RA1stjtrOvR9RdUcJrtXrruBPQ0kbV/4J2m6LvRg
         CTxA==
X-Forwarded-Encrypted: i=1; AL+hErFp7u/bt37HHIVnY3O1U+7ODZJzxagjIeRx7fkur1LkI2gL0BReJAJumYr6ZcNoJ2yFg73X0ZE/oFUy4GE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VEen69YkFkkOAwuFtmZs0r2ndcO82iqRMfNt01zcos+S0Kufw
	jBupdQmPpjErXQtskpsY5IMXI9z2h9t2if5g7VX/FHllZTdfuuRXJHuTxECBnnV6CiluuA5YEfx
	FGxezw25/FkoymnbyYDMpIzpBUdCFD+NiXj2HwCl1MF6lp87wVecqYvacwNv1gPf0rquH0cIaeL
	F7Osl/4llXbggPb/nN3ka6aWpuxk+bzrNqrfrgVY1DEQ==
X-Gm-Gg: AZFdTZfEgX6+2zXwhTAMGD7vMcKihGUT5cw9NG2OeK4ifkfQwekM7xfaYZkbdya79Js
	/AyAi2+DLsngJpFGYXLp3V2iOJP6qwRhexyFcurAm0OROrrl3kMLlX0/vN/8zDybEnmmyNQS26s
	kdoaDt69XpyU/9Av99D24+6zMDTW0ELZuFQg8zJjiDCSRjteCnEOT+bQHMQQ==
X-Received: by 2002:a17:90a:e705:b0:3a7:f4d:b23d with SMTP id 98e67ed59e1d1-3b41c97ca8fmr31434367a91.52.1796055333702;
        Mon, 30 Nov 2026 08:15:33 -0800 (PST)
X-Received: by 2002:a17:90a:e705:b0:3a7:f4d:b23d with SMTP id
 98e67ed59e1d1-3b41c97ca8fmr31434314a91.52.1796055333003; Mon, 30 Nov 2026
 08:15:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117020119.19847-1-luoyifan@cmss.chinamobile.com>
In-Reply-To: <20261117020119.19847-1-luoyifan@cmss.chinamobile.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:15:19 +0100
X-Gm-Features: Aa3M54rN80PhJZOzY3dSvUUowyH3lVUOlB2adgpfVqMvUma5E14LBwMmVxvxNyY
Message-ID: <CAPx+jO_ADNVmPZQOrg0YCVye9K0xsZO3h7yAaofHZm=k-FXpNg@mail.gmail.com>
Subject: Re: [PATCH] mmc: mtk-sd: roll back clocks when msdc_ungate_clock() fails
To: Luo Yifan <luoyifan@cmss.chinamobile.com>
Cc: Chaotian Jing <chaotian.jing@mediatek.com>, linux-mmc@vger.kernel.org,
        Ulf Hansson <ulfh@kernel.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfXxxDXDTcPjFfn
 a8TaATIfOOfUCa/bopIyiiRYnHXdBBwn8bs53rm3zAFT33Bv+G4VJnfC6KO8a+H+9233VSo2YHi
 eutxAx7Wzcc1NG0XqdFw6iDTRTyL5vRPSH4GfvnhqN3nW6dsgIZig9Ssx8lpi2jlNRWzJOb7iCe
 Vm6pTNBjdvmiUvcCTLV0y2OIYCo0prSm7b89yuFV426FN3snhF2aoFuj4ZmXW2DtYFG/iqQ6NDS
 TT43I02Fj2pY75B9pjM/mH1lWAovP/SeQt1Mx2QYjoi1JA1fcqE1OjNexYC1uudLiNGymMiGNKM
 KXZB3UwMj33G0q3QVHAuZVuCcy/zIyWwujwRYeMKIjnuyZZ1g2Nd6B1NN1sqK5PzMy2iKNh2V7j
 p/3QXuZJ7p5vwYchC0kYMyoAOX6CF+dL2yiRNNuawQPEuoslAManHWBnsRd1bccJfpoAI9/n4hy
 QqsfrvGxayD5puDUJwQ==
X-Proofpoint-ORIG-GUID: HukJQsgD5Dtx5odskFmSBkmh0xNEGTVo
X-Proofpoint-GUID: HukJQsgD5Dtx5odskFmSBkmh0xNEGTVo
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0da126 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=R5C9hjxsAAAA:8 a=gos4Coq_fPwm13PNYXsA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX3FBIKaJrUWUI
 42tOQqsF8hlWl42zHnoVIuPtDnafseBqRcUkhah8rIsZwih71RuV8frCGqH0gHDTZh7uDbAcxrK
 BcX/4cuXC/PS/eeZEUfvH6CgfGW13kg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300064

On Tue, Nov 17, 2026 at 3:01=E2=80=AFAM Luo Yifan <luoyifan@cmss.chinamobil=
e.com> wrote:
>
> msdc_ungate_clock() enables h_clk, bus_clk, src_clk, src_clk_cg and
> crypto_clk before enabling the bulk clocks, but ignores the return values
> of those clk_prepare_enable() calls.  If one of them fails, the function
> keeps going and returns the result of clk_bulk_prepare_enable() or
> readl_poll_timeout() instead, leaving the clocks enabled so far on.
>
> The probe error path then calls msdc_gate_clock(), which also disables th=
e
> clocks that were never enabled.  The runtime resume path only propagates
> the error, so the clocks stay on and the next suspend or resume works on
> an inconsistent clock state.
>
> Check every clk_prepare_enable() and unwind the clocks in reverse order
> when one fails, including the controller clock stabilization timeout.
> Since msdc_ungate_clock() now cleans up after itself, a failure from it i=
n
> the probe path can go directly to release_mem, without disabling the
> clocks a second time.  The other probe error paths still gate the clocks
> through release.
>
> Signed-off-by: Luo Yifan <luoyifan@cmss.chinamobile.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
>  drivers/mmc/host/mtk-sd.c | 54 +++++++++++++++++++++++++++++++--------
>  1 file changed, 44 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/mmc/host/mtk-sd.c b/drivers/mmc/host/mtk-sd.c
> index c9c6367553..49238acedb 100644
> --- a/drivers/mmc/host/mtk-sd.c
> +++ b/drivers/mmc/host/mtk-sd.c
> @@ -957,19 +957,53 @@ static int msdc_ungate_clock(struct msdc_host *host=
)
>         u32 val;
>         int ret;
>
> -       clk_prepare_enable(host->h_clk);
> -       clk_prepare_enable(host->bus_clk);
> -       clk_prepare_enable(host->src_clk);
> -       clk_prepare_enable(host->src_clk_cg);
> -       clk_prepare_enable(host->crypto_clk);
> +       ret =3D clk_prepare_enable(host->h_clk);
> +       if (ret)
> +               return ret;
> +
> +       ret =3D clk_prepare_enable(host->bus_clk);
> +       if (ret)
> +               goto err_h_clk;
> +
> +       ret =3D clk_prepare_enable(host->src_clk);
> +       if (ret)
> +               goto err_bus_clk;
> +
> +       ret =3D clk_prepare_enable(host->src_clk_cg);
> +       if (ret)
> +               goto err_src_clk;
> +
> +       ret =3D clk_prepare_enable(host->crypto_clk);
> +       if (ret)
> +               goto err_src_clk_cg;
> +
>         ret =3D clk_bulk_prepare_enable(MSDC_NR_CLOCKS, host->bulk_clks);
>         if (ret) {
>                 dev_err(host->dev, "Cannot enable pclk/axi/ahb clock gate=
s\n");
> -               return ret;
> +               goto err_crypto_clk;
>         }
>
> -       return readl_poll_timeout(host->base + MSDC_CFG, val,
> -                                 (val & MSDC_CFG_CKSTB), 1, 20000);
> +       ret =3D readl_poll_timeout(host->base + MSDC_CFG, val,
> +                                (val & MSDC_CFG_CKSTB), 1, 20000);
> +       if (ret)
> +               goto err_bulk_clks;
> +
> +       return 0;
> +
> +err_bulk_clks:
> +       clk_bulk_disable_unprepare(MSDC_NR_CLOCKS, host->bulk_clks);
> +err_crypto_clk:
> +       clk_disable_unprepare(host->crypto_clk);
> +err_src_clk_cg:
> +       clk_disable_unprepare(host->src_clk_cg);
> +err_src_clk:
> +       clk_disable_unprepare(host->src_clk);
> +err_bus_clk:
> +       clk_disable_unprepare(host->bus_clk);
> +err_h_clk:
> +       clk_disable_unprepare(host->h_clk);
> +
> +       return ret;
>  }
>
>  static void msdc_new_tx_setting(struct msdc_host *host)
> @@ -3130,7 +3164,8 @@ static int msdc_drv_probe(struct platform_device *p=
dev)
>         ret =3D msdc_ungate_clock(host);
>         if (ret) {
>                 dev_err(&pdev->dev, "Cannot ungate clocks!\n");
> -               goto release_clk;
> +               platform_set_drvdata(pdev, NULL);
> +               goto release_mem;
>         }
>         msdc_init_hw(host);
>
> @@ -3186,7 +3221,6 @@ static int msdc_drv_probe(struct platform_device *p=
dev)
>         pm_runtime_disable(host->dev);
>  release:
>         msdc_deinit_hw(host);
> -release_clk:
>         msdc_gate_clock(host);
>         platform_set_drvdata(pdev, NULL);
>  release_mem:
> --
> 2.24.4
>
>
>
