Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944049;
	b=fAm8LQunpe48TZrgCsTAdNgZRvN/pEX5qC2Ch+2kerVGp0SK357LjDDHUOkzRappbDnz
	 9DDJTGRHFlQoUdBIDcW8jaQ1ASmXYjTrxGpy6nunorh6B3YwXUskGnTe19GlW4GMsXplm
	 nGLfu6obdlQxmVZLTwGp330FmNGBfhOq46+EdQUSrUvmVsGFm/CL7gPVjYttquTmzrPSQ
	 mYNrfJRmaeh4f5pD0iNGRfh9U37GOPY12Sgsk/9kIuYYfAv8bpGNE/jc3tbyPmjNyhqbH
	 fG+VaQ81o1wDyyH0grIPjvHcyu4XZr7VqNmnNn89UdSDsbC9pOX/pdK+hNBugZ/lhaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944049;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=JU6VsCQGhIHdGs5cjOwQINk9qdIAq6/sCxmF6mHbGhM=;
	b=zPhmSXXAiuZo13DgkUI1JPfa2eDfLujx0q06Bu+G+uqSjltzb7OeD5bb1KAjeC2UkQDe
	 RSeAv9uENqSxu1ON4YSpo/u9vvtNvuzy/Ufo9QiELTQYS6Zi5MPTb+LI2J/j4PFvN52fp
	 2u/Ji6224+LV7evW3AqzY1VZOrcP5pmxOYw5Bfbi/3hUkDz8oMC0uh04vxyBNTUp5j0qh
	 W5s8Mp3CMphHUdyoCZ5E/l6nA9Y1m0+BUs0ET3dRI5nQfCzsAM+r8rzHqcxUmO6XJ6y41
	 jUjjrh3cDY3KInR2/Dw46cpNgqNfNJXvKPqHVLq9z32XcJ3mnSTlyk9JyNwn7qvUMXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Zz2kBYv6;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44193606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44193606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Zz2kBYv6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=JU6V
	sCQGhIHdGs5cjOwQINk9qdIAq6/sCxmF6mHbGhM=; b=Zz2kBYv6DPmIea8noUaV
	Lz9EWC8I6nB6BiAoVBhYsDZ4yfFcNnm1HuxcifzFXSQFFaOaDlDVns30+D/VaLwX
	edtFmn4rVFMhQMr8wQ+ifSw1lsoaUaePb9s5EIm6B7cZibvuBEZi8i2WjQIuOr6n
	ZDT/9AS1fxGutJ2Mw+FK8UPscpYSiLtiEzZn2dAXyTsCKC2nTriOhENM92kW2/QP
	7oYUu54lfHMG0zrDQQU/c7GvFRZPO45TX0/Lo4dTXlGbvJDPg29K1UxJl7BcgWGY
	Qvg5QcL+0q5xB6DnWZvFyReWKhift9i4XWQA+ctBtdoJiKI/E4/Km7J+nTME9eg4
	uw==
Received: (qmail 947868 invoked from network); 11 Dec 2026 00:07:25 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 11 Dec 2026 00:07:25 +0100
X-UD-Smtp-Session: l3s3148p1@oGqEo09iWIUujnuq
Date: Fri, 11 Dec 2026 00:07:25 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Luc Bertho <luc.bertho.kernel@gmail.com>
Cc: jdelvare@suse.com, andi.shyti@kernel.org, linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] i2c: i801: Add Dell Latitude E5510 to accelerometer
 allowlist
Message-ID: <axswrTeuVHPLjFzF@shikoro>
References: <20261107222911.36830-1-luc.bertho.kernel@gmail.com>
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
In-Reply-To: <20261107222911.36830-1-luc.bertho.kernel@gmail.com>

On Sat, Nov 07, 2026 at 11:29:11PM +0100, Luc Bertho wrote:
> Add the Dell Latitude E5510 to the i2c-i801 driver's allowlist for the
> LIS3LV02D accelerometer. This model features the same accelerometer setup
> as neighboring Latitude models, enabling proper sensor initialization and
> functionality on kernels ranging from 5.15, 6.1 up to 6.12+.

Useful, but with 6.13 this code has moved to
drivers/platform/x86/dell/dell-lis3lv02d.c. E5510 is still missing, so
adding it there is still a valuable contribution. Do you want to send an
updated patch?

