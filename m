Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796438937;
	b=OUSP7qLsmTHY6KBQu/zFuN7d7fdlzuTuo/pcLB+rkP5Z4ycqvxf5kovixKzvnqRiilHP
	 P/LCi2TEqEDiYFjFUgd+TUaO1+JNB3RRz8sHfBqk4U+Lxb1MXUDtVHJDnhS6Jz7VHM7PB
	 PWH+2Djs+0R4/Dmq0Mi4VGhSR4jV0gYuaNDWQD8EYIc7T81HkfC8enGePd3OvV7nNPLNE
	 WXNq3qmIgrSP0WCDbCXcif0U5/eqA4dENrnUi8XNlyL/BMtLAqCPuycUb103ViwvAgoCy
	 Io5bvndluaw+zbGl+qHZfVSJfpfh9llmyVZNq3/jtorzPEQyLFrFLYcEMLDnQYVz+Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796438937;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NzIzGLJmraYcBmzowjkIvW4QA1VcpD0is42abqu1UZQ=;
	b=amMorrryH3RQmyAF5dixaJ4XfepSbouNRUFuArrLk/PoN5Y+isoynlTa2Rlz7id6f+Na
	 hfv6KiIiuWwCY9lvi5aVZADkzj7wGZgPenIPpLJ/9SHEZOrZAhPAaK2FNGKW2/V81UVIX
	 j9BeyXhAqyI49wAt/89qp3AujBQMAhZhDrQOE8wDhTQa6E0ZAVIdeN9NAvXTMw1g9pN27
	 NockhoJwgI/8d18anMEUMHF9TL6MAT9GK6Fm4O22AOMTvGt4wIoOV1/LbZUXvViIQHNy1
	 cJpC4dQFI8g5IzctTjUJNAMqWF8sDhnD3zhddngmDIpfPmeeBPM9y1FvSnOiEnrDmSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDr3jP3g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93FFC606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 02:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDr3jP3g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E7781F00A12
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 02:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796438937;
	bh=NzIzGLJmraYcBmzowjkIvW4QA1VcpD0is42abqu1UZQ=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fDr3jP3gu96b0WlEQwUt+nrpSXZBDCq9cpOHwV5jiJruXuyD1AOp+0w9Cf1HN9ytN
	 W13jRhLAbspaAGy8CYN72f0XqofkI2H+KlMiDQ4TfpbjBsRmvmCnDB4pHrnkgPQxUY
	 GAMgg5Spn8tPzDPCv6J893gPUFeoIJ8h/ExNHqFR08rQO09zQKEtxqbBf6mhkY6AQc
	 n76aoasCLMusv73fC9Oa0T2cEPHBy9wBf27afnn0WHL+CVyRnr4fBSwirOls5Ce2ed
	 m3hQRuikDP9GbFf12tKupPdGjEBwYJTlrMoiMRJUJwodJwoybZLjm2LxI2XXfgXdmL
	 WLGiFM3aZuXlw==
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso1939951a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 18:48:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEVYOdCIa6uW2tUMv2bHa5TWUM02M+TpzgLmagFYuzj/XRuVZC5TCO93HuxitN0q4xQfYVOr0crQi/nPmQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEo23ZOggWTNakRt86qUGzmQJ3NVghMcMEhLa1IrIDNSzG/q1Y7
	cV4NzrUR7t8ezgFao9GR5+QMFYfROIdor/JfS9zrHdeq5VgZ8UsFiNaWzLl3bAVtpg3ErNJA5za
	xj4QVIdrqMSyQv+e6TGn/Pc0fA+AEphc=
X-Received: by 2002:a05:6402:510f:b0:6b4:2aa6:2bf7 with SMTP id
 4fb4d7f45d1cf-6bcc1f2cf42mr2403591a12.17.1796438935871; Fri, 04 Dec 2026
 18:48:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ksmbd-compare-user-passkey.20261204@iiitd.ac.in>
 <20261204151451.3533017-1-piyus@iiitd.ac.in> <20261204191617.574966-1-icb@fastmail.org>
In-Reply-To: <20261204191617.574966-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 5 Dec 2026 11:48:43 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8_4kSmG772cEe4+zBQybFza_--AkN_hT=DmL5=39pTdQ@mail.gmail.com>
X-Gm-Features: Aa3M54q-4clOj5utK_Pm0Fq_BQVZhoSurLvLlyaIQqRHd26nDHLDx-Q9Ltm47xk
Message-ID: <CAKYAXd8_4kSmG772cEe4+zBQybFza_--AkN_hT=DmL5=39pTdQ@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: compare the passkey lengths in ksmbd_compare_user()
To: Ian Bridges <icb@fastmail.org>
Cc: piyus@iiitd.ac.in, linux-cifs@vger.kernel.org, senozhatsky@chromium.org, 
	tom@talpey.com, chenxiaosong@chenxiaosong.com, linux-kernel@vger.kernel.org, 
	kapil@presceralabs.ai
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 4:16=E2=80=AFAM Ian Bridges <icb@fastmail.org> wrote=
:
>
> The size check makes the compare safe for every caller, including
> ksmbd_krb5_authenticate(). destroy_previous_session() already checks
> the passkey sizes the same way before its own memcmp(). A later
> cleanup could have it call ksmbd_compare_user() instead.
>
> Reviewed-by: Ian Bridges <icb@fastmail.org>
Applied it to #ksmbd-for-next.
Thanks!
