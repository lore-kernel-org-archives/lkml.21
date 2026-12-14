Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797262939;
	b=jR0a/8DevxwaKZKF0wFoCb+kLxEWyy8FLxJ2XExm99QT6m4HJ/LLEpjdyYDJvngnqlh3
	 KvWXnUh1stjByLX0zif6kzlA9rxeeyNW6FIvoA5jmaOj7HbijFYyv/WtAtGfmMu9mjLfP
	 /NOHIYa15/o8I5CeGoexkp/C8kjc1tmolctj0GNsbolMwHCLoTKq7SeN/JWZtpSutOo8W
	 R094LZyzY56Yb5H7b7Y+mczNfh8pYlrGylD0q1vLld7Yk+UHPjAgXAIbzNK3V+egdhSit
	 AxqLN2ORi9AvMC9MmzQ7ScS8lGxc2B33eHQNVdTTqPPoMOMx2QcJ1M/DuW3Nc6Gza0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sWohNH+Estjrh1ZH1n8VLoZnJ3mfe+ezGsiu5qbrIlw=;
	b=zohZid6n4hf8QSAsphPT+4FxLezlKier3bqlhLAEqZ2vvq8vpl4wZfF/Pr3KZTj5pUG2
	 HRr6W1jMe9g3jl/nF1SFoUjmQ2h13wEl2YPyU/MgZjP24U4eUwJzI7hibWHCi5TfwI3SX
	 6ifTs4tZJvDSmEcn9NWCnC2TUO33BIu/dhNSw09MjZAw7ChddahEFO86x0EfXFFloYgRX
	 s+qubE7PxFjOpp2wri2NOaGc1pdK2q34wHCcHZXQkMMqAWotQY5On+QPv2O0A7RRf7Fgh
	 duqPST+t2hzvGiGuR1SK3qxJayXrdYQsmFtVVCoehuN41iSZZljl5vFQGjKGWFNKFmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X+1T/Ayo";
	arc=fail smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F82606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41F82606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+1T/Ayo
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a32576da88so2187390f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:42:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797262937; cv=none;
        d=google.com; s=arc-20260327;
        b=p7NEJouZ/N3/L4ZsNfLy4kQSRKuPDn4oARwzaijW2XBOzqkKqVFQ5CHfntYF7pTo/3
         +X7KmZS+mi02fADQecL44QaHp9ANdU8eowGaKx9GVfNL0j7i1nNKRvQ2o4mz8mdvzWoY
         ZfcnmSLjw1celOBnmtiLQUkBClK54NI5czeXVZuB5oS1noQ9Dc/imirDS7Z9JX4ag8Yt
         dr70NwdWGqvv3JqI/7E38A5lCW1L/Q7WgGM6pnz9mn7o5SeuqwCQG8YZWgYE49V3bdf3
         GNX6xKiOkWUMqeh6tVDd6qGvXAppbOZn2DQatrK6yooyYid+Cb9LGW2BFk/XplzkSElq
         Bu7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sWohNH+Estjrh1ZH1n8VLoZnJ3mfe+ezGsiu5qbrIlw=;
        fh=957XXyvSFVIzePA1dxu/2qY1pyOPrK8aJcoecuM+lOs=;
        b=A2Oi/X56Veu7JpKChsI6NNg3nI0KrRWyr6mw2m4ZNP2XmiLEk9i+23beM3sMk4Cn1c
         2Nbyp33m0KLUnfuQIiGvRz3i0tqmawaj6j3oOFOqZ3wDth6obVre8chz1xBekJi+kVW9
         P1ojOm99zs/XHENKJ0GyCtt01B3qdLOuor4+8OTFVX1czHHg6UUL3rTA1elrUob3IwC2
         nO+jA95VfZptfLCWSGfIPkQ63X8S2m8FTceIzorLiAbYTTvTRj/2aOwwtOiaKYE7RLPF
         ypTkcSHAq67p2fLWLLD4pD3nIlJ/Mm4W0eCHuLI/LvRCDh0HGNTslLFI7b4J31LqtaEz
         acBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797262937; x=1797867737; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sWohNH+Estjrh1ZH1n8VLoZnJ3mfe+ezGsiu5qbrIlw=;
        b=X+1T/AyopLBGK8X5UY6n4Hm40RvFbKvKDrfhTZrQWsTlssJJn1DPZUcd966NsAAn2M
         i6lJrT5DP1zt2WJUp8jXyx247ipPzq8ysovDc2FMKv8A2pqHV3Hguoe7I5CSdyEUo2ta
         A5QPrxaDu+xIeaEkuxaQXlt/B8Z6kAZLfaPracJX+uL6RDJhn/PpDMlDeV5csto+eC6C
         Mj0mjYstiXZKwud/GPoU/XAk9Tg7MtnRD9aanFZSEL+/y/8SLQnxM+dqmY4f2F+EwSMw
         /cUl4gYKkfrYDDTkQ79hnJtrrrnmSpgyATxL6qeO8Z2NgB45cEFPmqF7wr9HIqKuAxXb
         CKyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262937; x=1797867737;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sWohNH+Estjrh1ZH1n8VLoZnJ3mfe+ezGsiu5qbrIlw=;
        b=jp2eFPrGyqotWwMgIXfZi4yy+mv2KE41wSYbAW7jv2nWjDa5lmt7NL02MELWvB9Du+
         21AQVWkYa/fdbonUxEAQGBcMJodXVafwe8ex3FZsLyaagKT+8dTCwua/AJZ1whe6M+iH
         Ox/tyxgcLSKm5ZoH9XzCh8JlP+hk6lW6pO8+3FIOFv3nQyIuyeupY5Hs/xl3SbHfTp2K
         mv7kTRdnXTTi640IA03KGaS7XTcRZHs/9PJDObXYWaOEqISlUv7xufq7h69Livi9oWh7
         EHSAgCx6M/xzI45Jnlbhf1M2zo1hM9nVgnBmO1+JLqVdP5AIctYft8iKeRqUI6UjtrnA
         n1pw==
X-Forwarded-Encrypted: i=1; AL+hErEALdvfGToGVRbzBDmnJ6tZ7il2ON0rBcUz/2QSf5O0i5iQxxLTBjyyvEQYv/fl8j2QnV7lNQpXKy2SQDo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEryorCxdUqlYC1fIYhIpr+Kb6uijr1Retkp3xyiyGxjA76OMCW
	DU6HsWL4kTzrW0VPKIulgWt9mftBQgoPB32EkpxjoWFsrCnic8bs5kBA96aWCmfwECre9qVuOYg
	nKy0qGZrk0619cTPfgvrsjsiYJo5IEh8=
X-Gm-Gg: AZFdTZfuFEvQ0CPM35RStlUylHBzUFv9W5lLhVEqnuxXpdYdMZK6GZ0gsanUKpe9wD8
	5OLAjfZI2vupAjGcL6ok/vKav3Liet1bCvEGwHDqxMzlxsvgyh9Ggz+aecbUC/mbj1tagKDNVqw
	biAHFZa75Tf/kh5HWnR6H25S4qIltT9bzurKugjWNxkMeUunJSb/+eJUEL0RS0dSW+UlQ/lDKwH
	equucI4LEeEKkOCV33cgWM5Fgmhvf6TP4FWc7PJZS6+cTs+mYSauA0zk8YcG8F37t0kdHMShciF
	XS7K0XYGFr3PG4RsWi2jRFvz0+U5JemcRMygBYhcjaUrz8qXkj9Qw+Tu9ZU2nhO8K8vnFzxdnY0
	yX+GePMdQEkep6+h9H3taD1EN+RexLJlCsxvKXEi/9QSDWnUhLhTXEATZRTpyD6cv+VJxJa8jrp
	nq2PeGiooz36PaNOE=
X-Received: by 2002:a05:6000:1868:b0:4e4:b28e:f15d with SMTP id
 ffacd0b85a97d-4e55bcf1d25mr11179014f8f.48.1797262937216; Mon, 14 Dec 2026
 07:42:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127163447.238-1-shyckless@gmail.com> <CAPx+jO8DLDVBFiCJLWauiekioMYYOdaAtpvUbfrQ1wgR+0jZ=A@mail.gmail.com>
In-Reply-To: <CAPx+jO8DLDVBFiCJLWauiekioMYYOdaAtpvUbfrQ1wgR+0jZ=A@mail.gmail.com>
From: Wong Steve <shyckless@gmail.com>
Date: Mon, 14 Dec 2026 23:42:05 +0800
X-Gm-Features: Aa3M54qTCJBFDMefZp5DV0_490gKnBtpGHypOmcOFYWBY3lscacW0QKN6MHxdEo
Message-ID: <CA+X8SdjtUTcPzGEWCttro2Hgf_de5w4sOJ3YkYsVs5-rMbqZSw@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: sdhci-msm: Disable clocks when runtime resume fails
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: ulfh@kernel.org, adrian.hunter@intel.com, konrad.dybcio@oss.qualcomm.com, 
	linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Konrad, Ulf,

  On 12/14/26, Konrad Dybcio wrote:
  > Sashiko has a number of concerns

  I looked at the Sashiko page for v2, but it only shows "No regressions":
  https://sashiko.dev/#/patchset/20261127163447.238-1-shyckless@gmail.com

  Could you tell me which concerns you mean, or point me to them?

  While checking v2 again I found one problem myself. If the resume in
  sdhci_msm_remove() fails, the clocks are already off, and remove()
  disables them a second time. I will fix that in v3.

  Ulf, I will also use dev_pm_opp_set_rate(dev, 0) in v3. With a rate of
  0 it does the same as dev_pm_opp_set_opp(dev, NULL), and I will keep
  the order Konrad asked for: clocks off first, then drop the vote.

  Best regards,
  Suyuan

Ulf Hansson <ulf.hansson@oss.qualcomm.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=
=8814=E6=97=A5=E5=91=A8=E4=B8=80 23:16=E5=86=99=E9=81=93=EF=BC=9A
>
> On Fri, Nov 27, 2026 at 5:35=E2=80=AFPM Suyuan Wang <shyckless@gmail.com>=
 wrote:
> >
> > From: Suyuan Wang <stevewong@hust.edu.cn>
> >
> > sdhci_msm_runtime_resume() enables the bulk clocks first. If restoring
> > the SDR DLL config or resuming the ICE fails after the clocks have been
> > enabled, the callback returns the error without undoing the clock
> > enable. On the ICE error path the OPP performance vote also stays in
> > place.
> >
> > The PM core then keeps the device in the suspended state, so
> > sdhci_msm_runtime_suspend() does not run and nothing drops the vote or
> > disables the clocks.
> >
> > On both error paths, disable the clocks first and only then drop the
> > performance vote with dev_pm_opp_set_opp(dev, NULL), so the clocks are
> > never left running after the vote is gone. On the DLL error path the
> > vote has not been taken again yet; the OPP core returns early in that
> > case, so dropping it there is harmless.
> >
> > Found with a static analysis tool and checked by hand.
> >
> > Fixes: 21f1e2d457ce ("mmc: sdhci-msm: Re-initialize DLL if MCLK is gate=
d dynamically")
> > Fixes: c93767cf64eb ("mmc: sdhci-msm: add Inline Crypto Engine support"=
)
> > Cc: stable@vger.kernel.org
> > Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> > Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> > Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> > ---
> > Compile tested on arm64 (W=3D1, sparse). I don't have the hardware.
> >
> > sdhci_msm_runtime_suspend() also drops the vote before disabling the
> > clocks. I left it alone to keep this fix small, and can send a separate
> > patch for it if you want.
> >
> > Changes in v2:
> > - Disable the clocks before dropping the OPP vote, and drop it with
> >   dev_pm_opp_set_opp(dev, NULL). dev_pm_opp_set_rate(dev, 0) does not
> >   touch the clock, and calling it first left the clock running without
> >   the vote (Konrad)
> > - Link to v1: https://lore.kernel.org/r/20261124-sdhci-msm-v1-1-75c70ed=
6569f@gmail.com
> > ---
> >  drivers/mmc/host/sdhci-msm.c | 11 +++++++++--
> >  1 file changed, 9 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/mmc/host/sdhci-msm.c b/drivers/mmc/host/sdhci-msm.=
c
> > index 32b1bcba4..967843a30 100644
> > --- a/drivers/mmc/host/sdhci-msm.c
> > +++ b/drivers/mmc/host/sdhci-msm.c
> > @@ -2978,20 +2978,27 @@ static int sdhci_msm_runtime_resume(struct devi=
ce *dev)
> >         if (msm_host->restore_dll_config && msm_host->clk_rate) {
> >                 ret =3D sdhci_msm_restore_sdr_dll_config(host);
> >                 if (ret)
> > -                       return ret;
> > +                       goto err_disable_clks;
> >         }
> >
> >         dev_pm_opp_set_rate(dev, msm_host->clk_rate);
> >
> >         ret =3D sdhci_msm_ice_resume(msm_host);
> >         if (ret)
> > -               return ret;
> > +               goto err_disable_clks;
> >
> >         spin_lock_irqsave(&host->lock, flags);
> >         host->runtime_suspended =3D false;
> >         spin_unlock_irqrestore(&host->lock, flags);
> >
> >         return ret;
> > +
> > +err_disable_clks:
> > +       clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
> > +                                  msm_host->bulk_clks);
> > +       /* Only drop the performance vote once the clocks are off. */
> > +       dev_pm_opp_set_opp(dev, NULL);
>
> Please use dev_pm_opp_set_rate() to be consistent with
> sdhci_msm_runtime_suspend().
>
> > +       return ret;
> >  }
> >
> >  static int sdhci_msm_restore(struct device *dev)
> > --
> > 2.43.0
> >
>
> Kind regards
> Uffe
