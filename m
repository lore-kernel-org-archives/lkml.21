Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180475;
	b=oVGRWjAI4zyS/Lkl9FKlEC/UJDXH/gz8YNiGt7ViZpLJEiQe/chDRRa7YcFhGPIG4g76
	 FFQPPGUAWkkqUarKOKxwBTtdtEs9CJW8CHZ07OIhmlwX/orNB77q8UHzLLcWZAm6PBVPz
	 rEgdc3R0NoeEec7LY1E1O5SvbBkVIWpK6LSdBwiwm1QbP+Jdi3RKHynpo+4rZpiBDN7+f
	 d5e8PHwF9fq+wWyfqrjpxYxdwmyuqPXR7Vrx2tYRHTwuiLqHxOnR9zwiUY5ljaHSFh01f
	 E/Rme/Xho1VhSPvkhD4aUxZ2N/SRfYimO65H/tErtoafhzD58SwWGDKZ38/9ioZoQfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7wbDhYLNpraz4db873+KKFVE6i2DKlTf2ipKHZM/yNw=;
	b=UpADvqdNwaWMIRR8GpGj61TK6FtWCj5rTrFtFr9TAtj/SVe1kwonqaydtFMIs0yNw1xN
	 VUmUxCuKIMNeDx8E0oX5SFFWQ5Nvovb7MYE3/6aSdIbmixbzYHe1BVl/MeVs7wv8OF4ZY
	 r3TjF3a4nvyfL2O8bg08HfmamNc8DnQvcNdAcX1/sTX+eKjoCG6FjZeVP8FCl6bpe8laF
	 dtR5vD+8f2x3QIL7vp6BL8WFqWqYRMiLQaLZlbET4CpnBGF8MhwbAt/OOoY4VGe0iRsRu
	 tX2VbbL397EvRO0EAw6bGKjxnMk442CQ2oTN14fooUWaVIQY5rek4xE6UpH3kF9jNiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="EH/OQ77y";
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3493C606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3493C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=EH/OQ77y
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so9316837a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796180474; x=1796785274; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7wbDhYLNpraz4db873+KKFVE6i2DKlTf2ipKHZM/yNw=;
        b=EH/OQ77yyv5s+aIzVWQGI72qYPo5qxoganZ000VWiO0hE25CjSlH6f+dDyAHlrr0y0
         t0vst/H+8Fv4ysVml8LzjpeN2quNmeRkLpc3/ldu5c7l1ll/ciR9M+s0M5aGwDofBSWE
         3zawRb57nJyTfvOm9lNNmKehXM5C2jCD4wIqE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796180474; x=1796785274;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7wbDhYLNpraz4db873+KKFVE6i2DKlTf2ipKHZM/yNw=;
        b=AcPkak+bPxRePaVs+t1hXv9pSZ6lilO3TkUCv4B4DEiy25xJPub6VBaG3LqzecoUXm
         8GQ8KLgm6iQliPMPnFzyay6YiiQGcfeH8CT5AuVXgxp2LaLSF/gKZG6R5c0WUTwxRj/a
         bENFCvB3fDvCe1amAJNszWq/C/30dP7dqkOIlz0Y8FpqC6kcORZj6Xv3PPmKcZ+9npYF
         fGlXRgIVXf1GCD8IfhqZh7up0SBFwr/xnBYCi+YDZH0x/CsPR4AneEnEcckTnf8RgabS
         60vn68HqOKuHfapBd1a4i0UUovtQxo79io4kBBWCmDm8+1V7TFt/HMjTxxFLkcjqZ9nZ
         EwDg==
X-Forwarded-Encrypted: i=1; AL+hErEjbpCoyeHu00zedyhcb4HjE3Fzi29+mVQzmE94QojkpPZkRqXRTtDj52uPIv4Y4xw40SrysKeEMhejUHQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Qe83KTpPhe/PX86poI8AsdN6gTovJAL6lkEyMhWAUVrSFivsz
	XlT9r+K0nsJtAdyXSzH0AVdbnRD0+nUbd749pD4cpEmZNyRpzNUFPcENNAH4qrhBumGb7IQDWZG
	RxmWEuQ==
X-Gm-Gg: AZFdTZerS3iCEBIr8zey3wF6zbE9pG/7bF02xNBOcQjsOryLSVEU3814tjUbqg+XMGt
	kHnvgNW2UmjE2Wek1AIkwk7dhDlm2vwyOxuBPLZE952g9+FgUXPrrumRXRQ8pJ9zAoSuihQRiKj
	E8tq2OxBy9g+BTjLH60zwPdjWaRCg7+2oq1IqU39hjCtjQDKYXYE/VNTem6QBFWNaSq8EqLGIbE
	j0m9llHdWJcPOxfT+AhBx/BkHYgLLkdN1bhL6JtMXyBKrFRD3FDZ/Me+inju4qFbyxu9KoyNIH+
	M3fqWgU8CuKdrdDPeVNE6jkr7MAetFgmX3+Z5GFOGdu0LMV09zkvOXlC7yimWPIG9GU0OFp+Tef
	FANU37brL+djQQrGRoEdQZsNhOaKac26PIOrQN92YlzSekGUceE+PD0dp6SAtI36SsB1CJiItsu
	tebTB2B1KXiEHPjnOtG7y8pN7N9lINbqaxVyEY54tVtGK8DHdXatwSY9PkhSXPP0a4RdRjUIBfa
	pp3Y+s0yTSy5Mnvk+ohvKoFoVeOUfxfl71w6M5equQMuy47B4fqaqqMcx0LYeEjGEiystnO8v96
	Ynziovrfkc6+vYlc+79+vN7AY1LmtVPheCpiP6ZJczMJukQ8PnpZGK/LqTL1iZ744Eo=
X-Received: by 2002:a05:6402:1d4f:b0:6b7:dda4:f72c with SMTP id 4fb4d7f45d1cf-6ba729046bamr22621863a12.44.1796180473532;
        Tue, 01 Dec 2026 19:01:13 -0800 (PST)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com. [209.85.128.48])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba37109c58sm15514871a12.33.2026.12.01.19.01.11
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 19:01:12 -0800 (PST)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so105114665e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:01:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFL/M51b12DfRBvv1Y1dD+OZ6aO5tN3hrzUorKZ8kj4jyoVKtlYvO7YapMfCKCjUa4+zUCTlmsCeuCmveg=@vger.kernel.org
X-Received: by 2002:a05:600c:3b8a:b0:4bb:76d9:f81a with SMTP id
 5b1f17b1804b1-4bb88824fc8mr801091535e9.34.1796180470841; Tue, 01 Dec 2026
 19:01:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201043357.2064027-1-hungen3108@gmail.com> <20261201043357.2064027-3-hungen3108@gmail.com>
In-Reply-To: <20261201043357.2064027-3-hungen3108@gmail.com>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 1 Dec 2026 19:00:59 -0800
X-Gmail-Original-Message-ID: <CAD=FV=XM04NJa=W1r8j_Uz0MSKWDoF-tHckiPsq9c73K7A7V3g@mail.gmail.com>
X-Gm-Features: Aa3M54pPHc2pkwL4xoecx3zI3zGwZUcFV0RNftK9qwSiXCwOCtC7AYZY5HzrWk4
Message-ID: <CAD=FV=XM04NJa=W1r8j_Uz0MSKWDoF-tHckiPsq9c73K7A7V3g@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/panel: samsung-s6e3ha2: Use mipi_dsi_*_multi() functions
To: Hsieh Hung-En <hungen3108@gmail.com>
Cc: neil.armstrong@linaro.org, jesszhan0024@gmail.com, 
	maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de, 
	airlied@gmail.com, simona@ffwll.ch, hoegeun.kwon@samsung.com, 
	human.hwang@samsung.com, dh09.lee@samsung.com, treding@nvidia.com, 
	andrzej.hajda@intel.com, dri-devel@lists.freedesktop.org, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Mon, Nov 30, 2026 at 8:34=E2=80=AFPM Hsieh Hung-En <hungen3108@gmail.com=
> wrote:
>
> Replace the deprecated MIPI DSI DCS helpers and the custom
> s6e3ha2_dcs_write(), s6e3ha2_dcs_write_seq_static(), and
> s6e3ha2_call_write_func() wrappers with the mipi_dsi_*_multi() helpers,
> as suggested in Documentation/gpu/todo.rst.
>
> Convert the static command helpers to void functions taking a
> struct mipi_dsi_multi_context pointer, keeping their original names and
> command sequences intact. Use mipi_dsi_usleep_range() in
> s6e3ha2_panel_init(), while keeping plain msleep(40) in
> s6e3ha2_disable() and clearing accum_err between commands so
> SET_DISPLAY_OFF is still attempted if ENTER_SLEEP_MODE fails.
>
> Split the DSI brightness write sequence out of s6e3ha2_set_brightness()
> into s6e3ha2_apply_brightness() so that s6e3ha2_enable() can share its
> own mipi_dsi_multi_context. This skips brightness writes if any earlier
> command in s6e3ha2_enable() failed and propagates the first error. The
> range and bl_dev->props.power checks remain in s6e3ha2_set_brightness()
> for backlight core callers; when called from s6e3ha2_enable(),
> brightness is already bounded by backlight core and props.power is set
> to BACKLIGHT_POWER_REDUCED in prepare() and disable(), so behavior is
> unchanged. Removing bl_dev from s6e3ha2_update_gamma() also drops the
> redundant self-assignment of bl_dev->props.brightness.
>
> The _multi() helpers now log failed DCS transfers automatically;
> s6e3ha2_panel_init(), s6e3ha2_enable(), and s6e3ha2_set_brightness()
> previously did not log errors, and s6e3ha2_disable() no longer needs
> manual dev_err() calls.
>
> Signed-off-by: Hsieh Hung-En <hungen3108@gmail.com>
> ---
>
> Notes:
>     - Mechanically extracted all 29 static DCS command byte sequences
>       from s6e3ha2_dcs_write_seq_static() before and
>       mipi_dsi_dcs_write_seq_multi() after, verifying that every
>       sequence and byte value matches identically.
>     - Mechanically verified the call order in s6e3ha2_panel_init(),
>       s6e3ha2_disable(), and s6e3ha2_enable(), and that
>       s6e3ha2_apply_brightness() issues the exact same command
>       sequence previously in s6e3ha2_set_brightness().
>     - For the two non-static writes, s6e3ha2_update_gamma() and
>       s6e3ha2_set_vint() keep the same payload computation and only
>       switch to mipi_dsi_dcs_write_buffer_multi() and
>       mipi_dsi_dcs_write_var_seq_multi().
>
>  drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c | 289 ++++++++----------
>  1 file changed, 123 insertions(+), 166 deletions(-)

Reviewed-by: Douglas Anderson <dianders@chromium.org>
