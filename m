Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796517184;
	b=ANDqdnK3bbCgz+felF9GZi7bvyNbTsA8TE62S7+7jMFa2Y4JDqhjaQeQB0EuNLRjtGrO
	 X9qV5tMBG5v/e8OISoESTUXdk/YwOLPzlXmNH7OC6lbjxoefnmb6J7h3ywC3Gg2NsTz7J
	 Cckp+h8q7GyepiARx/kDryw5mJG5KCHlGRfjjsfF8jHi7ROf+1ihD+l/TNMTUr036e8Uf
	 WHCTDPyU5y5DizKy6KZ0aC6lTR/2razse+GMy0+nlXDISVdvPOF62/3XDhrDtW7Ma+gM8
	 gY29651v37nEkKZtSVy/PRk1PJpw0GLspMCenDU/fvtxJ7xKY3tcsN/fV+Z32gwZB7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796517184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kRpjRB4HtS/mWtqZD1K4NsIYgTpW8R4SrpbsjTDmlX4=;
	b=eh7j7WvxfRKIvzRwJ4JrKqMIvtlciFJB4P7vC316yhyfG9PCn+aTvP+UeMtRWTgLBAmC
	 NZbnOHTvORI5Hq7wtOaHn+26fUypxmWXGdRtW6PcLaBvfOYlUQFPO+TRCt4Qozgx08RyZ
	 A6BZJBkXyA94kdHDkaUbrmP7DanIkHO98durQ+HtmknIO72xOD8OFeG8z5Jz632hTA0Ll
	 hWDUbvmUS41B+IA/DPQDZwNubzt++OkDGTtNb2223bZQe0grSfH4COF5G+/8Z7ijgoZ4L
	 BBHVmEshusi4wyC6aZd/PV0tt93QScO2wB45C8fXien1y/sdp+dlLreRpMk/N/6IO6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ro3+L+na;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 202E2606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 00:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 202E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ro3+L+na
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5235be7be9so328630466b.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 16:33:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796517182; cv=none;
        d=google.com; s=arc-20260327;
        b=ivsEddp9JkGPiziv2QqX4qGPU/dlaHq3IVT/ugYAf1dvuVoP790ktCihnVcw+whzmd
         p7q0L3JgEV9MmLrWSrzD+HBIW8N9OvqmgmObbo+x2a8a+FfERMV8MXFfvypvcZEqmtId
         uLsTsbzpAv2zGdktVNyZabIN8uB37FpM24oNf1f1xqLBgN/LX1C+zyGpRlfD9m1wnZaX
         H1aKDPa51bwAC9mJGan68dx6rDT6jpvR4/J8QXTmYfSLurJNHlBow9x60YGbw9RwK1Zz
         KSEJ0azuVjQzRijcA9k23ue42HyK2ZoZCApQ7xXHBPtuxbmRlwFtyn6drlQXVakzlI2k
         P9Gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kRpjRB4HtS/mWtqZD1K4NsIYgTpW8R4SrpbsjTDmlX4=;
        fh=OC5Q7Mxjzi/aYu7wr4/1GdmZPQlrYXmPQMeDSBpD2bc=;
        b=gzDcvQm1r9cQ8vQKLwlC46WX8BI2GQg3yXQ85AZUH8dyB5z93MHUuQP4IH3mkTR4Gh
         5wW+MNbOYH6HJIjB+18+zhXp+oN4lwqnHcGE1aIeJQwwTziwoovpD7dY3Oxbc7kO31Sn
         +LJwBWzVtNvZNsjeH5EBJ60FCkIsAPWJXaxQRDVS810PAeNh9ZL1t5ZsqOlB5lOPc+CV
         FvhVCFCxg11SLy6ydn41oJfepAsKo8XnIFNv4DRzKwsuLcjW3QU2Znl5IQR+Hk/1FnHZ
         73HegCM44vhjNoV/CwQsThDFMUMr7lUh8a5OqvjjLtATa7cIE7cMrY06KZCTrQxyDwFh
         AvFw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796517182; x=1797121982; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kRpjRB4HtS/mWtqZD1K4NsIYgTpW8R4SrpbsjTDmlX4=;
        b=Ro3+L+na7PrYu2NhfJ6jpGS+2Anu4f9E80M1ZNoMStC8ZfVY89dqmzkwePLk3CPjVG
         bhMiEurK4hrGLV2mu38clppFo7Pi520gkpHRDr9HG28OUVCT9HYU6Nnq237AE4+ycxad
         26NxutRBMo9FvoFmms6PoItV9g03YJZIXE+QtKnyxlq3QI06wPx5r4qPdfOOhT6H99jP
         3ln2ItLmMpR5gyKzRGqyyWNJMMHKF1L9BM5TMTaUptijyhxy+ucIvxFUoqtnXZPSuc22
         aJbdk1Sq2qvezmHwpj1NCR6aRZGQ9Jj7DlWdKzTd+Ba5qf87W1sDxzK6P3+ih4sFm4QO
         +nyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796517182; x=1797121982;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kRpjRB4HtS/mWtqZD1K4NsIYgTpW8R4SrpbsjTDmlX4=;
        b=QTX1KaGyoXGAeLh+8n8VRtEpDPZXXvAgN1nHvWsmR63DV4yLrlYKaug0zZyBWfU3qr
         q5pfYoyMkD2pwTEDqj7TMYkWB/Ml2D7vBSntEteNOfm6GxCmC9Lo8qN4+tY6Q0Q0texz
         g56t2JluB4NhvLedWunnzzDCAhD4TMRxElTMhFCLvTCT92TrIA5K7aQRRS6CDmK+1qq/
         zMXMo+/ilNevSVePDpPRGL7E0YE1YP61rDUgmHUdthyqzdPuFzP52jfzNUfwKH1hbIU7
         csv5RVo5dGFm3vRAPH3maESyNJi96yUz49qAW0DNmdwyPZoM152EGoPLS5IqYIepT7fa
         YQ6A==
X-Forwarded-Encrypted: i=1; AL+hErE9IIbdub2NB9JM691qiCe/kC07IwsacduWzY99W1dheZZO9vZ2dbIuw0REovrOD3lPREd/8VTKlwHEUbk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Kbth7mH/7Xl0+FB6+5DBUp4+vKo+dK+eJ3cIUK4ZRIzFcUeGW
	3rF5t9dc8K4/fAghFndJBPgUwErsvZkUGiLpUtEN1kgFq14KvJyu5UX+hIkqVQfqYtP8c151UY9
	BpqjKc6Cx5s7q5e/4dc2P1ieNfcef8Lg=
X-Gm-Gg: AZFdTZc9C+NB5745Jt11ViDMnQma8tN1c2I9ET3BRS8iChUYVNB2ttgWFW1xbCfiwnw
	lHAdc9L0CbpiastRqxdn5x1Wu48B5l7PS+1pa3Y1eNtdG1t5vGjw9NC/ME27vORbI85hcWWflaf
	wztSYmxyFGGcCjUjrjPTfiE00wspMN6sEnsfjxYhVxOCPD4/Czda0ID6mbtb8GCR6WYIBRnPdpw
	GdB/PO/apsda9k88nUBeNxhHN+kztyTI4a3sij3WWZ4K5xJkfXIxHPaVezxZ4Y96crMSEWLyhSB
	UxU3QMqxnTewZfI4yYYfUkKotL/2wr1ZATIvETgQiTM3of4XE5b7dgpBPR1jCwcURTGI/UpccKy
	73wrAZHZFfRTSJ1ts3St3LA5WKsOsPuWjN+TREugAVSo6ZCOhZ2I6CY8bjSgquefFin2/Lo7ld3
	vqZcVUFLnz1e6XdaC28BDQZT6xwCyGQi3VwuXmAXdVWKpg
X-Received: by 2002:a17:907:3f96:b0:c49:df95:f0dc with SMTP id
 a640c23a62f3a-c52624b518emr420625566b.19.1796517182544; Sat, 05 Dec 2026
 16:33:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-alpha-rpcc-smp-v1-0-084c39baee43@gmail.com>
In-Reply-To: <20261205-alpha-rpcc-smp-v1-0-084c39baee43@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Sun, 6 Dec 2026 01:32:50 +0100
X-Gm-Features: Aa3M54qeG3Ysj56CMAaXSQH7S3jzz3Pf0WgGBKIgnMn4Gtn6lpankSg9HwN1e6o
Message-ID: <CA+=Fv5SoCT7L-YMwQ9KBUKGUT-7W_XAgwU9wTZZ3FsNMYMrBYQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] alpha: Use rpcc as the clocksource on SMP and without WTINT
To: Matt Turner <mattst88@gmail.com>
Cc: Richard Henderson <richard.henderson@linaro.org>, linux-alpha@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Matt,

On Sat, Dec 5, 2026 at 6:33=E2=80=AFAM Matt Turner <mattst88@gmail.com> wro=
te:
>
> Alpha registers the rpcc clocksource only on uniprocessor machines and
> only without CONFIG_ALPHA_WTINT, which most SMP configurations enable.
> Every SMP machine other than QEMU therefore runs on the jiffies
> clocksource.
>
> Patch 1 makes the WTINT restriction a runtime decision. Not all PALcode
> implements WTINT; where it does not, do_entIF() already turns the call
> into a no-op, so the counter never stops and rpcc is safe to use. The
> Marvel firmware's Tru64 PALcode is one of these.
>
> Patch 2 lifts the uniprocessor restriction by measuring a per-CPU offset
> between the CPUs' cycle counters, as proposed for parisc's cr16 [1].
> Firmware zeroes each counter separately when the CPU starts and only
> PALcode can write it, so the counters cannot be aligned directly.
>
> Tested on an ES47 (Marvel) with two 1.3 GHz EV7s, CONFIG_ALPHA_WTINT=3Dy:
>
>   rpcc: CPU1 offset 607373602 cycles (reference CPU0, round trip 963 cycl=
es)
>   clocksource: Switched to clocksource rpcc
>
> Two threads pinned to different CPUs, passing CLOCK_MONOTONIC readings
> back and forth, saw no backward step in 3 million round trips, both
> right after boot and after 21 minutes.
>
> A draft that remeasured the offsets every minute saw them move by at
> most 275 cycles over 20 minutes, with no trend, so the series measures
> only once, at boot.
>
> If the parisc patch lands too, the measurement could move into common
> code; I'm happy to do that as a follow-up.
>
> [1] https://patch.msgid.link/20261204-parisc-cr16-smp-v2-1-1e37fc62aae2@g=
mail.com
>
> ---
> Matt Turner (2):
>       alpha: Use rpcc when WTINT is configured but not implemented
>       alpha: Synchronize rpcc across CPUs on SMP
>
>  arch/alpha/include/asm/hwrpb.h |   1 +
>  arch/alpha/kernel/proto.h      |   1 +
>  arch/alpha/kernel/time.c       | 235 +++++++++++++++++++++++++++++++++++=
+++---
>  arch/alpha/kernel/traps.c      |   4 +
>  4 files changed, 227 insertions(+), 14 deletions(-)
> ---
> base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
> change-id: 20261204-alpha-rpcc-smp-5929dd41d2a7
>
> Best regards,
> --
> Matt Turner <mattst88@gmail.com>
>

When you spin v2, could you base it on my for-next? The generic-entry
changes there moved the WTINT handling into handle_entIF(), so 1/2
needs a small context fix in traps.c. With that resolved, 2/2 applies
cleanly.

Thanks,
Magnus
