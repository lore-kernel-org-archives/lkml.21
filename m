Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503530;
	b=2Hz4j4wB3bs9pn7GL0BigazXQzGivEpZ0JrBYI0ofek25MI6wTEu0uJEss+tLLW9dP5M
	 VJ5ubM+I8bbiCN3jlKZvZJlGrgm5jtUj00Ydz8NiMd1dsbPAjLY+lMYUk+lO1g6u/tMXE
	 E+kMmS3x8edVildrmWWIWiABcAjst8aalC9WBt5mgl9swhJeMOe/kmZTO4ejyizzb20OS
	 /oVmQx6BA5pZEahEImns6fGv935kSkfB8mCP5DbyZDLIBwGCefySKfrUAAhV3cVAxU6xX
	 JDWSeGmudEc+TpdnUv95SxNVfQjrwGotQS0hb0OS3yNuz9zNwgdud3Fwal9yF9wsg3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GQOMN9EVvhoR4yxTSpzU/hJV7EqMgnWF1Q56wNE6fyM=;
	b=3ebXst0FiQIWF12PutdD3ZHUkLiUi60MAlIAbVed3t4HfE7u1YvI8eLGTzcyUNDjO23v
	 mYw+niq2Uji/FjPuDVlna3wGGkm5ZawBFLDBB3JP39+Us9WfVKuD7Yux0Mky3JFHldB9R
	 OxqGBUObs5G/90Vhz6xUePdX7GLa16DM540ohwlEPhLrsaf4s2EOOPYGSV2dEbpFK1uSt
	 2EPdPGlAx6gQRxcu+VMBxUvYX2E2WLxoQcxSXdfQkzFuJuSRJT2o4dKzFr3+n6uuTdlpw
	 Uv8OYBqaPZGzd0gawsrq5BMTOz7x2z5uYlkAAggjQQsE1iCal79KqqwLlwIeWIm7Efg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HMitIuK0;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF7C9606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF7C9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HMitIuK0
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ec72108a00so209259f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:32:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503528; x=1798108328; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GQOMN9EVvhoR4yxTSpzU/hJV7EqMgnWF1Q56wNE6fyM=;
        b=HMitIuK0NWKmLK+EKl2iWS0O+e/WO/2lDEsWLRpA3lRa0TH1E4wYreAJF+Ts98Uill
         kB0Eajy2I2vkq1y0NVnExVrqAJb226EWeU9O1UIZO1DLtwspjXjU9rJqvZqfNtNLwtva
         q3Wz5v0L22vjm4xPsKaTM/EoeLY8I2YGTBu+KEcRnXogGXZ8waaMz+Ecxy1Y45Bht9oJ
         mEguQ97zbSQ4jA01GSeP5Ilvq/0yzrIlgMwzfDAbAwNpxHuYxeOEDRGeYfbN7kTJG4jk
         CSj87kDgn+MVqzFlybhqOYLIUdGa/j7r/TYyNqA+P/1GzI7UUejdFbvxc4Ou0crJKLzH
         BItA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503528; x=1798108328;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GQOMN9EVvhoR4yxTSpzU/hJV7EqMgnWF1Q56wNE6fyM=;
        b=014ByLPkfJt2xykewFQnyu5heQ3S36efmfsARRWRpNulHSawGcUmCSbwlcJ4/Ji/Er
         yxdrkf6JYtHjYNjWQVVmLbryRilY31yTCoxAUqGsp8HZePkMwFbWSi11mXb/ypU/j5x0
         Ytwoe57F4EV4Qdgi0VICWA65A/cZL/zXV87bixV/pU6CWZyOwLwBjUTutn0R+vuVehF5
         hrdf7d+PkzyIb+m9JzE/0xogWc/OxdirRKX2e9SoOtxt2w/KQhwgFxw14E7EbUrnHFp1
         PuYJRazBwChWjLAwNjwmuOuV2VMecH0p/8psjfcVU3pkMNjY+fXxdYYdbNXxa2N0T2Zi
         qByg==
X-Forwarded-Encrypted: i=1; AL+hErGBj2aoeqozVtaRaEQDKe9qpW/13fgoUWwYUZKJCAhgd6hOF9QitxtzbZliTy9XQnitA8GOXmnh8KaaTdU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFe2Sc7w01I/b6u6WaRk0qdd9apqXcxkcs8Mcbjbe81jsduarkq
	OpYGSRsBl6gE+xSwJkqIvZ80xYzC7oimrO9puwQFgLk/V+IUx4T+MfGTJXgRoL4L
X-Gm-Gg: AZFdTZcLp/NltJLga1XLZ0AXTTzzyFR+YviUG5PTndML2kLyIiHfyXwcLl+oywfFS7E
	lvLSWiHzYKnSdAKOmDh5kqGRGQh2NcV8fkTFfjchc/0AB49UNiRJ8m+JzD9FmNWnSpYHXXyTkaD
	Galw4Ec9P+7C1z250YBQ+FrKF+3rM8My5NKi9tE65QgJWSynJBXZu3Zc5fQpTB4oEA4u0owa8sL
	KxohlghJLWsBJ4kf3X60A/NjoAaC0k3gBQ9fPPdcHogo2yvpGrB17pU2Rnz/cpOdGR9BDGGpslD
	u9jEQUStZ5P3fFqPztB8eG9Nbt8MvZEuXi+7yFRa3Msid3RKY40cE7TX3HmL5FaHoNAtR2/Db7w
	JI9+xnaMyjCz4CSVhGE0tGDiDpJq3HkoTxXozMINjAPtonkYzlmY8265FZyuTU5vOcHgtnGS7VG
	NIgf/r0lV/zvIXyMgrjLheIDZ3Kj802l62WA0gKXc0idQyPRXOMJ1eC5LWAIeCb3xRSgOjyOprd
	+/t4c1SvhG8/upLIob7tJnTmKFQm+HKJJwCHpPVAHo5RSKidvkfWjiL4HMtda8o/0n4mSyJC6LH
	o5YnXkC1DiE78qavozVQe1jzMnuXLJ9Qxa3wsypjfbWYlvxNwRYaSQXVgvd4DgatYI4cA7YEW4j
	tSYzm4SnsidICkGV7iuUKNk0bd8EIpcNJ
X-Received: by 2002:a05:600c:698d:b0:4bd:812a:56e with SMTP id 5b1f17b1804b1-4bd9e069888mr22206545e9.4.1797503527930;
        Thu, 17 Dec 2026 02:32:07 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7ec72sm255897575e9.2.2026.12.17.02.32.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:32:07 -0800 (PST)
Date: Thu, 17 Dec 2026 10:32:06 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang
 <jasowangio@gmail.com>, Eugenio =?UTF-8?B?UMOpcmV6?= <eperezma@redhat.com>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Jiaming Fan
 <fan.jiaming@hotmail.com>, Willem de Bruijn <willemb@google.com>, Yunjian
 Wang <wangyunjian@huawei.com>, Zhao Gongyi <zhaogongyi@bytedance.com>,
 kvm@vger.kernel.org, virtualization@lists.linux.dev,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] vhost_net: make the XDP batch path drop bad TX
 packets like sendmsg()
Message-ID: <20261217103206.556b7e76@pumpkin>
In-Reply-To: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>
References: <20261209075838.54872-1-yanhaishuang@cmss.chinamobile.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue,  8 Dec 2026 23:58:38 -0800
Haishuang Yan <yanhaishuang@cmss.chinamobile.com> wrote:

> With unlimited sndbuf, handle_tx_copy() batches packets as XDP buffers.
> A packet that vhost_net_build_xdp() rejects with -EINVAL or -EFAULT,
> e.g. one with a bad virtio-net header, is then retried forever and the
> TX queue stalls, while on the sendmsg() path tun rejects the same packet
> and vhost drops it.
> 
> Drop it in the batch path too. -ENOMEM still falls back to the single
> packet path.
> 
> Found by code review. Tested with a bad packet followed by a good one on
> /dev/vhost-net: the queue stalled before, both packets complete after.
> 
> Fixes: 0a0be13b8fe2 ("vhost_net: batch submitting XDP buffers to underlayer sockets")
> Reviewed-by: Jiaming Fan <fan.jiaming@hotmail.com>
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> ---
> v2:
> - Drop patch 1, the oversized frame is now rejected in tun [1].
> - Reword (Michael, Jiaming), add the missing \n (Jiaming), remove the
>   vhost_tx_batch() call before the drop (Sashiko).
> 
> v1: https://lore.kernel.org/netdev/20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com/
> [1] https://lore.kernel.org/netdev/20261208064041.21819-2-zhaogongyi@bytedance.com/
> 
> The issue was found with the help of an AI coding assistant.
> 
>  drivers/vhost/net.c | 9 ++++-----
>  1 file changed, 4 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
> index 4b325e771645..438a0ef11a75 100644
> --- a/drivers/vhost/net.c
> +++ b/drivers/vhost/net.c
> @@ -824,11 +824,10 @@ static void handle_tx_copy(struct vhost_net *net, struct socket *sock)
>  			err = vhost_net_build_xdp(nvq, &msg.msg_iter);
>  			if (!err) {
>  				goto done;
> -			} else if (unlikely(err != -ENOSPC)) {
> -				vhost_tx_batch(net, nvq, sock, &msg);
> -				vhost_discard_vq_desc(vq, 1, ndesc);
> -				vhost_net_enable_vq(net, vq);
> -				break;
> +			} else if (unlikely(err != -ENOSPC && err != -ENOMEM)) {

There is no point using unlikely() there.
Not only is it already an error path but the compiler can't actually generate
a 'fall through' path for the 'likely' case.
A 'likely' on the !err check higher up would make sense.

David

> +				/* Bad packet: drop it, as sendmsg() would. */
> +				pr_debug("Fail to build XDP buff: err %d\n", err);
> +				goto done;
>  			}
>  
>  			if (nvq->batched_xdp) {
> 
> base-commit: d7125270506fc835861b11c289d2202fea9fc777

