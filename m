Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198537;
	b=eVWUloA1CiSPLem4giKZEtpurFKXI2cHbQZUDwwy2WA9sQQJba03goIAPOOZ1A17E/MQ
	 jV+scWSfA0lF2i46sKrMNKH17scdw3DSWo1ezy+VyVndIIQh5Ho1fnmz/ut744M//ZU1p
	 4GLCNFG3PRZM26snOvK7/lxrqA8NfbNsLcqWdoeelgV0cV22GoPhy9wE5EV0ltKzo830d
	 qZz9b8xXdNQwJH4+MhHZ0OqGzz2qe1mrlmM8I1/nG3cNK352OmerKaNnDZ4e0Pz5qw3Sa
	 ep3meaEQyySwJ+fYStiW1/UA1w7WoAdCx5iBAq8kBcCuE+Ns0EDURpUNeVfTwlMATTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198537;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Ser7kFUjYBhJmXDIMFe6/zJCoLo/Us+AvmWb9ELohvA=;
	b=JxhVLPsgs6kkXIUmzY4CfyTAg+v7V3w8W/UOzRpciCe6dOze4vjyB7tqFaWUCTHy/ZpP
	 ZkKJpL5W72onJqadYr9kQKzBzR1Dl7M+DAWI6KNiiOIVRvQ3Tbj8yX08Wo1x5lwHjDpcJ
	 WK0Rz6e150RecdT5O+jUcPQCJbRbtBC2EOYGRxXvlxuHPqgybvOrzSyNKDoP3LozDI0+z
	 yd8jmbRmyXnRknon68havqObOro70/qaHR2KMFiITKa+9AlYioF+xEF6s4Kn5oXO2ohf0
	 qQC5Zmy557gDMHVYoSDf0L1Ecj/x1vuncvsH4LDbinIUT8VRW0DH6ANxxsjvg++KuxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=b6mbS5ta;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D80A606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D80A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=b6mbS5ta
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=Ser7
	kFUjYBhJmXDIMFe6/zJCoLo/Us+AvmWb9ELohvA=; b=b6mbS5tacHs+4MtrnyTy
	pndzFegMAJW6mLlyVSH5InE9lbQbR+1M7CpQ1ROXeTa820nWoBsDdIwhmN9xfOTz
	SimjtJvbAXwQ3VFR5D/48SqRes3zEuP1bealDYzFQyeMLt1vWd9L+42cTcZ3iBVy
	j7xkzJHKRHm3K6HyOgtJdknusVlZOjjyesvdajU9d9cx86sTjMy56YeoSk/cyrRf
	kwW3HlMYpTHDjLwjWGn0ghnLG4LpQDlYGhCG0fQVTUrgV9GZ6fHKxaaLI9hefU1t
	YikJzUFpkz0FEYxRBcqsCzKAUQxqRo927jbQto5oQ+YMenr/lGjgvJ3/pytgPWts
	Dw==
Received: (qmail 643810 invoked from network); 2 Dec 2026 09:02:11 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 09:02:11 +0100
X-UD-Smtp-Session: l3s3148p1@bc9nD6Jh6rQujnvT
Date: Wed, 2 Dec 2026 09:02:11 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Andi Shyti <andi.shyti@kernel.org>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Doug Berger <opendmb@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Lee Jones <lee@kernel.org>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>, brgl@kernel.org,
	driver-core@lists.linux.dev, linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
	iommu@lists.linux.dev, netdev@vger.kernel.org,
	linux-pm@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
	linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org
Subject: Re: [PATCH 2/8] i2c: pxa-pci: use platform_device_set_fwnode()
Message-ID: <aw_Qg_UBqjKAygvE@ninjato>
References: <20260720-pdev-set-fwnode-instead-of-of-node-v1-0-2dee93f42c54@oss.qualcomm.com>
 <20260720-pdev-set-fwnode-instead-of-of-node-v1-2-2dee93f42c54@oss.qualcomm.com>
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
In-Reply-To: <20260720-pdev-set-fwnode-instead-of-of-node-v1-2-2dee93f42c54@oss.qualcomm.com>

On Mon, Jul 20, 2026 at 11:24:49AM +0200, Bartosz Golaszewski wrote:
> Prefer the higher-level platform_device_set_fwnode() over the
> OF-specific platform_device_set_of_node() for dynamically allocated
> platform devices.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Applied to my for-andi branch, thanks!

