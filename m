Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797825679;
	b=08iJkn+OtLlVf9WGw14T0pIrY7RH4R+Q0vSPIk0HqZtM6yU7JUv/JFY/ekI7bau3F7PO
	 zN6F/EAED+5GXDocy/NFjQBjpcHGHJsVVDSA0tgMJ4Bxrr4K+IySckCYjtuNc6ttrgRdk
	 gOWwP+rUVQVXYmq1+7aq6S2Kpwp3vgcNuZaBqRdtsb1rd0+T+bVwjSuAUbqYbDITjcp2o
	 xFQwe/g8kYG7lSVlDFXmz+Yx+4gftfIaHRJg1SKnnljHcrYlAzUZZXz/Z9DoM6xGxNjOa
	 pACCA0e5g0nKGGJpkkhbgqQVPqP/gL8GAF3N8HG+RFRcg9Hv5eLe2A9GicDVHM6TXDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797825679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lz4XidP7zVNvjdH/X8n7x+J3+HvLq1jJQHwHYkA/MfQ=;
	b=0aJUv0cZpmNhENvbucTEdJaclFrXk6oe0V1zN7ly3czyeaCbrxP8CBizeV8LIjv1HYoR
	 FWdtgzVH00jBtF3vB+0gTanWRwkZDGM4REXsibTxrSBF4CAhPAuv9KqFCpaETzy+LDF/Q
	 ZwPZHpVHfJkpPcFtRx+3s0uuMg/qc1f3TEns2TvTZaAxYRHTNT7OXxBDj58Df4m7qc+0r
	 KlhmrTi9g8E8JIn4wC57KGOPlUPuFeSOELEmlxo9cTn1c5NuNWWBdVaX9Ru/fl6kIQ20D
	 HrqQ1k0f631ViscmnUWNG3Ns4VpDNWF6e953vaAcRSKh9BhCYwHS1BQb0W59bC3dwYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E2YeqcjD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13389606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13389606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E2YeqcjD
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so40166951fa.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:01:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797825677; cv=none;
        d=google.com; s=arc-20260327;
        b=S7+DDfh9xYmUPRK5rA3U7cyWRvY2CL2uzut1xqU3ZzO9fnoLoV4ZD6B0HOqCheomF9
         aKSLG6kexj5tEV6Tk330stVeLv4U2H5xdEWa7crX2VWnerIt4chMhLQfZQ16aBfMNKDE
         Jrx1xqyQU96j4hP8sfWy+oXYM70A0ivRw0QwXhjw9gmBG6ERTYlHLYS3pQVTkgxiNeWJ
         wOmc4NCc5m6Tl6dDvip/GuURV7Gyj5eXiMG6Hj1wgXaooucfD9AIIWlIHivE8EBmjwe6
         6ksa2q9jT8N8/u9mgJVYZBHYqyZa30Y016RsiKgV5QWgSTqCFjmBugcTReanLP2vg3As
         2LEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lz4XidP7zVNvjdH/X8n7x+J3+HvLq1jJQHwHYkA/MfQ=;
        fh=6GNhV30zD3gx3639mi9J8cRlj9szS9fCW9NhFMTzs+8=;
        b=s+1UuXlCTTJVbs2imBybtBhGjOS1A5L6Pb5fwdsK+vOKGJJkDnAlMt5ReH4TBuK3WU
         x4+Sjv7KPNZnQRZymriX+mdhYTf7uSrl5P+fN5UmL2MenVkMm7wqKlb7db/vmCrkmX8n
         tqsbFTAshHsjJEMzUOa7B6JE0V1D6EHfNj5teelFlmdh8BWBuO7382nExaGX+j2wJ1cu
         Ww5T633rZWcRnD+O9QxNE9w/Jai0sdXONEuFXIII7rhhvrjUi8hgUXhLNeiYaVI5NoHA
         /rTIcl2/XSFVelG08XmAGQI8Vjb4ZThH5cDp5PZJ1DYah4URkzNhH3Blc+lVxRMUEnnW
         feFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797825677; x=1798430477; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lz4XidP7zVNvjdH/X8n7x+J3+HvLq1jJQHwHYkA/MfQ=;
        b=E2YeqcjD4b++gxC3wrhXJTKVynwGaZd7HXEHCN5J0zF+HT/rR3y/oM1W5DeyVwc/qL
         YRi17WJc2Dw1MgCjSbuDrmwvmsj/JohkLHVMuAPEjhhpR2wSTkC2CumJMu8Z31BIgbTg
         B9AFB+rBg6Cvwi2LQzX6CyoBwf1HziK3PZHt7ZLIKe6yWSjmYMR86b1jOq/5qOXrSiad
         QZ4HpMI2Oo6XEzm3TbKeqUeTXySgmrwliQbSrh/kk2BjwGE1iiRu6svtP7pWZi2ZgFzr
         3eVBlfxNkpWNgsBrQCsV4lfC9bLNRxrlhtSxrErUy7EgRZ4FiEJ86WRRhGQZZTTnfsVP
         y3yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797825677; x=1798430477;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lz4XidP7zVNvjdH/X8n7x+J3+HvLq1jJQHwHYkA/MfQ=;
        b=Q8/DzjA4qlHrNTHRqe6MXKzzeE6x1rgcRpu9BYJadHYVqYmqUyJZIAcDzvpoEoA/g1
         D0e0ZhUIyPd+DYbpXCDF0mI2rZeQuLW86PJUYHTeXcQi1Yx2TIV+f1l1Y3ZD5pt72zsa
         4Y9C6khdOJ+L0nOkqAcMDtg7WXcjhoRZ8n6tPpMRdZmcQtIAZA9cUnXvUo+F8rZMJ01P
         dB8BwUKIpmP6TYU7oQJZxGNXgWreWeQfeMBVrGHnYvUX8+VItE3UzuonDE5OAd/Ik4C3
         ZP6mTQ8gcdGJ+WtAt8ImkBXbsLmZz/HSqj3G1MnHNsNj2qXlRDs2DSI4zZY6USttUtfb
         1xfg==
X-Forwarded-Encrypted: i=1; AL+hErGbazKbK1P1iYHvGqTAbnGKrIQxbEwHUTBWkhxDJd+R19TUFGA2zWmZxPQKlUHWVU34lQ0czysRxrvyciE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHR9g9O5MFssIDrTMYpCgyG1BaLFZx1rjjgQ3Y9ERM2TMO405Av
	U34d1H6OuBr830kCl+P/vCqFk4klxq+wfj529j1V2n5SwTBC4/6QVcexPcnIPMnJgh2ljvhK5rJ
	CKi6UfFyvsVScShA5I6Pf0xsI0nQum0o=
X-Gm-Gg: AZFdTZfYziRpzanNqbZjEDgD+b5T8VqjKnPamFmyRL8tB79Jg6VxiwOiM0CKnlaENa2
	gJz7ckH7ZQasMXosQjNliFmS8UJS59iUeKrvPprwkhljpeW3ypjdOQkf5FxP124SEMNBnoToUO4
	T46jQ4ixDDo+XgGD/YR6WMYXm5JTnndWmKYj/1YeE4i6UA2llETz3E4lyAbFi9zRJ0vG3/PLoGq
	P5YPMIEfGTKUIDdMECeGlSTyfZAYmgBN42kALprYFtV52VCyX6Yz71cT876lwuO10RJ9CidaQhV
	UtdO/OZhDlKJSSCVBp+p+ZBPLnuH3VIiWcmEHoXxMJz5cL+SDU51k5FpFRJHx3ZjiNl1Os2BMdA
	OMOFbyPWSsKdDimBpjBTnV4BiyxiqI+tZFlAZQN++/p5BYNaKOlmHV3waZQ==
X-Received: by 2002:a2e:a5c2:0:b0:3b0:4264:9886 with SMTP id
 38308e7fff4ca-3be7271520emr11264061fa.6.1797825676923; Sun, 20 Dec 2026
 20:01:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208125930.2171-1-yogeshgaur.83@gmail.com> <20261218195020.1911671-1-arend.vanspriel@broadcom.com>
In-Reply-To: <20261218195020.1911671-1-arend.vanspriel@broadcom.com>
From: Yogesh Gaur <yogeshgaur.83@gmail.com>
Date: Mon, 21 Dec 2026 09:31:04 +0530
X-Gm-Features: Aa3M54ovji9xLDbHdIthMIR-KNLTGvEXP9ucgOOMlav9UhlFb5zH3D__4eO7vXo
Message-ID: <CAG6enPzWO06vZBPaExG+Vtuu=--+QHFZ8huBYu-2-E-oGyyR+Q@mail.gmail.com>
Subject: Re: [PATCH wireless] wifi: brcmsmac: fix shift-out-of-bounds in wlc_phy_compute_dB()
To: Arend van Spriel <arend.vanspriel@broadcom.com>
Cc: Johannes Berg <johannes@sipsolutions.net>, linux-wireless@vger.kernel.org, 
	brcm80211@lists.linux.dev, linux-kernel@vger.kernel.org, 
	brcm80211-dev-list.pdl@broadcom.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Arend,

On Sat, Dec 19, 2026 at 1:20=E2=80=AFAM Arend van Spriel
<arend.vanspriel@broadcom.com> wrote:
>
> On Tue, 08 Dec 2026 18:29:30 +0530, Yogesh Gaur wrote:
> > Decrement msb first and read the second bit only when there is one. The
> > dB result is unchanged.
> >
> > Fixes: 5b435de0d786 ("net: wireless: add brcm80211 drivers")
> > Closes: https://bugs.launchpad.net/ubuntu/+source/linux/+bug/2175538
> > Assisted-by: LLM
> > Signed-off-by: Yogesh Gaur <yogeshgaur.83@gmail.com>
> > ---
> >  .../net/wireless/broadcom/brcm80211/brcmsmac/phy/phy_cmn.c    | 4 +++-
> >  1 file changed, 3 insertions(+), 1 deletion(-)
>
> The code change is correct. The Assisted-by tag is no longer part of the
> kernel submission process. It would still be appreciated if you identify =
the
> tool, briefly describe how it was used, and state how the fix was tested =
in a
> reply or cover letter; this does not need to be part of the commit messag=
e.
>
> This long-standing issue should target wireless-next rather than wireless=
.
>
> Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>
>

Thanks for the review and the Ack.

Tool: Claude Code (Opus 5.5 model). Tools used to analyze the UBSAN
report from the launchpad bug, locate the negative shift in
wlc_phy_compute_dB() and draft the fix and changelog. I reviewed the
change and the dB computation manually.

Testing: Build-tested only (W=3D1, no new warnings). Didn't have
brcmsmac board, so no runtime-tested. The change only reorders the msb
decrement and guards the second-bit read, thus the result is unchanged
except for the masb =3D=3D 1 case that triggered UBSAN.

Johannes, could you please take this via wireless-next. Thanks.

Regards
Yogesh Gaur

> Regards,
> Arend
