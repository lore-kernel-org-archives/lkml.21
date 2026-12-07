Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796662771;
	b=prKkPx+5DjaeJr7Euiw0XLcm0HxkMv0x1bH+1AdkzjVPLj85Sl/5jMyOt4ZyjhW6amyM
	 wOAKr5ZuQYsPwgytffV5u5hgoql05oFPAlBsCvZs9u6P4qZAu4Gf/aQbeP3fQziKW2kKd
	 pW9msXwNU8BJBpmzqEPFtUWEv03Y6Uip+Fdh6bWviB52Z4FjAgS8O5Nn5qp4rEqM9aFH/
	 +nsjo5coF0X/A/o4sxS3aq04rnGjo1qCrxRbBYMJg9GzMbNKTbd6KQ1Z33TaFUcHNHKIX
	 BrclJY0PDDJRRa5PtMxUZPPJSCYcILq20P+dDWpybZ6q6ybMa5o7Axtkldh9ymQeZBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FzxEzSoEoEiowV7iE1lqga+CV7uH2QEwCIehQLR1Lw4=;
	b=lIu6Dd1ctpO1yn/f9YlzSiNhBW97o9YnXb53IIJXzrY/Z+LtPyUpZEjtHGvFG/ln3XWa
	 GFXVZ9B6tjr0meCJSntModn0asrNdhO1uHMhSCyFMP4AGMAVrtywPPMQ3TzdmvPnXOnUu
	 4LDLhGPh01kECEtGy1PX3NjhDGwIx6cWFSNfuQBs2pGB6aqHIGDNoxDkpPLoYo5CBlBWM
	 bSlp8/NMNgvm1YazNnnVlEgC5p0MvoXeY7bVqC24s876jWpXtwW/JS+j0zJYxEr/haDlt
	 tItl34U4QIuUtBFPri9/ihoRF8tKDzfIHj3fwSw3eYHNMsoZ7VZ83wlzdelW9VvZtxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yg3zbfSf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6857606A68E
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6857606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yg3zbfSf
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cdd9d0c9bbdso2447203a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:59:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796662770; cv=none;
        d=google.com; s=arc-20260327;
        b=UMF/FKa0xmeoF2XwWLAD5YPVyokxUpTusW16KRTyU85+gbxy5QHSlGqNYp1pA9+rju
         KcDEw+QsE+ZklfQAu3j780jJZb5OaH4Eff0VUR9Kbsufz9ekYaECjGHrOY7f1xjqxcjD
         UAczF59IpfWI1YR4WIHwzMDWYpZmcFCKXxWSdTNGglmLwNgCCMxSiSqsDMX++5u+spY2
         XGzOBK1OVfJQBXTUX1MBqLXdiy/giF/kDnPquP6/fBacWT0oAxtA7Cnr+1GpdS5KPU4i
         VCe0ksJqO85uP5Jbu//hyxt+NhnvBm5DyGfJuNHjKScRDCTtNdDSLamuVuZtgc2JXye/
         9evg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FzxEzSoEoEiowV7iE1lqga+CV7uH2QEwCIehQLR1Lw4=;
        fh=AixTruW+FuoWt45AQcSNA+n/fWgImdAc1DGJElvGIno=;
        b=o3mG0HsMJufInbOa4rKgf37UjK+rByH+uwgvS/8TCnh7QOWjyI1qFYE7+OES3teLli
         JzncG0mMTsbl0TqMzEcO74FIIoX3wFS+b+hElTI3adtlDYkkMeGe1wxBo304CcYzOUOU
         fqILs7S0pt5YbFJRx1U+RtNFLMUn4J8L72r8bqHaFQWFO5ZLpWSJkpZ5xA4i/mMoRFbB
         hXb68u0ryVQpWJVU1A1zzwGNW8UtJ2gCxeYmSNiuTSuOZ9gmGN0QIzi1tIJE7t2C52Gp
         xy+Ftv2ZbQtMvOuRz9g0STXKSUtcpwK4iOjEleE7Xa0ZbdjAO/maLMX6Kq/z+U1lr0Mg
         bprA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662770; x=1797267570; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FzxEzSoEoEiowV7iE1lqga+CV7uH2QEwCIehQLR1Lw4=;
        b=yg3zbfSfA3uN/IRqvcdsIQfaH3NFch5BtmIDmrabS+71u0gJ1l1acU/lUZ6/ZF/9Zd
         OUztdWWCZzyUzlz9VnWNuui243rc6XtK/TPr1Bap+FPQCdvZChxFygzdIdWesf2CJeFq
         pKf4jHCN/MoXUEDgwdfmC+U4OsfHRv/QaBfBxOaSAfwzARKYJr5UDQHdTdBhgWLI1G6u
         6HIU/OrY4Rj6yTE/c9YO5s/mt5lwBvxbtPo7jlL1EjuSy32Ci9hLXzp5+Jakqb7ubBZm
         ri5jAcjQm2d1CG3YCV4S0Em3/frKIj8fkzl1g0+0+4UxwnNlLun7lD1jC+MD03m/1UtJ
         Ep4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662770; x=1797267570;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FzxEzSoEoEiowV7iE1lqga+CV7uH2QEwCIehQLR1Lw4=;
        b=pbgWz6FbZuXu1N/M4+nA2H8yGIo5Fr1K76lqnkc92a5VZLw7uiNceoeDLVuV4aW1oq
         BI1NnlPQLE6VNZ17aN7Rh5ZF96LyCpHg3uDiWLho0CAK3SyEhl5HnSrg4GjKWKINPaGt
         FNZoyJuRR6YJF4+TRCLKu1TlFZHqOUPdeONGDm4Iipeuo+5TakscgrjCrSI2xXPlRr+C
         HTZWF7fDKP+3DnYstGqjq007TRS+clEXUkI6XhCCMSe/rAcf6JIyJLeKYTVLcFu0G9Y2
         0RtEVmneeC30Zi66ukGc6qHV3EBMQ8zKp3Nb/zibRunj1loTIcp+HPtT2GObNmmO4dQl
         gpMw==
X-Forwarded-Encrypted: i=1; AL+hErGCdpmX4wAsbY/mGZ0KyoderVq/fWEiIVGt+0cwxjoY4oB1JCj3yzCyjkX0R4RLLqoFAuoqtDU7q0wclFg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HlHITeoi5kpUbIIjQe6jSszdLnOETSsUPDvKZhmAhU4AuJhPK
	54kDXkrbM55VqEWX2RPBm62NQfGnP67HHQ9IK/B6Zbp0Cjx0OTZ00qG6u/Qe/CZ3HEZgmm1QCyy
	LfVuhma2BNSlmJ2PNV73lfYOMLzt+r/0=
X-Gm-Gg: AZFdTZck6SWyfbwuhrM6raXCztuo4FkRmy0y8O6NATTpj4RrrHt6bfFMWHPRLeg/dfb
	stLj9+EZvVOa2YPSZIIIGJLF8F4Y/HJqsUkhuVjF9oG0tn9DsuRlBXQpjVTjX3+UWD3/RBqvRGf
	nxHw/gFriZZIYiKVuj67RAsUmAeW0AtMcD9Wv9KHu9Ztcz3E52/p0Cs0MvdZK0aR5jQXWjaSw0u
	wEDp7dQMYOlpUiyDhYMJzDlAtfc+eF55lbd0rDDK+LMckhRBmWAMTwxRaiF4nvjzd50sGuW8XE+
	Q0SoASVX1bSDJAe6e/JVhQXXQ9k5eVT9QIVEhVqEGBJQ3hOzjc6cQzmvhFlfYvQbPtjHrJlXr3n
	jgR39Exmihl2SYnlHlNkzwsAN/UtWUZiNQ2fEpvl4fyihTgJ24l6gFyl9sOUeg6g5zU/ojlgsUP
	rKG0qQ8BmKTeuc12ks/06+qsGXnH9ys1jlNU19qCElyK903C1+HTWlBJtGvA==
X-Received: by 2002:a05:6a21:3a46:b0:3f9:ceaa:90e with SMTP id
 adf61e73a8af0-41561744046mr11360651637.23.1796662769798; Mon, 07 Dec 2026
 08:59:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201174440.1437470-1-irogers@google.com>
In-Reply-To: <20261201174440.1437470-1-irogers@google.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 7 Dec 2026 11:59:18 -0500
X-Gm-Features: Aa3M54rMBebVMQT_6uuDv9VxTkiUKxQ4wdtoPRexuC_ayMAbU_SxFth3C5j-BdQ
Message-ID: <CADvbK_eZiJ5jLQa=hrrcu7=9pgg2m_QKiniV+nbEcCJ+4FTAng@mail.gmail.com>
Subject: Re: [PATCH net v2] sctp: Fix uninitialized new_value in custom sysctl handlers
To: Ian Rogers <irogers@google.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:46=E2=80=AFPM Ian Rogers <irogers@google.com> wro=
te:
>
> proc_sctp_do_rto_min(), proc_sctp_do_rto_max(), proc_sctp_do_auth(),
> proc_sctp_do_udp_port(), and proc_sctp_do_probe_interval() point
> tbl.data at an uninitialized stack variable new_value before calling
> proc_dointvec() on writes.
>
> proc_dointvec() can return 0 without writing to tbl.data, for example on
> a zero-length write (*lenp =3D=3D 0) or a write at a non-zero file offset
> ignored by proc_first_pos_non_zero_ignore(). When that happens,
> proc_sctp_do_auth() stores uninitialized stack bytes into
> net->sctp.auth_enable and sctp_sk(sk)->ep->auth_enable (leaking them on
> the next read), while the remaining handlers validate and apply
> uninitialized stack bytes if they happen to fall in range.
>
> Address all five handlers without introducing data races or stale
> writebacks on ignored writes:
> - Replace proc_sctp_do_rto_min() and proc_sctp_do_rto_max() with
>   proc_dointvec_minmax(), which validates against extra1/extra2 and
>   leaves the target unchanged on ignored writes.
> - In proc_sctp_do_auth() and proc_sctp_do_probe_interval(), return early
>   on reads (!write), initialize old_value and new_value via READ_ONCE(),
>   and only update the sysctl with WRITE_ONCE() when new_value !=3D
>   old_value.
> - In proc_sctp_do_udp_port(), return early on reads (!write) and hold
>   sctp_sysctl_mutex across new_value =3D net->sctp.udp_port and
>   proc_dointvec(), writing back with WRITE_ONCE() only when new_value
>   changed.
>
> Converting other readers of these net->sctp fields outside sysctl.c to
> READ_ONCE() is left for a separate change.
>
> Discovered via Clang's -Wconditional-uninitialized on an x86_64
> allyesconfig build; Gemini assisted with triaging the warning, drafting
> the fix and commit message, and writing the QEMU test scripts. Without
> this patch on an unmodified kernel booted in QEMU (built with
> CONFIG_INIT_STACK_NONE=3Dy, no kernel modifications or error injection), =
a
> zero-length write:
>
>   fd =3D os.open("/proc/sys/net/sctp/auth_enable", os.O_WRONLY)
>   os.write(fd, b"")
>
> corrupted auth_enable from 0 to -29894, and the same zero-length write
> or os.pwrite(fd, b"1\n", 1) returned -EINVAL on rto_min, rto_max,
> udp_port, and plpmtud_probe_interval.
>
> Build-tested with LLVM=3D1 W=3D1 (-Werror) and -Wconditional-uninitialize=
d.
> Runtime-tested in QEMU with CONFIG_INIT_STACK_NONE=3Dy,
> CONFIG_KCSAN_STRICT=3Dy, and CONFIG_PROVE_LOCKING=3Dy: all five sysctls
> preserve their values across zero-length and non-zero-offset writes,
> reject out-of-range and negative inputs, and pass concurrent
> read/write/ignored-write stress with no KCSAN or lockdep reports in
> SCTP. Also ran tools/testing/selftests/net/sctp_vrf.sh (all 24 IPv4 and
> IPv6 tests passed).
>
> Fixes: 4f3fdf3bc59c ("sctp: add check rto_min and rto_max in sysctl")
> Fixes: b14878ccb7fa ("net: sctp: cache auth_enable per endpoint")
> Fixes: 046c052b475e ("sctp: enable udp tunneling socks")
> Fixes: d1e462a7a5f3 ("sctp: add probe_interval in sysctl and sock/asoc/tr=
ansport")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
>
> Notes:
>     v2:
>       - Replace proc_sctp_do_rto_min() and proc_sctp_do_rto_max() with
>         proc_dointvec_minmax() (Xin Long).
>       - Return early on reads (!write), use READ_ONCE()/WRITE_ONCE() with
>         new_value !=3D old_value gating in proc_sctp_do_auth() and
>         proc_sctp_do_probe_interval(), and hold sctp_sysctl_mutex across
>         new_value initialization and proc_dointvec() in
>         proc_sctp_do_udp_port() (Willem de Bruijn, Xin Long).
>       - Reproduced the unpatched stack leak/-EINVAL in QEMU with
>         CONFIG_INIT_STACK_NONE=3Dy and verified the fix under
>         CONFIG_KCSAN_STRICT=3Dy, CONFIG_PROVE_LOCKING=3Dy, and
>         tools/testing/selftests/net/sctp_vrf.sh.
>
>     v1: https://lore.kernel.org/r/20261119170342.1508789-1-irogers@google=
.com
>
>  net/sctp/sysctl.c | 150 +++++++++++++++-------------------------------
>  1 file changed, 48 insertions(+), 102 deletions(-)
>
> diff --git a/net/sctp/sysctl.c b/net/sctp/sysctl.c
> index 2b94c211427d..51ab1df526d9 100644
> --- a/net/sctp/sysctl.c
> +++ b/net/sctp/sysctl.c
> @@ -45,10 +45,6 @@ static unsigned long max_autoclose_max =3D
>
>  static int proc_sctp_do_hmac_alg(const struct ctl_table *ctl, int write,
>                                  void *buffer, size_t *lenp, loff_t *ppos=
);
> -static int proc_sctp_do_rto_min(const struct ctl_table *ctl, int write,
> -                               void *buffer, size_t *lenp, loff_t *ppos)=
;
> -static int proc_sctp_do_rto_max(const struct ctl_table *ctl, int write, =
void *buffer,
> -                               size_t *lenp, loff_t *ppos);
>  static int proc_sctp_do_udp_port(const struct ctl_table *ctl, int write,=
 void *buffer,
>                                  size_t *lenp, loff_t *ppos);
>  static int proc_sctp_do_alpha_beta(const struct ctl_table *ctl, int writ=
e,
> @@ -98,7 +94,7 @@ static const struct ctl_table sctp_net_table[] =3D {
>                 .data           =3D &init_net.sctp.rto_min,
>                 .maxlen         =3D sizeof(unsigned int),
>                 .mode           =3D 0644,
> -               .proc_handler   =3D proc_sctp_do_rto_min,
> +               .proc_handler   =3D proc_dointvec_minmax,
>                 .extra1         =3D SYSCTL_ONE,
>                 .extra2         =3D &init_net.sctp.rto_max
>         },
> @@ -107,7 +103,7 @@ static const struct ctl_table sctp_net_table[] =3D {
>                 .data           =3D &init_net.sctp.rto_max,
>                 .maxlen         =3D sizeof(unsigned int),
>                 .mode           =3D 0644,
> -               .proc_handler   =3D proc_sctp_do_rto_max,
> +               .proc_handler   =3D proc_dointvec_minmax,
>                 .extra1         =3D &init_net.sctp.rto_min,
>                 .extra2         =3D &timer_max
>         },
> @@ -419,62 +415,6 @@ static int proc_sctp_do_hmac_alg(const struct ctl_ta=
ble *ctl, int write,
>         return proc_dostring(&tbl, 0, buffer, lenp, ppos);
>  }
>
> -static int proc_sctp_do_rto_min(const struct ctl_table *ctl, int write,
> -                               void *buffer, size_t *lenp, loff_t *ppos)
> -{
> -       struct net *net =3D container_of(ctl->data, struct net, sctp.rto_=
min);
> -       unsigned int min =3D *(unsigned int *) ctl->extra1;
> -       unsigned int max =3D *(unsigned int *) ctl->extra2;
> -       struct ctl_table tbl;
> -       int ret, new_value;
> -
> -       memset(&tbl, 0, sizeof(struct ctl_table));
> -       tbl.maxlen =3D sizeof(unsigned int);
> -
> -       if (write)
> -               tbl.data =3D &new_value;
> -       else
> -               tbl.data =3D &net->sctp.rto_min;
> -
> -       ret =3D proc_dointvec(&tbl, write, buffer, lenp, ppos);
> -       if (write && ret =3D=3D 0) {
> -               if (new_value > max || new_value < min)
> -                       return -EINVAL;
> -
> -               net->sctp.rto_min =3D new_value;
> -       }
> -
> -       return ret;
> -}
> -
> -static int proc_sctp_do_rto_max(const struct ctl_table *ctl, int write,
> -                               void *buffer, size_t *lenp, loff_t *ppos)
> -{
> -       struct net *net =3D container_of(ctl->data, struct net, sctp.rto_=
max);
> -       unsigned int min =3D *(unsigned int *) ctl->extra1;
> -       unsigned int max =3D *(unsigned int *) ctl->extra2;
> -       struct ctl_table tbl;
> -       int ret, new_value;
> -
> -       memset(&tbl, 0, sizeof(struct ctl_table));
> -       tbl.maxlen =3D sizeof(unsigned int);
> -
> -       if (write)
> -               tbl.data =3D &new_value;
> -       else
> -               tbl.data =3D &net->sctp.rto_max;
> -
> -       ret =3D proc_dointvec(&tbl, write, buffer, lenp, ppos);
> -       if (write && ret =3D=3D 0) {
> -               if (new_value > max || new_value < min)
> -                       return -EINVAL;
> -
> -               net->sctp.rto_max =3D new_value;
> -       }
> -
> -       return ret;
> -}
> -
>  static int proc_sctp_do_alpha_beta(const struct ctl_table *ctl, int writ=
e,
>                                    void *buffer, size_t *lenp, loff_t *pp=
os)
>  {
> @@ -489,22 +429,24 @@ static int proc_sctp_do_auth(const struct ctl_table=
 *ctl, int write,
>                              void *buffer, size_t *lenp, loff_t *ppos)
>  {
>         struct net *net =3D container_of(ctl->data, struct net, sctp.auth=
_enable);
> +       int old_value, new_value, ret;
>         struct ctl_table tbl;
> -       int new_value, ret;
> +
> +       if (!write)
> +               return proc_dointvec(ctl, write, buffer, lenp, ppos);
> +
> +       old_value =3D READ_ONCE(net->sctp.auth_enable);
> +       new_value =3D old_value;
>
>         memset(&tbl, 0, sizeof(struct ctl_table));
>         tbl.maxlen =3D sizeof(unsigned int);
> -
> -       if (write)
> -               tbl.data =3D &new_value;
> -       else
> -               tbl.data =3D &net->sctp.auth_enable;
> +       tbl.data =3D &new_value;
>
>         ret =3D proc_dointvec(&tbl, write, buffer, lenp, ppos);
> -       if (write && ret =3D=3D 0) {
> +       if (ret =3D=3D 0 && new_value !=3D old_value) {
>                 struct sock *sk =3D net->sctp.ctl_sock;
>
> -               net->sctp.auth_enable =3D new_value;
> +               WRITE_ONCE(net->sctp.auth_enable, new_value);
>                 /* Update the value in the control socket */
>                 lock_sock(sk);
>                 sctp_sk(sk)->ep->auth_enable =3D new_value;
> @@ -525,36 +467,37 @@ static int proc_sctp_do_udp_port(const struct ctl_t=
able *ctl, int write,
>         struct ctl_table tbl;
>         int ret, new_value;
>
> +       if (!write)
> +               return proc_dointvec(ctl, write, buffer, lenp, ppos);
> +
>         memset(&tbl, 0, sizeof(struct ctl_table));
>         tbl.maxlen =3D sizeof(unsigned int);
> +       tbl.data =3D &new_value;
>
> -       if (write)
> -               tbl.data =3D &new_value;
> -       else
> -               tbl.data =3D &net->sctp.udp_port;
> -
> +       mutex_lock(&sctp_sysctl_mutex);
> +       new_value =3D net->sctp.udp_port;
>         ret =3D proc_dointvec(&tbl, write, buffer, lenp, ppos);
> -       if (write && ret =3D=3D 0) {
> -               struct sock *sk =3D net->sctp.ctl_sock;
> -
> -               if (new_value > max || new_value < min)
> -                       return -EINVAL;
> -
> -               mutex_lock(&sctp_sysctl_mutex);
> -               net->sctp.udp_port =3D new_value;
> -               sctp_udp_sock_stop(net);
> -               if (new_value) {
> -                       ret =3D sctp_udp_sock_start(net);
> -                       if (ret)
> -                               net->sctp.udp_port =3D 0;
> +       if (ret =3D=3D 0) {
> +               if (new_value > max || new_value < min) {
> +                       ret =3D -EINVAL;
> +               } else if (new_value !=3D net->sctp.udp_port) {
> +                       struct sock *sk =3D net->sctp.ctl_sock;
> +
> +                       WRITE_ONCE(net->sctp.udp_port, new_value);
> +                       sctp_udp_sock_stop(net);
> +                       if (new_value) {
> +                               ret =3D sctp_udp_sock_start(net);
> +                               if (ret)
> +                                       WRITE_ONCE(net->sctp.udp_port, 0)=
;
> +                       }
> +
> +                       /* Update the value in the control socket */
> +                       lock_sock(sk);
> +                       sctp_sk(sk)->udp_port =3D htons(net->sctp.udp_por=
t);
> +                       release_sock(sk);
>                 }
> -
> -               /* Update the value in the control socket */
> -               lock_sock(sk);
> -               sctp_sk(sk)->udp_port =3D htons(net->sctp.udp_port);
> -               release_sock(sk);
> -               mutex_unlock(&sctp_sysctl_mutex);
>         }
> +       mutex_unlock(&sctp_sysctl_mutex);
>
>         return ret;
>  }
> @@ -564,23 +507,26 @@ static int proc_sctp_do_probe_interval(const struct=
 ctl_table *ctl, int write,
>  {
>         struct net *net =3D container_of(ctl->data, struct net,
>                                        sctp.probe_interval);
> +       int old_value, new_value, ret;
>         struct ctl_table tbl;
> -       int ret, new_value;
> +
> +       if (!write)
> +               return proc_dointvec(ctl, write, buffer, lenp, ppos);
> +
> +       old_value =3D READ_ONCE(net->sctp.probe_interval);
> +       new_value =3D old_value;
>
>         memset(&tbl, 0, sizeof(struct ctl_table));
>         tbl.maxlen =3D sizeof(unsigned int);
> -
> -       if (write)
> -               tbl.data =3D &new_value;
> -       else
> -               tbl.data =3D &net->sctp.probe_interval;
> +       tbl.data =3D &new_value;
>
>         ret =3D proc_dointvec(&tbl, write, buffer, lenp, ppos);
> -       if (write && ret =3D=3D 0) {
> +       if (ret =3D=3D 0) {
>                 if (new_value && new_value < SCTP_PROBE_TIMER_MIN)
>                         return -EINVAL;
>
> -               net->sctp.probe_interval =3D new_value;
> +               if (new_value !=3D old_value)
> +                       WRITE_ONCE(net->sctp.probe_interval, new_value);
>         }
>
>         return ret;
> --
> 2.56.1.839.g22a8290db9-goog
>

Acked-by: Xin Long <lucien.xin@gmail.com>
