Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798253071;
	b=OySwozoG+f6W5tQRqVPAoJu4jpts4R3mA9GcCX/Wq/z86cYJBDQPyTWmcngPz05kXz+c
	 sfxUhhCVHt0rx+rIMepIWf3e7ZhwwJOO/0tHXRJgNYxYXqqnk8j0XbBjbGYowQG28A7SE
	 JSHUN984blTC2shVTrjbknnZOPxNuK9papOoNzq0JlkUtncaCTNnlZ/4EcJghYLrqGwhv
	 ke6MppLZr4Skc7mtWQYgzQQES+eWwfjHCkXOqx1Key5Aw8qmWqUAhBEk7YJdto9JxX3/V
	 Bd3ZuLms+BVlWTJOJUJcaVyTwmFEsaCgH7bid6zzwkO3wjsZxbNPY6aRhGum3nzj79g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798253071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=W/1L3fBymcwMM5JuQPZ9uC7Wpw+YuizqY8zMw+8ZWGo=;
	b=eCcELukZ2WqJwqs7RJEqxr/9z4BaJ5hoVRFkwhSYQIXpPgdW9bL8wyYK7utUTFakboIz
	 e2rR0asmT3GPJezTjs6AUd8yR3Frv3Y3rvlYvVFhpOvNjeoNo17t3tm/ZkzX6iMW1BAhS
	 wHzWU90vgN35JnEaeyuVALP3jGGDqf9tXxsdv0xIo8gAvHiTrac9dAXGKCn/udn1Sie11
	 F69SVi7R/JPzpsq4qhuxEqGrTfuskswW7a2jJueGARPCb4DIk948kACmkpkH8aeKHnaCK
	 OBq1EUHA8ZWpNq4yTCICgUFbPiYbPzZlWir2H/e1XAfeZdVzkby2goJZ6dr1Dlbg4HQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5rgnBul;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13585606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 02:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13585606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5rgnBul
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c5ac734940so2993751e87.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 18:44:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798253069; cv=none;
        d=google.com; s=arc-20260327;
        b=TddZvyMrKNrXMbTZPZldfIAyL45MHdvquqqyJXQWPeobJH39zPdmdC/teUezan9nMK
         ws3Fy9P18xzMfJQb/KFUV/QVEsw48X71PS5hHRHk3SoROHVvKRmCPlVQcz4MLBYb9xxj
         KmMCv9kwUpGptWEiLrkmo5M/gflF5oY8nFqoY4LfkH+KU1vseutoKMChQwG88OFcOoND
         ruZnvcDZaRgtL5U5xfvBdeNgQzYfVlWCaCrUJeIud5mGy1QYxKh7Xp67yeV7XHeDINsN
         M1AWOtZssR+1qAL3NvbEIJY1v0q/SOi3+f//oVFt3IY7flUwxSzhVfshUOGbUNHX6T8q
         Nfww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W/1L3fBymcwMM5JuQPZ9uC7Wpw+YuizqY8zMw+8ZWGo=;
        fh=gJ97DOMIGkkSjw5qX+Sc0R9kSWqLyA1ynEjZWF2Dy3Y=;
        b=EeVv7J6qtkm9nFu7LW3Fl3XWq2c3gxPRgDu3RdCqB82WH417dVKEZyvRk/ZQ85puvP
         ztMebUuaXPWdVnXHuu2gmfYiEgFLDmbiX1WjJynLA9w0lzxRyOPu1X9ya/wc4gWUVcKd
         BFIfw6xivYlK8A1ijCrxpK5ubvqZqv1BqKsaDsA/VHLvG2QlUnTgWNhzMowqaRgIMVQE
         Q3KzBesw8+GnXRCPYuWMsYrEur5AOvxGs0Bs91tV1KmMM8TenUJdVpz2a0n5ogGdWsZo
         k2QYvb+R+52y6M6ysmgyZizd7Kt7sXFxy5XvWtIWNOjwdFFd5S5zeYIzIXk2zRFUiyqx
         vtjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798253069; x=1798857869; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W/1L3fBymcwMM5JuQPZ9uC7Wpw+YuizqY8zMw+8ZWGo=;
        b=i5rgnBul13X4gJnNMyhVZJtJhG5eG2Ne74KqrvNCk7tmQ1rKo/kPPuBMeshz3+OD8Z
         ZGueORuZywmDTC8sMP8BOTeOLYlTg3f/AbyZ/yKF+ASl0QT63k2cn1o71NqrcGuE2AHN
         9UVtFnBXKtJE6Pd72REmOO6sCH9meND2Y/z+q9tSZYQ4hokfARhyCLI7v9qYc4eb3OnN
         HwfQQAgBpwXl3UtysMqZKORSO1j+kJJZT7uNWiSRXMJcdLUjVq4AwY1/jGPKmo4pSNP8
         fMa6/4Zo9rMvCB8T2Toew6zl+9oktYDwUhoYYs1TQjDf3EzvPc5m+9XEoqvFmIHakMrF
         1lVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798253069; x=1798857869;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W/1L3fBymcwMM5JuQPZ9uC7Wpw+YuizqY8zMw+8ZWGo=;
        b=iP5tRo/aP11SBmyqXsLAnuNjBykJ6tXIAezoPLzlZ5PWup3Vs2SR4d1A3BWcIe0hhc
         YxLPjatfn3Mfnh3hcvjpY5QbQEGtzZT8mcgXfBDE75jlLGfV5/4cj129MSJ1xo0fA3Fd
         qDU01gmY42g8DZjBC1C2lXWIeaFGKo/q9oUKLdCLmii9MccGA3l5iVRsTjU0ARmM8W51
         I7ZWuU5t6Fddy7HKI4fXDaZz9yuSVV5psTiF6vOuJhe/nuQeO/0MgfBIgJVeBJlDNp2J
         tYUZKDm3Lg3qXsoMdosyMrg1vEaVT5jQ/uLaHiXnFmNCMWqeFWwOo9WNWuVGeMOG4SvE
         M2ag==
X-Forwarded-Encrypted: i=1; AL+hErFHPT+vdyCa0cUnPcHAzZk9w2vs3dOGB99s9nBQgOKz6ZkRHry9Gj2GhC4mg4n1em7IMFp5aZp2WjHfxik=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8JsE9Lp6JDhpt2kc36davf7hYJ/vCr/7taUKQzSS7WQiS462t
	Jr9PrvzGOF8EvIBmxukYndkn5XhpL+Oznv2nLOQchGcWJCcQWvo6YQSHmvo34lYhjtJR7NADSlT
	hSJyLFsP2iHBuqYHNZEslT3DZcFwcnDwMnIUzGq4=
X-Gm-Gg: AZFdTZcVgkZWxAd6hDXMwix/1jugMyIiYfS3s99ifHQTqtKyIw7doRHzeLJ1J21NQEg
	obvXQE5O6nvlxtdYk8WyjUwgK51c075x7+V/ssEjjmPFFVA8Xfvyi2fmlg/cFxvTIROysAh2Tvh
	3yA+Aybf01qrGPL4kPINVc1PhLXLoTAYVTyLAm3z6OAIMGutm+PlGJPhJG4gZKziNK8a/EXwoLm
	GnUWpzzjmUenHxxn614HVGAbLmoCUDgjgOi/EgbE/cQHILqezKNEiAxr++F5ixI9DRSAU4DMDUj
	yDNqY31zFNCs9sOid5V8NBXSoXBPqpve03GqfA2az5O1nn2Ql5KnppwsF9PPYjUH8NmFO92XMck
	ckkK8c675g4i0BZGv7CVGHLAg92rHA6099QbC+qoXpk3xsF1O2iY0VBLfsRkMZTXuJIju954+fX
	g1gmC3fSgEnWcydqFw+CB836B+fqNQytTc0CDfHT00V+Ma
X-Received: by 2002:ac2:5687:0:b0:5c3:9af1:3558 with SMTP id
 2adb3069b0e04-5c5a3cf87c6mr2646449e87.22.1798253068828; Fri, 25 Dec 2026
 18:44:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <LV5PR84MB4026E59F60C5868BF643E485A724A@LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM>
In-Reply-To: <LV5PR84MB4026E59F60C5868BF643E485A724A@LV5PR84MB4026.NAMPRD84.PROD.OUTLOOK.COM>
From: Aaron Kling <webgeek1234@gmail.com>
Date: Fri, 25 Dec 2026 20:44:17 -0600
X-Gm-Features: Aa3M54q3TadCa5BrAmYaUx7XNcEY1S5vDKTXZm0ugh7cKCh4A59h1vyeOO_FJO0
Message-ID: <CALHNRZ_hCwY8NghvQPmmfau+jHMVbL82Hqu5Gej9jdT+qcNOXw@mail.gmail.com>
Subject: Re: [PATCH] arm64: dts: qcom: qcs8550-ayntec-odin2portal: Drop
 touchscreen pre-rotation
To: Perry Dale <techluddite@outlook.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Teguh Sobirin <teguh@sobir.in>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 25, 2026 at 7:07=E2=80=AFPM Perry Dale <techluddite@outlook.com=
> wrote:
>
> The panel node describes the display in its native 1080x1920 portrait
> mode with rotation =3D <270>, so userspace rotates the output. The
> touchscreen node also sets touchscreen-swapped-x-y and
> touchscreen-inverted-y, so touch coordinates arrive already rotated
> while the display does not. A compositor that applies the output
> transform to the touch device, the usual configuration, then rotates
> touch a second time and places touches wrongly.

This device tree was developed against aosp. The rotations were set up
to align with natural without extra configuration in the aosp
userspace, and this works as expected. drm_hwcomposer reads the panel
rotation property and rotates the panel, while inputflinger has no
interface with the panel configuration and only uses what the input
uapi reports. I guess I don't know what the expected kernel standard
is. Should the kernel expect userspace touch handling to read panel
config or should it expect touch to be fully standalone?

> Other Qualcomm boards with a rotated panel report touch in panel-native
> coordinates. Drop the two properties so the Portal does the same.

If the maintainers determine a change like this needs to happen, it
needs to be consistent across all of the QCS8550 AYN and Retroid
Pocket devices I've submitted. Desyncing only this one would be
confusing.

Aaron

> Tested on an AYN Odin 2 Portal with Hyprland. Before the change, touches
> landed rotated against the display with the touch device set to the
> output's transform. After it, they land correctly with the same
> configuration.
>
> Tool use: originally drafted with Claude Opus 5.5 and revised with Claude
> Fable 5.2 (Anthropic), run in Claude Code, from a prompt asking why touch
> was misplaced on the first mainline boot of the Portal, and rebased onto
> v7.4 with DTB compilation checks using Gemini 4 Neon (Antigravity CLI).
> The tools compared the device tree with the touchscreen helper and the
> compositor transform, wrote the change and this changelog, and ran the
> DTB build and checkpatch checks.
>
> Fixes: 0398b1a6d1fa ("arm64: dts: qcom: Add AYN Odin 2 Portal")
> Cc: stable@vger.kernel.org
> Cc: Teguh Sobirin <teguh@sobir.in>
> Cc: Aaron Kling <webgeek1234@gmail.com>
> Signed-off-by: Perry Dale <techluddite@outlook.com>
> ---
>  arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2portal.dts | 2 --
>  1 file changed, 2 deletions(-)
>
> diff --git a/arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2portal.dts b/ar=
ch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2portal.dts
> index 2c6e63f47cce..e628043f4e43 100644
> --- a/arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2portal.dts
> +++ b/arch/arm64/boot/dts/qcom/qcs8550-ayntec-odin2portal.dts
> @@ -77,8 +77,6 @@ touchscreen@38 {
>
>                 touchscreen-size-x =3D <1080>;
>                 touchscreen-size-y =3D <1920>;
> -               touchscreen-swapped-x-y;
> -               touchscreen-inverted-y;
>         };
>  };
>
> --
> 2.56.1
>
