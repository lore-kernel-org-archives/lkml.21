Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896513;
	b=cBJUAcUd11ppRUtBWzUsAWobrT6pwWy98HsV+plG8R5tp/xFZiByhEr0n+MQl8DUZ57l
	 3cSn6PIsWBGa6lem+k9+c6Hl5TMydh2GUU3pXK49EOnStR0tC+hkzlirND//q79Y/DfXF
	 szsM4zOSFq4JFJNvQV8hlCmgLyTkHgXbZwfUlWcfeXlMrHjDaOSTAG3ZWNgsz6F/EWMVK
	 6cJp48Rk5KNyB8P+qiXDIApH10MOU1GbjHCQGz6eXmD2zdqS9NKvWioWfK4Be+Y3ws9+d
	 inkGw4hm6Slpw8J6SSm6Ch9Q22wuAtyYTKP9LFO4iDz0cKiVgH5fbn5V/17Bfyh0uRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896513;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=if2g4SSwyMh/d/l2aSD2YONMDcB5yrhcd4710lS23zM=;
	b=5MT2El8xKyEjVlXiMFOD31uCphoC9o7ypmlqSUbu5RYEn5rXMj5vA8Ca6kQBO9c9e6BR
	 ylHpyBcpXkCHCoAE0K06ucpPnk4/77G8HCgySoL1LIy4ly6ibZ2pS4+YyLjXDG9wjYert
	 9qH2sKKdRA0Ck3MSX2sghNLmer8tDFEpfHYPgA3EgtW4dFbUFcxZKT0A4RwRoqgjSzxoG
	 AvQucYAUpIJLVX/32sPYu+FJGEhTLrrFXzJBi5IU3EEFnwSDNvofh4xrR0ICyYJTqi6Bk
	 pJ02643vxvDfcTHli5CPqWIZe4bgyVCJLCzCAlUugiWGhfN9n34ZrfNTEYJdQCgryZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQtCHH4d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3F5606A31A;
	Thu, 10 Dec 2026 09:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQtCHH4d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D5D01F0092B;
	Thu, 10 Dec 2026 09:55:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796896513;
	bh=if2g4SSwyMh/d/l2aSD2YONMDcB5yrhcd4710lS23zM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BQtCHH4dA6sjZBXgoU5yX1SUQO5OZ+hRgDYk/tEEMFcbUeZ0lFeWwFkNvKkpEZ+h9
	 yVZsXYf5OI3CrsHUfpy4L5ZbcrjTDR/M1+CvInYUu0hYRSYz9TY0mWEmGBus2XVXxh
	 PnIsNycNS51k4nmT0hMlj5x16SvTmYJV9p+Y1IaDsq3t5cjtA7FtJd1HETCulK4mvm
	 qOFnqDFDV/GHZC7sFKWTJDovXoEOchcnMf09FR0dUeNMluq58+KI9b3DIiyPsvoD3M
	 zfElFGhHwoj14Iex4KO5F+2lY/vGwxVJ8STobmwYbhFTjhNfFYj5vEE5sYJJbOS2/2
	 XG/cgIp2z4IMw==
Date: Thu, 10 Dec 2026 09:55:09 +0000
From: Lee Jones <lee@kernel.org>
To: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	mfd@lists.linux.dev, linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] mfd: stmpe: Disable regulators on probe failure
Message-ID: <20261210095509.GA12361@kernel.org>
References: <179619572843.13140.11186460469603468044@mail.zgclab.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179619572843.13140.11186460469603468044@mail.zgclab.edu.cn>

On Wed, 02 Dec 2026, Haoran Wang wrote:

> The VCC and VIO supplies are enabled in stmpe_probe() but were never
> disabled if probing failed later, leaking the enabled regulators.
> 
> Register a devm action to disable each supply as soon as it has been
> successfully enabled, and drop the manual regulator_disable() calls
> from stmpe_remove() so the supplies are disabled exactly once via
> devres.
> 
> Fixes: 9c9e321455fb ("mfd: stmpe: add optional regulators")
> Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
> ---
> Changes in v3:
> - Register a devm action per regulator as soon as it is enabled, using a
>   stmpe_disable_regulator() callback, instead of tracking the enabled
>   state in vcc_enabled/vio_enabled flags (suggested by Lee Jones).
> 
> Changes in v2:
> - Track whether each supply was enabled in dedicated flags rather than
>   consulting regulator_is_enabled(), which reports hardware state.
> - Drop the manual regulator_disable() calls from stmpe_remove() so the
>   supplies are disabled exactly once.
> 
>  drivers/mfd/stmpe.c | 28 +++++++++++++++++++++-------
>  1 file changed, 21 insertions(+), 7 deletions(-)

Doesn't apply.  Please rebase onto -next.

-- 
Lee Jones
