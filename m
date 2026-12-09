Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821484;
	b=n5DeVysmFGBtdZuFcWD8xYdYapk6USmFqwQILSC0es41/T3STfYKmcgJ+X3zgnfFZ/ZK
	 V8kDqgJtkhfEGe7X2i6hzJCqo7sGNBiYr60ldlHgoLKbMLMxqbXwMqyHGyH+Wh8A233z9
	 ZjFzgs8kMGLe7pM8FKd1jAUKOCfzm3NbUCX/B0Fg0dJNhTZpsFz2Zstq9GBOvj+0sCNpQ
	 fmQhBkOmrNyFbKpRvwKvMGTaclAwhISDlXMIqVasAeXJamz9oUzwg2zeOd018930zEQxS
	 a1FKlyT3c1jlkHU9dTFLglhTgtDZG0aEv5Lz5i85vsl8mhkags6k7AnO822HRkgSMlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821484;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wAy+dMsEPq1UUTtfbJjcwoldDutLpbVIvIvORwg9LXE=;
	b=q0TIafmZJAvv1dowWNbPbt6mRh1/IvhXast0YJNhdx2Oq/9fjUcukdGyaAtTrc9a+X6a
	 t7JE6ZGZIajTCsXmywdAfU68yc3ofHrZxlFXQp+vHBSyy+yJxpNf3t2x8sDcYVD8nFgrJ
	 kTtrEbCHPKx9pNTAiRQg5m0cHvv+kdFp7eeFud0uWCuRZ0dwKKxA/4QQsvkVSqthlqnt2
	 oWxJ0n1S0C5iCUCH+1HxMcSDgQWXUqtXWtg4ZR8h8Wpl4vHk8LCwCk+LPTt9trLLBdBrp
	 TLM5AYU60+Z4pyFUKi1fvEn2qvguVnb1B7JIOsJ/aI1n0QjutQWJCRfyOhFVtjRdsYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E405F606A335
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E405F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-921d2f3d65dso10351416d6.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:04:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821483; x=1797426283;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wAy+dMsEPq1UUTtfbJjcwoldDutLpbVIvIvORwg9LXE=;
        b=Htqv/ijddFi6obEN9bG5x9HgmxNU9v16lEe57PuRwuQYEtfY8bpXW3td6YWqAJLQWm
         f2AgEnecjold1UFAMFaF8sfDkYdq0c10z1bKG03IE8nqoye1IEkRrnJzFgs4EmXQntN5
         2A+itffevPKl+eBl+KfOFqZCmKXYhVQNIrIUK+t6eUkOWIt6L4a4cB739jN7+amyxGPx
         LxmjdRstdfSzuFgLpRJUTQ1ns8NyaEMs49oKfqaOpyC2dP5afddNK6QAOW8o1laG0mfk
         IlKclCthS5cE6EPWEqDDTRbtKPRDY9IATo14szqUtP82UPiseukhV9gRnv9KhsA3xQ5z
         +dtA==
X-Forwarded-Encrypted: i=1; AL+hErHBM9A8n4t5QFPE8FmMwuZIxhiXmsdR+h+f2JuH5dmHhAiHviAnWAPdHvxtRRzTxpAp3FGC0MZDf7pB4WU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHm8j2PnN6FlbWz92Y01q/UQFPiXEJxKd0ZeV3v+DMi/xiL/6E9
	31GB9HVwUC3O2Y5m9+5pgUydlpuzigdQLeyUt2uwXZnEyBl7Klj/e1WwovCJaE2x
X-Gm-Gg: AZFdTZdNNOWv+kfQVPVlthjUy82cZ34WKkJZP9dkzRv2ITMYZyhTiYq/PQv0zpJnE14
	tHi2oQzC/w24JmFzb+5yo+dCIWkzAUrKu5ThNCeZB6D7G+orXtxuOTtpJe1PWUQ9tBTOmbi8Scg
	x97jDX5KqlQtW6ZTbgswgZPvI68viNjP59Av6jePS+mdVei9W3jeZ1Ouf+bNaCBRacNpvv3/U41
	Eh3xKN7SyxVUlpGKfwe4IJHXuwydj7/MKiK+2sdc1KckCZdQq7sj321rr+0yoDz7rMc6ZSL6ywR
	5/DIcctl0mXI9a3GlUf4BH8iKLmx5jNLpFvNBzohxg/PVHaViiAZZhetJBFwtWv2RoBrT7lhkix
	2TWkQHVsTvCcm1EcgVrprcmIeKgCD+9KjZAtHBacjkl+H9e6xZL1+1SsfQL7BAD57DkwCbvHTI8
	WAxlM3gZkH/Ev0sv5CxvRNZ30rivA6YNYtsqtGWoe8fpD6OpSrDiVC3+vFb4W5YWpS3PDc7j3mB
	h64DNJ6mu4UENJdFP9tdxC3skBHmmP9MEEwYcLDAQo6vdSUjN7YeWlIoCV/VZOOQK6PgWT5tfOh
	VpS2rycbog9IlLpDxVB7rP7DnOkJqLKgZ1NRiS60S2a64s0APPvQCQgpUU1KLzSdMw==
X-Received: by 2002:a05:6214:5d8f:b0:921:dfc3:65e4 with SMTP id 6a1803df08f44-923c35ef880mr37088386d6.2.1796821481407;
        Wed, 09 Dec 2026 05:04:41 -0800 (PST)
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com. [209.85.219.41])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c314327csm17409526d6.17.2026.12.09.05.04.41
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 05:04:41 -0800 (PST)
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-92134c4592dso10466836d6.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 05:04:41 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEMFJXfA1TrFWW3DWpCxQSVvWryWFlR6SYl11kwIshemgVxEpsEPIt72DzPNQBA5NrxY9npsYimTkIGEDI=@vger.kernel.org
X-Received: by 2002:a05:6102:3f45:b0:7da:c675:10cc with SMTP id
 ada2fe7eead31-7db48ef7712mr975112137.21.1796820993160; Wed, 09 Dec 2026
 04:56:33 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com> <20261209-fw-devlink-nexus-ready-v4-1-f3b591e01f1e@toradex.com>
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-1-f3b591e01f1e@toradex.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 9 Dec 2026 13:56:20 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXzgmdZMK7GS6YgHzh8q4mC5kGWdotdBW3WUQ0Q_cA=Ew@mail.gmail.com>
X-Gm-Features: Aa3M54qlwGMJjKlpCYmrEHPeh4yGyZSmjW_rYIJafgrsKMH1BaZDdHc4eJKJFrU
Message-ID: <CAMuHMdXzgmdZMK7GS6YgHzh8q4mC5kGWdotdBW3WUQ0Q_cA=Ew@mail.gmail.com>
Subject: Re: [PATCH v4 1/8] of: base: Fix stack overflow in of_parse_phandle_with_args_map()
To: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	"Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>, Frank Li <Frank.li@oss.nxp.com>, 
	Kieran Bingham <kieran.bingham@ideasonboard.com>, 
	Pengutronix Kernel Team <kernel@pengutronix.de>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney@redhat.com>, Linus Walleij <linusw@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>, 
	Herve Codina <herve.codina@bootlin.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Leonardo Costa <leonardo.costa@toradex.com>, Frieder Schrempf <frieder.schrempf@kontron.de>, 
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-pwm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, 9 Dec 2026 at 11:24, Ernest Van Hoecke
<ernestvanhoecke@gmail.com> wrote:
> From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
>
> of_parse_phandle_with_args_map() reads the #<stem>-cells property of the
> provider referenced by the consumer into list_size. It then copies that
> many cells of the consumer's specifier from out_args->args[] into the
> on-stack initial_match_array[]. Both arrays hold MAX_PHANDLE_ARGS cells,
> but list_size is never checked against that limit. A malformed
> Devicetree with a larger cell count therefore makes the copy read past
> out_args->args[] and write past initial_match_array[].
>
> Reject a cell count larger than initial_match_array[], as is already
> done for each provider selected by a <stem>-map entry.
>
> A plain reference to such a provider, without a map, now also fails.
> Previously it succeeded with the specifier truncated to MAX_PHANDLE_ARGS
> cells by __of_parse_phandle_with_args().
>
> Fixes: bd6f2fd5a1d5 ("of: Support parsing phandle argument lists through =
a nexus node")
> Suggested-by: Uwe Kleine-K=C3=B6nig <u.kleine-koenig@baylibre.com>
> Link: https://lore.kernel.org/all/aq1CSswlo57jZpMH@monoceros/
> Cc: stable@vger.kernel.org
> Reviewed-by: Saravana Kannan <saravanak@kernel.org>
> Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                        Geert

--=20
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k=
.org

In personal conversations with technical people, I call myself a hacker. Bu=
t
when I'm talking to journalists I just say "programmer" or something like t=
hat.
                                -- Linus Torvalds
