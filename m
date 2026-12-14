Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=64.215.233.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282166;
	b=BIPUrpe020ZU/qalV2O7XbWyLRkkffwh3EFki4zOwhhTPC9r9XwxWzLs0ElNwouZx01S
	 lnUvNtGJnc0uFMf8/eeMp1I6GauOY7CZsrMJOCqPFet89Udc5crBsNIJRSYxHi+nrUQIq
	 7gFjKQ+KVZJw0oq7JuWpce7ZV30uQlfH0kZogiJsK4FLIruo3BPqaV/dxgqEACfx1Z1N3
	 xJafIqMpZz5hBnN03vVW7Ms395wYSiUPhNbxu/zsq7PPvX0tseuylS5kX/cq20Va+WUYb
	 eBodiQ7fQVTwpDku5I+65FFnsrq08xrnn7OhyPHVEfmmZmnW+HAWYnidAZN2dRa2C5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282166;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dwie7zzbzkRxFo09H7TPEvgYgZj+GrWKVcmPYA7JtyE=;
	b=BClyFQ2JxNYY6Hhx+5VfS1mLOuLeqcCBGHgOPr3NsE056y89oXCUZM9oqQCAgDzKyojc
	 HBsPisfniZzzNsgZs/7ZFXQ7eIusMA4c6SVEAUE97GixltOBbPPhFinthwiTQaUBopXZl
	 Jx1yZhw8ne40NASJIm2X5t+6IeJPoyMxHXfgHHYhwhOcwoPdwe7mQbGnhfM6ynkdPAKST
	 qU71eKLAH/rFCTcOVVDArY3no6yzAxvABNADaaFiL6khqun2f9Bn/AtctTiRwT42kAU5A
	 XtFoE2pyRQHXRT69biz3GX9vgj8T/F5tkHbzX2EcD2MHZMvq8qRZ+t5GrhvSWLuowpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=janestreet.com;
	spf=pass smtp.mailfrom=janestreet.com;
	dkim=pass header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=YADFMppa;
	arc=none smtp.remote-ip=64.215.233.18
Received: from mxout5.mail.janestreet.com (mxout5.mail.janestreet.com [64.215.233.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ABC9606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ABC9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=janestreet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=janestreet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=YADFMppa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=janestreet.com;
  s=waixah; t=1797282164;
  bh=Dwie7zzbzkRxFo09H7TPEvgYgZj+GrWKVcmPYA7JtyE=;
  h=From:To:Cc:Subject:Date:In-Reply-To:References;
  b=YADFMppaPo498k2xGaiJ257uJ+naF4B7sg8R7DlG/TvJFuraLPGlEdBSA4vewhYN4
  yhmrbDO00L2MuI1WcQX6p/XhgSzjOsFICyz+IC9e0Smh1WyuUM/55ltYNc7YZtj8Vz
  XkOgHXXdUEQ5YQrcHxCDVNVahnwv6cprsA1iHuhlxd8vE+pgwikDsahFj4CV0KInVY
  Nt2rP0AR/TqHTLMw3Ec6esRcPxwvYfV3WZM/X9vX/QxgNMTfC1IXHtCQmeBSFcrFkx
  PRZaA9/xeMjwKdowo9l3vTz7GdsY7+L6rmY+XypcJm9atsP0CGNCeM3HNPfBTzbjEI
  jeCSF6k10mPrg==
From: Eric Hagberg <ehagberg@janestreet.com>
To: ericyunlinchiang@gmail.com
Cc: ehagberg@janestreet.com,
 	jaschu@janestreet.com,
 	linux-kernel@vger.kernel.org,
 	linux-raid@vger.kernel.org,
 	magiclinan@didiglobal.com,
 	regressions@lists.linux.dev,
 	song@kernel.org,
 	xiao@kernel.org,
 	yukuai@fygo.io
Subject: Re: [PATCH RESEND 0/3] md/raid10: fix old data left by skipped and interrupted sync
Date: Mon, 14 Dec 2026 16:02:44 -0500
Message-ID: <20261214210244.3643790-1-ehagberg@janestreet.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261209041400.1839664-1-ericyunlinchiang@gmail.com>
References: <20261209041400.1839664-1-ericyunlinchiang@gmail.com>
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

On Wed, Dec 09, 2026, Eric Yun Lin Chiang wrote:
> You asked for a check, so here is an independent run, including ARM32.
[...]
> Tested-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com> # x86_64 and ARM32 QEMU; resync-abort not run on ARM32

Thanks for running these. We will carry the Tested-by in v2 if there is
one.

> On your first question, one data point for raid1: I added a raid1
> version of recovery-abort-far [...] It passes on base and with the
> series on both architectures, one run each.

That is useful. It suggests raid1 does not need the same abort
handling, at least in that case, so a generic version in md-bitmap.c
would mostly serve raid10.

Song, Yu: does keeping the abort handling in raid10.c work for you, or
would you prefer it in md-bitmap.c? If you are happy with the current
form, we can send v2 with the commit message fixes from the sashiko
review.

Thanks,
-Eric
