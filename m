Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796082519;
	b=RmCaE2GI2WaGY5d65ahH6sBOyjMWwUUNbnckzkvPpR6vnqhjxhsgoOpGUnlGi0S+mTjy
	 bbAUtVhoNZOLkluihSkhJLQf2yNSfysWgVyf8kbQ/+7NeDnAnRTxrFWbfquykLsLcaNi5
	 HgQiQ5TiCSWnvRagiRoGjnSPij/AcATkY1Emdls7FjGC4snQZOVZeOk7XJsLxuMs925d7
	 HHK+ZkmWMZHwNk3KQmuqkaVWsWvKp+QnSOB8pWTguTlitvCntJGwXVs1z9OZzgToHP9IX
	 1wdBnZziIsQYxI1z5FFip0WJuoa4q5Gci60vn84VSOg1K8Vi7t4YbElJOSLBS7+xsUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796082519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zVie4D0w76bbb1b4CHqChsyktDrfHRFFYw2wn7suH8Y=;
	b=RbJJQ4E1JHUPCBTwapSJR2R5dRppO/UJi2BcSFm1md3Y6zOCsJdb89BxRdf8jUB79sCL
	 FHAk4supEGJF9aRq+7nWnXxsgZpaQJEAs/wWwtRjLGZBg847hErRf6fs+80F3E7ZUPYJH
	 SqP442/BAdaQ1X1fXKre3PE+uz5gmU7MR7daGCoJZnoeZ+dPALfII6eLY65IBFr5rC60E
	 MajqDIup84Tz7Mr/Tsw6Dq+eNEginLipYEWv/BXuJMXLNZysVblyaMfR8ldyFYB+4dpQB
	 LziQXDhQnMqJ7xB8kGpJxq6pKLV9zm+Xzuffx1Zyc6Cmz3Ea77K9pAZ2OmhEsCK3VGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=XiqGzZI7;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59EAA606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:48:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59EAA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=XiqGzZI7
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so16728991a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796082518; x=1796687318; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zVie4D0w76bbb1b4CHqChsyktDrfHRFFYw2wn7suH8Y=;
        b=XiqGzZI7EfBEwS+lb4x3ODIiZV+HxH54qY+U9PHVGCKyBvfeUymnrvlt6EA1H83hl8
         CifsFu0gHEkEVjKPHqzTAUFEasuiR95WhNvz9u2xIRJaIiw+Iw1LZVaeBCrkb+XUIMCy
         YmiEVmkfVbC8IRc4yxThmFxKZAhQdKKLOx22w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796082518; x=1796687318;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zVie4D0w76bbb1b4CHqChsyktDrfHRFFYw2wn7suH8Y=;
        b=Grt0DFa2usZAsWZSzlVAtjvzC7TjSiDXWEVc6KunVHxp8xUfWBqFNTWOg2JV1C2HAE
         HxMBK0g2q8aCgi+il8fMQo2a7xcps+C7ksHBVf6vB4af0ZqclyTDOdTDDvGkASJrFwK1
         EZyXpBOHGB1yFmpI6hv1pM5GUYy/pN0Lc75O0G4hTu84pWK6EuWcU+ox7cnEo94+L3bc
         F0KoBV7AxZ4CVLy0gJEXGJaoiV5lo2pOpj77tBjE6zsfYHGSzky0xz8V9L30eYOqo+Jm
         Xo8easUkSMVZf+lOoCQ3pJsEsLUgaXMqOYrwHJlhZjs/9eU1HTXcPV3DvzIp8wVEDzUS
         ooEQ==
X-Forwarded-Encrypted: i=1; AL+hErGR8iwbUbzMbzNOmJU7Qf7rBvc5qN8IllNw/MMKrVgNVBX/g0OkusF+kdadhZyRy7O6ObMV630vyiqYq6o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/WpsaMZB9pKlMNRyIfo+zaEybNMpnUwC1YTeie0X4bBIcivRn
	um24+U0z1SQ5ChhUvBGHotsFk4sJBtAenO1RviTbzDYiv47+rlooCI2IX4qopU46IHskGyDjVFs
	Zln9fof0N
X-Gm-Gg: AZFdTZfdQ55t4kU/g/M+7G+wwtJurCK7V1pNvE/HEKPrGaOAdOFvNBfYn+kX608X9EQ
	nCFfiOlBp1BLQVAHYdIsPGph4r4hxbJOQwmkH0um4C+FDS55MiOuNCnd6E3lxyt4GBcdnx9RE1D
	NhEtawlMjk3x+YeAhnGZF6Cg5R2WWHwdSlJFGf/cwr18VcD7IpGg6zXEOIexuXZVwEupqb1pbaH
	uepLyqk7oRiFXyfJ2P51Kunze+WtOBCCIjBai0XxvsBQiYH+P/QlQFHWcYxnITffCHB3Usailxn
	hrQw5ZmG9wTNJGVsxrKfNTo1eQaCl20Q0bUyYXz8P+5//3+6i8+ymBvehTyfF4xyNH8q0nFlDa8
	TKRHkIjgPbui+FCzPdvkiL5vy3l+mGk/NXHXLgnactaqKfYGdwAL/qgcQkeeDYh5eH4RWuzu4ZO
	4IlJmypWvk+BWmC8hHip+3mOetjbUFSNZdPNbUn+xR4HCRFdRxzGatlJe7TFrth14F31Vl8RqKI
	ChBkUgccxxIsYmIxpeU1ZiEZXUClY6yS3+rYj5I33Db7q+f3zxhgcOYZudWAN8UGh7Wb6G5YTfv
	iv5eH//UdPnx30ac/22KwKs/Fa4zf9KRbTniuDfova8ILudaDeDhWMku3m3TK+2/z/Uy
X-Received: by 2002:a05:6402:c70c:20b0:6bb:9224:d504 with SMTP id 4fb4d7f45d1cf-6bb9224d6a8mr6571852a12.8.1796082517765;
        Mon, 30 Nov 2026 15:48:37 -0800 (PST)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com. [209.85.221.43])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e77d8sm14313652a12.14.2026.11.30.15.48.36
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 15:48:36 -0800 (PST)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a357b1c649so6350026f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:48:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHpyTzbVEzCBOh+SanFABJ+694zWEZ6yDdVmD9PgjBoc6UhiuF/I6eVz3VLzf0UBp/JQ4Do/MVEwQ7J+S0=@vger.kernel.org
X-Received: by 2002:a5d:59c4:0:b0:4c7:d25a:640f with SMTP id
 ffacd0b85a97d-4c7d269a71bmr6384023f8f.17.1796082516081; Mon, 30 Nov 2026
 15:48:36 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127183624.3341010-1-lee@kernel.org> <20261127183624.3341010-2-lee@kernel.org>
In-Reply-To: <20261127183624.3341010-2-lee@kernel.org>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 30 Nov 2026 15:48:24 -0800
X-Gmail-Original-Message-ID: <CAD=FV=VH3ZDiPkWDEgXcwJzFha_PFs6Od_Q1LyfvggiTBcSntg@mail.gmail.com>
X-Gm-Features: Aa3M54oCnzsrm-Q4yvvqj-uQhkMn_ditEhm2qX5QpLn4MNyLpW0TGBK1nh7pxik
Message-ID: <CAD=FV=VH3ZDiPkWDEgXcwJzFha_PFs6Od_Q1LyfvggiTBcSntg@mail.gmail.com>
Subject: Re: [PATCH 1/8] regulator: core: Defer supply cleanup and unregister
 event forwarding on error
To: Lee Jones <lee@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Oleksij Rempel <o.rempel@pengutronix.de>, =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Fri, Nov 27, 2026 at 10:36=E2=80=AFAM Lee Jones <lee@kernel.org> wrote:
>
> When enabling rdev->supply fails in set_machine_constraints(), the error
> path calls _regulator_put(rdev->supply) without holding
> regulator_list_mutex and clears rdev->supply to NULL.  Neither
> regulator_register() nor regulator_resolve_supply() holds
> regulator_list_mutex here, and when called from
> regulator_resolve_supply() under regulator_lock_dependent(), clearing
> rdev->supply prevents regulator_unlock_dependent() from unlocking the
> supply chain and skips unregister_regulator_event_forwarding().
>
> In addition, the wash error label in regulator_register() releases
> rdev->supply and drops the device reference without calling
> unregister_regulator_event_forwarding(), leaving a dangling notifier on
> the supply chain after rdev is freed.

Are these two fixes somehow related to each other? As far as I can
tell, these are two independent fixes and really shouldn't be in the
same patch.

My AI seems to agree. It suggests:

> Splitting into two commits (first fixing wash: with Fixes: 433e294c3c5b, =
then fixing set_machine_constraints() with Fixes: 05f224ca6693 and Fixes: 8=
d38423d9dea) would let each fix target its relevant stable branches cleanly=
 without introducing an intermediate regression.

I'll also note that as of 05f224ca6693, the code looked pretty
different. I guess that commit still contained a bug, but the fix will
look different from the fix on ToT.


FWIW, my AI also noted a nit:

After removing the call in set_machine_constraints(), regulator_put()
(:2696) is the sole remaining caller of _regulator_put() (:2665), so
static void _regulator_put(struct regulator *regulator); at :118 is
now unused. Fine to leave as-is to keep a stable fix minimal, or drop
if doing a cleanup.


-Doug
