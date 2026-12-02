Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240091;
	b=BR7wVHih0hhyfYZfz1QwnovGNpASBE3lFMmA5Sncs9JNw/Lu1vCihwnpuwdOaikzPrBI
	 Wd58fGeR+WEImbCGWP5B9vums+fZ9eXfIDIIVrPY+XJUrMAPm082aB3vuoNNfxAtT1+Up
	 XweGjL4gwM0x+zrQXgdWNVz4f8lAQOeGBQxmJVlW3C5xPj8ZgJtQdKc0ACtNaU0rxOx/Y
	 8sNOiE0rLb4ePxqajpDoKUILPJOsMPFaPE0bR65ltGpjshghGL2EamLfMGCV4LQKUALpj
	 TFEzq4iGby4RkWrfyTcabTTD8/AQKPKYSSMMUzmfkvOYYHWDZO4j5tugWc0Q3iR6hMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240091;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=vHa4EQiUaAi+fuolZshetLOCQlooWZY+FTQLuFW6TRk=;
	b=ZrdMoW1NOj/H1GlVRh1cGU34Q8x12lzpOLJlPddq3OeyQChM5cUqtAndZpDj753GXIsJ
	 jHkC6GGi36IblOG+aLo9VdFHy85/NKrpNLAUnHKOcIxZP7zN5XwVd1+M4mXPLAhDzOWkO
	 Vj5j1oSmC5HRoF7m9ugB7u0fvhm/arNb3nhgnBj25qLZuuVqCrm6DmOA9P7AEFKOX4J3q
	 rF/1sX6rD5Ab/Kx4lR0c3U1escEhnD0F6zcdKWJDdNETZyzzJz2xjkuMAn0tTreESpwgu
	 NUX1CNYInUHBGQ0DBWYfprSr7cJ7ApZsoU3lqsutqxXm6LwYW2//EsSfWZXK4AiNJIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=titKYXn3;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A47606A322;
	Wed,  2 Dec 2026 19:34:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95A47606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=titKYXn3
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net C458A40904
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1796240090; bh=vHa4EQiUaAi+fuolZshetLOCQlooWZY+FTQLuFW6TRk=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=titKYXn3mmcaUGJTMAoD7gMycCDuXCR5k1bDP9r2m7CiTnMG8k/BGDxtD3fPjYT9E
	 HScWC2o/hZZaQlcBbBsSEizesitOavhV4BcW1CK7Av6pLdTFs3JGQYxKa179JhlXNz
	 cO4eetM713MLRZHJb7UE8LnhhGalXUFcvrnkTY02m9AxjyN8POkMxChoDQYdzDtFam
	 riM29gCrfimrpWdF3kyG6C+/eGJ6g7PINE0yUKNIHvJ+jsGlzOjblTovGMVCbndmm4
	 gU9yHR+twnXLKUmo0cPUEpWEg1jAN0sh5drghmtD+vfYip0V3Ob3Bj7UNRnaivrQ/F
	 ASpgr03lHVOGg==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id C458A40904;
	Wed,  2 Dec 2026 19:34:49 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: Akiyoshi Kurita <weibu@redadmin.org>
Cc: Akira Yokosawa <akiyks@gmail.com>, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, Akiyoshi Kurita
 <weibu@redadmin.org>
Subject: Re: [PATCH v1] docs: submitting-patches: fix literal block markup
In-Reply-To: <20261201091552.1462625-1-weibu@redadmin.org>
References: <20261201091552.1462625-1-weibu@redadmin.org>
Date: Wed, 02 Dec 2026 12:34:48 -0700
Message-ID: <87pkvjbhnr.fsf@trenco.lwn.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Akiyoshi Kurita <weibu@redadmin.org> writes:

> Use double colons to introduce the two literal blocks in
> the From Line section.
>
> This makes the code examples explicit reStructuredText
> literal blocks, as suggested by Akira Yokosawa.
>
> Signed-off-by: Akiyoshi Kurita <weibu@redadmin.org>
> ---
>  Documentation/process/submitting-patches.rst | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)

Applied, thanks.

jon
