Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393410;
	b=ivuCEFgA60GqAzBhKFE6ypWHegbnCHMDTUkdNmacAoTQOpcQPB+eNsYHcMl0XfauN5R5
	 10WNdiKJG5WStuar32QjrcPLmvIAk4k66DXU8OAjWxVfLIeHlJv2MykX16+y80kBLbFaC
	 tegMAu5USNRjQJ7MO8ePbhvBY30CsxH/AGru7g8kbQ7rIJdLVMkImFgzGul8MGhLOjpHE
	 3gdHTLrJrmlDMjXCrfwvDZxITTi2YOlUyVCM8vzkXgTPDZPtdpMvqDBaPt1Tl5Kfmwqxl
	 8m1vX9SJB8O5lR7ieaSbQj9OJCKqN5SWlIoc7v071B/BMApzDpK7UC85nlNp3zwIg7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393410;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=c9NQOiZ/dDbZQm6zDCTn7AH0RZUvxYf2frWk5TmpZxI=;
	b=ZSjbRCogjDSevWlqZfol0OCQIZttohN1eVNrTRaF5wV3QJ2waz8Y9BQ85CPvPp4ra0TK
	 kvu83xcRRjvsU/RtT/Y9bVgYuchwtAfIzCpP3dfFX8SZtT1Etkp9TDIU+iHpaRuoVrrtI
	 NMBaGyBMmDdDay2j4Sq6nDiIziFdWuqBLS652lS6aeBoIBMjmt47/JEn60rSSAI31REV8
	 i11zylQ0w+WEdF+NCWIk2+8fW5fVp5Jn1ELpmAryLXvw8aAI7jtt82i1cFiqvD1nPaRuM
	 5Hs1Ai8kZbNSk1MOWzG9+DKThWbuzwBHMtfzsroTaLIkrEAQCBGpBScdz3hUkGFy5fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DBixvwwT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86F40606A322;
	Fri,  4 Dec 2026 14:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DBixvwwT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 277CA1F000CE;
	Fri,  4 Dec 2026 14:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796393410;
	bh=c9NQOiZ/dDbZQm6zDCTn7AH0RZUvxYf2frWk5TmpZxI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DBixvwwTeJar3kiP6H80pFeWeKhV+7YoA68KfHAKl5A6E1Yurkr6tkfK/T9/NLZJd
	 Cnwc4fQGqCzMNV036Kn9hsI9cfkJ1cIbL9TwrWj93BFsJxYSxCauF0D8kgtDb7mV5F
	 Asr89yYowMaPkzS5iEPM9ekhSmTiWUilaCDTA7znttvr2F1dlS6/Va92QU4r5jenYS
	 2vyzIGcrVA4AvEouEz8/FfJsggDA9HVxCl0WHLGxC9ZhROcClPNsgqQirkF/Al/Q+d
	 w5h6hGL3nUMxa8CqOnCvLlHvsCytUVEJbNcDHjQzElPyP4d+AKRGoSD+CjzI8lV3O0
	 uz5rsaNO7PYZg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA983808236;
	Fri,  4 Dec 2026 14:10:10 +0000 (UTC)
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
Subject: Re: [PATCH net] net: pse-pd: tps23881: fix the disconnect event
 decode
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179639340864.1179749.172091750491327627.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 14:10:08 +0000
References: <20261128100648.3237097-1-github@szelinsky.de>
In-Reply-To: <20261128100648.3237097-1-github@szelinsky.de>
To: Carlo Szelinsky <github@szelinsky.de>
Cc: kory.maincent@bootlin.com, o.rempel@pengutronix.de, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Sat, 28 Nov 2026 11:06:48 +0100 you wrote:
> tps23881_irq_event_handler() reads the fault register into ret, and
> then overwrites ret with the return value of
> tps23881_irq_event_over_current(). That value is 0 when
> tps23881_irq_event_disconnection() runs, so the disconnect bits of the
> fault register are never decoded, and no disconnect event is reported
> from them. The read clears the register, so these bits are lost.
> 
> [...]

Here is the summary with links:
  - [net] net: pse-pd: tps23881: fix the disconnect event decode
    https://git.kernel.org/netdev/net-next/c/fa9460672077

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


