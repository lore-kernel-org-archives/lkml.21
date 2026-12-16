Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432281;
	b=nsJNXVVgYfPNkXIsOR6i5mXHJhP0zri1ru4l6sfAvGPG1AVJGagGpuyXksAV5VtDRo6E
	 sHB5QRoRkVGeWLI3BCc0oLAaV56l7ErTUE7Rf2yNdrUafSNLJ+dJNx+WUV6qxGneuvhXf
	 +PxwnSMHCCO+NuGMz5y888nzfHicYXemNHCm2gPWD23Vdqaaw49hYdvVgr49gwkGZp68K
	 fKEy4lwmxFZ54rl4RHRRtac2U7ub3YZpCpy4n9ZqFq87UfVn8VwkbyQIqtKKjpwe9Aiam
	 qOdSEHuGRRnQaXrPyKUzGcfv6/qFs2qYFIOjlymMQXylbWzLtEOyIDTQIBl7q5ErsVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432281;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=kyiBVCbDImRusbh7QB56/V8d90S9Y3r5Jnn80WL+c5s=;
	b=0XnCg/G4oluAEAtjPdjqBvcwlRXkDPaqP3dU83UDuixfpScc3F4lQ5bfMBzbifBb3z65
	 7E81jU/vuVkSpnmvft6QtLwYRmqn33wLBYXRI48AfSq3lSYcArKSU6afZn9uZR66RylrI
	 9omTzXiqbenMyuhFrXRw0CyKhGnGtzQc2eZqfn9QfN/aScYUTGb5bbPm3MLyLfjPBM7un
	 Iih0d9xM+Ph7XwTuPycHMOOLNEbBIadX19gdfRwI44f7d3o9e+OU80usWeTOY2FVTE3SV
	 n39vV5TaSS3CJcNXDXe0/K2njxhpex9gGneq7vbvRQ4dxNyDCXVjDU0HTZVywwgtyIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=THMyfVqN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BDEF606A31D;
	Wed, 16 Dec 2026 14:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=THMyfVqN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65EB21F01562;
	Wed, 16 Dec 2026 14:44:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797432280;
	bh=kyiBVCbDImRusbh7QB56/V8d90S9Y3r5Jnn80WL+c5s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=THMyfVqN2SwIglpYS7rr9pGzz5Mj8CHuOyCEg/RI0lbzgBhX0T92RyqJUAI1/gxgA
	 Bg0qlarvsqsYiuCCMV3hqIhOSOmUK5x5jm9IzPigIFGyQmqvWfnNUNXinkrpJ1qESw
	 z1rTlL36YhhlPOvfo4EoPVz2dYUPYdfDl11S3XD/HBsFHvMYzJtcwU0lPG5Kw8GZ9d
	 PwxT9Gx4Y+XghhqmklMLHrkFFpBNMZYyOSHLR6d8G6sXcCHlpJi2fxUrJuV74/iy8E
	 lau04MqhJH0lQhPt1IAymiB31jV+FTA2OsAsr08ltiZwIZ114RyqWXWsS1G8aPiHsS
	 NZ+y1hc+iTadg==
Date: Wed, 16 Dec 2026 14:44:35 +0000
From: Simon Horman <horms@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: yuanfuxie@stu.pku.edu.cn, andrew+netdev@lunn.ch, davem@davemloft.net,
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	kory.maincent@bootlin.com, zilin@seu.edu.cn,
	jacob.e.keller@intel.com, aleksandr.loktionov@intel.com,
	u.kleine-koenig@baylibre.com, dbgh9129@gmail.com,
	satananda.burla@caviumnetworks.com,
	felix.manlunas@caviumnetworks.com,
	Robert.Richter@caviumnetworks.com, rvatsavayi@caviumnetworks.com
Subject: Re: [PATCH net] liquidio: kill droq tasklet before freeing output
 queues
Message-ID: <20261216144435.GH192805@horms.kernel.org>
References: <20261209214943.1107219-1-yuanfuxie@stu.pku.edu.cn>
 <179719948154.3136.475722133488085988@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179719948154.3136.475722133488085988@kernel.org>

On Sun, Dec 13, 2026 at 10:04:41PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 (2) · Medium: 1 · Low: 2
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The commit message's evidence and its stated trigger do not
>   match what the code does.
> - [Low] The commit message gives the call chain as 'liquidio_remove() ->
>   liquidio_destroy_nic_device() -> octeon_destroy_resources()'.
> - [Low] liquidio: redundant trailing tasklet_kill() in
>   octeon_destroy_resources()

The above seem to be valid issues that warrant a v2.

pw-bot: cr
