Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452929;
	b=obt/FGyWRz5bqaucoQf+IHZMYAv0aBVto9/PecmqsGoa7N+TqPXGwsA/z0LMUWSDMlRD
	 +Ee9fUCQUUWhNVWslEXqjNWR1seOqus++gsmtaFZHcqGo93ffeC2h5rJb52sTP/gsdlQk
	 zXSgs42KCCMvrlcytC31KBINUkrC1Ea/tW8c8Z2+YEnzi/9ogCv9xXfPFFMfol+6pOWEF
	 +sJqbUQ36j/bcQb/0H2iH7KbY8f54Hmf4YRL/UbR/LXQyoYCfibmb7pFk7pHNzMLsF9iS
	 1at6FQUDLLpam0td+1C9B7RxVLJ+ITuTZe+iLjJbgumoY84HEWcl74XZLndZ0kq9xTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452929;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Lq1/6x2V/5g8c1XGq9QumZPqTuDqqyfODy/utTVUR8w=;
	b=M3sG5F+HcKmJu46COA05XUEyDL5MtrSgBdzJka9BPl1tt/nBrioI4tljB8BQRU4H2I6W
	 3jcIJYgYZZDN3YrFGgFMweSncTc9EE9bVed0HdEfXs0ySp3w+KU7benAF6Zl5RsJSa8Ns
	 iB6S2qSAhTHUAKqq+suC9ij6086EfszxwVlMPcq5LC7SVBfn7Z6Ee3kqKSD2kYOOlh39p
	 909M9VV35Gj7JHQPINrN/7MnIGcn3e3/qSQ8ZXs1Hl6kT+2yvZc82ywzSvDvKEZoet5h2
	 6b1uLsFhc31Wat/6mjOTwLgGipMWWwa8RE83dTHr9iCaX0BlwCAGdZONKepw48RhMfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AM2GitTX;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=INH4UGmW;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B64E4606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B64E4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=AM2GitTX;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=INH4UGmW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798452927;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Lq1/6x2V/5g8c1XGq9QumZPqTuDqqyfODy/utTVUR8w=;
	b=AM2GitTX4JT2Au6JlyDZKqtFXyNVlTkw3eF1h2+P7Rgt0MPZyW/5k2AFIZ2HxdPy4bGxzA
	jyNOLblVqb7ZYy1kOXkn0+Qtkz8L02+scXCr+XohI8T8+ergAC37yS5H0+6LP5wSBdV/+4
	OGVv4jfYndIK9rOonN7ubylZo66l2d0=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-543-ttOdb3-PODK6n6zA5mkO2w-1; Mon, 28 Dec 2026 10:15:25 +0000
X-MC-Unique: ttOdb3-PODK6n6zA5mkO2w-1
X-Mimecast-MFC-AGG-ID: ttOdb3-PODK6n6zA5mkO2w_1798452924
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4f144bdfd0dso2610629f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:15:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798452924; x=1799057724; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lq1/6x2V/5g8c1XGq9QumZPqTuDqqyfODy/utTVUR8w=;
        b=INH4UGmWMkf7+KbQ747eYCsaDP0h8bx5mjqGR8gdTKwRqI6j5wFvdzXYkt5yMuFBQF
         hbe1r68Nz+M/gdpmGigvCLkpTHAIJhCcDg1JFosf2MHfg7rTeH1fjfbkDflGygAPks9g
         G8voAQiU/zEds93SEIlAI1kUSGMzrLn1CisJyx2yWMjick883AUkYXiIw1DbCMn3u46a
         9V+Cw2/O54uTEeH9VufQOggAmMAgMkuDgicGTQQfS4k+JlmPXUZv3xQWEk8P40fjjASk
         0imPgBVjcRpA2b0XEMuVgE6cXMRiOgSnDNZjGKjC8ArCsnqqLwAx+PIf4Vpoiw2sy5xi
         DCvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798452924; x=1799057724;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lq1/6x2V/5g8c1XGq9QumZPqTuDqqyfODy/utTVUR8w=;
        b=suSIXhiTSFWlOQU2YyQ0LCdnujfjD8wqxW97I/rWWci9JeC0cXh1uPwM0t5IAF8x3s
         ORiKc2G6hiU6yQ23MhLI/aRqGZl5Z7MsNpVueYt4dXbK7cbRPigJUDK6ShgjFBTrb5ux
         DKdHRbs4rI05oTGhFD5hjbaCAjl9w0ROtbNNkLGGZ/sdFJ/ovugAd3aZBq49i+1VCHOO
         8YD8p1sPmVGPrznaPllhQxNl4k1H4bLsE28WYVJZ0NDaCTqFWHbE7+76YSb2eWtnTyzA
         f4KaKubLMTwGyeQRoulHnCJLkgaDeXYtKI94hGqT1mr07o0JrNpZbkw+D/VThyfUPdrn
         +OxQ==
X-Forwarded-Encrypted: i=1; AL+hErGfr/Mj1j5UPRWuchV7xZAgOnPqe7QjHgAwC2C6EYWrbvuB6t/9IVF8L1jGSpfdqxefuPN3HoDbGGuL0+I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHWO1nh4kD0wjX3EW1avgo6nHYVZRu7r30qRj1Iu8lksSsPZpm
	Tw8ep+2vZotaDwKmQTfoMqVyhWgweuvgSSVi1W4Wpzmfa1bRc1PWV7Jx4vGaE8/iJ8MPha81gcv
	/1hX5oMKD2Y2r+YRWyqYVdgpKeSzWFjlcp+S0vmT06XSNCKxE4DqWXJ8N7A1odbp5PaG1+uZfRg
	==
X-Gm-Gg: AZFdTZcWGPZRNcYHkqxRCdUAfAyWxVNvw5htJ4/DstBICCK+1JHxoEH3+iIoV+CHJqS
	sr2maUu+xGtW0Eme5XBAGGVxGexnt/W3u65oVXvX6af7hnHeCfJCDWkow8d7tPWIikkDySQuIFn
	mC+PqcOFwaI4NWG8AAHaPYTObzWNk1BQkukj5qv8aULJ1RFD+BIK494XpLQtxNRLIbEbxMGlzXy
	UK5CoH0frU0qNj8CiBSC9mn9vosGZXIcpulYSuo99iTlGghYFE8S/YHF3VS3ENCKWiFxowgY6Ip
	QE/Z/XIKBpFSbjxnspddb7yPvJM/B4hpb/BJI54vwl6G8jyivNnpPa1AVFmgOIua3MdguqrO5E/
	UhUmTwr4qFT1LROA7iHKjBY0Kbs2eMnKVxZjg9GyuYNclDZhLdu4vBA==
X-Received: by 2002:a05:600d:82c5:b0:4bd:d328:8371 with SMTP id 5b1f17b1804b1-4bdd328864fmr272586235e9.9.1798452924216;
        Mon, 28 Dec 2026 02:15:24 -0800 (PST)
X-Received: by 2002:a05:600d:82c5:b0:4bd:d328:8371 with SMTP id 5b1f17b1804b1-4bdd328864fmr272585775e9.9.1798452923555;
        Mon, 28 Dec 2026 02:15:23 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm747141455e9.13.2026.12.28.02.15.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:15:22 -0800 (PST)
Date: Mon, 28 Dec 2026 05:15:19 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Guikun Yang <yangguikun19@qq.com>
Cc: kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] vhost/net: initialize the whole negotiated RX vnet header
Message-ID: <20261228051338-mutt-send-email-mst@kernel.org>
References: <tencent_803981983647D9F9444561A4227F138C600A@qq.com>
 <20261023080824-mutt-send-email-mst@kernel.org>
 <20261024101101.71420-vhost-yangguikun19@qq.com>
 <20261024150815.36216-vhost-yangguikun19@qq.com>
 <tencent_4528029FEDA8E7D49AEFE291032742538F07@qq.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_4528029FEDA8E7D49AEFE291032742538F07@qq.com>

On Sat, Oct 24, 2026 at 03:33:19PM +0800, Guikun Yang wrote:
> First, a correction to my previous message: the AF_PACKET injection in
> that run never actually worked.  I took the "ifindex" from the ifreq
> returned by TUNSETIFF, but TUNSETIFF fills in ifr_flags there (the
> values 4098/20482 I printed were BROADCAST|MULTICAST|VNET_HDR flag
> bits), so every sendto failed with ENODEV and no packet was ever
> injected.  The all-0xAA buffer in that run only shows that no packet
> was processed at all, and the "payload starts at offset 24" claim was
> wrong.  Sorry for the noise.
> 
> I fixed the injection (SIOCGIFINDEX by name) and re-ran both
> configurations on 7.3.0-rc7 with a 64-byte broadcast frame injected on
> the tap.  With IFF_VNET_HDR enabled (plus TUNSETVNETHDRSZ(24)) the
> result is worse than stale bytes: the packet is consumed from the tun
> queue and then silently discarded, so the guest sees nothing at all:
> 
>   tunnel mode (no IFF_VNET_HDR), sendto 64 bytes ok:
> 	hdr: 00 00 00 00 00 00 00 00 00 00 01 00
> 	     aa aa aa aa aa aa aa aa aa aa aa aa   <- stale 12..23
> 	     ff ff ff ff ff ff 02 02 ...           <- our frame at 24
> 
>   tunnel-vnet-hdr mode (IFF_VNET_HDR | TUNSETVNETHDRSZ(24)),
>   same 64-byte sendto ok:
> 	hdr: aa aa aa aa ... (all 32 bytes untouched)
> 
> The guest buffer is never touched in the second run.  The packet was
> read out of the tun queue and then dropped.
> 
> The reason is a peek/read size disagreement:
> 
>   - peek_head_len() returns head->len, i.e. the raw skb->len.  The tun
>     vnet header is not in the skb; tun_put_user() adds vnet_hdr_sz
>     bytes at read time.
>   - With VHOST_NET_F_VIRTIO_NET_HDR negotiated, sock_hlen = 0, so
>     handle_rx() computes sock_len = peek = skb->len (64) and calls
>     recvmsg(sock, &msg, 64, ...) with a msg_iter sized for
>     vhost_len = 64 + vhost_hlen(24) = 88.
>   - tun_do_read() delivers skb->len + vnet_hdr_sz = 64 + 24 = 88 bytes
>     and returns 88.
>   - handle_rx() then sees err (88) != sock_len (64) and takes the
>     "Discarded rx packet" path: vhost_discard_vq_desc() rolls back the
>     descriptor, but the skb has already been dequeued from the tun
>     receive queue.  The frame is gone.
> 
> So for a tun backend, the three combinations are:
> 
>   VHOST_NET_F_VIRTIO_NET_HDR | IFF_VNET_HDR | result
>   ---------------------------+--------------+--------------------------
>   off                        | on           | ok (classic: tun header
>                              |              | passed through)
>   on                         | off          | header written by vhost,
>                              |              | bytes 12..23 stale (the
>                              |              | patch under discussion)
>   on                         | on           | every packet consumed and
>                              |              | dropped, guest RX blackout
> 
> VHOST_NET_F_VIRTIO_NET_HDR means "vhost supplies the header, the socket
> data has none", so it is only consistent with a backend whose
> vnet_hdr_sz is 0.  When the backend has vnet_hdr_sz > 0 the peek and
> the read disagree and handle_rx() eats every frame.
> 
> Given that, I don't think disabling "vhost + !IFF_VNET_HDR" is the
> right fix: that is exactly the combination VHOST_NET_F_VIRTIO_NET_HDR
> is for, and it works apart from the 12 stale bytes my patch addresses.
> The combination that is plainly broken is "vhost supplies the header"
> together with a backend that supplies one (IFF_VNET_HDR set), which
> today results in a silent total RX blackout.
> 
> So I'd suggest one of:
> 
>   1. Reject VHOST_NET_F_VIRTIO_NET_HDR (or refuse the backend attach)
>      when the backend's vnet_hdr_sz is nonzero, so both broken
>      combinations become impossible; keep my patch for the stale bytes
>      in the remaining valid combination.  The backend header size could
>      be queried at attach time the same way TUNSETIFF-derived sockets
>      are handled today.

Seems preferable since 2 will make us support more weird configs
we never supported, and once we start we can't stop, right?

>   2. Keep all combinations and fix both symptoms: my patch for the
>      stale bytes, plus making the peek path account for the backend
>      header so peek and read agree.
> 
> Happy to test whichever you prefer.
> 
> Best,
> Guikun Yang
