Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426445;
	b=e5qlyf+KJG794pt5ngo1fLENLdBZ5dcVGcdwC6XdbC2REh/U94vicFDoK25gN+JWGBKt
	 pZrOMNYK/4H1I1VPK6T6UgVdrNq/WF5M+mDkhs4k8ETWSUzWvigh7Prry3CICi/MgUZry
	 5y4GF5O/PMF06fGd172EtBuYn8YKAKVIjL/uXf7v9v6hqnGiAK38LV+/CvICyYqM6GcVT
	 zEg2EC28687Pn+gjO5vxhG0LW3shQBaoxk4HUI+cqTD9wmosYUGNsOmEQ+Qhg2g5U+h6P
	 ywtzqbHWAlQxJ08pQGzIPnjOlHnKQWgNWk2ZWYUxFqTwIwv8DCqADF1lwQLpWhjqmlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426445;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=PVmS8m5PmsDNw9dhrt/QHSYWj9Qpu90DXBErZOozLsg=;
	b=BtqyBNc+hfm9XC98gDtNuQSkToWz5XET3BLBs9AqTKmQ1SaP+0iHnTHMDK5jXbg/+ZKA
	 kcxGY3wABZ5t61F0VXBUlLBlOMJ/UMyl4agJa+A9xCqVQHWdkfA/sT7ZPwi6JmUwszRjO
	 NWl50euGX797Y6l5f5IQKdWEvbvuIyxcI1p5BuVfxayhAwBmL/vyF+YxtZ/bIUsN0onmN
	 22rY8NmythnujXHhmedEUSRJk5zkF7lj/+ZB24E15HUVXsnsISJ+zN18B5NKpW6WL9ZTy
	 WwGm4JhNU/OhmC+IoXnQfW3hC9hUdb8UmtgGsDyV15Ip4kbpW5wdgpXP6HXozdw1V8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="qFv/n8ir";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F6A606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79F6A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qFv/n8ir
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 09E094E419E5;
	Wed, 16 Dec 2026 13:07:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D2A1D60887;
	Wed, 16 Dec 2026 13:07:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9E288103C1D13;
	Wed, 16 Dec 2026 14:07:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797426437; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=PVmS8m5PmsDNw9dhrt/QHSYWj9Qpu90DXBErZOozLsg=;
	b=qFv/n8irzAL7LeUuudfsH9+f6Ewn96wDCLF4vPtDE8Pn9nGqmCNPDpDPbY/JdKrRvJNmaJ
	lubgmDTxhfw81f+SWDwb8dPFZwnXtrODdv8z66UDKPiccNBWQmLF7yFafJTVh1DPEM9e5p
	WwziSwzoNblRU3sxr45wuqtRoA3tZ3Ro1I1bkPi3cSua64RfHPrSwB6l0rCPvmyAAbMrHj
	tHwB6CO2FGYMtGK+eO9YYE6y6yvapPCSuIJ21ngjUhntdUQWnEGiLwwWzIp7EneCjn0TUJ
	kI80BxT3QrkEtV7rtyldy1FBOgxKP4f06GmJv+Jzd6R4e3kFaqBSbEx5CBeiOw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Fang Xieyan <fangxy@xiaopeng.com>
Cc: richard@nod.at,  vigneshr@ti.com,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  stable@vger.kernel.org
Subject: Re: [PATCH 0/2] mtd: rawnand: diskonchip: fix parts[] under-sizing
In-Reply-To: <20261214131746.53932-1-fangxy@xiaopeng.com> (Fang Xieyan's
	message of "Mon, 14 Dec 2026 21:17:44 +0800")
References: <20261214131746.53932-1-fangxy@xiaopeng.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 14:07:11 +0100
Message-ID: <87h5gdcr28.fsf@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

On 14/12/2026 at 21:17:44 +08, Fang Xieyan <fangxy@xiaopeng.com> wrote:

> Both patches grow a struct mtd_partition[] stack array in the
> DiskOnChip G3 driver to match the number of entries its partscan
> helper can produce when show_firmware_partition is set.  With the
> parameter enabled the last entry scribbles past the caller's array;
> the default path is unaffected.
>
> The two fixes are independent one-line size bumps and share the
> same Fixes: tag (1a78ff6b4114 added show_firmware_partition without
> widening the caller arrays).

Please fix the Fixes trailers as reported by Sashiko.

Thanks,
Miqu=C3=A8l
