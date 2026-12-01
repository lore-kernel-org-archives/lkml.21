Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093213;
	b=h+bwhk6veI9YyB6qIKDcN8DJ3wCfaodOF9Ah7PdCJKo90TQT74636hq3wlLw2TBXPNWe
	 /yt3QtWMSCTtwGudqkSTUUgtCRlBVRmzo6enOaHB2qbrMwRAhiZ5400131+7wd3Wv9LYC
	 2Xp3pwp0CrAm3gPHpb+4NzvzhWswMxFf5FN2yMcZRAyVTCIB0yBqUdemVudQQtuydcRvH
	 7h2uRuZQHW0Be9MYzVWNKRzhWXrkFAMs9YE4J7XACvgC+G22JCWdXbIElUf9iYTmcdO3L
	 thn0rd5J2FEaenDwc3c14+RGzGZgGNLs9Z6Z4okqx4Ay6OZsODNNyVWNOq+ogwrKasQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093213;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Content-Transfer-Encoding;
	bh=SNY8z5W8T2deX7vgqNKaRc+FHnwEMAONlWstpsaU+N0=;
	b=5HdWu5BMW5U5dkZJmAvearvZjqFDJtnQiH+fsWueYd9pTR6q1BCR90ULd9mPtrEN7nPz
	 KW3lbF8Oy8gt2LoE1oqI3pgZP9KuLkpfoYqeeuOtn0S+q9RiLEpXZt/UQKmjxdBu4/5Gx
	 62U5ievFzIXSkw1pjuF01MicvoZRjKq1dlZusI5L1/040N43PsSl5q1szhBHtxCC8v3jl
	 s13TYi598ZFsL+q8sjOI9x4LDiCKVwBlhzAALTYQXTwdAcTDqohqjq1beFsUv+jnhgzoP
	 htZ98jxi6gH+oQTEd14BdCWFxVkgAcTbAR6ffMGgZEfkeM5DjDsz9SnZEftl7nnvlyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84623606A31A;
	Tue,  1 Dec 2026 02:46:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84623606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 2E07340E0140;
	Tue,  1 Dec 2026 02:46:50 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id VcPxgrqO_lY4; Tue,  1 Dec 2026 02:46:47 +0000 (UTC)
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id B16B040E0218;
	Tue,  1 Dec 2026 02:46:38 +0000 (UTC)
Date: Mon, 30 Nov 2026 18:46:36 -0800
From: Borislav Petkov <bp@alien8.de>
To: Qunqin Zhao <zhaoqunqin@loongson.cn>
Cc: Qunqin Zhao <zhaoqunqin@163.com>, tony.luck@intel.com,
	linux-edac@vger.kernel.org, chenhuacai@kernel.org,
	linux-kernel@vger.kernel.org, Wu sheng <wusheng@loongson.cn>,
	Wang Jinwei <wangjinwei@loongson.cn>
Subject: Re: [PATCH v8 4/4] EDAC/loongson: Add CS4-7 timeout filter for
 cross-node access
Message-ID: <20261201024636.GHaw41DGkSSmZcfRLr@fat_crate.local>
References: <20261118030330.25779-1-zhaoqunqin@163.com>
 <20261118030330.25779-5-zhaoqunqin@163.com>
 <20261127232542.GRawoRdgSyv0fBqyXb@fat_crate.local>
 <3e501ed9-799f-4542-b4e0-923ee7ad3de7@loongson.cn>
 <20261130184232.GCaw3DmLel3MXp5qrr@fat_crate.local>
 <b5fa2b84-2d42-4f56-b1e8-4c4bbc69ec9c@loongson.cn>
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
In-Reply-To: <b5fa2b84-2d42-4f56-b1e8-4c4bbc69ec9c@loongson.cn>
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 01, 2026 at 10:40:43AM +0800, Qunqin Zhao wrote:
> Sheng contributed the if condition inside read_ecc(),=C2=A0
>=20
> Jinwei added the handling code inside this if block and prepared the in=
itial patch.=C2=A0
>=20
> I added the remaining code and posted the first version of the patch..

Oh wow, talk about pair programming... :-D

Ok, lemme take a look at your newest version.

--=20
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
