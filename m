Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796667847;
	b=JiUN9DGjmhaWHpf/F0OMuuQ1QMSrfjbDD4GedGGv/QlsnsRKOY/Ax2T5H9L8bbkxSYfN
	 qfRlvar/xubHGJtsMQmb7QVxEteKxW1OqovpuXe5J1RfPOL6DMXHTegxp8HB3a79F86XG
	 xO4Cv7ahJdBDcmapNQjmFQ6NM/v6Zd0gVDNTCqlOGEgpFaeiK0tnLyii667cZFRiXzWsV
	 KgXHShZ8aUGdUpAgBcUbLT9YM8ufdh9IRwra8wCS4dxrENwNBlmt7IIvvaHpPWqk9jCTn
	 IkmTkdVR+EHm+oCJwngLvSzN5cdWcF1q8PV21mIUT65RqA6w9tS6OCZEj1fq/wzSVlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e7IeovZeiXgTbGpL6T/PAaZYKaa5CkY+g2LxQuvzKhg=;
	b=MR6AXZ43liQC7CcB8LrnoAzcDoXHl9xFzQWacFrqPTFrUHHm1ZVqeL888uJRwJOy/vHG
	 lxWmXx9QHjbjRGY0vYqZw5sAgQDenwwk9D7pNjhbyxjJXsscvtZyOjZzGRp5ZCVyB+UI3
	 EYc2TvxaTmrD/x7rG/Zw/sPvmnzUHgtH+BrEZMgEoGUoZW/xnekQ5Wl63j45yv7D339aL
	 RZSpkAyco/PExjX20XaTEBPVUAlntx2Wa1P0j6bWBmuJrahOI5Y634qLKD0KNmlXtKZ3l
	 3q2I4NdUP0s8EwWVT+z9ymRXjSjx71+N+pelL0p/ttMAr1m4ZoTz75bNp3mBZbWvy2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lHQcNsqZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2879F606A688
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2879F606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lHQcNsqZ
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7db1b2b94b7so261256137.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:24:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796667846; cv=none;
        d=google.com; s=arc-20260327;
        b=AfLxn7fg7+bER0YgckimVcF+XOv25qjyB/mkCLXuZdGvPVR+ZFnGI6qmflvW8gw4uN
         M/a4ptnlaBHYCUTixGGsSH9e3bbbwKOF7fxdZNPKYAwd0opGLraNB+vuSwlhMECm1m8U
         xrNYIPFGLdQSH8BWdOlNUzJDKy1U+2e5UJntEvNXkrjfRkrZQv9KiiRFWA/N7DCS4syc
         qTqxwhGoMPg/wVrr/cx9kXildCH99CYDS0QsvmEL7F6WdFaCj8fpXSKKsI4m/Rt6YqA4
         SQZqI326F6OmuCu1b0UUFf8bnxnPmOcyle3xNaj0SsD+2QJ9ZM/fuXIg7TJtJmuYE+Nk
         JG9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e7IeovZeiXgTbGpL6T/PAaZYKaa5CkY+g2LxQuvzKhg=;
        fh=OA6O+YKl7RrrEyTn6TTX5whT7KlqxferYoqsdo/WgCY=;
        b=BKbHxRV6ERXtpxhP29kii1bzmCOKLE3DaBeyf5qL4EgIGNVLKxOYZCaSKEU5YBxLNP
         9q02K+ZEkTAutcutqo3u3XdCJ84FZ6z6/GQKb7XZbEHNm3Z06DVt5dx9ribNN4HrC4GW
         YHaFKcd0dcEfG7+7lXIWWlZWnWPFkslrZcS99+S3QLf/eBBDqHmyGzG1WL8yVSMHYSz8
         VVIYFFQ6Mm7JdMZzQZbpGYOUBRifQ8IsgB1YpfBLDU1k+ec7UTY++s1Gc3r7qO1CeF8H
         PzRQ3lgPsnH0AXTzN4ZRwYqzk1hbpaMQvY+3l4ycWZwrquTr83lQoTaZtpXDTSDKzxN1
         1DhA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667846; x=1797272646; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e7IeovZeiXgTbGpL6T/PAaZYKaa5CkY+g2LxQuvzKhg=;
        b=lHQcNsqZSP1YRg8Zgk2mQogqT6V/1gLtZZjuST/o07iUM8CNKUHjoVtDojpAWZC9ib
         cb4FC1hxAs0xtuHzZFBbmI4fjd4+PQ6O6CxlwXRBMl2pPGQM64xi4WOSPJW2ij37bQRz
         RBWpWzobIrf24omzLzLq6eGS5NdlDAkZq/oWKjZCmzJ3TGEauOR2fZY7D/Ahx3ajxvPd
         BtoiArWLuaLCx9F6sAWMu45PhUmhOS9WfPqgyorogL1YZoIdT55rF6Zrgd5/6d9PtRu7
         ROi63cn0mcCMjDFvWUpNDsfgA/PJIiW7ecPQuQI9uPbdS4UjITYC1pcorB28KzNAEvH8
         vbtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667846; x=1797272646;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e7IeovZeiXgTbGpL6T/PAaZYKaa5CkY+g2LxQuvzKhg=;
        b=J/sVF76uaiNOYNO/Q53I2wlFN6XVIZuWxvBf2ZA9FMj+ifnmMqT8ceLxCk2+jBg1pE
         nf0JV+h0g4tPL1dTcXJYVUeu1EAalFIRDQsZHeIoXZZgwWfxX5Fbw8JYInqKEuQ2aMli
         bDgHGDarG03OzRB/WhAMyuIsNhYn7TLv2KUtfKtdij0t+EDLytWNvfUGv1pRJE70NJP9
         W/efq+YvwIyJXd3PA8Iy8u9xqY00bjeifL+g9sWHfzPwMfc65Tbuv2cZq2qOKNsJ3U5w
         LBeBmmpbYo74La+kknvoyn7b21AHlMm4EkRlHDVjEoj91FHFiollWsqdmnTMhcH5+Hge
         hA+A==
X-Forwarded-Encrypted: i=1; AL+hErHTczl5e1GPtUVvNb4t+1aYQJHcVGj10Ki7u0OhdSypsQb+ArX3enLeV1evR+RqESNmAHg2199MLUdKauc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHfU1LbqUSETxGLhGbNidTTatinm5uOWrQg6CHnkbt6bjuF1iS
	KpshXFm9qYW95Hoyi9h31KPAEcEyQQcEe9aGQ+BIwZCNuuQwmNaX1q9kYH0RwK+9mgvPuuOJ7Vh
	NrCRRq6LfulGQ3jRdvZD+v1JatbMFIPU=
X-Gm-Gg: AZFdTZf5aYqtN3qaZFndWSwi6+lDPD2TjBA0O9P4ZY6eJeYraLCzllQrvZBjItPcuSn
	ztji7NTYJ2/H9O2kT+A6KATMBeN8bcs3P4aSGV9FiulJci2eziqtEaf7P1aO+LHltf84MndaB1e
	YCFE5aK3PleeSsThXhG5mJN4/d8WJHvNSHRuNTx6YGzAcbY5bdAAsfgYH7QzD5Noam0iI6/ZzOK
	3CgAP5SDCD2NdsEpgKUeyBPhW6ZZs0xj2e5XOeDDDdumc54AZnLL5egvfCO/c6sTcjPTndFBaB5
	E4vqzLfwMMIJQWCaSq3TDT1K6lbsiKzl8JLq4ESDNUvRN0+gwbgqzrJlB0lSyBhQRJO+f9w6W5C
	T0s2WpM24q73BsKNm7rTuaTjwWsQ2ZGa4waVPdVOS0DcSG4E7GvUDuQVgvS8Evj/pnDBYSyzHcL
	/vGDnsPRmSMPK3u4WTk64pLF4YgFKqzfjkkUcYWA20J+smdY/0fT6lPSZJd2Oic6dwDj/sTsqk5
	VI/74bDsUVKhGIV9WHxCp0IrhCVjf0=
X-Received: by 2002:a05:6102:94c:b0:7d6:5e38:3418 with SMTP id
 ada2fe7eead31-7daec570ea4mr11633168137.1.1796667845971; Mon, 07 Dec 2026
 10:24:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-submit-serial-8250-mid-rx-lock-v1-v2-1-7c773895f58d@gmail.com>
 <2026120446-unmanaged-divinely-cd16@gregkh> <CADvTj4o4CRQBqARWaJXT6GeDXzUSeZ4z3VUgXSHNTYsPrm-W5g@mail.gmail.com>
In-Reply-To: <CADvTj4o4CRQBqARWaJXT6GeDXzUSeZ4z3VUgXSHNTYsPrm-W5g@mail.gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 7 Dec 2026 11:23:54 -0700
X-Gm-Features: Aa3M54owDnKuOcGHz97bGij56Be024OMpqmIeUAO24z_jpTpo5jCXs8uvoW4z_M
Message-ID: <CADvTj4ocX0HKCQP8BRHGw37s7xCQsiVYF2SLBCrPG8F7tQK=MA@mail.gmail.com>
Subject: Re: [PATCH v2] serial: 8250_mid: lock RX DMA timeout flushing
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, Vinod Koul <vkoul@kernel.org>, 
	Andy Shevchenko <andy@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Raul E Rangel <rrangel@chromium.org>, 
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 1:12=E2=80=AFPM James Hilliard <james.hilliard1@gmai=
l.com> wrote:
>
> On Fri, Dec 4, 2026 at 3:07=E2=80=AFAM Greg Kroah-Hartman
> <gregkh@linuxfoundation.org> wrote:
> >
> > <snip>
> >
> > Wait, why are you sending multiple patches for 8250 that are NOT in a
> > series?  What order are you expecting me to apply these in?
>
> I posted them separately because the two series that build on them
> need different fixes. These independent patches actually do not
> depend on each other and can be applied in any order.
>
> The series that depend on them however do require their listed
> dependencies to be applied first.
>
> >
> > Here's how they look in my mbox:
> >
> >    1 N T Dec 04 James Hilliard  (2.4K) [PATCH v2] serial: 8250_mid: loc=
k RX DMA timeout flushing
> >    6 N T Dec 04 James Hilliard  (3.5K) [PATCH v2] serial: 8250: release=
 the transmit PM reference on shutdown
> >    8 N T Dec 04 James Hilliard  (2.1K) [PATCH v3] serial: 8250: calcula=
te TX length before preparing DMA flow control
> >   10 N T Dec 04 James Hilliard  (1.6K) [PATCH v2] serial: 8250: account=
 for partial receive DMA delivery to TTY
> >   12 N T Dec 04 James Hilliard  (2.1K) [PATCH v2] serial: 8250: check D=
MA channel configuration errors
> >   13 N T Dec 04 James Hilliard  (7.2K) [PATCH v2] serial: 8250: prevent=
 DMA callbacks from restarting a closing port
> >   15 N T Dec 04 James Hilliard  (2.7K) [PATCH v2] serial: 8250: clear R=
X trigger callbacks when removing a port
> >   18 N T Dec 04 James Hilliard  (6.5K) [PATCH v5] serial: 8250_dw: pres=
erve BUSY-safe fractional divisor programming
> >
> > What's the odds that's the correct order?  (hint, not likely....)
>
> The order in your mbox works. I checked the posted patches against
> tty-next, and any order gives the same result. It's the two later
> series that need some of these fixes first: DMA cancellation [0] uses
> six of them, and H616/A523 [1] uses the DW divisor and RX trigger
> callback fixes.
>
> [0] https://lore.kernel.org/r/20261204-submit-serial-8250-dma-cancel-v1-v=
14-0-b691fec8097d@gmail.com/
> [1] https://lore.kernel.org/r/20261204-submit-h616-uart-fifo-v1-v10-0-1a9=
fb4f79635@gmail.com/
>
> > Please send these as patch series.  Think about the reciever of your
> > patches please.
>
> I didn't think the individual patches needed an ordering note, since
> none of the eight conflicts with or depends on another.
>
> In general when I'm sending patches where there are dependencies
> or ordering requirements those will appear in the b4 metadata as
> prerequisites and/or in a cover letter or patch notes.
>
> I didn't put the 8 patches in a series because I didn't want to imply
> that they depended on each other or imply that they needed to be
> reviewed/applied together or in a specific order.

Let me know if you still want me to combine these into a series even
though they should apply just fine in any order individually.

>
> The two series that do depend on the independent patches
> explicitly list their requirements.
>
> >
> > greg k-h
