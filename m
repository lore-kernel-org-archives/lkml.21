Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235329;
	b=IgOgFwaN86c8p4WPGhnKfxqRvwoUiRO6+V9UUNfmSRs3pLiU+bpCrIps2M7A1x+GASeB
	 e7kOEhtjiGJ5DqUV3xJtxmjTQJSiFLw1eKTHZ6WEbzSVChTqvrm41BohMRy92FTFfMiZU
	 Yk5WexctpWmOOgOHfeLN4x2oyvMUVA9wLx4zGXxH+W/W6z/cSdX57Tse+vY/PltkHETUR
	 ODTPzZ1O33l5tU/T4uyC+bJgW+xr+1VGvmG5GQB8fIqcgSAP87CoJl++TBK55qaVmVGsu
	 f1esfm9k/0ba+gz6WknWjHKAqdhM3b94+E/1GO79NDQTmB27pZZvF83yzyUqvCPy7EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235329;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xQrZic0oP2deQLOq4Lpl0nIWjZeG9bAA9scKYMX/7zg=;
	b=XSi/DXs9uQ6UoyC9Iy/aSF8mKBn5Bi44YF64nUz8RYTWq+5XLJVapRXHfnzanC3T3OOl
	 LzbBqmq4UIWdIUTK0RK+Bsj1go6A0+PB1O41uZMAu9WDwSa6zl8x4YLDa7bnPXyRnshO/
	 kdvgoPet56LJWQ4ORmL3bXhf5CPMB2YiJ2oglro/HADnTwwFFza9oQB//erAc+xUl/02w
	 zoam1UIFmkdttsENWqYsbhnm/xtEgr9G9YqBoARDGsZ7bpR35SpPC8+C0HVc0NoHnJ57A
	 2Hjtz1vbha054VqVGD5uO9o6GeWra+8plxxPRJaIh5prUZ8Y4hE9BCmbkvEJ8BY7wuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EKrF7CZr;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TV4s11c2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C39A9606A681
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:15:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C39A9606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EKrF7CZr;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TV4s11c2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796235327;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xQrZic0oP2deQLOq4Lpl0nIWjZeG9bAA9scKYMX/7zg=;
	b=EKrF7CZrmNxYRa0dBlMvWRCHYeWY4JOAL2+a53tx8JW4YosrGFtbcOes5fp7ee73jvnyci
	krUtWLx0smLz/t8KH93uPvGyTD3FplOWPPYOaguS322zPqSH+UZKzEr5hIV8AzATlNe0WQ
	vGJnLclYiI/Gouj2pjmOm47YEjgg/BE=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-158-1QXUzBaOMPqtuSbq80PkMA-1; Wed, 2 Dec 2026 18:15:24 +0000
X-MC-Unique: 1QXUzBaOMPqtuSbq80PkMA-1
X-Mimecast-MFC-AGG-ID: 1QXUzBaOMPqtuSbq80PkMA_1796235323
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a35e1d2dddso108780295e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:15:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796235323; x=1796840123; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xQrZic0oP2deQLOq4Lpl0nIWjZeG9bAA9scKYMX/7zg=;
        b=TV4s11c2DW1h77mKoIYQvlOXhrsM8QaMt2YKhBd4Mg+DasQz8Ycyc2JOPgulBPH3Ww
         EcQMPScp4vDPAV0X65kDiVL8fbLgLCo/j6zAkhSAk7a4DQnsGzFLZ93FgeC/uWQ977va
         pxydi45W0wLVoBLsKlqIUnRTghxwK1PwwLWqc5rn01fXjDBbl38N7bqLMZK1hK29QvsR
         Zi/C61z3Mw3q4Ez8nRWYIy8ye6Z0IqAy1YPMC8NrC5rgGAfEmUVyWtHT3l1g2Ac6i8e6
         nscO6shH5Pu+D0+nJVWiNGey14Te32k6VYv2Pf+eMM6EGYSA0JPXRMhjVE90GdJI5IfL
         pBKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235323; x=1796840123;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xQrZic0oP2deQLOq4Lpl0nIWjZeG9bAA9scKYMX/7zg=;
        b=u+ezYJitt/YlljWBSNPX9A4KycRMzZzsbFYi2a6G1n1SUEJ0TO1egUlfwYf9HUF50B
         uZeBciSVpyrSCcMHD22J3L6bkMCYGoJa/Aq0JSPbjWYhgKzzK9Y1vfyOxH7b8PSyzlVj
         i7HT/au2z5wxO8RKOoU5lJrtaIMCobOxQotru0X3ayL6FO0JNXrsdmr3MNwHM2iJeLa0
         pnDE8akH98nXeUpBy42H7eham0BhfxBBRO+MqyK7LvpUYQ8LBlncDC6tr6GOSs8ztsp7
         9FkoBfDqJYwQD4hcUqmgfWjcESbHWb+nEWJ8a3AHZs4gAPNy7kAjxTz+BdqQRCyrVC2R
         TVTA==
X-Forwarded-Encrypted: i=1; AL+hErF2kf/lHYSg2oJOZJuxDEUD/4XEZitb1z/qvSX3Z2y6N43jGGBQaqo481gvE+NXVrKxwpeEt6XXJp25ghw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lVZ2EBTN2NSIxVb0ZNN4KIWRqylpwAL8FFKqm6AsXjKd8GYw/
	g0YooSoEcUezz09yVWpBCLsfxPhbqzNAu/XOzXQpaY3IUyBkaP+odJxjgj5C/9tcB1uJ1zk5erI
	rOS9DBifAXlwW2UmcUbqEa9PjmxISEjxzj/1NADM5x3TvH6zDO1XOq0uIxQP8kSDkgw==
X-Gm-Gg: AZFdTZc6JMt0SFWf/iVM59LFyHz3JXhcj0LX7eCFb5SF0XFyibV3OkY9dNgy+byzx1J
	HZoqBlydiRpvIyD6eX4OWAI6F+cz5xMzuDwt3rsF7s2yAauhBPoYg/CFyQcHy8xzTdWq2sxZvkU
	0Ba1T3mPFzii4ln1EyQJkyTfRYnyCaRECjtzSOEvP2P4rh02lISq6t4Eo7mg9qxTVF6e65cmlF1
	ChguGjUzfjuJ8ep72UwB9ZIIX34aFzYHZVG/xO4pEW4SDyLF1rP4IFUJ05LI8xkhMVaQr+QTFCm
	I6iQQOg5aDooeFusoDB6UDBhSHK3HnX8HuitjT6Od3Cf3gxYCQG3bxlaNLVDJeDUe+G5f//LR5O
	mLWf7Zht0lHTK+rojGVl/sgjZw26WEOz7oRfMHhhqLpOhItKFTVQkDp9cwarMI3ToVGMrTjPNns
	X/7dEKXF+AzfZM8g==
X-Received: by 2002:a05:600c:a09:b0:4a2:1a:a129 with SMTP id 5b1f17b1804b1-4bb88829115mr859953915e9.35.1796235323069;
        Wed, 02 Dec 2026 10:15:23 -0800 (PST)
X-Received: by 2002:a05:600c:a09:b0:4a2:1a:a129 with SMTP id 5b1f17b1804b1-4bb88829115mr859953395e9.35.1796235322550;
        Wed, 02 Dec 2026 10:15:22 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ceb834dfc5sm646625f8f.40.2026.12.02.10.15.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:15:20 -0800 (PST)
Date: Wed, 2 Dec 2026 19:15:14 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Bobby Eshleman <bobbyeshleman@meta.com>
Cc: "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Stefan Hajnoczi <stefanha@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, Shuah Khan <shuah@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Donald Hunter <donald.hunter@gmail.com>, 
	Eric Dumazet <edumazet@kernel.org>, George Zhang <georgezhang@vmware.com>, 
	Andy King <acking@vmware.com>, Dmitry Torokhov <dtor@vmware.com>, 
	Willem de Bruijn <willemb@google.com>, virtualization@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, sargun@sargun.me, jlinbox@meta.com, 
	Bobby Eshleman <bobbyeshleman@gmail.com>
Subject: Re: [PATCH net-next v8 0/7] vsock: assign the guest vsock device to
 a network namespace
Message-ID: <axBfZ6dAEoqFJVBY@sgarzare-redhat>
References: <20261130-vsock-guest-ns-v8-0-5fff852d325b@meta.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261130-vsock-guest-ns-v8-0-5fff852d325b@meta.com>

On Mon, Nov 30, 2026 at 05:06:48PM -0800, Bobby Eshleman wrote:
>vsock network namespaces let a host put each VM in a namespace of its
>own. A guest has no equivalent yet. It has a single G2H device that
>cannot be assigned to a network namespace.
>
>This series lets a guest move that device into a network namespace. A
>new generic netlink family, "vsock", supports the command
>VSOCK_CMD_DEV_NETNS_SET which assigns the device to the namespace given
>by fd or PID, or else to the namespace the request was sent from. The
>namespace's existing ns_mode then decides who may use it: a "global"
>namespace shares the device with every other global namespace, and a
>"local" namespace keeps the host connection to itself. The device starts
>out in the initial namespace, so until the command is issued global
>namespaces see no change, and local namespaces still cannot use it.
>There is no explicit unassign as assigning the device back to the
>initial namespace is equivalent.
>
>The command requires CAP_NET_ADMIN in the initial user namespace, so
>that an unprivileged user namespace cannot claim the device.
>
>Connections that can no longer reach the device after a move are reset,
>so that a namespace which has lost access cannot keep using a socket it
>opened while it still had access. They are reset the same way as when
>the device is removed, so to the old namespace a move looks like an
>unplug. The assignment holds a reference on the namespace, so deleting
>that namespace does not move the device; only another assignment does.
>
>Because a move looks like an unplug, swept sockets share two known
>issues with unplug and replug: connect() can fail with ECONNRESET and
>leave the socket SS_CONNECTED, and shutdown() and credit updates can
>still be sent once the device is reachable again. These will be
>addressed in a separate series.
>
>A socket swept while connect() sleeps hits the same connect() vs reset
>race as on unplug, which is fixed separately in net. This series builds
>and applies without it:
>https://lore.kernel.org/all/20261117-vsock-connect-close-v2-1-db5388323770@meta.com/
>
>Transports opt in through a new netns_assign_allow flag. Only
>virtio-vsock sets it here, because it is the only guest transport
>that I am able to test against.
>
>Based off of Stefano's original series:
>https://lore.kernel.org/all/20200116172428.311437-1-sgarzare@redhat.com/
>
>Suggested-by: Stefano Garzarella <sgarzare@redhat.com>
>Link: https://lore.kernel.org/all/20200427142518.uwssa6dtasrp3bfc@steredhat/
>Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
>---
>Changes in v8:
>- When the device moves to a netns that can no longer reach it, model
>  the behavior after a device unplug instead of a peer RST. This
>  simplifies the code by reusing vsock_for_each_connected_socket() and
>  dropping the lock_sock() sweep, vsock_g2h_assign_mutex and the
>  SOCK_DONE/peer_shutdown/TCP_CLOSING juggling
>- Drop cancel_pkt() of swept sockets, so purged skbs no longer leave
>  vvs->bytes_unsent elevated (Sashiko)
>- Swept sockets now behave as after an unplug: recv() returns -ENOTCONN
>  rather than EOF, and SIOCINQ may report bytes that recv() can no longer
>  read (fixing that requires recvmsg() to drain regardless of socket
>  state)
>- Fix stale comments
>- Rebased to latest net-next, the tap netns fix is now merged
>- Link to v7: https://lore.kernel.org/r/20261117-vsock-guest-ns-v7-0-7e522ea9dd9b@meta.com
>

Aaaaa, I tried spending time today to review this, but I failed, sorry 
:-(

FYI I'll be travelling till Dec 8, so on Dec 9 this will be my 
priority.

Sorry about that!
Stefano
