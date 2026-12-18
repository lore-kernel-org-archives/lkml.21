Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570238;
	b=1xqHXvhsrfbON8ZCgCLxVYU+5s+fyfuOMklTdLsg36bHkwdRz6qtChb3V6tfCe83d2gf
	 G8Z+tmAh0wQGNXa6Q4RhCBGTvAramusb+e0YJxD1VohET0KkbX5xIby21/4dObzGEYV8f
	 vONc9WyDNL6nM2wLoNNZ1xdIkpC/7hK7ZBF60q+W5gLsM+azWsEbv46T86AJH0dl86xEx
	 8KsYB03xmg/h+ILci47gXDswVWiaAYuXWC3589OZWDfyA2yv/q2q2auDvAZnFICTfD7OH
	 xR7rBx7bB7QJIVL5LTVTw0cqfYHn64S2Q0/Cc67uWGi2vCPOsIW+SbFLTMKsqLKJ6hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570238;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=kEYY4BtTcZtjWJ1RqnAdtz/q2h/yWHwjE0U55FpPVkY=;
	b=2ye0LTeof2kJgrOOdXH7+Dr+8QTvlExI+4UyJ+WWIyBV/1Vk1zrgBhXH1SfOtQNx62FQ
	 mLKszI32e9XSDaaGqyXMOKuRT1/y5MlY/DnHXbYPiGix/VeU77JNleR+v+p9rFBXNGCC9
	 mA5pktyRjNY68vN+IEBKBIXMOdrr3Ou7wG6g5azwM+rio1QsKp375jZrOa71YK5O2+J9V
	 fYQbB3GpsgvLW7kpo7CvPVWTrEfDmVug8j4uSGh7J2TbAONl9nXoV9ZdSs1E0xOFpvt3v
	 W2CrK/4vBX/KexIjRnQAfMVg8uGgOSsl9DkoY3bdYNwY2Q5Hp7H3JngN34LQFnXUHig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b="H/lrOp/7";
	arc=none smtp.remote-ip=185.70.43.16
Received: from mail-4316.protonmail.ch (mail-4316.protonmail.ch [185.70.43.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41231606A31D;
	Fri, 18 Dec 2026 05:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41231606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=H/lrOp/7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797570236; x=1797829436;
	bh=kEYY4BtTcZtjWJ1RqnAdtz/q2h/yWHwjE0U55FpPVkY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=H/lrOp/7QFKoMdEjW/6xhP1iX21/LmTGMl1Hs45dorrgwWRnE6JwBM3SgDlMwXWPC
	 +icbUmfgfFzZxRNT6C8PtFIJGO3CgArXr7NQ3fsJE3CrU80V/GQK0XEyX6BdoeQrJV
	 MG5Y9ZG01gkGeKr6PE6qZXsFJXk1F+HBCIOS8LujF6Z3gK6bsi4D3jCIXP3vp4kWSK
	 VbatKEFgzXmVr84NENT+fgRUWFQl3nVeFJzQF9PhIgNuhhSiCSdt8JaRuEV3UNtsIH
	 hgrD397WxmI8uZz0awOI8WSMwArifTGq8JCxw7/tVQB/zFBsNifbNwo7imZVYsrsNx
	 OLiW280GXi2dw==
Date: Fri, 18 Dec 2026 05:03:49 +0000
To: =?utf-8?Q?Christoph_M=C3=BCllner?= <christophm30@gmail.com>
From: =?utf-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Guenter Roeck <linux@roeck-us.net>, Nikita Dubrovskih <testname142@gmail.com>, Jonathan Corbet <corbet@lwn.net>, linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, "mfthesun@vivaldi.net" <mfthesun@vivaldi.net>
Subject: Re: [PATCH 1/2] hwmon: (honor-fmi) Pass a four-byte buffer to \GFNS
Message-ID: <A6he5oQYLLwWJLHB_FcidqcFP-36ST0V57ifnL4yDaF2lrF5SvxGpdz3dgktCFyiRR8dxbMIiUQiC5M2BD1w9P9kq5_QdQdl4TySSjfLnYA=@protonmail.com>
In-Reply-To: <20261217194316.20917-2-christophm30@gmail.com>
References: <20261217194316.20917-1-christophm30@gmail.com> <20261217194316.20917-2-christophm30@gmail.com>
Feedback-ID: 19860221:user:proton
X-Pm-Message-ID: 87fab63f8b5be68a4210e90152de579f75474f0d
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Tested on the MateBook 16 (CREM-WXX9, BIOS 2.32)  and 7.3.8, plus a
local DMI entry for it. With the four-byte argument both fans match
the EC fan registers read directly, about 2960/2870 RPM idle and
3270/3150 RPM under load, and there were no ACPI errors during the
test.

Tested-by: Eren =C3=96zen <erenozen@protonmail.com>

