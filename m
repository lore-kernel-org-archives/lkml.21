Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205436;
	b=pJW6VO028nzDtlsnr8rnP7PBwVtsWTbwV1WyUmUB6DiQF07y3y0z4pp1o9pLWTFbpdas
	 w+Ch6z2qpoVduKWD7UL37wyQpgLftlWhc0D2weN+CqkVNz0QSCerI0L75wP2tIh+Jzly6
	 76upbAa1FVFaEJqGUn8hTDTrD8UUr5KajbUuKBxIs/VSmuDAqtZNhU4mOJnrjeVZz05Nj
	 XZSxxHkR0M761Nple6KMf4LPmt705DLeijGnAcqF3Y9xxnUi6UPOtzcnPVafubwXixDqr
	 vEEg0/nIMZrKmJc5ya2eNz8NGIif+M48wYhXKTg3KoGf79OCSPD3k5W7GkI2q1MxoZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205436;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=u1ubLUQzDAmrCO6L/u7iQ0m0r9DflhNvMdpRSnCd3T0=;
	b=2RACwEFXRE/GraUxIOoD10zhpu9zY0quZigZdue3HYUggX5x+bI6DVi4JiW4Bu2iNQAv
	 TgT6Wp5m8h1L0rxoz5crpEcq3BrKxSP9EdHiy+fW3yBigm9EjeHGl7DV1M7EEd5Ft52Wc
	 52iNWKYAqSr/5htTUeRphGxjuDHl3iThB/Rv7aRUiPbHQL96iJxPlpfzliCsSyYOJhaMZ
	 8xtz0q8rpo/G5EFtf7RwQqdwm5tUnJBoHP9WaHNYO9DIGrQaSEiDJXCF4NzP6kLIopZbq
	 K1PuPLxlOmqsntrv61vTOa99aRXRfjE23Whnhn9C/87aYoDny8PB/wGfYGcl13CzDyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="lvY/dyco";
	arc=none smtp.remote-ip=91.218.175.7
Received: from mta0.migadu.com (out-7.mta0.migadu.com [91.218.175.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A174606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A174606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lvY/dyco
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=u1ubLUQzDAmrCO6L/u7iQ0m0r9DflhNvMdpRSnCd3T0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796205432; v=1; x=1796810232;
 b=lvY/dyco/+Vvic8ZGwrZ2pJEZ2lB/nhJjhQat4HbBSAbZeYxMjjKCa6bJ0y0m06nHfMQxQRe
 tjmbbkxepbytke9sGKODVFUm0XKXU30HkwKH2uQIx2ltHIXi78yACCNI6i7Z0bKAjEtrlDyxccc
 fZBuVzRo95VkB54k5hJA4Pfw=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b25cbf3d621ac4b9;
	Wed, 02 Dec 2026 09:57:12 +0000
X-Mizu-Trace-ID: b25cbf3d621ac4b9
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 17:56:59 +0800
From: Peng Fan <peng.fan@linux.dev>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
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
Message-ID: <aw_raw2Ov4wYsp_y@fedora>
References: <20261201-add-i2c-subsys-mfd-v1-0-e7b1db408abf@nxp.com>
 <aw9O-ewp8xc3IiKT@shikoro>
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
In-Reply-To: <aw9O-ewp8xc3IiKT@shikoro>

On Tue, Dec 01, 2026 at 11:49:29PM +0100, Wolfram Sang wrote:
>
>> Because patch 2 depends on patch 1, I can resend the conversion after the
>> helper is merged, or the MFD maintainer can take both patches through an
>> immutable branch.
>
>I'd prefer resending conversions once the helper is upstream. Do you

I just dropped the mfd patch in V2. Will repost mfd and other subsystems
to use this helper after this patch land in upstream.

>know other subsystems than MFD which could make use of this helper?

Yes. At least some gpio and regulator drivers could also use this helper.

Thanks
Peng

>
