Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796133629;
	b=352MqvjJV2S6o3n9Ee+zauUQIX2xXvZCmwtSt9aVR/tTJ3plu4G5POvHZgafRbSsch+m
	 Uhk3nZYKS2RGxbgE3UEvWJHR5AI0mFB4d0FpuClGwngL+/p0Y8ivXJNtOGoIcALiLNKQk
	 j7TLyy732CyyZfn6Hco//KOHvMoMMiUUk9O9UXTghVjNZ4+ckG3qPbhGkIl29pg3bG1M0
	 wbL6KLS+TtTQGsumCDY5lfhcvPMDIJ/GXZr1mHnrTO4l0vuYodNOlrqJoB/vhO1Ve4ZGQ
	 EckJRfSTBsa2mO6fzKBEO7OJS6KAFGc/xOv4LWMgOhH5QIImHKJWtyfN8Qr08122bhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Vuvdk2QorR9NJkB1NZ+78H2l341j1afTYFQv8ENFb6Y=;
	b=5UyTPoTq7lEefxKd4x5Go+rAF5qsr8zFpQ8RCwgF9pca3BzoHMBOemN7o25nu1YAf0Aq
	 pj/jwnGX/MwMgU5GnIin+uoX8lh0rDcZx+5ISS/VcxNnYfMoumYFN6leYr252sIksxLm2
	 DWFqS93xWsE9UWq//v7tKQ3sW6qOOtfgKxqXIFCweVErAIq9qpNvOXtm90CvkjohRrjoR
	 wEi8xHh2DrGkKXH9764EDh3oFiwslmTZlAAhHk6QwX5LmbeEWJptnl0f81sNhXLDaADxi
	 X15jHHpEjBAamQzrYAlQAg8BswI4/bw3ErSga4tpjzZJJX8LSd4IwE3Aof/BIjD1t3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Z3/DfbjP";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B577C606A327
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B577C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z3/DfbjP
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4e2ec4b42so63004557b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:00:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796133628; cv=none;
        d=google.com; s=arc-20260327;
        b=HaVE9XZBPKb0fqZDkt2pxtmfiU9/CBSQXMEgsXzvnsYBipfpThDMNByQefIsgN+6K2
         ws9uZjHI1cS9Wnw0qxmyJQOeFS2DoebWNXK06dwgIAj70tVjXju1p2CkawKwG6//iti+
         05IEmIXMt0H6YZFuVnwZrGoq4iND/OSeD7zw1QY9+KtcSWGRUeY6isGwPm7/ZbpMmfvD
         aXUJQ641OP4CrSIB1vfBFa9UTKjPLnPPjaY1rSRxT5v60KdbcbBDM46rc+5956rAPund
         3Zmbtnt8+5crvTBiXigM1zsT6wnCBnSdwmUHoIUaI4uV4rNAIbRUmTzqu2RFJfFZbo66
         MC/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Vuvdk2QorR9NJkB1NZ+78H2l341j1afTYFQv8ENFb6Y=;
        fh=6tVOEWQjfXYtUihIuKi9G5g8BaDDeaZnyrgUXlV4Ecw=;
        b=TM6IERe/64mVH3UL0EMSf5VN/DhRy6Ndfa0d4H9DOygQct8NCUZ2JWMERNmN4uLD0Q
         sSXC3/6cEWRz8Dkz2VX4h8uJ3jv6EcGYsxdrpk99/1SiOZ5yMwO0mzam4KQHj/MGymwu
         NAOXrGTnZHIVtAcN3oGqd4lU6fpZtyzQPfJApQ/SkRAyo5Uo9s02s0IPlJDw8Gss7vsC
         nzdgidIWouJzP4F3O5AbpQVWsG7izPaK/fKVuK3cqSKmbbZdD7z+AC7YtfzUjzRKHew2
         xnzsMQ0hKl1L4IkA9m5UHjqC1qV+/Z1B+lnOVRPLoAwsVvMdNViJWF2vLN7BLTDlbLq2
         rTWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133628; x=1796738428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vuvdk2QorR9NJkB1NZ+78H2l341j1afTYFQv8ENFb6Y=;
        b=Z3/DfbjPbLHARaVnZLfjrDtTOLuPme85/4Zu5C4hm/qOVA/z3VYNCHInKGM1pFjEFT
         jj9bIOfGNdJlHMH989tIDp+aPJ5dbWo9yJdvJHtumxk1d+9p7E1sjq/VSV9oRRJxQVaM
         p08l8bSezfIgPFzL0OLHI2PmyJ9pU3qRTM/ofUdbDhaLm9rXD2JtZabmMZvkQ2dFOVca
         2o10mlrzCy+XwMZNPvLl8qIboihqqJnMxq7UUQVo96tVNkfiZVcxj14rjrLv7U2UYM30
         X+nx4eeHUcXQ9my2B8zUfVlc03WnBOWBOaZRJVjgkjHOPHlRun7DW82BaiYs5bgXasjQ
         eYHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133628; x=1796738428;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vuvdk2QorR9NJkB1NZ+78H2l341j1afTYFQv8ENFb6Y=;
        b=TLTtLZHGgdBkMsn89rZRIZeWP1W4J9vWZ/syA42XrFRasPkkuuJZoVqTk8DCG3rFc6
         U1FlxFOIwIqBT6k5yh6rGEUNSf1HBWPXlior4V6uzwhTtpam85NrOvs1yWK8Ap2+qC6R
         4wlHrQYmz0FrmTPaRYzeZ67iqEiH6pV7wHiin5nikmJLJ3T/kQ0DS1FON/zcEebPjQYn
         1dEZ1b9BnZ0KXSH99OmS/bKeRbwveVGQZgFFKH7PbI4MKWsjSylUJEhJOOdtc/gBOq5J
         2JN9TJi26ujVk9dTj89eR3fZ1sAaLI18HZuFQo7DwL9yL53onsJHhQEPw3tswO4LXoml
         ZS+A==
X-Forwarded-Encrypted: i=1; AL+hErHXiNmn0NbicQtf7JYR/i7DYv5gboc/PkY2yVZ4bXTzlU3T9DG/xJHSywGOnpwtnlGlpN9j5PSrG5RPMM0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OQtP8yfBcKs1Ya2wk4uBGLSF3iI7jz2t72xrYXOpMG42PNcjN
	mPuPZON+o1AtZNeM+1O7oKvYPzsPIkKFNp/vtzHs3DjRBCQzx7wChm9isR9cmNEPL2UYGzdtCHw
	wuA5lsrmkCALwT3vUudOQ9m+kRfXMYdA=
X-Gm-Gg: AZFdTZe0/HrvMkEubD19DrZOSZUBB088TaDnIUPVGAzz3mAo8xIF39lpSEUnEQ3p7Gg
	9JUiG2s6sF6NmNsF5spURDqKLdciOrEAL8YPtwQtULP1sQlzBJsVX371JdhsSkha6rCMAghPKXL
	edS6YZLTmahgAK85NAVirUwWJN9QV38xYTbn0flBOKuWhd5zUuzhCnfNEHSJiImpe5Oov98cCyF
	5ELRbD/sdU4XHicGVEtJs0Pwfq+B59Cvuba3FzfxHCIoCctA01LZB+Nknu3iFzrO7RXWtn7MUsS
	j4JIJor+0cMRJrwMGqoJ60HYWLbgUTkLESbm8bz7L0Cz9W6KCxYIRNfnniwKEUVTH6tYsuMXFaP
	ZZB5NUcRcAJjIK5DMm19fFPX0coFauIEAZP0r/pAGpIVLb6L9e6jIVfy+OONcAbaHkobnmkaVbT
	xw69JczuNOvL9mNOu5nU6RTjstPpGUSsaRjEAGFu+W8c2eF3s0
X-Received: by 2002:a05:690c:7348:b0:8b3:2b8:856 with SMTP id
 00721157ae682-8b520524419mr170838087b3.68.1796133627446; Tue, 01 Dec 2026
 06:00:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261107140700.16036-1-punnaysharma805@gmail.com> <43b41d16-499f-b3bb-82f3-ea82f7ea99db@linux.intel.com>
In-Reply-To: <43b41d16-499f-b3bb-82f3-ea82f7ea99db@linux.intel.com>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Tue, 1 Dec 2026 19:30:15 +0530
X-Gm-Features: Aa3M54p6mGG7c0982djZM0XJR6UjGa_AKoMDG-xkBJiZOe5B_UQfKj7f-w4QtBw
Message-ID: <CANw-i3kPwm=Evpp8EZJCs4ckUu9v+hbeg6UxKnUZg9DWUnYZ9g@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: ideapad-laptop: Do not warn if KBLC reports
 no backlight
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Arnav Kapoor <kapoorarnav43@gmail.com>, Rong Zhang <i@rong.moe>, 
	Mark Pearson <mpearson-lenovo@squebb.ca>, Hans de Goede <hansg@kernel.org>, 
	Ike Panhc <ikepanhc@gmail.com>, "Derek J. Clark" <derekjohn.clark@gmail.com>, 
	Stuart Hayhurst <stuart.a.hayhurst@gmail.com>, platform-driver-x86@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 1 Dec 2026 at 18:33, Ilpo J=C3=A4rvinen
<ilpo.jarvinen@linux.intel.com> wrote:

> Hi all,
>
> Given what Punnay says above about BIT(0) and what Arnav's device reports
> [1], does the BIT(0) have anything to do with the backlight type? If not,
> why are we using that bit while reporting an error about unknown backligh=
t
> type?
>
> [1] https://lore.kernel.org/all/20261126073107.765676-1-kapoorarnav43@gma=
il.com/

Hi all,

So, to answer Ilpo's question: on my LOQ 15IRX10 the answer is No, KBLC set=
s
BIT(0) first (RETD |=3D One) and only then checks the command, so every
result has BIT(0) set and the actual data sits in the bits above it,
like 0x5 -> 2 (KBD_BL_TRISTATE), 0x7 -> 3 (KBD_BL_TRISTATE_AUTO) and
0x1 -> 0, and the brightness read already drops BIT(0) with
FIELD_GET(KBD_BL_GET_BRIGHTNESS, value), it's only the type check that
uses it

Arnav's V14 G2 ITL is a bit different though, as his patch says its
type query always returns Zero, so BIT(0) is just clear there

so I thought of a v2 where the type check looks at BIT(0) and gets the
type from the bits above this, but I need your guidance on it

btw the ThinkBook question from bug 221198 is still open

Thanks,
Punnay
