Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977801;
	b=qFmiIPKlKJFTmcJm1oxmqoc1ypIy4BqhiZrRBTx1a52WOe5XVaqmb+NtjQ5hv0QypixR
	 MvKo7HVVioVrYOn+UAVE/UITmZ0mTdy0mim/vDqDBTG2F0lkEw4VKACawkF1VJH0ZHncf
	 99nxzycyZCtza1EABoWtotp4y35oHCEL5jfE6gGy4VrORLQAJILNihhgcQ8B8/Uy9H41O
	 IYhE5i06ch9/0lZFXwEZn5a5pulBU6LnGM6u4aA1pknMBtRcBcBFvMXjvhg/9JCMLOOze
	 NYsQK/N5UZTuqZSiQUkAcxuRLghKD5YGrFqs6miB/2MPLx/xz5PvEESniooJ48MdZXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977801;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=G6p1tYueId0IzhutoWhhf17m9XK9PCVk7H67XfIyN+s=;
	b=DHasw/i8CBSJ5Bble740Ic3+XE0mY/buj9esarFCJw5jMPN/NjJF16j0We46iI/hc0dW
	 nz1HyPb8mSwbxrrOSiJLzlHcW2yAFDMPbYHwuBcWw81W1ki6yWjWO91DUHLjiRgw3mive
	 3bf/wTjAZFoKj6XpkaLxSE1+E43wSYaD6UYcRdyV7fj23esjFz46kCiEbPrYJVSFt17Fa
	 fDgsme8eNaYplyaEd57vYOSuRy8ggCu+dSXy8JALHom7ApQ8sf2D862MJydqq20JeSvuC
	 EpRujfxZlOuRkLBLBskEhTJZRxmpJNtZvpZbZBjSYsvnwnDrzQRFU+fhJIivVB5qX3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YdHx3Z9G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5316606A31A;
	Tue, 22 Dec 2026 22:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YdHx3Z9G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27DD41F000D9;
	Tue, 22 Dec 2026 22:16:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797977801;
	bh=G6p1tYueId0IzhutoWhhf17m9XK9PCVk7H67XfIyN+s=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=YdHx3Z9GmszqfVRZp+XKvf49Slz/mRvue7w9iQyq71bxHE/PIqFLMRbR01kerH1nj
	 Rmr2rCfpp0b8iXhDdZ/f7UseaB+B0bmOLRtvBVnFUood9y84Wxy6fU+rSCjj9Y9auS
	 G7JRoWJ3id/gAxUGThCsPU3xCY/Mw4gZCWGjz6/YR8mkbxjjUKvo8RK2eipv8tZU2T
	 Wq348PXLK64kHU3DjQ6HgWK+FbcgW3xghVHZot91OQ2qAqMdeYc8QJF/Pu77Me4kw1
	 J8+j1wutMssQfrq97HX94xdYc6NTYFteTrkthZu6EFD90dVzL/galBwUW4tVS1mUX/
	 6GTTIlK3rnMCg==
Date: Tue, 22 Dec 2026 14:16:40 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Alex Guo <alexguo1023@gmail.com>
Cc: Vikas Gupta <vikas.gupta@broadcom.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Bhargava
 Marreddy <bhargava.marreddy@broadcom.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] bng_en: add the 800G CR8 and SR8 PHY types to
 bnge_phy_types
Message-ID: <20261222141640.3805184a@kernel.org>
In-Reply-To: <179730623930.3231201.14266343274211646282@gmail.com>
References: <179730623930.3231201.14266343274211646282@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 15 Dec 2026 03:43:59 +0000 Alex Guo wrote:
> bnge_phy_types[] translates the PHY type reported by firmware into a media
> type, but it ends at 400G_BASEER4 (0x37). The bnge firmware interface
> defines PHY types up to 800G_BASEDR8 (0x3d), so for the 800G types
> (0x38-0x3d) the index is past the array and bnge_get_media() returns
> BNGE_MEDIA_UNKNOWN.

Please fill in DR as suggested by the AI bot
-- 
pw-bot: cr
