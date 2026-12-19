Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712669;
	b=mFciCotkl78kavJvoG4/XzKhSbHvC2HuIOBnt5Zscun9EA4kBHVXS+drySztcol6W+4G
	 IJQcDAK8omguQDBTLrj55GhRMuogQzDoG9UuMBG/XggdD8mPSn0aHoUn0JnWQIv3W3tmj
	 khXuqe2p9I940Fjbj2Nf3WBCcKNlIquEnQx6AJT1IaUS8SR5ydPQW6q3Na6mFFRcjA265
	 9gImdBctFtcZJ5MJi5uujFTrp3GwrO+n24nBi3itKFyfjS3vtFuy3GGv3c8P9u8TlsJV0
	 PPDhVYVgVmm2LvTq7AE8ZNaays7w+d7T1/4wMg6suo7e1LbqmedMhashue5UQmEwz4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712669;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sxWG0lQpLhe3Nycw+CLqkFsazQmpDvB1ktqfgvz9Ct0=;
	b=3lcaN4rfnlcb9AHuDz9xczVtxhLA9DSR613PC/GdH9YSrkwlscQtj+DwSyPNZ3k/Vlur
	 SnKaSVOKYDqt0ZmsG4QghCd6EBEMGOhHAUjywLSPQ8NO0a8MvrQxlbs6hkoNZgkzrvsSw
	 5ZNKXkpw5JkD/wgRHgzVTs51r2/hKwe3XFGoetrJUihh+SkuVcwyEdlIS+NanOO2ji2e6
	 UDSZEb5nnkEZ7htSeH7eQXGjROcpXh7DWCtQwJYzTTmk9SiB5yK66WOoop1v1dqxWu+PN
	 uYF/YsnxH1iGrtXl4Dzq5qfQErTP8fJf6ZV/QKFSp6HxjTOcuwDePUlgbOgG/Rg/cWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngh6QFGn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16AE0606A32F;
	Sat, 19 Dec 2026 20:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngh6QFGn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 719481F000DA;
	Sat, 19 Dec 2026 20:37:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797712668;
	bh=sxWG0lQpLhe3Nycw+CLqkFsazQmpDvB1ktqfgvz9Ct0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ngh6QFGnh3AXduAywJt0IwNdS33IK9eN61uXCCzwF8WibIv5mxEgpLZVqxy+xMgxZ
	 Hu0XtIDgV5q0GaXyqCsKduXV7GA5/1Dxfzev/e4RhbetNYc2KdPTGOmi+keMGK0KmL
	 a4K+C+E28E9oatG3xS6DFYjx565Uf4Ua9HX+xuqMCh+NDAzzQpnB7DNo2h9PyydmB3
	 1bBpdiPczyEG1qxttvZK6s6hbbkk3dyzxaAkysvZJ9wAFu4vOHV7DhkuGCJqgCDVYp
	 5lX9UOht+qLkmSJbLluehsTzximp4tj+/L3wBqdGiUAVgTTCE8YMrhOxNzV2iFZgoc
	 bMjFnPx0p6Dvg==
Date: Sat, 19 Dec 2026 12:37:47 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Fil Dunsky via B4 Relay <devnull+filipp.dunsky.gmail.com@kernel.org>
Cc: filipp.dunsky@gmail.com, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit
 <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, Andrew Lunn
 <andrew+netdev@lunn.ch>, Markus Elfring <Markus.Elfring@web.de>, Willem de
 Bruijn <willemb@google.com>, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v11 0/3] Add Cortina Systems CS7542 MDIO
 controller support
Message-ID: <20261219123747.029f045d@kernel.org>
In-Reply-To: <20261213-b4-cs7542-mdio-v11-0-bf2c61c09dd7@gmail.com>
References: <20261213-b4-cs7542-mdio-v11-0-bf2c61c09dd7@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sun, 13 Dec 2026 20:51:54 +0300 Fil Dunsky via B4 Relay wrote:
> This series adds a Clause 22 MDIO controller with an APB input clock.
> It uses bounded, sleepable polling. The driver accepts an optional
> MDC frequency limit and preserves a nonzero firmware divider when the
> board omits that limit.

Bindings are missing an ack and it's a bit late in the cycle to add
new drivers. Please repost after new year
-- 
pw-bot: defer
