Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268435;
	b=1IOpe8FaWqgxptsLenbwxCekIPIEx4jc71282EYH1b4lcTtk7ne+kCJW+u0V+PNFPiv3
	 wJQEL0SNHzrkaxIEvygqZiybe8RZRg/aucTiWI4BJFrpwdcOoJhYKznT/z4iQK8rKn/wW
	 IV//9At9d/1sPsVV9sUgsOpwYOknMQ6TfSXutRQoagSt7NwR+jBuRxRUa1EbrRiFarXmv
	 /7GPPvhpqKiCBUMuLxTYO7L8zq5crAv02GtZW/2WTfNSk/n+pylE4dbjtRkMZl7PxIFw8
	 HZWdoP7ufN9Vd14z2aBIEE25OBc6rKhTUtL3UpaE9OdgWWQwJUD40IrAozbsIkV3PBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268435;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=nupBd6jgJkLmSKubDx/+zcXK5EZaDXi0VebmE3kfNjI=;
	b=uiBkyCZM9/hHKG/ETMa6OFAzpuyIrDbu6zUZ4q6T7h09Dc7X2qSzXhw4Vu3JCVZKf6d9
	 reG4SZ/rUiJUcGKpLeCIx4WqwJUjGTjrdF+S6DApUycZa1bP+nZiyRY7IjfdY4DJTISIq
	 iuR4XupatwfHPAK9qDXCEZv9l1riGOfzse+QNA4igm4XHkAtO1662/vipRh3c4EQmgy2S
	 fpYKw/qBwy/JlAK43CA1qaTCH08PaXf6SXJwYTi6Cl8LAQon1ToeHW72IwCGb4UCUjADn
	 8l66x38jYzmyOJdp9JGhUCodlIPRM0+Y8CiGY5fW9SsNGUGsJpejLIvofkVYs5BkCZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XZA0Sv3Y;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39AC2606A682
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 03:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39AC2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XZA0Sv3Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=nupBd6jgJkLmSKubDx/+zcXK5EZaDXi0VebmE3kfNjI=;
	b=XZA0Sv3Yu4r5AHte814HRmGQI/9SLaxtiK8YqAVamINWcbhmJIG76WSCri7PvP
	/KYswNHguNg2cG6ETL4rGwmjpkazkdBBapjaPyL19yjGQSn20uGPrGbgp05poBq3
	eKMdmWATudIQoirEZgYxk9v9JPPLGTx4orpfszYUJHl5g=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wCHS8t_4RBrGVQDLw--.13791S2;
	Thu, 03 Dec 2026 11:26:56 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Lee Jones <lee@kernel.org>
Cc: Pengpeng Hou <hppiscas@163.com>,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Aaron Kling <webgeek1234@gmail.com>
Subject: Re: [PATCH v2] mfd: max77620: publish module aliases with variant match data
Date: Thu,  3 Dec 2026 11:26:53 +0800
Message-ID: <20261203032653.54714-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <179198324452.839288.10919510385745503720@kernel.org>
References: <20261014032139.10971-1-hppiscas@163.com> <179198324452.839288.10919510385745503720@kernel.org>
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:_____wCHS8t_4RBrGVQDLw--.13791S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xr13CrWrKr45Zr18Cr1ftFb_yoW3WFbE93
	43tFW8t345G3W5Ga17KryFvFWxAayxGrs7Z34jkr1fKryrJ3Z3Xw4DJF1jvw1Sy3yrKFZx
	KrZIgw1Ig3y3WjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7VUUAucPUUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7gB3QGsQ4YAv4QAA3N

Hi Lee,

You're right: the array only provided addresses for enum values. It
isn't needed to describe the variants. MAX77620 is currently zero,
so treating a NULL match-data pointer as an unknown chip would also
reject MAX77620 if the IDs were cast directly. For a revision I'd
reserve zero for no match after checking users of the enum, and use
the same nonzero IDs for the OF and I2C entries.

I'd use .name and .driver_data in the I2C table and capitalize
"Publish" in the subject. On the registration point, MFD_MAX77620
is tristate, but builtin_i2c_driver() doesn't supply an unregister
exit path. Publishing an alias is about loading the driver; it
doesn't make removal safe. I wouldn't switch registration macros
as part of this change.

Thanks,
Pengpeng

