Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797300430;
	b=qt/uOWwv9LezuNU54u5sYhyrcYD68j9eNI9hmlRnJi6qeN/kfEYKBDaTZ8duU0VRN3ml
	 GxN+U/1M+thPKZE/35UAho4sXP5rjbOGvQqc51AgItO5OCEEdigLfAZOIFbLzMcPt3O/c
	 J29ciIK0JFgIe5BUsrSd4QKDlBCK9TnZ1GNaALCdQ8u9kBlSdyu6JAuLaueLbcTrxy7Ke
	 k0MF5FSPYFppWe4eyP5z404ThZjPZlyD1Hi+RSPzXthvvjjAT82fCT2uX2koKWymMiBnv
	 KMIa35Khaq170e4YkFfMhikeW/u0PFauhcuk8uP7Gu1tHW3hLrCa/OnQLZu5G4TGHCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797300430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=3WTLScmEmmQwvV0OeT4FyskU3Xfy4vr1kjanrqlMPIc=;
	b=X2b2Xk8H4GSM/YdBjRKf/Ccmt8/fljr5Rnrd9yd4zmmNAkdhyUunt+0G1a7Om/3mW/Ky
	 HVa2jibxCvNw2ie8Fvm5LzfawvGNbf1U2vPiGD//+SS1V43sgWRhmSZdkPYj+WpU4XsOy
	 rsviz+1nPvacu4EPv0xR7WYIQBUEStdnfNHeg7TXYfoqRLpt1UPDKm0qDsdgbj5jL+x7F
	 t+5zONnQo6BjhwDvwvKrpgWAdXQnjpTpxhQSjPRB2rPNUedw/QEat3QqWPiPtubsczJRD
	 Ku8gN2PhY9ejonbEQ+n3L09S5Ixjma/UG1goWlcyONzuvB3zLqH8sxTfLqiB8ooIL+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YGbV/8e4";
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43089606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:07:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43089606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YGbV/8e4
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f4b1592265so1560335ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:07:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797300430; x=1797905230; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3WTLScmEmmQwvV0OeT4FyskU3Xfy4vr1kjanrqlMPIc=;
        b=YGbV/8e4emduP0iqJnE+hvVFWdM5FR1oG9c7y7XDe/w06w91pL59xmv4gMXcZmi1Ex
         McEtpCfAFf80gdOWyoRaj3eo78HaH8EChRu6IKEHiU/zKBc9XE6/IVIFTw2qRf82vMVl
         l1GoK+T2OYosrAfkLb6mARWfetra9EMRAgr1eDEpvkNxrp6yg6SPz0XxqwA1Kd88K3rZ
         hPJNepZlzht6+R2ZUFK/Ckx3pprYUu62bMklmQ+BrxZx4KxlM+YejtjCC2GSN44At3/X
         6+/dUfSTWD/doI3e5I/yNMTqPzXiRvAZX7f/Hk1vYBCZbyiwHqlQjpHdzZqSRdy1yKhh
         8KAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797300430; x=1797905230;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3WTLScmEmmQwvV0OeT4FyskU3Xfy4vr1kjanrqlMPIc=;
        b=RrT7OWgFweuH4Qugo6hiLcQYMqXRBaGCuI3I0Fpjo4IU2Ke50JGws8mDh5WPEgQekO
         K1ptgogt1I+kdJu1CQ/j2epks40VYi5Zgnu6fvpURJgfMHK3Vft3wT2xN3lzyULBj3V6
         QBNJy2YeYoOFjQP7U8JBnHaq6HuEZvlO3O12iWvDT15BnAr1zK9fMVRN2AsLJO6ZILFQ
         OnqKKLOFNjzUYfmFj9fLpqadhdy96tCHiln3rukhPZnP7Xn+KKaTzV7YP8zSHsvqiN+1
         q+W3mL7lUuUYflyYukXQQbTJIyi4PYE6aroVoDoW3e3phmT7A4NnuzPpatI9WwE9SihY
         w/Sw==
X-Forwarded-Encrypted: i=1; AL+hErHdMp1geJIDByCdsNEwd42ElqnqYKLKwVCYs0UnCbEHt9Qg9LIQU6dZQkEGZ+ub8iVKYK/0SfhB+iA8wxc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhCXx4q2rRS9+ThzNClFEWWSK55p/CSDkUnsgzz7rXJsQJ7a4m
	/bO8pgdFVyoi+0q91ViSr0fuSoxtE8C7D5Fg1B7irfG+7W8/kOgtfCHn
X-Gm-Gg: AZFdTZeRlu5zIKU+4aguXNeLKsfqTJ8BggC9/neDYUw+VOWEIG+klHJQ0T6YJmHEwfu
	N/gzHaSx8c7CXLTUWR8OpfYkXpIOCXxJJtYnqjjtlO5fH6axRbstuBS1hw00xcvBZLZjN36R8iT
	zpev2hDBvNj7hl1z4jjnXhM+BFcrwgdLsNYR08JqjA7lpPHA0BEh3GLYu5CQAP8kSXwZeKUM2xf
	tUyG187O4n9a0KJ2/S2wOjJdmE+U2YcW8hq494de49cTVdyGYZ7RC88FeQkjNXdJEeFjMXgdHRu
	UhXsVIgeC8Vbs4JZxbhhEmYENHTbM6/YeInc9SBcO6NXnxdNRBtfMo8McyawrFRGaVuW6Ti9s2G
	rvywgPP9Y8U1ieWh64cLHNWS7piBifWQUulPzyp3JKFxXdWAEoWGCJueKGZLg82AhfE69Rf0icD
	c8vaUYt6Ie/sMDu+bLMTh39llD8up0HlL8G/o7S3z+qq1mbz0sJd38KQXzlOAN5hDsfVqkocoe/
	kdiNWBr2jW+rvM1QKxxNk7jjvROjRkWh3prNbZGr4wgyAepjVVMnwXBo0YDy2TExVoFGHkjsgCH
	Ed2qdIyl3IoYFo7EaYB8nFo3xJ8lMEizXed/zR26u3TrXz+KxbunjqakI+HBwym6NAdZFlMe6fV
	UxPA+CYpWfO9l4G5njwI05c4=
X-Received: by 2002:a17:902:d541:b0:2dd:c053:82f1 with SMTP id d9443c01a7336-2f5045b4b69mr5423205ad.40.1797300429569;
        Mon, 14 Dec 2026 18:07:09 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc41f3sm2169965ad.59.2026.12.14.18.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:07:09 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Wei Fang <wei.fang@nxp.com>, sashiko-bot@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Frank Li <frank.li@nxp.com>, Frank Li <Frank.Li@kernel.org>, Shenwei Wang <shenwei.wang@nxp.com>, Richard Cochran <richardcochran@gmail.com>, imx@lists.linux.dev, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 2/3] net: fec: ptp: guard PTP register accesses when PTP clock is disabled
Date: Tue, 15 Dec 2026 10:07:04 +0800
Message-ID: <179730042421.1585171.5109860646130177797@gmail.com>
In-Reply-To: <AS4PR04MB9338ADECB38BC89B9337DD2388502@AS4PR04MB9338.eurprd04.prod.outlook.com>
References: <20261210060936.3482778-1-shunsheng1218@gmail.com> <20261210060936.3482778-3-shunsheng1218@gmail.com> <sashiko-outbox-262634@kernel.org> <179705635064.412186.6531354615323492317@gmail.com> <AS4PR04MB9338ADECB38BC89B9337DD2388502@AS4PR04MB9338.eurprd04.prod.outlook.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 14, 2026 at 07:05:48AM +0000, Wei Fang wrote:
> I think this is a false positive, the stop mode is related to WOL, it does
> not mean the registers cannot be accessed. You can refer to the patch
> where stop mode was first introduced. In that initial patch, you could
> see that some register access operations still occurred even after stop
> mode was set.
>
> https://github.com/nxp-imx/linux-imx/commit/70f96bd563cdbf0b7df2d6a5eb4c9fe0006c1bf2#diff-56c5e1f258ad907c2a262432b95e74f7c8d0dfa4dfac1e2d29f6312ec8434d6aR1232

Thanks for checking and for the commit pointer.  I'll keep
fec_ptp_clock_off() in fec_enet_clk_enable(ndev, false) and leave
fec_suspend() unchanged.

> I don't think it will cause a timeout; otherwise, it would be a hardware
> issue. Normally, updating the registers only takes a few cycles. See the
> description for TMODE field:
>
> Updating the Timer Mode field takes a few cycles to register because it
> is synchronized to the 1588 clock. The version of Timer Mode returned
> on a read is from the 1588 clock domain. When changing Timer Mode,
> always disable the channel and read this register to verify the channel
> is disabled first.
>
> We don't need to introduce dead code that will not happen in order to
> avoid Sashiko reporting some issues. You just need to respond to
> Sashiko's comments reasonably.

Makes sense.  I'll follow the existing TCSR readback conventions and the
TMODE synchronization requirements.

> Please wait patiently for netdev sashiko's review results before sending out
> a new version.
>
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261210060936.3482778-1-shunsheng1218%40gmail.com

The netdev Sashiko report has now arrived as well
(<179723042794.3136.11401010496797351553@kernel.org>).  For v4 I'll add
the missing stable tag on patch 1/3, and I'm currently evaluating
dropping the fep->ptp_clock = NULL store while adjusting the PEROUT and
perout_timer cleanup in fec_ptp_stop() so all teardown paths are
verified before reposting.

Thanks,
Yaohan
