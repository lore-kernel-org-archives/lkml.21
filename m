Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976327;
	b=PypMnyiESlCwnJyhlyMPhLkqoI06aEvXl76qEzvbrpeLNVff6nQRHsDMu3CLSVSOY4P8
	 B5pnPbS3esFoAjxS+jsPq9Z8ZEJZdcZS2zY68Yhv0nXvTh9UevFSY362UjCJHMc5NLHZz
	 3EUtqSnA7Ce5MGbaQD8khwjgm3eJrxQl3Gq/m7htEqfV4pQfD7Ydl42Anl5ROEB1TZKKf
	 ptTS94TPHt+2JlVJw+8KZ2Q9Kjj1FOx35yXbZF6HK2/p0r/l3DGHOIPctWGwgJusC1WtY
	 kZissVXZVoUZaGThu8Qv4XtlhNYlazq+Hyv2HZ7rDeNYCEDnEKUiTj3ofguqKr/yf1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976327;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=T7eUq8IWtXsott6l1qTU2s4AVcix3YERPvjc7l6vjN8=;
	b=pi1tEvjXHUvPRm9krJW08U59nOJ3cUrpxbcsa4SP3MJcD4mLP8s8FfYloZrKU29lsMqP
	 A0C3cc1jqj93HrDzoGiz0jv8NtddxsV6BfSznlTP26orP9bynfurp7tvP0ogjGzEhWuJr
	 jRhiLiBi2OK37etE2sc56KDRX7esU6v2275vomRTZeK5IKiZ9JfxGPvNXnR3xs+lc7raE
	 Y7HW6NYQAxHoQSO4TAkXME8zJ/3xmmvk9gRdqsy9wGf7xergkeT2fXr67+CrJqOltalDt
	 wZ/y9VIJNUftQuJlIpT9TdJktjdwDExtzEoKvDNO1CQYacLJN0RojXgbpt7Irkx6+YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXmiRR9h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73434606A683;
	Tue, 22 Dec 2026 21:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXmiRR9h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF7431F000D9;
	Tue, 22 Dec 2026 21:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797976327;
	bh=T7eUq8IWtXsott6l1qTU2s4AVcix3YERPvjc7l6vjN8=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=EXmiRR9hahtvozED95CgyC1geHDlsu+YWZr82Y9MP54Ry+w6JfWlzFlDq1ZMKP7CX
	 A37A56mQQEZ4c+c8NfUvZais/7D1+Lsruxd2huQ1v33G+sc0VG0dSo6aKC8T75nti+
	 CvR/m1BwD9Iv8stDlyeHNcoVeR+hhtwtHNEo476cJwQkcK3kHJQmkEdkNJzkHGe323
	 gAq43Cl3UEtIlBiExMwQZ1q1LvyG8UIli6E5b5E0JczDSsCvXpoHAXeFxg2KhARrvK
	 rcMO6ya6WvJN+lAIVsV4Hc7XUcOXKzSiecVX0DTRRy4x7vNAPqp92DF9Fcz4qHEajR
	 Mel21VVfGz42Q==
Date: Tue, 22 Dec 2026 13:52:06 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: Ziheng Wei <zihengw03@163.com>, Jose Abreu <Jose.Abreu@synopsys.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] net: dwc-xlgmac: clear skb after freeing on RX
 error path
Message-ID: <20261222135206.62ecf9f2@kernel.org>
In-Reply-To: <2d91c185-1b1d-4216-8e13-78fbbbc479be@bootlin.com>
References: <20261214132953.228176-1-zihengw03@163.com>
	<2d91c185-1b1d-4216-8e13-78fbbbc479be@bootlin.com>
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

On Thu, 17 Dec 2026 15:58:08 +0100 Maxime Chevallier wrote:
> Is this driver even used ? It has no in-tree user, zero activity besides
> the LLM fixes and broad API conversion, and overlaps with stmmac (although
> the XLGMAC path in stmmac doesn't seem to be used too)

Please post a patch to delete it once net-next reopens. Looks like this
driver has never seen much action, and only PCI ID is for Synopsys
itself?! 
