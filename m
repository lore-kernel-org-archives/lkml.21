Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796165372;
	b=CgFC8p6igSDzjtVTZUdfLPcmMB7eCmt4oa2Eqtb3Rft6nlS30U5l/Va1yNrfmiN7cUmr
	 NF0QD4k5SrVF+NB1yezuhGddJpI5x5hWAux5yrBnd9C/2OP9bg2IM9igzsxZvqoPikogo
	 W2BqK1fJKJJRT8+8rerz7BjU9vifQP8XPt0vtQoLnkZs2g1D00JE7wj21bH2Mju2nXW8d
	 v2hwEtvrES86ydUZF8oP/UF7JELU6Iug5I2YML+oHuJQxdyJgBw7azGCpEUdwAuRpoZsB
	 qGMf/iVaEOIS3pFUlyZUVWUqG7CJTqdvP9b8CejIzgLk2IH+CzoMiF18jjBTk6DDaaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165372;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Uh+7hVg0bUaZfZmKgbTIYozIuPnSRSBBYSXOOmJFQvg=;
	b=LrHaRkguFaCPxYDV/CVt2hdY1Adll2OC3BKaWKuUzVEuWwmrcSqXIKIYIUNnXuCWpLkm
	 Y29mRMjtdFFnQVgMCsRx3CKP2MMIfCGgoZhpLtCJsIh642fZRJthK+Tl8cCqCuEiJiuyj
	 sXv3INVWWlfHXLYicglYR5quqiIwC+BKdDs5hQQ5K8gKBre5rjrCByCfK47YB10F806L4
	 6dflojAQQYS1eXQ3MScNayOp3plpx51SX50dRCpdbYMlzBu0sxsQxOo6LxRu+aVBjF4E2
	 ZdQgKAKhpSDRWYWSRR2+ab1Ru7LG4hqQ+Um6UD1xY0AfWJA2u1tvlhJ+ZVE8s+8kfFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=BtXPYJ+u;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB49D606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB49D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=BtXPYJ+u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=Uh+7
	hVg0bUaZfZmKgbTIYozIuPnSRSBBYSXOOmJFQvg=; b=BtXPYJ+u1CkJMM8Mfrmr
	7Kn3fmaQR6M2OmJZWstMlx7+s8b2rotc5hds8v2vL4AMG6ND03R6KsD1fJLxUvag
	AFPToyfqs07v12XFxIvOW/hiAd232zQf9LMhznnW5md214u7fdMcbd7bwnEzsPMv
	aXsslXBzDC2znK+Q+ODlM3F2IFZGmizYvnSzirB0eTM4cisxvxSj0XEBXqxqQ9uK
	Z13YcqSjw7AEVBDeitsq8xoQMdipLxKqv9ts1BtHfubQ2Wiayo/m3pyNoxQ4ASDs
	UmnsRfI4tKSNpABIIuZH05j/wdNouWAHHRH+N9K12YAYHukvLhblRVRqPdlI2exk
	iQ==
Received: (qmail 482860 invoked from network); 1 Dec 2026 23:49:29 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 1 Dec 2026 23:49:29 +0100
X-UD-Smtp-Session: l3s3148p1@puDNVpphHrUujnuD
Date: Tue, 1 Dec 2026 23:49:29 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Peng Fan <peng.fan@linux.dev>
Cc: Andi Shyti <andi.shyti@kernel.org>, Lee Jones <lee@kernel.org>,
	Support Opensource <support.opensource@diasemi.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Richard Fitzgerald <rf@opensource.cirrus.com>,
	Chanwoo Choi <cw00.choi@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Aaro Koskinen <aaro.koskinen@iki.fi>,
	Andreas Kemnade <andreas@kemnade.info>,
	Kevin Hilman <khilman@baylibre.com>,
	Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	linux-i2c@vger.kernel.org, mfd@lists.linux.dev,
	patches@opensource.cirrus.com, linux-kernel@vger.kernel.org,
	linux-omap@vger.kernel.org, Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH 0/2] Add subsys_i2c_driver() helpers and convert MFD I2C
 drivers
Message-ID: <aw9O-ewp8xc3IiKT@shikoro>
References: <20261201-add-i2c-subsys-mfd-v1-0-e7b1db408abf@nxp.com>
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
In-Reply-To: <20261201-add-i2c-subsys-mfd-v1-0-e7b1db408abf@nxp.com>


> Because patch 2 depends on patch 1, I can resend the conversion after the
> helper is merged, or the MFD maintainer can take both patches through an
> immutable branch.

I'd prefer resending conversions once the helper is upstream. Do you
know other subsystems than MFD which could make use of this helper?

