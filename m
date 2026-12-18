Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591160;
	b=cWwzClLvzP9AGuQi8+UOqLzBEytbnAEjAz5WoYqlDWZr6a6+Z1h18yAyVYCd0Y+bdARC
	 RsSRMPBQeb2236ECp+6867Zk5J8eQ2eaT6ViVlixbq+PxGuSy7xkVJB3Oz0DYhn0ZL6Ph
	 2TTbmcLIOwnZNM6ty+EJcyxahEVYELD53vHPEC76ZDibmabf/RRd6XrORPgfdPOi9Fpqo
	 uuMYUr26tFo/4IFRAUwWkFjYFbykMlr+2VbN6gHa57BKifPo3c4P+bezZqPe5XgGBJBtM
	 ns7ZEhWuqPWU9u2dCfeF4txCX/HBzx4fYz/K8d4GzagZX1/8rCvdvI8XHT4yaxKHY+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591160;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wKVxWMQ+iEwuRKW90PwhouZ2IGOX8/WORif/KiQ1kUI=;
	b=x0vyASUTHcsky79rKaIgzkpKLpv3nja77DQtJ9w2WOW+sUvh+WZgdzRcj2OR+fuF5gKL
	 xKZ/QxLjEQWkSis7J4vjV/8Y+8v2k1pwN5ke1PNkIFpZCi6uCW6e3fOBmV0Fj4RnJ7tTv
	 S4HppMHRFJetMQItwYUXpctE9kiiO+pFc6B+ViIeuwDS00E4oRj4rUEeWUgTUxXjQ/s9l
	 Jww8+R1Z7gqI/0XHEAdrX6aLQPAgwA3tYpFVWm9OsYluAOra6TNQh69QqLgNwmTLVleR9
	 +V/yASocy5PocROXvjBb1sr9hS+aPIHRR2r9RAjIFG0AT0B0hgJp4eDAq45FiMnCwJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMK12e8x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 09890606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:52:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMK12e8x
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 587DC1F000D9;
	Fri, 18 Dec 2026 10:52:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591159;
	bh=wKVxWMQ+iEwuRKW90PwhouZ2IGOX8/WORif/KiQ1kUI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PMK12e8xB6jw3ZSYkTydIu6hWvbNZWWxc7y4lNBzxJfCkN6WCHFpGhb4OwmrWUF1k
	 I7OtNf4/U/w6t9IaflWoSkG9/3+U/AyHLucoKqLUHmjGm34keoSCsvhVzAybhgzbbX
	 KqoiuxJlkAZxCP2FuThwfToLiIwivBhN4FADu9EkR37NJdbT2hwiwsT9ymlXhLr74r
	 2+thlApHoFp5kGDcmPWdc/AHfATa+nGUeb6y43kwY1b11ji+/lJ9g2I6JSwkMECHFv
	 aCSMdILhwKi83mpyblnDN6enxZUb6GEjf9W+A47f1Q8+VpKM47q4SK8iudiyKDTl37
	 MGQl09GQKraqA==
Date: Fri, 18 Dec 2026 11:52:36 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, Michael Walle <mwalle@kernel.org>, 
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, Michael Walle <michael@walle.cc>, 
	Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, linux-mtd@lists.infradead.org, 
	stable+noautosel@kernel.org
Subject: Re: [PATCH v7 6/6] nvmem: u-boot-env: propagate cell registration
 errors
Message-ID: <tugvs3bgi6cakhgrveoacdtjigmk7uaywnrfg4damhhhvxjhvx@bsqmssbogelu>
References: <20261215-submit-nvmem-provider-lifetime-v1-v7-0-091482ce6831@gmail.com>
 <20261215-submit-nvmem-provider-lifetime-v1-v7-6-091482ce6831@gmail.com>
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
In-Reply-To: <20261215-submit-nvmem-provider-lifetime-v1-v7-6-091482ce6831@gmail.com>

On Tue, Dec 15, 2026 at 05:50:07PM -0700, James Hilliard wrote:
> When registration of an environment variable fails, the parser reports
> success with an incomplete set of cells. It also leaves the OF node
> reference for the rejected cell unclaimed.
> 
> Return the error and release that node. The layout core now removes
> cells added earlier in a failed probe; the legacy provider already
> unregisters its managed NVMEM device when its probe fails.
> 
> Fixes: 7c8979b42b1a ("nvmem: u-boot-env: use nvmem_add_one_cell() nvmem subsystem helper")
> Cc: <stable+noautosel@kernel.org> # needs preceding layout-cell cleanup patches
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
