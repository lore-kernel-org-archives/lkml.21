Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463897;
	b=HkHsMwyE7HPhg4daySjkKfv5q9U51RUYaeprMeLDLrX6eQ0bDS6nlx7r6ZfbsP7IB8ey
	 OE5Q3hQzX7HBCDhaw6LabP1hcugR3vjKTNFJrzEICSRG0rRtwQKx7sDN4ReCAH69BnCB5
	 cztFFd0m1nm16ppsLYFD7wKRKOwZF6h8X5MnpUfP0A+HGpYz/+Ly0qbf00dkuETL+sOZ8
	 L15rgX6WVl4DcOWzOxhqiivPPlqSQMj3EGPd523OcADYsyyXvQl+t3GArnJ0/uWO6laov
	 vUOGzuNw6FECjZFJg9GtiSOry0qmfJz77zw6LwH6dn0v7uTJbiNrBT118KysweXr+4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463897;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vr17S0CDiJ9oWtVczsF8hupOSYJCQ+kfgyuhRm2YSTg=;
	b=C6rRPLn4PyOAv+8dVMFdpI7cx3WCYuwxO+VxQFxBdNHR3UVqv+wOX+p+PiilKi8RJPgg
	 obESf3/ENFJeSHIWOVZL5jSE02IBi5BQ0JmzjKpmJaBx1vDHfP8Z/Gqb5tSj3sKAIq0tz
	 DjIi1Lop90a+gCLeHqeDYt7+0MWw0cZfwTAQUqp0yYCYF8Z+mZcFiCXO62asB3L/v7mhN
	 QVS6aARLE012MEfOY5KwBky7f93Z10ump0zOKs6K0r2EXqZaagKgc7nz/5z7/Muvz9blf
	 vlK9jXyZINUr/ye9g+LGIbs8mI/inROvRnzHiq20TqF4QaE2PE6oeMBmVufgOLhAwzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="WI6vQi/R";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F0F606A31D;
	Wed, 16 Dec 2026 23:31:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WI6vQi/R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47CBD1F00936;
	Wed, 16 Dec 2026 23:31:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797463896;
	bh=vr17S0CDiJ9oWtVczsF8hupOSYJCQ+kfgyuhRm2YSTg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=WI6vQi/RipwRxf/C+6f/iIqPqcUU/WIdDRbGhlV7GRSW/AQH2hYhR+thcIHeM/230
	 K5IMPnD+LTXE2BQ7r6z98cNjpsiWEXkZyuJysc5TF5RcX1gQrCYLwBpcsx4Y2VxQQq
	 lIrglMtMDubBikOvJdRtIbY+VVJ4YyTax7JCvTHvUKKR1M1p4AXoKGAMRJ0xNhZwWj
	 43oh5Jz6Dq6yza/6mad1JCuaGsiiWmS5i+8Gy/KcihzgGh9dv9IsuZiR03gf1cTdi5
	 9kfI5e+2dj3h3vKCdl0P7Ya13kTL5DkF6wXBAgv1ldM1fnZD7729te0/i9ii25Nnrc
	 Y6L34hmBmMsoA==
Date: Wed, 16 Dec 2026 15:31:35 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Roland Waltersson <roland.waltersson@netinsight.net>
Cc: Francois Romieu <romieu@fr.zoreil.com>, "netdev@vger.kernel.org"
 <netdev@vger.kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, Paolo
 Abeni <pabeni@redhat.com>, Kai-Heng Feng <kai.heng.feng@canonical.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net] net: via-velocity: Stop the device on shutdown
Message-ID: <20261216153135.419a8f5b@kernel.org>
In-Reply-To: <IA0PR17MB668711363A5BE04D1BC3C76B9E792@IA0PR17MB6687.namprd17.prod.outlook.com>
References: <IA0PR17MB668711363A5BE04D1BC3C76B9E792@IA0PR17MB6687.namprd17.prod.outlook.com>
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

On Thu, 19 Nov 2026 12:47:17 +0000 Roland Waltersson wrote:
> The driver has no .shutdown hook, so on reboot, power off or kexec the
> chip is left running after device_shutdown(): it keeps receiving
> packets into its RX rings by DMA and raising its interrupt.

Applied, thanks.
