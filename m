Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797621427;
	b=MwSfbGmq4Oqm8rzuPFCuNZka+nNzM4ESn7d9Lg84JmqMm8AkZi0j59IIJPGepL/6qlvA
	 kbs+tJRytMKbLQoSUK1o0Hfxf6czYEOa3jx4+yCGqDQrAOTm32O1oTcBdvOQDOFZl17FQ
	 eQN3F75TOn6n4+TptliKhDuvel4G7zCFMdtOIRFVXW6yy9OOJsZ5bc0o2dP6jwdlASPbi
	 GpKxs2WYuQUATk+t7SZvOxyRQACUTqcsoMamXbvLZkNCQiiWvxMVbTJluc5+ivXe7PtDw
	 T2RZDbf9MkQoEBWk4JITIsxXUFQZp591A4fxvA1KyozS9f8b+yBrA60S3XKLWlp/rHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=IH6idzjec8LTFQhO8eEIkSbaQIh0a5UpJLKfbCqhgBg=;
	b=bMa5LzesqOqiKk3FxVuwqmo92u101s7cTyVqy5rvoQO/sVGwKSDP2AoGs4LNcCi+EC7O
	 925fEncR3p9TpngFQAHi09CghoAfWGzJkQ8GfYk/ZAz4DkxkpEPgDx81U7lZkwfoH8LX9
	 ipnpNHLzxemdNWtf/FJTvF2N+mAUVWdkOn9T8U3yV9G2Xs9HjP5mhGw5Ji+rSyEkaKIol
	 q09AGcYYpuLV4gpC59l6VZ9gXr+60rZZAeyCUCqxPcyvOV2Rhyt32pwF1f1snQjy/OdPB
	 g69NXtKMdtD0YhxTeYbS4AISHaJCOonEuhKRx5gBXPy5bS/CE/33WbVMy5LnTxrNbnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LuCdquLf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3399606A337
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3399606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LuCdquLf
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5601f4d41eeso11848891cf.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:17:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621426; cv=none;
        d=google.com; s=arc-20260327;
        b=V9NQg03G7tT1kMQQEtJxuLmpNpPWt/Nqlx6r7hifF/c/HUagatVLMXvOD/wl/mUG4n
         r/WWLa6cYgFK/t4aduuhHhdeVYOjDWvxzuZZpvtkcxY/eP38sHutI9sbqr38jV/4dZ27
         FvzPZdWjx764k/A3CF9McJ/TQMp0ktv6N/F3q8401YdrGpZAq19cYVW6ztIffWX8aXWF
         yVJYajkBv/2XceXN6ljdXNDIYA6IoRoE1ynCd0NPQTyWQPA8PB9T7x21s3cwBrbLAKX1
         Iwju/HwtLgunJPdkiu+5MehFWcTK9FJ3diuigLDxlGyTmEhD3fPwoUAQ9h2E7UD5Ip7E
         0Iig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=IH6idzjec8LTFQhO8eEIkSbaQIh0a5UpJLKfbCqhgBg=;
        fh=0QP4cpV5mj/Ig89iFrXICatuExQ78xjKQ09QpjRY4Lo=;
        b=dcdxxXOb67S9nOvva/hQn+tqaLOx7TY3WKHNx6sTaEHT9kp7yVV13hEJ9lwcl+ehjj
         8G9hqeVbEEc2gQJ65ASIhNnYvMd7j0Ova7BMU2HhWZRhM5X7XeNch91G3ZI/V3FvSKCv
         4Gb8O8htaYgvNNxJxRz0DQD0GX7WMFZl3Vi5hv9PV7Nk+FJVgZ2QI8Zh/uTC/QndlMCB
         0NOIixSbGhfGn/HOB1Ae9w3AHx/ikdEs22lt1XB7l0qFLI9ZmBYQBwLPGoF1W+U1DGnW
         8YJIvA08EV4G0BetF5a9sgq4h8dCvnI+rEikw9EftyfA3/qlByxdXs+kGCruZ7c+NPa1
         Xx+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797621426; x=1798226226; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IH6idzjec8LTFQhO8eEIkSbaQIh0a5UpJLKfbCqhgBg=;
        b=LuCdquLfsWCKxVzzI7V3BWaSfwGHc1xko0exMaDw6Gww+p41LgR6PFp/2QjR52+3u+
         5Sx8/Vdn2YvA4WDYJrnPUteZIadxCiMvcriG8KUORwBNHBX2w0gSk/RdGh5iFLCdkzoB
         PjTbiQ6K6y3/w7YfC3XmRX88IqBUQr3G35gutIhlGbNrhBnHUDSl0yzweqtA0rbeblgZ
         nAHCanKGEwWb4z8eJ3s7KaEjXg3gO/NN73aoU/ou+PVoIVKbAQdR5+MKdBW3sISkofo7
         pBpT9as2A2Uqi5vIBhHveAeuf0zo/nuDj3Hp/lsDdaB1oXb37wHPRVVjzlI7UeEykFG4
         GaOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797621426; x=1798226226;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IH6idzjec8LTFQhO8eEIkSbaQIh0a5UpJLKfbCqhgBg=;
        b=y/ei1lXtX5soZHodie9wxACo8hj+CJ6+Ss9YUlTNqKozIIrZMKpRTijTCuK7BrNbQF
         xANINXVNamCDQ/E4zQYralIWLUZjrjwjEg0FecIYGg1fF9PdkyyAw31UgQyqAOhgTyMm
         R5LVZ7Qosk3777M4ZlKixA3VCfzJ5gXEc0a6U7i17nqLvZpf3cbIZwYs44SkCpWulU4w
         noAFv47/bq2BiBCrS/8nITI14Zmj1VqeT27Vm3UbVd+e046hGQ6WS/32iTXMXZrS3Qw4
         A4bl8+UUytEf4BVSRlZm5g1FVK0158TlO426TzQmQvZP76oM0YWBOPuOGDEVS0TNxGDw
         S+2A==
X-Forwarded-Encrypted: i=1; AL+hErHxJ3Le6CGfRklRNPpIotLclatmAuhRn7jIbnqNLaGqCtvCUID/+ieMIu1m5oI7fz4BJs77jC3AEPz5KVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSzXB0ikOrrZ78lUNR91mQJAgYnPAOCil5N33cEOLu3XxumRz7
	NFonO1dVccBMlL9yy4VSN3MDsJX0gsO/xr/SxxVeaVo3E3tbfPTawdikR/BRmq5NZMRwBqT7Apt
	Pu/tq8cxb3fTy9jbUX/KgXtsCA9soF36mSNJ9H6NJ
X-Gm-Gg: AZFdTZcPXIY/RyZGVZhiqtryH9rwvuPFQjYoCcVvbRTIbI1TVlps0MTlUgAbOKwc56x
	KI5KhQfcuS19qSl6gExJhSo4+yprTHoZswIGXulojOCbui6B+VBuW+XbTaHcTBfTz7gSh5yuDhE
	gjr2JbPLP4LVGqUdo4rbyFLpnn3+xxQYkgOlRaqG21QTsLQ64sDCdkaMHS9yWjNIhIfFaj6unD7
	Bj/NFZRniBt0xXmIVIG93fAa5YsBSfigx8SxLGROFHRy0lVbtLz78KsgVlWVzFbTj3gJzPq/ych
	P4nM0s3TuWsI80fyXDnIVtFPOv/CyNvjW+j45Yd3x3OCRb1FU53iEPqxbcSgvNipTv6dwTq8qyk
	VCVaeABdXocgWrMD9E/5qg3o/Zbg65jP/h1QefeHi5omkhH2njXoON6eV/eDBIG3taEJ/uNVZiC
	s0IgbX0F2Hyg==
X-Received: by 2002:a05:622a:e4c1:10b0:55f:117d:9988 with SMTP id
 d75a77b69052e-5606691dfedmr12729721cf.16.1797621424981; Fri, 18 Dec 2026
 11:17:04 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:17:04 -0800
In-Reply-To: <20261218-vkms-all-config-v8-19-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <20261218-vkms-all-config-v8-19-009c1c59b71a@bootlin.com>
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
Date: Fri, 18 Dec 2026 11:17:04 -0800
X-Gm-Features: Aa3M54pD6vcOicJbo3SJ7qOtF7piBEhtFBuWOJFOo4-q9diBOdyyStSZHqBk2JU
Message-ID: <CAC0gqY5vF5vCBtGDaNnaa-QWGtNhK-on+-X_mpVz91WPOfq6uQ@mail.gmail.com>
Subject: Re: [PATCH v8 19/42] drm/vkms: Introduce config for plane color encoding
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

On Fri, Dec 18, 2026 at 19:28:08 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +static __nocfi void show_bitfield(struct seq_file *m, uint32_t value, const char *callback(unsigned int))
> ...
> +			show_bitfield(m, vkms_config_plane_get_supported_color_encodings(plane_cfg),
> +				      drm_get_color_encoding_name);

Passing `const char *(enum drm_color_encoding)` as
`const char *(*)(unsigned int)` fails Clang builds with
`-Werror=incompatible-function-pointer-types-strict` and relies on
`__nocfi` to bypass kCFI (`CONFIG_CFI_CLANG`), which Android GKI kernels
enable. Turning `show_bitfield` into a small macro (or 1-line typed
wrappers) removes both `__nocfi` and the indirect call cleanly.

Two other things in this patch:
- vkms_config_valid_plane_color_encoding() does not reject unknown upper
  bits or check `default_color_encoding < DRM_COLOR_ENCODING_MAX` before
  `BIT(...)` (potential shift UB, and vkms_config_show() passes an
  unchecked default to drm_get_color_encoding_name() when supported == 0).
- vkms_plane_init() still ignores the return value of
  drm_plane_create_color_properties().

Thanks,
Mark
