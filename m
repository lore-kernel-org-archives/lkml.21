Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508660;
	b=esslVVTW8gSVqrTuCBObDHlVfkFXoJLoxMHJQXGOoAVEMbuqhoRRiEN/gI938mTh/hbF
	 J4G1AIYx/0I2q2LBYcSqM8zxw5qFdPrvBxHf5eLLi5s6SbQjqFpM+55/b+4siuvXTYNPQ
	 ns51ckOOW1irKo8kD/E8RktzYbJuds7nn8rNAY6BHXcvcQr50u09D0YY/jFXaMPLYrgIQ
	 oFxn6Q03NQYoXUV0e0RJGTQIb7Oav8FoOPTW7TNmu9TMfeMwFMXrBzhq+wMqmjYGVXtop
	 kalLBgsPHTfJILFE1PNZthhsS/ajsMlHYnhKsN4NQ5yc8ZIUDF4aih7VwkVjnAU/xoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508660;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=J93H4pcc7q1G/Ge3Wy/UBPIXTRSA2MJW406m2ev0Cvg=;
	b=icEAYoEp8ZcPjka3bRngOcu5Ol6dDlcqQygRXiPmiRIugS3YFzI7JmM0kjDHCDVTtyI+
	 SuMg/ewdeFam9dmOW7BGcQOeDuUgT0ErlzF0IYiBAHFbDyqJTB/j53JPiRoNuXNEEwSY9
	 TWpgOvLxPmkNMQB8+d4+GBTlL6NgfL+qfoELG87C/Hb9WEnNx5W8yt+F2oG2WnBA/29Zx
	 3oGGZDXOwtgszDp66KVsqcTbTyVcOC0gjJy9hdhqHVpdJ6bocpvrtbBNIg4HHQ56b3U3L
	 sLfna8NdMjSfVOtd5uCOQ/s8dQ1O4QyvFcOTr6dnaKaUxXaM92UKvQu0pud12bDwt0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=UFyRVyM8;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C765B606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C765B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=UFyRVyM8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=J93H
	4pcc7q1G/Ge3Wy/UBPIXTRSA2MJW406m2ev0Cvg=; b=UFyRVyM8Qup9zbxCgWiv
	JfVJ3qSp1otzfd7bCcdxkQCW5b0SCvrl2XDb4TnFyo43EtGEbr2w9VQHjwkr/4uY
	YmiXHZeKbtGEXk5SMPnkkGQaq1WKk5ybLq0Gwt0Xga0WTp7HNYpLO/9H34xJCyyt
	QepU/JcI5FjO7A2k+WMHe7s5tRTTNGcU45bPVPy9GAHVyLEWduFniQDVvRghbGwW
	aoOSHWMzpFGqQESpLhv9iQKNnJzi85M/x/TfCoD0DeMDrGgURCb+MMUwBvQsE7yf
	Qp9MTrRZJIgtpwBiM2ZQmKbA64aZ5oI7mSMMqBt2D9/lX8yhxxDfh7bKBav+w5mm
	9Q==
Received: (qmail 1999366 invoked from network); 17 Dec 2026 12:57:37 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 17 Dec 2026 12:57:37 +0100
X-UD-Smtp-Session: l3s3148p1@8Gn6GNNibNEujnuN
Date: Thu, 17 Dec 2026 12:57:36 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Shubham Patil <shubhamsanjay.patil@amd.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Frank Li <Frank.Li@nxp.com>, linux-i3c@lists.infradead.org,
	linux-kernel@vger.kernel.org, michal.simek@amd.com, git@amd.com
Subject: Re: [PATCH v6 0/2] i3c: master: amd: Add IBI and hot-join support
Message-ID: <ayPOMDc0P65UKvj0@ninjato>
References: <20261217114818.3323126-1-shubhamsanjay.patil@amd.com>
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
In-Reply-To: <20261217114818.3323126-1-shubhamsanjay.patil@amd.com>


> Patch 2 adds Hot-Join support through i3c_master_queue_hotjoin().
> Hot-Join acknowledgment is disabled by default and can be enabled through
> the I3C core's sysfs interface.

Out of curiosity: can you share with what target you tested HotJoin?
I could only find one and would happily extend the list.

