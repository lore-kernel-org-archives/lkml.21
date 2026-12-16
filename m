Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797404449;
	b=QMNTzZJvnXTogJ1iyHWZ4okhq83VO9y/ticCMhL5aJ4zFTU1FzSayFXOzj58+uKfjblG
	 uuyj4zCRG//AS2YOVSY0MfkwDw7Gly+lEt0QqW6PSHzJHCCm4jC4kdesqTMs5ku06JLRS
	 pLPcDr6MB996GRplLhJa8b3N5/7dCcCJPLiHUpMhMUcHWJuyPiSHgTyUx4S8Qa5msBFgq
	 QK8XKcEfzjnWpkQ1BqODJJDcnvdvsc4t09Y+H8YIZvdPoYmzYRSRSUZYtur8f0C7BEt5v
	 ym+DwStQdfoYbY86j/xV4bkBwyJpQmWjM5NIc3Ds8XX7FI/QqCkiIkjBl4cU6ckYgnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GU0rG4TxJoFJs/LoUq6x/DboT563J2UvC9fPgVkOdfo=;
	b=OqqFXphA0sg9AGQmMUSxD9TkNOi2PZrM3o8jhliwVnmGPVemjq8MPKkOJyoWFpCJ+G1C
	 /nHSyRDmiLS1X+SsfKrAsEb1cZRog1dCtzy4AY5udwpN+xdl3iZvJSQA5dL/uGThuvMhC
	 wLmavZwRyr3wy5ZcAhKGUmnH7pvG3QaZxD428KWzCOcL1Kd4+EIzsU3w54du1lzf1YUja
	 Cwt+OFkLDjak8ZOQoo9EZte5AxRj1s9YnEiiG3peClldN96DbI2TlKcf5kpRprhy7GvOX
	 gFSTBSs/UwpKDlrYSQMrICeifC/j4CuK6FxsxbMhqWwJ0X9Hewe5ZUKx/vRzsN93Hyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F1qEZSqD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6F3D606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6F3D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F1qEZSqD
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a18d15c4cso2487680eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:00:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797404448; cv=none;
        d=google.com; s=arc-20260327;
        b=g3F12qwSHG9LNnkZeLbvO4vn2yySQeCoNHAQcS4Q2Y4S1panTgvRXIXTF6f+t6DO12
         4uVWqs4bV3YPAXzer2zb5jVDOkfbXql3Pl8BfY7Kmp296nWI6BXWXgq6Pj/PUiAKiC33
         4hs2wW7umM5aRBhywkYxBgxPEWP6plf1cu+yC3oC2fdOf2ENBdABjsm+c4pylftOtJWm
         TI1YUDmXeek9TbO73DUjo7Pq72yD7g/LWvKKPBum5dbyOmfHVjWIUFPmnCTL4dsYfiyZ
         k9w+P7OzXspU09oeWT3SG7HxSRmehFZLKIj0ILEVmTv86JsBUccWSw6WCmiH+4IXH4jQ
         w6wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GU0rG4TxJoFJs/LoUq6x/DboT563J2UvC9fPgVkOdfo=;
        fh=WIdLoqn73qlGnx/ntuqixJSZiEaZB7dX8xHyNzEwuS0=;
        b=qGr5DlureTWmsSVs6I0ti7SQPIcbNjDw0HkusefBCduBYEZsh9BRQQ2y9yXGp18T0m
         MXPCZ7cOI2bmtTZQr9lpCe+duNLGOzlfynlrRgVUL4fC7df2cXdSvMEK6iMpBu2qFoiK
         X8LxGWdfve2VxFjf/9TbPJsYaKlGIzeQRHwjH3eO7CyDBN2oeeFu5OUAziOcuTF16MgA
         N+1Ac+NCVI5iWJSC049S7xTdjCM0QWHUuJJMNo8iMiMMdj7ZQZLNgbfdQb0XKcja5zRD
         Wg42FYgJ+YJitlnxWWIRFP7JQiYFVNkDIpPKrXvPpu7FJmEKiKwp28RCkj7q4WNKbOzx
         BaBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404448; x=1798009248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GU0rG4TxJoFJs/LoUq6x/DboT563J2UvC9fPgVkOdfo=;
        b=F1qEZSqD1CVeCAwNO08WyJ0dQIdDdaLwLkKqhY+xduGxfSpb3ok7DTkUwk2jCKEe9x
         e/8hJvtCD7fDxCVV28nz05yz64m9mQ2dI4sDuEs4BP9dx906w/6sqH32Y+8fd6hejb8A
         BT3B0XPE4BNM+Z1nukKJgBzDBR3G/R8aI7xqhqTynBlqnEHgIGvrUMFtRgPyPK6jSGx8
         SV6Q99trklkhgp10bm8G/cXubbhINU2MCo6zBtCWfH9UeQ19TEStLbhDwTgzltr6q+tU
         jU4MZVVYP+FJW4800ADGHmNf7iXw0vE/vdfYvmCI2mQMWsBzPe6HyM2sWJSmQSZxxJ9I
         CMLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404448; x=1798009248;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GU0rG4TxJoFJs/LoUq6x/DboT563J2UvC9fPgVkOdfo=;
        b=Zh41baVdRGau/YHcoLVmtWJ016YWf3+uqr1aSqrkVfwEVBprJR458OGhXxI8G8/bWP
         1y0+FDoL1RM/2u/9s1yDKjDmfwlLDPNsgMTDE12lvtJmrSy/tA0ZRvLUQM0agkOBDPBm
         Mw+aXhdcfjziW5eMd3TN+dVldKtoIIyARMyh9m2Kn6Gv5JMxqNi9Gz+FcxMrjbMIMJhl
         +yXmLT1q/noQ2OMLcCOkOoHB4qMJm8wfPOdvaZr7MN5W8dxkTSibfQH729O2vT6N+iBo
         scRUJLjKEfpysNKCf/Y8oEswSpmtQUWW3R/SFMCnUXfwXJ3EaR/eJHWY6sL9iZlhKJLa
         wDhA==
X-Forwarded-Encrypted: i=1; AL+hErE965kddPrf9AtscEIqpm5BdaC76gGWL70D7aY+8GtHsdgMgjNXkk0lXsdTBw1Aux1jg+pEx9BER9KAFJ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbaTsDZ9Tek58z8fHsBKdlfHWwNDbokIFIbq7vqlJxqtG2NqN8
	aNsoONjhp2a+aYsX0HTgxNtYeTjmDxH6GOA5s4fRlvwkCiCyTLhxweBmHRMR2GuQGgJaSRWDu0U
	FT1J7fiVYU5pkdibQwrJNXokUuVKssik=
X-Gm-Gg: AZFdTZcitRzUrHZRBqP9a+tnjt01nMtxbGniqoxOvyoMdskWkTiqhJ5JSGO+kanbkKo
	lwQVD7m2zDMInOcGApeGVqkEZfQgRGYnbtcVzXtdr2H5oSxppUKe3vmmylCbDBzxwxZ5OR3QMw2
	UFgfq22U1P7TEJ30ahyIuUoh/nmMvDE0mdmPX2eh/98zci+sLWwgIkJyVzmr4AdO1yK4AzJICbP
	iHcZzvbCEDaQVruFzt4AHzcEHB9PiDvNUDtE32jAY+iJCXLpa/aKKERRF6VYNJbs4PjVYvUhmEH
	tz+Ct8mpQDwrm+7jnH4ZdZBPImJlgQzBGU5SZ7eYrcVRswP4+b1KETJBUAxTZ0njg7lOJFtiNcd
	D8hxqx+/1ZDhsjgL4h4TSUXLQwKyTko9KtafCjOjStBxN6u7vouDPsEe6dQLglj6Qxr/RwS2upO
	oajAubHVTIkK1AyY4r
X-Received: by 2002:a05:7300:4306:b0:386:1e2e:ce0a with SMTP id
 5a478bee46e88-38a543371ecmr2403625eec.27.1797404447821; Tue, 15 Dec 2026
 23:00:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216062550.2959-2-23159100078@stu.xidian.edu.cn>
In-Reply-To: <20261216062550.2959-2-23159100078@stu.xidian.edu.cn>
From: Elad Nachman <eladv6@gmail.com>
Date: Wed, 16 Dec 2026 09:00:36 +0200
X-Gm-Features: Aa3M54qs56EmOVKXM0K6e-yhdK_QK8Rfm5OlmaTuV8itv1tq8I-bd7YfN9c-rq4
Message-ID: <CACXF7qkL_a5RvTX+T3mREe4GGgGkA3DDdRcqbQkc8LQC7XfO8A@mail.gmail.com>
Subject: Re: [PATCH] net: marvell: prestera: Destroy the hardware FIB table
 only once
To: Shuo Qin <23159100078@stu.xidian.edu.cn>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, stable@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Bin Yu <byu@xidian.edu.cn>, XinCheng Wang <26031212453@stu.xidian.edu.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:27=E2=80=AFAM Shuo Qin <23159100078@stu.xidian.ed=
u.cn> wrote:
>Code review of prestera_router_hw_fini() showed that it calls
>rhashtable_free_and_destroy() on fib_ht and then rhashtable_destroy()
>on the same table. The latter calls the former again and accesses
>bucket storage that has already been freed.
>
>Remove the redundant rhashtable_destroy() call. Keep the first call
>so prestera_fib_node_destroy_ht_cb() still releases each FIB node.
>The nexthop group and neighbour tables have separate lifetimes.
>AI assisted with review and drafting. Compile-tested on x86_64 only.
>
>Link: https://lore.kernel.org/r/178952253180.22033.10137454952622538480@ke=
rnel.org
>Fixes: 1e7313e83ef7 ("net: marvell: prestera: Add cleanup of allocated fib=
_nodes")
>Cc: stable@vger.kernel.org
>Co-developed-by: Bin Yu <byu@xidian.edu.cn>
>Signed-off-by: Bin Yu <byu@xidian.edu.cn>
>Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
>---
> drivers/net/ethernet/marvell/prestera/prestera_router_hw.c | 1 -
> 1 file changed, 1 deletion(-)
>
>diff --git a/drivers/net/ethernet/marvell/prestera/prestera_router_hw.c b/=
drivers/net/ethernet/marvell/prestera/prestera_router_hw.c
>index ccf6cf98920f2f5fbe93aae3b28e0c81610be37d..63d34468abe49760f7b587acc4=
66523f088c5ce9 100644
>--- a/drivers/net/ethernet/marvell/prestera/prestera_router_hw.c
>+++ b/drivers/net/ethernet/marvell/prestera/prestera_router_hw.c
>@@ -102,7 +102,6 @@ void prestera_router_hw_fini(struct prestera_switch *s=
w)
>                                    prestera_fib_node_destroy_ht_cb, sw);
>        WARN_ON(!list_empty(&sw->router->vr_list));
>        WARN_ON(!list_empty(&sw->router->rif_entry_list));
>-       rhashtable_destroy(&sw->router->fib_ht);
>        rhashtable_destroy(&sw->router->nexthop_group_ht);
>        rhashtable_destroy(&sw->router->nh_neigh_ht);
> }
>--
>2.34.1
>

Reviewed-by: Elad Nachman <eladv6@gmail.com>
