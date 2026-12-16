Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421488;
	b=cSVZnI7tnoD26ydUCadeF5Wr5ZbOsdmanzd83j8znt0aNvpvDzvnAmjFWbWLnvyRTO1t
	 StA/SpkDvKA7t/c3yCfOnR0Sih4lf5F5ZchGmGExYliegXdtugp7klTzLqOBVRx3/30T3
	 gUKFx0zx9YRf/th1vKo/A/GUbtkGDhi8YbjtBxKyTtmpiU7upR9jYfZmaB0LPEj4BrBI4
	 Z3oWPETPGfHlIBsWI1XAbKRMDXSti5vE7yhj7C3eYSr0F8J5mvYMbfIb+TU9Y1wIPE8T5
	 jQKY9new8entjHlP1HFcJTUf5Ww/K3XqAp3zsfbiioC6vzExBmfQ6qnO04TmGqoh/4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421488;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VgDVmff5oBsr9hLEedU+jw2TpXcfpybD7J9qX8TItwA=;
	b=TR7eJKlTWQGFEuLmCHxhHud9puns9F9DaqAddvtGUG2eHYV0NwcS8wwd4tiS7cM+CgQA
	 /0TQFvc9crncGwHfuSjLKM6nUb5VMA1YJxraFqiN7+AgIQKnFBgFCLqDa0YRgbP0YWNAM
	 zyS7e8nvsDVAB9442xtv5xrwMLZKvh0bj86oXxJyVQi462uoy+fStDHPP64+CRyglaZwp
	 y+9Xa1JptQcFyi3pR03vAY3ve0YTdnu2Rw5CBCkX1Uy7Flb/7Iw6rlre8o3DrjZMknFoV
	 eMVDrhZcR9YWrGjgtvDeilzNKZozMMVVdlG++a2wealBmhqtnUSxGhs0YhulpuaHP8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+JhGn6o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAC5B606A336;
	Wed, 16 Dec 2026 11:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+JhGn6o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 513131F00936;
	Wed, 16 Dec 2026 11:44:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421488;
	bh=VgDVmff5oBsr9hLEedU+jw2TpXcfpybD7J9qX8TItwA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=W+JhGn6oeYCgKbHUI76u5TO09KBKWFjvS/fTwt2ceHayJPImTLyMtGMNzfSu4jYsP
	 EtIUtuj3ff0JsIoBbm0mcZq938tJgMc0zvoU29sbyg3JmfO0r/DVkVN9o1/QyMMFp3
	 jXOGlT9N4PejwCvXd3auybM+CtgsPjsrD/ypwbH9ix9F8wVbkwL1CZO0GRpAdofCq7
	 YZMNS+fez6zrVruv8o32w+gMd/jm3keaUl1PyE/6aaR+QJLD1Sg0xsL0GGBEOzT5f8
	 fkHoTh1+hHDLnlSMudAEw9L9uoMpUoT1BtIedKDE7xuqvRLTSKuaWmGUsCiCVg5chw
	 3zosz4Y0b9IMw==
Date: Wed, 16 Dec 2026 11:44:43 +0000
From: Simon Horman <horms@kernel.org>
To: Vineeth Karumanchi <vineeth.karumanchi@amd.com>
Cc: theo.lebrun@bootlin.com, conor.dooley@microchip.com,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, git@amd.com
Subject: Re: [PATCH net-next v3 0/3] net: macb: Add TSN MQPRIO and CBS
 traffic-class offload
Message-ID: <20261216114443.GB192805@horms.kernel.org>
References: <20261208093646.2652922-1-vineeth.karumanchi@amd.com>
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
In-Reply-To: <20261208093646.2652922-1-vineeth.karumanchi@amd.com>

On Tue, Dec 08, 2026 at 03:06:31PM +0530, Vineeth Karumanchi wrote:
> This series adds TSN traffic-class hardware offload support to the
> Cadence macb/GEM driver, building on the existing TAPRIO/Qbv
> infrastructure.

...

Hi Vineeth,

Thanks for your patch-set.

Unfortunately our CI was unable to apply it cleanly
to net-next at the time it was processed.

Please rebase and repost.

pw-bot: changes-requested
