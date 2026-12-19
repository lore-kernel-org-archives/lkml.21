Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695786;
	b=1EsuQmEzNYuCTL3iOHmXjRnUw0df3lqjmTboS90KmJwC0mpKH+ovjp+PewWaFGwBzKk6
	 wzcH/16hijue1uvZb3BGcnv2TCcFfYHZe9LuOOPIhvKuRypCzAj30JllRgWCCJTRFnXwH
	 IYn5DjkAwr2bUWMRprAYU1RK/FlPlStGgxaaCa88YHzgI+vurYYEb8vMbVfgOrbrZznzc
	 UW1sJaqTgmYALa+26G/UVFkVIa/mu2kw6dgOlDDMwV3Q2ZUTcAW3YPTyJfhnSCRhmsTcJ
	 2LJvo3cPuXskuoOAon2fXfNwuGIxmTKe3iWFoScHFfo4ohdGolbYHZBAUrkXQ33Ue/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695786;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0Yygj//2A9czM6oBETizGPByFRB6BCPX4nDsEwtmwPg=;
	b=pPYrOiAr1rEikDuBsSo3MnBTkCJ8STOkOnOxQ8PoTAoL7x4LDGLSu/1CrMO9Ov7pGr55
	 cV9czfOPa5LNV66BPbnIUgfpsyvxT0Ekb77BgWeEKY1hTeHiLYfEatszNF2PERUG1NjD0
	 MlPnHWc94l8/V4HNzDpHber80iXpuMYHLcS2M9JQLPZBz5qba09IMUnBltJ6+AhKIAPFm
	 SNaUr4aHbkLK6BQ3rBF9z2iTRY8h/fqfu4+hLxrNxPZID2An4lZcfizpXKSAYraTyWhUf
	 boPP44OXm3gkbtOUoAjlgB1HGUPgHt+I9+GNoeZ8PPL22t2YP5VaOk1ayH5vdMN7faQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+VETJ7q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B816606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T+VETJ7q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AFA11F000D9;
	Sat, 19 Dec 2026 15:56:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797695786;
	bh=0Yygj//2A9czM6oBETizGPByFRB6BCPX4nDsEwtmwPg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=T+VETJ7qxUXKsXcGOvvSIMtriKXPZfTYm6Guk1+BLrGm9FQSVYj3lHhirQQPA49Vz
	 bxuRsKfmfhwRYxlVsIF24u8yu0TG+J8sKhIqH0QTNKvuYCOD/KFhwPKPFUUi2cialI
	 CnM+85yGTzbb6WmsouWhOBoaACMBk2sYT02EriJ0SLwtviyrdj+BGuV01hMzaWrek5
	 aMlG7DRq6cGhJXn8Lmq5z0bV1IZmSPMryt/W3PUwLtxHBF+OrJWv7WXM9Pcdu/spwL
	 K9TAkn2ROLWfuqEKTg7DhIN/xzo01PLLLDp1OjLpykQ4TkKoBk9CHfQmlI74JtXwrW
	 3Qt8hMDd3kTDw==
Date: Sat, 19 Dec 2026 05:56:25 -1000
Message-ID: <71713653dd3ea24699026fd24a866c14@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Marco Crivellari <marco.crivellari@suse.com>
Cc: linux-kernel@vger.kernel.org, Lai Jiangshan <jiangshanlai@gmail.com>, Frederic Weisbecker <frederic@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Michal Hocko <mhocko@suse.com>, Breno Leitao <leitao@debian.org>
Subject: Re: [PATCH v2 1/3] workqueue: Add WQ_PREFER_PERCPU and system_prefer_percpu_wq
In-Reply-To: <20261210170725.895691-2-marco.crivellari@suse.com>
References: <20261210170725.895691-1-marco.crivellari@suse.com> <20261210170725.895691-2-marco.crivellari@suse.com>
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

Hello, Marco.

On Thu, Dec 10, 2026 at 06:07:23PM +0100, Marco Crivellari wrote:
> +	/* WQ_PREFER_PERCPU is meaningless on an unbound workqueue */
> +	if (flags & WQ_UNBOUND)
> +		flags &= ~WQ_PREFER_PERCPU;

Maybe reject WQ_UNBOUND | WQ_PREFER_PERCPU instead? Also, can you fold this
patch into the next one?

Thanks.

--
tejun
