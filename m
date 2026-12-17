Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797487108;
	b=Wc1NE+wf+LHsmRB1ORTHwpt6oCYVCR3AZttH+GWmpsCTIDu/qaESW+O6J+u1ZOAPy1ph
	 W8b6qQh7vhppY43M1MmEtv+x8BYpuYV+Sj4fCTynthsl7Z/iUDlx2JAD3+/KE5yYO8U9U
	 yv04au9hoNT2A1zkJBg76yTtV/mb5hUGTmHz1Llik8VMcO2+d4hkTqmP3dKMEm5NyQRo3
	 +YO8iH5WE0V8XnRX/17NKfIfsEbzwZxlpcfJYzc+Bb50sINiGlcDfKB9ZxTgcGAuUqSMq
	 WW98NMZQ5uim6QHNSZ46Wyr5CzSVHu8TzXnaLb1bS6tie7FsPxq0PlLRW8tdwbmgiQA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=R1O+xIN+ySmt3qzuEGSb0DZueLTKdUe7PX1rBAhr1ww=;
	b=FrHtFdmrJr+1B0kS31HpCao0fvt4PO5ItQG7G958lh+Ciitip5tSfrRRleLLm342RkOH
	 KThq03SFGBuLw9yF/SQkZZnTKy2ifqFgEUSkXf93R3MCC1bW62eIwTClG8uWjdXNrrDk1
	 vp2OcUgUc3m2sBZ/DwkiyealqR7BRxBqGz6foTJjrLp2rhXecHYlDVJPL95+GNbkpXzuh
	 apO9OGigOKboUMrAmF5j0bP/434CQ9X3DIdXS5KHTVXdyi030u4gEmKqFBJkskOcwI6x5
	 e7LZ8Bdd1KiEfCz+s/emy+8cozqM5rklb2irOuL71GRZGKSUPWFAV4Y3Ikd/O+QxJ7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=jMThfJXg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68BA606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D68BA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=jMThfJXg
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-680956596cbso319300d50.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:58:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797487107; cv=none;
        d=google.com; s=arc-20260327;
        b=C8P/rUIoNFRra81YAl87l9Wx+TRReZx6cC7nrXulEe3BlXa8OJtp0Fb3gXqvhcvpzE
         V9XxSiRte9YQN9IJUmWrIQoiLDjyg50AAnYD5N9hAh5Cmq6BYf7xSIeDQTG+hrjeMc9u
         nvtHSEWO2Hg+9C2swdl0fWEqkKKYQturHF2ZwYYAsa3/C3b5jfyhMY88uTdHiAzU/lSm
         VBNZXxqO89/A+lQqb+8JKfJ2Oiv8VUg2fR62F+MXYVsBoVLrqMHR9Eq9crJpIUSSYLw5
         VF/lKcWg8rLva1YdV/ToFJeH93HtjOpDj4RsVf6BV7iuwpW6nMYhy53MnwMNaQtkTGKJ
         lGJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=R1O+xIN+ySmt3qzuEGSb0DZueLTKdUe7PX1rBAhr1ww=;
        fh=LtHuiYDKvcvCvbWiLi/9HermsSrAVNu/QTXDrcJQ//I=;
        b=Fz9W2BVzVxXg5eKVSk3/Q7ZT+YXVMvcYIFZZqwsOjyjP0tJ3icSxJxXN8Yzt9bDHLN
         WDzqDpXfNK4Dj+O4TxBjLjY2xuVWaSojYI16wvf1E9OTHHvSe+n/ivoZqTS0iUFga2j8
         kbcWJ3BrLR/lFV3kYrZVzL9nFU8a3To6Zqo9KQq9pj3xLWjg9H1BRQ8m3O6rwGyG3ysk
         wmPy1Xf879HTxoaAxcQm/JQmr0Z4+pB02MdzgrhoEvuu97VfqMF6hLEiTiXl/AqEg30L
         uU+yQB+L79Wr81q6ezVXsJDrJWclQFgadfoUGvpmTNVvaBKaGCK2wuMoCk7/JXRVsPM9
         MG8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797487107; x=1798091907; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=R1O+xIN+ySmt3qzuEGSb0DZueLTKdUe7PX1rBAhr1ww=;
        b=jMThfJXgIrPGDQEMO8pJ1a/1mwwYLKUbi0/iwCARpb4+nlIcgN9UzoXUMDXSyLh0sh
         O/4VJEnKERtDD5MI2hMNzlEZxWlm4L5XFoYQogSBXG+i/krDV8+rfG3vtbF/0eLnGh5t
         60AzF6G29PHMblEz2v8wgsCETKcMNyE6JlxT4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487107; x=1798091907;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=R1O+xIN+ySmt3qzuEGSb0DZueLTKdUe7PX1rBAhr1ww=;
        b=0Tt0X34X+V8kwTBtDWSYFtw3wuElX9Do46r4hb8x2bv/1L55PpZG5l1R+6ek3TDG/t
         29cywqJ6uoI45apCJSP3TU6+tbFOl+qIf1Xz5kOLweuZ2fMBZ3cWpH+rVl9PzgiIMYR1
         75nxFUwl7IZGyvsNkfS/Sq+uu4BNo9DIHmux1gGZZpnspbCumUzSrAAXWqOGWLy7ZNjo
         39lsSdgEwpIm2BxNtshaIACjsf5cZRY5+52ZJmtis4ojVHawc9Y3hMhE62XE3Av7EnVL
         R5EjmHmvcEjmSWxL16lvC3mfNNlScPlTsc8t7DoL1lUo/s5kfliUZV7zWqWlXtniBG/4
         BmhA==
X-Forwarded-Encrypted: i=1; AL+hErE7Onv7q1r8QEf3dCUPUZyWUNmwug6No6/MtiwOzYqXnVLNlFmJXkWcpIIn/nUnxve08Fa7n4s7N9NxYlk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXrqktjqcr+r+aRTOF34itbNgkG2dsnbR1mT5Sh98B3OxVVIMa
	s8piedzOt6v1J14z7d88zBk/mJt/ERCJix25C3FsnCaGOo59Zb89jo9nbV2WgNtBtl2HhE+Rlxz
	QeLgSI4PMPpVnDcFbvfkSD+jSlu12nUeoYC2vNbql8A==
X-Gm-Gg: AZFdTZeOLzpIpayaHlSB/CMFKxMrxYc6BgAUkf3y+5X1eqMO+7sFRMLkUiDqDueB7mt
	stKur7FI5tt4KqhUUFrvSH1XicHhRAKipG8v51fu6aogOcxvTOVH7KH2hS1k2j0L3uNjYFVhRNZ
	apfDxvuOf48+pY6LbkMNcAHZAQVxxjGE03u2rQm7XanaTteL4ftN06NeKV/BdLa28UMrrMErmXo
	JdqW5YEIhS6Is3rxgoseEZppFz49ki37BDJ8Vg7V+NLwCALCUxuZBjCsMt7f1GhCmDeYf/8LQVo
	a58Cyb+orQxurZbA4z3coL9nq2I7tR1miLDs2vsxsjYvWiWjhnSjjxoiUgs1KlcVg/9g0C9ILgn
	lOz3v8WPoF5ZbTEOoYXFia+RsCjFdioyfBJ4v4cRH/j+O3f3OvRdsOVhGYi2dc5ddpcl+XXwczC
	QftmFJHQDlzzVSIS5KkZaiq+ol6B0amLrxH57RRc6GOE3oOpvpHnsd+Bp6245wCkpWT0IbSMWNj
	AJszsZu6XXU7/34JFahjGVO0JzWcKrmoZGRgLdaJ3rFTdc6xe8U0k8mkg==
X-Received: by 2002:a05:690e:1248:b0:67d:e4c3:d850 with SMTP id
 956f58d0204a3-680bd5b6bb2mr307243d50.80.1797487106788; Wed, 16 Dec 2026
 21:58:26 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 17 Dec 2026 00:58:26 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 17 Dec 2026 00:58:16 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Wed, 16 Dec 2026 21:57:58 -0800
In-Reply-To: <sashiko-outbox-273933@kernel.org>
References: <20261215-ipv6-rthdr-bound-v5-1-aeec68f8d318@certik.com> <sashiko-outbox-273933@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Thu, 17 Dec 2026 00:58:26 -0500
X-Gm-Features: Aa3M54q-iK36hRBmuoWER5Ip26uefIXEGr6HQGXRWEdQ7eVeUsnEbt-f_zTBuUE
Message-ID: <CAFaZ9erEfgrxnxK-wzUPvP8at25uJKg_jgoR-oPkPEaWExL3EQ@mail.gmail.com>
Subject: Re: [PATCH net v5] ipv6: bound routing header recursion
To: sashiko-bot@kernel.org
Cc: linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 21:21:44 +0000, Sashiko wrote:
> - [High] ipv6: egress recursion checks ignore ipv6_rthdr_recursion depth
> - [Medium] net: task_struct lookup in lwtunnel_input() hurts cache
>   locality

Thanks, both were right.

v6 keeps the routing-header depth in struct netdev_xmit next to the
transmit depth, and dev_xmit_recursion() checks their sum, so the
lwtunnel, BPF and noqueue device guards see both. The IPv4 and IPv6
tunnel transmit guards also check the sum while a routing-header
handoff is active, and keep their transmit-only limit otherwise.
Routing-header receive still leaves the transmit counter alone, so
dev_recursion_level() keeps its meaning for socket output.

In a guest, a routing-header chain forwarded into nested IPv6 tunnels
delivered on base and v5, and v6 dropped it at the combined limit.

v6: https://lore.kernel.org/r/20261217-ipv6-rthdr-bound-v6-1-e5e891496975@certik.com

pw-bot: cr

Best,
Dickson
