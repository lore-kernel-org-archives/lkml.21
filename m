Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063679;
	b=GCFpA1n/ca6sUCQti4WzeE858GjRrOvNsmZVMWg35UZzspT6WQ83vLh6jNMyMc3cpGkX
	 B5W6cLNhrPRHYyJMudlb8WLo1uUkrMz5jJEIBxUKC04w3T3xUlwAJkrBu5fSXP5lf9ClS
	 E3vDUEOWVAboc3/8QVYpx5k/faMA/cRZyQ4Rq9l3PTBxpGBuFBMbgz28tk8jj27UWY6Bl
	 hETKBGiBn+PiKRZLJPuXK3ZxSfk23QNgc8ERkIzhA1VXnMizDC6vi+prikb2LYLVczmZ3
	 1u4tUWEFTUlSWjwc6r1jvPofVZ+cydnVPczuQExmCsWPxNfjDKdsX+KaOQW/vX6mMcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063679;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=dHzqMB2/v1Bro6vsslZ4S5gDGx3E10udhkEP0XcJLAE=;
	b=jLeEFmPzIFvesoy4uRUYjwQwUC/mgrHUckiDnhT2+tplUkmBx7SCxnfPc+c6w603uNNX
	 FnY2JmNwnNvVpTIZPXFSu0j5Z+6lV7Z18+FvekCYPjsbNHalnG8/ONS1U8AXXSlkRUOrv
	 G4eVYRjqKPwATGP/WZ0X0b9WBFa9whJpSs7EhTxK7By/HXT+vgMd67Sgted8JdFqONbyp
	 /XDRo9oaUU3zkU4X2bZKk/1rSwFv4oxhsdkotCfWMiuXhJ7rHkfAd41vAJuMu3I+xS+2d
	 rJHQKJO03nvSvF0mcWKLWSBF09wW1/4aQSweme36y4HRoMdsBV47eiD+/tgifqCJ+fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6AB2606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6AB2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 493F840E0219;
	Mon, 30 Nov 2026 18:34:30 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id qTpV3r6C7pXO; Mon, 30 Nov 2026 18:34:25 +0000 (UTC)
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id C737F40E0218;
	Mon, 30 Nov 2026 18:34:14 +0000 (UTC)
Date: Mon, 30 Nov 2026 10:34:10 -0800
From: Borislav Petkov <bp@alien8.de>
To: Ilan Bonneau-Zamon <yolezz.secret@gmail.com>
Cc: Mario Limonciello <mario.limonciello@amd.com>,
	Yazen Ghannam <yazen.ghannam@amd.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>, x86@kernel.org,
	linux-kernel@vger.kernel.org,
	Ilan Bonneau-Zamon <ilan.bonneauzamon@gmail.com>
Subject: Re: [PATCH v9] x86/amd_node: Continue initialization even if SMN
 reservation fails
Message-ID: <20261130183410.GBaw3BopZC5xce-C0j@fat_crate.local>
References: <20261129181258.GAawxrKj-7W6xvu9Jy@fat_crate.local>
 <20261130172815.18404-1-ilan.bonneauzamon@gmail.com>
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
In-Reply-To: <20261130172815.18404-1-ilan.bonneauzamon@gmail.com>

On Mon, Nov 30, 2026 at 06:28:15PM +0100, Ilan Bonneau-Zamon wrote:
> On multi-root AMD systems, another driver or firmware mechanism may
> already have reserved the PCI config space of a single root device.
> Aborting amd_smn_init() on the first reservation failure needlessly
> prevents initializing and protecting the SMN registers on the remaining
> roots.

Sounds to me like some homegrown solution is trying to accomodate an upstream
kernel. If so, you can keep that patch in your own tree.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
