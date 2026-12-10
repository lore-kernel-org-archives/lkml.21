Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907652;
	b=SkjDdvaQZdlMlQ+08xzECU2S2OmcrX4EG1QAEshIHUBGB4X+/TcS9ntWG1HzZ6ugBCXI
	 762WgCag1VLWm/fp07PJA69uNa0A4XfPg3/qDytLE86hfSxMHksIOptSWD9cKF4ypvjFS
	 S3uFzinx1BUTSyQRYFLAXHi+OWeQDgkyzRyPM47t9goQTnPqJhoqqGhn5U3+2J2EU99kL
	 px5+ukBNNmKHZpvAdjZ2uGf+u6eRhu8k0Zq0eU3dCrV60/+GDaffTE9Ka0IpljqR6bOgz
	 CG780z/H+9hOcSc/mG+rskncYrVChSXRe+xHxywQJCoXy+9/rV0ohCSxH9LCdTUmu/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907652;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vtNSMhUq38aYrLOhcEwyBwhb7iRNoIotGAqQDWhMR+M=;
	b=2axkQdD/Q/TwzSLeFBDrf3Z1oqtz+xAiwVHkE7ENtpvpDTBk+7fgqSSnumwT/1NGS9pn
	 Zgc+W/p0znhOJRxh09387qzbESojKtpey6HWw5SQaaRouYiNDMfmYSZUMKoVFQbSSTdA7
	 u0UWjvP0gTHUN+FYzcyP5LSKv9/zE1wm/svcYkpznET4s7tw+a9kSZO61qJO2Rlc5PkEm
	 +DdWQ9pu9Z4h3HfgrWN2o9fdhzkDwYrtOkF90sc2LHklCXLQe2tN9VjfeEYltZGQrUyMj
	 R8ohGS0b+HKKIjrz7ZqcItV8eXpyWDy58h0R+U6cHXBoKt9/mlleIXTJM7A8lwq/xpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCoucLs0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42124606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:00:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCoucLs0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0ED9B1F00A1E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:00:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796907652;
	bh=vtNSMhUq38aYrLOhcEwyBwhb7iRNoIotGAqQDWhMR+M=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KCoucLs0FxCgMcoWWyQkaaJZsdQ6l0PK20PKfPUo3MRaqpngRJpuG5trXiXTxzhis
	 Uk0N6epPDki8QTAfkvnCBZn5lQ0qDn+UbhR8OTSxfJ7ow/KD9FpwpXRpJck1PQJSfQ
	 Sw5mmLpE8M+H/I0wlw4MS2ksBAz7IFcQcH8wDPe3h6ihx8RAnBQo1nMAM6r5fb5s62
	 +6eBlTEn1gKXxKZs/tSsHusRtaxaXqEuaJN4ifnC+4dJBs8WUG5ZmYYz4zG/aGmpFJ
	 +BqOgcsXOTHex6ar6786a9qN3V0zJkPpp7QRWQQoin16ONJ785HJ4lPzV8YzrRyvAO
	 Kih0otMse6Mkw==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so404368e87.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:00:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH95wGm+wDCm6dh4VLuTC5Ns0G0pDW4qSITR2NkVY9ADS8iyw9UHOUNKb0x3jbGxEW1KCgQhS7MW6NfRJg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJQOS6Ii8yoDXjUC+ZmK80cDO0H6iIjVZDFTPWVK8sIdqEMAuK
	Cv6XYu0sQS0ZAuoH9LWo5vJ2Mbzk8/z7cf6Kp7H/PrisoqkDGNdAg9pLIvDnrVlzkmin6c+A+O6
	lQGn0D7nN4y9xZsS+tXe1Y2EeBT9giPY=
X-Received: by 2002:a05:6512:2207:b0:5c3:a01a:ef7 with SMTP id
 2adb3069b0e04-5c3b4bc61b1mr1484089e87.49.1796907650840; Thu, 10 Dec 2026
 05:00:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201113351.342509-1-a.s.protopopov@gmail.com>
In-Reply-To: <20261201113351.342509-1-a.s.protopopov@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 14:00:38 +0100
X-Gmail-Original-Message-ID: <CAD++jLmdWeE3WG1tVWQPp5xLg9p9CYsktT4LTdbyr6YkPD-xrw@mail.gmail.com>
X-Gm-Features: Aa3M54phuIBYz3Xhrwm9_hfdSWig_U0dJgk7ZpHgbVavikvUrz0AqJe6KfNsTv4
Message-ID: <CAD++jLmdWeE3WG1tVWQPp5xLg9p9CYsktT4LTdbyr6YkPD-xrw@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: rockchip: Check the error of the pmu syscon lookup
To: Anton Protopopov <a.s.protopopov@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Ye Zhang <ye.zhang@rock-chips.com>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:22=E2=80=AFPM Anton Protopopov
<a.s.protopopov@gmail.com> wrote:

> The syscon_regmap_lookup_by_phandle_optional() function returns NULL
> only when the property is missing (-ENODEV). On other errors it
> returns an error pointer. Before commit dbd2317d7b9f ("pinctrl:
> rockchip: Add rk3506 pinctrl support") the probe returned the error
> of the "rockchip,pmu" lookup. Now it stores the error pointer in
> info->regmap_pmu. The pin configuration code then uses an error
> pointer as a regmap, which leads to an oops.
>
> The lookup may fail with a correct device tree too: it returns
> -EPROBE_DEFER when the hwspinlock of the syscon or the driver which
> registers its regmap is not probed yet. Return the error from the
> probe, so that it is retried.
>
> Fixes: dbd2317d7b9f ("pinctrl: rockchip: Add rk3506 pinctrl support")
> Suggested-by: Bjorn Helgaas <bhelgaas@google.com>
> Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>

Patch applied with some fuzzing.

Yours,
Linus Walleij
