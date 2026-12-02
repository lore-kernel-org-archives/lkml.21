Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.208.142.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177615;
	b=rlhimfj3hTyrOt20vuYA9KA8ulHjzjWt41ZQgnYX+lWVtxJ8FvVWdDkB/uhsRs4VJtWP
	 USxBkuaqhWl+ioU1rry+gm5coyaAhsf44/gbcAh6RRXitmOg4rvwAlLBoI/rVc0a3lCev
	 DXCrRyspqg+DWLZNrp5D06rGioBFWgO7XaMSIriI5wjHmG1AC5pOgA59ep1nFKThoOjpW
	 7uOuFoaCkXhVjKsES5vFyTVUFmjMwlo/gYOmN1AsYsuZdmkw7MVXr/kZZRkhRmJL4dhid
	 u5afC/k05ZKOHwTPBU8nnOqdo7FYjgdBbPBrSyZCfp3ul19gtLQABMjhdBagRc58P6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177615;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A9x6V//DeVOP1Lpfo1ZMTkeDV20gmBc8TCyTn9aTGZk=;
	b=FtrofDX3KJ0FnjMdOOtemrYlYbOqkAYkCQ2WSWaDuXh7XMEg62yXysA+BxwpE1spn4Cj
	 GyhlCXsIxPIwfboV9DcBfZNZOeOtpWWklG/G5EVxT7dfMO2Sv5Y2ohZsVGR/GRUqEfNop
	 O5V5A47NXjvSr/2OS5xctg8ZCmrIDUvlolsOhjuCHy/vIq/YuyWEc6osBprdcbTwyYEWm
	 TIFt01l8q3kptAc9uGbdliGl7/JUuidePBv1lAyHkMbOeegHhfeh62RQt6U03MC+GYZ5I
	 jH3WRE0/W3gJvlDpDsmLgXxJ+/z9QhMQh2Nzxlx0NWjl3zZg/N/7sR3iora259nQ8yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelriot.com;
	spf=pass smtp.mailfrom=kernelriot.com;
	dkim=pass header.d=kernelriot.com header.i=@kernelriot.com header.a=rsa-sha256 header.s=kr2026 header.b=n98EtUYB;
	arc=none smtp.remote-ip=74.208.142.49
Received: from mail.kernelriot.com (mail.kernelriot.com [74.208.142.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84904606A31A;
	Wed,  2 Dec 2026 02:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84904606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=kernelriot.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelriot.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelriot.com header.i=@kernelriot.com header.a=rsa-sha256 header.s=kr2026 header.b=n98EtUYB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernelriot.com;
	s=kr2026; t=1796177608;
	bh=A9x6V//DeVOP1Lpfo1ZMTkeDV20gmBc8TCyTn9aTGZk=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:From;
	b=n98EtUYB8t7E8qF9dt6NkuHRXMNY98lDIr4/Sij3Dck1l+q4eqdVVSkZJ239HqlCl
	 O1oEHEKO2eYeMFlNJmE6aWNNlBRbaMfPN/JLDR7oaETynhMwyHoNw/Z2oFrcNF05d+
	 UGcqGonP+C7JMy+TkfQzOC94ubwkOk0b+3GxlJLLYzKscsnl25WX+9SqAdPeAzyCde
	 G2Ddpy+ev3Xg3gQ75Z+xEnKURWKBR6Bp/OCKTz2/yvXqAnhL5Fqe4TCMLWjLmhnrwQ
	 HGnUTjzQOSdkGKZOiylneZZvAQwcm4pXzyxrIEvW/TiBLIaKTYElX/83GCEcoofkIf
	 9Ut4j5RpmsH9A==
Received: by mail.kernelriot.com (Postfix, from userid 995)
	id 7F31981A57; Wed,  2 Dec 2026 02:13:28 +0000 (UTC)
From: Magnus Leatti <magnusleatti@kernelriot.com>
To: netdev-bot+sashiko@kernel.org
Cc: Yao Zi <me@ziyao.cc>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Sai Krishna <saikrishnag@marvell.com>,
	Giuseppe Nespolino <g.nespolino@gmail.com>,
	netdev@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v3 1/2] net: stmmac: dwmac-motorcomm: remove the device at shutdown
Date: Tue,  1 Dec 2026 23:12:59 -0300
Message-ID: <20261202021259.2025141-1-magnusleatti@kernelriot.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179612030127.3146.1025291153395765710@kernel.org>
References: <20261130101700.1715598-2-magnusleatti@kernelriot.com> <179612030127.3146.1025291153395765710@kernel.org>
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

On Tue, Dec 01, 2026 at 10:18:21AM +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Can stmmac_dvr_remove() now run twice for the same bound device?

Same question as on v2, and the code is the same, so same answer [1].
The failed power-off is one more way to get a .remove *after*
.shutdown. It doesn't change anything.

> [Severity: Low]
> The patch carries a Fixes: tag. Could the commit message say what
> user-visible symptom it fixes?

Yao asked for the tag on v2 [2].

[1] https://lore.kernel.org/netdev/20261124130610.3254004-1-magnusleatti@kernelriot.com/
[2] https://lore.kernel.org/netdev/awcOrnah0sKdqqSn@pie/

Magnus
