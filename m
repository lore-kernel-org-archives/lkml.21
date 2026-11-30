Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073918;
	b=20oTK2iFcl7sav4sON09KH45icIk+a6tMAnhvEjelOQFtVFX2Wbs1fu5oZM7c3Mt0hR7
	 88nOxgX9WWH9hDjD28IqdrXHWL5Qz74vJgnGPQdmwJqsGleNpFBRf3EviNPBjiCJDClCJ
	 XxQmrx9Weu1Uh7LdfvUKRfLN/bvwZeeJYp7JKyQ0VrYIq3bAIMT8N4LuafI15ov+59J5d
	 sfFGm8WNAQ2FVjmS6IqB24ljO4Ros36D/RLC0WN1FLAFLq8niMKzALRJC52RFi0SLy62s
	 rub9J3tOUSnst9gyQ0jwP+kh2DLaV7VOpHEYTx0rR8Bvu26LQJ6br39pMaVzR2TmJww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073918;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mj1oX/TiOobMNlNWdLlXyOZEdC0KbSHh3rEf/ghTiXU=;
	b=O4D7wFI7V5fp+yPTEL8VbaMlcscbOu/BJKhwtmoirte4I7a24KLrghaFnjnC2zd87U1J
	 Fazf4plTMQClUUfA3Yel+oj6bgtjZlRzo15musWC+94ellOFMJ3RqLzgPWN/ETiw8f4pa
	 XUYbeGC419SI+6WY/5hvVlTwvMNBEyn/zzLyyamA+e1jnqzuoz2bJpCoomQ4AkGPZ3oVO
	 lPIxZKtHjWxl7ssESE1squJlXOFTdm7z2ymp+js0T+H0HL/7z0DJ/PwmdyBjmDIOKDZrf
	 tNcWP3zWwOrbnrmH6v+/sP1Sg0dWw02nNjqKuEJH49m+BnYf866OsftNoJ2zRMVStcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUO8Af+C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18262606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YUO8Af+C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 498DA1F00932
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:25:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796073917;
	bh=mj1oX/TiOobMNlNWdLlXyOZEdC0KbSHh3rEf/ghTiXU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YUO8Af+COyCa32Vf41efNg8wNIcoY9zy3yxbw10Khtzi9Zwt32ugHi62x4Ay/98Rz
	 KrtAGy3xiGs6WBdaEXQlFvDNz6Dll1nGEUUAtBBIJd0HLwixFGTuZ9YqySTS+DJ52e
	 txpRtu0qbSMSauLmwYUaZUaM3oGhSzQOvAxBMOihFnlVihB8+vbq8wPjNIqvtw5Ri2
	 +koZ31a6xLrhZpALu5sKeYmjUU9sSuEDRThK4mUdgV71Wi08sv9EKJVrYN9AhYJ5ly
	 6WlkKigmtvDa9pdBtOX7taZJmZrfLZ9NzAshsFqZKdVjv4BEwCFUE74uBScFCdpmBw
	 YN1AzR6eTIcjg==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3ae0d0b9db2so103685961fa.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:25:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFad7iGUYj0jpiizect2RMBH5Wbfw0rTUFvq2CRwRC0ClmNcpsA7tnmN7pjhI4qejsxY4aDVVv7Ct1bV4A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lm631EGSJ/virPfjn1h6CCgoAEO1PUkJyvHpUR5tNhoLRLvPZ
	6ovqTDRA8sVtaSvhPXT4cwoA8XdxCYPxM1g1TcGvc4zlLcYSbSIOfRc+6HNv7AJ2mZT62bZl+vv
	ACNtrvX3gyY5X9V8IeYcTym70wQkvQFY=
X-Received: by 2002:a05:6512:39cf:b0:5c0:1796:686 with SMTP id
 2adb3069b0e04-5c1bc716f16mr11733216e87.4.1796073916049; Mon, 30 Nov 2026
 13:25:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023175710.19181-1-vikrantyadav4802@gmail.com>
In-Reply-To: <20261023175710.19181-1-vikrantyadav4802@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:25:04 +0100
X-Gmail-Original-Message-ID: <CAD++jLkqg-Ac_Mdj4gz93he8rhVE71U_AA_6HQ_h7qxUa7jFpg@mail.gmail.com>
X-Gm-Features: Aa3M54rb5gEvpxVZ4iT6I4Po-HIMIPK21CFT8anQR78Hc7rC-KFnMgrVLC6O7YU
Message-ID: <CAD++jLkqg-Ac_Mdj4gz93he8rhVE71U_AA_6HQ_h7qxUa7jFpg@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: airoha: fix bias readback in airoha_pinconf_get()
To: Vikrant Yadav <vikrantyadav4802@gmail.com>, John Crispin <john@phrozen.org>
Cc: lorenzo@kernel.org, linux-mediatek@lists.infradead.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Vikrankt,

On Fri, Oct 23, 2026 at 7:57=E2=80=AFPM Vikrant Yadav
<vikrantyadav4802@gmail.com> wrote:

> In airoha_pinconf_get(), the last branch of bias check
> "else if (pull_up || pull_down)", has no check on the requested
> parameter. It was meant to reject PIN_CONFIG_BIAS_DISABLE when a pull
> is enabled, but it also runs for PIN_CONFIG_BIAS_PULL_UP and
> PIN_CONFIG_BIAS_PULL_DOWN. When the pin really has that pull set, the
> earlier PULL_UP/PULL_DOWN checks do not reject it, so the execution
> reaches this branch, which returns -EINVAL. Reading back a pull-up or
> pull-down therefore always fails.
>
> Signed-off-by: Vikrant Yadav <vikrantyadav4802@gmail.com>

Patch applied, also looped in John if he has time to take a glance
at it if something would be off.

Yours,
Linus Walleij
