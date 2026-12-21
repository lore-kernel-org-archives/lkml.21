Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885221;
	b=grh4M1UWlibubd5hgBJFtdetcx/XOBRomFw/IaWOgGQk8WszEAqBoOvT8IPw/g/AEce4
	 VUhuAXtIssgp52Hckh0oCYhZ9nsOWrsOTtp/7zd4EvATyNjgKDqkpzTXpbLEHW7oHc9Ss
	 BCLbcYjnY3Utb9lIRO8Wg7fBMndr88ieg6tFare8+f1ypZOBMPa2DsD0ayWOemPdeOnDd
	 4K14tekLQMRIzyP3baoe6fPA60h1xGZF3eWcWNwM0zPCU14afwLbFFVd3TqzuqdYpOkFj
	 L5WzqRdTRtCrk2y36hQneAwh2TT9AJN0618EwWgb0wpGinAqwS3BfggoDDC7mBQXsXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885221;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=o/6tPA9pdxGdW5QQe8INliOG1hmkm//wLG2u8Us4Ufw=;
	b=yVU9+NDCoKezeVYzqPX6MKrLP5ooR245TfM77M8qffUvIU8jgrw68GJXUMMKU19YsQj7
	 uNPofhT2OGpD0SxHGdVtKw9Ks0Aa3x3Khl7iM0Ow+IqVIGLp36FuD+bPYvyUnFMNy+ORl
	 zt7UdCLB1AkQHwk5B+up51JDMIsOI9cx1Ma0+wuLiiYPODlw5I3dS+fga1FrvJ7ImLjq0
	 isTnF0iYnYM9IaF+UPBwzIzR04WcNBUizjcJF0eJ9PdII308AHkCwePH6U6IuYakioMUd
	 Q+Usa2eV0zTbZgim59z04WyVAbULbgvIThkZ2+An+aNeXn5GBMwcD3VDvymkuYcN/4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C2G8SiQ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B1BE606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:33:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C2G8SiQ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 012BD1F000D9;
	Mon, 21 Dec 2026 20:33:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797885221;
	bh=o/6tPA9pdxGdW5QQe8INliOG1hmkm//wLG2u8Us4Ufw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=C2G8SiQ2ow3c5+Ep2bxopMZRvRK6NTeJa7RDTyqLUw4LUiZHNYIGzyCr2irM+G5oE
	 lPHMXd4wjkZ24vXp9NNf78qzreolCYMcVCnBNTI5ljeS5MH2C/UKK7zHcZ53ij+1X7
	 UqSLmgAbDAIKym75JWlf1kLnLqAJBqNC7Otauqh5qM9KPhm9Yhy9kl/9pCVBaYdbY9
	 eAC5RRpoQQeuIIonqGIbl1dJll03OMFxQgdFt7H//ItfgW8bY6n8UJIsmu5UKuwO5d
	 iSOdJDsWHnQZu3p0gTygD7kXXnWnVoV6gDVRGZzOhA8AdVFuegO1mQ0/H7u8qJ4pBs
	 JDE6WyNOEFxXA==
Date: Mon, 21 Dec 2026 10:33:40 -1000
Message-ID: <1ad01d60a719c4b67ff6a7f614118c8a@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: mahuixin <enjoyyourlife615@gmail.com>
Cc: Lai Jiangshan <jiangshanlai@gmail.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tools/workqueue: fix wq_dump.py when node_to_cpumask_map is unavailable
In-Reply-To: <20261220031718.36162-1-enjoyyourlife615@gmail.com>
References: <20261220031718.36162-1-enjoyyourlife615@gmail.com>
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

Applied to wq/for-7.6.

Thanks.

--
tejun
