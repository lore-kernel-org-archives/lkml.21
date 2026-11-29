Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795976004;
	b=ScLPEtUI/UHKMhY1jCEEXDoWO4j0jntc1DcUaWsmcvfeSM3HOTCReP3JQ1QRIY0QLr66
	 0eP8IewTLgAd3FmrG3hwu+XpE5KCj1OjhS+32lS1MkKdQ0RDbrlIN4OjnpmwcgcbIiLiR
	 0F24BuUkDswbHbToD64Ynv9xZ3DcVdMFOzJ3cLEIeter4z+umFTBTt6vXLjsRH+rBW5e+
	 G6hjFPaIBzWU7sfBiWs8sSv/UNtKfh4zyGB+UEEAAjoWwL6BnyI2eB90LIj3AruKleu4T
	 CxmXieDs268ozIEBFfE/eg6VOt36WOR2SQ8PR3wn75G1cUaHU3wkHRt0XhIm3G4bhpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795976004;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=PFIEqR5fOxvYdTkiVBwpoDirvKrfebOYglIDOHt2XUw=;
	b=C9vCFSxSD4Syfob42c011BITnWPCNsYPNONVhvGemX0SsFXVcw3z6Mm6ih/COxX3w7lu
	 yLz/zDQoQjmWc/WSXrqX6HWVTu0fpFT9mku6osj8mntqqiZ4psCXdARTqCB0XsrcEsCaK
	 zF5xSZyffrsGtSqKGK6Zc9ssCzszf12QGsjLuokui3XFdGKizOJwnkvKvKCyEFALX6QZ9
	 q8aY2sFE+BC6ODIYGRwNGbHG2XC7Zt75XiFIvLL/8ugGGHz7Qd7BNQD4gGe/VrJPnU/nE
	 sVFTevo6abmCuZnUZD8EKEN+7G/ZH9NhcoTO/SRztcVlqDxk3nFhS5ELKQi/6maA4aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7DC7606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7DC7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 503B640E01F2;
	Sun, 29 Nov 2026 18:13:16 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id 8P7DtBKcpD8I; Sun, 29 Nov 2026 18:13:12 +0000 (UTC)
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id A57EA40E00C2;
	Sun, 29 Nov 2026 18:13:01 +0000 (UTC)
Date: Sun, 29 Nov 2026 10:12:58 -0800
From: Borislav Petkov <bp@alien8.de>
To: Ilan Bonneau-Zamon <yolezz.secret@gmail.com>
Cc: Mario Limonciello <mario.limonciello@amd.com>,
	Yazen Ghannam <yazen.ghannam@amd.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>, x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Ilan Bonneau-Zamon <ilan.bonneauzamon@gmail.com>
Subject: Re: [PATCH v8] x86/amd_node: Continue initialization even if SMN
 reservation fails
Message-ID: <20261129181258.GAawxrKj-7W6xvu9Jy@fat_crate.local>
References: <Message-ID-de-Mario>
 <20261129103830.78221-1-ilan.bonneauzamon@gmail.com>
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
In-Reply-To: <20261129103830.78221-1-ilan.bonneauzamon@gmail.com>

On Sun, Nov 29, 2026 at 11:38:29AM +0100, Ilan Bonneau-Zamon wrote:
> Currently, amd_smn_init() returns -EEXIST if reserving PCI config space
> fails for any root device. On systems where reservation fails for one
> root, this aborts initialization for the remaining nodes.
> 
> Log a warning instead of failing immediately when reserving PCI config
> space for a root device fails, so initialization can continue for other
> roots.

Please, do not talk about *what* the patch is doing in the commit message
- that should be obvious from the diff itself. Rather, concentrate on the
*why* it needs to be done and why your patch exists.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
