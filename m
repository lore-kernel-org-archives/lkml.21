Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470869;
	b=Rqjbob9P8poFzFdkvenoP9qobAAbNBgXhyNyNxoFBfF2Squ0W3LMBUUSdUQf/6SN2di9
	 pckPuvAcZYJixt4cqgqaKYxnuBaV7+aQpoDwb/tuTjJn3qWLMwzhFEqv6A303bgDpBUvQ
	 v3bFVAK03uMLhCBza9wCi/gesxQbRaRPghHPq94z4wzBJJFyJaLMJBWCPqgFZzDpqF46a
	 RYeVSFX0BRJji5FUiulgKnoylK4l5J+3V7a6jSpHg4yhyeIxJArM77AVkhO2wOvMj0K/i
	 tZk7fkYKCztoevobMXmSH26FRP+N8I96VcIdYRO4Rls5phgfxFY/xt3QyrY7PQjAi2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wG3m0H1f7Dh3O0dllbkuKVjW75gjOJCJppOy28FMMzc=;
	b=RHZVIOyxG0NU2Q0Zkjggc4g9HVhIOW3p3XSsEEDQwYiCfe3sKtLQMKBXFF0TxH3tzQFR
	 ig8YYC9sntkUvcdxTqBMZZvf080oaDhExzPZfUWWFcekmrcYfTEqnT268sO4n1EwbCVJM
	 d8kqAXRt2ZCwbRvAcIAF7cpWSgO0IW4hWmrZxc7oGcGXNu0wop+b80W2SeMdZPrA0Kiky
	 ZvvsJNQtG9Zff+C0DACgArBiKUq4zXmPr5WM96DNDZmtr5PqLSdzDMw+0Sqi6pI+Lxk1f
	 1j9gpAMTxcah+Nwr7BhAKVE/lGfRY1641R7LLG8x+GmolISICHw8zB6IDuV19el4Mjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="GL/AX6k7";
	arc=none smtp.remote-ip=209.85.160.197
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4F0606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE4F0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GL/AX6k7
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eaf4e4f92so4130151cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:27:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797470868; x=1798075668; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wG3m0H1f7Dh3O0dllbkuKVjW75gjOJCJppOy28FMMzc=;
        b=GL/AX6k7XHLCMXsSnpYgOwllh8nudD886F7yBlx4CH5odl5v5oJu3DaUI5Hp284gmP
         0ysnUrvB/Pb+MrZoBDU7n68bheUAdVWJmX7Yk/7XAQSCqXqEyjF6+wmcsbqoSK5WnBsw
         6GJEpu3diE2fbKnxEkYjYCj2ov0EMgEWKPwyetu9QHnJwLlLEDT+LSOcRaiAlnOKHWKL
         YOa2SttkcxqzZ8DLd2mUstYT6zbmmEoheJ4E7dp6c9KS+SsoRFRlk13bm6e+RHarTBdF
         rgStnHy/7jNRKkYbPY4vdDdl3N39t/PjfjZ6P+SK7gTLq6QYnG27n3ZdJkmeFMWrsg4d
         qZuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470868; x=1798075668;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wG3m0H1f7Dh3O0dllbkuKVjW75gjOJCJppOy28FMMzc=;
        b=NIKaZz6/sJCtfpBjo7zLkcc2K98aLww/2LI3ajUDhMU4QIpTeoeH3IL4LFzTsSPCAB
         Y3eVya0XKtLyUHuDYWhhyuu80YTZlM+HOpu3q5nFBPB68yfSkNS9b0EF3CQhuPyRSiE3
         kIDwIractuPpL2MbIgVRV5B+52+djoG2HQ6kdGPhYt30tFJLJR3dS1YDugt7EA4XYfZS
         LWoFa4ijv4wNp26tFCbTcLOCwdkcm1wzjux11gp0YuNPX2qFzpd2EvlGqOxmc5OOBR4R
         Z9Gox6jRMBJT4sa/DI+e+o+LDSHa7rZVmAuQEGdKhMx/HnZUI7h347H/HnE3ujx2yYDX
         S3xQ==
X-Forwarded-Encrypted: i=1; AL+hErEiStg0Y4HoVbCYeu+h+n2TkP5a/z4S3dO+2bxsxw8IEqyOA7xt/n75GmwRfpgqs+zZgPO5tzp9frB7PkI=@vger.kernel.org
X-Gm-Message-State: AB4q+uESlOrBf1SR4oClqlEYTNTpDTRbbaioEpfwZdVGPcE325yp9Pbu
	Ohhi9z9K/ndAYL9AbGpwydP/rSivPhovLeDN9SgGVrd+6mINt0Gwbkv1xPNCxgD5wht2Mke7TYG
	/0imHh9OQ8A==
X-Received: from qtcg6-n1.prod.google.com ([2002:a05:622a:e9c6:10b0:560:25c7:f92])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:1791:b0:55e:b02a:12ae
 with SMTP id d75a77b69052e-56050aa3994mr1341781cf.35.1797470867406; Wed, 16
 Dec 2026 17:27:47 -0800 (PST)
Date: Wed, 16 Dec 2026 20:27:46 -0500
In-Reply-To: <CADCevRabdoOGVY+Lrf23_kZf7HjYpLcrunHw7kNnj53emF4WFw@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <CADCevRabdoOGVY+Lrf23_kZf7HjYpLcrunHw7kNnj53emF4WFw@mail.gmail.com>
Message-ID: <willemb.2dc6115655dc1@google.com>
Subject: Re: [PATCH net] veth: check active features in veth_gro_requested()
From: Willem de Bruijn <willemb@google.com>
To: yy d <dangyuyan0427@gmail.com>, andrew+netdev@lunn.ch, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, aisec@cuc.edu.cn, 
	namangulati@google.com
Content-Type: text/plain; charset="utf-8"

yy d wrote:
> veth_gro_requested() currently checks dev->wanted_features & NETIF_F_GRO
> instead of dev->features & NETIF_F_GRO.
> 
> When userspace attempts to enable NETIF_F_GRO on a running veth device,
> __netdev_update_features() updates dev->wanted_features before invoking
> veth_set_features(). If veth_napi_enable() fails (e.g. under memory
> pressure with -ENOMEM), dev->features does not get NETIF_F_GRO set and
> the per-queue NAPI structures remain uninitialized, while
> dev->wanted_features still has NETIF_F_GRO set.
> 
> Subsequent paths that rely on veth_gro_requested(), such as veth_close(),
> veth_enable_xdp(), and veth_disable_range_safe(), then wrongly assume
> NAPI is active and call veth_napi_del() -> napi_disable() on
> uninitialized NAPI instances, causing a NULL pointer dereference in
> netdev_lock() / napi_disable() (or a permanent rtnl_lock deadlock if
> napi->dev was already populated).
> 
> Since commit d7db7775ea2e ("net: veth: do not manipulate GRO when using
> XDP"), XDP no longer modifies NETIF_F_GRO in dev->features. Check
> dev->features & NETIF_F_GRO in veth_gro_requested() so that it accurately
> reflects whether GRO is actually enabled on the device.
> 
> Fixes: d3256efd8e8b ("veth: allow enabling NAPI even without XDP")
> Reported-by: syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com
> Closes: https://lore.kernel.org/netdev/6b19f674.032c4f57.1554a0.0007.GAE@google.com/
> Signed-off-by: Yuyan Dang <dangyuyan0427@gmail.com>

This is being addressed by

[PATCH net v2] veth: check NETIF_F_GRO in dev->features instead of wanted_features
https://lore.kernel.org/netdev/20261216174203.783953-1-namangulati@google.com/#r

pw-bot: cr
