Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796834801;
	b=K15LqbDdB7GQnBnWcvcOhHgFrFYdIavLfcq9SC/j18xMb94TlEEbIPaeGaIqW8LL5Eok
	 Vvz+jq/4mJ1QRR5Qoc7aXMSNhb83JXueqA0YvDXMOGN9P8nhH5oVs/AW9Lfh3Wr+oVtfs
	 nTHcQZZjHy2U3i0UbIB65YHBZP0V5Hbfq9mNQSjCFZAj4tbTIFOlZuh2PlQ4WNWCEt4Cq
	 FOzXDLrZAGuEG4neyXrk7KY6KfsALtr76M8uaiQFV3BN+oXsOjjWVu7qtzPyBIt+1eCbn
	 SrsN13Ey7jLDyB7LAbR2+pJNYDvwOPyqkFLpMKjTh8f2wbUOGGeSkDnhmi8jFfi/NLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834801;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=C9bLsCvdb6W99rvIFQOVJr6S+i9JF/ZeX+oTqkPrXPI=;
	b=PO/hNoyA1SZgfV8JjOYIDNTjwvF+b3yBOhtGnKlnlSkqPuFcw/qLObfkoxanks9/x9Jk
	 mP8aL+BZjrqw/SQVq0iEs78Mv4zckKjDsUgQCFIA8rqjgqx9hpRDuW1had869inY0a3jw
	 qnIvxAv3Zz2jD4GXFXwJySOggMl8YV4MzPmX4zdvetrVAP9Oi8vPB2qGbUqT6moVOiGSK
	 poLhqQGL/3hnfc3aFs1BwntJ6RilvkY0gsSuH0b0gRqe/MnghUqVmIdcMF2BNW9W9UcH/
	 GgJ+6bVPlN0x8iUNCqUfr6siAZPNupVFvNLE5KUm5lFJ68khgNK0lzPWTbRSsp5QSHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ctvHNuwc;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ISqM7B4A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC0BF606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC0BF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ctvHNuwc;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ISqM7B4A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796834800;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=C9bLsCvdb6W99rvIFQOVJr6S+i9JF/ZeX+oTqkPrXPI=;
	b=ctvHNuwcEfVZ4qPwy7k+Od0Nre86NtMjXEBWi0mR21NY8cnX8tG13oO/W5OnOPRu/kIzMa
	Nylv2JTQUPXee1MV7rlfHX5f1jpRYza2MKqFozvl5RbBsCFKDarE+Tnmo+Lrg1it/EOWnY
	N+xKUtv/hvmM1KM31lVdDneL/kxYv+8=
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-665-8vrZVhCfNGqvlVbR-BExeA-1; Wed, 9 Dec 2026 16:46:38 +0000
X-MC-Unique: 8vrZVhCfNGqvlVbR-BExeA-1
X-Mimecast-MFC-AGG-ID: 8vrZVhCfNGqvlVbR-BExeA_1796834798
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b4f7d6b98eso795557b3.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:46:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796834798; cv=none;
        d=google.com; s=arc-20260327;
        b=HwvOqpYtSaYigOmQQF99RE+D65+ve9a4bLY69gO4CTKRhZN3/sOUiNYvLGGY4iiTF5
         EVbtO1AzhYYPnWCWaiw2IWYbCBNHeC3Nvlfjh5h7SipwyCITx1zMKoAHmSrNnFBOLyl4
         smSxfOq5mSdJEHUzQy6vf5EvxpWLF3CV1hwr6wmvegaCJlgt5rD0RyU/YmMv+Y50ouCG
         cJbHweIwpi99QX+aoMQBnawbWD4CKKumtOug2GKSw8apvGXpENnlSPbpTry+0vfoxK9j
         4uze7U1uma1K8D8UeMmGm2e67lHDjuE8F+XeXPszTKLmfLL9aWce6LEuauFo8XHPy1Lr
         MyQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C9bLsCvdb6W99rvIFQOVJr6S+i9JF/ZeX+oTqkPrXPI=;
        fh=we1+mDdeeMlfbPDKVR9jYNPJvH5HJXbZHmm3ZwI07yY=;
        b=RvvJuwifbcFW6MQM3qfulSgUy+BkT7ky0bYPAdABvMakLX7bEjj2NtdTKXeGuqwNmE
         B6gopOw/Dtxt8u7JAHYTmTmNBL4OGOQSHCB7TbA6HP51rPUJJ6ICwHcu2V1/BRDwS9fT
         W1kdzHMTr8X1T57iIx1jEZ6AmWnIZrsr4/qFknCtoD5r4BzYXhrGQhdCZFPnJlYoTRjB
         G5VW9yhdqM1Ex2g9TkjKrAXmktEN6TQQu72N8on08GdtePuGfWQkAHHNlY8+GFfYA5MQ
         pPWPxcQX7DUboxaENnqyXQ/OxedlmlX48mag2xGU2C9CFeiCixZZRYRdJAh6aMFVlJnS
         WugA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796834798; x=1797439598; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C9bLsCvdb6W99rvIFQOVJr6S+i9JF/ZeX+oTqkPrXPI=;
        b=ISqM7B4AmvRIBGTlJ2mrSCw0pORoYdSt3VKo5MXjokCuHoz10DXM3nFCDnJAZ6+/yv
         RLCupvBksqSiCMVKOi4cToBwHa9e10f3Kbv4+Y8E0IHqmvGEcuyrE6jrHzlEtaRYTccD
         c4qKOVzaX8ymmYBj5OnM9p7iaKTVbubC3C8iCZFakjvpc2dQzaOWMzCtC1H4YVUFwETf
         vSA2VXBSCPOdXXbbcAI4imgc3sotFVU3LPgL+M/uEMhAx6JBkmaza10ftB7pDDTfixJf
         8fK0+2s7HjNJqxd5qd00V83UsQ15RIfXPHzrLkaO3HFSQxWMcZ9pUUSdpfRV+ZQgaPA+
         C1KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834798; x=1797439598;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C9bLsCvdb6W99rvIFQOVJr6S+i9JF/ZeX+oTqkPrXPI=;
        b=btoWLsAVj5k8nNu1JiG39cl4vMCWK3eMTLX1d2kKN7lHKNSSE5K16aBOdounng4T7A
         nQW2VxGuivAA2ePRHjct7ocXBdBb784D1oHsCkHeWfbaSCb8ujCqSDP/1MvfguSphWrQ
         sRbvppH/CnAG5xKZvpeQDL16jIMsLnsOOL0O3jwFXsKvsq7uI6r2t0R4KV2ou6umrKeS
         a2r//gRCZ3nW+MOIn6Ah3v0Cy4CbkchK62cM7SuoX9mPqmnXCgxR0FkUApyiGEpEvCr0
         Aq5S/OQE+hiLX4OSRVZn3RmJSvoz6WoMTpqer56JyVqK0OpCGp+EPhdNv8QMJ5QeSTlI
         Z3MA==
X-Forwarded-Encrypted: i=1; AL+hErFJy5VdLyDowtDtmPWOJldCZPjE0Ma7OCtNebCBZ9bonam0IHeDE8ZcIT30yvBN6OGyvAct2Bs4oPHrbyE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fNbQmviYONWlrygFLvvSip60g3lu6JhtYkRrVgps/bGPY/BRL
	RGGTAFzfNdS+Wd09Rxve8CSOPJqBk8BVmdFyrLZEPfmINF+MuraYAal+emxSq0uuLGM0RKt7yRv
	j926YqdGxbgSH/GCMW/vwosUzgMibcG35t0Z1xB2LsjTAD3GMxufUBTTJKFDsSgwHp70ra8SEk/
	HjanuZtLoLBKKjfuoxpBi7fPWUD/W+j62cahM8nJ9t
X-Gm-Gg: AZFdTZf0KuyuXTPZGKtE4fDPRuf3FYZuVtTlNI0r1enyVAIEVkRI0koWIwhLvtaJ6uA
	6jMJUcwlKy5nMqgi+YXbtZUkQMjFe1VRKFXsiYAoRH80iu8jgbDgqNLpAlpbT067WHaS0JSs4uR
	R/OLUCCQ+7hjC+z/KooapITa1NLkG0bspmdOiW1cy3sXXU8kyWeqW4JmhGw61dCZG0HkKhVqCuo
	qKVtCDWSE8Mr5Qia/raQQ8zyv2UTe28GN6CZNPO6vGTwLYCrnconhHMtoc=
X-Received: by 2002:a05:690c:6210:b0:8b3:b779:fb2c with SMTP id 00721157ae682-8b7487335b8mr109417b3.29.1796834797614;
        Wed, 09 Dec 2026 08:46:37 -0800 (PST)
X-Received: by 2002:a05:690c:6210:b0:8b3:b779:fb2c with SMTP id
 00721157ae682-8b7487335b8mr109257b3.29.1796834797158; Wed, 09 Dec 2026
 08:46:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209164104.205631-1-eperezma@redhat.com>
In-Reply-To: <20261209164104.205631-1-eperezma@redhat.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Wed, 9 Dec 2026 17:46:00 +0100
X-Gm-Features: Aa3M54r0fK5Ajn-V3-0c06m983p1VSzAIJZ_jFwEQsPP61PiA4FM6_e31q5YQdg
Message-ID: <CAJaqyWc6deOt08sxCcXOmvXO-Xht8OxLLrkYbyZbu_cqxJZVKA@mail.gmail.com>
Subject: Re: [RFC 0/4] virtio_net: send coalescing CVQ commands without rtnl
 and allow them in VDUSE
To: mst@redhat.com
Cc: Dragos Tatulea DE <dtatulea@nvidia.com>, linux-kernel@vger.kernel.org, 
	Paolo Abeni <pabeni@redhat.com>, Yongji Xie <xieyongji@bytedance.com>, 
	netdev <netdev@vger.kernel.org>, virtualization@lists.linux.dev, 
	Jason Wang <jasowangio@gmail.com>, Maxime Coquelin <mcoqueli@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:41=E2=80=AFPM Eugenio P=C3=A9rez <eperezma@redhat.=
com> wrote:
>
> VDUSE does not accept VIRTIO_NET_F_CTRL_VQ since commit 56e71885b034
> ("vduse: Temporarily fail if control queue feature requested").
> virtio-net waits forever for the device to answer a control virtqueue
> command, often while holding rtnl_lock, so a userspace device that never
> answers could block rtnl_lock forever.
>
> This series stops holding rtnl_lock while virtio-net sends the
> notification coalescing commands, by moving virtio-net to the netdev
> instance lock, and allows VDUSE devices with VIRTIO_NET_F_CTRL_VQ when
> they only use control virtqueue features whose commands are never sent
> with rtnl_lock held.
>
> - Patch 1 converts virtio-net to ndo_set_rx_mode_async, which the core
>   requires before a driver can use the instance lock. It follows the
>   IPoIB conversion: the callback only schedules the existing rx mode
>   work.
>
> - Patch 2 protects the DIM profiles that ethtool updates with the
>   instance lock instead of rtnl_lock for drivers that use it, so
>   coalescing can run without rtnl_lock.
>
> - Patch 3 moves virtio-net to the instance lock. Interrupt coalescing,
>   ring resizing, RSS and link settings, and the ethtool GET operations,
>   no longer hold rtnl_lock. set_channels keeps it, and so do XDP,
>   features and MAC address changes, as the core still calls them with
>   rtnl_lock held.
>
> - Patch 4 allows VDUSE devices with VIRTIO_NET_F_CTRL_VQ together with
>   VIRTIO_NET_F_NOTF_COAL, VIRTIO_NET_F_VQ_NOTF_COAL and
>   VIRTIO_NET_F_GUEST_ANNOUNCE, using an allowlist so new features are
>   not allowed by mistake.
>
> The check uses an allowlist: when a device asks for
> VIRTIO_NET_F_CTRL_VQ, every feature it offers must be in the list.
> Unknown features, including future ones, are rejected, so a new
> feature that sends commands with rtnl_lock held is not allowed by
> mistake. Devices without VIRTIO_NET_F_CTRL_VQ are not affected, as
> virtio-net sends them no control virtqueue command. The check can
> become a denylist once virtio-net keeps a reliable list of the
> features that need rtnl_lock.
>
> The next step is to allow VIRTIO_NET_F_CTRL_MAC_ADDR and
> VIRTIO_NET_F_MQ. Coalescing goes first because it needs fewer changes.
>

Previous discussions about this proposal, it diverted so much that I
changed the title:
https://lore.kernel.org/lkml/20251007130622.144762-1-eperezma@redhat.com/

> RFC:
> =3D=3D=3D
> A VDUSE device offering VIRTIO_NET_F_CTRL_VQ, VIRTIO_NET_F_NOTF_COAL,
> VIRTIO_NET_F_GUEST_ANNOUNCE and VIRTIO_NET_F_STATUS can still make
> virtio-net hold rtnl_lock forever, blocking the network configuration of
> the whole system. The net core takes rtnl lock or vdpa lock and wait for
> the workqueue to finish:
>
> - ethtool -C keeps the netdev instance lock while its command is stuck.
>   Closing the device, and unregistering it when the device is removed,
>   take rtnl_lock and then the instance lock, so they wait for it with
>   rtnl_lock held.
>
> - The link announce acknowledgment is sent from the config work, and
>   the DIM work sends per queue coalescing commands. virtnet_close() waits
>   for both works with cancel_work_sync() while holding rtnl_lock, and
>   virtnet_remove() waits for the config work with flush_work() while
>   holding the global vdpa_dev_lock.
>
> These steps reproduce the issue with a VDUSE device that does not reply
> to those commands:
> - ethtool -C eth1 rx-usecs 50 & # VDUSE never replies
> - ip link set eth1 down &       # waits for the instance lock, rtnl held
> - ip link show                  # hangs
>
> Maybe we can break the device after a timeout only in these teardown
> paths?
>
> Eugenio P=C3=A9rez (4):
>   virtio_net: convert to ndo_set_rx_mode_async
>   net: protect DIM profiles with the netdev ops lock
>   virtio_net: request ops lock
>   vduse: allow the virtio-net control virtqueue for coalescing
>
>  drivers/net/virtio_net.c           | 37 ++++++++++++++++++++-------
>  drivers/vdpa/vdpa_user/vduse_dev.c | 41 +++++++++++++++++++++++++++++-
>  lib/dim/net_dim.c                  |  8 +++---
>  net/ethtool/coalesce.c             |  3 ++-
>  4 files changed, 74 insertions(+), 15 deletions(-)
>
> --
> 2.56.1
>
>
