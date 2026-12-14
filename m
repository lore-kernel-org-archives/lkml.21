Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280133;
	b=JsFk2xblB6/Z0JLYHc9hJtPoOD3nsZd/+WiCHNGbkCmTB5i85iBBTGzi8BVGqPVp4cyh
	 j1bwIHix8sYhuqJa1DX4r3Y2kvkGGp/aPjPe2Qf5fQEpw0TonBiMKynaKoNgBV7T4vV7P
	 XfFCuc8AE3jODobqf58BQPgQfzKsm6/YLGMvuepesbIoEcFcG/MWh9enAyqVYPen46Hv9
	 uXKGeLkglBiaoGvwqmiLnW4jpkb7DISu7tuZCTu5XnTvalVNv8SbowLn8dXz3vxFTpq1z
	 B+CqHBUqMA0+DR31HD1Zg/IYVJUkXW54fY8Ta/xqtM75iS2zOmxyM0rWeYVre5ngCdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280133;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=p5C2AUbJEFHPig4kZEX+V45zCRD1QYyBPxcGkH9v0i4=;
	b=z6X1niMW87QDCKynHpyAxFamvmRMSBecv+EOLZz/M7Lf0BEYtjk+rUhTP000sIKV1m0s
	 c6lMYYNVQomiIP9Ww5kGh/PMterYSRM/gGV6zPNeXQ53UHPtwam+dFn19lN5HruF6CACx
	 ftRt7FGDZRMVVgqNoXBr2vTA7vuxPyfZnN6Kk7W7BZcwBB0t2abIIXFaum3+K7D90sI4w
	 XW9QvjHs/8SDFC9USwVnKCnNyAj0PL37+p+M5rvRrphbxoe1Zvhrom+vBc279TjXv7ThH
	 KzogJba2daWosGS0w/JVgXJFwXB0eWFyNpKEnUSYb9xgHPyr1PO+jfLJXDBj0WXkQhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ioEN4nb2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09DC0606A690
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ioEN4nb2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2F241F01573
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:28:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280132;
	bh=p5C2AUbJEFHPig4kZEX+V45zCRD1QYyBPxcGkH9v0i4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ioEN4nb2Qy+roOs8XeRTPEhnbjwMzFFXs+P38w5YI/y8FabGAL7hm46ji8x6l/tm+
	 ZhssV9YzNpmGJjSHz6zmih76PvRQhLmxWcA9pXeD6R0x7pzyZuSXlYgG+g8VREKfNc
	 EkSFpJrtuuEPrL4soFhgnoGuZi3xgcS7RUbzQUez6Qntwppp7WRbjvI+iM5Wka9Sq9
	 npzGyBfTvSnVTJZqZ5J5yKgsLRW1sBlnupm7IJXDqDz9PyxG+YIFO0DfcTDvIC1j22
	 l/bp7U+6GnxWMZ7kTMNX3osbaVzd8VPVAF7367uSfC3WRE8lI/XTJPDMCJjA26/qJa
	 CJoH9cTeMK56Q==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c37939f91fso423377e87.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:28:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGd/qSSWUqczLETtlKxpGVgLNzTlWDUMGVyR3qfT+jx6AJxJmDNJyjuiiyY/XDwnvSSAC6IKppOLPBHX1w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaRymXXo0BzGWuSopUKhFsNGVO3GvwMXGGZrGH9CfEOpJ670ji
	zqTk4n/c1RJLw0H2b1quSXs/JVhytjuJ5cKJpYS0TriPJa8DPuIKAkT/XPUKm/7KZ92/zq6+80E
	rAoUr2Y9SJfrzn6bJIFhN0g7+xN2LuCI=
X-Received: by 2002:a05:6512:407:b0:5c1:4ef6:ac11 with SMTP id
 2adb3069b0e04-5c53ef3d774mr28766e87.42.1797280131421; Mon, 14 Dec 2026
 12:28:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com> <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
 <20261213173918.1574091-1-sashal@kernel.org> <20261213202551.3974476-1-sashal@kernel.org>
In-Reply-To: <20261213202551.3974476-1-sashal@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 14 Dec 2026 21:28:37 +0100
X-Gmail-Original-Message-ID: <CAD++jLnQqLZ9XFoYGCq=cDpJpFWZjFW0Yczs2zixvT_cZObZAw@mail.gmail.com>
X-Gm-Features: Aa3M54roSot1c9yoCM64_SgOxeO1z3Od27FJxnWeSQZiKhyIOEmCveoeJ5T5Lco
Message-ID: <CAD++jLnQqLZ9XFoYGCq=cDpJpFWZjFW0Yczs2zixvT_cZObZAw@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Sasha Levin <sashal@kernel.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>, Han Gao <gaohan@iscas.ac.cn>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Andre Przywara <andre.przywara@arm.com>, 
	"Alastair D'Silva" <alastair@d-silva.org>, Norman Herms <dockseed@proton.me>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mark Brown <broonie@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	linux-next@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 9:25=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:


> One more thing in that merge: allwinner,sun55i-a523-pinctrl.yaml still
> has the conflict markers in it. Under input-debounce:

I did a classic: resolved the first conflict and forgot to check if
there were more of them.

Fixed it up now.

Yours,
Linus Walleij
