Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796975880;
	b=1woimqto2Tq8BvNwQMF9NbA7o47xC7RTRpF3jI+h84XZDXh4FUm3C3AE5txD57LfomC/
	 rFbUIALwEPbRBzaBAf1vicNa2j8ipX2e9uwtMu4yiaVB4jCjF9ZIyNhvWMaxP/OlpqC1O
	 w20LLni5BUmVWdnNzvS92Rr87/s657NZjU0j/7AMsa+QPlIMai1DBlNUbaKH3tbBvtBA0
	 Jqo1XE+dJFaBTSVNygYxfCvjR6mXwzU9TvgJHvqtH9NIU15XvFtuCNGk0z95+ik/xe3mm
	 r6KB/hgfeCUHB0I+y0o1QUINPWwmGK9pnOJ+CHtLcvj1odYwbg0hyyVLJhT6ZKBEXuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975880;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=AKc74QCn1LjJ1l1BAEB+yXXO3AtA/UTaBaGI31TGpF4=;
	b=suudnN9Mr/mEmkJBZrDO9fENZiPxJPakx6uB8/8VMxvmVD/HQeAHo+rBq07UNEaNo4xb
	 LF/N6n+DjOpS5xeEy3bY2S5brLeijWxIyjNRYn3pPULKmhyNPV3TXStyAdJRMpgWmGWfC
	 vZQpGbfuHImON6t2IlVkxYyl6nyXWFMItBfMwLIbw4Kq49S6xhrAfW6+zvjNrEWxXrB4W
	 R+OwEGdho+BcYMp0/+rL+7ve+8FXRuTeHgM+wazz6IO3M3wqktyZt83u7xPJlKYABCiyv
	 SwRYgBPMuNRNMP8UR+YakuzmaQH/Kde+PYT7yQ++c/hIsgRjZzZcIrncFtAKT487Jzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VDREtMYZ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=i2SSlX6n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E832606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E832606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VDREtMYZ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=i2SSlX6n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796975878;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AKc74QCn1LjJ1l1BAEB+yXXO3AtA/UTaBaGI31TGpF4=;
	b=VDREtMYZOjyONqHeeLBGrfBL9gbiThUDmo5KTnWT8CjeoUTgA8aiZUwFaY5Mdx+tZXCloS
	gMxmgcbBzzMAjYCJD/jFspgThpf77sEjZGDE0PG4x37N41rMDQhUDWoC2lsdU2huCnYa9j
	bwLacf3wCdHAyu8HZ04T2dhJA5V7iIk=
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-628-wD-W9oXnO3-Q3EwpRTY2AA-1; Fri, 11 Dec 2026 07:57:56 +0000
X-MC-Unique: wD-W9oXnO3-Q3EwpRTY2AA-1
X-Mimecast-MFC-AGG-ID: wD-W9oXnO3-Q3EwpRTY2AA_1796975876
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4e8af48c8so6305147b3.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:57:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796975876; cv=none;
        d=google.com; s=arc-20260327;
        b=hnJbdoimx+c+Bz7v5DOQjCYGyjuTCAuRGEX2akbmwxI+QEffqMwmAApEHKLK+gRN+f
         blfd5geRP4Au//uBNSKQXmMR3gRBqOdmrWAVETyw1DfhZUUy1WyF7X1C3GtEtuibq4KS
         OL4tnNTkkHiVtwk4kxAoH0G0pasZb0l4vptlFC8p2IaESuFvTIlRM11tGFVmv1YOwlFD
         4lZgF3v81l84uMAKx9Ap+3M9ViuG0HVZQNDO1zsp1rzgM8TioOokzpC/EB6fPUBch7Zw
         kDxD4deFitJm8DXl7Hw5S9+PORK5sQYSOaKwCDmYs7BqgPmMlG4UXXz039PWnGjL/Gp6
         NmKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AKc74QCn1LjJ1l1BAEB+yXXO3AtA/UTaBaGI31TGpF4=;
        fh=QEfGHuo6fQtrAcm7uqtUg/q3tmsriCiig/aW37prRcg=;
        b=HN4y38QiRTPgFFB0PZyWDpKQER/WqEX/beb8ULnwllPCVHxDZ1XPezbm6tcB9QU5Y2
         ilMjEHldd2ffBccSXDrcE8TeVCn9lKBDHyyyZJIvl3tze+ym+nVpNNFIOw3s/1YLhibh
         oiijx8NQBFr1LPRbQ7rf0JdXrXiwdNFzPM/QoIfdoSSgU2MuMDjpw5NChFdDnMjzEM00
         6zqFKI+sECIY5cXEkol6NEaX2Yh95/S7ibyOiHzv3t1qdVHswPjCp22rf6F7jHOzvWzq
         dGVmvef8gsiXYkRsiPVS9lolc0WavBfGt50DdyFazrDqhme+X8vsBWZZWsuBXrYUISX7
         qpcQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796975876; x=1797580676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AKc74QCn1LjJ1l1BAEB+yXXO3AtA/UTaBaGI31TGpF4=;
        b=i2SSlX6nasR9mM6IJheyNFk+b1HXnHFxedOsLkWk8G5K+DhLBFM05Wyok+TUq40rp2
         uIOid697ZtD50S+1vrRuKRtMuUY3Hamvm+9ExsLo/IqvS7vYm8k0A4HrtQDf9xReo7H7
         s+3XsRQ4SYNuEFF0mKfQnxOhKZikHK7+nb3HpkQTlr0CHFV5GxUHCGEXnRa9ZRQwEo8I
         KucHFF+g+GaPqpJv/F8GX0Yn/QrKiaBEz6mj6VFFFInWxxC7J5iZ7EhPrJ81W2xb8Zz6
         ORalLdFKrRjtWkldK45+1UZGieZqOPROZkbObZsHS3kMCOUcAOWNafegvZFmGAFcw1Ee
         bRhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975876; x=1797580676;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AKc74QCn1LjJ1l1BAEB+yXXO3AtA/UTaBaGI31TGpF4=;
        b=HycWBqhvnW0bJ/pj+UO/9+hneQtNGPz0QAAwPAZOC8QJu9uIftEE7w9gDPs+XY2Y7L
         eRn5jaSZia4DljZv7oZKyr5NpBA3ybAqBihoLQYeS0BjQr4tghd8oC1adwN8DSZ0nPpz
         afhEqA68xg2IZeS5PocDIO10T4CfVmq4gtrQH+FgfF/b+b9UknhOVfj3HzC/5oPg7R9n
         dA2p8A+pkB1eeMsBFUHQnIhAU/o0HyBPABw3xv3//fzsU0yt+n+fFu9/woXWILYiGWoA
         zDu9RacWt8qpVs8XEwLCK47GxzmoFoddGLrB72382Es2c7q/YuKc/xAg9wXcJzCyUGHU
         8KNA==
X-Forwarded-Encrypted: i=1; AL+hErEXxfNBiE2wu2wJa7BpelEDadqr7JdnBMevFUzs1jsPue9UD6viyv4Sb0nSLwvOR7oAIvtg6NEIISxrHns=@vger.kernel.org
X-Gm-Message-State: APuU4Z+z8pNciwa3Yfego9e625HfOQsmB/Rh1Adl5s79DIobF90V73gh
	ufAUCilBbVuHQNh0SBOq9Rc+WljV82A9lMEo18UmZMjTv50z17YZE6g5O4OqvkVTiOjUh9DYLbd
	tVjpG9EaCFJyP54OzWFjtFwov5wLb3ipSFzENh2Z9Yt36u4wMQ9yMf60nCq3FoC1YEO3KXiCZH9
	90ZcHRqmxE64biOl6k8qakOomvreGr1lmwFGqaEOhD
X-Gm-Gg: AZFdTZf14zz5DA/Vg8D3ntGg+gVetRvg8RcRHmno5oEV74EXBwPYjnaP1zEg7Q3wW4Y
	FsQlo0GYZcGHFJC1tAIlOf0miobjHvJPeKrdPUxbbEGCgOwihS0q8Ua4uMwyDFXOD1mezIJNsp1
	mx4z0c3ETvHiAM+r1aZsGSbR4WqNf12oCoEqhsvUA9Cs9QUzbk06jFcKtb5lrIXm0PwtW1AzW8U
	hzjdk/tA95ulQoohCabTPI/D4d8JuVhrZgYg82MsRfd0nbeWhMApNaPBME=
X-Received: by 2002:a05:690c:6608:b0:8b0:f116:122c with SMTP id 00721157ae682-8b75ea7306dmr11508727b3.8.1796975876024;
        Thu, 10 Dec 2026 23:57:56 -0800 (PST)
X-Received: by 2002:a05:690c:6608:b0:8b0:f116:122c with SMTP id
 00721157ae682-8b75ea7306dmr11508397b3.8.1796975875421; Thu, 10 Dec 2026
 23:57:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com> <20261211045934.3948-3-yanhaishuang@cmss.chinamobile.com>
In-Reply-To: <20261211045934.3948-3-yanhaishuang@cmss.chinamobile.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Fri, 11 Dec 2026 08:57:19 +0100
X-Gm-Features: Aa3M54rim-0j3okRWaIBiAXc9LbaebOOEignWqjDEzLWsn1dfboBClBLQw2YFb8
Message-ID: <CAJaqyWcGyM5kdX+CMGRTc8LLABMy7g=aSHupYc8nmrCNMyyKQQ@mail.gmail.com>
Subject: Re: [PATCH net 2/2] virtio_net: restore the VLAN filter table on resume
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
> Suspend resets the device, which empties its VLAN filter table.
> virtnet_restore() doesn't add the VLAN IDs again, so once promiscuous
> mode is off the device drops all tagged packets.
>
> Add the VLAN IDs again with vlan_for_each() before the queues are
> enabled.
>
> Found by code review and reproduced in QEMU without kernel changes:
>
>   ip link set eth0 up
>   ip link add link eth0 name eth0.100 type vlan id 100
>   ip link set eth0.100 up
>   rtcwake -m freeze -s 3
>
> After resume, ARP requests on VLAN 100 got no reply and query-rx-filter
> showed an empty table. With the fix all are answered and the table is
> the same as before suspend, also when eth0 is down during suspend. Also
> tested with S3 and hibernation. The virtio_net selftest passes.
>
> Fixes: 0741bcb5584f ("virtio: net: Add freeze, restore handlers to suppor=
t S4")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> ---
>  drivers/net/virtio_net.c | 13 ++++++++++++-
>  1 file changed, 12 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index da6dd52c58ed..332d2b6a0bbd 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -4020,6 +4020,13 @@ static int virtnet_vlan_rx_kill_vid(struct net_dev=
ice *dev,
>         return 0;
>  }
>
> +static int virtnet_restore_vid(struct net_device *vdev, int vid, void *a=
rg)
> +{
> +       struct virtnet_info *vi =3D arg;
> +
> +       return virtnet_vlan_rx_add_vid(vi->dev, htons(ETH_P_8021Q), vid);
> +}
> +

Why not call virtnet_vlan_rx_add_vid directly in virtnet_restore_up?

>  static void virtnet_clean_affinity(struct virtnet_info *vi)
>  {
>         int i;
> @@ -5825,8 +5832,12 @@ static int virtnet_restore_up(struct virtio_device=
 *vdev)
>
>         rtnl_lock();
>
> -       /* The reset reverted the MAC address to the device's default. */
> +       /* The reset reverted the MAC address to the device's default and
> +        * emptied the VLAN filter table.
> +        */

The code explains itself, I'd remove this comment.

With that,

Acked-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

Thanks!

>         virtnet_send_mac_address(vi, vi->dev->dev_addr);
> +       if (vi->dev->features & NETIF_F_HW_VLAN_CTAG_FILTER)
> +               vlan_for_each(vi->dev, virtnet_restore_vid, vi);
>
>         if (netif_running(vi->dev))
>                 err =3D virtnet_open(vi->dev);
> --
> 2.43.0
>
>
>
