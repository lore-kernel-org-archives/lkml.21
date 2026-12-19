Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715175;
	b=JyTfGjTtCMatco+PFnbrYliSDM5Gp0sCiZ7P0Lgxl9p5it6QQGbNR2LDOJfCBFCVlgvz
	 CpvPzOhKwYemGCx+GJnLTbgpON7Ut12gsvHiyUiQ47I4E4AK2aCpg1wOE7vspOOKHGBKl
	 ZOxj7K1834igG91KuUZ+G2U8YGXA5C49b3Qi07nwxRbpX1I7rocJaD4GXGrzxx+j03rdg
	 zzJO6H8/lm/+st+RqZYz4IxKTWXgaGrIM7lO3KwbpdlQarKrEcB1mOr4V+JQvG4SkcLVB
	 1HKCK1TQm1Mh4wO9rQ6dSD0FnrYt7BqzusbwKaDrIoY5+75l0jkhbHpOVar0LsJ/RKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715175;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=a/K0vptZ+SMgkasiYEPri1jbJ+6xadHQ9VCNssMJDl0=;
	b=no96zFGlbUs15hV3Wlx7iSWGrG3DsQ4TUYkInQxX1yCnzvkuyRRTiJ8qO3MOSt9QfieJ
	 FJ6j7hFiR9v6QoRI3NPS+US9XlTBe413NC3XHGqd/9n4WDx1pL5Wi1UKgQr7umjnD266E
	 rNccA+xHajDMPmAvwNw5lyzWJXlbTqCqlQsOwy4DtC7t0RmbropOA0a3vOPf98KBG746Y
	 NuMhYEl0M178wZe3yJqxnEW7+Z4sM9dfK33rOyUd33z0o4IeBj+80JG9fSrQON53S2cPa
	 OHX0/1gBVLqTTgbCh8kM7AqvuDWX8Fg8qBE249E2LpbGkt4IW0L5CB6pC1sB2sp5XWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLd0FqYs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD5C606A32F;
	Sat, 19 Dec 2026 21:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLd0FqYs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B99171F000D9;
	Sat, 19 Dec 2026 21:19:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797715175;
	bh=a/K0vptZ+SMgkasiYEPri1jbJ+6xadHQ9VCNssMJDl0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jLd0FqYseRPx9DYq0M0tPl/278oVdnV03jSGQBfDA8y6EyB3tl8pZn/s1D2kjwqc6
	 d7kirfn6oAhhrkUpmoClDOaJm3vsWPKCjMmeCO3MZWbVfQ8BEqimKiZVWmq4b90SeD
	 Bs8m5cbcO1+x3PA0odXFFNY22sOzOKdP7pHNQmn1XPphq2YOW9ejnCWyy2A0V9xX1W
	 Tyyq3MTG/J/x5JDvBI8n+LwsFt0+jj56HSxfB6Pk1cwB6RGwE2iBZyqpMg1UTAgSKS
	 R9EoVnrLkhMfq7fimY8QHRixafWjtB8wl+2mJdDLS/bzVxP3neTHSP9+CI59JYE3OX
	 2/xT+RoFaarBg==
Date: Sat, 19 Dec 2026 13:19:34 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: javen <javen_xu@realsil.com.cn>
Cc: <andrew@lunn.ch>, <hkallweit1@gmail.com>, <linux@armlinux.org.uk>,
 <davem@davemloft.net>, <edumazet@google.com>, <pabeni@redhat.com>,
 <nb@tipi-net.de>, <maxime.chevallier@bootlin.com>,
 <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <daniel@makrotopia.org>, <vladimir.oltean@nxp.com>
Subject: Re: [PATCH net-next v8 1/4] net: ethtool: tsconfig: allow selecting
 a provider
Message-ID: <20261219131934.7a36dbf3@kernel.org>
In-Reply-To: <20261214064136.617-2-javen_xu@realsil.com.cn>
References: <20261214064136.617-1-javen_xu@realsil.com.cn>
	<20261214064136.617-2-javen_xu@realsil.com.cn>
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

On Mon, 14 Dec 2026 14:41:33 +0800 javen wrote:
> A hwtstamp provider can only be selected with ETHTOOL_MSG_TSCONFIG_SET
> when the device already has an active time stamping source: a MAC
> implementing ndo_hwtstamp_set(), a PHY flagged as default_timestamp, or
> a previously selected dev->hwprov.
> 
> This patch makes it possible to select a PHY time stamper on a MAC
> without time stamping support. New phy drivers are expected to rely on
> dev->hwprov rather than default_timestamp.

This lacks context. Why do we have to select anything if there's only
one option? Cover letter also doesn't explain. Please improve the
explanation, and answer the unanswered Clashiko reports.
-- 
pw-bot: cr
