Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798311317;
	b=lDmb9B1/7mQGMq3nkOrpMnFPXUw+Bd/Mn2JAfRNubGKr6KkrrOyKDtflWVkZD+OodK4Y
	 Y8zRHiOxxajp96rcugHird9zF2KRtWeY+LcPt7cIQUI0BpoCwda7sifXFo1Okk0LknEtu
	 Fcz0VCJUyuaMrOtIT1j8404LXzBuAwlB3zIFF6eu1fzHl+zIXuxJbdrUwn0xSzLbyhwvW
	 M7mBS3eu8X3ASuukNkqhpd6S2RoumzpWytbh/+fFZVI/4Nx+ZEQ4jVpnWMaBmOwIFedkh
	 E89xRstjWEpILOJU3Ee7k52U6Mr/wUS+YHIhJ1ACrO8W03K9jiS6LwBTqAAf90lByaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798311317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=fvLc3iW65dK4tMizFIPhDtp43lKy+V/pqytEvudMfkI=;
	b=USaguea0gjhtS0miU6YiZ02e4Rj2N3WMuf0KyFJtgy66AnvFIfL20QVdhs2Z0GskzLD+
	 mnF+U1Vmxpf8kqRKPvbfsYzIbcZfF2SZa3UCdj5MhvznuEohvhTlD1JkmtE8zU6HX7835
	 PiwgchKRnoXYH4DTrVXxjQDXR8kRPRYvx6LBvZwRXkfsWcVFcpzWSQFLTClmlxhDBzvRs
	 Sw66O0MZPq41FMnKNLiw/wiQoqQflsVsF2b6LsXoLBq0Ue6D53q8JurFBUxlhdUnQ/aWo
	 sjOAPVCZRWpjk0LiGR72B5PhVEu6UJlw5njA+2TmD4p5BRhVELluN3d+oP3ktD72czQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=UWlzfiA2;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B5B606A31A;
	Sat, 26 Dec 2026 18:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79B5B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=UWlzfiA2
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id 2AFD0E82FDA;
	Sat, 26 Dec 2026 19:55:14 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798311314;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fvLc3iW65dK4tMizFIPhDtp43lKy+V/pqytEvudMfkI=;
	b=UWlzfiA2BzSbBjRikBlXhIUJvd0Hoy4zcefuodACbBGkgXKizrmFDv6UjAIUcWgFoJ9UUf
	VBrrAMvPhE42OeWmM4/a0Pa5ozq/jPm/McMplmnygCiD8aNMeFiqZqNmr1YUZKvMiIOAbY
	H582L32MExkzxlAqqsls1V0deDj0k11yJvkkcIPFEWw6LP+qmdM3XC6ozrnQUd1LxcssjN
	oJ14JdHPjolmxTWaShpw404C38hScsI6hj1r/VUhSWeEc0ZUVWVHIaXKFKgApeEMAh9hZX
	GQ+L2Cn+DZzZvXYKhEN5NJcMQ+mDTzKc0mP9T/0k76vSc5VqIUay2B7mV2a9eg==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id GZ7EALy5kt6H; Sat, 26 Dec 2026 19:55:13 +0100 (CET)
Received: from p14sgen5.. (tmo-102-70.customers.d1-online.com [80.187.102.70])
	by szelinsky.de (Postfix) with ESMTPSA;
	Sat, 26 Dec 2026 19:55:12 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: Kory Maincent <kory.maincent@bootlin.com>
Cc: Oleksij Rempel <o.rempel@pengutronix.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v7 2/2] net: pse-pd: add LED triggers for each PI
Date: Sat, 26 Dec 2026 19:55:06 +0100
Message-ID: <20261226185506.4061905-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <7bd285a2-3779-46af-9ef3-7ccc60eea79c@bootlin.com>
References: <7bd285a2-3779-46af-9ef3-7ccc60eea79c@bootlin.com>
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

On 12/14/26 16:28, Kory Maincent wrote:
> I will test it and add my R-by tag for next version as it seems you have
> to change a few little things following sashiko review.

Thanks! Patch 2 changes more than a few little things in v8. It becomes
one "pse" trigger with settings per LED, see my mail to Lee and Pavel.
So please look at it again in v8.

v8 comes after net-next opens on 4 January.

The pd692x0 net fixes are now at v2:
https://lore.kernel.org/r/20261226122442.3990221-1-github@szelinsky.de

Carlo
