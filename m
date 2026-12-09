Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804977;
	b=1ZAYRmA7EalgyCO1n81OD+IJ+obm4Qph2A+lVp41llOi1X40PD6kRvgxknY9THMdJl23
	 0Zpf8n7eEz9A/xlzCeJ7wSEp5QNqSNX7DkXcgjHYazB1tRF8iq6UINtnLqheOmxJHOqIf
	 1kJWj3zJLKMqUdvqzKNFKvcG712AZzzn/IHJVxmfQB88EpdpmXWur/wWafC5MhR1ckCRO
	 mSD4zXXGPuM/+v+lgOo6sifYQEHTzQR9KqJBBfKx8RbrlAb9mrKUHK/6VkYsT52RkWeS0
	 shptc4pILf8JBsWsTeozkwza7n4hLa0vVyfCoENfsDHbvdmW2vf/EtRurJGWIlKW4YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=PmF1p6w7str1ST11xA4t6WSKVjW7AD3/7zWwFFr5e0g=;
	b=pE+6TqwsP3r+8aPeZySKMiQ/M3xioGuvC8c+upsN+s+VY/55t0SOcEMdwj/RJjr/IeuU
	 P4a30KgmOgtZfVIvQO57x3B7rg/oOnRsj2e4CF+j9FUB0A7JOysVTAcrutX3Mp4sTRryd
	 ESQ+x6/2zLwuSpH9zM5XRbxNFjKOWuE5AqpW0lqJLL2Z5+qQb32xcjDi6gzEZEdd8mbrg
	 4l/LkKMH68RbJSnGxzxX1Uc5jxvtscqLv40XIb0XeI65+6WFrFBwomik26NwirgXq5Ci7
	 yjjpTAbV/80KjNC0RsDsf876mXFn0z5Hk4aZUtcTxs86phVJxUyPOVru1RWDI2svkIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Te5PhZWi;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74293606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:29:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74293606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Te5PhZWi
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so248260a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:29:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796804977; x=1797409777; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PmF1p6w7str1ST11xA4t6WSKVjW7AD3/7zWwFFr5e0g=;
        b=Te5PhZWiwMpLuT9A1W5lwSju7QyA2c+uU3746mswDCZY3Dke1R4bd1fTkoMP0e+JaP
         nkpSVFm1LsCZx7Bwv/TKN+FFADHUYTbzXrpQfWmOKgvjpUIncQG6Sgm2Vy8Wacvo8KP6
         HosccVfxRgUBceKMKX8bQG2P6tMICU5baSEDgI+fmeG2C0XEi5HIMs+ozCGFKX+pDVMF
         v3pNrRrHWxDdgQDRAK8WNB9gU9DR8eC34Cku5q0AzbfF1gDhhrOAUSCZY9RYd2NKVi9n
         vdbpK6kA1h1URdPpi9u44CNlSpzZORIk6vlKn1y95876RIcUXW3oYBO+b8XtuXu0PwLc
         DHNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804977; x=1797409777;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PmF1p6w7str1ST11xA4t6WSKVjW7AD3/7zWwFFr5e0g=;
        b=Y/K+ZMV6HoyVX1cZVf7y2lfUpZmzM4BB8uUDu4lk8LUVbB9ECq8ai8VZRutqVWHX4E
         LoFCyFjvFjKh/nEuVyWObiq1YGZq7fxMkj8Uvi8jgUZXsixhtvoMBf2fi1R3Fy3peurZ
         fXyVXSoRMZdsfS37fIwSOtOBg84cSQEXCplZ9zkDwQb6oSA/a4sA6TcJkqG6Q9lMYCco
         e05UiHnPnvC+QyHhwGO75eADIdgDsxRYuljq9zqJYXQhk/Wa4WCq4zuIlag5LJ0aaFT2
         B+lY2tG6vQd6dpr+0fAkxBsN9XuG5a4V8xpGeY7yt9Z6a52jJG/TPx4Mto0RU2HE4PUq
         m7nA==
X-Forwarded-Encrypted: i=1; AL+hErEg0ill3/jCNOGOIG1ErtRx361Q7Sl46yuFMbgrRHHGHyCUHrrlZKev63YPGh7dkdprSCq/TaXfSpHuRrI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFA1Dsk0nHdgb8dftJva5WyLuiI1ctmSdC2ktb2GiqK5mrM9zxk
	0BHO/ZwT5XxWcE923gIxApqJUN/CHU/LyAPL4XRu7eGR1xwVN1xCBAMP
X-Gm-Gg: AZFdTZc6Zje0VdHcVOXhszTblxEDKUuIe0icVM80ENZCGCi6PZJoR2Y3UrV3HxhUdE6
	HaQDtNqM+WCOiAKdTpgb/PXkOh8UI3LReX9XLfRZ9eYlnBTHTBRA4e7l97VEtr7iPEs69GatZkk
	cTz5zdCjAnWA+BkeFJW4htGV6UtN0HwHPTT7U1C5bdeBQTxmynA/zPo/y6iLFyfoDSOzvn+jeUV
	EPjA1B+/86U6gTlF2cKKaOyhoW14dM48kutTlF/sYVUejMp9mr3hR9v8ykLYG4D/vbxOG6KMhmR
	nVFUjyR7XvE3uvI7pnQWOcMmQQa8hwpjBD3axFqVwvI5+cFk6BPQdTuJkZNvXlMShRWgLbKi2sx
	HVRPXiB6UijJ5QOOiHeab6LsmNNpwjm+sV5vBUczJLlyCKEoMBddWveWEetPjZQGu9MQfWoXBL8
	iVgKEisVTBWWjKkaf6XoJjs+GrR2bSSw9fRr2B9/fS1w6Dhd0qckmBsFrvY50JMBeKmz3eBIGtd
	4hz5cnkdlGbgKvhbNaQS/v20PfctJ2FdJ36EzKEzUy8ndnU4z0V9amWQm+2LaUyYVrxHY0MHA8+
	YoqYYEThV8v/wOOy6jIseCdCnl9yV78tKfBkweJzTmlC0/wTJtRzYt90
X-Received: by 2002:a17:90b:2d0b:b0:3b3:a421:7e00 with SMTP id 98e67ed59e1d1-3b86f30964dmr2355097a91.16.1796804976711;
        Wed, 09 Dec 2026 00:29:36 -0800 (PST)
Received: from [127.0.1.1] ([218.17.198.186])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8848218c8sm1106119a91.2.2026.12.09.00.29.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:29:36 -0800 (PST)
From: Teng Wu <gigadevice2025@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: linux-mtd@lists.infradead.org, vigneshr@ti.com, richard@nod.at,
 linux-kernel@vger.kernel.org, teng.wu@gigadevice.com,
 weijie.huang@gigadevice.com
Subject:
 Re: [PATCH] mtd: rawnand: Skip timing mode readback check for GigaDevice NAND
Date: Wed, 09 Dec 2026 16:29:31 +0800
Message-ID: <179680497184.2071056.9894882295366470283@gmail.com>
In-Reply-To: <87ik1itp0g.fsf@bootlin.com>
References: <87ik1itp0g.fsf@bootlin.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Miquel,

Thanks for the feedback and guidance.

I actually missed the earlier workaround in drivers/mtd/nand/raw/nand_esmt.c
(esmt_nand_fix_broken_get_timings()), which addresses the exact same timing
mode readback issue for GD9FU2G8F3A.

Also, one detail worth noting: manufacturer ID 0xC8 (NAND_MFR_ESMT) is
shared between ESMT and GigaDevice and is already bound to nand_esmt.c.
Introducing a separate nand_gigadevice.c would require splitting or
dispatching 0xC8 handling out of nand_esmt.c first, so it makes more
sense to keep these workarounds in nand_esmt.c rather than adding a new
vendor driver.

I will drop this patch and follow up with a new patch adding commonly used
affected GigaDevice part numbers to broken_get_timings[] in nand_esmt.c.

Best regards,
Teng Wu
