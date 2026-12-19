Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700818;
	b=mGoXkvsEsSAZgyxggvYmsCXEeBN2FKOtLnMaB7TtIRSJ87slQLXl7r00cs7Okgky9o9M
	 akgpt1RR9NHBN77LSEkBe2wpLJSjwWgb0fQGT7N/0bML5KeXppfcrx5tCtTpUAiD5nOJV
	 E/ueKl8Ot+VOzQ2M2tCYWlGz8Gjs8cYyjNtM9J8pXZ3TWe/PhHPX7iacN2qZebrmlnHhq
	 xU1fUvNC393T/xs0XVPpUUBK8PQYW0mPYviUmaSrFbAQMWAlPPtr4gcV5ga4dK9W8Y/5Z
	 30RErNdYS2jbr/zu99L+eHGHdducnquFOP9gu2i6m3vfe/A1erilgVZDS4qkIYRQ6Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700818;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=uu6kNca1VhIik3zxjawogu9hBvbzPW7ww4N5plHnli4=;
	b=RjBlFZmpIZ6jwRp6YEm7DR2jAGAO/ol9W47zbDiZo1+VdgyArdxs9p7zzAjeiR1v7ySK
	 960Rf3BufprVVud1bVHnIUQJtes29jTNMkUu32SAkDy/PeWles7MOfytGuE2kn8SQPgzC
	 2nGS4faAiPcLTU66MSzvWcT650JXqnou9HTxsLsV6pX5AuXRSzrRQl+/8gw3QNR68a/md
	 d/k8Ms8WiZt3MYHjs5IAOcFDu5hOaveTQX0t2iSnJRxk+6+PI0BksU4HFecaeiZ7AOYMo
	 q9olQnY7MKc8Py35MQ1foltQo5G0Bh+U8OZlTVkT5z3VnjvUE1Sf94ifCOLjS1NrTkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJb0d9af;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AEF9606A33C;
	Sat, 19 Dec 2026 17:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJb0d9af
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5DA11F000DD;
	Sat, 19 Dec 2026 17:20:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797700817;
	bh=uu6kNca1VhIik3zxjawogu9hBvbzPW7ww4N5plHnli4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jJb0d9afuIklB3f/6sqircRQoC3N4XIHj/3Rz6rSHqByT2qexkVSdi148qrWoCNWH
	 nhBQWpeB4cEJ7TBnBEsVtrYsp23hV9b5inDAWbzRMryKFrC2Gk4NlfgLpH142CkwZK
	 6AI/CRxBkNoQd9lIbnxh9EayVtMWSkHs1rGY1whfMUkT72ZkchpQwkBbLDsmDcQIUd
	 L8ph80MoWTza6skxqQgMU31mjZOrGmvmlpBwMMgOx44KaAVXmoBGWBmRilYWYSQIw7
	 lwxT6HF4cqjOjKzfeqbiWPrgXdFmAlaxEf9N0tocbKXv5zNhRACvlRsnFS7VlGAby5
	 GQukCff14hm2Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACADF39D0C2F;
	Sat, 19 Dec 2026 17:20:17 +0000 (UTC)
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
Subject: Re: [PATCH net] net: usb: lan78xx: Fix a display message
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179770081625.2405585.10942565183121428869.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 17:20:16 +0000
References: <20261211025130.12830-1-Tristram.Ha@microchip.com>
In-Reply-To: <20261211025130.12830-1-Tristram.Ha@microchip.com>
To:  <Tristram.Ha@microchip.com>
Cc: Thangaraj.S@microchip.com, o.rempel@pengutronix.de, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 UNGLinuxDriver@microchip.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, tristram.ha@microchip.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 10 Dec 2026 18:51:30 -0800 you wrote:
> From: Tristram Ha <tristram.ha@microchip.com>
> 
> The hyphen in the displayed message for using fixed link is not in
> regular ASCII code and so unsupported terminals cannot display it
> correctly.
> 
> Fixes: d39f339d2603 ("net: usb: lan78xx: refactor PHY init to separate detection and MAC configuration")
> Signed-off-by: Tristram Ha <tristram.ha@microchip.com>
> 
> [...]

Here is the summary with links:
  - [net] net: usb: lan78xx: Fix a display message
    https://git.kernel.org/netdev/net-next/c/b955da036627

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


