Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.199.235.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831479;
	b=iE6cVM5gVPsJsnwh/2nbTuEtxHEEPrVtXk+QuhwxUpp1Ki85K7valfxRYkYfWUwmMxv7
	 5WmQ41Psv+DGhijpReRlXSzDYT/nMjO+QdICzfmxikxIPR9qz5wlv/eMEOly9vgmy1rAE
	 yKrxcmCZQmbFMWS21vQYAUvElMx62CztoFS6szeSNVA0IARFvf50Ors7Rv00OQSqwE5QM
	 J1DayZvSqNUn8fnR4LcJq7Ym7H6mA+O38PU4fG8TFWOh0uOAbvnk76nRbD+xHXsQR5vhF
	 YxxB131ksK3U92q1HmGKEf4nOhnlyJezP31XffwimFWzRKp16zGaeTGtCqCwlyPMCRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831479;
	h=DMARC-Filter:Received:Received:DKIM-Filter:DKIM-Signature:
	 X-Virus-Scanned:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JAYMqsKYYAmLMpCuPtz/UMZPzWPsI+CCAx09WW7AFnU=;
	b=oCPE/md2bCmKQrwrGHS0rVEcRuB6b3r6DY5L1WpYIiUmTQ7nhl0fnYZoRpp2VnUf+Xqu
	 zSGdqcVRwya6HxjQaVo+sM38u+23KQloD3xrR5+OBXNf98uOo/tbb0dtmvfUAKOhC1odX
	 JiOI5TbCL5Y24Ryz+hglzaq0fCyCp5SxK2rMSjCI/Xh5HIJyWbwN3BlK0OxaZBWTh8aiK
	 XVQ7xNci7/G7OrYjK3ZZ9nBe+Sf80upuj+zlMg7JZBwEIFtJpUXRVIbKirIjfYm2YvXND
	 eSX02aTuMbzxsGtFEVOT6gGRKAuf10l669e0HfH57r37ooB7Hg9aBqY/8RC5ZjMna2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cirad.fr;
	spf=pass smtp.mailfrom=cirad.fr;
	dkim=pass header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b="Kk5tqtj/";
	arc=none smtp.remote-ip=194.199.235.221
Received: from retz.cirad.fr (retz.cirad.fr [194.199.235.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71620606A334;
	Wed,  9 Dec 2026 15:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71620606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cirad.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cirad.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirad.fr header.i=@cirad.fr header.a=rsa-sha256 header.s=573E3878-7916-11F1-BF4B-F68474317960 header.b=Kk5tqtj/
Received: from retz.cirad.fr (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTPS id AE67820D176B;
	Wed,  9 Dec 2026 16:51:09 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by retz.cirad.fr (Postfix) with ESMTP id 867FD20D1777;
	Wed,  9 Dec 2026 16:51:09 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.10.3 retz.cirad.fr 867FD20D1777
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirad.fr;
	s=573E3878-7916-11F1-BF4B-F68474317960; t=1796831469;
	bh=JAYMqsKYYAmLMpCuPtz/UMZPzWPsI+CCAx09WW7AFnU=;
	h=From:To:Date:Message-ID:MIME-Version;
	b=Kk5tqtj/jF7REh2DaQCuS6/zrecAQ/3J8X/dvtQPargRblIq5+gM+NPa9W74EAx+i
	 MMDeHfXGC7z66Ouf5aevQKlT9rPkJzWbnsQJ7COfxSpe3dpsbdz9BKGwEmGRaoqxy2
	 eK/eOIsr4S/u6jQlo2OejHy/DbxYKgE4rEeZkhVP22pMAZGRzpcG/aDDMHoPMWp1bR
	 irDjHU59EW9z7wq/UC9CApccSsifeYnKUVMYH0M9UJb2FnWJHp6+C0gRo6wOmsq9c8
	 IjestKXO84t1ZrdT8nzBld6B1mcLALqj8r53nFoZyReRoJU/lmavfTAF2sDNSQdu0Z
	 WKF5NW8DRxHOg==
X-Virus-Scanned: amavis at retz.cirad.fr
Received: from retz.cirad.fr ([127.0.0.1])
 by localhost (retz.cirad.fr [127.0.0.1]) (amavis, port 10026) with ESMTP
 id D0CLNT9ercQh; Wed,  9 Dec 2026 16:51:09 +0100 (CET)
Received: from localhost.localdomain (78-196-243-100.subs.proxad.net [78.196.243.100])
	by retz.cirad.fr (Postfix) with ESMTPSA id 775CB20D176B;
	Wed,  9 Dec 2026 16:51:08 +0100 (CET)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>
To: Troy Mitchell <troy.mitchell@linux.spacemit.com>
Cc: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Mah=C3=A9?= <frederic.mahe@cirad.fr>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Yixun Lan <dlan@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Iker Pedrosa <ikerpedrosam@gmail.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev
Subject: Re: [PATCH v6 0/5] Add SpacemiT K1/K3 SoC timer support
Date: Wed,  9 Dec 2026 16:50:45 +0100
Message-ID: <20261209155047.615921-1-frederic.mahe@cirad.fr>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
References: <20261209-spacemit-soc-timer-v6-0-88c540359468@linux.spacemit.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi Troy,

Tested v6 on a Banana Pi BPI-F3 (v7.4-rc6): d4014000.timer probes with
spacemit,counter =3D <0> and becomes the broadcast device (oneshot,
1 MHz), with no new warnings. CPU hotplug cycles are clean. W=3D1 build,
dt_binding_check and dtbs_check are clean. As before, its IRQ count
stays at 0, since mainline K1 has no idle state that stops the local
timer yet.
Testing done with the help of Claude (AI assistant).

Tested-by: Fr=C3=A9d=C3=A9ric Mah=C3=A9 <frederic.mahe@cirad.fr> # BPI-F3

Fr=C3=A9d=C3=A9ric
