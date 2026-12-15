Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366762;
	b=gF1tMkfnMmq+o4wXs3YbrUvMCn/iGd/ULmOdrLsvnb3eIWp+jeZLhpAWnjcRCk+SLuBp
	 U+QI08/ouE4cnPGkDRlgk4jxL96uDTdLChrbddMoo0ZYsL0ml3o8kINgBLeqUhxO3DB9U
	 bwtIGyqV3LqIcQ+fJYGnI56X+HZ0JrWa3NmQAFNbaKP3X/8DTXhRpYycQ5gi2aNQGEknY
	 EfutvOw0eebislrWPF7aM4paNIluBbizGQKaRH2CGhG5K/C0luN80ySQEYrzVj2cRw85p
	 D4iSHmPJQksxBvWcVCLHQodwOaPQxLLHWjUFrmZY4ZfvA6noYuKubwJmlvUUsmt/Zcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366762;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lmSjBt381Int/979ff0RAowhu9l70G3Kq3clcNSHU84=;
	b=5ocZPQg3gvWnCYtDwNiGOCh+H5aq1eqVCsFFm06aBjY1Av07EG6fpz5ovVej7OIf6xpn
	 55QIX4+bl6zbKDMW3Nb6gtoamVfW3Jp9TjOStrwQ1NtyiJ84/FsBo7or0/Oe0y9NnEh/E
	 Qa/xbN1PARYHzObIU4+YwCqAQhwNhSAq2OMD+y+/l6ZKfh5TPdtp8mkV70YkoJACjUcro
	 m3tViFvE0UunnMeOedDK8o8OC936F7/UnYhFJ6UQECcgv6YB6HfnYyPRaw25hp5I/8MgE
	 QrjjKX1ZFz1gMQbCrFJ8izM0MblDOrJc2Fb2mqa6Mw++7uGYBebO4/7JsBw+bD9G4EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxacfvX3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D6E606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:32:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxacfvX3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D7E01F01566;
	Tue, 15 Dec 2026 20:32:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366762;
	bh=lmSjBt381Int/979ff0RAowhu9l70G3Kq3clcNSHU84=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=hxacfvX36D862/4PQDhj5VMpfWwJihtpSOGf5HD5mnTkUU0P7ln9c7R0WfjwboC4R
	 7LPIxxKLYBlQ9mBo6uAKwFBT+le6wl6Rxi5y7wRsD5KQH/Uu36bGfyhufPpnUPZmfe
	 dkFVlnTRDdv7MZsJEaCMvvpVPix848/xDIC0fLJKz+EOcwzZNkeRPSRGp1GDr8Rf2F
	 pvLDvLzsbN57ZDoZD6yyS2qVXvUdxeB8ab4xlDvpZD8mW6xbkkCSVliSV7UVD/5NWh
	 T/OFbabvM6hfwkos3nCspqCN1UYgBswJ/+WibnwHimXSpEiq/qM4aEL/VL35MvP6od
	 QzQduVrHpb7Tg==
Date: Tue, 15 Dec 2026 10:32:41 -1000
Message-ID: <321e39a26caefa797ccd91ec7113aeb2@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: mahuixin <enjoyyourlife615@gmail.com>
Cc: Lai Jiangshan <jiangshanlai@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tools/workqueue: filter queues before collecting monitor stats
In-Reply-To: <20261213102719.34914-1-enjoyyourlife615@gmail.com>
References: <20261213102719.34914-1-enjoyyourlife615@gmail.com>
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
Content-Transfer-Encoding: 7bit

Applied to wq/for-7.5.

Thanks.

--
tejun
