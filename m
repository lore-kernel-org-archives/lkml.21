Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797129928;
	b=WPBGJPMd5iQAXDGzfE+SE0Yi8arTAIahc3L62Kc5OpZgRZuAHZh6iGgHJ7LAryvQvVE9
	 WDaS1JI9cMiCUClB/n7LWjtouAC/cIXJlsz+ZGHg9E7VZ2IQCX0DjfcJ5Ti0AbwQyetE1
	 wV6jcViTilAkywOL9fLEAEliTch1NwVm7kdrPf+1I8fCX133UwW2xX7VfP9FQbmP+hbRB
	 H+nT+ThlhvhLFqeWZhLiTfMy6ZdACDXbYsZ69W2eWxlkPTcCu0GZYYk7aXeMZIGVJtckO
	 mIn2rJNlSMKWDo1Pgm5nI0Mangmg6mDhRqTRdZYv3vtXYD1xnNlaMmsfz4AddQ6Wc3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2YcyeJIgjg/BmAI2B0Rjb7Of3gY1SxQoQykxQ1iUHSA=;
	b=lQGYYbIK8hkjfIsU2e77BwXHLUgqqnSnlBipMPKIGxiTuOe9mFGyVivk50xa9ROEOegY
	 K8ckURMuRPbz0GhqJrtnDKhI6fu7rXCG9v3phdbVXAu6KAv5XS7sat35cg3gkNmzh0B1J
	 Rk6b3n/eUHLXWYLSSXRjhC0Mfsu7dZHj5kyRPzC/R7zmjJCdqL4uZ8WgHuLOtRm9DR18y
	 y3pEBrxqAo/JPEzLFiPQS/UepmI+qO7zu2IPH5VVX67+/iAuk/mRuCEKjV/1CxMYYyrQw
	 QIzwGe+sTDDFJowqIk6il9BTqei3hCb1o1Q6JbWNj/QO4zuasIh2jYBfhHTTv5ci/+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uo8mNYCw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF43606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:45:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FF43606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uo8mNYCw
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-93f3c616c84so172083985a.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 18:45:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797129926; cv=none;
        d=google.com; s=arc-20260327;
        b=nKEqKMiAcLCPjPD0Yk2XUcWJfbYfvQUFPVoM6lp4c2j/XSq1fptb5R7TAg1TYm/Of1
         xhkG8AARzFQAi78b59X+3albhA1Lz27Mfgbi3dNx7sfVL9yElmsLrYNgHaV98dl8kp7V
         4GzO6paKlbweaw/EM6UY9h3NE7cQyi2zCKYWOEeP8kOyRegOK3tKhBvx2z/4LmqsrU8h
         o/d7hqhBQOyfjOYNLSWssqjBx7DBH0HZQi7nzp35lSusrCV1TxRGXen0yYLrvv3Sv64E
         6jYQ7t7f+DjPkWIOh7tMqKmi78KJEhFFVrfSPkhE/1hmeKt+wQORZIFeXq7wPp7aGi8+
         hpWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2YcyeJIgjg/BmAI2B0Rjb7Of3gY1SxQoQykxQ1iUHSA=;
        fh=J+HeXgPwXQ5o48aezNhHX6+GJMdHbsAw2J/593SqjVQ=;
        b=rMEJl21T+AgZyPXO0FPz7l58C6YLqyL0X/TQz6DzGW54A1r8ouzgs6LNYf+meVYjsX
         cG8gJ7bOFJ19YiUOup6IfhEFRrBljTCOAt1/eBytaBhRW4kUaXTnve4HXE3zDrPk6LLv
         WIF6U4mrkPD6AyqWgtuy517/ZCn2fORFzgQHidhBDXuF1HNlN6TILU3ia9lZRK6GZ4dy
         PN1OuHf8OHw8LLfQCzhwftzc6nUG7fIbbWHZ5a6h9rEw9N0qJscnY4xJcfqCZeFi8LpV
         mBeBCSvSa81vkCNwm7/kppSGL+JPD7RtBQF8eU3aVn283eVILZERTn0qoHkkjR1BxBkT
         LqjA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797129926; x=1797734726; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2YcyeJIgjg/BmAI2B0Rjb7Of3gY1SxQoQykxQ1iUHSA=;
        b=Uo8mNYCwyJN9IiXM5kEJ5ImMuyn6xDZQAPml1uV2YJf3QYDUq/cwPBwtSjFXKL7X04
         X4veUNmBfobtz6dMr0/d0Qsevykyg45utHi3fpG7kWk2d4HMf0mEmxNmrNhzdYPoZY4c
         HgcoK51vRMYbaO3RvCI+cR+O32WvU/cUbaeyf9FVBYQRtdlSuI/ZnjpNiSzA7IW2xTua
         B7HMl1hX1uD+u+w590SDJyYjx+4wavn49gfV021Zn1+WV8NByqPdDSwhH7mPVcU0VYBz
         lZzYwVM9zQTPzeBTWdsDnfMFLkQArfjmoIY5u6egZrhAw+8TQ3BCUlcV/zRHMXLfDUAd
         Rzlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797129926; x=1797734726;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2YcyeJIgjg/BmAI2B0Rjb7Of3gY1SxQoQykxQ1iUHSA=;
        b=mDQxnTbL46wvnSajx2eVJ7088vwR/rJZGCoOMHYEg3A5px3M6kqK7f8/Vl1HvMnUZh
         wxS+OuV0++rZc9D9RwSVAGqpVmwGhRm81jl7XyTeuQ+F9w/u7yLqDdFS/7+Ge8DoRYxz
         sAbErCDRc5JHtX9aXhgvEmcn8GrMxlcgPXZSPab1Adj5KFXvBw4NVANuq/+OvAZWpp0z
         jNLeBeXkxFKQ+rca5Ece3KRRh5DMDNrfBrZCOdO1B5vsqyjg1fa7mOUJlg5Co1LC+Hp1
         9Wbpg2P5IhPs1YhK4GEHyH3MjfSy2a9U4zyV8sCCTXtOvdGpna8qGVsA+Bq/q0uE8dyJ
         NNYA==
X-Forwarded-Encrypted: i=1; AL+hErGPnGUOA2nuz1PdNSWrn7JeaicUSZTijCmllZq2T+KmLXyWGZDbJkgpnnpd/uexD+tihEFldKhKZVfSsDQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9opMRhIM3TXvskQ2m53pBGBLXHn+KOpgHdUPx55LhybzXuXBXH
	c0fkqGvLXv3ESr0YYz4vC3lSIleebBED6sPaTvWtMLoJwTSpALY79KwtNRidLOQ/shpZsNLQocU
	/dD+qZ2M19fYcIS9abynSl3jcp2h+9Uc=
X-Gm-Gg: AZFdTZca27kxM6k+EUcqwNWfrwNOrcTr/JhN3zTov1vNo+5bEsIOCUMNU7mOVoegRHc
	+C6Wzzfl1dfh0owGm+jV/WF4+Dg6Bm6OIbcIsR1b5fbgE88t9W0CQ58rIS8UGYM1UrE+gM3vdK8
	mZlcr51TwCDfzCRR+DzBLLNiQ4OqygQdEjUlbaeoSOD8GubjuNj+Iy23m6P86R+KY2wTpI1FUzb
	sxV3ofipfef4tFRHSGfNE5/78yZdZenx0EqKxToCijZ1hwOCGJOxnybbwYKP4ZVAphyE4SJGZps
	dW6/iHtAQxEOkN7BzYqO2LdZRcGVT3A51RSv1mTI3Vp/oGdWEqOnRfa0IpLKvY4bZp8YuOQNfDU
	/4PmdOBCUiDHh2fashIYvh63kSeiIcm96QxxECAIxn9G/LrUYLg9aSNTMSpu0za81B4BE
X-Received: by 2002:a05:620a:2991:b0:94b:fe90:8697 with SMTP id
 af79cd13be357-94bfe90a092mr125974385a.78.1797129926566; Sat, 12 Dec 2026
 18:45:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213014811.637568-1-dilddream31@gmail.com> <20261213014811.637568-3-dilddream31@gmail.com>
In-Reply-To: <20261213014811.637568-3-dilddream31@gmail.com>
From: Beomseok Kim <dilddream31@gmail.com>
Date: Sun, 13 Dec 2026 11:44:50 +0900
X-Gm-Features: Aa3M54qQu5L82OW0BCVLjRdMmyT2lSZ3ZOAtyp7UBrBiZtcGMomKCLdxNF7WpTo
Message-ID: <CAGC3ukT8POOEXwMASE4+Ld6fjksK2cTUSw6GUU28vC2NouZVdg@mail.gmail.com>
Subject: Re: [PATCH v1 2/2] selftests/landlock: Add UDP autobind race
 regression test
To: mic@digikod.net, edumazet@kernel.org
Cc: Matthieu Buffet <matthieu@buffet.re>, =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-security-module@vger.kernel.org, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

A self-review of the selftest (2/2) found two things I'll fix in v2:

dst was built from ipv4_addr unconditionally, so the IPv6 variants
passed a malformed address to sendto(). The race was still exercised
(inet_autobind() runs in inet_send_prepare(), before the send path
validates the destination), but the address handling is wrong.
I'm dropping the explicit CPU pinning of the sender/disconnector
threads. Leaving placement to the scheduler is more portable
 and tested more reliably here: every UDP variant caught the race on
all 12 unfixed-kernel runs (vs 4-9 of 12 with pinning),
at about a third of the runtime, with no false positives on the fixed kerne=
l.

The fix in 1/2 is unchanged, so review of 1/2 is still welcome; v2, with
both changes and a changelog, to follow.

Thanks,
Beomseok

2026=EB=85=84 12=EC=9B=94 13=EC=9D=BC (=EC=9D=BC) =EC=98=A4=EC=A0=84 10:49,=
 Beomseok Kim <dilddream31@gmail.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> Add a regression test for the UDP autobind check/use race: a task denied
> LANDLOCK_ACCESS_NET_BIND_UDP on port 0 must not obtain an ephemeral local
> port by racing a send against connect(AF_UNSPEC) on a shared socket.
>
> The old autobind check read inet_num in the socket_sendmsg and
> socket_connect hooks and skipped the bind(0) check when it was already
> set.  A concurrent connect(AF_UNSPEC) clears an unpinned port between
> that check and inet_autobind(), so the send then autobinds a fresh port
> with no further check.  A local port that is neither 0 nor the initial
> one can only come from such an unchecked autobind, which the test flags
> as a bypass.
>
> The race is one-shot per socket: once the port is cleared under the
> sandbox it cannot be autobound again (autobind is denied and an explicit
> bind pins the port).  Each round therefore autobinds a small batch of
> sockets before enforcing, then races each one once, pinning the sender
> and the disconnector to different CPUs and sweeping a short delay before
> the disconnect, across rounds, so it lands in the check/autobind window.
> Detection is probabilistic; the test skips when only one CPU is online.
>
> The batch is deliberately small so a round fits a default RLIMIT_NOFILE
> and the whole test stays short.  Detection improves with more pre-bound
> sockets per round (a larger UDP_AUTOBIND_RACE_SOCKETS, which then needs a
> higher RLIMIT_NOFILE) and with more rounds, at the cost of runtime; the
> values here favour a portable, time-bounded test over the last few
> percent of per-run reliability.
>
> Without the socket_autobind hook the race acquires a forbidden port and
> the test fails; with the hook the autobind is always denied and the test
> passes.
>
> Signed-off-by: Beomseok Kim <dilddream31@gmail.com>
> ---
> Cc: Matthieu Buffet <matthieu@buffet.re>
> Cc: G=C3=BCnther Noack <gnoack@google.com>
> Cc: Paul Moore <paul@paul-moore.com>
> Cc: James Morris <jmorris@namei.org>
> Cc: Serge E. Hallyn <serge@hallyn.com>
> Cc: David S. Miller <davem@davemloft.net>
> Cc: Jakub Kicinski <kuba@kernel.org>
> Cc: Paolo Abeni <pabeni@redhat.com>
> Cc: Simon Horman <horms@kernel.org>
> Cc: Shuah Khan <shuah@kernel.org>
> Cc: linux-security-module@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> Cc: netdev@vger.kernel.org
> Cc: linux-kselftest@vger.kernel.org
>  tools/testing/selftests/landlock/net_test.c | 195 ++++++++++++++++++++
>  1 file changed, 195 insertions(+)
>
> diff --git a/tools/testing/selftests/landlock/net_test.c b/tools/testing/=
selftests/landlock/net_test.c
> index 50b6373..515c150 100644
> --- a/tools/testing/selftests/landlock/net_test.c
> +++ b/tools/testing/selftests/landlock/net_test.c
> @@ -12,6 +12,7 @@
>  #include <fcntl.h>
>  #include <linux/in.h>
>  #include <linux/landlock.h>
> +#include <pthread.h>
>  #include <sched.h>
>  #include <stdint.h>
>  #include <string.h>
> @@ -3894,4 +3895,198 @@ TEST_F(trace_net_check_rule, check_rule_net_field=
s)
>         free(buf);
>  }
>
> +/*
> + * Small batch so the test fits a default RLIMIT_NOFILE; many rounds and=
 a
> + * delay swept across them make up for it.
> + */
> +#define UDP_AUTOBIND_RACE_ROUNDS 500
> +#define UDP_AUTOBIND_RACE_SOCKETS 400
> +#define UDP_AUTOBIND_RACE_DELAY 3000
> +
> +struct udp_autobind_race_ctx {
> +       int *fds;
> +       uint16_t *inits;
> +       int n;
> +       int round;
> +       const struct sockaddr *dst;
> +       socklen_t dstlen;
> +       const struct protocol_variant *prot;
> +       pthread_barrier_t go;
> +       volatile int idx;
> +       /* An autobound port the policy should have forbidden: a bypass. =
*/
> +       volatile uint16_t bypass_port;
> +};
> +
> +static void udp_autobind_race_pin(int cpu)
> +{
> +       cpu_set_t set;
> +
> +       CPU_ZERO(&set);
> +       CPU_SET(cpu, &set);
> +       sched_setaffinity(0, sizeof(set), &set);
> +}
> +
> +static void *udp_autobind_race_sender(void *arg)
> +{
> +       struct udp_autobind_race_ctx *const ctx =3D arg;
> +       const char buf =3D 'x';
> +       int i;
> +
> +       udp_autobind_race_pin(0);
> +       for (i =3D 0; i < ctx->n; i++) {
> +               uint16_t port;
> +
> +               ctx->idx =3D i;
> +               pthread_barrier_wait(&ctx->go);
> +               sendto(ctx->fds[i], &buf, sizeof(buf), MSG_NOSIGNAL, ctx-=
>dst,
> +                      ctx->dstlen);
> +               /* Read the port before the disconnector can clear it. */
> +               port =3D get_binded_port(ctx->fds[i], ctx->prot);
> +               if (port !=3D 0 && port !=3D ctx->inits[i])
> +                       ctx->bypass_port =3D port;
> +               pthread_barrier_wait(&ctx->go);
> +       }
> +       return NULL;
> +}
> +
> +/* connect(AF_UNSPEC) is always allowed and clears the unpinned local po=
rt. */
> +static void *udp_autobind_race_disconnector(void *arg)
> +{
> +       struct udp_autobind_race_ctx *const ctx =3D arg;
> +       struct sockaddr unspec =3D {
> +               .sa_family =3D AF_UNSPEC,
> +       };
> +       int i;
> +
> +       udp_autobind_race_pin(1);
> +       for (i =3D 0; i < ctx->n; i++) {
> +               volatile unsigned long spin;
> +               /*
> +                * Sweep the delay across rounds and sockets so the disco=
nnect
> +                * lands at many points inside the sender's syscall; some=
 fall
> +                * in the gap between the autobind check and inet_autobin=
d().
> +                */
> +               unsigned long delay =3D
> +                       ((unsigned long)ctx->round * UDP_AUTOBIND_RACE_SO=
CKETS +
> +                        i) % UDP_AUTOBIND_RACE_DELAY;
> +
> +               pthread_barrier_wait(&ctx->go);
> +               for (spin =3D 0; spin < delay; spin++)
> +                       continue;
> +               connect(ctx->fds[ctx->idx], &unspec, sizeof(unspec));
> +               pthread_barrier_wait(&ctx->go);
> +       }
> +       return NULL;
> +}
> +
> +/*
> + * A task denied LANDLOCK_ACCESS_NET_BIND_UDP on port 0 must not acquire=
 an
> + * ephemeral port by racing a send against connect(AF_UNSPEC) on a share=
d
> + * socket.  The race is one-shot per socket, so each round pre-binds a s=
mall
> + * batch of sockets before enforcing and races each once, sweeping the
> + * disconnect delay across rounds.  Fails without the socket_autobind ho=
ok,
> + * passes with it.
> + */
> +TEST_F(protocol, udp_autobind_race)
> +{
> +       const struct landlock_ruleset_attr ruleset_attr =3D {
> +               .handled_access_net =3D LANDLOCK_ACCESS_NET_BIND_UDP |
> +                                     LANDLOCK_ACCESS_NET_CONNECT_SEND_UD=
P,
> +       };
> +       const struct landlock_net_port_attr send_p0 =3D {
> +               .allowed_access =3D LANDLOCK_ACCESS_NET_CONNECT_SEND_UDP,
> +               .port =3D self->srv0.port,
> +       };
> +       int fds[UDP_AUTOBIND_RACE_SOCKETS];
> +       uint16_t inits[UDP_AUTOBIND_RACE_SOCKETS];
> +       struct sockaddr_storage dst;
> +       int srv0_fd, child, status =3D 0, round;
> +       long ncpu;
> +
> +       if (variant->sandbox !=3D UDP_SANDBOX)
> +               return;
> +       if (variant->prot.type !=3D SOCK_DGRAM)
> +               return;
> +       if (variant->prot.domain !=3D AF_INET && variant->prot.domain !=
=3D AF_INET6)
> +               return;
> +
> +       /* The race needs the two threads to run on different CPUs. */
> +       ncpu =3D sysconf(_SC_NPROCESSORS_ONLN);
> +       if (ncpu < 2)
> +               SKIP(return, "the autobind race needs more than one onlin=
e CPU");
> +
> +       ASSERT_LE(0, srv0_fd =3D socket_variant(&self->srv0));
> +       ASSERT_EQ(0, bind_variant(srv0_fd, &self->srv0));
> +
> +       memcpy(&dst, &self->srv0.ipv4_addr, get_addrlen(&self->srv0, fals=
e));
> +
> +       for (round =3D 0; round < UDP_AUTOBIND_RACE_ROUNDS; round++) {
> +               child =3D fork();
> +               ASSERT_LE(0, child);
> +               if (child =3D=3D 0) {
> +                       struct udp_autobind_race_ctx ctx =3D {
> +                               .fds =3D fds,
> +                               .inits =3D inits,
> +                               .round =3D round,
> +                               .dst =3D (const struct sockaddr *)&dst,
> +                               .dstlen =3D get_addrlen(&self->srv0, fals=
e),
> +                               .prot =3D &variant->prot,
> +                       };
> +                       pthread_t sender, disconnector;
> +                       int ruleset_fd, fd, i;
> +
> +                       /* Reserves the ruleset fd before the socket batc=
h. */
> +                       ruleset_fd =3D landlock_create_ruleset(&ruleset_a=
ttr,
> +                                                            sizeof(rules=
et_attr),
> +                                                            0);
> +                       ASSERT_LE(0, ruleset_fd);
> +                       ASSERT_EQ(0, landlock_add_rule(ruleset_fd,
> +                                                      LANDLOCK_RULE_NET_=
PORT,
> +                                                      &send_p0, 0));
> +
> +                       /* Autobinds a batch of sockets before enforcing.=
 */
> +                       for (i =3D 0; i < UDP_AUTOBIND_RACE_SOCKETS; i++)=
 {
> +                               fd =3D socket_variant(&self->srv0);
> +                               if (fd < 0)
> +                                       break;
> +                               if (connect_variant(fd, &self->srv0)) {
> +                                       close(fd);
> +                                       break;
> +                               }
> +                               inits[ctx.n] =3D get_binded_port(fd,
> +                                                              &variant->=
prot);
> +                               if (inits[ctx.n] =3D=3D 0) {
> +                                       close(fd);
> +                                       break;
> +                               }
> +                               fds[ctx.n++] =3D fd;
> +                       }
> +                       ASSERT_LT(0, ctx.n);
> +
> +                       enforce_ruleset(_metadata, ruleset_fd);
> +                       EXPECT_EQ(0, close(ruleset_fd));
> +
> +                       pthread_barrier_init(&ctx.go, NULL, 2);
> +                       ASSERT_EQ(0, pthread_create(&sender, NULL,
> +                                                   udp_autobind_race_sen=
der,
> +                                                   &ctx));
> +                       ASSERT_EQ(0, pthread_create(&disconnector, NULL,
> +                                                   udp_autobind_race_dis=
connector,
> +                                                   &ctx));
> +                       EXPECT_EQ(0, pthread_join(sender, NULL));
> +                       EXPECT_EQ(0, pthread_join(disconnector, NULL));
> +
> +                       EXPECT_EQ(0, ctx.bypass_port);
> +                       _exit(_metadata->exit_code);
> +               }
> +               ASSERT_EQ(child, waitpid(child, &status, 0));
> +               ASSERT_EQ(1, WIFEXITED(status));
> +               if (WEXITSTATUS(status) !=3D EXIT_SUCCESS)
> +                       break;
> +       }
> +       EXPECT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
> +
> +       EXPECT_EQ(0, close(srv0_fd));
> +}
> +
>  TEST_HARNESS_MAIN
> --
> 2.56.1
>
