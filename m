Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797457967;
	b=BwsW4L2wxb0P2fOXSc0MtLpYQrfRgnojJ7v6BGvu6CCKQrVE/xTusE73LoLd1pKPXZkE
	 xBbC558viT9leCGXJhNkZPMZ/fZlThw9Jy2lYr7HrgklK/Wg4QfKHoPrRd/BYQCcwGIS/
	 +t/uk+27uscGn++jwh6ztVo+gyAWUNzWKqMbKoJxZ+a47hZ0awQVM2iXHXclVD02OpAiy
	 BwkUIlKCXvaxQ7bnAM6GBUbzORitYapDXW2xLtOxkInP4o6sXVneAyfEdAA8egFYhKrJb
	 upfiKq8DnUFGr1fzhavb1BRvSzxKBPVVycplYZbqj3SDLfhLR1/BE1r52VTbuZViv6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3QoJ735YPLJEIZhx8RWeL39Rx1QtIoWiXRmRBDGxxsI=;
	b=v2LXRbhl46LcwavNHo6uTjX0c0b/iAepJMpA1Peg1S0L2yOX5BIGXZlomkJpTZuMUl8s
	 m0tLQSyPXcGS2xCojcRPxBWLJmMgH97Q+ePCC9fDAg2Sd8b8AuUd2xa/0kw+gCk3q9Ucz
	 BFGWGKOrqBao/CIhWvuDycSTlMz/VA8D7CGB+0D1kIu3W+K+3uTnwxsqXMAruA3f27OmR
	 Q8+EF56A7RfcXX3oIIyEfkYCZVuqoMxa0ITatT0Kl3he66+qRWcf83pQkB/KqoZu2OhuH
	 bnmc6AWIIDp8ui24sd3Sc+Bw956a3JJPeZqpvhvf4oeHVeof+1Ef3WTm8IBYcZ8p8fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FMCf0/6N";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84EF9606A336
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84EF9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMCf0/6N
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b03b687cbcso1058971fa.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:52:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797457965; cv=none;
        d=google.com; s=arc-20260327;
        b=hTDdMNF1SbJ3TbV8I7uo/+ko9oO33afGWeFx/esBeqOvgRD+fY9Cjk3kVBbjP2PLva
         O4vuFcyzs7avXVq61WW3c43hWBbGPe5zbWCUW2Q1pr9zmTfvfFPe3ARsY6KrQ/OMliy/
         piAsoNoAcr9OO25yT/gPDH9gFkbz2nQu4ENakHn9Ug5pPFBQnjw5EYfL5gdU0dexhbRH
         wsZp6Dwo4TSgfoTolqjvPGqjzUPMgBPIcPpz2ZAsNUY7fechau2P7v0uxmgSE0WA2OL+
         3E/Ujsrej1KnD36UTTWyM6rbJrT+ptNV0sUXPtp2uM9bUr1HHKLhLicizL45rb5hGX7Z
         faxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3QoJ735YPLJEIZhx8RWeL39Rx1QtIoWiXRmRBDGxxsI=;
        fh=KBfhLM1xrssZO8V1JEcHliASWBeTIJs04YtgIMGAV6g=;
        b=XUTEVYgYiTqJVzeGi79KeuS5bIXVRzFquKrdG4+x5NUYJK94fwRpS2zN81x+7NLQrE
         vsSEAhua3WO/Uc5/B2WPdYmHutiPLIGeJQjC7VcChYkg2AhO00Zy6A1ilSlKFaSS4LA+
         XQCcrTmcPbi6jyUsHkNPT+44x6iRwbFqkgug471iGOVXFjVtBN0sq/gSo476vH0Tf3R8
         76HdWnvIHNfiWvexngUe9mD5Df9WZXiCpL+SgtrROQwHBvKg8pLFPpNGhL314oiqPzyU
         h4uvpDdmRiJ68VwmrfSYvER6tgF0yOLOgW1Q2VIQsBW0KafZiukQ+DJ/0CMZ07+Ygmbw
         2v3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797457965; x=1798062765; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3QoJ735YPLJEIZhx8RWeL39Rx1QtIoWiXRmRBDGxxsI=;
        b=FMCf0/6N4z3LhaJzlWgLSCTH1oUp2VjtLTuXCz+LsFfgjlaHEncP6rMCU9NihKIgsc
         d8McMP3zcXswPSuM/wz2apBvx+ly1GpYgKYd7Ir5Ah9vnStogloWRP8DNFzzxcLGf4JZ
         NbrTN3irgUa8qm6anYo9dINbgLBXa2/GC+DS+dUQviD/v6uPwVYoS+TzfRox+Wy7SmOe
         EDdUIyupV3yBKu27D03Zk9HYkn4QQrZ7XRkcM93mcC2W7JeZkx9WqFvycsBR7M6YVVZn
         As8MvnjwvNm1XHstBolHJDJkLe7SBPu/e2j8/1pKxoCQoCes5L2TlDvlL5nMrd8hVlA/
         8qZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457965; x=1798062765;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3QoJ735YPLJEIZhx8RWeL39Rx1QtIoWiXRmRBDGxxsI=;
        b=BVryRdvLcrqFp25RIeoMV42cdx7YyRct4e08QO3Edbl/GjajPEd08lBJ0UOQdMy9np
         aIYk8joxKyPrfoqypfG0EpeBYQ33oppiHkdhrxNB6m4Wnr5YdGR56iH69b/HG3n+HRN8
         kIX+htclyDPCrMFDlRFu9+xvjB+v/o3+XUApKu5IP7t4KBDq6s5O60jO77ApRXSI6cry
         yRugeWV2odcNnsa6E763r97R/buORIYOaaz91ptjSbyh2Qr+hLwhLxjw/V/3690zqB0Q
         p/fBW9fAWyEeSvBPC4NjASHWueegW3BpTMY7DksC0hq+N+LQyW6Jzn6NH2xu0jzEDDQV
         2VWQ==
X-Forwarded-Encrypted: i=1; AL+hErElSTOfyXRoXwpY6HQs3fGV5RXFEgfV0B+8JrbcYVNK09SgEUAqFsd4lXisMm0j1AlgphgVhpymNHhAT8U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJrJAPm1fscyojfjdqU8UeJbcNGqa/koCQI7H0CAFGdwACRXJv
	leh7ol19PFRn4FDh4MFSzLwpQCm7zGf6KaOx99ouUCNvOgC+QObBiwiG0ulooyUiKHpl+FhfVLB
	hgWlroj7TTDX1xzgo+Do/Y6FbIx7Lyqw=
X-Gm-Gg: AZFdTZft7nSw9HN4XYP4zrpH936XiXpLWM2lK0AlP5lMWT521ep/Vss4P++Hh8S2BLr
	qOXByd4l7BgL3L+7d2zZtCZwbKdpLernM1efMRKdFMZiGLcER6eT2Gj6PO1iSUzhAXQpZKSooqI
	MJNuozfwxLDRtUx3OYMPx8DneNd2kQrb5sceJ81sg/S2QVmWYBSe640gYxN2DWwkSczhVe/aMf6
	djbZ9nTaY659lKfx7yO0/Jq4xtUiZPRfGJIEbPQIm8F/hUzEXqOL9TWphXu9HDrIOqmoyByPEYs
	Cb2WrszDB+MXAloMUYg7HBomynP7XfSqQ44DoD2DsCmFkNByvaAbOlakLiMF5KKhqqedYJ/c61i
	3il44/jsEFPeybHE2DajqexQIbdjRSjFlFRC/RV/x1rGUQLcqkqguvkjM8Gx8Kb+JQU2p1MVhoZ
	4Kg93i/c3dfp3WcP+/puyqO89fFAyCkajUXELXTSP5aJ+Gei4xqKsHCPTTmuWDHNzCiUfovkJet
	wtVb9SR
X-Received: by 2002:a05:651c:3617:b0:3b9:ccae:4284 with SMTP id
 38308e7fff4ca-3ba071ec0a7mr10841641fa.7.1797457964242; Wed, 16 Dec 2026
 13:52:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215232341.2420890-1-christophm30@gmail.com> <FLCrQGPd93LVppABo25eFTNu5FFqV_-zG7eMvr7hO6pgg3G6jmolm02Iq1PJ2Zm9FmNasYuaOS1RUFbDg8eOynNvdEmY86qiu58dwolIQHA=@protonmail.com>
In-Reply-To: <FLCrQGPd93LVppABo25eFTNu5FFqV_-zG7eMvr7hO6pgg3G6jmolm02Iq1PJ2Zm9FmNasYuaOS1RUFbDg8eOynNvdEmY86qiu58dwolIQHA=@protonmail.com>
From: =?UTF-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
Date: Wed, 16 Dec 2026 22:52:31 +0100
X-Gm-Features: Aa3M54pQ1KHPAio3dO6cS0voY7CetC5ocqR6MaS49vVdMRFl9ub2yJAFds8fHSA
Message-ID: <CAHB2gtQC9WCuFS621_8c4HW=KqFS9xP827kmDz0O-FGFVhnk-A@mail.gmail.com>
Subject: Re: [PATCH 0/5] platform/x86: huawei-wmi: Improve support for the
 MateBook 16s
To: =?UTF-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Ayman Bagabas <ayman.bagabas@gmail.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Guenter Roeck <linux@roeck-us.net>, 
	platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	"12313607@mail.sustech.edu.cn" <12313607@mail.sustech.edu.cn>, "denis@mfthesun.ru" <denis@mfthesun.ru>, 
	"cian.ruane1@gmail.com" <cian.ruane1@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:06=E2=80=AFAM Eren =C3=96zen <erenozen@protonmail=
.com> wrote:
>
> Hi Christoph,
>
> A few of these overlap with work already on the list, so some pointers
> before you do a v2:

Hi Eren,

Thanks a lot for the pointers!
I had missed all of them. I tested everything on the CREF-XX today.

>
> 1/5: The symptom looks like the one  my charge-mode patch fixes on the
> MateBook 16 (CREM-WXX9) [1]. There, the driver's 0/100 ends up as 0/0
> in \SBTT, which puts the EC into charge mode 4 ("smart charge"). The EC
> then ignores the thresholds, but \GBTT keeps returning the old ones. v2
> writes through \SBCM in mode 1 instead and reports 0/100 when the EC is
> in a mode that ignores the thresholds.
>
> The CREF-XX ACPI dump on  linuxhw [5] has \GBCM/\SBCM too (same HWMI
> functions and argument layout), but they go through a different EC
> interface than on CREM, so I can't say whether v2 works there. It
> doesn't need a DMI entry, so it should bind on your machine as is.
> Could you give it a try? The raw \GBCM reply before and after
> disabling the limit with the in-tree driver would help too (as root):
>
>   echo 0x1603 > /sys/kernel/debug/huawei-wmi/arg
>   cat /sys/kernel/debug/huawei-wmi/call

With the in-tree driver \GBCM always returns 00 04 48 28 46, no matter
what is written with \SBTT. On AC at 83 %:
  60 80  -> discharging, \GBTT 3c 50, \GBCM 00 04 48 28 46
  0 100  -> charging,    \GBTT 3c 50, \GBCM 00 04 48 28 46

So on this machine limits set with \SBTT are enforced while \GBCM
reports mode 4.

Your v2 uses the \SBCM path here. Limits work, are read back and survive
suspend. Two problems:

- Writing "0 100" (mode 1, 0/0) does not resume charging. At 83 % on AC
  after "60 80", the battery kept discharging (watched for 60 s, seen
  four times), \GBCM 00 01 48 00 00. Charging resumes with mode 1 and
  0/100 (\GBTT then returns 00 64), with mode 4, or with \SBTT 0-100.
  Mode 0 is ignored.
- After the in-tree driver has set "60 80", your driver reports "0 100"
  while the limit is active, because \GBCM says mode 4 (see above).

Sending 0/100 instead of 0/0 in mode 1 would fix the first one here. Do
you know if that works on the CREM, too? If your patch can cover the
CREF-XX, I'm happy to drop my 1/5 and test your next version. I can send
the full log if you want.

> 2/5: Cian Ruane's keyboard backlight patch for the MateBook X Pro uses
> the same \GLIV/\SLIV commands and was applied to review-ilpo-next on
> Dec 14 [2]. Your \GLIV returns the level in percent, though, so the
> read side would need a per-model decode on top of it, plus your i8042
> part. Your base predates that commit, so 2/5 needs a rebase either way.

Confirmed. With a CREF-XX entry for quirk_kbd_backlight on top of
for-next, setting the level works, but the brightness reads 0/25/50
(\GLIV returns 0x00/0x32/0x64). I'll rebase and reduce the patch to the
DMI entry, the decode of the level and the i8042 filter for the
brightness_hw_changed notification.

> 3/5: For the \GFNS fan speeds, the honor-fmi hwmon driver has been the
> route so far: Denis Yakovlev's series adds DRA-XX to it, with Guenter's
> ack [3]. I tested it on CREM-WXX9 with an extra DMI entry, and CREF-XX
> could be added there the same way.

Fine with me, I'll drop 3/5. One issue: with a CREF-XX entry on top of
Denis' 5/5 the driver fails here:

  ACPI BIOS Error (bug): AE_AML_BUFFER_LIMIT, Field [IBUF] at bit
  offset/length 16/16 exceeds size of target Buffer (24 bits)
  ACPI Error: Aborting method \GFNS due to previous error

\GFNS on the CREF-XX takes a 16 bit field at offset 16, so it needs a
4 byte buffer, and honor-fmi passes 3 bytes. With { 0, 0, channel, 0 }
both fans are read correctly. I can't tell if the FMI-XX and DRA-XX
accept 4 bytes. If they do, I can send that change together with the
CREF-XX entry.

> 4/5: Fuwei Xie's v5 [4], which  I co-developed, does the same
> \GTUB/\STUB profile with capability detection instead of a DMI quirk,
> and also handles 0x2a6 and re-reads the mode on resume. It has been
> tested on CREM-WXX9, HONOR FMB-P and DRA-XX (Denis reported one issue
> with mode 3 that still needs a fix). A test on CREF-XX would be very
> welcome.

Works on the CREF-XX without any quirk: balanced/performance, switching
on AC, Fn+P is reported to user space, and after suspend it reads
balanced, which is the real state (the EC turns the turbo mode off on
suspend). Hotkeys, mic-mute LED, charge thresholds and Fn-lock still
work with the series. Two observations:
- On battery every write fails with -ENODEV, also writing "balanced"
  while it is balanced.
- Event 0x2bb is logged as an unknown key (same with the in-tree driver).

I'll drop my 4/5. Feel free to add
Tested-by: Christoph M=C3=BCllner <christophm30@gmail.com>
for the CREF-XX to v5 3/3.

So my v2 will have the keyboard backlight patch and 5/5, plus 1/5
depending on how your patch turns out.

Thanks,
Christoph

> 5/5 doesn't overlap with anything I know of.
>
> [1] https://lore.kernel.org/all/20261214-huawei-wmi-charge-mode-v2-1-b8d4=
74b25711@protonmail.com/
> [2] https://lore.kernel.org/all/20261026131720.9885-1-cian.ruane1@gmail.c=
om/
> [3] https://lore.kernel.org/all/20261216053053.22756-6-denis@mfthesun.ru/
> [4] https://lore.kernel.org/all/C155DF63B372E25F+20261201144116.357623-1-=
12313607@mail.sustech.edu.cn/
> [5] https://github.com/linuxhw/ACPI/tree/master/Notebook/HUAWEI/CREF-XX
>
> Thanks,
> Eren
>
