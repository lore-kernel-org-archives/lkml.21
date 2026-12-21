Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.88
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859218;
	b=bKl53BAFrm4llb2BoMLTpPD4Q4A206zsEkjC2bZz0nIyVkIT5/e+OADAbfW8nZ0kouDX
	 WH5U6KZAczJN6Qmd85u/V3UzjMUpBiPT3SbEz+9U6XvmU19tTUwGmHT0zWqTuRbWConjL
	 30/U9bgqwgvpqBdNHfv7TL2lMtd5+hbcoOIFxyhYM34NWgD6nyBxMLiZXiR6lfPROG6va
	 vQ4xSlQByU/2xEIiYFdhF/7Jfupr2GqsYHW2R4uIClyZ5SFsgXjsUKOrQhnBiVrtykbsB
	 hKW9CxPiCBDgTkcCjUgwHSBBK4Q+4um4ISITu41JmVGRGU+90ixG9uNe00wVhs/WC4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859218;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lfPdguxfHC3ZQk6+zabPHylo1bpNZ7EUt48xo/+yIww=;
	b=PBJR841rBVgqPXJvUlRKpbrn7aD2zBBha/GaMk/4zFvMSLeOoBdMxmhSRKl000oIAAgq
	 PggLG9sfSpftzj2NAOkrLjkr2tqd6pv5n0/pQHYpPOQeAxLSDovMMsni9ekiznwavKBWw
	 h9vB+C3xY+iCssVvyLNAd6WMak1+eXmSYURhbGMCnVcYv5184LHSZbPKks33NEz1nMkEB
	 S4BK7RJj3HXYe/5k+snj4enAjKAI66hR8zf/HPvCK+nPtFsTus+kEsLSoxTcpc3CGliF1
	 28lsGKFjEFcNc8txZVC9Kz66DoOV2QdXM+4L/nuug7/mqzqxaOLbkEUEgHDHefexaIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JYyKLUvT;
	arc=none smtp.remote-ip=95.215.58.88
Received: from mta1.migadu.com (out-88.mta1.migadu.com [95.215.58.88])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA29606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FA29606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JYyKLUvT
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gByPG2/MfkTG419avVTyfXv0O3hoI9apmeBL+KwpzWM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797859214; v=1; x=1798464014;
 b=JYyKLUvTfLn2US3PY/QMakqd7CVXqmLNutC9++y0nxgF6RR3Y4hMZRaDhC52hccBF7SDmHLz
 157x0DxCgdfBUFX+I6aGJ6P8I+FJ2VWGY6cZzfilcu9c3wl6yzO3ygRK0T0ziyeTXFitiLvlPld
 L5BLu9rZRqkwmZxMXEsxKP3E=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 60c05abb6c89f308;
	Mon, 21 Dec 2026 13:20:12 +0000
X-Mizu-Trace-ID: 60c05abb6c89f308
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 13:20:04 +0000
From: Akhilesh Patil <akhilesh.patil@linux.dev>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, siratul.islam@linux.dev,
	maxwell@maxwelld.cc, u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com,
	akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v4 2/2] iio: chemical: acd10: Add driver for ACD10 CO2
 sensor
Message-ID: <20261221132004.GA3551035@u5ce4748bae3b54.ant.amazon.com>
References: <cover.1797475662.git.akhilesh.patil@linux.dev>
 <5f4aba345d31d288ca2ac26354c3cb0e228a4908.1797475662.git.akhilesh.patil@linux.dev>
 <ayQMoO_tAeqsy_HG@ashevche-desk.local>
 <20261221042824.GA2684239@u5ce4748bae3b54.ant.amazon.com>
 <aykGWDlBXrHlcKRV@ashevche-desk.local>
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
In-Reply-To: <aykGWDlBXrHlcKRV@ashevche-desk.local>

On Mon, Dec 21, 2026 at 12:58:32PM +0200, Andy Shevchenko wrote:
> On Mon, Dec 21, 2026 at 04:28:24AM +0000, Akhilesh Patil wrote:
> > On Thu, Dec 17, 2026 at 06:24:00PM +0200, Andy Shevchenko wrote:
> > > On Thu, Dec 17, 2026 at 04:30:18AM +0000, Akhilesh Patil wrote:
> 
> ...
> 
> > > > +CONTEXT_ANALYSIS_acd10.o := y
> > > 
> > > Why?
> > 
> > Well, this comes from Jonathan's review comment on v1:
> > https://lore.kernel.org/linux-iio/20261122192823.6a3430e6@jic23-hlaptop/
> > Where he had suggested to add __must_hold() markings.
> > 
> > Wihout this LLVM does not do context analysis on the driver at compile 
> > time.
> 
> Okay, so somewhere in between this misses the fact that context analysis is
> enabled for the entire IIO subsystem. So, why do you need a specific entry

Ahh. I see the gap now.
Context analysis is enabled for entire IIO as per:
https://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git/commit/?h=togreg&id=0b1f20666ebae9179dba33cec54a402532c362ac

This is on togreg branch on IIO tree and not yet landed in mainline. I 
was not aware about this change.
Usually, I test on latest mainline master, thats why I was observing 
above and needed specific entry for the driver.

> for your driver? What does it give?
> 

You are right, this makefile entry is not needed now, it becomes
redundant.

> ...
> 
> > I have posted v5 with these comments addressed.
> 
> You should wait for the response from me to settle down the above first.
> Do not rush!

Okay.
I will remove this from Makefile and share v6 after few days, along with 
any other review comments if posted.

Regards,
Akhilesh

> 
> -- 
> With Best Regards,
> Andy Shevchenko
> 
> 
