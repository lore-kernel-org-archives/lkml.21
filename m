Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065209;
	b=UpsOAsSqCcLZdif+ecXWihlNuek4o4TYny4KdzehWlDGdEsL3Xz+tO008AkFb3OrsvMn
	 smQlE7g7aqU0QoT5P51VtTfHy2XTH6up+1tDekQJx+ZpX+vJg7WZ/1GhXKtQwjbBkm747
	 1ro4BwyakU0kydl8LJgsFM74TNBHN/cYfwRwu9aunHIlLoCo5YpOZUnpWDoTD6HdwGT8h
	 1swq8S0sZQfDtIaHuzFLaNNbqiAaHYBYYK00A5TyPMERSIFTG7Ov/teJGoeD3NZTxvCue
	 L78NqMkb33wXLZNbYUYxi5sHS2wj96fxzr1GaesOHNRZLYpd9LIJC8br2p0Lt7MFHkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065209;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Content-Transfer-Encoding;
	bh=Hhwr4M9Lcttu1CRX2nzazowuImAPoVaGurRQx66WO9E=;
	b=PfDrjQxb5sWdqr9QV+6i9GeKlYoHdbrh5PosqZQYvhpKo1qwnXEI402N/tY6Vk0H3X6h
	 EDQS/AKay+jWIYXpPqlAfF5Rez9ig9YfxHP0TgQVHJBoJGBNm8R7+2pikEcFJQr2Q1mWx
	 KBtH9sthAj5/E4KAVDm4e70YD5FT5vGYNfSICgsQJffO+QtBFlX5CiHo72kX9O4/2al0m
	 dy7QSM65D6rR+E3h7ezVc6gdF3TE4fg4jL/P/a6XS6ZM/VuvjyW7bbxDK/OSGm49z4sVN
	 zXkWIvszii8gfEKv3kuP1JiNTtD7vuq1Yigk62zzRFw8fScmfMTfbLendv+y3P0j91w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36199606A335
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36199606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 1D8AD40E0219;
	Mon, 30 Nov 2026 19:00:07 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id EubVSTIXCfNq; Mon, 30 Nov 2026 19:00:03 +0000 (UTC)
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 5A64140E0218;
	Mon, 30 Nov 2026 18:59:53 +0000 (UTC)
Date: Mon, 30 Nov 2026 10:59:48 -0800
From: Borislav Petkov <bp@alien8.de>
To: Ilan Bonneau-Zamon <yolezz.secret@gmail.com>
Cc: Mario Limonciello <mario.limonciello@amd.com>,
	Yazen Ghannam <yazen.ghannam@amd.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>, x86@kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9] x86/amd_node: Continue initialization even if SMN
 reservation fails
Message-ID: <20261130185948.GEaw3HpPbI3DhI6BRx@fat_crate.local>
References: <20261130183410.GBaw3BopZC5xce-C0j@fat_crate.local>
 <20261130185419.101774-1-ilan.bonneauzamon@gmail.com>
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
In-Reply-To: <20261130185419.101774-1-ilan.bonneauzamon@gmail.com>
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 07:53:48PM +0100, Ilan Bonneau-Zamon wrote:
> That was poor phrasing on my part=E2=80=94there is no homegrown workaro=
und or
> out-of-tree setup involved here. My point was simply that if one root's
> config space cannot be reserved exclusively,

Why would that happen at all in the first place?

Is this something you're seeing or are you "fixing" a contrived failure?

Please explain in detail what you're trying to achieve here.

--=20
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
