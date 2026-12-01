Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105574;
	b=ptiZc4uSL/KQHLy487LjYNU3oVdm1kjy5Nvm7eTL8BRS5KMIsPkGDDAljIGYaYet8umq
	 2XboMMRZZq/b7apaU+W99bQ7JHVXGPmarMTBVXRWvDVU1VGeCOPbRB8y70XeS44DCLZmg
	 sXXhff40i4s5hLAR849PCZnhhOjsLnWspBEiepIy7IfMfJE6FEfX04VLrwpBxpbWUVHlt
	 hsfgGcPLI/opiVlfwQFH7NY+DM+VEBEVoqbeFVzGTu7vB4O4wKLNKKwA134T2nkVTm0hZ
	 xUpZsGWYyC2wMgj8wcdclkdAIjPcGJQ5IMiHCXEwyv5V4O5F51WMl4HnbbMjvxjPG0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105574;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=VE4694r6vTTGeeH6+FX4zJb4FqLIEfwyUmLEywvVSc4=;
	b=ibiQ9D0ZOgPGMt/uLvFMsFNT2qB87BgsPXzCOa6bAjQtfUZGxql9BEAXMKopbsMfxWeR
	 hxjQscCfVdfv/QbLxmmEji3bIYqR3F+hZfAR7IrGZhnorI3a1uoVSA2mzt5kssiZwOqGR
	 yJW9WJT0oAS0pPBFCAiWZfIwUHNlyAo9ynXSOX/qr6VTWgiXT3wQC5Ly+9WpI5ZcThD+T
	 EpPQYgT/iNfNPJW88Pfhob1FveAbp3j8uu+Mxbv+7J5pUlMZk4yGjCz+YRKWlnsUQvVhy
	 9VrVtnAV3JshMRTVYIBoUP2uzFMV7DX2y99wEs1CHWKhtxMdGz3kX7F0Rv3dYOpuhuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40525606A329;
	Tue,  1 Dec 2026 06:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40525606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id CD10E40E021D;
	Tue,  1 Dec 2026 06:12:50 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id ZZshemvWiMhh; Tue,  1 Dec 2026 06:12:48 +0000 (UTC)
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 112B540E01E1;
	Tue,  1 Dec 2026 06:12:40 +0000 (UTC)
Date: Mon, 30 Nov 2026 22:12:37 -0800
From: Borislav Petkov <bp@alien8.de>
To: JianFeng Gao <jianfeng.gao@intel.com>
Cc: Tony Luck <tony.luck@intel.com>, Qiuxu Zhuo <qzhuo@nvidia.com>,
	linux-edac@vger.kernel.org, linux-kernel@vger.kernel.org,
	Jie Wang <jie.wang@intel.com>
Subject: Re: [PATCH] EDAC/igen6: Add Intel Wildcat Lake-R SoC support
Message-ID: <20261201061237.GLaw5lVWS-zUBChJy2@fat_crate.local>
References: <20261201053952.3686899-1-jianfeng.gao@intel.com>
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
In-Reply-To: <20261201053952.3686899-1-jianfeng.gao@intel.com>

On Tue, Dec 01, 2026 at 01:39:52PM +0800, JianFeng Gao wrote:
> From: Jie Wang <jie.wang@intel.com>
> 
> Add one Intel Wildcat Lake-R SoC compute die ID for EDAC support.
> 
> Tested-by: JianFeng Gao <jianfeng.gao@intel.com>
> Signed-off-by: Jie Wang <jie.wang@intel.com>
> Signed-off-by: JianFeng Gao <jianfeng.gao@intel.com>

This SOB chain is wrong, see:

https://www.kernel.org/doc/html/latest/process/submitting-patches.html

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
