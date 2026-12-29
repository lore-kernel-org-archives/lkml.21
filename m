Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798588098;
	b=xkVAbAjGY5V1LBsAcVYY6jemTBg9qobg9mIpYBAUp0G4uw8mR6m7tmUgDyyhENLuDpjk
	 NUhlIUcvNJzKdWsr+LligbKXXjIvoZGMs+fLmKnJekImPXgQS9E/GDQvvhnd1vjzTKyVT
	 pYt2jPYNRxm68K8+JPEii+97dFmFopq6YsKqbXiTEhwLju3dPN/mBir1cwy6DnRXUR9Qx
	 n1WneR7HK6KamAYbXqPQbY1G99971h579eUPVp083SreqyOMlG/rQD7MT7TN303jopCTN
	 aO9nQZykkx1IyDUHHnaXxbHSdt6iTW09OKJcjAP0FYBr7ItxujOpyv9Dkqsm2F3uzbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798588098;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Yr46vP9Rl0yWEjUoZlVTj4tT2rNFSW6IOFmvOrwMB1U=;
	b=mLnQG+BuJct8Im+vuKB+eat+fNqRfBsag76cUfsHvVaone5us1XlG0sHg9phJy6N87DZ
	 S2fJ3chHCx1DlnEJBhfIbYwANQ8Xy/kEShi1nWbhH787j6o2369lihJ8yzfkDAgmpMryi
	 OiP5Yf68s+X6Kpkne4AfVJaIRXQfNcTFJpfFAPGO5Y0ziSDHPlIczuxExL2uQKxdb0FQN
	 zTT9YUGV5UmKQ6VzKGlA/KDiXUsH6VwXYO99G1Yh4VnqFGiIKVh6akLUWGh7G/cPCOuGZ
	 jt2AZIU/luhY1y1idOegxFvlF31PxoFT6dUAPh4+82FLADBG7j7FxZyusFvPkKxtOWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgCnVMBL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F488606A31F;
	Tue, 29 Dec 2026 23:48:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgCnVMBL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FAB61F000D9;
	Tue, 29 Dec 2026 23:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798588098;
	bh=Yr46vP9Rl0yWEjUoZlVTj4tT2rNFSW6IOFmvOrwMB1U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dgCnVMBLbeBoAAKR/ZRos/5AqUWSt4k/6rHvt2kBPC6P4dXDRcUAaPAkZQzxgEWxt
	 oEgwD+DkXzojpvfd6AOVgkUiS8xl0O6WTNfSqK0PeIdsch2PGtRQizLuDzyqslx4Pa
	 orG1oN2INDdai1E+RSntytMp2SOH+XosgTzc7FZSpIjEtXA6a4mdEP6V7qondtE6Wj
	 yBikpwPzFMxUpvnjY5Gu1Pt5uEayaS6MwOVp5FSyhUlb4KoHjYq7Fk94vkIWMeKndJ
	 iYTMKyfIfIC0hBdp1jfIJQkRiZXFta30Z4ga9VW51/rKKnYv1ZrMUc1ijyEQrgwiAI
	 vRtXcIUODcNtA==
Date: Tue, 29 Dec 2026 15:48:17 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, Joel Stanley <joel@jms.id.au>, Andrew Jeffery
 <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy
 Tsai <billy_tsai@aspeedtech.com>, Jacky Chou <jacky_chou@aspeedtech.com>,
 Benjamin Herrenschmidt <benh@kernel.crashing.org>,
 linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 00/11] net: ftgmac100: Fix TX SG, NC-SI pause,
 and Aspeed probe/reset bugs
Message-ID: <20261229154817.110fe989@kernel.org>
In-Reply-To: <20261220083800.1-1-william@wkennington.com>
References: <20261220083800.1-1-william@wkennington.com>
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

On Sun, 20 Dec 2026 08:37:51 +0000 William A. Kennington III wrote:
> To keep this series focused for the merge window, v3 splits out the
> larger reset/locking restructure into a separate net-next series and
> keeps only the 11 small, self-contained bug fixes for net.

Let me apply just the first 9, please respin the rest as needed.
