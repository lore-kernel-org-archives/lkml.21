Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798801071;
	b=5BoONUSWYj9T/Gb97PXbSjP7LIfWgnRUFNWvBFVppLRBF1X02HZGwrdtqthtai6mWw/C
	 dOhjYKEa9fIN/fqak/Z21kVYv3AFYW7jOQ1RW+lsEQ/qkpofdc4C9PyDMvtXy6uvHUuZ7
	 3jRVYYjOtJZZM+VLiTi1ReDfC/afdSCv4FBnRqyAkKgRtgk3T3CBUB1DwIBhPvsLlGLvb
	 60CCJ/RXnkt+GlZZrl+4SLetnlY3qoKpgCdnB+EL0WYSHOc3XSEJV0BOP1KHuwlgtSK3y
	 S+w65fgIjeyGLsmNuwGivZ7YknBHqbkEAoMAjN1soXuxgMum3HWL9yGPL6p2hC+ogRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798801071;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=RgrHQL1K20wcCb1hLI3MmM6ZvUnPt1yQsYTzbhaKTB0=;
	b=3VSoyko2BjBHAPLxasXU+xTQAfSS/oM+Fu0LR8qqn1mnw/bDyWnfxdYBPJooczNPRMv+
	 mDzydpjUjtgVowN6XEl3qubVEssWQwSQZ7QaLex5QRJpe8Fwkp3uKUEJS70kATw9aFnf0
	 llZMwWttS3oD+kCYzAT4LHMMWzztwSzuIMMsFZRv8Nx5yfflP9jEa4GVfnRwVmsJ/ZDMy
	 fr0KD439b6bDKwp+3g58vDUxpwVM8saJ6FRZwmrFwQsowQ7pn52IM4aaTf7pckYZUVLe0
	 iEyZw1TJaUsf3mbVRgIlYZqlwtDwDznbBNSn4IYpZHd4bcilAp98N6cZvyr2j9s7NiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=QUCKt2vp;
	arc=none smtp.remote-ip=109.224.244.116
Received: from mail-244116.protonmail.ch (mail-244116.protonmail.ch [109.224.244.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E829D606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 10:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E829D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=QUCKt2vp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798801069; x=1799060269;
	bh=RgrHQL1K20wcCb1hLI3MmM6ZvUnPt1yQsYTzbhaKTB0=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=QUCKt2vp/ocG6u++7pWJWlzUZJBUQgOidD8lVMKiuRdlUyHkEynSyQfQIQAi9zyAW
	 DSCi/yeD0kUDD0KzGlbxlB0Cwl9vHmtxh7MOvXpgKquNWmyNYqOtM8Pqs17JtCJ5nQ
	 fDLXhUqh2DIFeadlKAbBhVh3PrSEpAW8BaoAjPpwEKe5C/NchLE9V46PNtgXKUYURN
	 j9yzYrKLL8iwJJPMjIQNc1oGkPn4Iak7OrdMvhS/2sfJAYVNvFc6jqpfXPOkVLHyLn
	 nrghYRzz+W3J9gLMG+VN97Hw+bceRXMjNpxctp9cadIu0Eh6d/uli4O4RzPlgBFVXP
	 RO3XGqv9iF1NA==
Date: Fri, 01 Jan 2027 10:57:47 +0000
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, linux-serial@vger.kernel.org
Subject: Re: [PATCH 05/10] dt-bindings: serial: mediatek: Add MT6763 UART
Message-ID: <JHX4SUdlNlI58Z3aL4LT9gdmLyCl9W0gs93TJbKz2cceQEEGhThGr9iHPQ-Nq2WaL7-qYWZxomPzLXAJD1c9KYgPZn6USlliLgBnA_DXG7w=@protonmail.com>
In-Reply-To: <20261231-mt6763-initial-v1-5-5511d03af302@erikinkinen.fi>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi> <20261231-mt6763-initial-v1-5-5511d03af302@erikinkinen.fi>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 58fa6a68f6a7f7b95321f62da7e1afc52bf18638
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

On Friday, January 1st, 2027 at 1:46 AM, Erik Inkinen <erik.inkinen@erikink=
inen.fi> wrote:

> Document the MT6763 UART with the MT6577 fallback so the existing 8250
> driver can handle its baud rate generator and register layout.

Nit: dt-bindings are supposed to not depend on the OS/bootloader. If you
have to send v2, it might be better to rephrase the commit message.

> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---

Reviewed-by: Roman Vivchar <rva333@protonmail.com>

Best regards,
Roman
