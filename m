Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591336;
	b=WzZq4xrGel6DRxm677YJvXA7Ih1tm+TD9bp7+heUUoWuzZhS1RmnkwHyv1CEo2azV9t8
	 uRPhihNcQueaRruOHLqz6NfnxDjGZa2C75PGoE8TAoynBZ/+3SI8SYn8VPWxVXipvCAwO
	 WZq3+G1IWy/X25GIiQoLsl+JjfnPGvyb65dQp1QPf2xTJyOa+NWC1GWke/IOn3biQ6wWc
	 mBD4ndkEHyYddwir31d9Z2uemoAsWtLSkNtLGHCsa3CtwwkIj/K8BjULIayEYdVLerVjI
	 vZRBUpC9g0uOsprbA864mO4ofJnesHdv7wy9YOBjTn85Z1UdFVbkWGy8QHM+p+N1Lhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591336;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UVJl3xLCbmf2YYzlFSFRzyx49ETkKrUG2h3xo8uzFzQ=;
	b=i/bwBEcvoo1mBszomgX2NjUFwVQPQVMX4pyx4m+2gKKR8U9E8JGeHVPLzk9MUHgRcOST
	 x+TVPGZrDRy81fdb4cAdc9NtyAoqZWLDu+dcXwpzSithSR8OyvQgoc3p/9o1or4SUDRhI
	 m1BvbnAxd6YaHdb2nlVcx2bbMk43kumCYIiSpyeG08y7uFY0YL1ZXLVMBsvKCjFv7DgoE
	 qNA7/5XW9b7/TH2CgLzsd7QLs987XQYh30Roaf2hXeOWX1la8JMMdStb0XDqabqAMrLU4
	 2lDnKcThr8zybChKfLu+lX1KXEFJqxRDkPjfXDSxFO97wqLwwdPSFkS/woZFtuxamxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DizNrTU2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id CCB8F606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DizNrTU2
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 8A5971F000D9;
	Fri, 18 Dec 2026 10:55:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591336;
	bh=UVJl3xLCbmf2YYzlFSFRzyx49ETkKrUG2h3xo8uzFzQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DizNrTU2h6W225U/J9t684r2ju4zkF9f4bs4WRnDx99Kux62mPpBdnJvi7XkShuKw
	 +n4hvnql3KkqDiqfE5BlEIzEWBjjxydQePuejrKSMbRvrP/HFxpvlt21ye1jZPeyJ2
	 XM1sf9kkvnwJob6SiYslp4cvHgrK39kfvoY+B9csDzVx5sizhAsZhZXoUEohnaPOQp
	 TSEopqBwJ5K2CQCddFJKJZREXCJkP5UdeSy0XjGK5dYLt4L/f/cup+kwaQt5pRod0l
	 pflaR7Diw2+bc7g/E0wiijW5hPCMKkpgp8U4pFdPPBre0MNPir9ZfvARrQN22ia6PS
	 M026+7Ixj1ohA==
Date: Fri, 18 Dec 2026 11:55:33 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, Michael Walle <mwalle@kernel.org>, 
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, Michael Walle <michael@walle.cc>, 
	Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, linux-mtd@lists.infradead.org
Subject: Re: [PATCH v7 4/6] nvmem: manage sysfs files per cell
Message-ID: <yaojgcezga4rh2nap7vdvn23dqv6pokvf4ceyl7igljwurnu3t@xmfctvfnffvt>
References: <20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com>
 <20261215-submit-nvmem-provider-lifetime-v1-v7-4-091482ce6831@gmail.com>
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
In-Reply-To: <20261215-submit-nvmem-provider-lifetime-v1-v7-4-091482ce6831@gmail.com>

On Tue, Dec 15, 2026 at 05:50:05PM -0700, James Hilliard wrote:
> The cells directory contains attributes from both the provider and its
> layout. A single attribute group gives the core no way to remove just
> one layout's files without also invalidating open provider files.
> 
> Keep the directory until provider unregistration and store each binary
> attribute with its cell. Remove the file and drain its readers before
> dropping the registration reference. Release the cell-list mutex before
> waiting for readers. Keep the existing one-time publication for now.
> 
> Each cell now owns its attribute and name, so the provider no longer
> needs the attribute arrays and group it kept for removal at
> unregistration.
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---

...

> diff --git a/drivers/nvmem/internals.h b/drivers/nvmem/internals.h
> index 8dfc992cbf8f..af16acb06bf1 100644
> --- a/drivers/nvmem/internals.h
> +++ b/drivers/nvmem/internals.h
> @@ -38,12 +38,10 @@ struct nvmem_device {
>  	struct nvmem_layout	*layout;
>  	struct nvmem_operations __rcu *ops;
>  	void *priv;
> -#if IS_ENABLED(CONFIG_NVMEM_SYSFS)
> +#ifdef CONFIG_NVMEM_SYSFS

What's the purpose of this change?

Bart
