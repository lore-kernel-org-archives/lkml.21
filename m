Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665717;
	b=deN33B7E8u7XZKAnbQPWXs7r3tbi9YdoNfa6mL/D6IDDNUJhbi0dqUGjMv3RPWuhObzt
	 IyTQtx+oGyRHKb+MymyilqD9u4nq28oo888h4BxwihtzxUNbWRTSagVq7t4gbSQzbw9KQ
	 iD8hXM9BMGqnr8T4E+9q6roXvAP42Aj+rhRHYLXeTJgCkgExlEyWsqzH0oSD1MQ3KHQ+D
	 oeCsNvq5OEGAbFICOLCwbS3jzNCPas8Lr1G907W2KnU1IW5tIWS+/sBfJM+H3Inbo9256
	 8zV74xRvMocY4Bus8rseXZkVbq1KORFFRCPCAk0RGue9dm2gEEMRJiG3CJVgntYWocQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665717;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9/7+n2rDHkLXIQNas5fx0jIeBN+qiUtU5DO0falv8CU=;
	b=I/noYbGymItv5yLDKO+kSzy7yqG/yWZWWqgAB2A9V+3xEdWzbhgfGoDe4F2cIv1/vs3U
	 nuhK7GxZGdn72Hhk6KgVFfrWBii3/yQQv7SsLswtqPYGKSNJY5zc8qVanqUeVlDyfy01L
	 mAWO0x8e1os58wmLRx46akB4C3f/heWAHEhtNdcagdus7l4sAGrFHqOgqw1FM4GeBDsuI
	 EKvUkvEhjgX+ERlPQRFd9/tXcwK081zxDh0mVy9xF9+HYIkyGKz3LG2XXbyMSiFpzDKv+
	 b34nph3zsWzS5Y2Q9D+fiEhvVBTDUuLOByWt8VWoABNLA493Uul5BVR+Q0RSMoE3BDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJ7SJaD5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12CFB606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:48:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJ7SJaD5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EA151F00A06
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 17:48:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665716;
	bh=9/7+n2rDHkLXIQNas5fx0jIeBN+qiUtU5DO0falv8CU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OJ7SJaD5EC3myAfl2INCxe1+6X/FO4h0UzKcdvqmtWwsFbRvV+Fljo8/7wx/SHNIF
	 yWjmJOa3d47a/45bkndIwNIw61M6k1tFL8eiyln+8HfDgTaiB0VVA4sSMgvF+6YF69
	 mc8uDFbZXyLuEaLLxqDTOHM5SHVrdqc87oKpzdbjceZ/uOTX/07RtcCphYYDLfCkbZ
	 jbAZWo676ynKE5f+UxuTD0LLFcKmCLpmN6dthZL4seoQbNcqas2jZ+GwBEyHDBH16l
	 5vshsw80oMTTOkB7V94tFmT0tA6SoET2s0K2Wj/isnFHNw1GywmCm7gfVQwzZ2DyYb
	 B0bdJaFzpKpuw==
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so4431601a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 09:48:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFAmvFmSwUg8CjKy2iD6nY/UdRLU/fBr7L6AqFCJFjvZolj7LwYLrdpYS5nL2MJ8Ljg+AMPMM2rkHb0aWQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpb5DVHhkU51iISlcZFdcleY4P+FE/MJ+ZIzmQHykImnQAIcM+
	5VNh0WVUex9V/1NDjzJSfD8PaS2L3VMAmA+FAig23eFzbSVfVS9LXak269OgtwYHD8jbp5mYADp
	hGUFXsRMklUpRBS26VuNEme3/nkkX3Q==
X-Received: by 2002:a05:6402:4593:b0:6ba:a79a:348 with SMTP id
 4fb4d7f45d1cf-6bcc213f1bemr5938573a12.28.1796665715288; Mon, 07 Dec 2026
 09:48:35 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261121-t8122-smc-dt-v1-0-898f3f5d6228@gmail.com> <179633215469.35928.14067100508861678749.b4-ty@b4>
In-Reply-To: <179633215469.35928.14067100508861678749.b4-ty@b4>
From: Rob Herring <robh@kernel.org>
Date: Mon, 7 Dec 2026 11:48:24 -0600
X-Gmail-Original-Message-ID: <CAL_Jsq+P0bvckEWCTXbKmPw4gokOJQHm_OG0wiLzTGS_ChC8vA@mail.gmail.com>
X-Gm-Features: Aa3M54pWV1tiC2UEo3wc_JtxQ6Wzc6xlWk95bpQUXP5FET0abpI3DNzOM1eQz0E
Message-ID: <CAL_Jsq+P0bvckEWCTXbKmPw4gokOJQHm_OG0wiLzTGS_ChC8vA@mail.gmail.com>
Subject: Re: (subset) [PATCH 0/4] arm64: dts: apple: t8122: Add SMC and NUB
 SPMI device tree nodes
To: Sven Peter <sven@kernel.org>
Cc: Janne Grunau <j@jannau.net>, Neal Gompa <neal@gompa.dev>, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Sasha Finkelstein <k@chaosmail.tech>, Lee Jones <lee@kernel.org>, 
	Michael Reeves <michael.reeves077@gmail.com>, asahi@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, mfd@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 3:10=E2=80=AFPM Sven Peter <sven@kernel.org> wrote:
>
> On Sat, 21 Nov 2026 08:34:14 +0000, Michael Reeves wrote:
> > This series adds the System Management Controller and its NUB SPMI
> > bindings and device tree nodes for the Apple M3 (T8122) SoC.
> >
> > The SMC node includes its ASC mailbox, GPIO, hwmon, reboot, and RTC
> > child nodes.
> >
> > It is based off apple-soc/dt-7.5.
> >
> > [...]
>
> Applied to git@github.com:AsahiLinux/linux.git (apple-soc/dt-7.5), thanks=
!
>
> [3/4] arm64: dts: apple: t8122: Add NUB SPMI controller and PMIC
>       https://github.com/AsahiLinux/linux/commit/ab8224429ddd
> [4/4] arm64: dts: apple: t8122: Add SMC and its mailbox
>       https://github.com/AsahiLinux/linux/commit/ffbcfb46cc0e

Are you going to pick up the SPMI binding change too? Now getting
warnings in next.

Rob
