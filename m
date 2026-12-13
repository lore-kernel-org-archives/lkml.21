Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797127911;
	b=k0fGxn/GlsLil7jmQv/4UCuQAEpTsaYlNW6rbWdofL3xxAJD96rM1Vnyx0g/0Pfs85o1
	 M22pMXI/+WEy4U2cX0xJ63vf3w4SvRigglB6jhadWhrUWUmcPlZXffHwu3qvLv//Ksoeg
	 lcQhe2GM6Hc7tGou357Q9d6Z09wr20gZRgB7xA3JSpARjXOI/hG6jh3hty+iNYsLYbRGa
	 CuOZo9WollKv0hYlV5twYjGsPnBwZuE/mGDCOYxX2I5bx32OAVGe1jfaxUCwLoQh8EBD4
	 rmOwTxoT5k1+zcnBESLbr7eWm1LXtiNoW7s+Wrkou3h4kBUD2eDy4gb8bhzkvEa1+Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797127911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=rYkawVBC7Gg1A2NpHhQ4GYrYgPo2Oaex1zRAH/J51Nc=;
	b=zbdUjYulk2RoWmmXzZM5+Q88eEgLPjEvJcUE98RTjrkJOHxMJHpg8jbsDUtRbB0+ZccA
	 QMGfMO6zA8bYjlWil7NpXOCbGaxeThAy+KlOQk/6v/u4tB2gGfDB3Y1d3q66vKcoNA7o3
	 lOFIo1O/OXNGvtuzKQ0Aoo9O3MbOZFtgqE9UNoGrezG42dvdpNd3AdyBDOcZ72ggWWC4Y
	 WIRnifWJdEnzof6vEzzTNiNGECpWbH7/OUVrUIH92IHPTrsRnXKlxk1HxHTR+D/9Eug1k
	 SyxtB20zR5RyQrYnSM9ku2/0wW2aj1mDs+bjd6ZR6x3gG4DzlFnRuxy7ZsdMTxmBFsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bNibo5Ku;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C15F606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:11:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C15F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bNibo5Ku
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b6202bd000so3333748c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 18:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797127910; x=1797732710; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rYkawVBC7Gg1A2NpHhQ4GYrYgPo2Oaex1zRAH/J51Nc=;
        b=bNibo5Kulishntgp7Uvg3vYJI7FAbtGXv6TLQ8E7BWOZG/Ig+o9RxeRCmyji1AcAE8
         pDlC354LRcrEu4yCLgjYldgX7rcn6faQJhBt/+HzrMdhrqeYxLPhMJOgHIWg8epbeMzI
         O3LmbDWc55MExWV/FPvpYFlZlCdrtBSxcNV2RfLZWdU49l3eCuGvi3spIHlJ0RdqCWjN
         iDWEjSN2/Ynceq+gSvyyBWsXgOMX7BYYVKePjzdW7uoeDSMCNzimtk8knj1naQR4BW8e
         a4cznVWX0M+csLKrSpmoXaptAd2qDII0BEQw3gEiTf3AWWFTcQm/9IF/29fQOZq6CTMg
         5nfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797127910; x=1797732710;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rYkawVBC7Gg1A2NpHhQ4GYrYgPo2Oaex1zRAH/J51Nc=;
        b=KJBQfZgqvd8RFH66rSL73DVJX4WUD2Ys8yS8e9QppFi0ulaJVaiuas2zzacWA7yj0b
         2x1QeZqjuXhlw+Hu/pi/3X1YT6qJ80sMSeIsL4eWKTBetOnlREL4yzEZDUgdRCYjeOY/
         t+0R2O2EfBGneCO/4gkaE0cHBrBYvJFYJrF59ylcsg+L0/C2zdyOCyK+3bDSINs0HVO0
         1B4CrKUpwUS748b+Z+CNVkWGAHporHuD0BNLBqOhotw0BrU1lmBz4GBIRusVSelIJSaq
         AdhdW2AvviACStr72TxuUe/quLuWQL5XnSoPWFPDldBkztO18RyDThi0r3wMTLF7oG21
         Gpaw==
X-Forwarded-Encrypted: i=1; AL+hErHUh6Kzs1g64V0ruI/QSlnsVN/V+n+SVXhQPknrxyx5Z0QNzxm1agiMV0h3O/rr9RcYdIXjkpQAafPpd+I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VsP75BJOVROM29I2404jae98O1vY/mBuWaHEIvuTbESdxh4Fw
	Au13X99A9cXqcmNIGrn2+/a5xgCKppXoW+RZTzcN1a0USuOFZkia18zbchePN3LRdk3J/WwkLJE
	WvkxdHQ9p5sanFrWVZe6E8uU6TuJ7qQ==
X-Received: from dlgt33-n1.prod.google.com ([2002:a05:701a:cbe1:10b0:1b5:df10:111c])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:b053:10b0:1b2:649d:dc23 with SMTP id a92af1059eb24-1b625341cd0mr1669257c88.35.1797127910264;
 Sat, 12 Dec 2026 18:11:50 -0800 (PST)
Date: Sun, 13 Dec 2026 02:11:45 +0000
In-Reply-To: <20261212-net-mctp-i3c-v1-0-f91e4d7962de@microsoft.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261212-net-mctp-i3c-v1-0-f91e4d7962de@microsoft.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261213021145.3409452-1-samagazaryan@google.com>
Subject: Re: [PATCH net 0/4] net: mctp: i3c: fix locking deadlocks and
 device/bus teardown races
From: Sam Agazaryan <samagazaryan@google.com>
To: Felix Marti <felixmarti@microsoft.com>
Cc: Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston <matt@codeconstruct.com.au>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Frank Li <Frank.Li@nxp.com>, Leo Yang <leo.yang.sy0@gmail.com>, 
	Bart Van Assche <bvanassche@acm.org>, netdev@vger.kernel.org, linux-i3c@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Sam Agazaryan <samagazaryan@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Felix,

Just a heads-up that patch 2/4 overlaps with a fix I sent earlier this
week for the same mi->lock vs IBI drain deadlock [1]. It has
Reviewed-by tags from Matt and Frank and is waiting in netdev's queue.

Patches 1/4, 3/4, and 4/4 address separate issues, so if that patch
lands first it should be straightforward to drop 2/4 and rebase the
rest on top (or follow whichever sequencing the maintainers prefer).

Thanks,
Sam

[1] https://lore.kernel.org/all/20261208075450.3594767-1-samagazaryan@google.com/
