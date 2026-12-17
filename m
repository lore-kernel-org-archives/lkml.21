Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524623;
	b=dn0s+92rJiu3BgJTgobZIYbmO2u5ilVIZr7fDyh4hUK9U/633klI0pVeEn1DhNZwWj/C
	 UHEi7YXXGlR+rmmE1A9y6aIJr7VQalyJtAihwI2J6EGXGidFllvf+gjDJAk3aIS+27n1V
	 QoJlshKj1stAkFaTZ+f1PUMolKjc+OAXTjfE4WpOPpnkpFG/uB2VnTGDPeKagM6mHYTSH
	 qIxS7ajKYXbSo2ujZmIivJyIrisXlI15Sx5mGZ/22fJH3fU5IYg7ftAlzkEnPbN2tnQ55
	 N5Hn7ZhMIM00c+YNeIhHO2fmIEE8Z/97rUrfpA+gIy7kpOwqPLqzMrWbPzIxAyz04Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524623;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:X-Last-TLS-Session-Version;
	bh=+y5V1ke0RxPT6wlTs4ygfIOyPFxFMx5kyMhVe/1SCsQ=;
	b=d5UNV9I3YRvAy7TwC2cWZCAGa1/3Nqu3wT0fd1Sh8mg26aL0qYbzheeI3T5QJS9bSFCL
	 3QdD8eC+tgHtDvi0QBBVogNjGFWhuZbkrApyGCWRF2weSIKXaNWDcGuSs4pABdsn6QvGg
	 SJkpl2nQdF3ZMoNpCXUsKWceWUOmMVlKhVXrwPBBA6JNbyvNGQ/q1obMW98z2I+SOkTZa
	 4/FlVsdk62evdV1QTMblrR1aUid12rjHhbZvG2EWXVJp9wph3tf2QD8SBxf12tWjhQHaV
	 tR1k7TPIJCVRQf+FDFm5CqBD92wsgf+ej0x3ZIYMj3oQyyV9rkIy9wP7J/QbEhFn4ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JcTDxo2Q;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD7B606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD7B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=JcTDxo2Q
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D3C114E41A03;
	Thu, 17 Dec 2026 16:23:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A97DD60439;
	Thu, 17 Dec 2026 16:23:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D1069103C1F6E;
	Thu, 17 Dec 2026 17:23:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797524616; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=+y5V1ke0RxPT6wlTs4ygfIOyPFxFMx5kyMhVe/1SCsQ=;
	b=JcTDxo2QY+jPRGjLdm0H1w0FDJmvhp0IqIhu411DgeH4PkgxjbKPPwKl0OU5z89MDarOCo
	WscP+9XAF8dwpxv/5ey1q535Q4sPXJdVO9w8hI7RhINOKXcFb4Dj6eg2TOVsHL4pSFAeaC
	yi1AiPSeNge3wNIbavsceeCyxfzOST8Zuvvhxt87aj/zw/LjYUJPV/1HMjgLk7KWnD7GoI
	OxcshwtzYa4VGv37R65wJkE5KSyht/H3roRakNV6KkGzKPW8OfUfwk8IMN7gjtxWBSAmRF
	684i3rxlDhrkw4S/T6ffltOM4nMYwmUNJgWShVbrQ/7VErgP6xIKGB4zzjqWbA==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Mark Brown <broonie@kernel.org>
Cc: Jacky Huang <ychuang3@nuvoton.com>,  Shan-Chun Hung
 <schung@nuvoton.com>,  Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
  Steam Lin <stlin2@winbond.com>,  linux-spi@vger.kernel.org,
  linux-arm-kernel@lists.infradead.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] spi: ma35d1-qspi: Fix continuous reads
In-Reply-To: <4b958fa7-deb0-4056-9be8-4ae2b1b44f19@sirena.org.uk> (Mark
	Brown's message of "Thu, 17 Dec 2026 12:50:15 +0000")
References: <20261217-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v2-0-49a7b573eb40@bootlin.com>
	<4b958fa7-deb0-4056-9be8-4ae2b1b44f19@sirena.org.uk>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 17 Dec 2026 17:23:32 +0100
Message-ID: <87mrq3dgfv.fsf@bootlin.com>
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
X-Last-TLS-Session-Version: TLSv1.3

On 17/12/2026 at 12:50:15 GMT, Mark Brown <broonie@kernel.org> wrote:

> On Thu, Dec 17, 2026 at 12:44:29PM +0100, Miquel Raynal wrote:
>> The controller is arbitrarily limiting the size of the SPI
>> accesses. Patch 1 drops that limitation, which makes it suitable for
>> flash continuous reads.
>
> This doesn't apply against current code, please check and resend.

I just rebased on top of linux-spi/next but I didn't see any
conflict. Sometimes git am fails where rebase doesn't blink, so that's
maybe one of those cases. Let me know otherwise.
