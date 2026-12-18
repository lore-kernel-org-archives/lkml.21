Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621518;
	b=4A6RWsomapWhY9rSfPfJbaOL/iJ7ReFLVU9XoAEUiQtXtx1jw1/taapRJhecTm/u8S+k
	 LNR0oC4at88iYqqrZ/7h7ZnQR7Z9OX+6h6szOoHqdORrY3PaSILmQdi7cY/JY6ZvSUwaJ
	 yRM9ewi6nfulJ+VyWd1UVvzMVbWb+BOL5yFQirqVJab7bnAV6Qc2nG052eArMdeHAOaUo
	 7F4PwWuAcjoJZBemZU6WIsC/XiEWaNJcosh3Ierdg8h0PLcFCWqDZKjr6Su1ceThTTb4M
	 L9uFqowdsOahds4fE/Uy3Zu1oVR7OGosu77MIYRcwW2/epEzD+/9Uj95/8owlJlTjvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zXo78Y6tfQeWuD9T6QzYH8WXT48uKX5MwpTPEs95TY0=;
	b=dh+5ObhfFSPMw56J3vS2215oFChCgTesP8QTctNzsxHWnYkKbjua88b+z2Y9Q7yxapc7
	 jAHmj5D6J4qLYfIkuwsPc9+gE2XLoo+O+P6ce356XZF3+KrUePX+dcUel0a/kDJ7wVfcb
	 SqQ4vXuKP5bnBGvaNArvdaJnmlXrsK4TQ+1lDtdwHa4MPb3bT8ZFk6dQIOEBLgC7i5LU7
	 wG34UcmrImTgiFpGa5XGCdow7mUOOkZdRV1cvJpm1vZBnJizh+FhiFOCMi+UqKnjeFcD2
	 6IpGTs3ULS9K7ZrYGxHKQQE6DPg91V3BkaDCtUkzqBDI1fvR9jIKksHGM9FDmVLHLMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVW4b5Of;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB6A606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FB6A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVW4b5Of
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94a08e4f95eso225406585a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:18:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621517; cv=none;
        d=google.com; s=arc-20260327;
        b=AYkMPmil7Ckmeels3De5NFa0+CdZ8GaErk5dnIOTS0n6mxNUaxs6EhwvNmiCg58pEa
         NpznC3Xfccp4g9SwZMLVQs4QhnJpgZv5rNmJhsC8MezUWNW19Urt/N0QoL4wHaf3cvEk
         gD7BRG0HzTj837dySofaBRRKWPMNQtljyqJ1WMD4wzEsWAR2ypmqgxluvvFBODgzfAQz
         1fhhy84831S/bhDia2e5/ag+usWIQ2EjpS1rYUHVcx6wKLZpUDsR16gny6O+9DKBasZL
         XOJtkwsRiaFugh280yb9D0rdDmL/TtiAS7B1EkhLb9gaqiG9eny8Odf8wyfR64tjdYos
         2djg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=zXo78Y6tfQeWuD9T6QzYH8WXT48uKX5MwpTPEs95TY0=;
        fh=OlI9pl4Bnqb/5vynWbIi+LZ8dylOMLXwwJDJgeTx5Z0=;
        b=XEt1zKNU4WyxeSeL30yeHBgtw/b39WO4mW6COBMkOWO3sOjVWUJOLj3w7dpA2nNHOc
         yJz8+wZpefvnop+E2NVHwDlehnNYMjc/gHHoST1hyPmHP+QTgAaX5hH7KXmsyhg+gsMT
         xUDV9ZEjt0n6JJXfZO6SJKvg6v3zVa6A810mLMaaTlUDCCAXcWZAVPnog0hLzhWSxYRC
         9n+/KmL3I9n8j1dw16mZ7iy3J2ozIz/AmslLI7334tCrieY8JZMeg2VR3ULuqJm2ouVw
         p1t+5dyzKxpmzyRvfC/25RN3WkJrFjMJFfk0mxslDJIzMtFFqDalkhskr7j5KwXcqiW7
         1Ndg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621517; x=1798226317; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zXo78Y6tfQeWuD9T6QzYH8WXT48uKX5MwpTPEs95TY0=;
        b=nVW4b5OfVJtxhnODqueUWopZyRDGohVNt1io2W0RhcyBA8UObV2rcg2VqmbEEgz60o
         Lm8l5Vj9mWPFWsmk2LDbbwGcE1m4oFPSwqsqJ1qmVQCHgUslahh0MFXTVDrJBgeid2eV
         VQV9tkOYyT4VlYNKjLCwRUYdydIJDvHICtbIcPuDP3Rqnd9zf0u1W6qlNzoQAyKJyuck
         9L7XqzploT1R+rzGKjdf6Wwipd/U27tltu78tbbA+HhmvyEX1dMb3jOUUCmmbeqHhJys
         Z/OW5xaNzxoqTTeUCHxbfQctK4zjWwo7vfWwzliNINFfyjnZbJOzQAoQt4qMUJDH65QX
         nGUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621517; x=1798226317;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zXo78Y6tfQeWuD9T6QzYH8WXT48uKX5MwpTPEs95TY0=;
        b=HCJ7MNwrZ0KRO9ywhOyQO6LPp1Kd1/EbfLdaeCaJdtHRSmXeO1UiappjeMf85JgEVm
         tDCmrFm3A2AITN8Isz5LyOHfJBcNHU45b/mgA36UpcpoBRmweHVyG5Q+HaEDioYBHe30
         iGz1VQPIY9uSe0tbxoBOW9zUrkboRIPdgFSBwpajJsoyMxFx7Ro9HET0wqkG6Hhyn1Jp
         JFX0Cp2Ti3KEFdNXAaPF3V44Uz6uID8syOUGsOIJ9YxJ3qlEkSQvbCvzwtdk5dC6w75M
         D/EYFQBfFmusxFTmGyWEI7gd3o74xLufRbYxXAn1MYB01TY+gQfXV/SHBE4UhWwe2QIb
         3IPA==
X-Forwarded-Encrypted: i=1; AL+hErF6UaZJRHqvmW3addI0J86Jgw/E9EaKgyrCr442oIl5Nppo5GHNmcwwWe686v6O6FjK9iCG9/srtx8k3ho=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsJ5O679lwPEt6E2AgY4uup0/l2MkfrP0V/9FS6OpWSuxu84MX
	K93UNp/1omw0h/lIEaanob2Kyak5N2iMI5XqOkYOuRpSrP1jXw/gL415+XkyVT9/uXTVwdOzFua
	UkgpCdv2yQ3eFl6IrrR4jj75AmeDbJ0Tnrfm66O/x
X-Gm-Gg: AZFdTZdz6+iyxQ2haU85ClukEK/4ZpX7uJBYiuWYYO4Sw1KCpPtfSMrD/g2yIn10ZZd
	8fZ8ww9MJ73+7mIPO0rz5LbpyGdl5gtSCLpYcZysmyGyXx8W80ZPGMEAo9PvHvZATmgNF6OrZyb
	S43Fpwu9+qzv0jUc7cQ8lsEw5fKJmi1PhSLWJVjjch2HwAOBp9wKl7j76KRzdTBjxOykIh2ave9
	R+XJVhN1cRWUjpOYblMSCuR62NKHJ/hiS4MWK2r7AYcRSXN/gEVVlaeMhDYX25VtTqnIgpYLfiP
	nY+QJfaM+Q74WkHuvR17KiI783wPdINz5mFhU4GQsY8GA9jsml9HMYvdB+YbsmNxr5Ick1X0RyE
	WhC5V+E7X0ITaZNX2CH4JR84EbjbZSRQ5O7ddow+tS096x8ddNmPXIJy9stGHBXYsVRcga3lrNn
	YgWot5vbf0iw==
X-Received: by 2002:a05:620a:28ce:b0:94d:817a:353d with SMTP id
 af79cd13be357-94f0f233d2emr1245832285a.5.1797621516792; Fri, 18 Dec 2026
 11:18:36 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:18:36 -0800
In-Reply-To: <20261218-vkms-all-config-v8-36-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-36-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:18:36 -0800
X-Gm-Features: Aa3M54pL5CmyJ3ftbqe4IXxlUwhrBSNcubFdg9oDvKsmXNexorpSe8C71bka-mk
Message-ID: <CAC0gqY5okXQLfXYJwXT4KKxGvs61vsxZK94M2--UR_aEaWYayA@mail.gmail.com>
Subject: Re: [PATCH v8 36/42] drm/vkms: Introduce configfs for connector EDID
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
	Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Louis,

On Fri, Dec 18, 2026 at 19:28:25 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +CONFIGFS_ATTR(connector_, edid);

Using a standard `CONFIGFS_ATTR` for binary EDID hits three real issues in
`fs/configfs/file.c`:

1. `SIMPLE_ATTR_SIZE` is hardcoded to 4096 and `fill_write_buffer()` only
   reads up to `SIMPLE_ATTR_SIZE - 1` (4095 bytes). Writing a 4096-byte
   (32-block) EDID splits into 4095 + 1, so the second `store()` call
   overwrites the EDID with 1 garbage byte. Multi-chunk writes from shell
   pipes or buffered writers break the same way since `CONFIGFS_ATTR` has
   no offset parameter.
2. `configfs-vkms` states that writing zero bytes clears the EDID, which
   is impossible here: `vfs_write()` short-circuits 0-byte writes without
   calling `.write_iter()`, and `fill_write_buffer()` returns `-EFAULT` on
   `copied == 0`.
3. On 16K/64K page kernels (such as 16K arm64 Android), `connector_edid_show()`
   clamps `copy_len` to `PAGE_SIZE`, whereas `fill_read_buffer()` rejects
   `count > SIMPLE_ATTR_SIZE` (4096) with `WARN_ON_ONCE` and `-EIO`.

Using `CONFIGFS_BIN_ATTR(connector_, edid, NULL, 256 * EDID_LENGTH)` avoids
the 4095-byte cap, handles offsets cleanly across multi-block EDIDs, and
sidesteps `PAGE_SIZE > 4096` warnings. Also update `configfs-vkms` to match
how clearing works (e.g. via `edid_enabled=0`).

Note for Android Cuttlefish: our EDID tests currently write only to
`edid` without setting `edid_enabled=1`, so we will adapt userspace on our
side to set `edid_enabled=1` too.

Nit: commit message typos `edid_enable` (the attribute is `edid_enabled`)
and cites `PAGE_SIZE` instead of `SIMPLE_ATTR_SIZE - 1`.

Thanks,
Mark
