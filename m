Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796976036;
	b=FPLfrHqccR1WsevYfPBIdgZoaRqlrjzhwW/zT82up2cdFTlArCfxOlHD91ym1U0F9rq6
	 OuWR3a1LDzeXxnt76IqYigKxs7wV34EL9n0BbMRtA+4VLzI32Xwy4kD4qW5VYnmz6Pcm5
	 rw7EaEcH6ikxo15DII9pl2h+Eioac+Q9ypMbQSswOK9MtcO1ePytIcrAMN+jri+Tt+UOT
	 onMdQSQy4eX+J+BGg0WTgLMDMYo69AI0k2usVqfZPh2j2pjoHoaZEvV5aWVTok4WYq6wQ
	 b9XhzHZSCr0tQoC3axNM9iLbpvTyYvXXBFDkadQI7NL9MtSb/u8YAVNGkRCjw1J9BHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796976036;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=dn0gpnb3cTmH4m+xJ+c4oF+WvTIvk42WlwrplLBLM4Q=;
	b=M4FdJOHhcisD0RBjMZW7sCagbN0aljsssHSBlCWFRr8C8Gh8dvdzjZnu9uh02ioA6/T/
	 VdUWwHFJqpBhEN2+Dhmo2Uw4gMfmoDiykoDcaZGD5CdYZIxpuWzNQw9blvQTEgUizNtgZ
	 4GMhckk/fpv5YReXtxZjWw9A67a2Zh2K4A5/gjB/XsbZQkR3rO8NWOXNgU3Uuxy37BsU6
	 dw+Q2q5BD6/UAOWCsG2hTMbEscXr8lQwMxTxUQU4gtbpOc3VpT0MxugN1LkDgSyhVnV+p
	 vXM1W7EtN8F6ERDx1CexirYVhGlVFVxowYfmvF0ys+pDNruCsmg5vHhx6z+wG+5Btqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N43gnOSU;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qYBHRpqv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D9FF606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D9FF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=N43gnOSU;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qYBHRpqv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796976034;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dn0gpnb3cTmH4m+xJ+c4oF+WvTIvk42WlwrplLBLM4Q=;
	b=N43gnOSUU6JkellS4KZnls2/coPF85uU7RZ2EY7MbezenDgEVQFDv3ts419gawSCXMdvcw
	aOmjx2+QruVjv1SQS0FraXAS6oDEUzFE3978JhYRuEcCerNSfaVlXOjbUYBSyURbySMoBB
	bA0iqajv6z1EgojpvgkOcZhOJ/ekj/w=
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com
 [209.85.128.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-437-WjjInVxaPx2oKxmUlPJIQg-1; Fri, 11 Dec 2026 08:00:33 +0000
X-MC-Unique: WjjInVxaPx2oKxmUlPJIQg-1
X-Mimecast-MFC-AGG-ID: WjjInVxaPx2oKxmUlPJIQg_1796976032
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b74e885da7so10741917b3.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:00:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796976032; cv=none;
        d=google.com; s=arc-20260327;
        b=AQe8rC37cuFQfvtI22mnx/AcSYuZPjfxHMwaWWqDAqWh45aCljjN/AQrJYWO8FQRiM
         58DCHN40HiQIJx93fqceTMyc4C4CfnGYtlvgvds1fBkOjyC7vHuP+7FFLRYayo3JzugK
         QkWkchaT/J+Ld0sIo1UGHKXJP8f6lFrB1MgmvreT0SOGy7It1gvma1xCyzCBUlg+gMnO
         cOy5plguC0UZxUgEAijoDrCxZfg7mMbElbUjipVwznNWpQSzHtxlTnxR4Zn6eu5CFERu
         AtN/q091MXdj7gQi7IgJuQ2cOvuJuqM7cC5AEcsrI4oURW36dp2nf1ImUlb/Nnn3viX2
         N6WQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dn0gpnb3cTmH4m+xJ+c4oF+WvTIvk42WlwrplLBLM4Q=;
        fh=kzgfSTg2yGSwwUWpwXoI29lwJx9C4SqEgOo3FYSysP4=;
        b=njkb9yoxvart+qDHWW0e9ZbkD8uKnXAP8FXC2d+M34DsLPOd/+JHy3Yki6mKWgP8ur
         0DI+YMwGCqjSSqgbeRjwW3u7onuW3BhKQzbhxjitrkcKEQyAhp/Z/BpCHGeNlaKo0SOH
         pOI12U2OamK8bN0eL3DIGXVqPpN1JNF9sCiqOstNkPSPs4D8a/Os/D++sXJmJ029JDVY
         YdaalfG9E99iqine1yA+fTCR8FTCCOe8kVhbB5gmSJ/14Cqa+Qq0ElfKCnDyOzrqA85O
         34OcdGybQPNuFLEjyBy4eUVWRVVkEEa8bmpzf57GxMGybPVGlXk0GMrLaQvxfY9if9Ip
         O4XA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796976032; x=1797580832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dn0gpnb3cTmH4m+xJ+c4oF+WvTIvk42WlwrplLBLM4Q=;
        b=qYBHRpqv61O2au5jXD6rffiRYKDUxrnZ1E7wJHGp4tWFqFknq7bxX6xdk3II/4HzL5
         LED1d0yd2ssR3BoCam1OkfHMz15BEbWF3VkU40AWVGZKMeNpHT7gIKH0P8aqhic3+4+4
         BUgOURUqIId6Py5UedIJM9mZhObLPr74QMhFQwUNW5LtjDKNMMt7gI/W0B9Vw9Yxrx1U
         cChgEb3tmmS1vmBcaFp3f24rMINcQYnFfgEbgdZhWzmD1YSAIMRUgNWq1zpwUcAJu9Gc
         XUVZEBenuYCcAc+eVMU+9QLc9bgbk3AKnO75gXRh7NnAKvwiJhiHjvSrSQ9QjZ8obb0x
         Qlkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796976032; x=1797580832;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dn0gpnb3cTmH4m+xJ+c4oF+WvTIvk42WlwrplLBLM4Q=;
        b=qEhiNRoIw3Laz5r9IvuqJq8e6b+uqzsfaoOdiUlYIJxGxHg8dYMLDjDVVGE+6UADJp
         tG1dBMUepZb3Eg8tijVFBlc+vW9un1Vi1zGdmhJCblbbKMzrqOFhQnWa4/asQqAk01mo
         DR+rrVcuTy6VSGe3S5Op/A7NWUwhu3yQN9d6o1MRS/XnJGzKRJRFl1kjVBn9vZGNX4I/
         +a+N4hUCxJt3BddLcFgYmq3qKHezbL3LwPuf4pYsdqC3sHZjh3t+Y+C1GdcjrVgDhX93
         yAUz4YFKtxGCgPu7ORQHzA2QQstaiy/1gbFnx/Cgrk+aYuoFRnNNrd7xSNc8zzopJk4k
         Gxyw==
X-Forwarded-Encrypted: i=1; AL+hErGquwtTmppQJt1ejBWimMGOq4yVnX3WHKE6KJuh7ItBDDbRWMX/tFfCYFzn/5jjmYqjKdFNOWImvAXEPiY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IwSBMGaNSn3zU4r7iCrQEYw9RnZyumw0mUbr6PianbjkTWLcH
	Gw37wr9aVYaeH4kyGuFAPnO1qmuIE908R4t7PMsorNzdVTgvaE+LK/I40Ru2tBwtjYBWUnpw2UC
	GQJDl8GYPGn89I92sedyB2F9czUeOSAAvVTcLBb2Fw9GPUlrND4tcHSpxVSwNEW9Hes1Aar9YdF
	h5cZ41RXM9d7BdicIuzW3apWhrHakMUc5deimhhU2M
X-Gm-Gg: AZFdTZc5T7wat9n64n60Enm6eUrdlREz84sdotUqXQlJcNevPqToEOhVLOPobPd2HKG
	A7Gq9dkoASlwYzIeKzB1bUuEr5egFN/M8jbl1h1HeAH8Vs7QNPUMwNJ/k236Vjgni6+7VyNHd+p
	fmmS7DUXyFmUOdD8sOTKdmqFOyzV7ttxNdBcC6kOLJohCW7GpdPAST1eBzt/DQmC8WJEl2rS1HV
	QZB4yW2acc9tCM1eQvRqaOdH4NE6+K6DGCq+GyTkJr0oTimvVtemVQcXOU=
X-Received: by 2002:a05:690c:16:b0:890:c0ab:2303 with SMTP id 00721157ae682-8b75ea73675mr9831767b3.21.1796976032414;
        Fri, 11 Dec 2026 00:00:32 -0800 (PST)
X-Received: by 2002:a05:690c:16:b0:890:c0ab:2303 with SMTP id
 00721157ae682-8b75ea73675mr9831617b3.21.1796976031858; Fri, 11 Dec 2026
 00:00:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com>
In-Reply-To: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Fri, 11 Dec 2026 08:59:55 +0100
X-Gm-Features: Aa3M54o093NB3JmelhXFXp6Nf-9_ibEdttJzd_gd2lh5UAkJls5iYATVbgNduf0
Message-ID: <CAJaqyWfr1V21vrDMvur3sLeum=Jp7V87fikLAreGsJN-rveXcw@mail.gmail.com>
Subject: Re: [PATCH net 0/2] virtio_net: restore the receive filters on resume
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Haishuang Yan
<yanhaishuang@cmss.chinamobile.com> wrote:
>
> A virtio_net interface can lose traffic after suspend/resume: the reset
> puts the MAC address back to the default and empties the VLAN filter
> table, and the driver doesn't set them again. Patch 1 restores the MAC
> address, patch 2 the VLAN table.
>
> Tested with s2idle on arm64 (TCG) and with S3 and hibernation on x86
> (KVM), KASAN and lockdep on. Unicast ARP replies after resume, the same
> in all three:
>
>                             before   after
>   new MAC, untagged          0/5      5/5
>   default MAC, VLAN 100      0/5      5/5
>   new MAC, VLAN 100          0/5      5/5
>
> With vhost-net the device state is lost too, but packets bypass QEMU's
> filter, so none are dropped. The virtio_net selftest passes.
>
> The issues were found with the help of an AI coding assistant.
>

Good catch! It seems suspend is not used very often :).

virtio-net needs to restore a lot of other features then: rx mode,
guest offloads, coalescing... Do you want to also send a patch for
them?

> Haishuang Yan (2):
>   virtio_net: restore the MAC address on resume
>   virtio_net: restore the VLAN filter table on resume
>
>  drivers/net/virtio_net.c | 76 ++++++++++++++++++++++++++--------------
>  1 file changed, 50 insertions(+), 26 deletions(-)
>
>
> base-commit: acd9eeed81f734009a5ef96724962f300a8ec525
> --
> 2.43.0
>
>
>
