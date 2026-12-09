Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796834647;
	b=2n8vaXJF0CGuqpqJKd1EFA+fPrhXOX+8u+na8GhAmLfoFKZeXEBv4WlPH77/KxC1lGA6
	 k4EogS6Qkcqcy5Ufr3+60tBY9pfrvN1Rtac6RMF52+uASA2AEHMiqQSX1uNZVTYCFiIiI
	 biptEgJU6/MXotuYriAPYNQYSTlYdU1Vwp7y7F90Z89dOJCzVC6pEMgHcXLWlu+Vamf/u
	 EN/QxXiuESdaRFQQS370IriOCoUCjDkXGy5RhmIGG8nWySHvJupKKXdElKqo1lIt1oSe3
	 xwneLvznhzfooWqUOidmbBCi6c86uS8xVYrDT1bAAhU8mwqk3BCDRYgHlmcWp77z4kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834647;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=hJSdq+eVlA/4Lx/hhQSMyJc4oD3ZYimzuysbEe7UqwY=;
	b=JC1bkzy9utC2kb3LFnCnOebXy/zwm2pQbcOrCVxm+/BLx3bTdIgnvrDKa0ecPaIxH1De
	 KBaekKszLo70mRoxLndEgchONzRzmhE3OYUubhJsXiIk5xKxkaSCrs2M7mP5ijrsPBuBi
	 pajVpt15z02ugNW4QzmwFJPnpxZwhnxAGJABMgrfQqGkeRgTPetBVlejnIuS3Ads/tSsl
	 Oa7yuUiww9ruKlc2sv1+N7idawWn/Sl4PdxB2I8kc5m/XhRAP52SxZYQsqm1/ulSZZoTU
	 YO99m6hwCYJ5H3ms8icerKM5R6BJyjdr78snNDN9sSLx35NK17O64AhUWw+ix1OUN2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=XCxxwOQJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CE7606A33C
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78CE7606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=XCxxwOQJ
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 7A07920025B;
	Wed, 09 Dec 2026 17:44:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796834640;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hJSdq+eVlA/4Lx/hhQSMyJc4oD3ZYimzuysbEe7UqwY=;
	b=XCxxwOQJCwIIqFsxKxnVcQ8mr8pCwuDRAhoQYw2n4HIyH+Iiz6JZpeaF8camb8f1YmC8fI
	f8temQ/tf5gHE5adRvSFWfvU/lx7HnUJ9rjqwCFLGnJYyd2z1Ny2f30Gt6UiHhfdqkDIIz
	ODhx7VKp7zzMT9WWnuWMv6KKjU90w/P6jtCFkguBXYfDpv7KDVn5TgfMFbkHx/WLD/nNJR
	m0ed8ePf4Xptj1jMe0ED3PCfH3A/4xGQm6dVtW28lsyUkPCjyH95yvWYsMwWYG9iXYmML+
	ActvSQ3wuRcTHtdXHW0XyhfcEqnrlWE/wYYAbq3f5xKdDIMKhgDOUUoEQf3Xmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796834640;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hJSdq+eVlA/4Lx/hhQSMyJc4oD3ZYimzuysbEe7UqwY=;
	b=Fso0jRZqKOyhZsB4PW/FrE9bp83gAJjpbYQomGsBeMPAOtPT+iicbw9xWSteb6sPe7Qr9H
	dnzD8sdesrPKIYACNA2B2IQsb4PjKTlJg0PMCF40gm6IuJC/J9jxp81UfPSGzpYZHGKKt0
	/uQBL1cWr7hNUUYhIsa6b+D4r5g67uIaCACYaEa8slRM8KSIyZWmTd1g367+iSawZR0VlP
	/X9roGrl6p6XgiPqESzU9jCCoBEmiB/o0m+5QbK4sfHGCTBFrqLXyBQHu2aNYpGDhO84NS
	k7lhFHS52LUv0CG+QmVYyPAPHZ0ZdZKJV3tBJdV5v9gr0t83NfCbaAxDj7fpUw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796834640; a=rsa-sha256;
	cv=none;
	b=Pm+32d3mS8Zop/HEEldCfw3AwaSPr224ITteaO9mvr9EKgu6IC9u2YFwTNFrQqRyxlR2O6
	J1d8/iWshmlFw6SqcwzKHVW35bPy+VLHsEH0HqQSH7NLuI/u9SqEWKy/SkMkhH6uvLLlri
	TJJQJaX01oTGv2bqsUBeUGBTiLL+5SpYiCl93oszHRoAUFYx2L1DxB+vyuZjPqFFvsY5d5
	RtGQNn0VoyhTNGg1CGv4Ch4P4ZsallhZlpsDs1Q5kT+idOibFQI7eTpGECK0pRUR5SnvYB
	/jRW/36swOjlMDW+DMIMtzB3/D6hWHb70yYR40Y5SptMRou1lxdw+/zJjRvviA==
Message-ID: <f8f90c78c985096d760a281f01a0c6c7f37a217e.camel@pengutronix.de>
Subject: Re: [PATCH] reset: eswin: eic7700: select REGMAP_MMIO
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Pengpeng Hou <hppiscas@163.com>
Cc: linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 17:44:00 +0100
In-Reply-To: <20261130131806.82196-1-hppiscas@163.com>
References: <20261130131806.82196-1-hppiscas@163.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mo, 2026-11-30 at 21:18 +0800, Pengpeng Hou wrote:
> reset-eic7700.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but RESET_EIC7700 does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
>=20
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
>=20
> [...]

Applied to reset/next, thanks!

[1/1] reset: eswin: eic7700: select REGMAP_MMIO
      https://git.kernel.org/pub/scm/linux/kernel/git/pza/linux.git/commit/=
?id=3D4b2a66be66279

regards
Philipp
