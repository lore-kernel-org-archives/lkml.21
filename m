Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247673;
	b=3+4U2CoPiTqwrglqhpCPzzsOqFedxS2ab52/On/EQ8MH8AGd0liFCbTahKl2N0vu92k/
	 TyPzOsW2EyynD/GaRisuRUj3N5m2/qDaI69Fyg+HbIky1HPtjiAkqxwH0vToiLkZNhPxg
	 MzVhbWMkhBEAWp8DBodH+nspYH5YSkbXmkeTTETyFSINkEA9GRdd/afSwOtXz7cIKkvn7
	 OWL3kX2IfOKlwZ+JTLL/qYCkD2RY7qeJNDod70Jd5faFIDd0rHl0WiDovKVWxIutQ+rNS
	 PIDBfCESM8vMue+woriyN8RP0O77U+e2g5mWuHx6yie3+4E46QxJ9kGcrBZFL0zWSSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247673;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version;
	bh=PUOjYSFD9aTM0jmZSohD1X7AXd23mYcoe3jVO7j1h6U=;
	b=X52r5Da0eVgWQE4aY/6p0BaT1fN2x3pxh3Jlo50bKgDpRn9G8mEFdoDegpMs0GzFJty8
	 ofzBw8/LOLJwv4maBWeoG2wa5ot4M2x7A1Fd/tGKwH/+8i7zzS6MkZItKQn/P5rpJsRBJ
	 +KrE85QrBYbdz7ub2x+roYgQn9CzIcMWpdE8ewqn8HvotnU7y9TE9YVaidWYX1zqJEqLR
	 GQcox5M3A6OWJBDLGBrn1HLtfI5Rh9ztv7uCg9XGiTPLRXoTWvRjzijSw5TiJb7zZjgd4
	 2kyVE1yHzpAJbCJoiJROOApPY1dMbOcLM8Xw79wXdHvEVflItoaOB32sjycPnQ86Hqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JgC8PD+w;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D133606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D133606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JgC8PD+w
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id DA8564E41851
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 21:41:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9EE816075F;
	Wed,  2 Dec 2026 21:41:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8F01C11EA1DDE;
	Wed, 02 Dec 2026 22:41:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796247670; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=PUOjYSFD9aTM0jmZSohD1X7AXd23mYcoe3jVO7j1h6U=;
	b=JgC8PD+wwNwDxq1FNXcB92bXCxWfpwQ7as/E44lX00iSPx9y9Z9o+L98OarKYkXWe4uYRI
	TB3dRFf60+41pGLPoZdgbz8ACd6Y9f2EMG9n2m8zdVYzrUCyXZ5C0ulLnCSsMi/QuxV2LT
	/J36T/ceihD/pChtZeLUmK0IuhMyAfu7z9on/2OLjwaS4nxxfVyemGFmpN0chCogtpQbQL
	5Gd7BQOafQamMyDwYBaSMu/H3qDaYF6Y83JO9zF0e3ZIXThY0+MVyEHpOFwgZrcj/P811e
	XFdrm0pMfAUvN+TC1vBDLlWLF1PhHLnHkLYco13vgGj9IuoBFJQ+/cZdp+Qv3w==
Date: Wed, 2 Dec 2026 22:41:07 +0100
From: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: Boris Brezillon <boris.brezillon@collabora.com>,
	Frank Li <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i3c: master: Fix i2c_dev_get_master_data() reference in
 kernel-doc
Message-ID: <179624765939.680200.1556511434737519282.b4-ty@b4>
References: <20260912101446.86506-1-kmehltretter@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260912101446.86506-1-kmehltretter@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3

On Sat, 12 Sep 2026 12:14:46 +0200, Karl Mehltretter wrote:
> The i2c_dev_set_master_data() comment names the corresponding getter as
> i2c_device_get_master_data(). The getter is i2c_dev_get_master_data().
> Correct the reference.

Applied, thanks!

[1/1] i3c: master: Fix i2c_dev_get_master_data() reference in kernel-doc
      https://git.kernel.org/i3c/c/ff03fa21205d

Best regards,

-- 
Alexandre Belloni, co-owner and COO, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com
