Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796046705;
	b=bG4/eqO0d1EA7gxWnHwCtfA08r4q2qlW9FvXiCqlwzjFqUwKgHAL3vOUkjcplu4cTcnU
	 YB7hSx6UQA2Kn7cbF4b0HVr9loN1L6YsOrSCImz9KgCqqFGL9w9h8yjdDD9cmyIi7I6YH
	 VJwYf4KcCHeGltifb3hgoDP6IP2RAuONtC6zeitXqaFwF4tf+L/HOf7VJdohfKUZpH4L4
	 qVnE+FWhqQQFPYU1+uzo5fuhukTbUlSy3BKHYn3XznR1zXqWgFEi6p0AYdEbVysO8dcTK
	 iqq6HqRpFLVMHPwlsjzNFkJAKzYsN6ZeFIAS+hsDZD/V6WOxfyUAuBhmxCXMJUYmkJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=h364w4mS1bX6R8LSVHw+SL+F5MYJE0jsb2qDP7V2Oks=;
	b=Ke7W6cT+37MepghHmqoUdp/C0AfwzvGgcN836Kl5h+eYPihs5y8WWLVhTTBQss/4F3pA
	 qYkrYoJQpc4dxf5gFi17jE4zWTrKBLggSmWcNcVtB6thCRgE2/ZkCZJ0NQ/szUHfgDE3v
	 v3ZHlwCir/KTpLm7CPG0BwtMgHMb5DE09sZORLC1TqsI8t66N20gHDemxO22YUkXkD8ZI
	 2YrgAeve0TFB8em/NWxYIA2fwOwh9mN5iDMikgQjzsiaFAXi4lg54UjwDXNvo/jVLdM9D
	 HbsOP+Po2mhbBzmkT9kuBZVZju0v8SB2R3Ys+rFIqtQXHkFQyvynUtCjR6NwKQ9vrrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=baH+BUXM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7F1606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B7F1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=baH+BUXM
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8629ef8613aso3985595a34.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:51:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796046704; cv=none;
        d=google.com; s=arc-20260327;
        b=PZnCxlBNxVoapBnGBG59bdR7bRNb8NoHnBDG7KhHapC2Lbggx7rMqrigFVIrU2B4qR
         N1zUD0A6/S7IpaIW9SZlSw8K07/Ul7GHLvkhItBGuQKwB/qgSo+Wi5J3wO+AFIlKCKp9
         MI71k7jRm/9jsav+8Z385pRIKv1jgwDUzLPbHpwLIX7GAY2O4pZh6fIWQkk0vXUX0SFa
         0pRoAKvNLp1Qn8o0YrMh86PQQPnkuzpo4KRZ7BM9z+FftZCQMjXq8kxPOkPe7TWnmLJj
         SZChlXSFkVKLQ9ypwdXCz1JpuPBCy5vhIhEgvVsv+t4K3d0MWNtRxOhq7bux/GFbHNmz
         cGtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=h364w4mS1bX6R8LSVHw+SL+F5MYJE0jsb2qDP7V2Oks=;
        fh=09c0+6l9Ni72enF2r0WPKwCM+gxcTixU+i2z4qop2Os=;
        b=CNWxvAulN8aVjAT/Gnx07wCA7MadtH0wUIWikRxHbq+YrQWLlS8FDSbe1zKkPd0k8I
         j8PJePWv44HtwMehVKOd4qlixQIDtXNGXEaPfhKfmb0YXXGrIaCx/ZMLw3OqLul6L3cz
         BlTa+uuGMAqm63s6flqTAfqNGOuVl0+Yo+/RufnLyGYy+iHu3/R6j6CxoM9w+hfXsbg6
         7mpbc7zQmT0AOHtxAFiDIf1R8w+/mSNl3CLufeSrsFwyU5PxWXhdmrtEzRKszO33vz1N
         3kHeT7Se5KejtCfr5lTBeNqeKRkBodjGLmXwHhBeUWUKz0abOvegBAkspexlpk7KzQPv
         6xYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046704; x=1796651504; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h364w4mS1bX6R8LSVHw+SL+F5MYJE0jsb2qDP7V2Oks=;
        b=baH+BUXMMI868uwWDsvGHfIXclMCEFu5tuySachtlGa5uUoWPwdpGbMrY2m3v2W4ac
         AKRMYlWq9vL17pw/f6kV4JJy6HWdEs9aHIcofCugh5MXIkk6Kc9zwcp9g9yfNOFux7Yf
         ollra72QbiFQR7Ui9FXyZyrTGcltGrTn9zC/fbvJWrNy/Gob1Xfz3uryURXsgLCpcl+B
         oyDjuebpGiZifvJ1QjSNQogMGLfptT6D/7YStb0MoIVE7lWgCbxRLBP3BI1vCQm0iVKm
         CIzxQkep8rIxjXjGhCMYV6o4q3c3vFOjAYq8rJJLtCNnBqRE30jxZL4sPPRz7Qvu98OZ
         c/SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046704; x=1796651504;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=h364w4mS1bX6R8LSVHw+SL+F5MYJE0jsb2qDP7V2Oks=;
        b=tv+varxoanxQ4O10S2Uy0lhOmrNgaEy993b6X7HrjPBP5tBzjgKGGNmjxXpmp45f3h
         q8oo1DtwGolwXKtpAf/wqe669VwyaDL/2QUlRN5ehaNektmMjD8hcd+hNyDb4C0RbsqZ
         hxMuMuIqm9tmIi8kkpdXS9Y9U83MsN9wBVUm3C6PBI3pS8WLISSRp4STCza3iD/P/NnD
         LFFwCQJtq7i33+4M3wGysstZVcQ6wQ1BL6VNJKxfd5dN7EGUwwy69r6idwTJe9vLuGf3
         42FrM4U4eSA1uk9dtKRWo4f/bn3R2iNb0Ga3lEler1atxemhQhEsIyH489ek1cNIOZk7
         69lA==
X-Forwarded-Encrypted: i=1; AL+hErFuuDnZQggoYqzhFvfoIR2ZXudlWwCPIe/TXFI58OcG/4RMYDcoFM/7ag6tMDUJjqvAYZyC9W1AyGZQdvg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NCv56VS3Sh9vhNX4wNTUHkH93aO1JcWz18ArcNJwVouMB4wdE
	GGLK0QIlMQ6yPCNvgFQFRLy0lBbP+1SPjGyMdZb6WQ0UEUDw5vJj4fcbmOb/qSAbqIlbTaeeCUd
	PjSahAhTEOrx63ha32lGz+fKT5xfJu0g=
X-Gm-Gg: AZFdTZe2bF8FKknGSbr0EVq0GdvlXrj1pcy607v8MZ8iH4Hw91qHOPKOHnsm1wMbr8e
	G/TkSLcDWHPTGFV/ds99iMNnY1OJQbeY8BZqN+sJfkPz/DRzEKC+1NhyqTZfeIWq01w2K4W2GuL
	HJuUeQv0AIDBV79N4lRyvdLD2oPOziWZPdIiqUl8wV5srYhPooqTce0IkZhpEdGHRnjnzgF+OHr
	mFdVq0U/H6baNaONEpyqu3PBhS94q/KIdivMcsxZXMo5XFNGVXMtQ2Ksmi0XsBkiZ72RE9hz6q5
	wte1NHgYnZCZILVR+aWXu4NJVA0015MePvA65uj/5Wpgrvn6aqxX3BZGguN/lTsgjmK4zF10mWl
	E3J+dTnsfh2WC6YiUQPr7hIvpg4im5FWHxRrDt+pi/40JuxKarpYorLdnOcHa6+t7QtoyYOBkNn
	TXAZjbEjFLekfYmuPR69qFYW8R13x/KfY=
X-Received: by 2002:a05:6808:30a2:b0:4e9:eb70:b98 with SMTP id
 5614622812f47-57a0ab30018mr36183781b6e.32.1796046704164; Mon, 30 Nov 2026
 05:51:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112154520.151617-1-hjf3108@gmail.com> <55c2f09b-71b7-4aba-8f87-58f98aaf9e13@suse.de>
In-Reply-To: <55c2f09b-71b7-4aba-8f87-58f98aaf9e13@suse.de>
From: Jie Feng <hjf3108@gmail.com>
Date: Mon, 30 Nov 2026 21:51:07 +0800
X-Gm-Features: Aa3M54pQnF0aoj4Y3s1oikieCriFYFU8lVPcG6gqPqYdizIwXtzuxBfgT-3xt_I
Message-ID: <CABOQOSXwV1hnnCBXGhJXYjUx3d=KsxW6Rbfu_tpdUZEfzZS7xg@mail.gmail.com>
Subject: Re: [PATCH v6] drm/tiny: trigger5: Add MCT Trigger 5 USB display driver
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: dri-devel@lists.freedesktop.org, cyrozap@gmail.com, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi,

On Fri, 27 Nov 2026 at 17:49, Thomas Zimmermann <tzimmermann@suse.de> wrote:
>
> Hi,
>
> I think the driver looks much better now. I left a few notes below that
> you might want to address.
>
>
> Am 12.11.26 um 16:45 schrieb Jie Feng:
> > From: Ho Jie Feng <hjf3108@gmail.com>
> >
> > Add a DRM driver for MCT Trigger 5 USB display adapters.
> > This supports USB 3 to HDMI/VGA displays adapters with
> > trigger5 chipsets from j5create, StarTech and various others.
> >
> > The driver implements modesetting and USB framebuffer updates,
> > connector detection, and EDID retrieval.
> >
> > The protocol is based on reverse-engineering work by Forest Crossman
> > (cyrozap) at: https://github.com/cyrozap/mct-usb-display-adapter-re
> > and usb packet captures between the Windows driver and the device.
> >
> > Only the HDMI path has been tested. VGA selection is inferred from the
> > absence of USB audio interfaces.
> >
> > Tested on JUA355. The list of USB device IDs are taken from the
> > Windows driver INF.
> >
> > Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> > ---
...
> > +static void trigger5_plane_atomic_update(struct drm_plane *plane,
> > +                                      struct drm_atomic_commit *atomic_state)
> > +{
> > +     struct drm_plane_state *old_state =
> > +             drm_atomic_get_old_plane_state(atomic_state, plane);
> > +     struct drm_plane_state *state =
> > +             drm_atomic_get_new_plane_state(atomic_state, plane);
> > +     struct drm_shadow_plane_state *shadow_plane_state =
> > +             to_drm_shadow_plane_state(state);
> > +     struct trigger5_device *trigger5 = to_trigger5(plane->dev);
> > +     struct trigger5_transfer *transfer;
> > +     struct trigger5_bulk_header *header;
> > +     struct drm_rect current_rect, src_rect, clip;
> > +     struct iosys_map data_map;
> > +     size_t payload_len;
> > +     int width, height, lines_per_urb;
> > +     int idx, y;
> > +
> > +     if (!drm_atomic_helper_damage_merged(old_state, state, &current_rect))
> > +             return;
>
> Never use _damage_merged in your display update code. (^1) Userspace
> supplies damage rectangles for ares that have changed in the current
> frame. Merging them creates a bounding box around all of them.  IOW you
> add areas that have not changed.  For example, have a blinking cursor
> near the lower left corner and move the mouse around the window's
> menubar, and your driver easily transfers half of the screen or more for
> nothing.
>
> Therefore always iterate over the damage rectangles and handle them one
> by one. Don't be concerned with overlapping damage regions. I did some
> tests with Gnome and could not find any operlaps. It appears that Gnome
> already submits an optimized list damage regions.  Overlapping can also
> be detected algorithmically and filtered out by our damage handlers.
> But a merged bounding box cannot be optimized.
>
> ^1: White lie, as we use _damage_merged for ast's cursor. But this code
> really is different.
After some testing, it does not just accept 3 rects per vblank, that
was me misremembering the tests for full screen updates. It can accept
many small rects per screen update. However, I could not find a way to
make sure a batch of rects is sent atomically, but it is guaranteed
that tearing will not occur within a rect update, so I think it should
keep _damaged_merged in this case?

...
> > +     if (mode->hsync_end <= mode->hsync_start ||
> > +         mode->htotal <= mode->hsync_end)
> > +             return MODE_H_ILLEGAL;
> > +
> > +     if (mode->vsync_end <= mode->vsync_start ||
> > +         mode->vtotal <= mode->vsync_end)
> > +             return MODE_V_ILLEGAL;
>
> You don't nee that basic stuff. See [2]. Just test for hardware specifics.
>
> [2]
> https://elixir.bootlin.com/linux/v7.3.4/source/drivers/gpu/drm/drm_modes.c#L1652
If I understand this correctly, the check here is only for < and not
<=, so I need to keep the = since hardware doesn't support zero sync
or zero back porch? I can switch this to a == in v7.
> > +
> > +     if (trigger5_mode_buf_len(mode) > TRIGGER5_MAX_FRAME_SIZE)
> > +
...
Best regards,
Jie Feng
