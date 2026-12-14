Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797281053;
	b=LwtFN1SOxaz6vwJFQ/F0YjFpmOi/TR7gG+SSLgTUk8WiEI/LJR0HNoj/AbGJc8h9ZMZh
	 15pieSNiiap/Cgp9vQKW8T4+IjqgPGoU44kNxWsOMdnJ5MHPAvOa1rF9fwVIRoKcgVA/+
	 x361+cmmsK/eGqzcvPpfO0Sv4cXwzJva6sao1huSiMDl779su2wV3JsJoYMxSnXoSQxfy
	 JFY/urcBnUZwjhF4R3btYW2JVYnKhOhRRq0q0GB+79856QJKRcey13hAvpcjduQJJkD9m
	 j5suOyOJUPCUungzS5Wy6etUkslArbhqt1u5530+ugrBCogs1Q3Bu2AnpKWSA/gdPhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=TqUgymlCS3DVmkcLTh5mDArfPb4rrhB1ef/kHvae480=;
	b=M3FTDIbR8Z6khhUg3g04pjK9ELyC9lVf9rtV8VskNnJU67lRe2RnKRARht1aO1B6+7Q0
	 FDTNkLOqK59T9iieFwpXzm6nX37zoY+L7xx2c8JzVXv7yn/TGYQBw46PDAYqKjzEBDFxR
	 kjZIbSCLTFr7HSgiqLiGvuhDRZGjIU07/KY2hqYdsRdkoBL8Gvf4diH8WlwpPXlhvol/d
	 sx3urEPfbizi8eLnhZk8BQzG+taoeljyhkEcJY+zT8GWmFTqRIuw6TbQJtTxWpGQRlLvS
	 6Koypvthd/0USJ5dJJ+csAKMWIXMota58Vyd2KPX7oUxOcvqSITxIk9XSndNsbzNQuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y+F5USui;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2866F606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2866F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y+F5USui
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5578d07096so70379066b.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:44:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797281051; cv=none;
        d=google.com; s=arc-20260327;
        b=NgHFXbqtpC0X+a9RUSjRUfkLGEP5mp5uwR11NVAbG3iEEedMqF3dMUr+zkl474An/o
         LlHR1tcrRQDHsoGF73l49XUEKQm7OsyzrtycKZBXvgSsce6yDZbcrR5bWbrpsQJslGu5
         /D25agDtlaZY0p+K/mMgXF019bbFXB5SPjIkEM3Fy/l0jKJyvtCRZ8J4CqoC5gwB1y1S
         x0GVwxJyazFBnu2YeF2opTiOD9DnQl2tr3ZdyVwAi9IcjMhs1YOlXdvApozgzscH9eYL
         pfwnvB3ZiNk48lVngCyRK5yVnP/vCedQ6tPWFaBWpWGf7wJVATCoGrGejzBmJCYQ4L0/
         fT0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=TqUgymlCS3DVmkcLTh5mDArfPb4rrhB1ef/kHvae480=;
        fh=2k638eVcVvo4u8KNlt54gv3+DF8AaJtEcbQ6AyvzhFA=;
        b=XdbElFLIMDi/2g5phlTN6SjSp10idZX0CWj4Jh1kmWfZ0rAJzqAjxTOYBRNwxjBZxT
         T9bQJckcPtfMsLDMYrwtVB5Z2lpgMaqOGXeZuv9KBGTsnlyBk9aGp+i1wlEG1M7Rjasy
         a/5qrWB1HmMlksFfoyGxjzBYwP0cZUD5mb9Cpy6ArWQ7FjDD1rRXeRdetvFQL/9VpTqD
         5ys7uIq7J+A34WjG216dzcPEmnNc63pbpTcVdeOfla7kflZN/v/rJHy9P73R514mdddK
         d+Sa7o6uSqbGePT7aEyBIUj9JLi927EZsWT664KpUfV++KQ2eCkH0v/Jlp/lKVFFMN7L
         Uzew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797281051; x=1797885851; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TqUgymlCS3DVmkcLTh5mDArfPb4rrhB1ef/kHvae480=;
        b=Y+F5USuiiT78D/9hzp1R1oCKt1O3HM8oHD5SKTblXzjEblXRDMUpQHZqwMyt0GZ96F
         CYu/EJhOYXy/KIKNhNTYlFfUwO9Pct5SdsqN6+zUWY/KBFRZPMbWF72I6sIUGBAYM86Z
         OVy3bVeeLdEYjfh3uLGvShR9wta/OBiUzh/MDh9Tsg6Yf1p9a+52TZYIksbeSnlrvX7R
         C+4zweNvh3Kj2kOMOvhSTQaS7ds9EN5dQ02Jik6i1ftqNCmN9X0Dvn2SctosxHaH3E06
         0ufoJ9H9JpUJt4XxcNw6tTm1K/5NonwaJXGFnx9x8Kd4RwjkIh7oSUS+CZ1b+m3GeaOC
         UvSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281051; x=1797885851;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TqUgymlCS3DVmkcLTh5mDArfPb4rrhB1ef/kHvae480=;
        b=qlipPApXjusrSWN4ZrfkVzQySVIRf4G1MCl2tMPd5Ave+0MyDP39pqK2wZ1sV2eokV
         qJZ97uCOXdl2r4NzGR9aKJZgzRxqGcX+1d/uM5ig5XdD1vaGo1UqBowqM9HXIHC1TrlH
         Ch3wT85oZq48s31llIsWmBiwOTQTtBvPtl5URKi5JH4DIeLG6F+NJtY3cUYM3NbE3RbR
         hZnAvFKXQ7Pyz3+/TRm8ohiyDRqAZ1bmynl69O+YqurysniwddW1uW6kXYIM1+wmJ4gX
         Qzl/hAb35EaxvRfg8rX603Yl7BpWjIHJ+LGJpTEokkQ07QVsgQY4xcsB5Zyfm5R2Wqur
         4TIg==
X-Forwarded-Encrypted: i=1; AL+hErHzo3UHvpBC/mbuDs1m8BPIeU7UE692DmzoZfr6ujOJMPoPghe/y4bk+7ChT7VLepjsUX3tmXQwX/heJng=@vger.kernel.org
X-Gm-Message-State: AB4q+uElZDsFzQg6SzdxHWsGx1Ht6FU/AjskR+YedkCETZHKbmWNJZ8J
	zWp+Z0i7DaRbEGwONhzg8mg6OyxuvPLSlJFEaXTEno+2FiYPILML1tAAP2w+ptSee72iqTfi6Q0
	pqem6DCN5Zy4RtnzPQcKJK2EPLc4ey1U=
X-Gm-Gg: AZFdTZeTzijrCjSLjT0v+hVJFabDTnfYjQ7MsHm8ctRmkuWwcO0BOuQ6NLwSUbPn1ma
	8KyvxFfZ6WqhzMxuUAr1YGVL+oK2vG4jPyhsypVHLu1jSxUCIT00I0qk0Ss+2lvDK3BoXB9z5Qx
	0snCLesTZhHxuV/2L/k9tTweasnCiXjwv5MoLUO7B4jjZUlZuI43EcIlo9B2aWPpWbrO92qubde
	Tz6rZfph88O6Ya9Yi8eKHjuJ33om9MvCPEUSGMaGuNsRakPMnMH5iSwQpYGuK15B/REN7zcEkV6
	tdU/P9zSpe/D4fp0rJEX6of+ksN+KZ73X/V5Mt9xJrMZS7HRSVUI3qhTGYoAsgXAdqw/qzP7kC4
	Vclw9BQPfz1nFhqyLdQh1eALvgSe+hXcY29Tt
X-Received: by 2002:a17:907:7f88:b0:c55:a2bc:f847 with SMTP id
 a640c23a62f3a-c564b01f8e8mr20223666b.0.1797281051315; Mon, 14 Dec 2026
 12:44:11 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 20:44:10 +0000
In-Reply-To: <5a7cf04f-170c-4bd2-8597-f4dbd1b17bc5@kernel.org>
References: <CAFvbL31N71EaUp8GLj8YLUyHAEstQvm8m-YkNdQ2=80cwxAR0g@mail.gmail.com>
 <5a7cf04f-170c-4bd2-8597-f4dbd1b17bc5@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Davi <daviazevedopessanha@gmail.com>
Date: Mon, 14 Dec 2026 20:44:10 +0000
X-Gm-Features: Aa3M54pbPjX_g9PtZnc8tyxkK7CWKHunhimUHBuWge83WeY_Dr6gEl-b3MNfCZE
Message-ID: <CAFvbL30ERBFCh98LXnT6xMw_S82EZQOmMbgYMMj1yaBgV8F=6w@mail.gmail.com>
Subject: Re: [RFC PATCH] ACPI: x86: Override I2CD status on VAIO VJFE69F11X-B0321H
To: hansg@kernel.org
Cc: rafael@kernel.org, lenb@kernel.org, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, heikki.krogerus@linux.intel.com
Content-Type: text/plain; charset="UTF-8"

Hi Hans,

Thank you for looking into this.

I've generated the requested acpidump. It is ready for upload to
Bugzilla #2597506.

An additional update: the touchpad also fails under Windows 11.

On Fedora 45, the existing out-of-tree DKMS workaround is now working
with the stock kernel 7.3.8-300.fc45.x86_64, Secure Boot enabled, an
enrolled DKMS signing key, and kernel lockdown in integrity mode. This
is separate from the RFC patch test.

I'm available to perform further tests if needed.

Regards,
Davi

On Mon, 14 Dec 2026 10:14:25 +0100, Hans de Goede <hansg@kernel.org> wrote:
> Hi,
>
> On 13-Dec-26 03:33, Davi wrote:
> > The VAIO VJFE69F11X-B0321H with BIOS V1.24.X reports the I2CD
> > controller as absent while its TPDD touchpad child reports present.
> > Without a platform controller, the in-tree I2C HID drivers cannot
> > register the touchpad.
> >
> > Hardware is Positivo Bahia - VAIO VJFE69F11X-B0321H, board VJFE69B,
> > Ryzen 7 5825U (AMD family/model 0x19/0x50), AMI V1.24.X dated
> > 2025-06-19.
> >
> > Static ACPI analysis found that I2CD._STA requires TSOS >= 0x70 and
> > IC3E == 1. TPDD._STA separately requires TPOS >= 0x60 and THPD == 3.
> > In the control boot, firmware status was 0 for I2CD, with no platform
> > node, while TPDD reported 15. The initial TSOS and IC3E values were
> > not measured.
> >
> > The physical A/B used the same Fedora-prepared 7.3.8 source and
> > identical resolved configuration, with different release suffixes
> > and local signing keys. The prepared command lines had no explicit
> > acpi_osi argument. Secure Boot remained disabled. Neither
> > amd_i2c_enable nor v4l2loopback was loaded. These were not official
> > Fedora-signed kernels.
> >
> > The control had no I2CD platform device or touchpad event node. With
> > the override, the I2CD DesignWare adapter, TPDD i2c_hid_acpi client
> > and hid-multitouch Mouse/Touchpad devices registered. A repeated
> > five-second input test on the 0911:5289 Touchpad node counted 0 bytes
> > hands-off and 30480 bytes during finger movement. An earlier run
> > counted 13680/21696 bytes and was inconclusive. I2CE/F remained absent.
> > These are photograph transcriptions and physical observations, not
> > raw logs; cropped paths have not been reconstructed.
> >
> > Override only I2CD on the tested CPU, product, board and BIOS
> > version/date. Retain the exact CPU, path and four DMI checks used in
> > the tested build. The candidate changes only the source comment
> > relative to that entry. It neither writes the firmware presence
> > fields nor explicitly invokes RSET, and leaves all children and
> > siblings to their existing methods. Successful enumeration does
> > allow the normal drivers and firmware power callbacks to operate.
> >
> > The A/B supports enumeration and touchpad activity, not which parent
> > firmware condition caused absence. Clicks, gestures, suspend/resume
> > and long-term stability remain untested. Secure Boot and EAC
> > eligibility have not been established.
> >
> > Link: https://bugzilla.redhat.com/show_bug.cgi?id=2597506
>
> Before we add a DMI quirk for this, can you attach an acpidump to
> the bugzilla please ?
>
> I wonder how TSOS gets set, note that is different for the TPOS
> TPDD._STA checks (according to your text).
>
> Regards,
>
> Hans
>
> > ---
> > Hello,
> >
> > Tool-use disclosure: AI coding assistants GPT-6.3 Astra and GPT-6.1 Sol
> > assisted with ACPI source analysis, the narrowly matched quirk, test
> > automation and this message. GPT-6.3 Astra played a fundamental role
> > in developing the fix and preparing and validating the experiments;
> > GPT-6.1 Sol assisted with subsequent review and submission preparation.
> > The requests were to diagnose native touchpad enumeration, minimize
> > the workaround to I2CD and check it against kernel source and A/B
> > evidence. I performed the physical tests reported above. Automated
> > checks covered patch application, style and laboratory boot.
> >
> > This is an RFC for early guidance, not a request for stable inclusion.
> > No Signed-off-by or Tested-by tag is asserted in this review draft.
> > A genuine contributor DCO sign-off is still needed before a
> > merge-ready submission.
> >
> > Are override_status_ids and this conservative match appropriate?
> > Would you require a different way to constrain the quirk or specific
> > PM tests before considering it? The four DMI slots are occupied by
> > product, board, BIOS version and date; there is no additional vendor
> > check. I have not generalized it to other BIOS revisions.
> >
> > The Fedora bug also requests an early officially signed test build
> > while upstream review proceeds. VAIO has been asked for firmware
> > guidance; no firmware correction is confirmed.
> >
> > Patch application was checked against mainline commit
> > 239844758791b9204d574c61f67b87e9a08c6b43. That mainline revision has
> > not been built or physically tested. The patch also applies to the
> > exact Fedora source used for the A/B.
> >
> > The original patch is attached to preserve its whitespace and formatting
> > for this preliminary review.
> >
> > Thank you,
> > Davi Azevedo Pessanha
