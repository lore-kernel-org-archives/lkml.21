Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796190912;
	b=BvocbFFGaBrqM/BcRdfnmrZIja6+bV5TjtLld4WpVIpqIUVpHPJPLfLDsingIKKlM/Us
	 PxwSkmop3a3tsGexZ9WAvdkfvtAQwoO6PXTZFypLgBYyXSZFjEVeOZobUjezKqnCmgYIC
	 eQRuoYF2o04ITZroG/37B4pMHA2sABDiXQQM/F9WXvsIW0M4i95ErI/BETOk8ldniF63s
	 kzwoCj5R0AZZ/dQ5C+a4dLuZ6goxE9FkFfI8hBRyUcjrMhlIdZ+QETvpABJJUkDem8iq5
	 0xOknuIjGufvTf7OZPfd/UGfJ7OmTZTrlQvJzp7ptMiHznMTkspzFQb/Z2nL7iJdqvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xaWh+xa5OJEVmFg3HUM19IquBmYyV14LJ9NKXNo6WAY=;
	b=oKtPYAAhwN9MPRNAXnG/OCiMbVXJOuHUTOSjY2VkGG2spOgdwB2ndGMIuWNI2LSfaICc
	 tGP/OFtUp5Y2ssqOQOF2pq1ip42tRoLbnyS/BexCxlSS8rynbehwKfJHJl1H+X++dS3c+
	 /wObOWg9g7QEck4d13UeLUPrNNbGsQo6vWmQiPzJikGQfsDBY5BRi6dW03UqHCIqpkL4K
	 022kT/7KZoj8SI+1l53ptK6MWoiGXJOIpUmTg90DDYiaQ2kZFA05sfo3D9e3jEXw1iekr
	 k2zyGVXBSxISxevkogVV0ZSJhjuJ3kYYl9/BKd8fZJY8DpE9iz1Xp5jwX1xtsva0HBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XlQQzHZk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24F6F606A323
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 05:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24F6F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XlQQzHZk
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso15019664a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 21:55:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796190910; cv=none;
        d=google.com; s=arc-20260327;
        b=FPykLss6INC1T78olVbKWpimGpWKXLTkBv3nlZisXFkXKJ7wfVoZFVfMlP8F4l6bgB
         65radT6s09MDXxkoCeyt731plR/S1fwUuKouSXwZizTXX9YcJjC6wTonrmwWrdoEfBy7
         33Vhg6qS/TNws7whDDAs0ayHcItbZT6MIOs6LFUJ09oByDC2WdbGjzZFQU6JAdIFhBFT
         Z1brL4GRfMGUB10n2NZXz+cyqJxpOxK/u3Zwm9z/wk2yL9nzUFQuk9oo7RyY7OWn5NjM
         zyqKQ1uqaU1QMLmo8TXtPHiXdX6JUsSz+FoxdE+reDwjuovEmDTEx0PlxIYhFx0Ou3pG
         haTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xaWh+xa5OJEVmFg3HUM19IquBmYyV14LJ9NKXNo6WAY=;
        fh=rtF5v+7cgPYQ/dEfpNs7zYlLSTPdWxTwtMQm0r34hBI=;
        b=oKNl+SnxA2YCAjFz/hfymv0rWwvwtBnL7F12wdVYyr+iWPjIMaYc3Eb2hkqA7E/FAb
         PguGzvAobiGFsJS38Lgx+FpEkSysd0PbEc2jwwdX5QHNuvAiYVxdK2gUHW1d5492OQjV
         0YoyZEUYU9pKgTPBzAwP2GOz/KQQP2+Kh38uR6IxmvmLJfB+lWpTjsekk51gD5NqPbWl
         H8l6+G/ZDeCm8Qwa7OKz2IYM0wBNbFPxV+kji0eK4VvZpJRdqCWUaA6e8prep29JRNHz
         wJbveanOGxyqKmSaM2POGzAbs0tMc7qdfqYmUTK9bzLLI1p37yvQWJ80oqjNWEQYwkrq
         oSYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796190910; x=1796795710; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xaWh+xa5OJEVmFg3HUM19IquBmYyV14LJ9NKXNo6WAY=;
        b=XlQQzHZkm0ebKrl2VtplF/L6MyHmlfax78PiaXy11okT/Tjdb8JVQtFYwLEiaWsUva
         RSVKh3AS9L4FzIao3zEUaBgLG3vVEZLE7s2ccvQy0ctEo6vkwGtc2iJTDDE3VmO7E5Tf
         HDGq7iUoe057P1DQhyLIGm2jSByUt2tAf0psziGLjZHiqR1BfBR82BL2V1rJSAi4IXzf
         fAiIQPhVmQfgMyMICpXk8dlzhcx58eBZNOJorVA02iMdPgmnOZE+/Vc2pgIl1nFzS3xy
         pv63B+2x27TtXVpvRutsLlXmA9LGAc3GzsyoVqsvxAePF0DzAMOelY8arEVbVa0sH5Xj
         +i4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796190910; x=1796795710;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xaWh+xa5OJEVmFg3HUM19IquBmYyV14LJ9NKXNo6WAY=;
        b=O20i9d1drqcS/YclHVU7uXl8Yjzi/Aunx3zirmCwxFhtKEQa+oqJ3xhV9M7CCYMno+
         kSC2uCjOmG8EwzUSUkS2HSPZiWyt7T6cQeAU+JPnkm9AZn312QOtms/c+IfD2Xxz5CTa
         cxgONYg5I5tl8DRgjh7yfg3udaYTdVQN/VTycJd+q2/R5llGz6sv7gs0JfLmd2FqeUNS
         ndkUkMQIICxPmzT61Tzm+7y70I7LkevMa42EDyRb5+sx/5qcck5of1IlBqNXGSx/Q3z7
         xrSp8Sbba7bjP8ruxLQ1HI3WlVYBOjADqK3yndf53EknkIjhtm7OTdF3twCQFYWsQ4Pp
         EaIQ==
X-Forwarded-Encrypted: i=1; AL+hErEMipNCVX7oZXbI20K9KbfGf6uX0AeHd5AUoWyRINObV3ngUOaqEI57jd3NVT9BOjh6JsW75NCe6sFgNdk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4a/h53tvvR0X2S9QFOhbSrJAU1Zwp8j4hJi1xcW2C9ONU/oo0
	Exa6VPYb1zCDFcbS4j/Wf3pY0TfMwUSiFI8Q6/OBaX9LQ9oq9m397Xc6LTjnnRIdE6vZucZPf+5
	nXtKZel4w6KpWlRZj18e5e0+cZTjqjow=
X-Gm-Gg: AZFdTZfnvma2dBg6XEVA/YiHdHvXLawFb7U0jZx6nzTtQ6L5dJzApG8lcJrtsxhuw41
	fJWzLELewQ/u23moOrzHOuPY4ztnxhjsFJcBqrKgQXJOH58z4hQsfdbMLprDLyL4JJg8t1QHP1R
	EBcH/gEH+VX39sT/KJscJ9P2zkW5Yx5kEQAyMZylpy0QLhnR2OntX+BSEcdNRkQa6FxqmHZZjqQ
	15cK67bZGBcgViFyKiz3swlSNI7vFO4SRs0yaoNyeyfpW0vtCWm8S0FiZcM0Jp6LLTfjK8miR1X
	yKTzC1GhLAHqf6kyn3i50LMPbCTIbq6FTzyMrbDVyed90UWW3lR0k2U6+0WIC5AgRbB6SNZITvW
	jA07hM14YVHWhH03diyLMV5TYIwpf3pVRim6V78FTQJtBqmxtDLPiveSGczZk6YA6AbtN9A==
X-Received: by 2002:a05:6402:b81:b0:6bb:1309:f0b6 with SMTP id
 4fb4d7f45d1cf-6bb1309f175mr13729226a12.1.1796190910359; Tue, 01 Dec 2026
 21:55:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130050729.893-2-juanagusnicco@gmail.com> <179610295120.3146.5772948202560480809@kernel.org>
In-Reply-To: <179610295120.3146.5772948202560480809@kernel.org>
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Date: Wed, 2 Dec 2026 00:54:58 -0500
X-Gm-Features: Aa3M54pkRmsuKqrssoepdl1bp4tPO_AS6Ep1Ngoa0KaZS4ckgJow5tCMaH6CFk0
Message-ID: <CACQ4Ach-_wy+JuekmYoWixNgSHbuJKmQjsOoA472GvGv0EFR-w@mail.gmail.com>
Subject: Re: [PATCH net v2 1/3] udp: Keep the bound device on disconnect
 unless connect() set it
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, kuniyu@google.com, willemb@google.com, 
	willemdebruijn.kernel@gmail.com, dsahern@kernel.org, idosch@nvidia.com, 
	shuah@kernel.org, tpluszz77@gmail.com, brauner@kernel.org, 
	alice.kernel@fastmail.im, kylebot@openai.com, joe@dama.to, leitao@debian.org, 
	xudu@redhat.com, netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> - [High] After the whole series, disconnect can still widen a
> connect()-narrowed device back to 'all devices' with no conflict=E2=80=A6

Preexisting issue and already known. Maintainers can decide
if they want it addressed as part of this series.

On Tue, Dec 1, 2026 at 12:29=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] After the whole series, disconnect can still widen a
>   connect()-narrowed device back to 'all devices' with no conflict=E2=80=
=A6
>
> --
>
> udp: Keep the bound device on disconnect unless connect() set it
>
> When __ip6_datagram_connect() sets the device of a socket that had none,
> this commit records that in sk_userlocks as SOCK_CONNECT_DEV.
> __udp_disconnect() then clears sk_bound_dev_if only when that flag is set=
.
> IPv6 ping, raw and L2TP sockets now use a new ip6_datagram_disconnect(),
> which takes the socket lock around __udp_disconnect().
>
> > diff --git a/net/l2tp/l2tp_ip6.c b/net/l2tp/l2tp_ip6.c
> > index bdaae1b64d25a..36f79b098113b 100644
> > --- a/net/l2tp/l2tp_ip6.c
> > +++ b/net/l2tp/l2tp_ip6.c
> > @@ -441,7 +441,7 @@ static int l2tp_ip6_disconnect(struct sock *sk, int=
 flags)
> >       if (sock_flag(sk, SOCK_ZAPPED))
> >               return 0;
> >
> > -     return __udp_disconnect(sk, flags);
> > +     return ip6_datagram_disconnect(sk, flags);
> >  }
>
> [Severity: High]
> Can L2TP/IPv6 sockets still be used for the takeover that the commit
> message describes?
>
> This path clears a device set by connect() without a conflict check. That
> is only safe if every bind conflict check ignores devices set by connect(=
).
> __l2tp_ip6_bind_lookup() still compares against the live device:
>
> net/l2tp/l2tp_ip6.c:__l2tp_ip6_bind_lookup() {
>     ...
>                 bound_dev_if =3D READ_ONCE(sk->sk_bound_dev_if);
>                 if (bound_dev_if && dif && bound_dev_if !=3D dif)
>                         continue;
>     ...
> }
>
> IPPROTO_L2TP sockets are SOCK_DGRAM, so CAP_NET_RAW is not needed. Could
> an unprivileged user run this sequence?
>
> 1) Attacker A binds L2TP/IPv6 conn_id C with no device.
>
> 2) A connects to fe80::x with scope_id=3Deth0. The call chain
>    l2tp_ip6_connect()->__ip6_datagram_connect()->ip6_datagram_connect_dev=
()
>    sets sk_bound_dev_if=3Deth0 and SOCK_CONNECT_DEV.
>
> 3) While A is connected, victim V calls SO_BINDTODEVICE(eth1) and binds
>    conn_id C. l2tp_ip6_bind() calls __l2tp_ip6_bind_lookup() with
>    dif=3Deth1. A is skipped because its live device is eth0, so V's bind
>    succeeds.
>
> 4) A calls connect(AF_UNSPEC). The call chain
>    l2tp_ip6_disconnect()->ip6_datagram_disconnect()->__udp_disconnect()
>    sees SOCK_CONNECT_DEV and sets sk_bound_dev_if=3D0.
>
>    l2tp_ip6_unhash() only touches sk_node, so A stays in
>    l2tp_ip6_bind_table. Without SOCK_BINDADDR_LOCK, inet_reset_saddr()
>    also turns A's local address into a wildcard.
>
> 5) A connects to a non-scoped peer P. No device is set, and A moves to th=
e
>    head of the bind list. On receive, __l2tp_ip6_bind_lookup() then retur=
ns
>    A ahead of V for conn_id C traffic from P, on any device.
>
> A later commit in this series, "udp: Ignore a connect()-set device in the
> bind conflict check", fixes the UDP side. It changes udp_lib_lport_inuse(=
)
> and udp_lib_lport_inuse2() to use udp_bound_dev_if(), which returns 0 for
> a SOCK_CONNECT_DEV socket.
>
> I couldn't find a matching change to __l2tp_ip6_bind_lookup() anywhere in
> the series. Should L2TP/IPv6 get the same treatment, given that this patc=
h
> moves it to the new disconnect behaviour?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261130050729.893-1-juanagusnicco%40gmail.com
