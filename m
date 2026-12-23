Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999069;
	b=hfPyfft5xu716Z9Jq6qs1K/EdlOvUFylIfpbH9EoTtc7XHqmKSL9/GFfP5+b3BWvSxCN
	 NhvCO5c3b9i/xs/+H49OjhxkVwiCNHXJfEmFwjdaKolVSIYGKExKpAdAApxOoSF9x5+mR
	 Ori+jtmrNjY2Vc1R7H7LKxFTWRL1k48IOTVPkPELQz3KTS8k4t4W2hpzNQXUK1v6VFOGh
	 IkVskCLh5TeRXvfwrjigvstbynRqGr2iFQ52OeA4wS52tg362lOqBTQ0ffZDzmJQKpYOD
	 c7VBB4NgD0xqquVGluI4EZDXRDCnlhvLntxwf0tYwTgDAOUT73vy+XrXz8cE7CrbCww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999069;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=v4604AZlQNgF98IHrmcx0lyz5CCxHQyaLgs6ZozO3DU=;
	b=AYW7yx819H/BixKyMVKTRbnDFgLjqDJZyuflnqxWKp7bshtGEMx/de3yfLcaJ4WiRVF1
	 M3sj4FpBPWUXkbzXPn6e91+oa0gIRJre+mAQ/zVDYCaOTXm6mBaTS0CPIq+h1utJdb/eW
	 IeMAiYZFBi73vmob6ZykRnt20jDrnwyE3G8E3ASvqN9NLw4Rz4aT/gz6WIGUOKmFCBIo4
	 eGQ9JxlLnhI+tMouDamaNZWxMgVuqODHbWi5z655otAEARBY2KFxA1QYPhIbMZ1KlyePt
	 G9VRX9VA64JIRUKrcPmMOLDgtMbsz3jCLUiPWHvJONYmtB7QWKGvXEwOZlyDMubFaDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzKMkwPn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E04606A6B4;
	Wed, 23 Dec 2026 04:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzKMkwPn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15C661F00AEC;
	Wed, 23 Dec 2026 04:11:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999069;
	bh=v4604AZlQNgF98IHrmcx0lyz5CCxHQyaLgs6ZozO3DU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dzKMkwPnF5iyfobpFExCNiI/QJr2yCI4lhQP3uuab0Al4lKN/PJ1tCPs3WltfH/dw
	 lajJXz9CI9+fzhhZedxd4pJ/ilSrCG+JNI3mzS2VPCw2tCEKAxgkorV0dA71V/IZrp
	 Vbqbr0NL+sUqTiIR/XJgs5jJ0ZVJuzRVgzkqcSAbkoNGihjlA7B+ZyHo5pe0ZmCKr+
	 By/NZpWjiWEZeGAszrL2NRvUQzFW76p8wEDxe+RdbjCWtjGI+OVX5PGs6wFas7a0ce
	 TX86nYHLXYOjq6kPWmjN+AghhyqoBV3JGOGyiL3VXEZemInBMuiPNmpeWfPU9iaZvA
	 1bjc1HaGL5SqA==
Subject: Re: [PATCH net-next v19 09/13] dpll: sit9531x: add support to get and
 set frequency on pins
From: netdev-bot+sashiko@kernel.org
To: arouhi@sitime.com
Cc: jiri@resnulli.us, ivecera@redhat.com, vadim.fedorenko@linux.dev,
 arkadiusz.kubalewski@intel.com, kuba@kernel.org, pabeni@redhat.com,
 davem@davemloft.net, edumazet@kernel.org, horms@kernel.org,
 willemb@google.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 donald.hunter@gmail.com, lgirdwood@gmail.com, broonie@kernel.org,
 prabhakar.mahadev-lad.rj@bp.renesas.com, cjubran@nvidia.com,
 Oleg.Zadorozhnyi@devoxsoftware.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 04:11:07 +0000
Message-ID: <179799906760.179043.4398859451521885811@kernel.org>
In-Reply-To: <20261218225925.63198-10-arouhi@sitime.com>
References: <20261218225925.63198-10-arouhi@sitime.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] dpll: sit9531x: unbounded 500 ms poll retry of 100 ms prg relock
  sleep

--

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c
> @@ -2132,9 +2859,17 @@ static void sit9531x_reselect(struct sit9531x_dev *sitdev, u8 pll_idx)
>  static bool
>  sit9531x_dev_chan_states_update(struct sit9531x_dev *sitdev)
>  {
> -	bool answered = false;
> +	bool answered = false, bank;
>  	int i, rc;
>  
> +	/* Retry pending writes first so the reads below see their result */
> +	if (sitdev->bank_pending || sitdev->loops_open) {
> +		bank = sitdev->bank_pending;
> +		sit9531x_prg_retry(sitdev);
> +		if (bank && !sitdev->bank_pending)
> +			dev_info(sitdev->dev, "output divider bank updated\n");
> +	}
> +
>  	for (i = 0; i < SIT9531X_NUM_PLLS; i++) {
>  		sit9531x_table_back_retry(sitdev, i);
>  		sit9531x_ho_release_retry(sitdev, i);

[Severity: Low]
This calls sit9531x_prg_retry() on every poll tick for as long as
bank_pending or loops_open stays set. There is no cap and no backoff
of its own.

Consider a bus that fails only part of the sequence. For example, the
divo_old write-back or the UPDATE_NVM_BANK write in
sit9531x_prg_commit() fails, while the debug key write and the
LOOP_LOCK write go through. Then bank_pending stays true, and
sit9531x_prg_relock() still does its msleep(100) with multiop_lock
held. If any other read on the same tick succeeds,
sit9531x_dev_periodic_work() resets poll_fails. The poll period then
never stretches, and the retry repeats every 500 ms indefinitely.

That keeps multiop_lock held for 100 ms out of every 500 ms. The
threaded IRQ handler blocks on it with INTRB masked. A pin get or dump
blocks on it with dpll_lock held, which also stalls every other DPLL
device in the system.

Getting there takes a failed privileged frequency set and a bus that
fails intermittently, so this is not urgent. Could the retry be
bounded, or backed off independently of poll_fails? Or is the 100 ms
settling needed on a retry that did not commit a new divider?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218225925.63198-1-arouhi%40sitime.com
