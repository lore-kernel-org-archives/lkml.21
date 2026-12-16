Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454580;
	b=BfFeEStLT9nMH7oGxpojUnrKP8PlrunJs8pmfmiImuiV52SLYWpfV3axTNCi+Cgk9uJf
	 78wzd7LsDT4IG/OU6XP3JNEBNKGNKZFzyslksKvajkD9IB3617FmVnDGBC2UKg5B5DiPm
	 wWwmzhOlaHsSMpYZOIdTm1wCn9hWbFIhchU2L9+xwX9C0uVZvClg1XL2vEybb5euF/+Wk
	 VzxOOBQuqmGVx6y+DQFqUJMdhgHJ6b/iLmdIqB5CI9FtqGiCJaCFDcKmm0V1byxmMZ4IR
	 LiAKDLDrKAhDvICb7Dixh7hLKMBTqLnnKgf2ZcFZN5eO4BnPjzKJBh/NiokNIcEOGgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454580;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=z4zkWHA7XpT68jGgS1VzwEIGaIyfp7gZnZxe3pJJ05g=;
	b=y2WH2NFL3NjrtlWO904gh5tSF2faeWO8lbT+yJEiDuUaa59vc/Hqav5tUHRtU5lN6uNA
	 TpmHmI1PXQGTYW5yHSAuAaMSdxwRsjlitO955Ks34mlvZjvV5AjWHy1dSabYFwezt1fvi
	 iIG74hukwehJGB6au3HtUDjm6M6H0l19MERZyqVSk/wvFRfGyQoQiNF72q2mQsELTqxLf
	 BaCAn9rDOI1BEtDTqUUYOS90FfkRERs4zSQjI3fQSOaJDYXdHyqeoaBlY5jpl3VTyjSIK
	 ZF9rq/1UW/611G6I/0TAEx7njFk2szG8OByBhsU2PvZeGBdgkH9guPvV6zZm+ofbwiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NmlDdKOP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24089606A683
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NmlDdKOP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5A111F0156D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:56:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454579;
	bh=z4zkWHA7XpT68jGgS1VzwEIGaIyfp7gZnZxe3pJJ05g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NmlDdKOP6l9UtzO/txXi26oxBPeFGWudC16el8ly2wKJSN6J635sdxcs1y6Ym1/eH
	 klsOsYlE9qxT4kD/U5Ip8VcZJfr8k/y5NDalQ5hR4KsJmvB5kCh++ppKlofZs4Q9gB
	 IF0QjUToDRL2dbIsmkBRvh6abmLf7PYwZ5dX4q4EhsIgiM05IRTrfefGNLw4RGRb0V
	 YbaepHBnPGEtAr4tq+g3M1LDTp/tb2DzRnWXJnhiw3JxLMoPqPxR4HurhQkzYv3Ldu
	 YcuYTPl9AAAserko30mjJkEjAr/Y/EuADZHg28lLhLt6jjjXG/tqun7VmcUKMw8YYZ
	 a5ONBk054bkaA==
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-46556b9e02cso10112fac.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:56:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF3GbgeKeZg8rjTIfVxcvbA9T0OdlYLmHbpULuv/Y/71O3oq+lqsqv4br408ZUmv8OYMhnVl3MmDcKQnzE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcZ0xpNBoPETxV9yjzNTHf1pcAYsf0YIMSm63BB/x4NteBVVzR
	TDmj8xqGKO587hXHA5yGHyU32q/rD4iOm4jAKC4oKgeLNv5A8NYYGzTXq0pAQA6sucrcSpmyp/V
	kpLJvJixzuh1Qr2SJ+2ltNf10TTQ1w2g=
X-Received: by 2002:a05:6870:658c:b0:470:e96b:43e6 with SMTP id
 586e51a60fabf-50b62e7f554mr798671fac.18.1797454579075; Wed, 16 Dec 2026
 12:56:19 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214062028.1840087-1-xuanqiang.luo@linux.dev> <fb457f62-c8c9-40a5-83bf-ad315d67eafe@linux.dev>
In-Reply-To: <fb457f62-c8c9-40a5-83bf-ad315d67eafe@linux.dev>
From: Eric Dumazet <edumazet@kernel.org>
Date: Wed, 16 Dec 2026 21:56:08 +0100
X-Gmail-Original-Message-ID: <CAL4WiioERhiYCamyDHV9Cfo9j92bcYw_LXM114ffC6yCcUCT0g@mail.gmail.com>
X-Gm-Features: Aa3M54qrJxOAyEfM4atuPxuwpSfvi9tAkfCfsqPAK-wNYCiwavyD5_qgFvmEtTw
Message-ID: <CAL4WiioERhiYCamyDHV9Cfo9j92bcYw_LXM114ffC6yCcUCT0g@mail.gmail.com>
Subject: Re: [PATCH net v2 1/2] tcp: do not queue post-FIN segments in tcp_rcv_state_process()
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: Xuanqiang Luo <xuanqiang.luo@linux.dev>, netdev@vger.kernel.org, 
	Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>, Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mar. 15 d=C3=A9c. 2026 =C3=A0 04:01, Jiayuan Chen <jiayuan.chen@linux.de=
v> a =C3=A9crit :
>
>
>
> On 12/14/26 2:20 PM, Xuanqiang Luo wrote:
> > From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
> >
> > In TCP_CLOSE_WAIT, TCP_CLOSING, and TCP_LAST_ACK, a FIN has already bee=
n
> > received in order, so RCV_SHUTDOWN is set and tp->rcv_nxt has advanced
> > past it.
> >
> > tcp_rcv_state_process() currently only ignores segments with
> > !before(seq, tp->rcv_nxt) in these states and falls through to the
> > TCP_FIN_WAIT1/TCP_FIN_WAIT2 check:
> >
> >   after(end_seq - th->fin, tp->rcv_nxt)
> >
> > An overlapping segment with seq < tp->rcv_nxt whose payload ends at
> > tp->rcv_nxt and carries FIN (e.g. seq =3D=3D tp->rcv_nxt - 1, 1 byte of
> > payload and FIN, so end_seq =3D=3D tp->rcv_nxt + 1) bypasses both check=
s.
> > tcp_data_queue() then treats it as a partial overlap, queues it after
> > the FIN on sk->sk_receive_queue, and advances tp->rcv_nxt.
> >
> > Repeated segments keep queueing post-FIN skbs, leaving SIOCINQ/tcp_inq(=
)
> > non-zero after EOF and causing __tcp_close() to see unread data and sen=
d
> > an RST (LINUX_MIB_TCPABORTONCLOSE).
> >
> > Per RFC 9293 section 3.10.7.4, also ignore segments with
> > after(end_seq, tp->rcv_nxt) in these states. Pure retransmissions
> > (seq < tp->rcv_nxt and end_seq <=3D tp->rcv_nxt, such as retransmitted
> > FINs) continue to fall through to TCP_FIN_WAIT1/TCP_FIN_WAIT2, where
> > after(end_seq - th->fin, tp->rcv_nxt) is always false (given the
> > tcp_sequence() bounds), and reach tcp_data_queue() to trigger D-SACK an=
d
> > an immediate ACK.
> >
> > Note that overlapping segments carrying new payload past tp->rcv_nxt in
> > these three states previously fell through to the TCP_FIN_WAIT1/2 reset
> > path (LINUX_MIB_TCPABORTONDATA + RST), and are now ignored just like
> > seq >=3D tp->rcv_nxt segments.
> >
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Closes: https://lore.kernel.org/all/sashiko-outbox-233462@kernel.org/
> > Closes: https://sashiko.dev/#/bug/linux-ddef83cf-eb5a-48d6-b4ef-687a557=
a5260
> > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
>
> Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>

Reviewed-by: Eric Dumazet <edumazet@kernel.org>
