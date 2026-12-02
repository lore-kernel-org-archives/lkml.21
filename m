Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796192248;
	b=PUN1LV/jmh+MnA3uQF73KsmUlV5zUN+9xJatQozwCUcm1CWhR0i+Z05Up9D7QfNoFgJj
	 l+5pUE9XcIAt9pF/jA+wc25vx4WIjg31bmZ8kOqtXPkDBgeTCl1w4YXwOFUI6M2yfvIUP
	 Qj6bu0A22OcYKneRjAO9AHsbbmsR0cAVxAraP+A1e+U0AeOGdJsdtGo08DpMwYcWVyoFt
	 N1JLpobC9hSHMoBklFkzAB29rzt29Bqlu2hPCxnEWcsykH88NjTzOnW67IY7yn5EdWKFg
	 LcJFWQ9s4ABbnpZtbjJLFSAUiGDCM9ihCmNymwQMhfhk2aZd0KYq6S+43bHvGe5qHWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oOTjbDD+fwrmqY/jlYbp+AAwjppEHQZ6ULj2vku5nnM=;
	b=Gw6nn/glKglqPzwOpjXNyX/YVNU1DUzSpMZzs2O6Y9IwbuzdhGXd1pSWUyTck7ztXnWm
	 rwRswXW8DyyCjhEbPgnEILsEgVWVmMgD0lE+jErzg/qcnI1cptUxUiCX4qRb1eWBo0IYl
	 HAamEhtBUH4jPSGMwf8XvbWrdQhAdizMydFQyi16yYdAE5UdVdopDvQiLZhfa5lRIEAy+
	 5DbV1TNJw1hyK7F7ITEwkc5f0Nsd6mBLtz1uN8WMFgNwwnwBx2LGU9eTmJ7+MhRoGwQ0h
	 lKJQb+XrdH+Yf3GhzT/soh3IFSwVaGT9ZhENhqwoAkk7p351WvOGSEfsAJGeLBqNFlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ag4Xz8Vg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95119606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95119606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ag4Xz8Vg
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso15240108a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:17:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796192247; cv=none;
        d=google.com; s=arc-20260327;
        b=rXugLGWHWxxOR1iHJDQbGonLxQpIOF1pE/JXzTKUKR3y3JkZFjPtNJYG+ALT26x1eV
         KVMmEyrbC85th4W46qt4Tul1LnHTS1gTlbgQ4azfdRgTdRJvwNTBFpXur8kwYUNaPKRv
         DlzDY5enTcTOTE+BMLo4XiMzLqNjTWzLbi/iv6+yc/MXnBkwmxqj0HeOkYUGUY/A60mY
         e1H4crhyt3eIkK4V/FLp45X3rpogsDvve+EaOs+U4BnVJ/FHjDSWCmEOtZ00KFiU/Nvp
         4jHEWX/kixhkTHMTTz/fYzIHkWlnPRhxD2X6DSFh+otgZiNy81L5id/XxlAgg98024UJ
         fhFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oOTjbDD+fwrmqY/jlYbp+AAwjppEHQZ6ULj2vku5nnM=;
        fh=NDagzQcIDJ59WvbBbM9WdCuoQvVXhNBlaN2y1+HjfAo=;
        b=q5jVkuYHkK0cSChzKg07P5gOx/35EOrKF04C148KRhTTYKyhIGMWu3agpUfs1Ga75p
         xCXny4TybsLBqBv8bPK1/FJ7PWWSuxBXw+dfQ8l+Gm6pPTJFniDgp5oJbcmfVbn+VJfG
         q1bO6xv2gQxv0bwdBs0KqwRXSPRwPekna2xRttJgdAQfJLgcIyqhRRKVFTIONZJK2dxb
         OEtojgNOoYEaKhBCpCc86SlfU0d+B+RzYgXUnd69lvAiJ4nwnmg6480hw63vXPPS1CUA
         4vJ3qUNz1WX73GdgfCViq6+iNQAKSEy3UI99cWivvBqGedG3K5FEbZz/QE01y9Pmt9HA
         e+UQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796192247; x=1796797047; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oOTjbDD+fwrmqY/jlYbp+AAwjppEHQZ6ULj2vku5nnM=;
        b=Ag4Xz8VgWaJHv6lwpE2AlrjYxYnhKon91gmsfK5YgEsg4GeJUbinHWxQKFNQyMbeuK
         70lzqn+q9BzEyNIPFKJ4uNFDP69wCv0c0R1D+qBwl86Fl46f+Q18VHZNrEl+h9JW5YBI
         LY9YkJtop9a+LGAXkyjy2MwtIicGgG6gzww3kzU2dOGa9DZijJEzwXZoWrJENXE/+Fe2
         kdYE6VvMkfZ0pCwlG/cWS+LaEP/SmCZa17Y6SwD/ZW5YPmlEGD7jGsrVwH0t8RWdfFIg
         48eze9ccRKvfz9vO5Oe5YiNzkcJnNYFtAOmdvG4rfJ44hW5p8THJwLSzNG398HO1yZop
         E7iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796192247; x=1796797047;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oOTjbDD+fwrmqY/jlYbp+AAwjppEHQZ6ULj2vku5nnM=;
        b=YpactSRRaZ+5Cl16lkPJxms/NRmzaRC0gs1TTBOf6GLpDWLav9T181XFz4Hjn1mCJ2
         TkDY8R2CNkoTcsx1Yuv7t9cieWUid9JthNylkJTig2C83Q1sRKppC7q7fax5Vc9/6/Kp
         ygxbp8e858hZdQo7cF3FqtyFwcvw1Q3dK4C5DZAHJK9WrEXkRLkXFW4bj5ddcn5QrWrM
         qyyHKDusUdHqr8hsapIgO601mON8tyn+L0QwI0NvZFEk+3Y3Ct8cTg74qOA5QYsw2feh
         O/B2aaC0mKen/wphNDUpvdOefoXfP8mbyZREAauzHbuBGe2KFO3qF4BW+TrFGrXrIOO3
         sdyA==
X-Forwarded-Encrypted: i=1; AL+hErGXKSZDWQXOOA9Tn855rR81NmN6umDrzlxEjFxKMd5VC9hlWGo3vjvGEi5apMPvaA0Bj9cS/2rAfbuPUDU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+x2QbCUNJ7uzHTXpBWueWgNEPt+ZwW3ASzRtnxBCqBn3C/+Qwm
	6+8OhIsCtbsArZX3hHh7WCxYVw6zGoRZU6oogGQQ710UWkbG4Fsm6NwRNrvdnMvIEYfiT00qBGH
	Qju7VB7XLhtXyYSA/Saz93VKeckMa+us=
X-Gm-Gg: AZFdTZenq4h0sRHbtmtBtwTVwc38FAsYRx3YhFhhemJWTguULlvtQwQqiCFLDqg+1mR
	6hRpNz2fbvYJeC2d3Tx3s1PU93A/RJP7Pax8XXT19fplGbM+E+U1i1gqy6cMOYcKdqvVSJFBAq6
	Lz/MF6tC6Q1B/dAu+TCgHWUZOWQc1/xjvolCB2c9Q9eG0Hlxch3a4L7O87z/l32bmoKF0BXG8Dj
	c/hx5hgamuE2meapIXzBqTGMbzlYr0LGkr1UFyDA2oWF4H2o4uvMKec/aDMwJ3FlZJjFxXcT+xR
	uT9pbztRMWvMDSwjWKfKO08t3K8IDTvnuFNLkeJ3ES8+Tp5pGSdUmMT2cCf/KvGYAeImYEkOWT9
	/7DlpVd/NfR8j2qG3pG7ddJE+x4cIqdy7v9a7xNSAt3H1+2iIVRbjG5jls+q5LnxtXnchbQ==
X-Received: by 2002:a05:6402:c70c:20b0:6ba:583e:8ca6 with SMTP id
 4fb4d7f45d1cf-6ba583e902emr17392806a12.30.1796192246673; Tue, 01 Dec 2026
 22:17:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130050729.893-3-juanagusnicco@gmail.com> <179610295315.3146.15580051983330492569@kernel.org>
In-Reply-To: <179610295315.3146.15580051983330492569@kernel.org>
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Date: Wed, 2 Dec 2026 01:17:14 -0500
X-Gm-Features: Aa3M54p6kYXuJ2e_mkXYw3TW8dNAJe_qSgbQqTwWE4nxKF3LjnS7-1TBYKOaLfQ
Message-ID: <CACQ4AchvFKU4X0_VOeYSdUEKwLFa0Gvu1QNKw6OUDOFKuFOZdQ@mail.gmail.com>
Subject: Re: [PATCH net v2 2/3] udp: Ignore a connect()-set device in the bind
 conflict check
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

> - [High] The fix covers UDP but not L2TP-over-IPv6, which has the same
> bug.
Duplicate of the one raised on patch 1. Preexisting issue.

> - [Medium] The commit message presents the cross-user takeover as closed,
> but the same victim sequence still allows an equivalent takeover=E2=80=A6

Addressed in note 2 of this patch:

"- connect() also narrows the local address of a wildcard-bound
  socket, which opens the same window through the address. It is not
  fixed here: connect() moves the socket to the secondary hash slot of
  the narrowed address, so a specific-address bind on a busy port never
  scans it. Closing that needs either a full scan on every bind or no
  rehash on connect, which slows down binds or lookups on busy ports,
  so I leave it for a separate patch."


> - [Medium] The patch changed udp_sk_reuseport_match() to compare dif2 =3D
> udp_bound_dev_if(sk2), the device bind() reserved, which is 0 for a=E2=80=
=A6

This only happens on top of the case documented on note 2 and does
not add anything. Severity is none.

> - [Medium] udp_bound_dev_if() reads another socket's SOCK_CONNECT_DEV
> flag, then its sk_bound_dev_if, then the flag again, without that=E2=80=
=A6

Addressed in note 1 of this patch, though the window is wider than
"within two loads" says.

The case in the commit message cannot race: connect() of a
wildcard-bound socket rehashes it under hslot->lock, which the bind
scan holds, so the device cannot be set and cleared during the scan.
What is left is a connect() that fails and rolls back, and a socket
bound to a specific address.
