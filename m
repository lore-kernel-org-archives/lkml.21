Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796683648;
	b=WB+vedC0SJs7ndrjFEGtf/PJ47wo15tBR6TgoeaOSp2JFGEuKZb+k3f6PaMurDXr9N5u
	 E8dLqeBjCxmYr/SIwOLY7hnTkDDwY7bxpTAVuuuzmTOEeMbGkfv28tDFJaM4aeVFDtS62
	 QtYs3zFlKkYtj/jlu/IO6Osmd2LwVfk2yW4OVvgmGtlP20AwRV03ERc9mSmpDR88Yd93S
	 RYgkSUazQbDuwcS3Dyg/zclGsDvEe1+pMDMus3qr5T0kPQ4kBPNApfVxX/LNpCjxyTP+g
	 jAypbOUDsX0u8/x6imEn60bYn4UkYmzTOyLZaInrKIktF47R+I/jxZkcUBu7s95WSJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=TNElWZ5JV55ETP4XGi9OvWuW4XlmVh57C9UmTKDQbtQ=;
	b=b8CZQ3H6ELGERKgViNka2T3kP1fE7j/ZtIFM70hylcTk0rkCaR2sXtv/TCDBAAoBbhDN
	 ZjZG8I9kIrcslpZFxKpuHCdHX63E0TZcGQqNfd+w+KxgTZpA+kcugIBE2nkam8uZUvrdA
	 DrVAYZ6lkcvD/H4JJifC0PLbEUe21zw6e0H+koQO2eBJ+RAlgmAWAeWIURLln2hC7zRKt
	 Qt++hr/atB7U5c9zd5ajWy8j9St7wbauLKaOjdza9G0fHoBkHJXePTkS28y5L7PkruAUt
	 5DV/R2CQ+9JCw4GodUTlB7HzhTeAAedcQX7IuL312D+tHXfIyNsBWU13hg8w/uEY9pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C8GExhpu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ACFD606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:47:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ACFD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C8GExhpu
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so4837344a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:47:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796683647; cv=none;
        d=google.com; s=arc-20260327;
        b=SRR/pNOX2ljecUJg5y3irI9MTjG2lFKINGBbwQfMIQlAAJbodKt5hRHPvwArM6eVbj
         3y4XCAJiGuZMZ0OF8Ljlyaj8EjHbfkjEmnnlSDCPCKPd9FJ9J5/5uyVgXShcis5t9Ikb
         IfHBedpG0R76/4VVpVG99pSl3OW3XsHhSHUY+fPAW21fc2MysZZ7q1Mw4/VG/Q4wI6Oe
         v8nPhwNndtcOpetDazOPfvgk1U4Rr5gntZCzM0JEQZwXpyJWfSfn1/IMIOS6Wiun2MYK
         1Gcp7RsCK894PFmwEP1aGhk4nSORB3OBRy8GICzEhfSGK0iz0jrPlWWabP4W7Znkngfd
         HeWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=TNElWZ5JV55ETP4XGi9OvWuW4XlmVh57C9UmTKDQbtQ=;
        fh=r/WIBVNNq+7APlqgjd+rFiB4B7kjq/0E+xtovkV1KvE=;
        b=ZwEmtNpj+YPV7yagvPJhyYdHuIPlngw2xfYVNWnuxXMkrUd7JrZZN2m3kg3DGKGB6e
         L6jOYPAiAjnUL6dgtt0jmiuBy5yLj6JOiHRIGiI4Cs530WMiXYi/EREwbmYT8KDqtZL0
         n6sEmFXcQxxGhJoba0GFsA+BfJj0rKY81d3zvU9QzBRUqB1pFQdf5MtHbOwecVC0IOh6
         8h19NzPyOH9+sSxdDk7TU28Bx840sFTj1PFhV82k7MPiuywSvFrAI4UFCjjT3yPkQrW3
         gYxmfrY6pO69NF3sxihCNVhpyUYpTXibtfrUn+5fPQCqn0cbx+sSSKd7GgDENsBwBLSk
         iUWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796683647; x=1797288447; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TNElWZ5JV55ETP4XGi9OvWuW4XlmVh57C9UmTKDQbtQ=;
        b=C8GExhpuzGNuuN3jsUmRmzr8V0UiN7J9FXMDodwGyctiRX9oEamGEV8lu88GBx7MLW
         6lZwpEYfBpGV5exAf2Di5Uw+ycfwalr2Pb/l2HngrV7A/dt0vWAmucp3od24jHpOx0ts
         oYbpoEsa1U/YsUPbklFYPDqhgmD1CMQP1SRypzw0pxZdhz/30GOrPSCHBujHE3uUOCPi
         To3JhmNvD/6EV0g61Fh+9vke7Xr7UvPdb4FxoZUP5AG0906IXba0kHbdFmeYQ9jzsCtS
         yXS2qAYm8bPB3jGSYUmVEiYYuq416WLh/+/vLdPfk0JOPUFsbcTfmVaxShhnJ8tkzvYZ
         YSMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683647; x=1797288447;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TNElWZ5JV55ETP4XGi9OvWuW4XlmVh57C9UmTKDQbtQ=;
        b=cx1lbIFTG9gQYB+55dixSt3087rzJjLsCOzrJGkJbsLwv3mW81fQayZXkh5O8MPHFw
         VM5EqAi9PNgbGsdsG9Geon9wFxBpvvAm5N92bEXJNhbtB00cxEMHIwwks7pDoczhr07c
         vEfY3WWSk2JDgJw19We8Lt1gG+5vH+NahNKwdUBg4k0l2i7GNk8Mlz48IiBVd71T5SVA
         y7ZO4Kux+IoW+K9ETumqgO06PBmL0KFKw4t5Oyf0xKaXkg4Xe6Y5eiIzTaTSF2VSKYUc
         4m9kZr61MOepTdWF2fzKDBuUOGcjTU2OndV92KOywNTFPO+YOJiT/huqYiUGeFYYcXQE
         rvsg==
X-Forwarded-Encrypted: i=1; AL+hErErkpZ2YzILlt5mhI8teWQASardnrTwwwuLBfXTx3iHAInJWXWwi66LEypDD7RwUuh29UW4sUcRaGblbuk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCA/uXE1B3jS9FcELg7rK4fBKvWE5iDaLZslX/dIF8+hLjmBSr
	HIupulIy9vfzASl1qnfJp3WI2g1jg0d6eyI9X3ZEq5os1JsIcBWoVgKdLRt5M/mj9QepkH8UIsM
	9wkSByiwQHv1Mgax/IuWshZ/46RtMTXE=
X-Gm-Gg: AZFdTZfghiCD0yuu1lsQ1yrrFa30CgYfcEScIK59sl1SpHR78mdm3YCTzWTNZCaaPEQ
	2lL6SSwCOw6WPVxACNP9jbszgVsF5uuMTAFPyZMyUD0Q9NqoKFUYJmMfUEo3hibASJjOT/uT/wL
	gGKB+moB0Lli3hYSNszygHk47Gj/iNmb4gUsvNKqy1xzfJqtTGenuyPsYlaNsCVSzV+cptlFq7F
	Dl/GHyYsrKENUFvc9TMwVBgFXWUvr1NRCq2iUyceQpZwSbW90/uqR7r1qvjO7N4ah52CLv4ci1b
	qPDx/Et/Bv7XhGXeAtvi/kS/xa06W/UBXHjA3DPxdSkdqmb2nU2YNYmkHoXNge+VOI9Msx8Vjkq
	PFOJRpEeSHCKhIi4F74d0QNhrbgrAP8atAwo7FpNEKYHpgwapPw==
X-Received: by 2002:a05:6402:c9e5:b0:6ba:1f45:324b with SMTP id
 4fb4d7f45d1cf-6bcc1f45817mr5495704a12.40.1796683646516; Mon, 07 Dec 2026
 14:47:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204233611.3062683-1-gutoohk@gmail.com> <6f97860c1e1a57321cd647caeb4c08c69b481763@linux.dev>
 <2d97d45420c745268ecf7cfa9e5134f0@realtek.com> <179655146360.146859.3058429763273768275@linux.dev>
In-Reply-To: <179655146360.146859.3058429763273768275@linux.dev>
From: Augusto Carneiro <gutoohk@gmail.com>
Date: Mon, 7 Dec 2026 19:47:14 -0300
X-Gm-Features: Aa3M54rMWHlc6J_bg2vabg6f_dkQbTRTcSDeYVyhwNEkkLbC-Evf4lJT8iiVK6g
Message-ID: <CAJU9-AodOEGp+h36ZfO0=qkd8Q8wH4GLUy7EgnMTG4J-+RyjKA@mail.gmail.com>
Subject: Re: [PATCH] wifi: rtw88: pci: add quirk for HP Laptop 17-by4xxx
To: Luka Gejak <luka.gejak@linux.dev>
Cc: Ping-Ke Shih <pkshih@realtek.com>, linux-wireless@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Luka, Ping-Ke,

Thanks for the reviews.

On Sun, Dec 6, 2026 at 7:04 AM Luka Gejak <luka.gejak@linux.dev> wrote:
> Augusto, could you check the board name on your laptop?
>
>         cat /sys/class/dmi/id/board_name

It's 881B as well.

On the ASPM question, I compared on 7.2.11 without the quirk:

 - default settings: about 288 "failed to leave lps state" messages
   per hour (about 19,000 in 24 hours)
 - only rtw88_core.disable_lps_deep=3Dy, ASPM left enabled: none in
   60 minutes of active use

I was on a video call for most of that hour. I didn't hear the
dropouts I had before, but I did still hear some minor audio
artifacts. They got worse when I switched window manager workspaces,
so they look CPU/scheduling related rather than Wi-Fi related.

So the ASPM bit doesn't seem needed. I'll send a v2 that disables only
deep LPS and also matches DMI_BOARD_NAME "881B".

Best regards,
Augusto


On Sun, Dec 6, 2026 at 7:04=E2=80=AFAM Luka Gejak <luka.gejak@linux.dev> wr=
ote:
>
> Hi Ping-Ke,
>
> On December 6, 2026 2:36:34 AM GMT+00:00, Ping-Ke Shih
> <pkshih@realtek.com> wrote:
>
> > I don't lean to list SKU or not, but the same product with different SK=
U
> > might be existing the same problem. For normal users, I guess they don'=
t
> > have data to know about this.
>
> I agree a SKU match could miss other affected machines. The product
> name appears on 881C [1] as well as on 881B, where Fedora has a report
> of a deep LPS exit timeout [2].
>
> Augusto, could you check the board name on your laptop?
>
>         cat /sys/class/dmi/id/board_name
>
> If yours is also 881B, I think we can add DMI_BOARD_NAME to the product
> match and cover other SKUs using that board.
>
> [1] https://browser.geekbench.com/v6/cpu/2934971
> [2] https://retrace.fedoraproject.org/faf/reports/1296215/
>
> Best regards,
> Luka Gejak
