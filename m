Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=168.119.38.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499975;
	b=fqTTPu4fTMZbN7gEvKZC4knedoA01bGFwyuo1XftcV94+2lgq361V6VaKjKo6FW5sO4g
	 1KbbL7NbVX+sEzZwAwz3nBzbfXPxntW/SP5aXZwp/kL/jrCe4Y/5OaVjjbvc8GOXw9bnn
	 QLfx+Tz62flHXiiu6g+W9GiCoHTXVMh6z36xVrT4YwjQD1ZurdhUEUCqmWgQgoIPAf+KP
	 7Ijom287JCHHL/4kgQGSZfQm0b/wEKZEpV3fads00ApFuoFCIKErl+isxT/+TQzR5jy4i
	 mYb8wufuE/MUYEypF53UjOg2Ch2tgNaCCDLGHbCtfD9odNnLLBGaTa1u6b119i8uOTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499975;
	h=DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-malware-bazaar;
	bh=GX95Apk+8nl/Jk6CamcoufbPqPWNOHAsULecPhidGPg=;
	b=gzb/66/9xgrNokdo9i78YDOmBAl6H8P7TExL8P9XlEhS880pSPkiEzYHCUteHK963aZW
	 byCdXtvm66W7uAQ73H+xn9PECmrAvM/SCWiAG7e2Z8Uea17/Iq4GRvAFBF6Hs8mKvo15P
	 rMDm2it92iWY9RZolOgBElZ22LacXYCYwEkcHjsXVaaK9yPD3u8is93qELcI6OV/YWKGs
	 mjMbHjcEUHTq31J0ou1AztZBqyx6UaY0TbL3WGRQF6DpPAf3S+G3NsSzJdpf21MitMCVy
	 3byXjmWo/XEM2WcK5Cc1yoVYlmesPFLG6lgVSLmOoA9DVL1rqiOPasKCU7XZ9tuxFNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=permerror header.from=sipsolutions.net;
	spf=pass smtp.mailfrom=sipsolutions.net;
	dkim=pass header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Y0JYAfvr;
	arc=none smtp.remote-ip=168.119.38.16
Received: from sipsolutions.net (s3.sipsolutions.net [168.119.38.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55F55606A31F;
	Mon, 28 Dec 2026 23:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org; dmarc=permerror header.from=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sipsolutions.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sipsolutions.net header.i=@sipsolutions.net header.a=rsa-sha256 header.s=mail header.b=Y0JYAfvr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=sipsolutions.net; s=mail; h=MIME-Version:Content-Transfer-Encoding:
	Content-Type:References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-To:
	Resent-Cc:Resent-Message-ID; bh=GX95Apk+8nl/Jk6CamcoufbPqPWNOHAsULecPhidGPg=;
	t=1798499974; x=1799709574; b=Y0JYAfvrDpCu4kdFGfxcKfWdfpRrV6WMCk7bafzziLgDLAM
	N1Q6ZBtECUFPbIydCFW3QIyAV9UH1HU0FsyD0VXMxYRVVtCiPTXbuCqY+ugb0Auyi3/21HGOTPSJ1
	Zp3spFHRj6jB8hTJuy/qnDdQ/JLE/iYjBzlTBHydGYVUD0uO+4t3hbjxySRcRhIbpw3qbjf+QvOm7
	SGee8H5DCZLd1V6rC+K5z7vGrBuAyjYdRkRZT8JfaofsRD6AEoxTC6CDHemDEuHtDDxzPOEg1gNip
	9F4/ET8mH12+jB/Uz4kYgTplH1ZNke01zPJCrplWAudPKzyzkrrlqAK2EM/HCTfQ==;
Received: by sipsolutions.net with esmtpsa (TLS1.3:ECDHE_X25519__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <johannes@sipsolutions.net>)
	id 1xiK02-0000000FwgC-3aRx;
	Tue, 29 Dec 2026 00:19:31 +0100
Message-ID: <aab739b97bab377b41efe552be6e46ff58095bb9.camel@sipsolutions.net>
Subject: Re: [PATCH wireless-next v5 04/19] wifi: cfg80211: define layouts
 for ST context transfer
From: Johannes Berg <johannes@sipsolutions.net>
To: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Tue, 29 Dec 2026 00:19:29 +0100
In-Reply-To: <20261202-smd-v5-4-1b020be65c7c@oss.qualcomm.com>
References: <20261202-smd-v5-0-1b020be65c7c@oss.qualcomm.com>
	 <20261202-smd-v5-4-1b020be65c7c@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-malware-bazaar: not-scanned


> +/*
> + * Context information carried in SMD Transition (refer IEEE P802.11bn/D=
2.0,
> + * Aug 2026, subclause 37.16.9.
> + */

There's D2.2 now, but I don't think it changed much.

However, we recently established that the spec missed the higher-level
EAPOL replay counter in the context. I don't think that's relevant for
this patch since that probably won't come out of or go into the kernel
and be done in hostapd, but ... you never know if that's not somehow
offloaded too?

johannes
