Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523135;
	b=dp74wlV49Naw37ObhA2J6PKe5nMjR2qAl9NBXIYDVSxpOkRzs8ZcklSWYbl0RXUb6+AF
	 IkP8389oy4JUaM/ruUPqFjbuVy0/LXugfKkfWt1TJ9bQs7vo/Wu0DWCnIEfe0WDg0xxR3
	 Pj0llpYJc8P5h7wtOtjMvZF5SeLQpWplDkyfYrNd5CS9m3PvV2La6NWGYZzLXFm2UUPuM
	 GJIOdG/CeeDZ8OQhs36nTC29cRCW8NULrIYVVBsMsYXmDpc68duszplfvXOz8nid49g9V
	 IuPUfiLTZhV9Q/zDebr74MvAtprIgemT9NjjMKUCJVTMzB/rabzZcSXBukhri5sYyMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523135;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xls6PNgFg0F982AK9SkLkQfKdAST1varBMDiwKAbqjs=;
	b=4XdmHv9N8VuL8HQs1IFCNM9NCfJv4XPPSXpiRyRwlxrFOJWUVrxaMnrl4FBdgw1R8dUR
	 hzZRuTVYta8psz0H/JbHjqc1yueDUFpj0M74TmweVz/MEq8ZqIcQqBLMIUf/dD3D3LQ+o
	 2BVOrCZUiQ5gR6s32j7NST1onpEsbuzPyBFrWDeJl4SexzicobGWbm3Iy2m06gTjG8Fyc
	 Ldv9Muvczb56PQimeDGaxu0vWN/mSx39darOFbt7ITbkq0+DNKQZPbDxei13fBy5y9aJz
	 8aZtd0WNcSODHoQQWrjtTWwkJQtIMSlz0Bv+kwA4ki1sywP/gqdZyogMGg6Fx5q3PbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwTxElNI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E60B4606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwTxElNI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 910801F008B4
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:58:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523134;
	bh=xls6PNgFg0F982AK9SkLkQfKdAST1varBMDiwKAbqjs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=TwTxElNIQ5O473L+oKTdugConhphZFekkPYKxgmWqgW+Lvlm9aecn+KvjXfyOKeVT
	 JHSIwox9dNebzN4aLLjD6WplOC6BHiWATt5QOHliaaw5R8s063Qj2tkMbpBjmFTU+q
	 dmInEo9yxRREoHdpeJ4Z22gc8OwyiB4qxmrWgRWYdw6ujFKYbI4KgR6IJ0sNigxOGN
	 rNnu7y/WMJejQqAUNcQ099tknG5p0Fn5KexapPXgC+2uwcVEoVEytCVI6rWc07lmLS
	 xDdLkDzE5ZjssBDeq53ZfC661Z9gXeL0xLVdi9hLXWxfs33in4M797ZqBSfm98gJFP
	 J9hVCxQiYu10Q==
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71b47eede22so774935eaf.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:58:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEaVEXPzRQ0cUeerhAeBu/CT9RcyTZaSWQOWF/KFj9JrfQLgvwkxFw+4yJztT1E0r94u5hhl4o/sLyRn1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdGf+sHixB+RX3RNPtQtz7C9H/ekqjZdp9e5EhOV9ksUAiD4bx
	hjzr+97ZsT0SKspO9XbY/gDGX67I1ppWrgRiqkklJxsuEmc4AS1pu7ok2aZcKqz/Vv7rhEBt0K7
	rzNoObntdMMNUV7ensAbpIk69bvFPw6o=
X-Received: by 2002:a05:6820:1791:b0:71e:4b05:30e7 with SMTP id
 006d021491bc7-725de7c003fmr1632709eaf.55.1797523133811; Thu, 17 Dec 2026
 07:58:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-tsecr-reqsk-ack-v1-1-de83533e284d@hueske.digital>
 <179748992191.3147.8934229598109959133@kernel.org> <F299524A-5DFA-4B0D-9018-39B3C1771BFB@hueske.digital>
In-Reply-To: <F299524A-5DFA-4B0D-9018-39B3C1771BFB@hueske.digital>
From: Eric Dumazet <edumazet@kernel.org>
Date: Thu, 17 Dec 2026 16:58:41 +0100
X-Gmail-Original-Message-ID: <CAL4Wiipo6hbJxpe4hpDs1Pr3_EcunWFWWOjGkKrr7Bj01RYEQQ@mail.gmail.com>
X-Gm-Features: Aa3M54rZ5dhCQOeX7RiBkio-WBtwjBsYVKquocpUAHEeGGZtouTspcZQCgM_k6k
Message-ID: <CAL4Wiipo6hbJxpe4hpDs1Pr3_EcunWFWWOjGkKrr7Bj01RYEQQ@mail.gmail.com>
Subject: Re: [PATCH net 1/2] tcp: record the TSval of ACKs sent by a request socket
To: "hueske.digital" <mail@hueske.digital>
Cc: "netdev-bot+sashiko@kernel.org" <netdev-bot+sashiko@kernel.org>, 
	"ncardwell@google.com" <ncardwell@google.com>, "kuniyu@google.com" <kuniyu@google.com>, 
	"davem@davemloft.net" <davem@davemloft.net>, "kuba@kernel.org" <kuba@kernel.org>, 
	"pabeni@redhat.com" <pabeni@redhat.com>, "willemb@google.com" <willemb@google.com>, 
	"horms@kernel.org" <horms@kernel.org>, "shuah@kernel.org" <shuah@kernel.org>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le jeu. 17 d=C3=A9c. 2026 =C3=A0 13:43, hueske.digital <mail@hueske.digital=
> a =C3=A9crit :
>
> Both races exist, but I don't think they need a respin.

Yes, the race is very minor and we will live with it.

>
> An older TSval overwriting a newer one is described in the changelog. The
> key lookup makes that window wider for TCP-AO and MD5 only.
>
> For last < first, another CPU has to handle a segment without ACK for the
> same 4-tuple between the hash insert and the first SYNACK, read its TSval
> in an earlier tick than the SYNACK and store it after the SYNACK did. The
> TSecr check is then ineffective for that one request until the next SYNAC=
K
> or reqsk ACK, as it was before 3ba075278c11. The sequence and ACK checks
> still apply.
>
> On the Low one: right, with ts_recent =3D=3D 0 the ACK has no timestamp
> option. The range still only extends to the current time.
>
> Eric, if you prefer it, I have a v2 that reads the TSval right before the
> store, only moves snt_tsval_last forward, and skips it before the first
> SYNACK and for ts_recent =3D=3D 0. It passes the same selftest.
>
> > Am 17.12.2026 um 07:45 schrieb netdev-bot+sashiko@kernel.org:
> >
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issue(s) to consider.
> >
> > Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
> >
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >
> > - [Medium] The patch reads the TSval at function entry (`u32 tsval =3D
> >  tcp_rsk_tsval(tcp_rsk(req));`, tcp_ipv4.c:1090 / tcp_ipv6.c:1224).
> > - [Low] tcp_v4_reqsk_send_ack() (net/ipv4/tcp_ipv4.c:1155-1156) and
> >  tcp_v6_reqsk_send_ack() (net/ipv6/tcp_ipv6.c:1284-1285) update=E2=80=
=A6
> >
> > --
> >
> > tcp: record the TSval of ACKs sent by a request socket
> >
> > This patch stores the TSval of ACKs sent by a request socket in
> > snt_tsval_last. These are the out-of-window, PAWS-rejected and challeng=
e
> > ACKs, and the change lets tcp_check_req() accept a peer that echoes tha=
t
> > TSval. It fixes stalls with TCP_DEFER_ACCEPT, where such echoes were
> > dropped as TcpExtTSEcrRejected, and it changes both the IPv4 and IPv6
> > reqsk send_ack paths.
> >
> >> diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
> >> index c817120aa1480..5367d9dc34cf7 100644
> >> --- a/net/ipv4/tcp_ipv4.c
> >> +++ b/net/ipv4/tcp_ipv4.c
> >> @@ -1087,6 +1087,7 @@ static void tcp_v4_timewait_ack(struct sock *sk,=
 struct sk_buff *skb,
> >> static void tcp_v4_reqsk_send_ack(const struct sock *sk, struct sk_buf=
f *skb,
> >>                                struct request_sock *req)
> >> {
> >> +    u32 tsval =3D tcp_rsk_tsval(tcp_rsk(req));
> >
> > [Severity: Medium]
> > Can the later store move snt_tsval_last backwards, or even below
> > snt_tsval_first?
> >
> > The TSval is now read when the function starts. The TCP-AO/MD5 key setu=
p
> > runs after that: tcp_ao_do_lookup(), kmalloc(GFP_ATOMIC) and
> > tcp_v4_ao_calc_key_rsk(). Only then is the value written to
> > snt_tsval_last.
> >
> > Request sockets are handled without a lock. tcp_synack_options() writes
> > the same fields from other CPUs, and nothing orders those writes agains=
t
> > this store:
> >
> > net/ipv4/tcp_output.c:tcp_synack_options() {
> >    ...
> >               if (!tcp_rsk(req)->snt_tsval_first) {
> >                       if (!opts->tsval)
> >                               opts->tsval =3D ~0U;
> >                       tcp_rsk(req)->snt_tsval_first =3D opts->tsval;
> >               }
> >               WRITE_ONCE(tcp_rsk(req)->snt_tsval_last, opts->tsval);
> >    ...
> > }
> >
> > A SYNACK retransmit can land between the read and the store. The older
> > TSval then overwrites the newer one, and the peer's echo of that SYNACK=
 is
> > dropped as TcpExtTSEcrRejected. The commit message mentions this race.
> > Reading the TSval before the AO crypto makes the window wider than befo=
re
> > this patch, though.
> >
> > There also seems to be a case where last ends up below first.
> > tcp_conn_request() hashes the req before it sends the first SYNACK:
> >
> > net/ipv4/tcp_input.c:tcp_conn_request() {
> >    ...
> >               if (!want_cookie &&
> >                   unlikely(!inet_csk_reqsk_queue_hash_add(sk, req))) {
> >                       ...
> >               }
> >               af_ops->send_synack(sk, dst, &fl, req, &foc,
> >    ...
> > }
> >
> > Another CPU can process a segment for the same 4-tuple in that gap. If =
it
> > has no ACK flag, a non-zero TSecr, and is out of window or TSecr-reject=
ed,
> > it reaches the reqsk send_ack. It is not rate limited, because
> > last_oow_ack_time is still 0:
> >
> > CPU1                                  CPU2
> > tcp_conn_request()
> >  inet_csk_reqsk_queue_hash_add()
> >                                      tcp_check_req()
> >                                        tcp_v4_reqsk_send_ack()
> >                                          tsval =3D T1
> >  send_synack()
> >    tcp_synack_options()
> >      snt_tsval_first =3D T2
> >      snt_tsval_last =3D T2
> >                                          snt_tsval_last =3D T1
> >
> > With last < first, the check in tcp_check_req():
> >
> >       tsecr_reject =3D !between(tmp_opt.rcv_tsecr,
> >                       tcp_rsk(req)->snt_tsval_first,
> >                       READ_ONCE(tcp_rsk(req)->snt_tsval_last));
> >
> > evaluates between(x, T2, T1). That wraps in u32 and accepts almost any
> > TSecr.
> >
> > Would this turn off the check from 3ba075278c11 for this request until
> > the next SYNACK or reqsk ACK?
> >
> > Could the TSval be read just before the store instead? The store could
> > also only move snt_tsval_last forward (for example with after()), and b=
e
> > skipped while snt_tsval_first is still 0.
> >
> > tcp_v6_reqsk_send_ack() has the same pattern.
> >
> >>      struct tcp_key key =3D {};
> >>
> >>      /* sk->sk_state =3D=3D TCP_LISTEN -> for regular TCP_SYN_RECV
> >> @@ -1148,11 +1149,17 @@ static void tcp_v4_reqsk_send_ack(const struct=
 sock *sk, struct sk_buff *skb,
> >>                      key.type =3D TCP_KEY_MD5;
> >>      }
> >>
> >> +    /* tcp_check_req() accepts a TSecr between the first and the last=
 TSval
> >> +     * the request socket sent: record the one of this ACK.
> >> +     */
> >> +    if (inet_rsk(req)->tstamp_ok)
> >> +            WRITE_ONCE(tcp_rsk(req)->snt_tsval_last, tsval);
> >
> > [Severity: Low]
> > Can this record a TSval that is never sent?
> >
> > The ACK is sent with tsecr =3D req->ts_recent. tcp_v4_send_ack() only a=
dds
> > the timestamp option when tsecr is non-zero:
> >
> > net/ipv4/tcp_ipv4.c:tcp_v4_send_ack() {
> >    ...
> >       if (tsecr) {
> >               rep.opt[0] =3D htonl((TCPOPT_NOP << 24) | (TCPOPT_NOP << =
16) |
> >    ...
> > }
> >
> > tcp_openreq_init() sets ts_recent from the TSval of the SYN, and
> > tcp_check_req() can update it later. A peer whose TSval is 0 leaves
> > tstamp_ok set with ts_recent =3D=3D 0. The ACK then carries no timestam=
p
> > option, but snt_tsval_last still moves to the current TSval.
> >
> > That does not match the new comment ("record the one of this ACK"). It
> > also differs from tcp_synack_options(), which only updates
> > snt_tsval_last in the branch that actually sends OPTION_TS.
> >
> > Should the condition match the one the sender uses, for example:
> >
> >       if (inet_rsk(req)->tstamp_ok && req->ts_recent)
> >
> > The same applies to tcp_v6_reqsk_send_ack(), because
> > tcp_v6_send_response() also only adds the option when tsecr is non-zero=
.
> >
> >> +
> >>      /* Cleaning ECN bits of TW ACKs of oow data or is paws_reject */
> >>      tcp_v4_send_ack(sk, skb, seq,
> >>                      tcp_rsk(req)->rcv_nxt,
> >>                      tcp_synack_window(req) >> inet_rsk(req)->rcv_wsca=
le,
> >> -                    tcp_rsk_tsval(tcp_rsk(req)),
> >> +                    tsval,
> >>                      req->ts_recent,
> >
> > [ ... ]
> >
> > --
> > Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/pat=
chset/20261214-tsecr-reqsk-ack-v1-0-de83533e284d%40hueske.digital
>
