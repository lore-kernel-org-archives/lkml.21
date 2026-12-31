Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798679495;
	b=1oN1+MD5Y6lu//gNyLJeJuAaBMNdHeYKTqdAUOnGH15bgwAV/NcfVq7IHx+tEGTYiJ/r
	 eXPBfDDMi0AMBTebxAv89Yy9zdfcX35/zMS6EharxgSfka2G2OJXYKjkoyYD95aPwAGrp
	 Uncu5rNRBDdQ5ZQWuZFEfuBf0mZYUiXUyf6N/D2sK4+2WOWLnZiY4AMhY5ZNdPvae5UD9
	 mSXFZoSMJpYA0bH1Iv5U7hTuEc0Mxl8PkcneR8ExIjhKZMqXnqKIbAzcbk4oAlP0JQP7z
	 h9bAdjo4isqsdnQ9op6Yqj40DJS1qM1NZOqfyM3fyRvTwc20D3cq33PZtRZGE/W3D+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d/7hUBY2J8qwAa4NKG+3DcjDaQzg7kpcANlSQ1xbzZM=;
	b=TyyKeOpgF8RfcSZRLo3KeKtx0ZzxOhqupRB+h/laTAP9EOLoYEUDkk26m05bn63IGF5e
	 WyihC7r+VbHcUEUIvFEQXapF1IzjYS/sTGLJFD6WmdrZmdNkNwMEkWvuOOUmCq55FpUyz
	 zlOcgyXVXTOgwvRfuGuY0Nuai8RdDuzPFj1qeD2MJE3Y/c2DaoT4NlLS24jUfutV7BC1O
	 hNokeUWCmM2FiODvVKy9ca96zdOyn6R1Duitlq/1FwmT+ac0r1FgQ0F8Cem1uylD/266q
	 BN4QNlyxfb94QCn8r0i/PPnCjIJt8ahfiVfUlZBMh0+X1EItFwiWpdZlw9EJ138fv1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FcEhbvbQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0BA606A684
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:11:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F0BA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FcEhbvbQ
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so8293923b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:11:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798679495; cv=none;
        d=google.com; s=arc-20260327;
        b=B+c9QI0iZqwFeD6bAgdE3ZCsN79AvNAQmYufA0xnTqwDI/ylih9r2s1YT2vboqXEWM
         y2MXu53TI7LSnkERKbhxDosuZnjsZKV6Mw+wHFsmltir7a0ppBAO0hxC/HymBtuNy5fa
         qboaDwhXo5IyVCVaVr1aFflfy4IeqhvCjhXn85MiLsT+e/eSnlpMshj+yH8sjegOk38O
         KnFNszR5TVORsMT0XU7UFy/8IRJ8a8pWQBlwVRA6FHo7EfUUox/QqOteAiaZPuzbqVci
         +6dNj+CaIvJKPsOyZE6nMDC2KvS/qOPGOpgywCqbQAo/qbm4BMJ3ZgLBWEqtBDoXu4CS
         jTww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d/7hUBY2J8qwAa4NKG+3DcjDaQzg7kpcANlSQ1xbzZM=;
        fh=DcIFScAMEFsJUMRg9cC2+1wNfEWphufSZQYPW5gdvEs=;
        b=omiJ+XQxZegG+AvKwSgds9d25f3PKzNNZ5tlJKZkgEqkxSKHzwNARCsBexrwTYHVAR
         GhAitaJMD7MZMfWMqGjCmzibN98aMR/O6aAZVS9Q7OG/Aospy1hdwD+YOTtSyVhcJQPF
         g6dzSUHcKJsNWiMtZ/nS+nW8aZNHtJuMNJKetXaN0hAYybjYvOvDOH8r8mO5xXQ1zPe1
         AMbqXsV4mAluxu0AzSaAUTQ+3+EgnvwxIoWpSBCCFInVZJzg5ObyxXfh2KsMwTrR3vJB
         y4C9Yg0MMEglwBo+Q6htHbkljRMfzN/CgO3PfYisra3jyXESsHVY44KV80CP3sTRPIjC
         M84g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798679495; x=1799284295; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d/7hUBY2J8qwAa4NKG+3DcjDaQzg7kpcANlSQ1xbzZM=;
        b=FcEhbvbQ5NPMpsNwELSqKw/pqIytInuPfI/P6OKKy4Jq7pNpfMGNN9r7DXBRaFpUFJ
         osyYq0yr8otIOJrxn1w7Jbi0tf0GpblzVy9lJ3JwUgOlcwr+8y5wUaKm48O65Cd/vp7A
         H3+vUyKkphT8rYe+8lM5/3I16CzDWRLgCY3Zb9ep8AZPanXcnGVmcHEbGe21IHJhY5kw
         TRS4AunhDsk3WKBE++y8xMRKLez85uWPMSVPMAHsuDL3dmlUxu+9aK/Dbr2JvF6N7JpS
         BMG9IzFd7rzSrp9jI8QWZ18uw8i5a5cutGH+7lWGkJ+yKAYwoXqYTCzmdCnSoxAGArKI
         R6IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798679495; x=1799284295;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d/7hUBY2J8qwAa4NKG+3DcjDaQzg7kpcANlSQ1xbzZM=;
        b=ZAW6UWlqLH5hL1NFhhqRi2GuAfti8mn9BQ9qh8pKL1/eFpnlH233VFW5XtdXWuiNcu
         fttoF28z3xCk/p2yrd6TVIUHTogBZhjUoXxSw+GtgscYidxcKV94ryE0omuvwgW6ehIn
         EL3/fxjaEHMujuyPYZkRrlR1JAc+m0WR5bs7LhbBa0ieL+6sg4iudy6mTjYWjZtJKPda
         P3IJ+TDKmtYwDd7ZRsf/snoOx2VorWF/7jTB61Tazr+Cyj2jcwdSnOiHQ0Jg9uz2E8Ls
         GeVjm9IAYJGfhtc/tkFZtTubXemg4W4YOt+tMCwPMzr5lR7P7ijMYFL/eZmEcGaW+6jO
         +9oQ==
X-Forwarded-Encrypted: i=1; AL+hErHVqc8c0a18aiJEuPnamhYr/kr2UEdbKkOhqpVmuq1alejp05bckm3lqRN9boE2DClas+3bunBROobfK7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGN+wX6Ixh8TPKcb4rEOI9MmhoR4pJOTSWQv2xozMM2c5u1kdUN
	1bSX+YdeAWpOjdFqROSr7nGgm0RvKGl9i/ePeHgtvKxBO7ow/qASQbz+ba5iOahZ7Wub3G/5Orz
	EqlFiwydHHCWvVUJDAgUIGfc6Q/k9m6M=
X-Gm-Gg: AZFdTZfSUNH/L2zIrIUlwjFsMLLvsOCuvDsRhuoL7jCGY1QGNgVzBYugYOhJv2oEM5/
	kuWGYIi7XfGh3DQtwCXQtg4hblELqyY2A+Yga2545jSnTByCmB26SPiVhQAwSoXyZb3aJ089uT7
	QIMc+KRw5hL8ALg6v0eD3EN1eZE/czNPaJbGYuyJnrLeLm/lq/SogegSaC0nEvdkewModKhAdh+
	njxgtTgajsAXHWCiNve+f1KDUrK0l4KCbKuhZeN8lJOFX3mDyrw7cMKyxnYedw57kC39nXrgZx6
	t+dl/7LXUCZ8SDp5+giYiYFrQyKz1YyY18+5gvYNG5+6OtgaQfUekST5loY74LgPEoRAoZOEpHw
	w2YJoPyZfsu19w7hTprmEOe6GleGd4k1Aa+40KOIGyBiAlKkcTW92XeS3A0wE1unQ06gifu51FE
	nywz437LTvILkyefL3M21cDdu4bkdlLkBqAHCZKWxrobKIL+JPce624A==
X-Received: by 2002:a05:6a00:4f93:b0:879:2178:b312 with SMTP id
 d2e1a72fcca58-8f274dca539mr21648798b3a.21.1798679494706; Wed, 30 Dec 2026
 17:11:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226235438.466890-1-austin.linux@gmail.com>
In-Reply-To: <20261226235438.466890-1-austin.linux@gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Wed, 30 Dec 2026 20:11:22 -0500
X-Gm-Features: Aa3M54rmzAxIN9OFmO7dXmTlPycObtzFfySabwBZzPo6lqbM-onFvN2FV0xP4sg
Message-ID: <CADvbK_cojusAiNF8j4os4OySWirK7FF85MR95F_JmbCyQp-nMQ@mail.gmail.com>
Subject: Re: [PATCH net] sctp: take the RCU read lock in sctp_bind_addr_state()
To: Austin Schuh <austin.linux@gmail.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 6:54=E2=80=AFPM Austin Schuh <austin.linux@gmail.co=
m> wrote:
>
> With CONFIG_PROVE_RCU_LIST, an ABORT that arrives while the application
> is using the socket can trigger this warning:
>
>   WARNING: suspicious RCU usage
>   net/sctp/bind_addr.c:419 RCU-list traversed in non-reader section!!
>   1 lock held:
>    #0: (sk_lock-AF_INET){+.+.}-{0:0}, at: sctp_setsockopt
>   Call Trace:
>    sctp_bind_addr_state
>    sctp_sf_do_9_1_abort
>    sctp_do_sm
>    sctp_assoc_bh_rcv
>    sctp_backlog_rcv
>    __release_sock
>    release_sock
>    sctp_setsockopt
>
> sctp_bind_addr_state() used to take the RCU read lock itself.  That was
> removed because its callers were thought to always hold it, as the
> packet receive path does.  But if the application owns the socket when a
> packet arrives, the packet goes on the socket backlog.  release_sock()
> processes it later, without the RCU read lock.
>
> We found no way for this to cause more than the warning.  The backlog
> runs with the socket lock held, and addresses are only removed from an
> association's list under that lock.
>
> Take the RCU read lock in sctp_bind_addr_state() again, as
> sctp_bind_addr_match() and sctp_bind_addr_conflict() do.
>
> Found by the tests of our userspace SCTP message bridge application, on
> a kernel with lockdep.  A small program that aborts associations while
> other threads call setsockopt() on them triggers the warning on net/main
> in every 20-second run, and in none with this patch.
>
> Fixes: 3cab2afb149c ("sctp: remove rcu_read_lock from sctp_bind_addr_stat=
e")
> Signed-off-by: Austin Schuh <austin.linux@gmail.com>
> ---
> The fix and this message were written by an LLM coding agent (Claude)
> working with me.  I reviewed them before posting.
>
> Tested on net/main in a virtme-ng VM with KASAN, lockdep and kmemleak:
> the reproducer above, sctp_ifwdtsn.sh, sctp_vrf.sh, lksctp-tools
> func_tests (v4 and v6) and the bridge's own tests pass without reports.
>
>  net/sctp/bind_addr.c | 13 +++++++++----
>  1 file changed, 9 insertions(+), 4 deletions(-)
>
> diff --git a/net/sctp/bind_addr.c b/net/sctp/bind_addr.c
> index 31737f144c7f..0b20dac2df1e 100644
> --- a/net/sctp/bind_addr.c
> +++ b/net/sctp/bind_addr.c
> @@ -411,19 +411,24 @@ int sctp_bind_addr_state(const struct sctp_bind_add=
r *bp,
>  {
>         struct sctp_sockaddr_entry *laddr;
>         struct sctp_af *af;
> +       int state =3D -1;
>
>         af =3D sctp_get_af_specific(addr->sa.sa_family);
>         if (unlikely(!af))
> -               return -1;
> +               return state;
>
> +       rcu_read_lock();
>         list_for_each_entry_rcu(laddr, &bp->address_list, list) {
>                 if (!laddr->valid)
>                         continue;
> -               if (af->cmp_addr(&laddr->a, addr))
> -                       return laddr->state;
> +               if (af->cmp_addr(&laddr->a, addr)) {
> +                       state =3D laddr->state;
> +                       break;
> +               }
>         }
> +       rcu_read_unlock();
>
> -       return -1;
> +       return state;
>  }
>
>  /* Find the first address in the bind address list that is not present i=
n
>
> base-commit: d1073e098336e9e00a8621ca7b39ea029e87bc31
> --
> 2.47.3
>

This is actually a revert of the commit in the 'Fixes' tag, which assumed
sctp_backlog_rcv() is called with rcu_read_lock() incorrectly.

Acked-by: Xin Long <lucien.xin@gmail.com>
