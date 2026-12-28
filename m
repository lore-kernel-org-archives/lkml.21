Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482308;
	b=L2V6+1/oeJ2LvaFIpHNT0sbGMEfB0mFskmcoRXdOeYLeZVEM2jBqXQcJ6esrVZ6UK492
	 SWhfpmI7DExTUjF+5Txw6lIA1aMuHViJQs/LFamFfKebYNjbTnb+8usfWn/T99Dp1nPRH
	 AofjM6/7VoTDhfEvP2jHbfiVb3mIe7E4Xs2bN2iFya0u+aloSDtQFSlu6aT40taudS7am
	 H9+Gt4tXZ4ftAfwj8Gbd3gQoyIolsYYaS4jgmMcO1cUn8qV6u6KBC2jj5JCSUp1fb7HOU
	 /0Ide+JbazLHSuAkmMryyMUkxGQTkUsZu6jEMI24N7LW0yN9R4kvQXWYtpy/gNAGqqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482308;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=OW5Eo+Lh0dJbhUuVON4S6BgAc3kXX/Qd3RfRk63CPX8=;
	b=X/UdmAkU7xJxO02w7pCqZxQeDCaan8Rjd/wC+EzZ64abyof9iVsLJGVTlfZf/mI9+5ax
	 0+6aI5q9ZpA1urRZt3taxH+uv53VcG0USeQdT8BkiBaKOxb4E62eFldFa0S/oGJxxBqfd
	 uXfpsq1jLtQJ0jrPQkmgEcuQziDaYdPkMC0al4HcGkf4yf0pW3/iCtYh3d0vc1s42/uW2
	 mc7LZGX+J6zyMF1xdcxcW21vBls3cY9l6oT9M9cA6Cc14RQVe+v0EvdIv3ozzFsy5r/+y
	 WBR3RmVvjDkRCVXQpRcUkC96j/2WRQj/3vzUW+bjv5Dbji+ZDyBKGI7Yr/kH1iKudXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=GL4iazea;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED992606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 18:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED992606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=GL4iazea
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 0798040E049F;
	Mon, 28 Dec 2026 18:25:06 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id ChlSki4MkZmm; Mon, 28 Dec 2026 18:25:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1798482302; bh=OW5Eo+Lh0dJbhUuVON4S6BgAc3kXX/Qd3RfRk63CPX8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=GL4iazea9Q6IIjcNg9l7HLaHGkTDRvMQfRiUats734NHAUvDQkr0A0REM5jcbS56R
	 ofnxhVIVByY0vL1S0zhglAW/7m7JgE1amFsMGdjHnUSUdjkID8UvAVSW0BBgVrkOnA
	 op+CLX8x48CEC+S5EFP98rOSvEfgBpIKGlcdkU3lFQRgNepsO8FZdSKhonfKocb0/W
	 FL7OGy81P0y1vDf10PXyozC1h8tAEE6gt0fgQgtBMiYLqBngfdNQBu4tSpsSoICVeK
	 j2gr4eoaRmnItkZcvaPE5X8CNJnj1dhgkYtm0ycfVwgstuAa/hrn1UO+KBHN2Y/Pfn
	 5kmFfmkZ1ajBCrSvEf1u8Qv8hPoNeH6MJIF6FYI0CiXWEAC/Qcqe8qKszfn00/wj4g
	 HWlRTjK8cUOYtqcbqCE7oKgXpT8ZpDJ4v+fPqd0i7tK1Ja0SMpe4oKT5aOdGRkYNR8
	 1oA7ycteFCWV6E0bYWG0BuUfMUGEGP8v00zf87SjfQE1jsYLaaEq0BTFLMBiAL1mBe
	 ZM+woefMgUT/QNWVGZ3MYABtD0zraXFt3skzA7eXX7pLJ2T0kdp5N9r1x+MEIJx55y
	 kkZXdqXV7OcUcsSaoGrRghZnjnN4xjv9M8WlXae9Cll8FFCXS/UVtfZsV30d1+56Ab
	 shFZwpCZbokdZWmVliM4nY10=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 7AF6940E01CD;
	Mon, 28 Dec 2026 18:24:58 +0000 (UTC)
Date: Mon, 28 Dec 2026 10:24:55 -0800
From: Borislav Petkov <bp@alien8.de>
To: geoffroydestrebecq@yahoo.fr
Cc: x86@kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [BUG] x86/microcode/AMD: early load on Zen 5 gets #GP when the
 patch straddles a 2M boundary in the initrd
Message-ID: <20261228182455.GAazKpd1MJ_agPS3A5@fat_crate.local>
References: <-btlHK2HJyjbXUJk.4494.ref@yahoo.fr>
 <-btlHK2HJyjbXUJk.4494@yahoo.fr>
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
In-Reply-To: <-btlHK2HJyjbXUJk.4494@yahoo.fr>

On Mon, Dec 28, 2026 at 11:23:23AM +0000, geoffroydestrebecq@yahoo.fr wrote:
>   Kernel:    7.4.0, NixOS build, not tested on mainline

Yes, pls try the mainline kernel to rule out any distro patches interfering.

Also, send full .config, dmesg from both the failing and the succeeding
scenarios.

Privately is fine too.

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
