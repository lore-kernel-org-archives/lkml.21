Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783868;
	b=nVacpPu6FQFBvDlSaKURXv4SSPjPosId/FLyKKgx0CRH+0CHSZEK9/EutbyvO8xozzHu
	 oboobdJGV4WHC9v9TNkr0HBaL0JhKltW7H1iAHc1m1IZN1Xaf8nX2xWlOJbpPJfqKlwcP
	 h2Tj4Xhjh1yM3tsIvL2omTyKA9UElC0PR6bRwWkuApr2h1U7T2RJi28zKZF2L1vY+LUhV
	 CI38U2G0cNUc8o+YJA81bpG6v9WFz04lNRSktAxHwgRIEqt81l7ySGhG9RjwuNR8T6gl/
	 PxWlTMx5AN7toAcHd+/UBoj1Pd1pB45y1H3PwZQULAEtMWIYZB67KcQ3esGenEQg0oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783868;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=VBebR7awtCGULYPLthwspcV46wy+YuhZaA4sOJg/5XA=;
	b=Wr+jJvj9cRuB+tArCr7SrihCHZDJtdWfxZmIKU3F4opPyvnbuGVdpbY6C5w7OjmSAWD4
	 Hd3/SaTajm1pgIdGdu6/eEd2MtUGdFxMWrgnHliKnitUmNc8SfaEU8Yii+cmLouRpSokw
	 tiR61zZc+mV8ZuNdUUryj/Zw9WKZJEM56acWZZj3v94AhXGNbCrNpZcJY5g5r5e+putCV
	 bEA7G6qBvHWJi/ZZBGxJGZAGb8OUigUqix5wOUmdwiM1/uvs8XKGTck4/WJFoV30vQVKN
	 oDhlUQ6sXBe8gcQwsCWYZSCgBMU95CYUOWhZh4tuUkLhd/zHh4R5RLXnzLwScUiUIOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=SB+hJakJ;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49AE3606A31D;
	Wed,  9 Dec 2026 02:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49AE3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=SB+hJakJ
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 0C5EB40E0268;
	Wed,  9 Dec 2026 02:37:45 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id 4PhJ6Gnlk9fc; Wed,  9 Dec 2026 02:37:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796783860; bh=VBebR7awtCGULYPLthwspcV46wy+YuhZaA4sOJg/5XA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=SB+hJakJX4PMe6/JkU3NOU7E76rbxpNe4+mUqypvri8iyNXsjrSUl1cobCNiHDhyj
	 J6joDuT1w35D6FdqajAucIedxwADLGGgHNqrIpUBBoirH2c+62unw7SzJ5snaEUday
	 rV5VI3GxE0Nug6crrLb+E4VSN/SPG2Tub2eJpguWKGb56NOoyjuvYv7kaNym7JjNL0
	 qahgV9tc9oHyVKUQan5s49ATuClmYtiQmrJ0iljQEG3UXW4oN/qORgt1RlT8wo3ZdQ
	 j2i9MPcF8SP0mvl+uj+0LetSed0TiZnt7j/QUUFVh0nDtiopozLzSq3iOlHPcdT0GI
	 jsdSmywMdHVPKk+t56eIveygCypkzo7sO3P1f3ju8fmSk7rSn3H9rYT9+1zXlRg4VX
	 92UkYXd3KmGmSXGc1aaRGKtyAF0wkEljsVZKJOfyjOwbuDoFTMHF4qaS2kYBLmlLpN
	 Cz1uEUPG62F+AKVvL8pKx3U74o2nxYptlN3w9kutG0CdahnGCLBgHJG+r2x7iszaKm
	 V2x/aop9l/rcaFua0r/oEKrewk9yD7mWaMM6KEmQXpU5ivhQRBX3mhI451/VIvhwuk
	 W2AhSPKJ7/XS4QyR89I8+ZX4Hiyt84+dxCw4HdxcogOsJyCEzCHxkgR6uDGdk99wJ3
	 c2KWNpG1HLJqxX/a4s59kaFo=
Received: from stx.tnic (108-77-136-24.lightspeed.sntcca.sbcglobal.net [108.77.136.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 2C30040E0244;
	Wed,  9 Dec 2026 02:37:25 +0000 (UTC)
Date: Tue, 8 Dec 2026 18:37:22 -0800
From: Borislav Petkov <bp@alien8.de>
To: Ryan Chen <ryan_chen@aspeedtech.com>
Cc: Stefan Schaeckeler <sschaeck@cisco.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Tony Luck <tony.luck@intel.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	"devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>,
	"linux-aspeed@lists.ozlabs.org" <linux-aspeed@lists.ozlabs.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-edac@vger.kernel.org" <linux-edac@vger.kernel.org>
Subject: Re: [PATCH v8 06/10] EDAC/aspeed: Allow reporting an error without
 an address
Message-ID: <20261209023722.GCaxi-4slqb3HUxb3A@fat_crate.local>
References: <20261205-edac-v8-0-8a27981a6053@aspeedtech.com>
 <20261205-edac-v8-6-8a27981a6053@aspeedtech.com>
 <20261206200701.GCaxXAZcRS625bMHbj@fat_crate.local>
 <TYZPR06MB792039B2F6A3AED7493B6E90F2552@TYZPR06MB7920.apcprd06.prod.outlook.com>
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
In-Reply-To: <TYZPR06MB792039B2F6A3AED7493B6E90F2552@TYZPR06MB7920.apcprd06.prod.outlook.com>

On Wed, Dec 09, 2026 at 02:21:38AM +0000, Ryan Chen wrote:
> That would drop the address on the AST2700 every time, but
> the address is only ambiguous when a corrected and an uncorrected
> error are pending in the same interrupt. When only one kind is
> pending, which is the usual case, the address belongs to it and can
> be reported. Only the interrupt handler knows which case it is, so a
> per-chip flag can't decide it.

Huh?

	If (mc->single_addr_reg && rec_cnt > 1)

gives you exactly that.

Sure, you would need to fix my version to do it this way but the bottom line
is, the single-address-reg thing is a chip attribute.

> How about dropping this patch instead, and letting the AST2700 handler
> report the corrected errors without an address itself in that one case:
> 
> 	if (un_rec_cnt) {
> 		count_un_rec(mci, un_rec_cnt, addr);
> 		if (rec_cnt)
> 			edac_mc_handle_error(HW_EVENT_ERR_CORRECTED, mci,
> 					     rec_cnt, 0, 0, 0, 0, 0, -1,
> 					     "address(es) not available", "");
> 	} else if (rec_cnt) {

This is an unnecessary mess with all the rec_cnt/un_rec_cnt conditionals. When
the situation is perfectly clear: 

	if an AST2700 *and* multiple errors

no error address reported.

Hmmm?

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
