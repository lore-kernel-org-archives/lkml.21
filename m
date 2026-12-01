Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105777;
	b=If9j893RXEwnLvKAEfiqfq7MJ9GdagwabS8gNcss0KV+FFmpz/FBBytOcgIHsARTY2tg
	 KGwGq/gsHhrseaMWvx7CnT6HJ5fCxzTZoJfyGVnZrO0smF7Bj0Rktrebwd5vbbuw0hjZe
	 vU2ATNGgCuG4/fknQzM9i7qVRILjwa/Ycv1rPF7FUhODM+txV0tzqFrmBWXfCzXbbhjtF
	 xWcccSjDE+AL3rpJTCsWEthWT/QMTZw6JgsokH5JSnN7ygRfhPlyC1imwDgYqAa1gIxYR
	 vviYjbVDnG3Wjl4vEl0Re6UUTrIyabkaA06LjcH+K40PVGH4Iz1TXYa2B3LJWzgEwBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105777;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=bvkWlHhwtxpXNl+9WBTfzIXNdk/tpfiH+lrg4nOyadg=;
	b=AMGbjdcOzE8kI9k1QY3cU1mmtmDj3G6T2xyToEDUeOfnQmIxtxefa6HBzKmIOt0Cb118
	 vjcBnyqNcRuUFiJ2/KG7jEtAWpUB6m9gODbRJPdMsn5+5YqD/aJYvGho1hfF8rzop7V5f
	 S3D+GdxYnX1oGVQPlyfmH09hYhmYy02Cuzg4ffcHB3jcXVe6d/dSAdL4mnvDvbxtd9Fb2
	 er5POxYPbt6YqY3j8mmY772ss9Zbw25VhVS9h9BgG0qI6OC1ZA/eeldrHyEFS0VUk6xEL
	 MMO7PVJQ6N+0wFDiNmFWqbqNO1yehTPA/X+ApU5pLs6wTSHp5+AkVHKfO8B4Ucoxk4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 481D9606A31A;
	Tue,  1 Dec 2026 06:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 481D9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 9813240E021D;
	Tue,  1 Dec 2026 06:16:15 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id CEvAzvwQHJAq; Tue,  1 Dec 2026 06:16:12 +0000 (UTC)
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 7F0FE40E0218;
	Tue,  1 Dec 2026 06:16:04 +0000 (UTC)
Date: Mon, 30 Nov 2026 22:16:01 -0800
From: Borislav Petkov <bp@alien8.de>
To: JianFeng Gao <jianfeng.gao@intel.com>
Cc: Tony Luck <tony.luck@intel.com>, Qiuxu Zhuo <qzhuo@nvidia.com>,
	linux-edac@vger.kernel.org, linux-kernel@vger.kernel.org,
	Jie Wang <jie.wang@intel.com>
Subject: Re: [PATCH] EDAC/igen6: Add Intel Wildcat Lake-R SoC support
Message-ID: <20261201061601.GMaw5mIcDzKR7q2jS1@fat_crate.local>
References: <20261201053952.3686899-1-jianfeng.gao@intel.com>
 <20261201061237.GLaw5lVWS-zUBChJy2@fat_crate.local>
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
In-Reply-To: <20261201061237.GLaw5lVWS-zUBChJy2@fat_crate.local>

On Mon, Nov 30, 2026 at 10:12:37PM -0800, Borislav Petkov wrote:
> On Tue, Dec 01, 2026 at 01:39:52PM +0800, JianFeng Gao wrote:
> > From: Jie Wang <jie.wang@intel.com>
> > 
> > Add one Intel Wildcat Lake-R SoC compute die ID for EDAC support.
> > 
> > Tested-by: JianFeng Gao <jianfeng.gao@intel.com>
> > Signed-off-by: Jie Wang <jie.wang@intel.com>
> > Signed-off-by: JianFeng Gao <jianfeng.gao@intel.com>
> 
> This SOB chain is wrong, see:
 
Or rather slightly confusing:

Jie is the author and you're sending it but then you wanted to say that you
tested it. I guess... although this should be implicit.

:)

Oh well.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
