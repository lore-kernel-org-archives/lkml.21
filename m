Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418233;
	b=vmewyBgqeLYf8DcvjLwf8uL0GpDrWX6tzjosKHI1ISr4H0w04SvjmvAHCH0jnNs+1ZOz
	 BsZtX9iCRyvRI7/OJpULY32QLKdTtxCsST/Vt8eu7SSKfCbrAEGtNQT8rXSoOO6ENGgfx
	 e/hIaChDaGAStDsIJi7UgoFhs3tIk8IIdVuTd9BHJXxMC3dFSaEZdxTSfxZHx3Wh31sDz
	 NG1uMj4TbmSogPQcWDP0fw5VpYy/Z6RKCKFr5DVk4IQX6kVQf42OUS5ff6gQfxX8wypg7
	 RbJRPioFJqPrjxzTMnq4lHufVKq07lbfEJBKRHdAlGDRRYFO4CWH/W3HVEcfeakVtMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418233;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=ME0Jmhbj7ilTgugsjFnElXvMnQD1Y+NT+nbnsOWHmK0=;
	b=fzqxLcd7HiGj2IOz1dIU/r/WuqUaZuK90Kud7F5GB8Lmvl3qgXKnjIQHvBXhUgcg97Xj
	 p0hXZfylsfzLk9woilK7ntNwxTB6CGSMtLPGLDHKb/iZ7lfTG6gOfIFVScxaMV+2LMgpj
	 LnOBE62fWlKuiown4ffxP5xLGijiJI11ffbyWU4i3TkHUSSQiA1sTBWtRQWTM3dxSLYYF
	 ZBgfdy67NgVtMWVdMTlr3VYvLONDCxsHdv7ItwMXyHgVPzpMhUcsOliAZ8io+wRVh8VRm
	 V0Kg6ac+32JWLyRd7ZDVjSs2CHFeyNGt7yGt1xcOboZQFU40fYXfDpTdAUGzVVFypXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=RcQPhw6w;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A42A1606A31F;
	Wed, 16 Dec 2026 10:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A42A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=RcQPhw6w
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id BD012C0728F;
	Wed, 16 Dec 2026 10:50:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A7A9960887;
	Wed, 16 Dec 2026 10:50:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 09DC0103C1EBD;
	Wed, 16 Dec 2026 11:50:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797418224; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=ME0Jmhbj7ilTgugsjFnElXvMnQD1Y+NT+nbnsOWHmK0=;
	b=RcQPhw6wt+EPZGAb3znLQVx+5TdUVv6kinHWXspryPWAI8zO328tFgYaSY5sJ55v8NvqCv
	fmc0KtrgUodaF7qK1AaV63oVlBppmJEgmOUwlchPpF/xlf5gV/RfAxzHhegn/Q4osFXcfD
	j6H5PdRcCChURwgjdnE+KcJs3lLeToFI6TnUyH2Q4xXuA1zrtWRC+NbTL2pcrHKVyTThRe
	3/3ysDtY6y7H0S//HAbU7dNUXBIq3prmOK8d/G0dvvxe+S8FkUsbH6IAv5Gg2ks4Dvthsu
	fRQVRK7BuUx8sdShaRBpo3mEYEdGckVOuw+kB2q+9Xy+knqCF7hm2b+DNrLWgg==
From: Maxime Chevallier <maxime.chevallier@bootlin.com>
To: theo.lebrun@bootlin.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Conor Dooley <conor.dooley@microchip.com>,
	davem@davemloft.net,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Marcin Wojtas <marcin.s.wojtas@gmail.com>,
	Alexander Duyck <alexanderduyck@fb.com>,
	Vladimir Oltean <olteanv@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Russell King <linux@armlinux.org.uk>
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>,
	kernel-team@meta.com,
	Stanislav Fomichev <sdf.kernel@gmail.com>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	bjorn@kernel.org,
	Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>,
	Daniel Zahka <daniel.zahka@gmail.com>,
	thomas.petazzoni@bootlin.com,
	alexis.lothore@bootlin.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next 0/5] net: drop un-necessary carrier off for phylink users
Date: Wed, 16 Dec 2026 11:50:09 +0100
Message-ID: <20261216105015.599270-1-maxime.chevallier@bootlin.com>
X-Mailer: git-send-email 2.56.1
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
X-Last-TLS-Session-Version: TLSv1.3

Hi,

This is a low-prio cleanup series for various drivers that use phylink.

It removes redundant calls to netif_carrier_off() in places where
phylink already does it.

This isn't a exhaustive cleanup, some phylink users still call carrier
management functions but the remaining ones need more caution when
handling that, as it has real consequences. For that we may have to
resurect the "phylink_carrier_block" series from Russell [1], but this
is a problem for a later year :)

All these patches should have zero visible effect, we're merely removing
something that phylink does by itself either shortly before or shortly
after the call is removed.

Feel free to defer this really, no rush with this one.

Thanks,

Maxime

[1]: https://lore.kernel.org/netdev/E1uAqY7-002D3e-R3@rmk-PC.armlinux.org.uk/

Maxime Chevallier (5):
  net: mvneta: Don't set the carrier state off when stopping the MAC
  net: macb: Let phylink manage the carrier state
  net: dpaa: Let phylink manage the carrier state
  net: dsa: Let phylink manage the carrier state for user ports
  eth: fbnic: Let phylink manage the carrier state

 drivers/net/ethernet/cadence/macb_main.c       | 3 ---
 drivers/net/ethernet/freescale/dpaa/dpaa_eth.c | 3 ---
 drivers/net/ethernet/marvell/mvneta.c          | 2 --
 drivers/net/ethernet/meta/fbnic/fbnic_netdev.c | 2 --
 net/dsa/user.c                                 | 2 --
 5 files changed, 12 deletions(-)

-- 
2.56.1

