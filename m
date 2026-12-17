Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797521307;
	b=Dw+rqmiiwzDs3A+7d8VrQtYzMn7siggkUbvDv1U6uGyV4/vFOo+Q28pGmrE2DKthMjVB
	 MHwHewylWfXSUTqV52La3OhCanVIxC1kJhlwp4IMAnMu1RaNnaBrp9t07Iq9Ly8GFXg/E
	 HUEwfYpGRXzh8Xdb28YcrMQuO5uJpNwiTxm8PMq1C7nlBwAlC2pmK1q/cYXpekSAIiwxw
	 P/+bor8qI75nNrMVhJ1jDGwJOjgVeqU55OocYhyQAO0/KEnR1FbP8OMKhZ1BAFQC1woDI
	 f/ugDsiJ2SAoxWnD47LDT78WWlCgj4xlwFcPR97kvWsInQAIKz2ETyV5eQkHjl8vnmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YOSzG3mFP7NfsCykfOFgg5khPheVuhuD1HlQ0SxmG3I=;
	b=tLPfFK/hae7rWrQy6D1HyvEmadNJyawJCkOr8Nfq/MGMYg8CXpPnswK9jWRSE8SaYvf3
	 BuhXJTc6Rx4ccqhKt9V3Esh8eOMDONpmegmdLX4fCOWD4vdobb4PExW9rtsS+B0X2I+vm
	 y6/KJybWA76pz10VsctojRZx/T6CRbvKp358Qqq95bYb6Set/PBRU8qMx3AK63UdOlTIN
	 6ZLvrz/nHe3L8erEb4Cul08bRgqLSqPOrn+FWdwVmKUzwJOrNE1CXRcaXCTueSCWnVxN+
	 m6zTK0Cu9UzQPN+JbkWjVuX6f27MFMlVLtb/7z2mkHAeEqIM2YuBsmqd1Xf/LZ5cjpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=evw1bKDC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54587606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54587606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=evw1bKDC
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so617848b3a.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:28:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797521307; cv=none;
        d=google.com; s=arc-20260327;
        b=WmRgZ69v4y0xauV+kIM3jZTr6mn2StwwKfmZtwJeznvv79bn+EklRdW0w++DZBkE8X
         Dyjt0rv6FHKb+84Iho65Z7AGMUYYdkAVEqHGi7Hrca/nUPyNr4aMT1/rT1XF6dwgMTJq
         vi9wrfnjGVXlLC2CbeE4NbSzjEgC9rVxyLQhE1uq/xkRGsQkg2h4rCin8H6Q20Zq+6sF
         uaQ1nNERa58wJfh68NmUiCb9z3zV8nz98t1ETn/3Ax/NeiLnV4ud3oHJCdlR2x1TlfFi
         +eym9PyHEmWThsJ3Xlh6pjEvtaHSbV4jF6VLHC/Iripe4/7hURqas7kJSUYroi2OrfyH
         jIrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=YOSzG3mFP7NfsCykfOFgg5khPheVuhuD1HlQ0SxmG3I=;
        fh=ripoqEqtkGGzv5ilafDVOsOKSTfoWfclFF0OBqzeeP0=;
        b=U65lG5kQlVYUIA+NAiC6SHngJT2LOQyQHLef0dEP4QafQkkUskDLEI8COdhQ0DYvbJ
         5Vc+EPy3fstCgtb1vs8+EEZiwnhGQ1OuEiXIF3rMCZusgT1kugr3CIlWwTj2NT0mcmBv
         cPzvuM8I+GIrJu7jiP4UKkIw2lJDahqrmP8LZfmPyn6+hPZWnRMedzrRtw5s5yAHmV57
         4XQr85hdRK6JthTjx6M/rreXSIJxkb3CojeYwXD+uveTVPYrLiS0/rrBAJzqlq4NplQy
         MwHHuu81yK8YFcsHkOplPDZq7WC7G/vKERdHdG/RMR6it3YzPW3iUtqMyf6a+Hu0QVM0
         A6gQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797521307; x=1798126107; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YOSzG3mFP7NfsCykfOFgg5khPheVuhuD1HlQ0SxmG3I=;
        b=evw1bKDCiLpqWqxM4Ujf1Rsj0MgGRqM3pfb6Dgh71T3t9O5AT/Enp2Xvwu9kYpUMJS
         Rfz3X2UrKVt1ZDzPoXAqTm91XlYrIwdSbXcYVOZM9Mi/T+jSNjqAVeUvHMwTVA6sdW+6
         b3GmOyaO5bV4yqjWPi7h6/uQFj20N3jQX9gF0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521307; x=1798126107;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YOSzG3mFP7NfsCykfOFgg5khPheVuhuD1HlQ0SxmG3I=;
        b=x7bVXG0WhSBmdZr31ItJhnkQglPeCMFxN1bCfh+fgOwO+6+7VYE3uP7U8s0WSSauj+
         ob345DOlkYvjczShf6ZN4xW2i/PbkVY3EJOO72x3HVp5YAFKM5MHfPOarKvQ7re4roNa
         NZ21z/PkfBR2VWrx1tV6gVrMm3SvKY7M3UIs3coQeMWhPxc7/+l3IzOmqARcxPZwkmIi
         ixFwLe4wzAL7odtijPzKLSiIUPoDyoqSC3X9lOgg1q0KfYe+bjrSewPXF5A3+Vs1lmpR
         d7IZuwEQ+nSyRsKU/oHjonOazK+QFEIaO5nuHaXv2s6glka67ia1vC6rkPUPI0qyOBBs
         xOvQ==
X-Forwarded-Encrypted: i=1; AL+hErG84pCl8/tcxXeI4qVqS0DoyMVl+mvckXeECM2+eHndv62dmbqtpwbcKqMGPYD7P7fkTv4ah6nL+838M9Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsCZMyliKaLUn+ljofYaMPyiGRye5BPMPGgTwbqxj1+WatrdLv
	LTVN3h/+JOB9oYRKTYOfKk8iXYayvA0X2MAUEd7S0x/MO0kzVWYPfxKRuaZMEb3jllVUIukFwRz
	wG1VhVDfoHpHju++TgEqK+3T2krQPoydLqqrV6Rxf
X-Gm-Gg: AZFdTZeNHtLYBquFxuRjwsnGe84jZ4+/UTCSnm/7HZYnYR08pHtjc7ElJiYJvpJViuA
	2Kw1FU/FBsHmKgVpi6pJLtuAy+iY0Jm2YgQMazBxVu+0vS4MWi5YKRZ1ErwFiuPvx4qgGUK0mWC
	+gbLSRntrh/uGYXPZ0lcKq96sGjPHgF8ZEVLlvzvk0n+FF+H3sctAbI4DYK1vWlSMucNCdLR7r4
	2Q2GKdN+ynQ+1FINB6nFKRKpgeslYiUWSCQfKV5XskOlPqaL16MeB5FL8yQMB6mFZEECY+JkTE0
	Zx46ivaNLsK9NTCTUzBssrch8reFALJNT82Ge3GA7EXp30vJ1DTpGjJQf3Fbi/e72YqW9w+C3Lm
	W5PiKZVj6NrB4zldUaIHhWWbNcigsuXXCpnQUo9kqZeOJviqNaiPJ1nl41PA5O/WSxxjJF/6rCK
	sx6WHWpRjMZYB5HRLm
X-Received: by 2002:a17:90b:224d:b0:3b9:5ce0:fe90 with SMTP id
 98e67ed59e1d1-3b97013de98mr1980771a91.64.1797521306623; Thu, 17 Dec 2026
 07:28:26 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:28:21 -0800
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 07:06:29 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261204153756.1926794-4-dianders@chromium.org>
References: <20261204153756.1926794-1-dianders@chromium.org> <20261204153756.1926794-4-dianders@chromium.org>
From: Simon Glass <sjg@chromium.org>
Date: Thu, 17 Dec 2026 07:28:21 -0800
X-Gm-Features: Aa3M54rLHxx51ecouPkq5hT8BNdNyogw0LIYOiHOm9PW0IAHRziFER0bkpOR7tc
Message-ID: <CAFLszTjEd4HMj61TXK8pr+pVb-KWDO=1w-6b2hZO_nQjCknQDg@mail.gmail.com>
Subject: Re: [PATCH v5 3/8] libfdt: overlay: Update base /__local_fixups__ on apply
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, 
	David Gibson <david@gibson.dropbear.id.au>, Simon Glass <sjg@chromium.org>, 
	Conor Dooley <conor+dt@kernel.org>, Devicetree@vger.kernel.org, 
	Konrad Dybcio <konradybcio@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Brian Norris <briannorris@chromium.org>, David Laight <david.laight.linux@gmail.com>, 
	Julius Werner <jwerner@chromium.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-12-04T15:36:37, Douglas Anderson <dianders@chromium.org> wrote:
> libfdt: overlay: Update base /__local_fixups__ on apply
>
> When a base device tree is compiled with `dtc -L` (`--local-fixups`), it
> contains a root `/__local_fixups__` node recording the byte offsets of
> all phandle references in its properties (for example, so an OS kernel
> can identify phandle cells at runtime, so a composite `.dtb` built by
> `fdtoverlay` such as Linux's `foo-dtbs := base.dtb bar.dtbo` retains
> complete phandle metadata for tools like `fdtfactor`, or so a merged
> tree matches what `dtc -L` produces).
>
> `fdt_overlay_apply()` updates the base tree's `/__symbols__` via
> `overlay_symbol_update()`, but leaves the base tree's
> `/__local_fixups__` untouched. As a result, applying an overlay to a
> base tree with `/__local_fixups__` leaves `/__local_fixups__` missing
> the phandle references introduced by the overlay (both from the
> overlay's `/__local_fixups__` and from its resolved `/__fixups__`), and
> leaves stale offsets if the overlay overwrites a base property that
> previously had phandle references.
>
> Add `overlay_local_fixups_update()`, controlled by a 3-state
> compile-time `FDT_OVERLAY_LOCAL_FIXUPS` setting in
> `libfdt/libfdt_internal.h`:
>
> - `0` (`FDT_OVERLAY_LOCAL_FIXUPS_IGNORE`): Leave `/__local_fixups__`
>   untouched. This is the `#ifndef` fallback in `libfdt_internal.h` so
>   that size-sensitive embedded environments (such as U-Boot SPL) that
>   vendor `libfdt` directly get negligible code-size impact and no
>   behavior change unless they opt in.
> - `1` (`FDT_OVERLAY_LOCAL_FIXUPS_STRIP`): Delete `/__local_fixups__`
>   from the base tree if present (~50 bytes of code), avoiding leaving a
>   stale/incomplete `/__local_fixups__` node in the merged tree.
> - `2` (`FDT_OVERLAY_LOCAL_FIXUPS_UPDATE`): Fully update the base tree's
>   `/__local_fixups__` node when present (clearing entries for
>   overwritten properties, merging offsets from the overlay's
>   `/__local_fixups__` and `/__fixups__` in sorted ascending order, and
>   pruning any subnodes that become empty). This is enabled by default in
>   `dtc`'s Meson (`-Doverlay-local-fixups=2`) and Make
>   (`OVERLAY_LOCAL_FIXUPS=2`) builds for desktop tools and tests.
>
> Assisted-by: Gemini:gemini-pro-prerelease
> Signed-off-by: Douglas Anderson <dianders@chromium.org>
>
>  Makefile                 |   6 +-
>  libfdt/fdt_overlay.c     | 525 ++++++++++++++++++++++++++++++++++++++++++++++-
>  libfdt/fdt_rw.c          |  38 +++-
>  libfdt/libfdt.h          |   7 +
>  libfdt/libfdt_internal.h |  29 +++
>  meson.build              |   5 +
>  meson_options.txt        |   2 +
>  tests/Makefile.tests     |   6 +-
>  tests/meson.build        |   1 +
>  tests/overlay.c          | 154 ++++++++++++++
>  tests/run_tests.sh       |  32 +++
>  11 files changed, 787 insertions(+), 18 deletions(-)

Reviewed-by: Simon Glass <sjg@chromium.org>
