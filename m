Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798500615;
	b=5Rvh75XLVMnk4zBQyIsUJIgaNOAEXx6b2RlSJ9BalY5GpOzDMi1bLd/ypFRASrjKDr2b
	 eci+E2Ei3QYmKDu/EDSs0SukQbNnUIzbkKGjiAaNMPugiSzuKepy4KkiA1+QrVN+oWpvz
	 /saK5CmTGp7lIoZkC+TL/0u3du6+uFdtOoErJvCJPbfcEQH2KOL/I+W4I9ntZgXCRtmxe
	 VWdQW2Ps1xEylU7jksVLTzkDhssRa2AzzYyAaPagAoHU0fyiaA/H3FURPwB0Ib70VntVf
	 j1jiHJ9ny6t4075Ugmqo/qrr9Xc+G5K9gzX2ddAXO7XzA5Xv8xRTShlXMVuvyX+t/lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798500615;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NXqzVP/BFJT5L7LQtQXMRGUsJwqZHJqM2KdknZq6l1o=;
	b=ccMhEUR4eNb8Hm97ySOv6KixhuBsXvCJEwkUlOEIqaC+VBiGKEZhHd49U1O7sRFV4LIg
	 iKHxnixnenMTkRviwPOcaPmeO5qiibejM1dBRcHNt67kzG//ZJheWyn0mOr3SI150cFR3
	 BNAL1jgRDuEqaE+YsKauQHHxEuSSbd10PNshBpNRp75FP6kHqWY4OpV7DhzfgXkhnzoVN
	 QMzHVMLVniHxD1sqNEZARtWw6WEP2reb9mErPFZgXDVB0/0nZoK52daQLCXUNkKNIPgT5
	 +qlegpnBVQ8UHeCe3oAMeg9+DbLxu95PghurfO1rw1rUvZ1jQ+E+rUBl58UArD4j9Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrUmGrFY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDF4606A683;
	Mon, 28 Dec 2026 23:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrUmGrFY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32CAF1F000D9;
	Mon, 28 Dec 2026 23:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798500614;
	bh=NXqzVP/BFJT5L7LQtQXMRGUsJwqZHJqM2KdknZq6l1o=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=LrUmGrFYvmOjAHsS34mLLhmw8rlgnnagrjGZxqgvHuxtMeLldb4V4bd1Ow5IAUXQ5
	 dcc+aocwOjT/p9Fd9Ri0J50+fkbv2GDYJt9/rO0ofs8JQxgkTPpirUnYKVc15zWcBf
	 soWR4Is8xSGjRx8YgubvlHLxc4bCuSl+oYey2/oZDNMiw7h36pwiEhMa5vGWJBfxYF
	 Vs1518VSrR/s+H9/vJcR8A1DoRp9uIUqjBnVU87nVi5OM1e/2sljJjVagisxIVL8fp
	 cZfY4uzVyG4NoBw2+U96YY6L7W/8ch/0sE84BpHc00xuSdBLLGf+zPYikGL3AP6oAP
	 jqIT3NrMEPWhA==
Date: Mon, 28 Dec 2026 15:30:13 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: wen.yang@linux.dev
Cc: Maxime Chevallier <maxime.chevallier@bootlin.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Ong Boon
 Leong <boon.leong.ong@intel.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, Kurt Kanzenbach <kurt@linutronix.de>, Nazim
 Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
Subject: Re: [PATCH net RESEND] net: stmmac: fix TX ring use-after-free
 during XDP reload
Message-ID: <20261228153013.36f2f2ae@kernel.org>
In-Reply-To: <20261222053801.145181-1-wen.yang@linux.dev>
References: <20261222053801.145181-1-wen.yang@linux.dev>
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

On Tue, 22 Dec 2026 13:38:01 +0800 wen.yang@linux.dev wrote:
> stmmac_xdp_release() frees the descriptor rings  whiile the netdev is
> still up. It calls netif_tx_disable before stmmac_disable_all_queues,
> hrtimer_cancel, and stmmac_free_irq, so a concurrent stmmac_tx_clean
> or stmmac_tx_err can call netif_tx_wake_queue after the  queue was
> stopped. stmmac_xmit() then writes the freed tx_q->dma_tx in
> dwmac4_setr_addr()/dwxgmac2_set_addr().

Sashiko reports seems to warrant a v2 (or whatever version this is if
we count previous attempts).
-- 
pw-bot: cr
