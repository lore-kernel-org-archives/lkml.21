Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641594;
	b=emtrbcrwv/miwBvMJJs7rKmYSYg9dp4TzulFXiE/C20hU/Z4sSuKACCc7JmnYWn7iIfI
	 B1P7hsXjEu7hapg6Kwn62aWw6mrvmF0BZCN6XUSNWMPYsfIRg47M4BkEjizJAt5ldPSzF
	 W4QU2pjcgOz7WV2kEoW1zZ+VHTb3wy0g9gRTREsV2zIXEYmyYMiNbg4RMP+14GSJkaMxw
	 vngQjOD3MceAWTPoFU6g952o+WueMNxB/7ZMVo0/Ei1QE9RGXIbNg+A9xkxPoxYXSlEtB
	 g4/k/yRofYtMG4LZ5fhAfy8ZIw7wvj/5Amajsm8naPwbozezJMvq845udRpgWTGqj6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=SAIfDpWZmBLJ1xrpzP0rURDn3wIMTUpPueVGMzXqOEo=;
	b=LkAdBAuubnuEhC6Nm3z8L5gH47O/ewFf3/N6ycj9Bh5K3+DUxyHUxxmCQrxcsgJwkc4P
	 YTJDlREAzMtRYniD4ni6YyljijY5uK0+5rfKYh/RQK7qTiwSTQaFONUkeG0VL09SZUOg/
	 wesLr+4cuZdcCXlK3G49S7wAlXHDgs2DhX1Hv9NkOee0evz/rS8UW0QcCjHyeQi+L8ORb
	 pqoOwQEQu40icEilEQHMKKXLxvgqbvwoavsydKkiM6ihNTShUlLE6/SyYCBKymmG5Ajgy
	 jM3WB4nu3+kFENkZ8X4zyL+T73CXgSrKlEPAc9YkYxEhqVVw+K1okj9ZM+nT+NM9d8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=hMOaciDv;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29CC6606A31F;
	Wed, 30 Dec 2026 14:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29CC6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=hMOaciDv
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id A6587E83129;
	Wed, 30 Dec 2026 15:39:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798641591;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SAIfDpWZmBLJ1xrpzP0rURDn3wIMTUpPueVGMzXqOEo=;
	b=hMOaciDv5/eqVILDh20v7ThUtkPj1s9TwvMlvl6J+PIu4ipHzFvaGwTSXBcpiQL+hH08zX
	lkr59KQvPDRn8fqytUirT/g3fUll5JOnwy+Z/NRVHsZZZVWtsjhzLdgrJtKfzt9mY681kh
	qZFHeX1HqnCdXcQIXkBVG8BNG6LfhatxK011JfwIEW0rESBsnmxIZYXIQy8qKs7JRkPPdk
	EmY8qhReG2n+S41dd/3p6nT2u0ex33H1tGgdzSukQNOjQgNRcp4GjK7L6SmccKFvARorJ4
	FpkjxzZlQyBG/gc1dIRXjx5rDx4/ICRfk1ZMrcppSB0DnOl9QGS+Fggpw4/5Zw==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id 0B0XDct4FopJ; Wed, 30 Dec 2026 15:39:51 +0100 (CET)
Received: from p14sgen5.netbird.selfhosted (dslb-088-070-183-026.088.070.pools.vodafone-ip.de [88.70.183.26])
	by szelinsky.de (Postfix) with ESMTPSA;
	Wed, 30 Dec 2026 15:39:51 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: netdev-bot+sashiko@kernel.org
Cc: Oleksij Rempel <o.rempel@pengutronix.de>,
	Kory Maincent <kory.maincent@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 1/4] net: pse-pd: pd692x0: check the firmware state in get_pw_limit
Date: Wed, 30 Dec 2026 15:39:43 +0100
Message-ID: <20261230143943.1091754-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179854718083.2435140.7088393810085366674@kernel.org>
References: <179854718083.2435140.7088393810085366674@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, 29 Dec 2026 12:26:20 +0000, netdev-bot+sashiko@kernel.org wrote:
> Can a firmware update still start right after this check in
> pd692x0_pi_get_pw_limit() passes?

Yes. Patch 3 fixes it, as the commit message says.

> This is a pre-existing issue, but can fw_state get stuck at
> PD692X0_FW_PREPARE when pd692x0_fw_prepare() in drivers/net/pse-pd/pd692x0.c
> fails early?

Yes. Patch 4 fixes it.

> This isn't a bug introduced by this patch, but should the err_out path of
> pd692x0_fw_prepare() in drivers/net/pse-pd/pd692x0.c look at the result of
> pd692x0_fw_reset()?

Yes. This was there before, but v3 uses the same rule as for the
download command. If the reset fails, the ops stay blocked.

> This is a pre-existing issue, but can pd692x0_fw_prepare() in
> drivers/net/pse-pd/pd692x0.c discard a cancel request that userspace saw
> succeed?
[...]
> This isn't a bug introduced by this patch, but what happens in
> pd692x0_setup_pi_matrix() in drivers/net/pse-pd/pd692x0.c when the driver
> probes with fw_state set to PD692X0_FW_BROKEN or PD692X0_FW_NEED_UPDATE and
> cfg_saved is false?
[...]
> This isn't a bug introduced by this patch, but can pd692x0_sendrecv_msg() in
> drivers/net/pse-pd/pd692x0.c return 0 here when the controller never answered
> the request?

These bugs were there before this series, and it does not change them.
I will look at each one separately.

Carlo
