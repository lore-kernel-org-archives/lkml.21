Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150241;
	b=CE0HjbLKIK/VC9zzwJ/sGaB7BUYyH0b0O3Lc0H44XDcjVmvGrbacTCF2oLtmGWFpw63M
	 OJQxcYsrRZ7gvnpTm2QGYYs53ScTKoUQfhMroBVuzBztKdTk0tBvF3zMC3MpB1zFkLUtM
	 HVA6ISE/WWWF1OmxLJZoFFBbeP89ScpBISuV8R4SGVWWJ6CuUYw0TNRIBKONGKl5Fb1K/
	 AarJzleLEQJcihG9+2rfhtVu3NCozrZZDP9Pi0CNdylN2eDq0OnkI403jH6gTkvEF4kH2
	 R0cUtBRYIMcA1IUlIXMavR+A2/n7XGINiI0a9XscU7mSwanXI1qNNzgaDF3QizczThA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150241;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VnVhSrn2cIKq2VIfAU7YPXo5WkPFgVhVEdqRJGKSlUk=;
	b=wZFHzBpMVF6elpM/eqshu2EcXt67cV6uCU5x+o64/KVkLtveCFvFo9pcQFLFfmM+gYbV
	 A+XH2rmBqY194EMTQloZfaS2SB6OZNORoabAs/CvMl9ySuD3OQ3Pd0xGDtHwpvlK8aLWw
	 9yFsjyVDboWTS+yKmXGzXHU+h474Uk9aRayGDp7/V03FLmfOe/pJ9eGSgdNrhGHt6NvIg
	 VB2OMj/86JkLg8DH+H/y5HfUgR1Flu+nVhr1MuxvU+cu1dHxbQrD1zknbCbUdKOgk2bKV
	 6w0pE4g3/GUTUl4THW5FRtFfoRMWM/kTnaEl53fCfKbjxQNqpkB3YFGtqHLUMBzWcGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqwvqIvJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD83606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:37:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqwvqIvJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B89DA1F00919
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:37:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796150240;
	bh=VnVhSrn2cIKq2VIfAU7YPXo5WkPFgVhVEdqRJGKSlUk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MqwvqIvJPdteDyNzvN/EdH2z9WZWy7D//VGE3T+y54W4r/5U9sdjYc3shXI6a+8O/
	 7kFu7BpQ5XmO3FnYgu0OXOvr/ov3Qxk7810YKak/SIohJFZWNbDSpikGYMa5XVDwRm
	 Qd5ffBtQftZB1zpcUIhvrwmiOyqHCiL9cVDl6qfbtX+9kpwMgm3CM3yevsjGKKq9yX
	 BJnzU5C7Nfa8Imsf5PozMNJoC40ygmtk8S69+EaXqVMmV3zXdwk0LnV69e6LYcCl7s
	 ZUbUseEwmyGo+lyJv5B8A+SslWQDdKqmTO0soZPs5zOXtz4wqEpg1IgoK4BbX9lA7x
	 iE4TyEh8mN2qg==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c158c4c15fso13796959e87.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:37:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGLx6NLPzVR/juHkb6Wmsea4Oqr2VGEsmu1N58KDj2Kg8l6gIGjcTL0bXCqQNpX3zLDYNHiRZLTIAixCCQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+W0cnuNCsrlIe/BUqBbhsuw6e9vI0dYt1PHcXklLX0wohrTcyY
	8keKVsXMyAx/QRmufrNCE32EfLJG2Bg8bobg+UZPl+bQOwl3L47UohZbSNWje24ehjukE1TdqI7
	3VuJ2/q8CjBhUmlFt+wYGWnMnzFR2YBw=
X-Received: by 2002:a05:6512:8391:b0:5c3:17b7:62cb with SMTP id
 2adb3069b0e04-5c317b76356mr4618548e87.34.1796150239570; Tue, 01 Dec 2026
 10:37:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126214433.38317-1-artem122novak@gmail.com> <20261126214433.38317-5-artem122novak@gmail.com>
In-Reply-To: <20261126214433.38317-5-artem122novak@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 19:37:06 +0100
X-Gmail-Original-Message-ID: <CAD++jLnD=uzq83w+x4CvY=1YwvnJZyqghFRxRLd0wyyBkAiK2Q@mail.gmail.com>
X-Gm-Features: Aa3M54rAb1g627omP3sMFAU1aBGZupt-ZZwwzBkMCFYG3CafQusgcGQ6Ec9EMDg
Message-ID: <CAD++jLnD=uzq83w+x4CvY=1YwvnJZyqghFRxRLd0wyyBkAiK2Q@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] ata: sata_gemini: add missing newlines to error messages
To: Artem Novak <artem122novak@gmail.com>
Cc: dlemoal@kernel.org, cassel@kernel.org, linus.walleij@linaro.org, 
	viresh.kumar@linaro.org, linux-ide@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 10:44=E2=80=AFPM Artem Novak <artem122novak@gmail.c=
om> wrote:

> Terminate the SATA clock lookup error messages with newlines
> to keep kernel log messages properly separated.
>
> Signed-off-by: Artem Novak <artem122novak@gmail.com>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
