Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.127.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798287093;
	b=ijC6qZvRWEiHqrPYFFVVnltBoU/lmRo/PwihQyjKUgBhZ5Q2dgfraOAbDOMWYYpER3Ut
	 gJZImJk7+48R/e0WAUPt0QJOEyUV6kuJcwi3x3S6YM4SBibP8Iuwq1jUPFrk9Ivx5UB6C
	 fi4DvH50xHxzkMP6A/495SyFwJGo2Ah9evdVBqLNCAjrhdchLvSSOu44fcCFLRmCqBCEU
	 JFm704V/vUll559FOqz6kpE/nnZ856M/zB5PUMq4S3867Ai3gS7e7z7YccSbx+1oHWf9C
	 8jxysJYDlA0cIVEoFfDe3eZ1MApZZbouz8G6cwLZ3PxnJVk6MUXb0UabRQT2Bg+IJgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798287093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=vqr4aA0yTPg6J9ICXDmkohWH0Gi+BmRW1xH/on9Umac=;
	b=N3byqmlH63B3OObosZZZfn4B2AcEJq3V2LWvEBaZjG/T+5/MTJSAhY4Wr5CXpT6SU75m
	 HYH/AZB/T3BDj/sNx2c5CBNEuLb9NyNV6Vu1eRzqDc85Iu76If+e1sNOCWWuyKvD4yCyA
	 ip5vA/PWczCCm6VehNPuzfleasoB68Chtevzznmss1j9EfHSSfiTbx5Zv6PecTi/SP9Q3
	 2rBf2qW8qlLvgxNDds1ON2EptEI6bFQBlYPAWd7rU3AJ1tVDu16n4FfAqvQmU3PWDPFXU
	 XBp1Y0bb5F3cOkTD5no245wex4Ae2vM9PyOkhtvXpxve6Yp+cTkJVAXmMmUtUw+0fIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szelinsky.de;
	spf=pass smtp.mailfrom=szelinsky.de;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=eEQzdNIX;
	arc=none smtp.remote-ip=85.214.127.56
Received: from szelinsky.de (szelinsky.de [85.214.127.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A28BA606A323;
	Sat, 26 Dec 2026 12:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A28BA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szelinsky.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=szelinsky.de header.i=@szelinsky.de header.a=rsa-sha256 header.s=mail header.b=eEQzdNIX
Received: from localhost (localhost [127.0.0.1])
	by szelinsky.de (Postfix) with ESMTP id DE23AE8322B;
	Sat, 26 Dec 2026 13:11:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=szelinsky.de;
	s=mail; t=1798287090;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vqr4aA0yTPg6J9ICXDmkohWH0Gi+BmRW1xH/on9Umac=;
	b=eEQzdNIXn6Mf+UTyie7T4OOdVLKCRUxA6LjZkRiLTWXleN21fa14dfuFtHeehSIlmWQpdr
	U5+az+b65AddMc+gAr0mrDEJonZWcH0fr7KS8ME3F3a/X0f61tIi7TsNNFQXl4qoMWVFNG
	d7davY5usjnqQaqZKchJE19YMt5Ceez6BYblCCmBMOAyzBpimzJwf/Grz+YNSPl7tTvSi8
	I8yECX0B3hD01CcZLKdA27NdXkuH3AkwhRa2RVieP5OAmyfJvmbBBCbrHkIqzL1UWtMjCP
	sLZFvhiAAEPF5hqT+tATwDqcEIhV14EZYTh3CXViHNbZNutA64DuOLa+PILD8g==
X-Virus-Scanned: Debian amavis at szelinsky.de
Received: from szelinsky.de ([127.0.0.1])
 by localhost (szelinsky.de [127.0.0.1]) (amavis, port 10025) with ESMTP
 id fpeXkvAzgRtA; Sat, 26 Dec 2026 13:11:30 +0100 (CET)
Received: from p14sgen5.. (tmo-102-70.customers.d1-online.com [80.187.102.70])
	by szelinsky.de (Postfix) with ESMTPSA;
	Sat, 26 Dec 2026 13:11:30 +0100 (CET)
From: Carlo Szelinsky <github@szelinsky.de>
To: Paolo Abeni <pabeni@redhat.com>
Cc: Kory Maincent <kory.maincent@bootlin.com>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next] net: pse-pd: pd692x0: log a firmware problem only once
Date: Sat, 26 Dec 2026 13:11:23 +0100
Message-ID: <20261226121123.3977697-1-github@szelinsky.de>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cd05f3d2-1e24-4004-9159-f38e4ffb12f6@redhat.com>
References: <cd05f3d2-1e24-4004-9159-f38e4ffb12f6@redhat.com>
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

On Sat, 19 Dec 2026 10:34:34 +0100, Paolo Abeni wrote:
> What about dev_level_ratelimited instead?

Thanks, I did not know about that one. v2 uses dev_err_ratelimited().
I'll send it when net-next opens.

Carlo
