Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524593;
	b=Mt7auaYk3rK3+QgZFzlWcRDstFjZYvENbVo48qg+bniakRl694734woFhNULnaF7kuip
	 k0qPrGGBci9/dC83zF0JNSDoi6VUiEZE0ZAk9VS+IW9JCL5qGWRCV9bNAa/5Wjpon3qFG
	 vXEdQ0y4rYKZFRquFiB0mkcbrOclbhamRh23GFiM2t7s1lhPxamTAsHG4eBthK8gSeoru
	 3heA+3QVH5zPLaVEyRei3qsGyMyarI8dU5aYyDXWFuKxqV4LGoNsh05ked5jbL3uz84bT
	 JuXGzSq61rBSkJrADoRYK//M19d1d/GYv9KwS4kmCkMdkB5tQ1o37ALDRqW7M028CCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524593;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xxi0ePoUhdebnsHddet0WHVFzM0nAk9E6ReM54GlFso=;
	b=y6m4LVxSfx0KbPbZua/PWJ9yNenSk/SVHYv0HSex4WNVE5fvnUVtj36gAIKK5ICWHXkp
	 6eSGJfqb3XFE9T21l69AWOxvJSFwUnDuMlU4jLstQHY2aMz4QXO1ifdFiBac/0wseB1tT
	 44/MXyzZG5xNKrY/Vc0Lcfxx59hWRt3AqTQhaR11HyN+Gibe2hh8FAeHs6Phc2I9wURUt
	 XW/ElJ7v5hwRX93iJMDCBaCctiU0uy2796SDJNZlsxuAvn6soWfppRnT62gbksARW8X6D
	 pTO5B/q3Dh5rfvRrJDwdp1IxDLaDx3YbwjPjFqMgXKM7C+8OjpFxfhP9UOsPkUnu2hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HqmPRm42;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6429606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:23:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HqmPRm42
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DAEA1F000E4
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:23:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524593;
	bh=xxi0ePoUhdebnsHddet0WHVFzM0nAk9E6ReM54GlFso=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=HqmPRm42oZsBM6e1rdxmE1EjXh/VIk2Ax1sNrMKUcAz6W0BwN3PoR/Udp6GdgucSo
	 cZiNRoKRcnzn7ii+PyEU7bQ+tmAnLRB5hv3Mv/Q4WTY3l2eYCo7ibcFzeGIzI584J/
	 unWI7aaB8Msz9iGuOHMTw3gg/Xh2MYOpsZBgOcF2E8/2IvtOxef3vi2si6Pbh7p85h
	 nrfDdDNWVF0/Vsxpfm67ROhVFIdzwTimtnMF+Y1AB5Th6c1RqG3FbzN7Q1jE1+nGYN
	 ZeXMKoIlivyl4Y5LO0Nq4h0asfICPG0baNLkRwamaxKDMEHGD0yH18ez6tZi0VW9YI
	 MOW84xVJ3aDjA==
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86448194350so557108a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:23:13 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHbY5o6i91IHWst6brDQo0JyX/rAWhTFVT7UoexBLLs93/Bp7Dy53wLm71cBcXUE4bIOQrZbDtoxOIr/yA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGDTYMqH8UNKKxiG0cHyLD6uldoUrmkoYGrDGY/OoJl6HrPThP
	4fTGiRJy7JzWkR7aMoQLNzoZsA+R3+VqG5lJF23j2QPUPEkPH+DhGitEYuJh3nybWvnDXyja9mj
	bLCFzGyRjiw/++OqYKzaH4Nrd8JfHNM4=
X-Received: by 2002:a4a:d092:0:b0:71c:3fec:f254 with SMTP id
 006d021491bc7-725e31b9890mr1247144eaf.90.1797524592716; Thu, 17 Dec 2026
 08:23:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217142704.839675-1-jbt24@mails.tsinghua.edu.cn>
In-Reply-To: <20261217142704.839675-1-jbt24@mails.tsinghua.edu.cn>
From: Eric Dumazet <edumazet@kernel.org>
Date: Thu, 17 Dec 2026 17:23:01 +0100
X-Gmail-Original-Message-ID: <CAL4Wiiq2ScN01ypi2cZfiEWt=LCBAig32q=pOA9iiC_jWpjZCQ@mail.gmail.com>
X-Gm-Features: Aa3M54qcUSY9M3zsX-42Pht7fR4W8XouMMOdffhDBsr2VygMDwhTczCDUW2LZv0
Message-ID: <CAL4Wiiq2ScN01ypi2cZfiEWt=LCBAig32q=pOA9iiC_jWpjZCQ@mail.gmail.com>
Subject: Re: [PATCH net] net_sched: do not defer qdisc_dequeue_drop() when
 root is not running
To: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Cc: "David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
	Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, Simon Horman <horms@kernel.org>, 
	Fernando Fernandez Mancera <fmancera@suse.de>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le jeu. 17 d=C3=A9c. 2026 =C3=A0 15:27, Baiting Jiang
<jbt24@mails.tsinghua.edu.cn> a =C3=A9crit :
>
> Commit a6efc273ab82 ("net_sched: use qdisc_dequeue_drop() in cake,
> codel, fq_codel") deferred fq_codel dequeue drops via to_free, and
> commit a6bd339dbb35 ("net_sched: fix skb memory leak in deferred qdisc
> drops") gated deferral on root->flags & TCQ_F_DEQUEUE_DROPS. Both
> assumed callers execute between qdisc_run_begin() and qdisc_run_end(),
> where qdisc_run_end() drains root->to_free.
>
> fq_codel_change() violates that assumption: when shrinking limit or
> memory_limit under RTNL and sch_tree_lock(), it trims packets via
> qdisc_dequeue_internal(sch, false) -> fq_codel_dequeue() ->
> codel_dequeue() -> drop_func() -> qdisc_dequeue_drop() without
> qdisc_run_begin(). On a congested root fq_codel (including a per-TXQ
> leaf such as under mq/mqprio, where qdisc_root_sleeping(sch) =3D=3D sch),
> CoDel drops are queued on root->to_free when root is not running.
> Since only qdisc_run_end() drains to_free, those skbs stay stranded
> even across qdisc_reset() until a later qdisc_run_end(), and leak if
> the qdisc is destroyed first.
>
> Check qdisc_is_running(root) before deferring to root->to_free,
> otherwise falling back to the existing immediate kfree_skb_reason()
> path. Since TCQ_F_DEQUEUE_DROPS roots are never TCQ_F_NOLOCK, both
> qdisc_dequeue_drop() and qdisc_run_end() run under qdisc_lock(root),
> so any skb deferred while root->running is set is detached before
> root->running is cleared.
>
> Found by a formal verification tool under development, reproduced and
> tested with a local in-kernel ARCH=3Dum KUnit + KASAN test against
> unmodified net/sched code without error injection; tc-testing
> selftests were not run.
>
> Fixes: a6efc273ab82 ("net_sched: use qdisc_dequeue_drop() in cake, codel,=
 fq_codel")
> Signed-off-by: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
> ---
> AI tools assisted with the local KUnit test and polishing the commit
> message.
>
>  include/net/sch_generic.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/include/net/sch_generic.h b/include/net/sch_generic.h
> index 1acaadb3e2..07fce01706 100644
> --- a/include/net/sch_generic.h
> +++ b/include/net/sch_generic.h
> @@ -1244,7 +1244,7 @@ static inline void qdisc_dequeue_drop(struct Qdisc =
*q, struct sk_buff *skb,
>         rcu_read_lock();
>         root =3D qdisc_root_sleeping(q);
>
> -       if (root->flags & TCQ_F_DEQUEUE_DROPS) {
> +       if ((root->flags & TCQ_F_DEQUEUE_DROPS) && qdisc_is_running(root)=
) {
>                 tcf_set_qdisc_drop_reason(skb, reason);
>                 skb->next =3D root->to_free;
>                 root->to_free =3D skb;
> --
> 2.43.0
>

Thanks for the fix, this looks good to me.

The bug can be triggered from user space on an unmodified kernel, using
a tun device with IFF_BACKPRESSURE and no reader (script below).

After the qdisc and the device are deleted, SIOCOUTQ on the sending UDP
socket gives:

  before the patch: outq 99072   (43 CoDel drops * 2304 bytes of truesize)
  after the patch:  outq 0

I got the same results with fq_codel as an mq leaf. fq_codel under prio
does not leak, with or without the patch, as expected. No KASAN or
DEBUG_NET splat.

If you have to send a v2 for another reason, please mention this in the
changelog, as the KUnit test is not public. A selftest would be a nice
follow-up for net-next.

Reviewed-by: Eric Dumazet <edumazet@kernel.org>

The reproducer was written and run with the help of an AI assistant.

import fcntl, os, socket, struct, time

# IFF_TUN | IFF_NO_PI | IFF_BACKPRESSURE, nobody reads from the device
tun =3D os.open('/dev/net/tun', os.O_RDWR)
fcntl.ioctl(tun, 0x400454ca, struct.pack('16sH22x', b'tunx', 0x1081))
os.system('''ip link set tunx txqueuelen 10
ip addr add 10.9.9.1/24 dev tunx
ip link set tunx up
tc qdisc replace dev tunx root handle 1: fq_codel''')
s =3D socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
s.setsockopt(socket.SOL_SOCKET, 32, 8 << 20) # SO_SNDBUFFORCE
for i in range(200):
    s.sendto(b'x' * 1000, ('10.9.9.2', 9))
time.sleep(0.2)
os.system('''tc qdisc change dev tunx root handle 1: fq_codel \
                    limit 1 target 1us interval 1us
tc -s qdisc show dev tunx
tc qdisc del dev tunx root''')
os.close(tun)
time.sleep(1)
# SIOCOUTQ: must be 0, all skbs should have been freed
print('outq', struct.unpack('i', fcntl.ioctl(s, 0x5411, b'\0' * 4))[0])
