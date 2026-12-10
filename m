Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943258;
	b=kYvWBGnndJHnP0tW9oYl9epq0PJr0hHPJkM4rp9Gc3iZi5AImibA0YVJD/mjJtig9/e3
	 8QwVGANFpswJ+mW1s5pVI20V5oh2FTxG1skdt6KxHOhbHdAuS0/bb40ZfIbtlKywjbmn3
	 BwraT9iYJy3kNt36Yb9bjKwTpOWFDE8gppPFXZ92bPhL6q8zcrP9K72oN9O0Gq3u9Fk0q
	 e8hriQiDNtiTqjFkM9rlSiZ+/jE7l2Qi4rukeIN03akDLE9BROl/Zr4Tgt0EjLtqG54p6
	 QbpWd5fmm+JssW7AUmdUCwvUeVAXOKpg7HZ3BeK0rGfxqsZT2DQbVTyXBLpJmJvzFEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943258;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=dLG+HYjxgkILrpzLTcd1r0UZLevfIaXw2ZnM/Vvvk3w=;
	b=4QH5p3berM04UZVv/CkJkT/dtQ1Pcxuz5yemu3YsNkuPD8j4e+2lde/YM2T+jWlP9hiP
	 N75Tf6e2d62l8f66kWPmekxQl0O8PMnHA2qMoNciouZILnHgkAlLA16v6a6w6vL3xLUY2
	 NeyzXgSa9v4E/uSoPKXtimkljNPAvutEcITX/2Zgl4LSRdwby/yyF/XT76xtV7O1RILco
	 59T8a95EZdzbn70gHHL8PHOnmpCtNw9RMv4opcegTJXblHvC45gXZfxg0hbqQMVm0i2sC
	 aIpmhKHS4ubuYkGudIg+HHUsjb2WL0ibfn5nGftj26KYe5KW/S/PgKyepAM4zN/rIjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=WU0XpZn8;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 955A9606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 22:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 955A9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=WU0XpZn8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=dLG+
	HYjxgkILrpzLTcd1r0UZLevfIaXw2ZnM/Vvvk3w=; b=WU0XpZn8LiR7lwq3Ziq3
	mHopMlxQYz8tyY+4tts2c/chEPRNDvQBrulb/1UxMnkTgwwUQseTw781hYVQDYPH
	+wcCfmCkIQaADeWteQd+S9Kf2XTARdbhg1rsUNxk4s4Osi8DBJ/zFKgT7xZg5dkO
	ALVtXZBVHKAbzpxOXVCCfZs5/3V8mOFANnAGjMLjnf1BlG2Q1DZllWG1J/Ge2HOn
	Zmt3xvrP7+1dbKtS2lO+6TGc+xUVVwtOxPyGs89vH6Qey3tkyhGsYOnc7/nPPj3C
	b+3NdPzHuj2gf6XSzqQP5M0im6wVjoh9/4dfjeczI6qG98TuNleSG2t0GEDF9Ef5
	/g==
Received: (qmail 944749 invoked from network); 10 Dec 2026 23:54:15 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 10 Dec 2026 23:54:15 +0100
X-UD-Smtp-Session: l3s3148p1@8AVqdE9iFrcujnuq
Date: Thu, 10 Dec 2026 23:54:15 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Marcus Hughes <marcus.hughes@betterinternet.ltd>
Cc: Till Harbaum <till@harbaum.org>, Andi Shyti <andi.shyti@kernel.org>,
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i2c: tiny-usb: Add Better Internet SFPdebug
Message-ID: <axstl7cZAaKwTyDF@shikoro>
References: <20261126191037.65238-1-marcus.hughes@betterinternet.ltd>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126191037.65238-1-marcus.hughes@betterinternet.ltd>

On Thu, Nov 26, 2026 at 07:10:37PM +0000, Marcus Hughes wrote:
> The Better Internet SFPdebug is a USB bench tool for SFP and SFP+
> modules. One of its interfaces is an I2C adapter for the module's bus
> that speaks the i2c-tiny-usb protocol.
> 
> The board has its own USB ID, 16d0:15ba, from MCS Electronics.
> Besides the I2C adapter, it has a second interface that its web
> manager uses from the browser. Today the driver can only be bound to
> the board with new_id, which takes both interfaces, so the web manager
> can't connect while the driver is loaded.
> 
> Match only the I2C interface (ff/01/01). The driver then binds by
> itself, with no new_id step, so the board's I2C bus is ready as soon
> as it is plugged in, as the board was designed to work. The web
> manager's interface stays free.
> 
> Signed-off-by: Marcus Hughes <marcus.hughes@betterinternet.ltd>

Applied to my for-andi branch, thanks!

