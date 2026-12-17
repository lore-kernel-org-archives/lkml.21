Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511913;
	b=YtNttpYzFqakbQ7KqgbhfBaM2Pzd0g9fMq8UpVgcRtOShZgnD89lgB41hHJqFJ77Z+oS
	 wzYziDpA4Ltb7JzJ1SfuF8o+/fECRWDv6xX9nDgI6zGrc6MsMoy5TqUV4qO8zZNcES21K
	 xpxCako6M8UAerQxbBqX+2IJZpgNZTxb7D8vSPoYeVGki+gBmDf/pJCCYKchuj3KioJ7/
	 smD0F6byPgVD60Qv5OmJ04kCcjGm4ckAh6CCxsUt2db6bdEflExfQ9xXoRedJJY3Em9EH
	 PYifAegmRuNtyBcpxQgUwhj8hqLnd9bGiYqznZBYSO64ZlKxxUltlcHlgHpopPZumng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511913;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Nxq/g+Y9iGXmYr3cyXrgzvuXMRlJYk49Y7juF/KK704=;
	b=WeWEC9hdY0K237F8sayxO1JdxTbbNrb+7PT6qPlxFGqlYZUhGW++wHUq8GAYQ4Rz8sN9
	 VkG2Qxf70Tj1gcpu/pyc+BKYA2ritI6NQhBmngirBbkTIacZmE8rXuHiOtUXigmkw7rUp
	 Wz4cR1JOMnMvNIvmfobgp4NZ1aDEIWXH7z5Hf0DsB6bOOXy8McOVm/ob4hs+Nx88gAVNM
	 /SFqIQt1+3yyzCI9nNo6C1Ayb/GFPQwuv161FJ27qqpEBS1Iu9bGaaNhPyKJcIWDrYo7q
	 5jUVyS4heEE3q++kNylFLiJS5zpzz5WX83vMaZKF+u5NMTWG2ewgDzdaMlP82/0F7Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=kNkpaS1f;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="eu/lUOAa";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF0B606A332
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CF0B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=kNkpaS1f;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=eu/lUOAa
Date: Thu, 17 Dec 2026 13:51:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797511910;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Nxq/g+Y9iGXmYr3cyXrgzvuXMRlJYk49Y7juF/KK704=;
	b=kNkpaS1fJMNQsBmNeVOkA4mZD4eYhAddcPeDZMz/iUz2iS2Va6Z/eRdWN55nzoEZN2ag8M
	6c95TXIX1O4zgBb79IY+0GSuxY9HTJSgpo4bBNdDv3ZmwVaA83gIU1pxws6WZ+JrNMR1vO
	FSQWALSUh7CJfR7FiDadgPjt2szXyz01yoEBpxmNujyaZbfLDqliepobmGX+1RUC9j5oij
	sODcoUKAXiQW7MztKZKio+Q6drucJ5c8snq1PkvSKYRlXbtrxujU3cj4w5thO3VTgSnNcB
	1lFkIzsgxn6nokdDRRFVRXYOEAWPC6+HTwVa8kpd7IJhYTAVUJUCwWB0cJ+T3w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797511910;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Nxq/g+Y9iGXmYr3cyXrgzvuXMRlJYk49Y7juF/KK704=;
	b=eu/lUOAa5J/LJ/kqiPET1SXn/4UQdj3/KoB+CTsowTerMIKbWTL3QbQP/ZPrF/pkck9Fqi
	gdTfwasxE7T6sQDg==
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Miroslav Lichvar <mlichvar@redhat.com>, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] timekeeping: Force upper bound for auxiliary clock
 offset injection
Message-ID: <20261217134400-ce923187-ad3d-4191-b067-8cdaaf673c1d@linutronix.de>
References: <20261209222638.86697-1-dennylin0707@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209222638.86697-1-dennylin0707@gmail.com>

On Wed, Dec 09, 2026 at 10:26:38PM +0000, Hungyu Lin wrote:
> __timekeeping_inject_offset() rejects an auxiliary clock offset only when
> the resulting time becomes negative. The core timekeeper branch and
> aux_clock_set() validate the new time with timespec64_valid_settod(), but
> the auxiliary clock branch has no upper bound.
> 
> So clock_adjtime(ADJ_SETOFFSET) can move an auxiliary clock close to
> KTIME_MAX, which clock_settime() refuses. Once the clock advances past
> KTIME_MAX, ktime_get_aux() overflows and clock_gettime() returns a
> negative time, while the VDSO, which keeps the seconds separately,
> returns a positive one.
> 
> Validate the resulting time with timespec64_valid_settod() as
> aux_clock_set() does, which also rejects a negative result.
> 
> Fixes: 2c8aea59c206 ("timekeeping: Add auxiliary clock support to __timekeeping_inject_offset()")
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>

Reviewed-by: Thomas Weiﬂschuh <thomas.weissschuh@linutronix.de>
Tested-by: Thomas Weiﬂschuh <thomas.weissschuh@linutronix.de>

> Cc: stable@vger.kernel.org
> ---
>  kernel/time/timekeeping.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)

(...)
