Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052147;
	b=oZVnM4HrjgD6/7B2Ty18QaVuc66oRGvo3ejnJ3NWsyZAwP7mi/ZH+UZjypgdFgKS5rDZ
	 2asVaN4HhFMwPZxE8G505DlsYGNKlclNZXO1M/3DvATRgbegiprWEy2Q+8AEk0WcAJ3v/
	 4aaYxNpjr246POuPYIRu7p2zRCzL9+V/8wBeviwkykWUVZAUbjTKBJytcGJzsvvc3sP0/
	 jMM93NS9fnSoWPuuCCiWR1aJiOFNAzPlrSchh4LSr8LG5YULq9eYtmKCYNeOI/wVOJbRL
	 TPUzRswcTeG9cwIdMA3rhlMDJbeu/fPegOfY1ZkdGqhD5RGHiQCQFKyqbJE5y3dBPUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052147;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ek4FT59J/n52kcSALesUjMjmjzWud6nRyykIx0bzBVM=;
	b=C2zAv/fyi8ugy0WXrifcxQ6ZXiaT5Dlkh8I0R/9g2Wq4egETVx1kBvCaAgSVMPcUO9RC
	 qGj9bKO2THV9v1lgFXcJaot1HYw27NS9nGuhZ1NM9Wye/oUDG0Bu3WK/EoATw+r4d8SdV
	 friIwId2Abw/7GlKzTpc53Ay+ZCYzuFHsdbj1fmXqrjgBlgR8QtP5Low7fgkjOA5PZFXf
	 qQ1xcttyUNX1P/RySF/MEUzc2Mh68QKQWlQnCj+JwlDfh7nBww7T/vruvh3D55WFTV0Zh
	 Mbor6AYNRh3E2z8hDUgKk0AZs9vPl6j7RDSe0rlBbGxEuXIZQxueaKfz2a2e4voBwxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JB/7uRus";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 38AE8606A332
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:22:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JB/7uRus
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id B90171F00919;
	Mon, 30 Nov 2026 15:22:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052146;
	bh=ek4FT59J/n52kcSALesUjMjmjzWud6nRyykIx0bzBVM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JB/7uRus4xBRVjCGOKc+76LdyawIACANrVECnWdxxGu8UwSnlmWY2SwSnmXsnsR2l
	 3arveYte0b3AqkScEnuOAXqrjDzQCTO2pFGfnYHG6jskd1n2vcRsHvGe91kpC9wPpo
	 8XjpaAd2YLEwHneEWf8KGtS6z4t2GDRBe5x50JpUP3gIqpTiSZoEmWe3z7zX3RH2QT
	 mp6iJuqAz9a+102TtsKgN2/VSQVpRFf40LlRcYZbz/ETP0GbZo/mbNOqNK8h1m9ukj
	 4M+gv0JCHUsGAWbbllAEkOrlBmUm9QIIS+Ejb9JW9l6w85c24kQQCwGSIBZ0M58PbV
	 ZJ22QGpE0mMDQ==
Date: Mon, 30 Nov 2026 16:22:22 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, Michael Walle <mwalle@kernel.org>, 
	=?utf-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, Michael Walle <michael@walle.cc>, 
	Linus Walleij <linusw@kernel.org>, Khouloud Touil <ktouil@baylibre.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, Paul Cercueil <paul@crapouillou.net>, 
	linux-kernel@vger.kernel.org, linux-mtd@lists.infradead.org
Subject: Re: [PATCH v3 06/11] nvmem: manage cell attributes independently of
 device resources
Message-ID: <kultxxxrgqemzsawkptri6fgpo6fjsfz6irwexzjs4ocyv6ee3@z6lt4ryudwz5>
References: <20261120-submit-nvmem-provider-lifetime-v1-v3-0-523610652402@gmail.com>
 <20261120-submit-nvmem-provider-lifetime-v1-v3-6-523610652402@gmail.com>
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
In-Reply-To: <20261120-submit-nvmem-provider-lifetime-v1-v3-6-523610652402@gmail.com>

On Fri, Nov 20, 2026 at 01:08:36PM -0700, James Hilliard wrote:
> Cell attributes are populated once and remain until device deletion. A
> layout bound after provider registration therefore cannot publish its
> cells through an existing group, and the group cannot be refreshed when
> cells are removed.
> 
> Keep the group in the NVMEM device and explicitly allocate and release
> its attributes. Each attribute holds a cell reference until sysfs has
> drained its readers. Rebuild the group from the current cell list, and
> unwind partial allocations if population fails.
> 
> Serialize group replacement separately from cell-list updates so removal
> can wait for sysfs readers without holding nvmem_mutex. Remove the group
> before device deletion on both unregister and registration failure.
> 
> Fixes: 0331c611949f ("nvmem: core: Expose cells through sysfs")
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---

FWIW I've posted an overlapping patch several weeks ago:
  https://lore.kernel.org/all/20261028-nvmem-no-devm-in-core-v2-1-8ad001474cc4@oss.qualcomm.com/

Bart
