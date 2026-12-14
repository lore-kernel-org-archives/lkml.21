Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256403;
	b=q43srwch44zZL2J/7HFAO+wv0nX4yBsRsuRwtXuJmueN5p8yrgIBafcmQJQwqv0YIeGp
	 VfOlefm3T19G3M8oxoQjYmvAkEZI/s/AYuGOUs8OWtIDCr/Dq+kBK2W+Z3cW8Pzs4kiS5
	 4cVkMKQrhJhn5d/Gb7ATzPIEdYWvhHXd/xa5wJBFytTuqIXuPu6H1UXT9Kx8/aAf4he+w
	 hlwp2bUx8C5u9poVpRrREypcQGZbSq/2HYEWWMm6h0W0LI7LCo/wK0c8M+WJVPh/d/2w2
	 QzyEZaPQ+wEi55p4xlbYii0nS3+IpjOINRRO64MmfXx3718mBX1cXLZ8aaWBw3lhuLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256403;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hiwuPD94BJFfKAczqAMIZ0JmbVNz+0HHk++3zdNZEdQ=;
	b=wZEwg1euO5h4HxgdwhIX9VcF9i+1wd70pbtxSyDHbV0pc+surzyjfFQTZ+nHYf0y3I4I
	 bmf40UH8slXroPhZi5BNH+DZCTa6OzPCPBj1fxjUOkmPOHDnwUJ1+7o+5bjwm8WYhFTbs
	 ABe8l8LXP26f9C08pr41aW/hVa4AJ2+2NRzWqm+l9SG9LADb6S87bOMqtPoa2osr0oO6d
	 gfWjE73Ma44auuSk57Mvlf5f9KitvEWt7i3TSARN7IRoruT5Nb6mPUoeSfIOyHkchM+OY
	 H1xdmdzoL5wMqUnF+hsuP18Sq9uhFEEB4vE0WbWFyALedY3lhU9Nsc4g3JOiJSP5uPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZRB559X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE117606A31D;
	Mon, 14 Dec 2026 13:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aZRB559X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BC231F00936;
	Mon, 14 Dec 2026 13:53:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797256403;
	bh=hiwuPD94BJFfKAczqAMIZ0JmbVNz+0HHk++3zdNZEdQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aZRB559Xt1RVla4bdC6QCkwJJurcZ12fr9evnIr+blwzKF/chYTdM5nK5vKNvqfGB
	 NFm/Iol350NH92pr/fwksbrPyyZSXVU/kJiTbykE7ow9VVzUQ2H+N8VpJR3nnGS0b1
	 XpRFZnW1JwaHLqZvMvGkEWB+LNk5JijGtXi8Q6SwqEx8whGTGzKfi7cLEKZotR87MI
	 EI3wSEdPAnWybFz0SOyyVgM0mapS2QktRG3WrJRhgNFH61Guwp0de53r5SNt9gXMHy
	 5n/FhyOe6Cm3GOp/zxQjQWR9M3qB0VlIDOA4AhQ7sgA24cVz2LS60qRm15fTFmaG9l
	 vT+CvL7k1RLNA==
Date: Mon, 14 Dec 2026 13:53:18 +0000
From: Will Deacon <will@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, linux-kernel@vger.kernel.org,
	linux-next@vger.kernel.org
Subject: Re: Fixes tags need work in the arm64 tree
Message-ID: <ax_0zv3rDMUt49XW@willie-the-truck>
References: <ax_xeFs_1xgORY6F@sirena.org.uk>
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
In-Reply-To: <ax_xeFs_1xgORY6F@sirena.org.uk>

On Mon, Dec 14, 2026 at 01:39:04PM +0000, Mark Brown wrote:
> In commit
> 
>   4f3eecbb246f5 ("arm_mpam: Fix the RIS index range check in mpam_ris_create_locked")
> 
> Fixes tag
> 
>   Fixes: 01fb4b822472 ("arm_mpam: Add the class and component structures  for firmware described ris")
> 
> has these problem(s):
> 
>   - Subject does not match target commit subject
>     Just use
> 	git log -1 --format='Fixes: %h ("%s")'

It's just a whitespace error, so we can live with it.

Will
