Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621293;
	b=XZTRN8g3XXbSQVXqSvI+8AfvECMSYDma1PHak4ODNCK9zoHYunhd+eRuKDeV8TZO8PJs
	 fEi+HXDb9m3SgJ4Tpip4FIxI+RzM8w2m/NerQ0HVriQw5Zm2ircqM2gxk0JVCMp/5JRD/
	 aeq3Rj5hX0WPqMVu26ns78DXhNGQySIVxSHeUn9TwE3RY2ZEeBi8ORKukQpPWvcNdxHVt
	 +4std1fG781DXrvikhahGuyeulOe7WR+H157kOfj1IZr7evfXo55THnwKxuQCLpEtTNvP
	 eA2mruRX3SzdEp1x/GPDBU53YMOUX6RJ059QjtNTzFbCfA9KQ7YQVY8gVjTh6WW1DqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621293;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=N05+tr5Yh8EvQ3Ggqiy3gFR//Bb0oNXJeYkTO6etECU=;
	b=G9zJ1vLNxuWlVxS34dO20p5iZX8fpazt4OYG4ViKmMeAZgHJZG7SZs9+oT7S0bdHxMu3
	 qDvLOpos/iWKhNsXjeFHWeBUxIqJGG77tOheqNKqrYHvpmcRdEdqtVvx3p+XK3KqdHF9c
	 ZiRI+NZUUAwIPSX9Lb0UPEXjr9DJBLMVhbvdW6O9OnrlvSoSC3s1nr88HYX1v8KjYO+Sk
	 fN/7lRTr+QHKl/tp4bqY8MRGL0yiVkNPaF3PA9uYv3I8YBQ3aj3drhfXvMTGEbjiTw64f
	 SBJq4DtcIRtH8SFdvA48P9lBRT713KRTjyLsL16p8qL0GFtuyfz+a6da0t/SL0vihxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ovsvRPyF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15EFE606A684
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15EFE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ovsvRPyF
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-943e8d35f74so246427985a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:14:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621292; cv=none;
        d=google.com; s=arc-20260327;
        b=ocARkPLLM4H15SkusXiXTSLyXGHnv1YCci786747JTq1H5M0ZcwDjiueN7XT99SVZB
         pvV2J9hK7Vo4Qc/Xu0sMGwpd2ycFEPTgLNFUbmllw3eIzly/cjzSAEO9prE/pFlAhkH/
         KtNdgR7aEEX+hqa1l4BmKrqG0fJmrrQMvGbbrY0QUBMnMoBYuAxZA7K4Q6+uaCyfrzQ/
         YgbsMwV2jA93wuIoJEPpmRJFMh/e7FlW7gnP7jGublTLo/1nxy/kJ2GM1Whf+7W492cS
         CANxmqQladSDjiD3KQ2FINQse5bVY7magEYT3iI+u0pe8E0UJlorFn6QwhokJ0lkUaub
         bIpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=N05+tr5Yh8EvQ3Ggqiy3gFR//Bb0oNXJeYkTO6etECU=;
        fh=+9WLam9ye5SE54Rz7YoSlfQYhSaqnrCNk5jBoGsFMZc=;
        b=NzodzN9xdTP7tVpHFH/Wl4dlgMv7Li5BCCkgpol5HLt3WWPVgBWdhGacZXeg8+cEn4
         xkkrdFyb74ewjVH1nEYU2WLAmehcvaEupSzWWudAAt6wdpeEAnCdX8tMIseWE3xAQuk1
         E3feGuSaigWhNA/rCDLCO0fUSCs8wA79mLCI0Lz5sfLV4T+wcTiTq+SEkeFK6Of1sNHX
         2CdNn1uMJEJUxQGFrW450ght95+Vqmd/wQH8wcI5bWRr9gBpeARFqAgd5gtIV12EBK6i
         EEBQF3SjkF3gzvvrl4yzPIK3IprCiq84TK+Qyojzs79RUnfsGWUDiAPn7OBzekXbQeGc
         O2kA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621292; x=1798226092; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N05+tr5Yh8EvQ3Ggqiy3gFR//Bb0oNXJeYkTO6etECU=;
        b=ovsvRPyFQRyVd9vRlq5c6qYwdPA4oLKgT85ptOpwVeQMJm3Mo3V9jEZO6xSMjocJbA
         UtM1QdvxKcYkeMRi2gNn+m92OS/r/KI8pevyQ73ElASSP7VB4LRMMrmJxjyvvAQi9dsa
         XPmmSX0JATYBPhtjHv+TDkcdyz1P1mhkK4UFGMyIDRuRQfs/zGoQUqbXnU2zQjsPeXDh
         z0JwVljAT959Ro6TroWRKyECb5GDF3lkIILwrisX5aUWPXtoNwbH/kcxHRKkZfjHXPPT
         F4PJou9gPvvoC/tQ1voNdlDsXbgdceIhrLeyNuQ9K2k2BC+sUxaMP47BpIZ1DTHZTjFF
         q9Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621292; x=1798226092;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=N05+tr5Yh8EvQ3Ggqiy3gFR//Bb0oNXJeYkTO6etECU=;
        b=NzDZXMVNBqz9efeRPDSk/EJqGX0s39z5lQNX+GSxgmQ5TJtwlfLLv7+wsZJ+K3sfyo
         iQJKDPQWwnyCSzHqbVijl9OFYbKauA4Gao9zdVacLcSMYkqYndWbTLE8y0Fvuv/+LF4Y
         Xj7xuA/f8QAuWpGmHtQoTtsP35676J0IBmMY05DGdiLpUkin8eTrcKzDsQ0z4X2nq2jg
         imtOr1haJWVLL+QohzCgra+SKZblBNZjg/MgxyPJTUR8QgGVs0plXAneDzQ47Hw87Zv4
         RgpyKdormRcZcF+zR/qTHg1/H/jCCQneUBMNP/1EYZSumUla8p8r8HBgGjWeI1KhuohW
         KdDA==
X-Forwarded-Encrypted: i=1; AL+hErG91SvR1jNTeRAk/6Y/wBIpwxH82Rg1OR/kBVzljP4wta4mmaVCyRAtaAVq6jQkMexgK/0Wryzx37qunRc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdIPNg6qCsZgQ1bWOGEqWBbjP8KvTkHhPUvAfonUBukDxebBmT
	cyFseXf0X4Lqwwx9Md6iOtDehYM2F+BFFPwkgMOQfJSM9enK47uv3tWI79VZtpehzs7K9HUe4Pz
	daRrR4icnA4b8ZT0Y7Hx7VhyIE/V+cM0Jxmi2mvPi
X-Gm-Gg: AZFdTZdvE+J7nt5LtGaFO+0AaxT321+nhOzLcgsqo8Q4PHMNfImsXyacJYRNsnpGBle
	p/YSTVV36mIuXzmFS+FfPC7bSfFPlDrwiBfxADp4pjZHKDSI/iE+pOLfuJ3Tr9dQ5W/LjdbELSk
	X62HV0LrG0nZ7w1U1nEwvvRdzHsqeNliIZDOtQ9ctGH6i3LhsLSXpQk+4gsRaSL8fWTCAxYqEat
	B/TQUkfsrD/bcQNMI7J2Zi1HPFIUHEUuC26aCOAs5gI/p2bKs1Qc5wibYtxZTt+cw4hIsA3nj4s
	SEuq/YE3blct733S/6mQmD+oV+JGL8qWSKtnb+Lu8olAtfCYHghE9kcJ8iVjrDYtt9x6yTrqfhT
	e7G/6dwcEFUWgSrf7X2H+i7c/htG8W8aGGCmRbz5LE/xFEOVNuDh2VeDfTIUGJ7U+ha7Npl6TMJ
	36pTxE2whFbQ==
X-Received: by 2002:a05:620a:6301:10b0:949:6e15:e1d4 with SMTP id
 af79cd13be357-9504e683075mr421606485a.56.1797621291264; Fri, 18 Dec 2026
 11:14:51 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:14:50 -0800
In-Reply-To: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:14:50 -0800
X-Gm-Features: Aa3M54o8SBrE-1XLsoGxclATQJzinmpUUVjwluv6jgTK5uBgH3Qm_U6T_lXMi0I
Message-ID: <CAC0gqY5bBbv3drBRraNSBwOpbm7QT2XR-mOz_O8hOaeFqu7JnQ@mail.gmail.com>
Subject: Re: [PATCH v8 00/42] VKMS: Fix ConfigFS and introduce multiple
 configFS attributes
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Melissa Wen <melissa.srw@gmail.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
	Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
	Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>, 
	=?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, Kory Maincent <kory.maincent@bootlin.com>, 
	sebastian.wick@redhat.com, victoria@system76.com, 
	thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
	Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev, 
	=?UTF-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito@redhat.com>
Content-Type: text/plain; charset="UTF-8"

Hi Louis,

On Fri, Dec 18, 2026 at 19:27:49 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> This iteration adds a series of configfs fixes. Two or three weeks of
> locking, RCU, mutex and refcounting work later, I am no longer sure the
> current approach is the simplest one and I am questioning my sanity.
>
> Can someone take a look and tell me if there could be an easier solution?

We rely heavily on VKMS ConfigFS for Android Cuttlefish display testing, so
we went through all 42 patches in detail. To answer your cover-letter
question directly: yes, I think there is a much simpler model that avoids
the RCU/kref/dev_lock tangle altogether.

Right now, the complexity comes from sharing a single mutable vkms_config
across two different lifetimes (ConfigFS until rmdir, vs. drm_device until
the last userspace fd closes) and storing per-device pointers (->plane,
->crtc, ->encoder, ->connector, config->dev) back inside vkms_config.
Because DRM callbacks read the live config, config->lock ended up inside
mode_config.mutex, which forced dev_lock, RCU for debugfs, three separate
krefs, unlinked, and rcu_barrier().

If we instead snapshot on enable and push runtime updates one way:

1. Under one ConfigFS mutex, vkms_create() copies what the running device
   needs (status, type, a drm_edid_alloc() copy, etc.) into drmm-managed
   DRM objects (vkms_connector, etc.). After creation, nothing on the DRM
   side points back into vkms_config, and temporary ->plane/->crtc/
   ->encoder pointers stay local to vkms_output_init().
2. Runtime-mutable attributes (status, edid, edid_enabled) update
   vkms_config under the ConfigFS mutex, then (if enabled) take
   dev->mode_config.mutex to copy the new value into vkms_connector, drop
   the locks, and trigger drm_kms_helper_hotplug_event(). detect() and
   get_modes() already run under mode_config.mutex, so they need no extra
   locking.
3. Dynamic connectors use DRM's own drm_connector_get()/put() for lifetime
   (no vkms_config_connector kref).
4. Teardown calls drm_dev_unplug() under the ConfigFS mutex and clears
   config->dev = NULL. Debugfs dumps the device-owned snapshot, never the
   live ConfigFS struct.

That leaves a single lock edge (configfs_mutex -> mode_config.mutex) that
is never reversed, and drops dev_lock, RCU lists, all three krefs,
unlinked, the encoder snapshot, and rcu_barrier().

For splitting the next revision, a 4-part split would make review much
faster:
  1. Core DRM helpers (patches 04-11, with the drm_client rotation fix
     and zpos comparator overflow fix).
  2. Snapshot-based ConfigFS locking and teardown (replacing 01-03,
     12-13).
  3. Static plane and connector ConfigFS attributes (patches 15-36).
  4. Dynamic connectors and MST PATH (patches 37, 39-42; see the race
     note on patch 38 about dropping live encoder attach/detach).

Note that v8 changes a couple of ConfigFS behaviors we will also need to
adapt userspace for (incremental "+XXXX"/"-*" writes to supported_formats
and requiring edid_enabled=1 before edid takes effect).

I gave Reviewed-by on the 6 patches that look ready now (05, 06, 07, 08,
11, 31) and left concrete comments on each remaining patch. One disclosure:
this review was done by static code inspection and checkpatch.pl without a
live kernel build or KUnit boot yet. Happy to test the split series on
Cuttlefish once the snapshot and colorspace/EDID fixes are in.

Thanks,
Mark
