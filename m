Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796985404;
	b=l1vYgPuhkwy3VpezIFNWVWsBP+MCnXzVCvvMuqRSGQ+B0wj6umu6meZmZWPS1qdsx+9G
	 XQgJdAMzhfGyGK+LX2ME9X12QWIgWRGVqH/mqRew3S7PAzvwTgvFSydKNlTJIMAyIJsdC
	 E3htK02fCN4q/1YwvkuCmNHGbsN3ZYr2BR86VadRISPkvdZOOnV7YMT6UNmpM/EFh+JYs
	 2H+8z3a2xfZeGCjJEGUrRQ47+7NUhzzGAHfjrI/zPmv+0BSk+k5zlkt8cMtMVTOoBeMW3
	 8od6g2cKCCs14wRJJb605P6RARMDvAinWvDjBKE3++4qQb+izfSRLvtunLTKt4qRcWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985404;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=EQULw37NnRfkQHHlDeM9uCKHoBaARP911OJTIdbZv0o=;
	b=Y0MirWFJUHO+fmNhuSxQkYoFnwolJXA4+X7nJ3n1PFDYHOWYJnHadEWHEZOTGa+2hSsX
	 HofvzaXDmw6VbHJrEeg/xvsLxS5tZWXAVCIO5slcLi2rAfThskVQ0XooRHQwGw2NEldpO
	 KzuN/EyqTaSEedm/FTT/yemrM/uhHNXSL5KrAJSVStKJTPcaY48BO9k9STEl2Rrxef+mI
	 wIjCvN4fuBufZ+/X8yentiSAYhgJOhPFOUiciuAaSA6KgxA+fQxiw93zsNUMqqCbWu+H6
	 FZc78zUrQ8dIkNkoK/0rGFEi6Y/aKhiwh/9q7AT+M/qtu0CZPc7FCpwtuGgQ+KaXKCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ilIiXf5n;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NC8jX4Gk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A211B606A334
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A211B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ilIiXf5n;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NC8jX4Gk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796985402;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EQULw37NnRfkQHHlDeM9uCKHoBaARP911OJTIdbZv0o=;
	b=ilIiXf5ndA93gjQ8TPyu21FI1b2CYDrxF+Wy7yrFi/0GBfFlyCD/Lg8d6SyhfDVZatfFLI
	JAtGZ13755qojOSIpw2UVidUIgrB5LLMpOj78vDny5sBkKWLbM35QHN8m5UfP9eSrgoZ4i
	EfDxQBDMvVeaCnzDnSO7dS8byCl/lUc=
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com
 [74.125.224.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-605-9UwrPUyyM-G2ol63X76zLw-1; Fri, 11 Dec 2026 10:36:41 +0000
X-MC-Unique: 9UwrPUyyM-G2ol63X76zLw-1
X-Mimecast-MFC-AGG-ID: 9UwrPUyyM-G2ol63X76zLw_1796985400
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-6804f3f6628so1209326d50.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:36:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796985400; cv=none;
        d=google.com; s=arc-20260327;
        b=JrNsbzI83jBKcnf/0qkG2HkMHwFsGp9Ucs6Xan5oAmGJQ/0SWhyj5t+rmEtALKRmJK
         xshe1lmo/SbuEtKirVvBuBjcdVSGztnVNyp4U/yDYaEWTJatTatDpzgKFm9Tx1fd5uup
         MyTPOBcCJbiPhT8Ziso9/WUjFz1Mgn+mfdsKtg/Wpywdf4xp3i8mFfVO7WHHLXBHn4Ue
         SIBTgUW1hbUp9Eg0xhnlALft40GKVcgNEO11GHHSL6oYDw/v7cYaognPzFMPqASB4AqZ
         uKgL8k/HhC5IMdcnIufjAnAgCJagCNZdwOAMYBDx8gm0zipuw3eswrGpQh+0gjvNNO/V
         539Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EQULw37NnRfkQHHlDeM9uCKHoBaARP911OJTIdbZv0o=;
        fh=UHCGD7MelZf6OVmgArxipDBhYEE6CkCuRWeHTuIaTig=;
        b=c3WObfZVa4iBNIcMMdkwpx7g6UuYs96HIg8PlpHiytnAibOV5lZDJtpFqXU72tcVYv
         jvW90q2e9B54Opy8PGl6sjKWsR7y+RBjfswpVsaq1092BoavP7C1bpk0FQNewGObMO9Q
         0+Lq5FXe8AwERPIbmotuv+TU0/M5EUMQC3t21DKRNCPIC67F4fiQhQiOg4xr6+wkLRiO
         ePOCTMXULj5RdVSc12qwxBwUXSad8aLtnKCGJ5/dCz5ToFUrfH3/gNEH7aNxklnTWYo3
         O5y071MUpnpZloQg1qEVAUaQFopGb4KS89Lo/XzG5KylPt71ztxBZoj5Gy2cjjTNZgSB
         wDzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796985400; x=1797590200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EQULw37NnRfkQHHlDeM9uCKHoBaARP911OJTIdbZv0o=;
        b=NC8jX4GkCKrp/aeLl+yqgG+PfRykz4srjUbuoxq88NWg92IH5BIcEAcZQx9cHLuJp+
         MMI9Z/BvHvA+FRfo4VFMMAdvhVD8rS6ZuSfMFVXIks6z8/YxKUrRLnUqu8v1Ldsg4PDK
         l6/HcR8vheMOrlEFs6RbolyAeesfXKxQT6VeZvw+ckydsRVbrevelB9IdzXMl2Y+SVaj
         WNXtRXKtJOoA7xFN8HQFS7GMzGxiPFUCSYCDApUQsmuATjvZpWNr4c7gXVIaukuzq0SV
         1qGihNvSwdWmTj1daqVrpX9mk+vEDzN7TN2c+vTgVo8VqSRHMhqA0YD1vBahP9ftyHaz
         h4PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985400; x=1797590200;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EQULw37NnRfkQHHlDeM9uCKHoBaARP911OJTIdbZv0o=;
        b=jd3iprQBM5oEileV4wmgUpP/n03uR43q//DAS6NCwP9sfrX570HkW9HLFwiXw6PyGh
         rAt9P4UqB41xAIu7NS+mIVqp1pyAomCzQ9L3ALOzl/jI8gkVM92IpoexX0W+8rmJ+reN
         tyPxIhyBw7xeLFNM8WyCORJ1XRGWnLkQ5BkJfrM+R+unyY9G3/rwUbBNzA4aatlD4ko0
         hbeHHv0VfAC+wI2S0gw1V7ZCr9nvXFludjQNuJXeaR0YrAdviJgfy1eZpjxqAgeGsq6u
         a5K2eNAkEpTPaNfOl87oFLNFYi0l53XmYwKlfhbx3qhGHDUCLQw26SBg+OCIy93HiSjx
         BHpw==
X-Forwarded-Encrypted: i=1; AL+hErEbsqDK/w06+X5O5/NyimUJ3KYtJKwzjPEcpwF1sVTRpGCpP3r3qZ7d+M0y2LMS9mGSpY1zV99zX0NIaYc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+3GPJ2O+NHW9QrfIBC7qCryvdc/u3No4ZUMmd+2aW87FxnL+Ss
	nxJXWX6kr+vYKw/SrSUMLnZG6F4prxy2bV6jW3at8zYOuD1SDdGpNLJaju+4DO53DYnoFdiGe8L
	kNoUWSzYUaH2/FmnhvybqSdKMNBtuRH7duphk4JfYxrmFzWnz8SdFR7fKvxkbhvuvGQ7VSwq2Lh
	rR/DGNVMlAs66G8/KP4poFGgJSAX1OOJr0THZoqOM8
X-Gm-Gg: AZFdTZd172CtgDX5E/wySj4a4OHFzZuezmGkbYpNc0gEyU052CmjcZfcXZQZ+x80GJj
	r4bEPKB4WWxbX8tRQRPvK5kS6FWx0ADS6FgVfO52x9WsaxDR9wAG7EeBFuRfgljqjJ6mmQ3VE6k
	6RDDm2Rf8AonFec/fMtFtiruu/Q/VofdvnIEGPpQkCLKhFzpZjy8eENfy3r0OSCHAiqVTrjeDWY
	5QYJBjsaPgy7/NELOuoRY6Viw+BUI9/1xFy38shuXn1DKw1TxiJ7VU8oBo=
X-Received: by 2002:a05:690e:1447:b0:66e:54a0:cdca with SMTP id 956f58d0204a3-68050037fbbmr1380912d50.49.1796985400332;
        Fri, 11 Dec 2026 02:36:40 -0800 (PST)
X-Received: by 2002:a05:690e:1447:b0:66e:54a0:cdca with SMTP id
 956f58d0204a3-68050037fbbmr1380887d50.49.1796985399712; Fri, 11 Dec 2026
 02:36:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com> <20261211045934.3948-2-yanhaishuang@cmss.chinamobile.com>
In-Reply-To: <20261211045934.3948-2-yanhaishuang@cmss.chinamobile.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Fri, 11 Dec 2026 11:36:03 +0100
X-Gm-Features: Aa3M54oKZOX9BJ2dK3X6SWvYWZDlt1tQ7LqlbieldmSGogce4ZZuRBUFBTTIMfs
Message-ID: <CAJaqyWdgZqKedD6kLmUS=3f5JRdTAgcSNBK19psyjvXOb=U5hA@mail.gmail.com>
Subject: Re: [PATCH net 1/2] virtio_net: restore the MAC address on resume
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Haishuang Yan
<yanhaishuang@cmss.chinamobile.com> wrote:
>
> Suspend resets the device, which puts its MAC address back to the
> default. virtnet_restore() doesn't send the address set by the user
> again, so the device filters on the wrong one and drops unicast packets
> for the interface.
>
> Since commit 123470748205 ("virtio_net: atomically disable rx mode
> work") this shows up right after resume. Before, a device that comes out
> of reset in promiscuous mode, like QEMU's, hid it until the next rx mode
> update.
>
> Send the address again before the queues are enabled. Move the code that
> does this out of virtnet_set_mac_address() so that both can use it.
>
> Found by code review and reproduced in QEMU without kernel changes:
>
>   ip link set eth0 address 02:11:22:33:44:55
>   ip link set eth0 up
>   rtcwake -m freeze -s 3
>
> After resume, unicast ARP requests to the new address got no reply and
> query-rx-filter showed the default MAC. With the fix all are answered.
> Also tested with S3 and hibernation, and with legacy devices with and
> without VIRTIO_NET_F_CTRL_MAC_ADDR. The virtio_net selftest passes.
>
> Fixes: 0741bcb5584f ("virtio: net: Add freeze, restore handlers to suppor=
t S4")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> ---
>  drivers/net/virtio_net.c | 65 ++++++++++++++++++++++++----------------
>  1 file changed, 39 insertions(+), 26 deletions(-)
>
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 1cd64f9e12e7..da6dd52c58ed 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -3667,45 +3667,55 @@ static bool virtnet_send_command(struct virtnet_i=
nfo *vi, u8 class, u8 cmd,
>         return virtnet_send_command_reply(vi, class, cmd, out, NULL);
>  }
>
> -static int virtnet_set_mac_address(struct net_device *dev, void *p)
> +/* addr must be suitable for DMA */
> +static int virtnet_send_mac_address(struct virtnet_info *vi, const u8 *a=
ddr)
>  {
> -       struct virtnet_info *vi =3D netdev_priv(dev);
>         struct virtio_device *vdev =3D vi->vdev;
> -       int ret;
> -       struct sockaddr *addr;
>         struct scatterlist sg;
>
> -       if (virtio_has_feature(vi->vdev, VIRTIO_NET_F_STANDBY))
> -               return -EOPNOTSUPP;
> -
> -       addr =3D kmemdup(p, sizeof(*addr), GFP_KERNEL);
> -       if (!addr)
> -               return -ENOMEM;
> -
> -       ret =3D eth_prepare_mac_addr_change(dev, addr);
> -       if (ret)
> -               goto out;
> -
>         if (virtio_has_feature(vdev, VIRTIO_NET_F_CTRL_MAC_ADDR)) {
> -               sg_init_one(&sg, addr->sa_data, dev->addr_len);
> +               sg_init_one(&sg, addr, ETH_ALEN);
>                 if (!virtnet_send_command(vi, VIRTIO_NET_CTRL_MAC,
>                                           VIRTIO_NET_CTRL_MAC_ADDR_SET, &=
sg)) {
>                         dev_warn(&vdev->dev,
>                                  "Failed to set mac address by vq command=
.\n");
> -                       ret =3D -EINVAL;
> -                       goto out;
> +                       return -EINVAL;
>                 }
>         } else if (virtio_has_feature(vdev, VIRTIO_NET_F_MAC) &&
>                    !virtio_has_feature(vdev, VIRTIO_F_VERSION_1)) {
>                 unsigned int i;
>
>                 /* Naturally, this has an atomicity problem. */
> -               for (i =3D 0; i < dev->addr_len; i++)
> +               for (i =3D 0; i < ETH_ALEN; i++)
>                         virtio_cwrite8(vdev,
>                                        offsetof(struct virtio_net_config,=
 mac) +
> -                                      i, addr->sa_data[i]);
> +                                      i, addr[i]);
>         }
>
> +       return 0;
> +}
> +
> +static int virtnet_set_mac_address(struct net_device *dev, void *p)
> +{
> +       struct virtnet_info *vi =3D netdev_priv(dev);
> +       int ret;
> +       struct sockaddr *addr;
> +
> +       if (virtio_has_feature(vi->vdev, VIRTIO_NET_F_STANDBY))
> +               return -EOPNOTSUPP;
> +
> +       addr =3D kmemdup(p, sizeof(*addr), GFP_KERNEL);
> +       if (!addr)
> +               return -ENOMEM;
> +
> +       ret =3D eth_prepare_mac_addr_change(dev, addr);
> +       if (ret)
> +               goto out;
> +
> +       ret =3D virtnet_send_mac_address(vi, addr->sa_data);
> +       if (ret)
> +               goto out;
> +
>         eth_commit_mac_addr_change(dev, p);
>         ret =3D 0;
>
> @@ -5813,13 +5823,16 @@ static int virtnet_restore_up(struct virtio_devic=
e *vdev)
>
>         virtio_device_ready(vdev);
>
> -       if (netif_running(vi->dev)) {
> -               rtnl_lock();
> +       rtnl_lock();
> +
> +       /* The reset reverted the MAC address to the device's default. */
> +       virtnet_send_mac_address(vi, vi->dev->dev_addr);
> +

I also think the comments do not add a lot in this patch.

Apart from that,

Acked-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

Thanks!

> +       if (netif_running(vi->dev))
>                 err =3D virtnet_open(vi->dev);
> -               rtnl_unlock();
> -               if (err)
> -                       goto err_destroy_pools;
> -       }
> +       rtnl_unlock();
> +       if (err)
> +               goto err_destroy_pools;
>
>         netif_tx_lock_bh(vi->dev);
>         netif_device_attach(vi->dev);
> --
> 2.43.0
>
>
>
