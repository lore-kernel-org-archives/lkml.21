Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798578043;
	b=x9UYY0dOIXkUZURvb+Whm1iBmM8DKUJxpRFOgFl3NMTVAtmjOSQjdoik8ZQQoOvtMx2f
	 4SeboDQUwE4OD1vG+kGNul5Gv+ODj2mGwxi4fTRGnWffJiKEQ0K4gNbK+7jL6gOqDLYl6
	 3s+q3vyEyiNC9KkLiNrmq6lRGVLmnn2O+kARnes5QsMjKQMTpASMgehyji2a41wExfHVP
	 XAr9uVhmzzJsryH1UQD4HQdoPU21Jt5PqTxZsYHgbF9DmN0YAZMtpqt8cll//Fgo5Atuy
	 qwVLEH6HrrJCKUbnkdxqgrl+v1u6L+qduxU2AkSYYGBVmX6vwOTThVnYJwYksojp+/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798578043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Gp4W79l7KNE8xlV1uZgR/7UixS/gk8OgYU31tpyn8ZI=;
	b=o8xRvU9MyNAWN8Lrzme5c3qC3MiLeBdTYgosDnyocxBn3duQv0DKF/gEMKg85My/jlXI
	 bAES1Nyj5hEgfJYv0I4oZWmAUP0qUAO5DGs9yiXHWTx1cH0WjTgzYmv7iB6KmM/7bR107
	 MNVc0QfsVSo/7GsU8y7vgIp8r+OfHe5Bb0v1sI+mWG63vtkuX6IGl+xT9PiyfAJVmsMjv
	 UMQY/d+7OauVVonJ1bSEdwuoZ/b1Cexs6dyCMkpHO0mXtqIGruxQY/hDxLQFuw5DCtQqX
	 JDRVtzuHdfiUtuB6bOvCdjhmboe4KNyI7IdAezpi2pA6O1GWiWF/QLho0wGBCPd7QZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z8c1MLxt;
	arc=none smtp.remote-ip=209.85.219.71
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 667DD606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 667DD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z8c1MLxt
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-926551e1f83so93150296d6.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:00:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798578041; x=1799182841; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Gp4W79l7KNE8xlV1uZgR/7UixS/gk8OgYU31tpyn8ZI=;
        b=Z8c1MLxtQnp+TVDstwlcpRyccDkHHQBYaWTlvxP1LmOAbgO91ihkFlBgAle8Mq/Irm
         m23/jxldluJ6lkKLjQgwzBzwjPKT+Jewh7IajwEvncghAjVTwiPPNODai61+BdGEl8Po
         51/frmZFPhgR7kPG6slp+6olKxqk7TCw8EoA1yHBeH5kc2DjASNKjS5GaQPMU4XLsDZb
         khjHg2XEeNqPfrrqcy1RfEX5wTPjSBJJBm3uZp0J/GLoz0DIVp75crdYa9YxuQ3QRa4w
         530RGuqNdCE74rkvwL3TLOU3jmSBFkur09DPF/Jz66FwYCn9ajaJXtWboExZrtf1HWfv
         JYZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798578041; x=1799182841;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gp4W79l7KNE8xlV1uZgR/7UixS/gk8OgYU31tpyn8ZI=;
        b=X4+jUyKXwdgjj0BqrexefRMpIIo2o3E1bH+6VpgvGcm/bPwxTo2e7I6vgOCo6LhOpi
         SSUhSCfGeks9OJnDG5yKkg1jlRJ6jU23uvN5WHT8WLtYzAJM7i/7NLssfoOnop3Wprlf
         GT6l7614NvDN5BhpBgPADzHivSzCtbZmBx7QcDhKbGrLEjXQ91bqtVS/G51xJdwusS0E
         Qb+E1peFVuhy2GRXUAqyoyzRWTjuvX4DFn3qQmkbEkhDBZpWhsbWv0sEzxMkvfEIaFIG
         VbgQVQEoY3qWXAsFljZJURyOKeKSPp+BrGgsefRnsZZBepDOW1t6GJpkiOsyndtTei2x
         ea+Q==
X-Forwarded-Encrypted: i=1; AL+hErFRGNZ82r5eRiU1A7z/XRimV+6AJXVBlPuP3EPOGfppjQlLAyDPZIQ0WiWzfuhDzFEeEXDuTXikf+VNB/g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPXzLJ7tMvHBc86jaxc9S7QguFSCU4XtB3QAD9yXuGknkx+17X
	U9pKtS185r3PKMY8zcRUP00B4za1LR4RZRhlH60ZQmkP5iLyrfKkSnuMFwY/W6C8y+Fd4jD8Lp/
	1uU5kqOvRoQ==
X-Received: from qvos13.prod.google.com ([2002:ad4:500d:0:b0:91e:98d5:c2ae])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:ad4:5763:0:b0:924:92e2:4a29
 with SMTP id 6a1803df08f44-9249fe5de5bmr462514326d6.35.1798578040975; Tue, 29
 Dec 2026 13:00:40 -0800 (PST)
Date: Tue, 29 Dec 2026 16:00:40 -0500
In-Reply-To: <179794135370.3133.15088519853826572418@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261219010612.580663-1-tristmd@gmail.com> <179794135370.3133.15088519853826572418@kernel.org>
Message-ID: <willemb.154affa27042d@google.com>
Subject: Re: [PATCH v3 net] net/sched: cls_flow: pin file with get_file_active
 before reading f_cred
From: Willem de Bruijn <willemb@google.com>
To: netdev-bot+sashiko@kernel.org, tristmd@gmail.com
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, brauner@kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	tristan@talencesecurity.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

netdev-bot+sashiko@ wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>=20
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 2
>=20
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>=20
> - [Medium] flow_get_skuid() and flow_get_skgid() in net/sched/cls_flow.c
>   now take a short-lived file reference (get_file_active() then fput())=
=E2=80=A6
> - [Low] flow_get_skuid() and flow_get_skgid() previously did only plain
>   loads.
> - [Low] The patch adds #include <linux/fs.h> to net/sched/cls_flow.c for
>   get_file_active(), declared at include/linux/fs.h:1317.
>=20
> --
>=20
> net/sched: cls_flow: pin file with get_file_active before reading f_cred
>=20
> This commit changes flow_get_skuid() and flow_get_skgid() in two ways. Th=
ey
> now take a READ_ONCE() snapshot of sk->sk_socket, and they pin the socket
> file with get_file_active() before reading f_cred, dropping it with fput(=
)
> afterwards. This addresses a possible stale credential read since the fil=
e
> slab became SLAB_TYPESAFE_BY_RCU.
>=20
> > diff --git a/net/sched/cls_flow.c b/net/sched/cls_flow.c
> > index 2ef449706638b..6ff6f2064b35f 100644
> > --- a/net/sched/cls_flow.c
> > +++ b/net/sched/cls_flow.c
> > @@ -17,6 +17,7 @@
> >  #include <linux/ipv6.h>
> >  #include <linux/if_vlan.h>
> >  #include <linux/slab.h>
> > +#include <linux/fs.h>
>=20
> [Severity: Low]
> This isn't a bug, but linux/fs.h is added for get_file_active(). The new
> code also calls fput(), which is declared in include/linux/file.h, and th=
at
> header isn't included directly. It builds today only through indirect
> includes.
>=20
> Should linux/file.h be included here as well?
>=20
> >  #include <linux/module.h>
> >  #include <net/inet_sock.h>
> > =20
> > @@ -208,10 +209,21 @@ static u32 flow_get_rtclassid(const struct sk_buf=
f *skb)
> >  static u32 flow_get_skuid(const struct sk_buff *skb)
> >  {
> >  	struct sock *sk =3D skb_to_full_sk(skb);
> > +	struct socket *sock;
> > +	struct file *filp;
> > =20
> > -	if (sk && sk->sk_socket && sk->sk_socket->file) {
> > -		kuid_t skuid =3D sk->sk_socket->file->f_cred->fsuid;
> > +	if (!sk)
> > +		return 0;
> > +
> > +	sock =3D READ_ONCE(sk->sk_socket);
> > +	if (!sock)
> > +		return 0;
> > +
> > +	filp =3D get_file_active(&sock->file);
>=20
> [Severity: Low]
> This isn't a bug, but the old code here did only plain loads. Every
> classified packet now does two atomic RMWs on file->f_ref:
>=20
>   get_file_active()->__get_file_rcu()->file_ref_get()
>   fput()->file_ref_put()->atomic_long_dec_return()
>=20
> A filter keyed on both skuid and skgid pays for two get/put pairs per
> packet.
>=20
> When several CPUs transmit for the same socket, the f_ref cacheline would
> bounce between them. It would also contend with fdget()/fput() from the
> owning process's own threads.
>=20
> The commit message doesn't mention this fast-path cost. A lockless check
> would avoid writing shared memory on every packet: read f_cred under RCU,
> then re-check sock->file after a read barrier.
>=20
> > +	if (filp) {
> > +		kuid_t skuid =3D filp->f_cred->fsuid;
> > =20
> > +		fput(filp);
>=20
> [Severity: Medium]
> Can this fput() end up dropping the final reference on the socket file?
>=20
> flow_classify() runs with BH disabled. It uses rcu_dereference_bh(tp->roo=
t)
> and is reached from __dev_queue_xmit() or softirq. The problem case is wh=
en
> the owning task's close() runs between get_file_active() and this fput():
>=20
> CPU0                              CPU1 (BH disabled)
>                                   flow_get_skuid()
>                                     get_file_active(&sock->file)
> close(fd)
>   fput()
>     file_ref_put() /* not last */
>                                     fput(filp)
>                                       file_ref_put() /* last */
>                                       __fput_deferred()
>=20
> Because in_interrupt() is true, __fput_deferred() skips task_work and
> instead does:
>=20
> 	if (llist_add(&file->f_llist, &delayed_fput_list))
> 		schedule_delayed_work(&delayed_fput_work, 1);
>=20
> The whole release chain
> __fput()->sock_close()->__sock_release()->ops->release() then runs in the
> shared delayed_fput kworker, not in the closing task. close() returns to
> userspace before the socket is released, and its address and port stay
> bound until the work runs.
>=20
> Take a TCP socket with SO_LINGER: inet_release() passes sk_lingertime to
> tcp_close(). Wouldn't tcp_close()->sk_stream_wait_close() then sleep insi=
de
> the delayed_fput worker, where no signal can interrupt it, and hold up
> every other deferred fput behind it?
>=20
> The same thing can happen inside __get_file_rcu(). On a pointer mismatch =
it
> calls fput() on a recycled, unrelated file from BH context:
>=20
> 	if (file =3D=3D file_reloaded_cmp)
> 		return file_reloaded;
>=20
> 	fput(file);
> 	return ERR_PTR(-EAGAIN);
>=20
> That put could be the final one for someone else's file.
>=20
> The previous lockless read never took a file reference, so it could never
> become the final fput. Would a lockless approach work here instead? For
> example, read f_cred under RCU, then re-check that sock->file is unchange=
d
> after an smp_rmb().

PTAL at this finding

pw-bot: cr
