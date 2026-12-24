Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798137972;
	b=C45EtnpNHwyVqgSZuyqOcgVwfLJVz1mFIq+QUEKc9HWUh8K7nL3z214LMIDDq/L4d8rc
	 yAd84lo7NVLXZBk8zl5U1+rbQpDjh4N/Uj+D7fbf8M7RZD1exrg4AA+3klgTPo3ovVsM9
	 rkFVZSQdZr0nxLHqGDtvddYBLkyFF3vS9LNaVgVI1ByD0aqIR8hUscbIZU8vxWb8HTsws
	 xdtpW8B4qBB3DlZIGKkdcZ8j/EcjZlATC2TofiHoQO/epLkRx9PXz78NuPQD+TibNh75H
	 elMCJYGtknBK7S0woufZu2YviIompoJ+UjPNwOWnpUsYyl4N9w6gawL4eC4spu8iOSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wnDlLe6ZRqjVtKVN9yvRIX4RPtv4uYw+MCH50YqEdqA=;
	b=tT496O3zruQGYlRdIqovUyBRONcKknZRVbWSxt3adx3r9+aQe1wAMiJ0MgnBs6zDQIwS
	 CAyb6QXUEKqW7v2ktWSWKIW9AihKLZEXrayxvc2jYY69KFQRPOv5dI3CkIIQsz+/LjNf6
	 RTiq0qtumbt8Lx2yWZaVV7Yxj+m6NHzVpLTmllN8aeAE6u6CrEjKONpNssoGhkqo+g/6R
	 168TMSTcbxJz+UNfej5w1I++b9SChKiqYZn8lCcxMQ1wt0+yBLAPEJoPyg+RT2duyFvvd
	 w2k5L2L2C8HyJiWGHj0Qg74mpQ1+wq1V5pzvnZF4738AUz+ciKW/qLzTsf5XOlIw+Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=Bqe67bbB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9A65606A324
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9A65606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=Bqe67bbB
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f743644693so18992025ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:46:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798137971; cv=none;
        d=google.com; s=arc-20260327;
        b=O+rntE4dMCbfaHO74zZVCua9Zm164Q0j8NvC4WZY/2ixqanfieDwjiiUDinw1Xzidj
         oHq42f0bZcmbRDVNTSC6R4d8ncif9IX79FHoU1b8morq3iiGsYVpoiPguAOOzF8fSlJB
         V/yWklAB92Vp4QHqd4wr7H+1W7C838DnIfTb+pfpA23QGxjBR5bzEHDiqUouityxSG9A
         mbhyJbVe/VjLSRzR3Qyr3fnZeW4lRUPY8usOcWNC9zFXVpI0F/yheyThbSOzATrO31tn
         pSCXTvfklH4MbQ28cBimN5+GP81Z4YAEDF6Y0AhHc+/d3i03MIN6ZjsG4t2LoA2T7svj
         1u0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wnDlLe6ZRqjVtKVN9yvRIX4RPtv4uYw+MCH50YqEdqA=;
        fh=Rmc0BU3JcBXfycZuo0uapbwkNhPbNEgHbEgHWVdD1m0=;
        b=iN264af33H/rn/pCKsfH5PbFTCLvJmuqCCqOTc8Hpf0AZ+j1KZJJYNp3byw7f3VcYI
         PJfzOWNLoXZB/qsQUpJCB068QKn/L6dEU3AtFgvNqXIt4+w2dRGWbL+FMIHjxnwEED/8
         aT6J4hXq3H7uPcJrhf7GR8SJUveXx0m9YsSAk9Nl7fmfvU8lYmhlUGEpbU3M3LMB6bk6
         L5DAvI7NKJ7I9X2dRlqAUIUdRalMVTQn0cKigcHzP6TGMtxsVDkBny11H4GGVkWq52rv
         Mjg77s7tSqXfKHvcXJiQJdny+8F+zcdAcrXZvv7Y/q7yDeI3gSdheCXchRuKtHnmMako
         WwlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798137971; x=1798742771; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wnDlLe6ZRqjVtKVN9yvRIX4RPtv4uYw+MCH50YqEdqA=;
        b=Bqe67bbBuCom3LOL3pzxeOBhy3gdIr+/QA92q3N4iKWibeaBkB2OArt5yiNZRk/i4T
         SQv18TdDpsntI4FPzW2oj+48XScVgnY8f+N7/m+1OSQ1Zjqt81kX/t0cgdzs2gwUqMmq
         /T/UwSdkO+pyeorXFuRcYVNYm+WLJrD2UWTevLxqsLaZG8AnTxDut+WeTOVhBaTp7KIY
         t8p8099XjU2rFV0ECycc7yFm9k4BYlU14B8xPMI9mbIu4Q971QCWiARezwuu6ihjFqxQ
         J0uYNOrDH+WRcdUp9qF6C1dFAWx7Nuaou2kly9MiN39Sq/Q24YBjFt8dbUhy9IggtrlD
         NZ3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137971; x=1798742771;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wnDlLe6ZRqjVtKVN9yvRIX4RPtv4uYw+MCH50YqEdqA=;
        b=ow20sPXdE9PUtrueElUZWlXm2LittnXd6tfy1GtEkOckbC9+LDGha/rT7ySADvJG3o
         dy6EL/pMGJmYEnVQFc9kr7mLi6ePYsyrHCE91z4+YBRznqBxeaRAKCPhb5QrZuZ+K2TR
         WBd7/SZf9d7hO13u9Ix57PNPoJzZmzqvRLZcCB68qVx6PV/B6SU8igoQ9OuapJNaCQqq
         h8n0efW/ef69wlo+f7FtN3I4/w0Jv/NtdqUZoRXZcG4Nd5K+Z8R8+q9zLKRqtSuCnEGu
         FoebKonGdWlk+Nrgyto+KaDYB76C48PUoMrKj8EPehRAGZChRC7jS7aMakN8y8jiruCl
         SgOQ==
X-Forwarded-Encrypted: i=1; AL+hErFC15cc2RQK8UpweEfSPOeEMLdpMxzzoCQEQs4Z4BNR6GVNTELzP8CU80ZHcPdC0r0QG6MKPJtKpgiGy8o=@vger.kernel.org
X-Gm-Message-State: AB4q+uELc3+IO3+FDcocbSir5u6SytUANazctc4hOtDIExLUxs//gTQ1
	e+/HHEM7pBgjt91sz2pm6bqjMiV83DvTxMoia3k/mFzLFFG08R5Ayn57w70N5wZ1qZ95d34ZeAd
	NT1ApbmXxaIK0A6WlTsJeYP5Dt8y+lzshezyzD10g
X-Gm-Gg: AZFdTZdEg7W5imxdvQUr4sBb6MXOQwkcHvdUamE5yNc1xGImnuZU5T6eB+2odfxQd/e
	KTU/Exw0LqB0yER0GusMYdoZ+p4CtlNr29Fqc7qu7RMrQQs4Tx1RywD4rJN1qcDVLkzsLqx3zrh
	31PoRx7CJcQ6ZGSns4qBJ2uuoYtJ4EBhicNTkaBTTutNrSBLaP6QxKTkMKon2nK46iALRC8iauw
	n35FkQL3LZtqH3bUMa+QfiHXi8rXZop7oehHwAfjJ7eRXSeqYjoOrQaHz8N58HhyqBzDJi6hNCX
	PgKTb7kp3e3ca3pafpbCLdw6Z8aq4NSxNrs8gA+D42FGGIr/kASKAc9Gn9cEP1gzDXJ4jn719XQ
	NB45vxpA/9DabymQD/UggOsqWuNnAksjPHYYIdRHiue4KgYwvhPRPm0RAlayQoR0oyRvzYBxlbn
	vo0pdjAsuuZBrx
X-Received: by 2002:a17:902:dacd:b0:2ef:fcd8:df75 with SMTP id
 d9443c01a7336-2f772328222mr97456975ad.36.1798137971037; Thu, 24 Dec 2026
 10:46:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223190548.3010183-1-xmei5@asu.edu> <20261224041346-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261224041346-mutt-send-email-mst@kernel.org>
From: Xiang Mei <xmei5@asu.edu>
Date: Thu, 24 Dec 2026 11:45:59 -0700
X-Gm-Features: Aa3M54pN1IS6E2eLIgnlQj088JnKOnrXcYqsnQCYANB94CMzhcL5xmP5Hne6p7Q
Message-ID: <CAPpSM+ThfbCPiZFvXdugsHKX7H63uZA=EtYXuQN=0pPAwF8gOg@mail.gmail.com>
Subject: Re: [PATCH net] net: virtio: fix out-of-bounds read in virtio_net_hdr_tnl_to_skb()
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Jason Wang <jasowangio@gmail.com>, =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, netdev@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
	co+f9eeccae9ffdde11@bugs.sh, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 2:16=E2=80=AFAM Michael S. Tsirkin <mst@redhat.com>=
 wrote:
>
> On Wed, Dec 23, 2026 at 12:05:48PM -0700, Xiang Mei wrote:
> > inner_nh is never bounded against the frame directly.  It is bounded
> > through inner_th, which it must not exceed, and inner_th is csum_start,
> > which __virtio_net_hdr_to_skb() -> skb_partial_csum_set() checks agains=
t
> > skb_headlen().
> >
> > That chain breaks because the two ends read csum_start in different byt=
e
> > orders: here with the caller's @little_endian, but the parsing below is
> > called with a hard-coded little_endian =3D true.  On a big-endian tun
> > device the two differ, nothing constrains inner_nh, and
> >
> >       iphdr =3D (struct iphdr *)(skb->data + inner_nh);
> >
> > reads up to ~64K past skb->data.
> >
> > The tunnel offsets beside csum_start in the same header are __le16, and
> > the UDP tunnel GSO features are above bit 63, so a legacy mixed-endian
> > virtio device cannot negotiate them in the first place.  Little endian =
is
> > the only consistent reading here.
> >
> >   BUG: KASAN: slab-out-of-bounds in virtio_net_hdr_tnl_to_skb (include/=
linux/virtio_net.h:518)
> >   Read of size 1 at addr ffff8880218a3ec0 by task exploit/198
> >   CPU: 1 UID: 1000 PID: 198 Comm: exploit Not tainted 7.4.0-rc5 #32
> >   Call Trace:
> >    dump_stack_lvl (lib/dump_stack.c:94)
> >    print_report (mm/kasan/report.c:378)
> >    kasan_report (mm/kasan/report.c:595)
> >    virtio_net_hdr_tnl_to_skb (include/linux/virtio_net.h:518)
> >    tun_get_user (drivers/net/tun_vnet.h:203 drivers/net/tun.c:1972)
> >    tun_chr_write_iter (drivers/net/tun.c:2143)
> >    vfs_write (fs/read_write.c:667)
> >    ksys_write (fs/read_write.c:719)
> >    do_syscall_64 (arch/x86/entry/syscall_64.c:89)
> >    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
> >   The buggy address is located 7872 bytes to the right of
> >    allocated 8192-byte region [ffff8880218a0000, ffff8880218a2000)
> >
> > Cc: stable@vger.kernel.org
> > Fixes: a2fb4bc4e2a6 ("net: implement virtio helpers to handle UDP GSO t=
unneling.")
> > Reported-by: co+f9eeccae9ffdde11@bugs.sh
> > Signed-off-by: Xiang Mei <xmei5@asu.edu>
>
> Right, this was in my patchset too but then I lost it.
>
> I feel my commit log is more readable without claudisms
> such as "that chain breaks", feel free to reuse
> if you need to repost, but it's no biggie.
>
Thanks for the review, and sorry I missed your earlier patch on lore
addressing the same issue. I'll reuse your commit message if a
revision is needed.

Xiang


>
> Acked-by: Michael S. Tsirkin <mst@redhat.com>
>
> > ---
> >  include/linux/virtio_net.h | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> > index fc9667176f23..3135dae031a4 100644
> > --- a/include/linux/virtio_net.h
> > +++ b/include/linux/virtio_net.h
> > @@ -490,7 +490,7 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
> >       inner_l3min =3D virtio_l3min(inner_isv6);
> >       outer_l3min =3D ETH_HLEN + virtio_l3min(outer_isv6);
> >
> > -     inner_th =3D __virtio16_to_cpu(little_endian, hdr->csum_start);
> > +     inner_th =3D __virtio16_to_cpu(true, hdr->csum_start);
> >       inner_nh =3D le16_to_cpu(vhdr->inner_nh_offset);
> >       outer_th =3D le16_to_cpu(vhdr->outer_th_offset);
> >       if (outer_th < outer_l3min ||
> > --
> > 2.43.0
> >
