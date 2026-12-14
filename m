Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797244519;
	b=5f7RZyXOSlvx0xNkEfePu5VuJShyXjWlM6+wwN8mSUBoFuAjDWswhvFxHh8FUeqBQ9yo
	 YXrgQldc74nqP34RusEnTX4mdKClVQBJDT93JYdV7OQsIunx1tQHt6vZyoBMslH7qSKZG
	 uFO7uW2QRVHUBH7lqHMGPBP2zusTG8AKY/CeZ3tpKdrQhQWAkWI3bP/i3aHfAjAuY/2jn
	 GMWx93HTEaZD7XDsiBNECS7eUv7nNNI2O/9eSeiN7Mtg9Fhkm5xbRnftbnjBhpZ/mTYMp
	 MAo0eJU+FKeZqlBI8jTq0gXeqgEw2fHgjkBT3+YYurqDasU3rVXa919mKIXRTsml7Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=G4yxwFohJMHddGwzoPT08bc/8tQY1MlaHJZtVqLodSU=;
	b=DCSk369CY3IiUZ96PmglWBtUI0v91bVnGYOW8mpKZhwuSO3UU54W95MInP12u7j1ubhK
	 DhCNYlkYwxzYuWvsKsOJTN4GpALBbjKDdVCJBCxp4OC+H/mIr6myT7WdHy3ZNOhoztCto
	 v95f1dla7K97DYnaoyoZu23VaxqTjZMgnJnfrRD5onAmwb543Z3koadPgUQdIG6RXPAhe
	 JOkgk4O0FplS56mWGv4Ccj/88e/g3tG+WX+qQXIp12FFX8dWsQ6EQkyydJrv3ozslHInU
	 dJw+06ojKAeEEHI+fgd5F1maqByFW/bKvD4l3UWMcvWhh/Udbs+xcN2bwptMHznyWdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SA2wx9zU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B94AB606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B94AB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SA2wx9zU
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67dc7eb1442so2707075d50.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:35:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797244518; cv=none;
        d=google.com; s=arc-20260327;
        b=eon3LJgjGpQBGvkCvrJstPvnZ01vrM+vA5Q/fqbq+PGAgGODqf7ufiYF+Z1nstEqQP
         4WsuaUpAwnZBzZjBt096GqLkADMUpsTcWD3NwEODfzxUwp/zG/Q2UQdAs3W3E8/YcCQC
         SkZ/HbhT2rATGx5CFOsRTDOndbnE4Ko5d9hf00ok1YjMxdlcPxhe+9EGRg6AoSa6xTBi
         4JwvACspr4ZWd3NFegwKGyE3u/2UOrVGTUCLL6+cK4JtF6BAFvnfa4O1AHLxTBNtlz8J
         zXCpftxIn4NBnCKd9Svb3RJAs/Vu0+65tufuoqcwa04d4lrNhvgCNK07KSJAU8nU+drT
         8aPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=G4yxwFohJMHddGwzoPT08bc/8tQY1MlaHJZtVqLodSU=;
        fh=c0gwOZeihrsRBB3BwInI/ecLWHyqXpNVhcSwZGk4GNw=;
        b=YFBBA4JMTtE7y0Q8n49J/D/tjB2Hmnv4rCs/M7SR4aBQYdfPDsSSjCc0ErWhSwPrSw
         lNTxEIws62pNhwvzOSWjKx7Q5AekTmV5ny2qxF8M0X1KqJ2PU5QuYPR4Mre9VqiAkA0U
         4LGW89gEG1MT8A3amdxTS/h5GG1M7gcpiJTLJkcsZ6w5OFzPs3f4FYut7rGc9UixL/I9
         D4dVdyEC8WCi0qbwqOlEznUy2rR2KF3etle2asip8bYf4YnhYj2wyjF33dOoVAny8C0a
         CX4LM1VoP7rbvDgZK05cXPfc2bfgVdB9aWBGnQA2sSK5jpAhqF2d/0yXWVlOgp8bZZZI
         NFgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244518; x=1797849318; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G4yxwFohJMHddGwzoPT08bc/8tQY1MlaHJZtVqLodSU=;
        b=SA2wx9zU34fjFABmD4rH8p8nH0xShxuktoIK7HKWvEc4EXGr+g6HyMEuyfULclEhcF
         XHv8fLHA0BC8ED68i24JIBRMvxS9LGKo8czu5z1lJbbA8qUk39DNd3mGeH4b6rarC8CE
         OE9RPMzh9s9kNNNxWHzqrY7F1BkbGCmXhALGTWYTuxEcp9/uYFRF3zIkCgc5v7m0gsxY
         K86n28ofm4QiPFYkOmPjbWKm8l1hzWGuYoUecTlxCLble4ft+7ATAFvb3owT0iYCvHyM
         t0qQfZpnAinigRUQS05JD9gPpuLALJu2/8G1NdtSXx4EytmDPmzxEmU/2x+NrpfSqqKZ
         sAZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244518; x=1797849318;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G4yxwFohJMHddGwzoPT08bc/8tQY1MlaHJZtVqLodSU=;
        b=xcrv06N2Qtp9ryPWsENiPU1w3m5LPF0f+F16sD3/QO0ceTzo7XZmEyVyWROQH/EnLn
         6NUAPdAPB3cLijsAtfbXPxz9r4RLufak4czihGQhyucHbkQ4sxR9S1KqCY1UKb5TkFOx
         A3tigayxm6TWM38xBQq5FkOIY9kldCbdw3rUFaYQjTbzBciJx0ogD4UDhlprI79NPEwZ
         smcj0KUSu93San/gpbo80WgEJ4bsmM0EBu6LfFj1PNbnaIAcIGT2OwLKUEql5XQx288R
         IAMvStw4WqgLuQDYOZoqGOq4ZyNHN6XtiD8BFd7bJeby1UsVkpVlNV2ZPfURHOkD7vN0
         VymA==
X-Forwarded-Encrypted: i=1; AL+hErErm4nuZc42hpIZNGQTP89nUwkToT4Z/SAWs/RsULFrdwPSCcXPu7zcvK2GJcRv8pnLvS6WtLv4/8cU5XU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6OqLob9TALCHMwJjJEghLOXhvSnnueNqi30N65X8neJkKwfj/
	wPIxbJ82P+7G3QFGHM7BzAsZ7uT8OlPinOMcI5CsKJHtohGuYXG0qHPNKIS/82M+QR/nq5Luofa
	9zqG/JEbeARjekrl9aSxb0KPEurBzOHg=
X-Gm-Gg: AZFdTZev5gikxEoDHwt13xXcdDIRv7xqi8ZrzzFA0Y5lW8pLa+UDIb9xaBkiwpK7IOf
	IxinkYsUbXLNc1NEhaa1zEaFsF5m+scKkYe5S4SG4TK9+8543DvVF/qFQBJm8dlqSkDrJPTrVEl
	4tXxaxtT5hH2GsEjQP1REpGYGQK9yh9q3e72XLSJ8AlSy699mBecznBZRxC8ch+AS0vP3LtQ/5P
	Oy+CZcFHyPh+8XgcNm5NsE1tHap53sMtGQQpVUNyeb57q2B1eWRz7i+K2H6sFeEP6YtxsWo+gZM
	Y8eacoVLpj85tSAIAnEyDiVwdBpvCd8S8UWqovJCNWPnmjXBlxfv5TjEu6pEQw3SBgFtRYEn1q5
	5WJG3Ii4svNuJNOcFSfYuzYzsMkWl/Uo97RU2q9IJ5Kf0j3bFbwpxZJb4qt+OwjBg3ktxG917lI
	RpsRkW64OhTnJ6bVBsuGBt5L/iW16lspfPoJtmmnz1QFl5AqKgDx9k7kqVCDG3WXtrAxk8ZmA+t
	YUj1MG4eWY20VZpX5iHKyk8MbQhr307Br97Z80T
X-Received: by 2002:a05:690e:b86:b0:680:46e4:252 with SMTP id
 956f58d0204a3-6806448730amr3245569d50.31.1797244517686; Mon, 14 Dec 2026
 02:35:17 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 14 Dec 2026 05:35:17 -0500
In-Reply-To: <179724010937.3294.15993087010437518104@kernel.org>
References: <20261214091700.500-1-luob87709@gmail.com> <179724010937.3294.15993087010437518104@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Mon, 14 Dec 2026 05:35:17 -0500
X-Gm-Features: Aa3M54rxwG-G0i6BOg2K17uRAf14dRocS9yqYZ7Ph-k8trPbNkBzDxLhQMwt0HE
Message-ID: <CALa7h7F0z9KJ5rCV3LN2Jzkwr-e9-YcQHDJ44L642c-FXN4paQ@mail.gmail.com>
Subject: Re: [PATCH net] mac802154: disable beacon and scan work synchronously
 during teardown
To: netdev-bot+sinfo@kernel.org, Bin Luo <luob87709@gmail.com>, 
	Alexander Aring <alex.aring@gmail.com>, Stefan Schmidt <stefan@datenfreihafen.org>, 
	Miquel Raynal <miquel.raynal@bootlin.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, linux-wpan@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

This issue was discovered by a static analysis scan for delayed-work /
reference-transfer lifecycle inconsistencies across net/mac802154,
followed by manual code inspection comparing commit f89a03c1e1db
("mac802154: Cancel scan work synchronously during hardware teardown")
against local->beacon_work.

It was then reproduced and verified on an unmodified kernel in QEMU KVM
(KASAN + PROVE_LOCKING + DEBUG_OBJECTS_TIMERS) using mac802154_hwsim
and nl802154 by deleting a radio with active periodic beacons
(reproducing ODEBUG: free active on mac802154_beacon_worker in 5/10
rounds before the fix, and 0/30 rounds plus start/stop/restart
functional tests passing after the fix).

Thanks,
Bin Luo
