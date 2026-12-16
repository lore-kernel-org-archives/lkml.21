Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797435992;
	b=l0zx7hFOuYO9BNGDvzIyyzY3TRxMww28UUYZHg1WwM6iFvjKmIQB2gc6tr70YbQ2fZIN
	 Otd5F9mo00SE/9ZoApCK+k472g8r8xx9De9Os6KpMxNl6b82Y1s2Av67oZhHqZNy+XPME
	 dn9inCXDpjyiZPQBUduzsQ0irY00E0tr+TbEmOxK4py4O3dBknsbejVdFTNJH2R2OnJd9
	 Y7pI8c+Tolj0OgNDThON47HxGhIchZ/52NKsVfKElspmIQsNC/HdYeb8BCZ6nCec0F76Y
	 75rBBtcL1t7wIQS2wk+8e/bSYIa0Tcj0gAq1elSuqh2JxAZHN0LQeYijGZJpsvObMUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=liM+R3MyO8hDhpz0B3+XCYuBrUTT1A4yjSkODbOiEuI=;
	b=wDnQfbYbzaRduE5SEiHNuItsQ9ePCSuRFElb8JKJqXWUrgGPbv4hMcvmeO5LYve2oyPo
	 OrCqdqvZcsSdNk6MJn/vbObooAEpKuq0eXF/6VLboaYdW5S+bhGD2uP3Xcv1inkPHTCvu
	 gMg3x2zHhDeY09Spu+xOzEzFotztUbafBE/cKPV9BcGltuSNMw3MmGRDmzv8QhrdPjDvh
	 Rxmi0mJGZwO9K/8ZkN47zzuVFYdyEXBWpfqiM957lvH+9SXsclZ5ua4AR+mTdIwWYVP9y
	 O6nNCi4nawEe+VCHb2EjllrvTugIklC04IjmHDl5GXcuqn+wi/NdtbD3yMsgckNDTXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nadox.se;
	spf=pass smtp.mailfrom=nadox.se;
	dkim=pass header.d=nadox.se header.i=@nadox.se header.a=rsa-sha256 header.s=google header.b=V9ItNKW6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71697606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71697606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nadox.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nadox.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nadox.se header.i=@nadox.se header.a=rsa-sha256 header.s=google header.b=V9ItNKW6
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so2821490a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:46:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797435991; cv=none;
        d=google.com; s=arc-20260327;
        b=ST4M+iCkwDLo6wFrvd8EdfvuIOI5NqwItB7+oomPPWokTzr2v0TE6ODS3DwsvQA4oz
         iqj/cdc0CX0zLf+7Be7obKvZuQ6rWGHbKxY/nFoSpVi63iFWp7mbvabxCfvQUHHzHpdc
         6YLYz4JXA1K4J8xKb5Zq7SZUjxidFvZcfxn18rFGIdD6IjE4FUSmR7HWL+ZX8HD99Mgh
         l6aRZ7gV9aUuZITjYqJmuU5VW/2oM+mvqRlLqWkn6U/sho68TMe7N8pHhzgoda7bK0nS
         oY1JbdFLsTzJuKGAJE1sjRKW/QGnGxJD9KPO1PHSZsEEoMrXtC6Puf+oyaEY6M3wB+RA
         Y8hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=liM+R3MyO8hDhpz0B3+XCYuBrUTT1A4yjSkODbOiEuI=;
        fh=v9BJNnTt7L0Ra6BsT0HJKeR/km5a4FBZ0fXya8dewNw=;
        b=qi+PU+QFp7nWLGY4Zcs7Hr1avcLZ2JfQJE5ySxQu8z/txDI1ICacy0Q4Q7m049QBit
         euVS9vznCpvBr7+XXTgA/NGW4xGTxfQQUQPXlPYN4jUSjrDtl8tI7IZIHwlyIMnCcTj4
         azItt09Mm2GSXUVpnSkf40XxsVK3HJkXSjS8fD3Rxh9A3PBFJBM2iiMKEUc+ytvBA70d
         n958u1pJ3m+DDc6eRC5MOJTUG+Opp78Spaj8DarvcBN0aWAVxGqPladq+b5Vo9/ZYq0B
         fh20fKiMjT9ifoc3E/wwBL0PMx9RJWP/OF3NiCYRSGdzlx6CwlM670gLj08PY5sclFgj
         X7mQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nadox.se; s=google; t=1797435991; x=1798040791; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=liM+R3MyO8hDhpz0B3+XCYuBrUTT1A4yjSkODbOiEuI=;
        b=V9ItNKW6DNY6iGMDU84nGumdo9hyoWvwfuDaTiehsWajx1dx1U+Fz3dm1w7I8qlyfN
         XzwsaHbEs8McYyg1hzakLzS1lnWojPxLioSD5E50KwfH6bHEE8oqZYB/ZAWf0r/FvQhT
         cTK4CcUE6ekHbUOGOP13YprkU0NrfwjK6zkIsKmYTNb6L9x0rBPLjYaRj1RmP6aBDPN5
         tmdSNu2LJa55ZLMsDEW0r35osxkhniNjaGTaDocNPxDfemPR26UezFCOAV0hL5krXMpX
         bGIJG1BfTIFRc0WFsW3guYsflkkZ/niLF54dAmCIuxKOYwggZOjx6/ce45NO8upkBcsX
         3prA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435991; x=1798040791;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=liM+R3MyO8hDhpz0B3+XCYuBrUTT1A4yjSkODbOiEuI=;
        b=ki/4LW/qPcwlvagEIzE6QYgRi4hISsK+hWxpqVToI+KicWOeJiPBCm13daQfCOQnmN
         jzWVICweVBSiB0ai+lBdyINlUjDnObNSU3P46uw2WRjeDzyklWKungJFmQoVPnrn3A75
         pgs0Eemvb+YECzSgBwSUKiJwz0WbhlapVUGQYcG5K0sCJfkMJ/m8RJHAvHX40NPe0mD7
         RGsY7lXkROyqLWYNVbEUrr81kstOSgLvAKBGCvVYL7OXRpMJiB1XzzS3SprA4FTIB3gw
         nNXhstSnJf0w1kAnDe4YCPRKL8+gDr4f9DpYh6+pZfDshklJk9nU7Oifxi3fUDrBe6SU
         cMrA==
X-Forwarded-Encrypted: i=1; AL+hErFnGsnCAAxILw1W/Umjze/Wnyx5dSVa8iTrOpwnFecWCrG19Z/d6q4iNuSJL2klGpvFjxb/gYacU3iyxU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHllFRoDzsmAZSh8QvP5A6110c6q15tUcAQjBniDeymPkoOwCTw
	Qi1OA5Czwt0Oa7V/xYrFa1U1nPedqT5xtB7PylhJzCWllLhbYg0zJOcjwP8ExvIGk1spwHjHQzA
	oFOTsgrDeK0txqAvUdGQlc4lnuUTC7IzmyWMCru8h
X-Gm-Gg: AZFdTZfWV+dps/9U98xKKqPPmAGZNf11e+harbH8Uzk6Xr37Rk/m/zvB9WJ6Kq7l1Wh
	MUPcDZ5p1LLj7cYQs9nNlUpyMtSMrDTJFNVWyJcteH/xHJwZgoY2YbHhhGklDn52hnQ6c59gd1a
	dVrM2yf8G3ve9jaBy+aBpCoa1Uyz8K68tRj/7189cVrDDSoSvunhDygo1CKcbUfOjUZC5RxzFrp
	OHdYOj2PBsrkF/GNFXkjSYX/ubRU0T8dcV9/DG/tB3prtvUctGt05EOI3qsIzlNW4lsQkXLZMOc
	CdsyQ9fcLJX07w7toEBAWKsnEHA9bnvvpBmShmzf+ZFQ/xorRANju5uYE/x3mPvPSom2EPGRkgU
	2HOw53Pq2HouKA00x0TlJRtqToCnP28gKqXm3ezPezTNt13PUU2k6/Ga43dBWpuwb64pVefW4cp
	Bx7lxn/J+cYy5RbpLUWVGAnfOz96Sowg9I0oRotoXjJQrt7jGTIV6lK0eVFUwqy9ua4+tcfVpNi
	U+1
X-Received: by 2002:a05:6402:c4c7:10b0:6bb:1354:220f with SMTP id
 4fb4d7f45d1cf-6c934777422mr1786083a12.36.1797435990552; Wed, 16 Dec 2026
 07:46:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-drm-max-bpc-v1-1-e2c4d070045e@nadox.se>
 <ayFwANyYfKsZjL6X@houat> <ayHVL1xZ4MGd1wvF@intel.com> <ayKTmVsDMMVlN7VK@houat>
In-Reply-To: <ayKTmVsDMMVlN7VK@houat>
From: =?UTF-8?Q?Andr=C3=A9_Jerleke_=2D_NaDox?= <andre@nadox.se>
Date: Wed, 16 Dec 2026 16:46:17 +0100
X-Gm-Features: Aa3M54risl1tJwG-66ZzUiNW-_hBNhTCb5n6gzIK0ljtqvn0WXZkDYnmGIJchsU
Message-ID: <CAMN5SjazqzCqioA7FN4boaGH8mzu0qz8EFkm8wMFZkohandweg@mail.gmail.com>
Subject: Re: [PATCH] drm/atomic-helper: Don't force a modeset if "max bpc" changes
To: mripard@kernel.org, ville.syrjala@linux.intel.com
Cc: michel.daenzer@mailbox.org, nicolas.frattaroli@collabora.com, 
	harry.wentland@amd.com, maarten.lankhorst@linux.intel.com, 
	tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch, 
	dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 02:37:38PM +0100, Maxime Ripard wrote:
> I'm not really sure we need to push it to the drivers either. We have
> plenty of drivers and the majority will screw it up given the chance. I
> don't dispute removing it from _check_modeset() though if you feel it's
> necessary, but we'll need another helper that most drivers will use
> without thinking about it.

I think most drivers already have that helper: it is
drm_atomic_helper_connector_hdmi_check(). It sets mode_changed when the
output bpc changes, so it only asks for a modeset when the new max bpc
really changes something.

I went through all the connectors that have the property today:

- drmm_connector_hdmi_init() users (vc4, sun4i, and every bridge driver
through drm_bridge_connector): they all call
drm_atomic_helper_connector_hdmi_check()
- meson: the range is 8 to 8, so the value can't change
- i915, amdgpu and dw-hdmi: these attach the property themselves and
need their own check

So only those three need a driver change. In v2 each of them gets a few
lines in its connector .atomic_check(), and the helper change comes last
so nothing breaks in between. For amdgpu, v2 also covers MST
connectors, in dm_dp_mst_atomic_check(). I also document in the
"max bpc" property docs that a driver which attaches the property by
hand has to check it.

v2 adds KUnit tests for the HDMI helper and for amdgpu. They fail
without the change and pass with it.

I tested v2 with i915 on my ThinkPad X1 Carbon Gen 6 (Kaby Lake), with
KWin and drm.debug on:

- eDP, 8 bpc panel: max bpc 10 to 8 is now a fastset and the panel
stays on. 8 to 6 and 6 to 8 are still full modesets, as they should
be, since pipe_bpp changes. The panel no longer goes dark when KWin
starts.
- HDMI monitor: max bpc 10 to 8 and back are fastsets, no modeset.
- Two DP MST monitors on a Thunderbolt 3 dock: max bpc 8 to 6 on one
of them is a full modeset on its pipe and only a fastset on the
other MST pipe, so the other monitor stays on. No warnings in dmesg.

If you'd prefer a small shared helper for drivers that attach the
property by hand, for example drm_atomic_helper_connector_max_bpc_check(),
I can add it and use it in those three drivers. Should I post v2 as it
is, or with the shared helper?

Ville, I left connectors_changed alone in v2. Renaming it to
routing_changed touches 23 files, in the core and in eight drivers, so
I think it should be a separate series, not part of this one.


Andr=C3=A9
