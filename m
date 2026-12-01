Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116674;
	b=EBs3FpPk6JCEIgKedoZKLBtQNk/oanXUPeKFzk2Nqf1yEST+ygiZULa7puWVTYzZ55IU
	 IA8hoiiVVsFl8cveQOTduW3dF2Gs86cZEJjE2xjDI8igWXdyFe4cjxiPdkkUEU19ReHHR
	 +/sGsPJa5RXGXCHV3YH+I4gbcV4t9DzqhRWuYppfWMDS4tha9Z8ifxZwwgxbRsw7YsO7N
	 0e2WGvNhZsh6m8vb1chTgkc20fB0R3/dOJ2PZgXnrAzgcYzAHjvwRWsCh4yHwcFTgrSn3
	 8M4oz5UQQSOaiBhse3iGfrcLDStPVUxFDM56LhOd7PqpsrlrsczMr+2fTrOB87+gjTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116674;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6yaL8hZgs49vuNa9CLwS/bDbkeVERHqH2jphti+Ra+A=;
	b=AFrmce+tTydjSzsz3cYQ6haUoujiy1urpsXkBl4FG96C/o1/qlx4cLSFti8CrWP2BQXA
	 /MFn/M/SAXHzH9Jzme/CmNeuWJbx7tME5kstkKPiJUz0Z14W/DAiCS/bECTY4b1U2CnIw
	 NmTNYSaRiRmqywl5c7SL3MGvGlEwFZaRehnkr0Is9L/V15DxeSq/zHtcgrq77gGHjl9nT
	 6v3q+esBXJMA1UWS3YH4tdILNZEDvrQ8HQoRZGbAknxo7C1JIaG4LwYtOhqW/wLPBFpS2
	 oNi/cqc2hMFP/mWL5unj4NPMvJe5d01Lyoippz+KYEHAwRj8Nfkv0XlRT4ttWlH+oCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKz3Quls;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98781606A32A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKz3Quls
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07C221F00927;
	Tue,  1 Dec 2026 09:17:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796116674;
	bh=6yaL8hZgs49vuNa9CLwS/bDbkeVERHqH2jphti+Ra+A=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LKz3QulsMOXfuFrMBJKvMKkEEsu/aSXmdVtHnHgbQH7sFFaRm+mKW2RpB2Hx0kr5s
	 gm7KryjpI/5gHAGZ7rrEA1pfB4Xcjl8mtXgg+gWBNJZj8nQx7QT65V4ymzYctNHpH8
	 bffeWyRs8CwVW1DS0Z3A21QVXwm/E62HyAxTBDDVHFWuFmOfwoADhf/r7+wvA9FuKM
	 AP0Ur/Zr1U4mJiMaOLteUwkNlnzGnJzgxgdHTVJfnQzsyjTc25M1DT3/4gBv5Wy7W9
	 AjKoGSOdCLFX+5W6uCgYlJ1ygQK6HG53yseatC2RdZasPGBjLP/lapzMTTNrXs1rMz
	 kAiKHM8PQWPSg==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xYJzj-00000003urf-23wl;
	Tue, 01 Dec 2026 10:17:51 +0100
Date: Tue, 1 Dec 2026 10:17:51 +0100
From: Johan Hovold <johan@kernel.org>
To: Tomasz Unger <tomasz.unger@yahoo.pl>
Cc: Ayush Singh <ayushdevel1325@gmail.com>, Alex Elder <elder@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Ayush Singh <ayush@beagleboard.org>, greybus-dev@lists.linaro.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] greybus: gb-beagleplay: Select CRC32
Message-ID: <aw6QvxU-aqGb45QZ@hovoldconsulting.com>
References: <20261130-gb-beagleplay-select-crc32-v1-1-20c378cab331.ref@yahoo.pl>
 <20261130-gb-beagleplay-select-crc32-v1-1-20c378cab331@yahoo.pl>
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
In-Reply-To: <20261130-gb-beagleplay-select-crc32-v1-1-20c378cab331@yahoo.pl>

On Mon, Nov 30, 2026 at 12:28:58AM +0100, Tomasz Unger wrote:
> The firmware upload support calls crc32() in cc1352_prepare(), but
> GREYBUS_BEAGLEPLAY does not select CRC32. When nothing else selects it,
> the kernel fails to link:
> 
>   ld: drivers/greybus/gb-beagleplay.o: in function `cc1352_prepare':
>   gb-beagleplay.c:(.text.unlikely+0x34b): undefined reference to `crc32_le'
> 
> This was reproduced with an x86 allnoconfig with BLOCK disabled and
> GPIOLIB, SERIAL_DEV_BUS and the driver enabled. In most configurations
> CRC32 is selected elsewhere (OF_FLATTREE on arm64, EFI_PARTITION with
> BLOCK), which hides the problem.
> 
> Select CRC32, as the driver already does for CRC_CCITT.
> 
> Fixes: 0cf7befa3ea2 ("greybus: gb-beagleplay: Add firmware upload API")
> Signed-off-by: Tomasz Unger <tomasz.unger@yahoo.pl>

Acked-by: Johan Hovold <johan@kernel.org>
