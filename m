Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797226511;
	b=dDnXPIYe7Lu0fMAowdkJECItNe9IUk+wndmJoaHk+rv0yAdz/URONn4Ipa549VTkGrH+
	 5IMzaH/0WX20508+vfbnNPqlKLoVY06ctycG0H14P44EqmadTCjc6RAOMt3zINmwG0u27
	 z2bhICz5tFFEgexlKXZYw19KH275ZFWAr4upWm8CO0bssr56TTdd5VG/QjJfKF5xq7CF3
	 KGl3v4B5/iycQpBOw9fKhxQerFweEqZFqdh/Q4eZRSxvqHy8VFMbASXvGZEzkdcfdOk5J
	 TrzJTNaQc20mHyBXF/GIw5UI34xWZJHFJIOw5r5flK6jxw1N+Loyqdzlsp+8RAXJdIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3UlF2ovwQhYMabDOpGm/vITlvfd5uhR4olGQwSdq+4Y=;
	b=FMwb7hY9Tbsft7Ct3H2+zyq2rKTcr53kp5s9rjXmzi9P0NTexszAyCgf522CDl/Xb0iq
	 EOLIPe+GmlvJvaH7ua2PNe1+EdRaUj4b12a9hFBfuwAqJmvqyeYK4z0GH60FwM0v90pri
	 /fXerMOqSMI5HvsenivdF69/PEpibBplnqVBC0TeaSu6RUp9jv4t5AFz8/6quMTkzIH1M
	 W6Nb006O9OKPMKOplJkcIL3YrCeifHfogyCYzRF8BQeZu316TXnbv9MJeE5kvqtdm4Top
	 JuQRJjyx2I2RdDvLxQis4OBV77/pBHRVEAIZV0slYmlwFYUpGjs+ZbmpaksOdMEJpVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EC6ZHIZK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D467E606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D467E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EC6ZHIZK
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3622826c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:35:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797226510; cv=none;
        d=google.com; s=arc-20260327;
        b=e1AyxcIIL7ElTntWEnOBRFQj4f6jp0znIqvHwUOfM8ob4ycCz6vOwkxQc30AfUO2KM
         ebQAILEwpikMZUVhY/2szzn2iabKh33PQKhjqNti/IMzcFxgHVtAiA7Is6Q07I5keEF9
         ZiTwiEfZ8GRGep9JPl3KE3Ib8U7wo05WX47bgSk/gPnY8JDSzeh0qfT+Z6KH0nH9t4RE
         Xoysf2pO8uy48ZUaP1uGvdLURJJ2j1ss677Wm9aQxcito5u87TeJY15Km0Ur2m95qTGD
         coTWb7B1z5KsA36E0mX8TgD5IAS78OCSZRVlQFLeHHekU7yZDiQPyqdiPjlopCgCeeww
         yAfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3UlF2ovwQhYMabDOpGm/vITlvfd5uhR4olGQwSdq+4Y=;
        fh=vc6xuu0ijIdIY5e+H3npaUl7hXZDOSnt9JTPcUAUNZk=;
        b=A5w37v2nSnEqp2scvXpahh8mGx0F8MxQCmqA8wysp+EVt42+dRMMZoFFBbecmk8sdR
         8xyZUXwXR4oa2DOg3rq7PMBPrwjv1OvGBgo1WgIPeEahzKaum3KNvnaxq2zwQZyXscxM
         6mB7N5NhRRWXdq/jaR0rrPxhz5+g240mj6dulHemDPjYwUBgC1Uy8b6hiIbdyROYa7n0
         8Eksnd9swUQbAesHYbRep8RW3ZlXZJw2yT8eGDnt4o2Zt7n5AaLq9aMzkqltaRStQyNt
         GAxzzy3qvP4RgVWQXMk7K8tDGyRw2y6HCFPHQ406JqAlwkQJbiJoAmwbtNfXyLCR1/BG
         qJNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797226510; x=1797831310; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3UlF2ovwQhYMabDOpGm/vITlvfd5uhR4olGQwSdq+4Y=;
        b=EC6ZHIZKoX0eVTfWDYT9RoE3zOPx/SDGWCBc5NjF5MN2AvNmzEDRIsSxLDIW5BpWxn
         u7x1DIWWIadU1cBvfXWdRo+ugpRRHrVuIFh2wd/6rOQ5LgcgZW5PiGpRAAXkhQ9Yl8lP
         /cqppkNFLJm9KhCKJIOs/ZjTgFAIPZvpd/vJ274YMIYzTHah515eRqr/aJPpeofbCPGc
         W35kGvs/wqp5A/jiRG8a1CN/ooPIX0AQB9RcTN7t2j+pYSDFs66hIP5Sc2p4cxajzU57
         9nnp+EQNF5/J0OmViJZFXEjtRy0vSfegMHrKDLu4WewMwwzhbGBM/NgqHHe84wik60m0
         LAKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797226510; x=1797831310;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3UlF2ovwQhYMabDOpGm/vITlvfd5uhR4olGQwSdq+4Y=;
        b=0ilO6Aus4TFmy3kBZjBCa1IakQGqYs+UhoJg3lK2jxF/MOBpZMe2GAPOqWLD/aq+LF
         91AYVTgM1djFWir0zX6ag6BX4Wp2/gh5HHsLJaq8G5XTFn/82vA7YucJSNRaofQz7YwP
         878Ww8F47XlIMtMfbByY19i5/NXzoZ6PPVsYZjoJGFgjasQ2nOVIiQ7gO6bZMNWbfuiv
         tUQbW5nnk6OiN0hpDda/5J4NH0osCfzDKOJDF5oZ+QWyAw2R2lDNS/cvdzFG+H/a49z1
         yUViTVzYTyM2PKTmjYfo3tpDNeejGPEOqb2j/uTLBg5GXM0vKK98DjBgN6ncFeuljbQr
         7JJQ==
X-Forwarded-Encrypted: i=1; AL+hErGgqDUPUFQxDLODue/K6ttDkDYeuKAzQK+f0SryOidOavSSuflMVsA+MlTQPfm32sBRDBjoYwnPs+PodrA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+unbis5doYOcYCBt61a8yAHkuNDE5AwcgLvDLLBXkOPGDgZXmi
	B/2fVylP2+YXUQA/yqf55Egiij054Hkuy5oS7YV7b8HopnbW09tKS3jWWqH8SaOFKFrSrAHySAa
	vZhrXd/lInPRFkeo7o+ACnkoGdr+L+Ho=
X-Gm-Gg: AZFdTZe2ALPzx8Aj4MnO+C0OJG08SYE6s0cc2VSTKfY+efaXlsw2mnKxNUMEWj8DYfY
	wAJgtoCa4D54erYQC+Ckd4GneeiWpqQgUxjqnsdr9RqZH7rn3pa7V5C9yGZQ6T1QPhGDTA3DIy+
	zjceOH9bvuHC2TA3/dL/p8H0JT66j0mcgprboXBPbdCu9hbxc3PMPa2YftQOnKCFzLVRGYJuMQQ
	EOAI1x4xVjBhneKTT1Kb9emWVrL70v2/2dYXwEBcsukEj+mLJpuOQPiVCIcZP78hxrdMMDjVC1Q
	Nb6EYcm1uIlj4FHfYt+NUardsM+C2y2fTkNruQNKsw2BXw1SjfSuIeLHYfaXXFtyPQ49AlLy4Bp
	czSx8vBBQwWQbnmCMnVz+nmgC9PJG6D2/GJgXbHMw0WgLPT+/rfzROhs6tue52vz+j4ZXypyE4b
	M2qJ0RIB6ybi/9D0RSVgJruY3Acqjrf6EI+3G0eLEhcKxQtznRQO0G
X-Received: by 2002:a05:701b:4586:10b0:1b6:137f:e2d3 with SMTP id
 a92af1059eb24-1b6252f7d13mr3769007c88.41.1797226509774; Sun, 13 Dec 2026
 21:35:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-dce11-64bpp-v1-0-ffb9ccb42dd4@etsu.edu>
In-Reply-To: <20261212-dce11-64bpp-v1-0-ffb9ccb42dd4@etsu.edu>
From: Mario Kleiner <mario.kleiner.de@gmail.com>
Date: Mon, 14 Dec 2026 06:34:33 +0100
X-Gm-Features: Aa3M54psXe76F0fh-PUyoLuc9N-iLsvbi__yxjZik1I642F40YgVrvSTIh8hMMY
Message-ID: <CAEsyxyitA5QCMzY1PYF5AzYrdBWPzDQsk=3a8v42e+fGDyy6mQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] drm/amd/display: stop advertising 64 bpp formats on
 DCE 11.0
To: hornejd@etsu.edu
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
	Rodrigo Siqueira <siqueira@igalia.com>, Alex Deucher <alexander.deucher@amd.com>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>, amd-gfx@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hmm. It looks like a weird way for 64 bpp to fail, as if the color
crossbar is somehow misprogrammed? But looking at the code I can't see
anything obviously wrong or different with the hw programming in
general or wrt. color crossbar, compared to older or more recent
working DCE gens, and the current code worked perfectly fine when
testing on DCE 8.3 and DCE 11.2 (Polaris 11), so maybe this is really
just some odd hardware bug specific to DCE 11.0? In the commit logs we
can see that DCE 11.0 had other specific problems wrt. high color
depth modes which needed workarounds, so maybe disabling 64 bpp for
DCE 11.0 only as in this series is the only thing to be done?

Anyhow, series is Acked-by: Mario Kleiner <mario.kleiner.de@gmail.com>


On Sat, Dec 12, 2026 at 5:31=E2=80=AFPM Joshua Horne via B4 Relay
<devnull+hornejd.etsu.edu@kernel.org> wrote:
>
> On Carrizo (DCE 11.0), the 16 bpc unorm formats and fp16 are accepted by
> KMS on the primary planes but scanned out with wrong colors, or as a
> black screen for XRGB16161616F and ARGB16161616F. Userspace that picks
> one of them gets a wrong picture. Changing the plane registers from
> debugfs gave no correct output (details in patch 1), so this series
> stops advertising the 64 bpp formats on DCE 11.0. The 8 and 10 bpc
> formats are unchanged.
>
> Patch 1 turns fp16 off in the DCE 11.0 plane cap. Patch 2 skips the
> 16 bpc unorm formats in amdgpu_dm_plane_get_plane_formats() when the
> DCE version is 11.0, since dc_plane_cap has no field for them. The two
> patches do not depend on each other. If a plane cap field for the
> 16 bpc unorm formats is preferred, I can redo patch 2 that way; it
> would have to be set in every DCE and DCN resource file.
>
> Tested on an A10-8700P (ASUS X555DA) with an eDP panel, on v7.4-rc3 with
> the series applied: the primary planes list no 64 bpp format, AddFB2
> refuses them, XRGB8888 output gives the same CRTC CRCs as before, and
> the amdgpu_dm_plane KUnit tests and the plane init tests in amdgpu_dm
> pass. The run had KASAN, lockdep and kmemleak enabled and showed no
> reports from the code the series changes. All eight 64 bpp formats were
> tested for colors before the series. Only display pipe 0 was driven; the
> other pipes and Stoney are untested.
>
> I used an AI coding assistant (Claude Code) for this series. It wrote
> the code, the commit messages and a draft of this letter, and wrote
> and ran the test scripts on my hardware. I reviewed the series and the
> test results, and I am responsible for it.
>
> ---
> Joshua Horne (2):
>       drm/amd/display: stop advertising fp16 on DCE 11.0
>       drm/amd/display: do not advertise 16 bpc unorm formats on DCE 11.0
>
>  .../drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c    | 12 ++++++++---
>  .../drm/amd/display/amdgpu_dm/amdgpu_dm_plane.h    |  3 ++-
>  .../display/amdgpu_dm/tests/amdgpu_dm_plane_test.c | 24 +++++++++++++++-=
------
>  .../display/dc/resource/dce110/dce110_resource.c   |  2 +-
>  4 files changed, 29 insertions(+), 12 deletions(-)
> ---
> base-commit: 64181d5f84b51a3f80b7667ae468891de18a5eb9
> change-id: 20261206-dce11-64bpp-99a07d43dc87
>
>
