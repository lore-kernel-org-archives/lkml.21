Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617019;
	b=OjGx19p1JTksj4KJJCD9ngSvtjklB1SD9uizDzcNPDdeE+hqIiy623eH3W3fmD8yQY37
	 LpxM6IIoqL8mo/ASE7FizlOFxqkM+BRO3CoxbnAwIfs8o1N9LK4L8Ck2pInEk5WORuBcC
	 krKRdn6nRTTLoQdaszcqWMUStSCYslQl7my0WxCDgVk2DH5BLZg2ZQL8ZMCMKBAFHjKjy
	 FdyW3lmrRGEt8XPTSDtx7pKes3u189UVfm+K3CvHh48vyFXU/Bm7r+wDHFfsu4tIEFRdb
	 vyOFpzZXsJE4q55tJ8jge+aw1HHrYFKfLC5gc6KQBsx2C75iTO0hM5gBUUCggHch59w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=5DDo3hWN6gDwLyMALPXiRH1FJl0konvh+0dMfup6TKo=;
	b=MjEKdQ5Smf6m51Ho7PCMt8MDjP3eZ4CJesMCSBnNk9DreA/S3ujW8FGF/pfqKpAdpWhz
	 7CsCYjQse8TJYcfmXp+m48PPCUS97g5WNiZzu5Hykbxvq6zh4MVjeL1/93FeSrm6i+azh
	 ekFtXw6eZ7HwooKa9oXh3Q/25QnWY17iGQ+LUTeUrh/S6ymlaWv17envnuQdzserAYITn
	 0EleoA3HEPCaumf5MNdbSi0i2ysOvFKkiGUDUU2YUHd0aHqUDOTdSD8hAIRMDyWFBAcGl
	 Uv/w93p1hn6hv/MBsYCS4yPYDcZ1JhP6bZF5ZqdRUO/oMDRj8qo8usIiogVeoXPWGXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kpmt5Jvo;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B77606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2B77606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kpmt5Jvo
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b4d26094beso20520137b3.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617018; x=1798221818; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5DDo3hWN6gDwLyMALPXiRH1FJl0konvh+0dMfup6TKo=;
        b=Kpmt5JvoOqhPwRznQvMxt7EeXsB92NjOs/YOIRnLN7B6gW5ds+pf3yYi+kSqFaBkEM
         DvneABsZcXr8MQAdGwbVX9ii5igU5MZkcRVfS4LXTDHjqjPqDou4A6YBoE1J/xWiILb4
         lTdg3NJPjL+lKmq6sSieJQ/6meo5TiGjk9WkR3ZAfGHCV9JqRc2dyGZXEB9KraiNq6P6
         UeTdeeAwWvRajhQv+NeMiouTvmG9GyW9jcuJ27dLLNpetrQULBmk4dDBx85abnfO29kF
         v7I8c8GY6jEDCv9Kx8U9dRFoMR6zVIGNAMlUmWi1d1ms4mry+/p95iqeN5+ltXbQRxMC
         05lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617018; x=1798221818;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5DDo3hWN6gDwLyMALPXiRH1FJl0konvh+0dMfup6TKo=;
        b=s9j/dtoTgyE4E9lmNp9k5aQLiX4QXJwBXs0kIxS4og/cBWbixrXtM2kNfMFnKzh/Kj
         D/GWurW7btX5u+xkQTzVUQYxpbfESLGihlkcsFIdgf93H6e9H69GZcuWigkB7h7BdQV2
         2gZsrzU75B1D80nhCH3kDttK0m2JUBYkJfw0EzXGi/ik3aX6JQk95QMlEotAoJi9avIF
         NB8zkrZlSgQiGjNVmTQ42SgIC4jpCRX1b90P4kkk4F7luVjCkHuO6CMfa73S3aWKRa9p
         R8VU+Y8SlF2va90dM0ZmmB8hkBWwA94BniX2Dfzvyq0RwqYu/gzRAE1c5vr+zxFItMjR
         7vWA==
X-Forwarded-Encrypted: i=1; AL+hErGOGcTHd3ZF8MgqcJMqotZcioI1DhnyK6Qpock6rlwmxy/4C2j/JLtZ9qh7TytqisFY59VgQ5HL2OxRrrw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9ZrG7xmHKVO0YM8YNFpgAZYR3lRp0PwwfT/N59sqxKKsR75QM
	hFvPfcR3f6Q4zFgB29mbLzByOrcriOXewi5cvvIyMEMFMwdDmRP7E5zk
X-Gm-Gg: AZFdTZe2iAuzTviY0gcC8A7rx1tEgB4pF4FNP4kZU+jXwulVIsKpPP9l3pJy/3BF9iE
	+JCpg0ha6wq3MoCzgF4S5Cqp6gQVaRzKu6O2lNTUS7KqUAouZY4XIHArU+Q02fEfTjPIgm3SQtG
	BnEsu7jFmT9M56Es1Wug5Ek6Pv7pYaUJmNAVphlsgUao5uRDZwrko/X5hIrxhTHlXndiZWCXwgG
	XWbEbt3xW0iSZJTXITJXNn+ZKriw12soPkA6AuYgqW326SX6iGGFink9g/2nWvj9klAqHmzVuoW
	qnOfRsVCezfqMZXafpSkEcG6R7riWvtIrNaoxOFmnH6SyEInoCrPPaNgx06nUOdWUzBpoJZlIK9
	FiHVTGwAs+eLO0Sw51bN0nqp6ptauou0Cvy8WKfDo3819sZEEGqSWzSC7T/b92UNuJoNWmLC9zg
	SCWr28OdGev+R4AcjHXcoJFburP2nwiFVfOLDSjWAbmH4t+Wo0FAsfNUsGHgONsK9VMlcMEWncS
	iZHPd8vP26JGm/Ki0C/GAOcJKy+nZ7sUqkTBsstEv5yUDnz5mZfWCZGvHGxIZoI2N9t5tJP2Hha
	ImpEaCtkQYPyanO/LLqa05bQk1mE8dN/JUg2cLIxCeJfbkEh
X-Received: by 2002:a05:690c:e687:20b0:8b4:f326:c4ba with SMTP id 00721157ae682-8b7d86ae108mr20049797b3.9.1797617017227;
        Fri, 18 Dec 2026 10:03:37 -0800 (PST)
Received: from localhost ([2a03:2880:ff:43::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3d17sm76373486d6.11.2026.12.18.10.03.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:03:36 -0800 (PST)
Date: Fri, 18 Dec 2026 10:03:35 -0800
From: Bobby Eshleman <bobbyeshleman@gmail.com>
To: Stefano Garzarella <sgarzare@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Shuah Khan <shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
	Donald Hunter <donald.hunter@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	George Zhang <georgezhang@vmware.com>,
	Andy King <acking@vmware.com>, Dmitry Torokhov <dtor@vmware.com>,
	Willem de Bruijn <willemb@google.com>
Cc: virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	kvm@vger.kernel.org, linux-kselftest@vger.kernel.org,
	sargun@sargun.me, jlinbox@meta.com
Subject: Re: [PATCH net-next v9 0/7] vsock: assign the guest vsock device to
 a network namespace
Message-ID: <ayV1d0rVxDGi1LX/@devvm29614.prn0.facebook.com>
References: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>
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
In-Reply-To: <20261214-vsock-guest-ns-v9-0-6b4dce2b822a@meta.com>

On Mon, Dec 14, 2026 at 07:20:54PM -0800, Bobby Eshleman wrote:
> vsock network namespaces let a host put each VM in a namespace of its
> own. A guest has no equivalent yet. It has a single G2H device that
> cannot be assigned to a network namespace.
> 
> This series lets a guest move that device into a network namespace. A
> new generic netlink family, "vsock", supports the command
> VSOCK_CMD_DEV_NETNS_SET which assigns the device to the namespace given
> by fd or PID, or else to the namespace the request was sent from. The
> namespace's existing ns_mode then decides who may use it: a "global"
> namespace shares the device with every other global namespace, and a
> "local" namespace keeps the host connection to itself. The device starts
> out in the initial namespace, so until the command is issued global
> namespaces see no change, and local namespaces still cannot use it.
> There is no explicit unassign as assigning the device back to the
> initial namespace is equivalent.
> 
> The command requires CAP_NET_ADMIN in the initial user namespace, so
> that an unprivileged user namespace cannot claim the device.
> 
> Connections that can no longer reach the device after a move are reset,
> so that a namespace which has lost access cannot keep using a socket it
> opened while it still had access. They are reset the same way as when
> the device is removed, so to the old namespace a move looks like an
> unplug. The assignment holds a reference on the namespace, so deleting
> that namespace does not move the device; only another assignment does.
> 
> Because a move looks like an unplug, swept sockets share two known
> issues with unplug and replug: connect() can fail with ECONNRESET and
> leave the socket SS_CONNECTED, and shutdown() and credit updates can
> still be sent once the device is reachable again. These will be
> addressed in a separate series.
> 
> A socket swept while connect() sleeps hits the same connect() vs reset
> race as on unplug, which is fixed separately in net. This series builds
> and applies without it:
> https://lore.kernel.org/all/20261117-vsock-connect-close-v2-1-db5388323770@meta.com/
> 
> Transports opt in through a new netns_assign_allow flag. Only
> virtio-vsock sets it here, because it is the only guest transport
> that I am able to test against.
> 
> Based off of Stefano's original series:
> https://lore.kernel.org/all/20200116172428.311437-1-sgarzare@redhat.com/
> 
> Suggested-by: Stefano Garzarella <sgarzare@redhat.com>
> Link: https://lore.kernel.org/all/20200427142518.uwssa6dtasrp3bfc@steredhat/
> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
> ---

[...]

@Stefano, @Michal: do you want to give this version a look or do you
want me to send out v10 with the Sashiko changes?

The only kernel change in v10 will be the tap device net (pick
sock_net() for tx, the device's net for rx).

The rest is other odds and ends in vmtest.sh.

Best,
Bobby
