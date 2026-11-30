Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064177;
	b=httU6nvdA1Qrm/K8IEIiasx++0F8sjl4lnoxo12NAXeHpLFI20ejJJ+4DqyjBQ79nATg
	 lNjZnCU4FASWoIxaXQP9UdetV0BWsIylshhgTZjHCq0p6sUJSy9A4JwsoTEYWw3/OAPpq
	 DAIfn3+2jMrnCtF9VuCX+S58nMwIqfxnXmjygbtBGMJA+I2S2cNwdrBddjEQwSSaLpNF9
	 bXNTh9qdZ2BfbYOY1/Es7G+u7zM8Xfuf91+h6H0GRHi2etL9UZABLsf+8zV9+vLFIhrCs
	 p7aFkiRFSvwWWisms9NjhnPHnV05GNmbZhwDFTAnY7jpl6zGro4zsSgvmlPJFhK0R5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064177;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Content-Transfer-Encoding;
	bh=S1/yefOREAG1wZwPJDqaShnqpcEYWfveAjAtcrMnUHg=;
	b=po4+gKuT/lJidgzFlmUk05n31/3Hpgb0MlY/7LVv1Yay+xtiuPe5oGB6Dgmqg+XYsHTe
	 WokHz9h0w9LFGHOcN9xofwR8KjLzHMriWAZU2ENxmKFQlMle363FSgWjNU5EbKJmE/naB
	 oM+jAi2dHfCFXdoWieFb2Hbh2buwd3GCIgEVUCwqiNK6lks9m31xJwpqOppzGcopnzIyC
	 H9kcIerGALDy6nitrQjmhXWp3HAtWvelRSs3gg5HLunxSDIghfVN92Jz8xH3tcazD7R2T
	 CIdjtO/YNxwPKbaaI7irQr77hzwmtoa+RCuT9HdH/Zb8bBXTpOYfhprtbb/SvRdoMcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62CA2606A31C;
	Mon, 30 Nov 2026 18:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62CA2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 754ED40E0140;
	Mon, 30 Nov 2026 18:42:54 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id UuphyEuxAfwq; Mon, 30 Nov 2026 18:42:49 +0000 (UTC)
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id D2D8840E0218;
	Mon, 30 Nov 2026 18:42:35 +0000 (UTC)
Date: Mon, 30 Nov 2026 10:42:32 -0800
From: Borislav Petkov <bp@alien8.de>
To: Qunqin Zhao <zhaoqunqin@loongson.cn>
Cc: Qunqin Zhao <zhaoqunqin@163.com>, tony.luck@intel.com,
	linux-edac@vger.kernel.org, chenhuacai@kernel.org,
	linux-kernel@vger.kernel.org, Wu sheng <wusheng@loongson.cn>,
	Wang Jinwei <wangjinwei@loongson.cn>
Subject: Re: [PATCH v8 4/4] EDAC/loongson: Add CS4-7 timeout filter for
 cross-node access
Message-ID: <20261130184232.GCaw3DmLel3MXp5qrr@fat_crate.local>
References: <20261118030330.25779-1-zhaoqunqin@163.com>
 <20261118030330.25779-5-zhaoqunqin@163.com>
 <20261127232542.GRawoRdgSyv0fBqyXb@fat_crate.local>
 <3e501ed9-799f-4542-b4e0-923ee7ad3de7@loongson.cn>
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
Content-Disposition: inline
In-Reply-To: <3e501ed9-799f-4542-b4e0-923ee7ad3de7@loongson.cn>
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:25:50AM +0800, Qunqin Zhao wrote:
> "Any further SoBs (Signed-off-by:=E2=80=99s) following the author=E2=80=
=99s SoB are from people=C2=A0
>=20
> handling and transporting the patch, but were not involved in its devel=
opment. SoB=C2=A0

This says "NOT involved in its development" - "not" capitalized by me.

> chains should reflect the real route a patch took as it was propagated =
to the maintainers=C2=A0
>=20
> and ultimately to Linus, with the first SoB entry signalling primary au=
thorship of a=C2=A0
>=20
> single author."
>=20
> Perhaps I should do it this way:
>=20
> Co-developed-by: Wu sheng <wusheng@loongson.cn> Signed-off-by: Wu sheng=
 <wusheng@loongson.cn>
> Co-developed-by: Wang Jinwei <wangjinwei@loongson.cn> Signed-off-by: Wa=
ng Jinwei <wangjinwei@loongson.cn>
> Signed-off-by: Qunqin Zhao <zhaoqunqin@loongson.cn>

However, you're marking Sheng and Jinwei as co-authors and you're the mai=
n
author.

Does that accurately represent how this patch came to be?

--=20
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
