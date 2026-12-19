Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797693030;
	b=U4EylrCdw9sjC7ESkebx0/JLkZJU0seQ0qx/szuk01eFO09jTq5gY3t5ICMmUlLzXq32
	 nx6PAHZ/jERKs2kv2eoSLl9Y241nhb+ypo4cVRrVAoBhH0+t4oxKcZgdYkMx9k0M+IQRR
	 xvTmDFR9R4LZ6N+/r/jU8VTyP8dyDx3l9tarJV2STbBB0MrxmR8TkVoCfd8PdsHcAFqVL
	 UXYsE3r3SBOoLPDSpWDJ7D1l/+Ss7MqajiCBOuAnQOEjX8lk73VYtwHFmbtRMbjmFXZFW
	 574dL3swCyn201DUZeUvr2qkSc5fpBs7XLA2ZL6UwBymQ/0eLVJow2tXMmaBJ+O1whQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797693030;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=VPHxorSgl4XW0+MJzTI4u9bS6IKD83trd82P+E5ji4s=;
	b=mwzveQRe6kuI/9fZmVYzVsnhribwZMBBjsmIe8zIJRv2RLfGc+qX3HxQhnOhOssfAgwt
	 2xIuoQU2qqsmbSJGqUeptSllyQyMQT1rKkIDjJC8QZx2+xED1lpG/7gNRbRmA7C5a3ZWM
	 MHWeXDlIIGwgoRYsos5V0KMqoh8jCcefIqby+wONZgC8X+v9D/844rQAmv7u7/swMIQ4y
	 2T5sal7Xj+B+5jpXi7buMeufDi7aNcGNuvHSwUCinD6TAeKQLIm3EDIlcks3cSKWu9OpW
	 +TNDVrMoDVeCoNJdIgJfmFll8jLZyUCFTHkpWMlGhuiq2aUXugdUl8Ruc4P8pWR8/lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+Br4PMj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3AC606A32F;
	Sat, 19 Dec 2026 15:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+Br4PMj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B89181F000D9;
	Sat, 19 Dec 2026 15:10:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797693029;
	bh=VPHxorSgl4XW0+MJzTI4u9bS6IKD83trd82P+E5ji4s=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=P+Br4PMj846fkMR1BpZnbvoIQXpm0nHtqp5P7Mn7Qb/SkSGMFqT/s8za5sEthkp9t
	 yz+vtW2VpaIImtuFAL737poKqW19l1Vwh5nE+EvtnYcKsKsLJZwaB2FdkaeLaMNAmA
	 wNkJb8+swlrEMIx4LIra+ueZdTcuePapcTBKjFH6ebXCK1iln414a61Z54uRTqEudm
	 +mMvxtMAAWZNshyf8LYAz4JcY9gzU+m/859tWh8L02GtREpqX8Lna3Fuss/Ny/5bwL
	 +NapBkqIT5DMzJsCSHIWumotmgnfQBqlc6Ux2sQ9skqNHYPF+MBWnDZtdoGvof7Iv7
	 eVd/YfZbVMSyw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACCBC39358FA;
	Sat, 19 Dec 2026 15:10:29 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net-next 0/5] net: drop un-necessary carrier off for
 phylink
 users
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179769302813.2357254.7847345878306415462.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 15:10:28 +0000
References: <20261216105015.599270-1-maxime.chevallier@bootlin.com>
In-Reply-To: <20261216105015.599270-1-maxime.chevallier@bootlin.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: theo.lebrun@bootlin.com, andrew+netdev@lunn.ch,
 conor.dooley@microchip.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, madalin.bucur@nxp.com,
 marcin.s.wojtas@gmail.com, alexanderduyck@fb.com, olteanv@gmail.com,
 willemb@google.com, horms@kernel.org, linux@armlinux.org.uk,
 kernel-team@meta.com, sdf.kernel@gmail.com, bobbyeshleman@meta.com,
 bjorn@kernel.org, dimitri.daskalakis1@gmail.com, daniel.zahka@gmail.com,
 thomas.petazzoni@bootlin.com, alexis.lothore@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 16 Dec 2026 11:50:09 +0100 you wrote:
> Hi,
> 
> This is a low-prio cleanup series for various drivers that use phylink.
> 
> It removes redundant calls to netif_carrier_off() in places where
> phylink already does it.
> 
> [...]

Here is the summary with links:
  - [net-next,1/5] net: mvneta: Don't set the carrier state off when stopping the MAC
    https://git.kernel.org/netdev/net-next/c/f8c4bb6b71d4
  - [net-next,2/5] net: macb: Let phylink manage the carrier state
    https://git.kernel.org/netdev/net-next/c/a8b5227fa4f4
  - [net-next,3/5] net: dpaa: Let phylink manage the carrier state
    https://git.kernel.org/netdev/net-next/c/6efb52337d83
  - [net-next,4/5] net: dsa: Let phylink manage the carrier state for user ports
    https://git.kernel.org/netdev/net-next/c/25e1797f3c6f
  - [net-next,5/5] eth: fbnic: Let phylink manage the carrier state
    https://git.kernel.org/netdev/net-next/c/2cb114e0dcc0

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


