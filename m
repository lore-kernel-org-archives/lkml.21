Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798760800;
	b=TvtsgFINufLtVN/0U5CiqhBd/9VzWtWN3DeeARaXLkUj6CQ8Bpe3AXHnE2kwn/i1tTlg
	 /FALOjm8K+0SKZrubijjr8ZY09TUbtz0y7t5/bDw5WqhMrvN5F+G4zyqSZEg3UZzo8Xgk
	 665Uk6xFq57auFgmsllNMfOCfkIpkyltTFF+YrPwegc0r0pbW90FzhK3K2YHMlxddJxP0
	 q6+yXPkSmS5C41K8fHp7plBZpazlLQKt9hATtrf6xzYuTbBfzVJfS7YzsUeAtu5K6dCCf
	 W6QH21HpqoY+puQWtITUPc0uATVJrVmUJzBScz2qCyAQuSvuKrHn3ofB0jDgtZxPZLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=n6HvQp8JZWgagt3Z8zXu7jZvPWe0nBYGuooso1nStEs=;
	b=ZuWU1yBYxntOMZTLf/jYdpFuHHOvC70D0JAC/cnj7YqpXJ85F1zbl5iSCnr4gioN71rc
	 irnU9yW1qOqA2Cqrwv/aIjjHtYJsCQqIOHMY9Skli8XTSnxWu8zxyutVh23uDfAOey7nL
	 0ldUN1glVFKIwA5Xe9UuHotp2jvoftj5+1+iEb5CdglvpN6oAi9C+Zin4svPBhGyQO+5d
	 96h2CVCc+NA1N2vH8MlMsTa8FUv+3o7aGjZvaZKDPV7ypE1WoXi7Ij0v3IAAFnHmfavBT
	 nwWJhHGU8tDcddu1V7V40aJ30DuXKiIS1JkXpe3o//Wfx/jYIx3Dd7oNjwKFoXMfcnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ToE9mgAq;
	arc=none smtp.remote-ip=209.85.222.197
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E0EE60A2602
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 23:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E0EE60A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ToE9mgAq
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e82c0d587so1340861485a.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 15:46:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798760799; x=1799365599; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n6HvQp8JZWgagt3Z8zXu7jZvPWe0nBYGuooso1nStEs=;
        b=ToE9mgAqRPbGiBl53WJD/NV2vLFQCVuVsFNtno8+qQY2/DWW/HqM3S34Urqkiy7R+N
         WcNyHgfupsE5L+FVvPRCbJpr5NbAtP7lVomgNOOo6P5CWQZao7otx/2Dm4FxQdeKPaOF
         TBLHb4BrZC9Laoa8paXmddOlZN4Z3kwMF0u6iMO0CebRb2kdtEM75Rs0w1qpIJmUqfQH
         wSErSR7Z/RtpU5hhJMqKIrlYbzRJaMr0sEz3kbwB2QKrPeKGOkWjVSW7W6hd12/HwlYT
         OSJjwyvTdP9tTgDPLb6iokqz95AiQT5X3BKTA16s8uhTOlA2tAODhLfcOrDg5LcZHGSQ
         7T1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798760799; x=1799365599;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n6HvQp8JZWgagt3Z8zXu7jZvPWe0nBYGuooso1nStEs=;
        b=kpHLWq13NI0xIA4HRdRzM4YU8iF9R5ddedfy5FRqC+yJjNuvmplE78/ItATqAtIS/D
         vq0F4TdEYwJ78Dgui7mQfNwAjNa2+tEVlT7zq+SF5l5bwzYibImQ2bmM7nSGZmM5aXMU
         dv/xWGfKEehvbPqcow3JHSfsxZCBGRMH3p+c+Z5R3xaQBS807NvLkRdG4KY7opofwmP7
         9t3JR1R9KE63xaK/nKWBGJzHfJj37jjPHGeL26YrQMVdP7bYijMluBLwfB09nXVAXeD6
         gzNdU3939xjsgEJNdiwMcsyVixi8lRcRDV4UPausNjOscRU9rH4is2Vihsl2n5ANXPc1
         13Gg==
X-Forwarded-Encrypted: i=1; AL+hErE28lc1EwkKCYoMLtIiDF+FJ6bBQTDTEYlFWXcoBhecND4EgsSxCX2VfvfQJZjF+0kTnsmgi33B9BbxiwY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0G5SIsCf+33xDZ4qpMLajItd9qXkyfj1zeT8GqvEqjAWDPOT6
	xyKDXIoiSaO/TwTXrsyNwtGc9ckvPqDWnecek7YKmXImnkfe+e+g3C2oGZ289C4jrpDjdmkJalB
	bfjABKp2vKg==
X-Received: from qkip3.prod.google.com ([2002:a05:620a:22e3:b0:949:ddfd:6292])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:3193:b0:94e:2bab:2f15
 with SMTP id af79cd13be357-9562c6c76a2mr5721799985a.34.1798760799094; Thu, 31
 Dec 2026 15:46:39 -0800 (PST)
Date: Thu, 31 Dec 2026 18:46:38 -0500
In-Reply-To: <179841851127.179043.14660182369014960443@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261224002314.3266624-1-xmei5@asu.edu> <179841851127.179043.14660182369014960443@kernel.org>
Message-ID: <willemb.208cc248b91ff@google.com>
Subject: Re: [PATCH net] net: gso: fall back to skb_segment for a misplaced csum_start
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, xmei5@asu.edu
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, nbd@nbd.name, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	co+827bbd373380a2af@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 3 =C2=B7 Medium: 0 =C2=B7 Low: 1
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [High] The fix is incomplete because the new test in
>   skb_gso_fraglist_ok() (include/net/gso.h:72-74) validates only=E2=80=A6
> - [High] The new false return in skb_gso_fraglist_ok()
>   (include/net/gso.h:72-74) treats every CHECKSUM_PARTIAL head whose=E2=
=80=A6
> - [High] The new test checks csum_start against the transport header on
>   the head skb only, but skb_segment_list() can make the two diverge on=
=E2=80=A6
> - [Low] net: gso: inaccurate Fixes trailer citing 89add40066f9

The findings look correct.

In general falling back from skb_segment_list to skb_segment is the
correct response for weird frag_list packets, as the latter is a more
robust superset of the first.

But in this case this fallback path does not preserve a pending inner
CHECKSUM_PARTIAL.

pw-bot: cr
