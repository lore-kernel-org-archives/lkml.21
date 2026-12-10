Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906878;
	b=Z0rNQp85jA/k8vJ64D7fkP3UOOfXSq+wboLPVe3vDbrKWl5W7R4qhH/h2X/nw6UZ1QSm
	 EHsR89nY0P38wW61JPB/mQYPypySOVWJ/Fra1ntsdp1o2LtyjW3GOJ3Bg+Q38he5jp7OU
	 M6MDqV/kn9KolCB1N5f0S0NeT9H6r0s7IUKK4dDBP9fB0wNk7Zds4F494wHzc4Nvktk7C
	 kJT+A55EdY5I3iQvxSl+MPFfiVsNWTEe5EiWl9vd+tcCYecqj01OObMea5Q+NhZhESF/4
	 noAsKoM40jA7+j937rCNmJ8CrkvE1pj9zr2e8vJI7lHsPfQzVcsk79E1MRMypGXc7kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906878;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FBMrW8ZUl9ML8p4H59rncX5nu5+8wMs0+ly/3JIWLx0=;
	b=RF+LpvmLYqTY6zqF/sHRsVBB7qD/UK0qI4xRXCa8BrJ5TGrjxJCa9NuCmq5Rdk0QiaLo
	 I8nz1aunBOm2bwDBZpl8xczNE5jDA2qqAn0spoUCtrS6MYSabsarcywzxVTt4fzaPbX+8
	 Wi30kBktLiRuwhdH4JpwStFd2uQ1vwvfbAHTbN3NLJnq04b1mWfDv5ZWOzCeeJ5yt+7GR
	 PwvbRUidQJWHmjuwx5g7v/m2Ys671EXMQhtP8scxKwsj/ZNw/tHJOsVoPyhAPGocOYfSF
	 gkhMgQTDSEyWc71ZE/4fWa47whceWEBfvx90RNxa6KvE1Ho5AGbMsSCFqgYBg4YsO7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AjAX28Oa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99596606A33C
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AjAX28Oa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2A691F00A1C
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:47:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906878;
	bh=FBMrW8ZUl9ML8p4H59rncX5nu5+8wMs0+ly/3JIWLx0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AjAX28OaUohQR1LyOMinfZyJfUiM9mB9OSRWFf5gLClY9pRHuQiJsHvJdhXc4j/Q5
	 7uO7EbPXqkUeZJ+Zd6bcwlZfqeL9nnmnKSDG3MSP1wc0vTaWUO+ddF9Uo7RoFMsD4b
	 4imkrY5DGr0xapU8kKOq1vHWEmPynzoHggq0XR0Rsp/LqJSSGWXTFf68rlvKB69jbM
	 t5N9QHj9NVm13SSpQZ1+rUpx+tQIek/pVgYnLqpLn6ivfDr/wfURRDOLMFtk6rTS01
	 sNafGl9GoUDm51zpJ9QOKq1azMubqetjJtF/pw2aJnBkvOAdH6NMLrNQbGmcG+sp1M
	 Gs7jkkjPNYIgA==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3a2facce9so1359018e87.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:47:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGzgUQdEd75wrkNch8h3HW/GvzOxQfV4aNJ6WIkN66daQ2Qn7uUYAa67/OcCUZVhMDOpbEXqHpYGGxmaxE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcv3Kn6ym+3v6vtxVBB1ty+Ft3h2GmwgZdDlFHTO87L8njEc+S
	tEFY+lZ1598sJ7eHWYZqgVoVpoPFBF/ys8OHUqvllvt+d/zHH2fTgWODKOu2iOFzw8vnnQFkj0X
	KjIdtHE3lTPJH0Kga6C1svb4NAJTZ3QA=
X-Received: by 2002:a05:6512:31cf:b0:5c3:9936:bab2 with SMTP id
 2adb3069b0e04-5c3b4ca7eabmr1345612e87.62.1796906876708; Thu, 10 Dec 2026
 04:47:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204140732.31223-1-jszhang@kernel.org> <20261204140732.31223-3-jszhang@kernel.org>
In-Reply-To: <20261204140732.31223-3-jszhang@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 13:47:44 +0100
X-Gmail-Original-Message-ID: <CAD++jLknqmhXjSGjBRGoMGODP7vf8PE+pb-VeAV2XFBvH9Bc3g@mail.gmail.com>
X-Gm-Features: Aa3M54q0NZJtIHDXPkOvyFaJgS4zjwKgxPxev42xsR5PmjktEqIQQLIe3Zn9HGU
Message-ID: <CAD++jLknqmhXjSGjBRGoMGODP7vf8PE+pb-VeAV2XFBvH9Bc3g@mail.gmail.com>
Subject: Re: [PATCH v4 02/13] pinctrl: berlin: use u16 instead of u8 for the offset
To: Jisheng Zhang <jszhang@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Lee Jones <lee@kernel.org>, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, mfd@lists.linux.dev, 
	Richard GENOUD <richard.genoud@posteo.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:28=E2=80=AFPM Jisheng Zhang <jszhang@kernel.org> w=
rote:

> The u8 may not be enough for newer Synaptics SoCs.
>
> Signed-off-by: Jisheng Zhang <jszhang@kernel.org>

Patch applied to the pinctrl tree.

Yours,
Linus Walleij
