Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796341699;
	b=H2W97OkAzhq+3A7NGWYWddGL15Z4/NHhHRIBSOrkofJkmWYiiaIuLqAHkEJG11sK8uzb
	 2vDgK/BphG1VUmYBHETOE09cyKGVHgp6dnezkHQAc+gTgvHqulkwcC4H3W09wpIYKlXWr
	 1lTgSzZhLoJUqy/e/KzRtoR518BfX4oBTVZaDb5TVEi2aeWLJKtgLjhcsaSz11wiSErQf
	 H6T4onpTWEIserU3dJFOtnHlxwgQigOoFbXxu10UFaG34jFfeeqU2mNYRX+QuuBsKjtBS
	 sBRsjqMvFPAapd7w7ibD/7eIZtOQ4nLm1XMGhkV+33LfB611h21Agkg4KMyybChFbUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796341699;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=i51XAvSS1mTdTpt0zoxroKeYhRNpNYfRwOKUR/CHINg=;
	b=r/6sHc77QjF9lCgh1qjF8jbHTQcLVhSpS3T8x7AKPSh+gqBT0eGML8NXnzTZbC6btTlW
	 u1DdQTM3aL2hOoa6N4xaE8bdchBarhF/u11b0xlr/0ltGLbVFCMMj1FGyzbn/DwygGNiN
	 A++O6n/BJ4XQ5NPQG9DrRDzpE0L7XLsvpmfnVlNaOpU/YWR0mJY6hlIO6vaBektoj3fGb
	 tnVkzqMsk6R9N/tvwtLlFMBspiJ3/+66tjFVLhiEX6dGyhGBoEu/oimA8gIZQ0/T3dD7N
	 1zIbPx8XuVkuxtJPQUxhoiJCn8SHjUD9HJdIdJElWpCPu0h/wW69UjZWENvCFJkJgHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=dOPqpSb4;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57AFB606A685
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 23:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57AFB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=dOPqpSb4
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 3A8F440E01E1;
	Thu,  3 Dec 2026 23:48:16 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id vCOZlqtwnOv4; Thu,  3 Dec 2026 23:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796341685; bh=i51XAvSS1mTdTpt0zoxroKeYhRNpNYfRwOKUR/CHINg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=dOPqpSb40PlmqtX3sDfXjUNq+ADKRf9Cwn06aqOV2Dltb8vDYc/ys1J71KkxuqG/b
	 qzpesTTkWr+ZGA5ovam1sm6jJqeXSkPxgvvzb4VbUr6niG7QNF5lvoX8UkTIVahfA7
	 VQZNHGfudFHSuMT4KxcbP9MUwnnpvXwguw3F5ICm1EOAucKCTau6ONKOn7o1sn/+J9
	 MkfJILSCRcI99M4uL9lgDPXivGmncHmM3ktKWhzO/hFSsAZxUisDY6IzuMYWJUJqDH
	 Qgx3PBkcVC6StGbJ5kA0PEDqhhro87jS/m9scfC9d/WEfMaEtdb0yFTS2IbOn0McWd
	 S+FjprsiWX0MgPoBDR5KK1ZEu/QpYY89HR/V4ROT4V/cLtNajvmRcHVBXdVM/Y3Yo7
	 BtUtJ3vl6V7Dhz2NX7WFa1ghSmM89ghrqGaW6ATf7MQHn16peKwLqjY7OiKInDqXfe
	 +MLBpvVfOF5/LFd4q+pPRpFsj9FdHHfVXNBuEWcskcveUiHfRtX1T8kgeKbU2aEYBv
	 n1B6qfT9G1ulraAyBKPyhHWJoaEYJgi8kYsX8O5ELYkwha3NTdCk2XZRQYgSgQ8rcc
	 u1qR8U1jYMiufR4bVL3Ew773KliGcsi6Rrqa6EgTxU+J8hqWoodFMnLGFbBdfQuE+R
	 NeUtCbM+qThf9t5rkr1pGyTg=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 09A1540E0140;
	Thu,  3 Dec 2026 23:47:56 +0000 (UTC)
Date: Thu, 3 Dec 2026 15:47:53 -0800
From: Borislav Petkov <bp@alien8.de>
To: Erwan Velu <e.velu@criteo.com>
Cc: Erwan Velu <erwanaliasr1@gmail.com>, x86@kernel.org,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H . Peter Anvin" <hpa@zytor.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] x86/microcode/AMD: Warn when a patch is skipped because
 of the Entrysign cutoff
Message-ID: <20261203234753.GIaxH_qS6JsxIIGCil@fat_crate.local>
References: <20261125175203.1003294-1-e.velu@criteo.com>
 <20261126004429.GCaweA7XoIaa5k_ZBh@fat_crate.local>
 <CAL2JzuyqD-2Ka-D4hhURtn892tDvHacz2C6V7a-wFMxQkEe_qg@mail.gmail.com>
 <20261127013138.GAawjdekyHPeTYi5_C@fat_crate.local>
 <4b338256-e3e9-4be6-be0b-1c3284a0195e@criteo.com>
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
In-Reply-To: <4b338256-e3e9-4be6-be0b-1c3284a0195e@criteo.com>

On Thu, Dec 03, 2026 at 03:29:14PM +0100, Erwan Velu wrote:
> I'm not sure what you want me to show here since the current code isn't
> showing anything.

I wanna see what server system is that, what microcode and BIOS it is using
in order to figure out why you're even raising this as an issue.

Usually, server machines should simply update BIOS because they do get BIOS
for waaay longer than client and stuff should JustWork(tm).

> But one thing is sure, we cannot silence the fact the microcode is not
> loaded on purpose.

Microcode is not loaded because no one updated the BIOS, most likely. But my
crystal ball doesn't have batteries today so I can only guess.

:-)

> WDYT of having a single line reporting the microcode isn't loaded because of
> the cutoff and point to a document where we expose in detail the _why_ ?

Maybe. That's what I meant with

"Perhaps I can document it in Documentation/arch/x86/microcode.rst."

But I would like to be absolutely sure what I am documenting in the first
place and is there even a justification for that.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
