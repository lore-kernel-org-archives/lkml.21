Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797341508;
	b=h6QWpku04xf+Em8a9LOJoxbh3EXRSJuuQeQ6ykt45LDMeJASwz7LEXaZb/DHRFDW8k8A
	 Dn6iwZhoP9EhoNrPRuh7Z9LckZC/wC13IYQrdfg5mljxcThWSmMgylGeulzQKqA5KWvij
	 S+XPPnOiS+/bIEFpacuTwaXGqQROWSLPSBr9//5juZWGP5zPEezS3WJDWaSfZ7zccMT5Z
	 6x0CRcgnGdbLucFY0r824IXyw11elQQphPqKOb0Vf2m12ZGhgPRecljcWbpIpMSjJ56+c
	 3EqSDVp3UGsQcDIr1Gw8/huOILGSVr+UDi7W8OsElmFBlZ1QDazxvIntIcdPPtkAphw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tDWFQVYQikk+lntDxCewa0zNiG+luQdTSB3E6At/dJo=;
	b=MReSTpP5Wd6QSFTTCJiCg5LmoVZm6CIsNhfRp7gkximWxF1II3j5Q3PynpXXZ+L53LGP
	 2luIqm/C8barQL+E1k63MtbbytuEU1VsrRGe5a1dCdNZafZoKp3x+RMFixvET1EsSLAzc
	 86QwOrXXwQByKObSRJdsclykX0L2eFW+etxuer9Vq/HZGNBUfs2ApleIs7IETAudE9Ve6
	 H7xjdulZH4gWyEBAYxKh/WXHoDcUgp8G37zawNh/pREzF4Sk3DkB8tgmaVRQfbydgEx/O
	 8kE9Pid/3dxtz0rN9uH3oMMnb3L3jhZdzFyP0sqFbFLP1BZNkmXtstI7PcMAK1piGmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJ9KLFyH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC08F606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:31:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC08F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJ9KLFyH
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5365f9a04c5so7523021cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:31:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797341507; cv=none;
        d=google.com; s=arc-20260327;
        b=ZAKxyPShIQOKF5/WFqu+1ZRcMI4H1ozobJdeLjSf1/Lg3UWmSaAl9VBx++94SNACti
         Mf9j1ofokxe/5pCSW/fvD7V1FkLamAPYznWO6sgOG8aFT0cUUCK39YonqrJTJ2M/78WR
         AhJY8piHT1y9dXSmhAEgMytE8HeyMwmTKMRNYDlEqzvAACSa63zBsF0sZfOkxSZ/gJCu
         KG28WPkztrT30Zsp/Cy948Pa7vuxzTBpGfmoCSGzEf+j6ZqFompVGp8PAqIeeGKnFewB
         bksVF07eGxsCVFR/J0/z/aAbCj+fwDnk74aAl2lRMXXKf+MFHR9Q43YuwcXGSJOxkTuL
         xjdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tDWFQVYQikk+lntDxCewa0zNiG+luQdTSB3E6At/dJo=;
        fh=TdBk09Th1WK+jSG9vp3VhVRuPIYmMwR6g0hJrC5YnWc=;
        b=VOnDwNqTe0Kow3GXuhdUUg2eZb2qzrwg4czOIpzjrC7YOn1R0yozRR8PfkThAudg6a
         SZ83866vLWtecunh4qcosX951jXMIxLOgxGye11jOgKCg4sQV9tWJceajFvwcMxIZoCb
         fkJgg8CMvI0JufxnPT9ib3Jr5naeBnv+6w10B7epHpE42U8DStehNhgN79fMMXmRlCE0
         SY6eQ4G9pzpIvdHf/Pn0ySys8o50arf+IboKibFSAIea2X2azHLVy5Wg9eGAe+mG/Ulo
         X9JETXAAVpdTibf/xjCiG4CaBsE6AQ48FCtF9NopEmiX6Wal00lDYCtXWxbUYltWnqE1
         6tBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797341506; x=1797946306; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tDWFQVYQikk+lntDxCewa0zNiG+luQdTSB3E6At/dJo=;
        b=TJ9KLFyHyTs0i5yazu887o4x8tsxBkCxFP7zKwZ0BBWtK88zfLHFuBUCjL0E/pNkh7
         8LrSovoHdFGeoHHwjs/K1AmIlyZjIoy04ZEBv6Hu/pxIjQdKSJvZ6M+VZjaDQ5XNbA6X
         /6+XCMuZx8gA2AYv3PvZJtAEqUbV0irELcWCfSgKBwoJj5ABOV1rcKNny58OJ0KLKWFQ
         t4KE/4oOEurE0hjEbpu3F3SIbAhfy0ULoxkhMrET8Omj5/tVdEk25+tS8sSb4MdbW01i
         Sho420nw6XmqiG3N2qe1ouDPLGtdeqEgasKXW3yXx+C+srUWw6ZtzW7z+h4o01nZvzvn
         w1iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341506; x=1797946306;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tDWFQVYQikk+lntDxCewa0zNiG+luQdTSB3E6At/dJo=;
        b=A4OBYkiPg6epOT99caSjO7PAOLIJrWzGW7SUnkPrkwGqXtK/29PYWdz+6CRWu1CTB1
         CjVpMgDF0HTEpisYbV/mBIqJ7PR7WaUmgHX3h5gag0kd6/giE6WrQVld90zW+/OnXYok
         fpLUn+ELcMhPbsTLNbnXYDgq+dPDBganmgeqdVwMwxmRGlI8B0DUH7x3TGMLyiKPITHn
         5Imr8+IhW3bSIACJyWXc9aH15Gs0E+kDcZP+AdsVulXIoiGo7iMsXJwhFXMJPD2HCA3l
         7Qu/3mtOzoGeeg1zGxjdpn4u6ENQOmXRA5adgapEWLbyUE+cj/w4M8dYLynt00oPgPmC
         zliQ==
X-Forwarded-Encrypted: i=1; AL+hErEZalKMjvx3cru2nW6RM80P5WlfA3evcs7DfmWugrOjODwzrQE4P8C9U+hOHWIaOU4lqb9prh/Xf7Uc8NY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHifAT2yXztxS5c8nmHuCTFMIbWFjE5hJDAQ35jBiYKNrcrcQ8J
	kFbfN/HKGs7FsMq270/hJKw3U1IlPXGTjQxgM+Qg3pSibZ/uHUtl50SZlFhKFW4vrqANE9Zjr44
	euXbWW4qojrqU8GsAaUzSTa7tnDF+SWg=
X-Gm-Gg: AZFdTZcOsSowAba7H7FzWvR1ta3F03b6skWyVrY6UIb0hUWNMUHLn5QOKOcLgwoS9+d
	0C3l0RHtXzGXftSFLnuf4H/BdBXvqtWUUKo/psnnD6+TXena0LuL+ppGW/UEFGFAvYpo+KfbB+E
	w3TIJvx/BwHbQT2ExvI5ArzPTk+taw7B8BOg1ZHshD+Ehui+UkPS3vu0b980BucFiWEPuRYZlcr
	vQYhhC2b0D+RVyx4uuVE2lqiBbwaK3RB61Nwc2GSS9CefDdu/OZCDY/AJKZdYiRFJSqEEybkAxs
	J/PqKLW8ekW1Yf+F1e/t3UPMJJx6Hg5ubpgg+Er2Ipj8Xe+0o+Twj3XTdxiatyidM3Bpx0Yamad
	tiK7vva1dlvqA6Bjh0z3fBHBlsZwq8dYeT9AyRlZtap5aoDChXjeAVAUHDQ==
X-Received: by 2002:ac8:6549:0:b0:536:e29:e774 with SMTP id
 d75a77b69052e-55eab5fcb1fmr171719981cf.77.1797341504605; Tue, 15 Dec 2026
 05:31:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211025655.17892-4-physicalmtea@gmail.com> <179731547525.3136.9935476033637926237@kernel.org>
In-Reply-To: <179731547525.3136.9935476033637926237@kernel.org>
From: Jia Jia <physicalmtea@gmail.com>
Date: Tue, 15 Dec 2026 21:31:07 +0800
X-Gm-Features: Aa3M54rml-_ZNZGQHJp_xJZiBdcQgY6uQG9HOBXcm91GccA7Sl9C0_cTx1WE930
Message-ID: <CAJwVaMJ3coybfYQq09ZdL67Mn0LCAx=BtpL+aGyBywcpvODBSQ@mail.gmail.com>
Subject: Re: [PATCH net-next v9 3/3] vsock/virtio: amortize RX socket locking
 for stream packets
To: netdev-bot+sashiko@kernel.org
Cc: sgarzare@redhat.com, bobbyeshleman@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, xuanzhuo@linux.alibaba.com, 
	stefanha@redhat.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	virtualization@lists.linux.dev, kvm@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] virtio_transport_rx_work() (net/vmw_vsock/virtio_transport.c)
>   now keeps lock_sock() on an established STREAM socket for up to=E2=80=
=A6
> - [Medium] When virtio_transport_rx_work() reaches the 64-packet cap, it
>   calls release_sock(batch_sk) and then, on the next iteration, takes=E2=
=80=A6
> - [Low] When the connected lookup misses,
>   virtio_transport_recv_pkt_batch() runs the same lookup twice.
>
> --
>
> vsock/virtio: amortize RX socket locking for stream packets
>
> With this commit, the guest virtio-vsock RX worker keeps the connected
> lookup reference and lock_sock() on an established STREAM socket across a
> run of up to 64 RW packets for the same flow. The batch ends on a flow
> change, non-RW traffic, a socket state change, or the 64-packet cap. A
> connected lookup miss falls back to virtio_transport_recv_pkt().
>
> > diff --git a/net/vmw_vsock/virtio_transport.c b/net/vmw_vsock/virtio_tr=
ansport.c
> > index 4f9aa9c4c3aa5..a21579c4d2650 100644
> > --- a/net/vmw_vsock/virtio_transport.c
> > +++ b/net/vmw_vsock/virtio_transport.c
> > @@ -22,6 +22,12 @@
> >  #include <linux/mutex.h>
> >  #include <net/af_vsock.h>
> >
> > +/*
> > + * Bound the number of packets processed while an RX worker owns a soc=
ket
> > + * lock. The 64-packet policy uses VHOST_NET_BATCH as a reference.
> > + */
> > +#define VIRTIO_VSOCK_RX_BATCH_MAX    64
>
> [Severity: Medium]
>
> How does this interact with the af_vsock paths that take lock_sock(sk) on
> the same socket?
>

Those paths use the same socket lock, so they can wait longer while
the RX worker processes a batch. That's the trade-off for fewer
lookups and lock/unlock calls.

The ping-pong results in the cover letter show no noticeable mean
RTT regression at 64B, 256B and 4K. These tests cover request/response
latency; they don't measure waiter latency under sustained RX load.

> Before this patch, virtio_transport_recv_pkt() took and dropped the socke=
t
> lock once per packet. Now each of these can wait for a whole batch instea=
d
> of one packet:
>
> - the connectible branch of vsock_poll()
> - vsock_connectible_sendmsg()
> - __vsock_connectible_recvmsg()
> - vsock_connectible_wait_data(), when it takes the lock again after a
>   wakeup
> - shutdown, setsockopt, getname and release
>
> VIRTIO_VSOCK_DEFAULT_RX_BUF_SIZE is SKB_WITH_OVERHEAD(1024 * 4), so 64
> packets is about 237 KB. VSOCK_DEFAULT_BUFFER_SIZE is 256 KB.
>
> One batch can therefore queue almost a full receive buffer, and fire its
> sk_data_ready() wakeups, while the woken reader is still blocked in
> lock_sock(). Credit updates driven by the reader's dequeue are delayed by
> the same amount.
>
> The commit message only covers cheaper lookup and lock/unlock. Could it
> also describe this trade-off? Latency, request/response, bidirectional or
> poll()-based results would help, since the vsock_perf poll()+read()
> receiver was replaced with a custom blocking recv() receiver.
>
> The commit message also has this table:
>
>     Fixed-syscall stress test
>     (receiver recv() size =3D sender write size; Gbit/s):
>
> At 64K it shows:
>
>            recv() calls (baseline/series): 50990/33103
>
> 2G/64K is 32768, so the series reader gets almost full-size reads. The
> recv() count is not fixed for payloads of 4K and above.
>
> Could part of the reported gain come from the reader being held off longe=
r
> and reading larger chunks, rather than only from cheaper lookup and
> locking?
>

At 4K-64K, larger reads and fewer recv() calls can contribute to the
end-to-end gain. At 64B-1K, however, both baseline and series make
1,048,577 recv() calls in the AB/BA benchmark while throughput still
increases by 91%-129%. A full batch of 64 same-flow packets needs one
connected lookup and one lock_sock()/release_sock() pair instead of 64,
so the gain is not just from fewer recv() calls.

> [ ... ]
>
> > @@ -685,11 +694,45 @@ static void virtio_transport_rx_work(struct work_=
struct *work)
>
> [ ... ]
>
> > +                     prev_batch_sk =3D batch_sk;
> > +                     if (!virtio_transport_recv_pkt_batch(&virtio_tran=
sport,
> > +                                                          skb, NULL,
> > +                                                          &batch_sk)) =
{
> > +                             batch_pkts =3D 0;
> > +                             continue;
> > +                     }
> > +
> > +                     if (batch_sk !=3D prev_batch_sk)
> > +                             batch_pkts =3D 0;
> > +
> > +                     if (++batch_pkts >=3D VIRTIO_VSOCK_RX_BATCH_MAX) =
{
> > +                             release_sock(batch_sk);
> > +                             sock_put(batch_sk);
> > +                             batch_sk =3D NULL;
> > +                             batch_pkts =3D 0;
> > +                     }
>
> [Severity: Medium]
>
> Does this cap actually let a waiting task take the socket lock?
>

The 64-packet cap bounds each uninterrupted lock hold, but it does not
guarantee handoff to a waiter; lock_sock() provides no such guarantee in
the per-packet path either. Keeping the socket locked across a batch
avoids repeated lookups and lock/unlock calls, at the cost of fewer
opportunities for other socket users to acquire the lock. Each RX worker
invocation is still bounded by the posted RX buffers, since refill only
happens at out:.

> After release_sock() here, the next loop iteration runs only these steps
> before virtio_transport_recv_pkt_batch() calls lock_sock(sk) on the same
> socket again:
>
> - virtqueue_get_buf()
> - the length checks
> - virtio_transport_deliver_tap_pkt()
> - vsock_find_connected_socket_net()
>
> lock_sock() does not hand ownership to a waiter. A task woken by
> release_sock() still has to be scheduled and recheck ownership:
>
> net/core/sock.c:__lock_sock() {
>         for (;;) {
>                 prepare_to_wait_exclusive(&sk->sk_lock.wq, &wait,
>                                         TASK_UNINTERRUPTIBLE);
>                 spin_unlock_bh(&sk->sk_lock.slock);
>                 schedule();
>                 spin_lock_bh(&sk->sk_lock.slock);
>                 if (!sock_owned_by_user(sk))
>                         break;
>         }
>         ...
> }
>
> If the RX worker already owns the lock again, the waiter goes back to
> sleep. The gap lasts about one packet's processing time, which is often
> shorter than a cross-vCPU wakeup. The loop has no cond_resched() and no
> waitqueue_active(&sk->sk_lock.wq) check.
>
> Before this patch, a waiter got this window after every packet.
>
> Can a blocked recvmsg(), close()/shutdown(), setsockopt(), or vsock
> delayed work such as close_work or connect_work now be kept out until
> rx_work finishes? That happens when the virtqueue is empty, the flow
> changes, or a non-RW packet arrives.
>
> The wait is bounded by the RX buffers posted at entry, because refill onl=
y
> happens at the out label. Even so, it can be much longer than the
> 64-packet ownership interval the commit message describes.
>
> [ ... ]
>
> > diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/vi=
rtio_transport_common.c
> > index bebf63115b263..8764405c07c4b 100644
> > --- a/net/vmw_vsock/virtio_transport_common.c
> > +++ b/net/vmw_vsock/virtio_transport_common.c
>
> [ ... ]
>
> > @@ -1912,6 +1923,72 @@ void virtio_transport_recv_pkt(struct virtio_tra=
nsport *t,
>
> [ ... ]
>
> > +     if (!sk) {
> > +             sk =3D vsock_find_connected_socket_net(&src, &dst, net);
> > +             if (!sk)
> > +                     goto recv_pkt;
> > +
> > +             if (sk->sk_type !=3D SOCK_STREAM) {
> > +                     sock_put(sk);
> > +                     goto recv_pkt;
> > +             }
>
> [ ... ]
>
> > +recv_pkt:
> > +     virtio_transport_recv_pkt(t, skb, net);
> > +     return false;
> > +}
>
> [Severity: Low]
>
> When the connected lookup misses, or finds a socket that is not
> SOCK_STREAM, does this run the same lookup twice?
>
> virtio_transport_recv_pkt_batch()
>   vsock_find_connected_socket_net()      <- takes vsock_table_lock, misse=
s
>   virtio_transport_recv_pkt()
>     virtio_transport_find_socket()
>       vsock_find_connected_socket_net()  <- same src/dst again
>       vsock_find_bound_socket_net()
>
> So every RW/STREAM packet without a connected match takes vsock_table_loc=
k
> twice. Examples are packets for a flow that was just closed, which get an
> RST reply, and type mismatches.
>
> The commit message says a miss "falls back to the existing receive path"
> but does not mention the repeated lookup. Could the fallback skip the
> connected lookup that was already done, or could the commit message note
> it?
>

The fallback repeats the connected lookup on a miss or a
socket-type mismatch. Packets matching an active batch reuse the
socket without another table lookup.

I'd keep the existing receive path as the fallback rather than add
a parameter to virtio_transport_recv_pkt() just to skip this lookup.

> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261211025655.17892-1-physicalmtea%40gmail.com
