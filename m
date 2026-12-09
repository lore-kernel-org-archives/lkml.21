Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793640;
	b=4DV0d7KNlT0OK42Iq8dSRdo7IjJDaqHly7WjHlzpGMHk19/lSAzu+pEhDaUGo5q6azxn
	 nVX6KIlmIE2undq6/6FNCaKdqNbP/zve6/GgV5EZO+rx60ko2Tu3C09kcebZ/Sh10ZEUH
	 pPhJpn7R4RsTggVkJGskOXtipdUggnfXE33KQ78kq5xrk8+UrIriwRmLgN8SbGgOVEq1V
	 iDORXRKfbl1JEpdH1kVNzuWeeEqop00VkpCTVzZKKlC//qrfj5aV2fMyectjqEMYMZHNq
	 G472I9htVbhB1SIc+5OTau5LPO+w1G/Vq0y2mnD4N3Lz4OAxNpgEALex6LwrM+tBPfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793640;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=X+qGdPBvZn07UHDI/6V6UerhR6ja1vSCgtt8ChG+lfs=;
	b=0HExTCyHjJcoS7LPuClt0NRuBvGWaU/kOwdJfXxKdKAnB3deKbmM0eVpKAw2dAvd6G8m
	 /1CbXrScST5m8ylKvADlcuR3Sz/tH3cEBNBzEu3I2fiGnGaTsamyhGPWqecJGJ5JWRZ5P
	 /1NcL0eMl1QSBBcWq5hlWXXlontAmS3Wpuw4f/azhJeGR2xavwjIZS++Td3iZmQBILBWZ
	 IGh1IjS8V6TA0KRWD3m4w/xVuE2KqM1Rq/3iAgAJMY6NjzzFACWmrJKNPaB56bn6hxhIj
	 Y86QkFU6JjR52LRL91zlsk1ipnBYXTZNTDSMag7Gci4Mnizplfe7UxOmRC+I0F4JMUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LuIeOEY5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B72E2606A68F;
	Wed,  9 Dec 2026 05:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LuIeOEY5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 630091F00A10;
	Wed,  9 Dec 2026 05:20:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793640;
	bh=X+qGdPBvZn07UHDI/6V6UerhR6ja1vSCgtt8ChG+lfs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=LuIeOEY5rOHB57PU90gFqMqRdvwNi2IdZNgnXsccYjS0SKkCd2BKUNkiN2xUNbAZu
	 n83lFYhAg7X/l9xcrLOIiId0KRlKgX2KZEpJwcNN8HntSHqVDSY5EN4KrKCS4IX+n9
	 rxvKK9aevS4saosWe/FlmmZ6sMp7P4E7JadaLcmNmoWGIiThfpVd3QfFwhieekz6v5
	 Cq7QQDdWhnqBDJQ3Pk45NPCjbbe9ZMurrxS84VJhbOHmgF7CUkQHl+6Zj/D6l6fDaj
	 fuGfI4632kcMRYvMNAGRQ25P4tvbLc9EpN2zzyJWcY20AYH5jZr9N7efeAZVCP8GBV
	 +yFUYrDBgbAqA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B393808236;
	Wed,  9 Dec 2026 05:20:40 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net: prestera: size the firmware version buffer
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179679363890.1636849.3052222460274983538.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:38 +0000
References: <20261202051549.927-1-chenaibing@cmss.chinamobile.com>
In-Reply-To: <20261202051549.927-1-chenaibing@cmss.chinamobile.com>
To: Aibing Chen <chenaibing@cmss.chinamobile.com>
Cc: enachman@marvell.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  2 Dec 2026 13:15:49 +0800 you wrote:
> prestera_dl_info_get() formats the firmware revision with
> 
> 	snprintf(buf, sizeof(buf), "%d.%d.%d",
> 		 sw->dev->fw_rev.maj, sw->dev->fw_rev.min,
> 		 sw->dev->fw_rev.sub);
> 
> into a 16 byte buffer.  The three fields are u16, so each can print up to
> five digits and the format can produce 18 bytes including the
> terminator.  gcc reports this in a W=1 build, and CONFIG_WERROR turns the
> warning into a build failure:
> 
> [...]

Here is the summary with links:
  - [net-next] net: prestera: size the firmware version buffer
    https://git.kernel.org/netdev/net-next/c/f6ffdae7cb1a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


