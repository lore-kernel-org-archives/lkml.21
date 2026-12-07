Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637566;
	b=Y9KhIPMal/ghd/fcjWzIpxcEHAtBBof1DnxEWTAxmpPC5Gs6mnlqvzgSRj8b8JMIz/Wa
	 X8APQZ8RWxIfOuxpA4/Zum0Uv0xRKWKlFCB7UuBd0ElgOMkOv3p53GpScDboSG4aUQMIJ
	 VyamhfS33wjp6KTqlw8/CnXIKWSAmnyP1NibZjLR+lG9TZGSHsAJR0kxOj98biL28lg2o
	 W9Yj6dcHugVuDuxIZ8lM5EECoREbDW2EeylYoRcTVXbQN2AGS5t9QpPyoX5U0ohzX7yA0
	 jBsZDfG1VW2fB2ehG0aE2Ng/6R6o/SuKyCKsilDQrL2QUo8ups+x3x2YDdBZ3o5Q4gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=N0Y5mYvrBImzVqmuJu9s4IL18HXploTYQ4HaaR01yeY=;
	b=OUIdNX3c0auwdc4VT6PPYJlhaESrF9izLeKLuhEs1gIcTpftPi/uMgM0taoVngsiP6Zg
	 oBZU2fjbMkXkXR19pJ6JGPSbjHTvwh2HAK49qiQ3dNASvBLYQKjo+qZaWuSjobGO1Ragq
	 ocZOKe4thKwHn1+4PQBT6CBJth/NAGFI8TopZliV2vqvh+8icLTvhlsdBnn+2weWxDtuX
	 oJbDnMuh4sv7D33bvSp2LH797yiDeqe2AUT1mwxjoUCJJwDmzIUk76VNBzLsAqtv5F5uy
	 gjQdKcsvuUP7N4xCdwHw44Ld/0iURt+K6Js7YR4qHhfP0KuWKIEMTt14piOGbBK82kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A9oLM0L2;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD34B606A32D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD34B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A9oLM0L2
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a3ac4ac65bso373290f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796637564; x=1797242364; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N0Y5mYvrBImzVqmuJu9s4IL18HXploTYQ4HaaR01yeY=;
        b=A9oLM0L2IFTn9IZVhM7ViOrAv+KZ2Z0VrA1XUcirJ8hPJb7ujDznJQ1+rTcNLIE5al
         nxiQpBwrpsRjM8wnZ1atyGtleys4Jqs/mVSq66UCHqADgQ9+mUZ1/q3sxRwmkHKPBash
         Q55cmvWddgWfbkatrrtVlQ/55OGU7i8zO56QBrIGM8sLk8+yomSkQ84f1zrnDxdXwayS
         yDzEbd/By+Okb64JlvIESf4WDJhxJwPOM0wY/hUXxzZwcl6pWkl1D1jrzP09hjw1MvmT
         BhDecCad8Bi7Lkgz53YoObLO5B6MR+T+D7Peut3d69Y9Bu9Nf5liUwHOWep8iGSY2lVI
         n0xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637564; x=1797242364;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N0Y5mYvrBImzVqmuJu9s4IL18HXploTYQ4HaaR01yeY=;
        b=l7CIq5KQAlQ7gYpxsz0KCEsHw1gyaYeuqgbP++wYNEyoRCX/epSVkY/gMjYcFSKzXr
         PkzehlNWmoeqE3jfbuQva5KmuoohlM4e7coIxa+jAmbQS5ec+Oi6/PtDa7Bn9tDHkKgI
         ztkdigkG7ypf6D+UyqBckvP0BVCxXExsft79/G1Wrpqs7m3V8dBu1ePbWF8pl90WOiKb
         5ZyWIMhryhnq81gW99fkx74M3k1xjLHuJSMDdYLlX9VB6cBkOhQfeweuQha3Jxiyg18w
         8m/EfQQ2htGK56tC0T1Z2jPDOD+8YCDzBfBlI0CxS2Gc0EgTgxw9rB8BplHdvmXNAJ0s
         02Yg==
X-Forwarded-Encrypted: i=1; AL+hErE2LF3noDf6UU8TiLBRkWCSWAaR+vkunkBt5q2qqcIRGHZ5vFbS8wyhFmsmojeDv3+NwikTFeVnIcKGDlo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+IfOG+lj/Z+GRLwh/uw2mD332dvfDlLrzCLih9c7kLHVKu4bzv
	RorDU1cs73sRXuX20q93zDh/DJT0LPkuXv+XIy8zWkt8uh5+FdySF7qN
X-Gm-Gg: AZFdTZdmTjdHcgWwYNU4R/gfMwwWoOULYYygWSg2trXTIHl+LvuVafs0f5Dp/0KqWzN
	n18RtydB5rmJnKGKvlwpfxqoao4xC2XLGZCGmvqdHoN0inHPLPQ7k4j8qEI3LGvjTMBjlbO+XZg
	0QBHmOiTY1moMNtRO2En7MMoCcy68Y4eLPYQne8kp8NStTnWBm9OjAv+cWeKO0lnwZAy6rq0kuO
	omuxMyySc8EcTqgMN7aqwC48uXY+KC0pVgDwS8PlcCZX+rseE3N7qOqMc+N6NC3uOyd1AS6pIMh
	otQQHwlLZyLqaPALtoAI3VxT8wmXjZ+a37qAhM3Oi6u9tfG6DbQ/WkmST6CeosjycQMVgeKPKBT
	EZlbYxd1TPOJUOoxTEWXq84fp6EXLms8oHqz8sC1RoqOytstFSLfUrNLdPEFB/TuXr27N+LliuI
	cuqUViAJpQJyM+FuPxDPwTZf5yDQbn6/imPsJMvtK31s/Ad2+JU9RJL5vMAAlKSa9WUtyXV3nEm
	SNwUkoPmzGjz1dR4EXuFuLdkLZk6RTmO5jrF3+viOyzLNzLMwMdFMiTic4HsnC9az5z9AT4xv3Y
	09IzaEqXC5ASdvHRcAx7
X-Received: by 2002:a05:600c:4754:b0:4bb:7ad9:301f with SMTP id 5b1f17b1804b1-4bbf10aa453mr146778965e9.2.1796637564144;
        Mon, 07 Dec 2026 01:59:24 -0800 (PST)
Received: from skbuf ([2a02:2f04:d204:2901:9a7e:f3cf:f681:8e3a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf1714d53sm134037585e9.1.2026.12.07.01.59.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:59:23 -0800 (PST)
Date: Mon, 7 Dec 2026 11:59:20 +0200
From: Vladimir Oltean <olteanv@gmail.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>, Stanislav Fomichev <sdf.kernel@gmail.com>, 
	Linus Walleij <linusw@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Florian Fainelli <f.fainelli@gmail.com>, Pawel Dembicki <paweldembicki@gmail.com>, 
	Tobias Waldekranz <tobias@waldekranz.com>, Daniel Golle <daniel@makrotopia.org>, 
	Russell King <linux@armlinux.org.uk>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 6/7] net: dsa: undo a failed bridge join in the
 order of a leave
Message-ID: <axaCzngXjsFQaQai@skbuf>
References: <20261206100504.1409651-1-julius@bairaktaris.de>
 <20261206100504.1409651-7-julius@bairaktaris.de>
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
In-Reply-To: <20261206100504.1409651-7-julius@bairaktaris.de>

On Sun, Dec 06, 2026 at 11:05:03AM +0100, Julius Bairaktaris wrote:
> When switchdev_bridge_port_offload() or dsa_port_switchdev_sync_attrs()
> fails after the BRIDGE_JOIN broadcast, dsa_port_bridge_join() sends
> BRIDGE_LEAVE while dp->bridge is still set, and clears it afterwards.
> dsa_port_bridge_leave() does it the other way round, and drivers that
> recompute membership from dp->bridge in their leave callback rely on
> that: mv88e6xxx_port_bridge_leave() rebuilds the port VLAN maps through
> mv88e6xxx_port_vlan(), which still counts the failed port as a member
> of the bridge, so the port and the other members of the bridge keep
> forwarding to each other in the switch although the port is now
> standalone. The rollback also sends the copy of the bridge taken before
> the join, without the tx_fwd_offload the joining switch set, so
> mv88e6xxx skips the remap of the bridge's virtual device in the PVT.
> And unlike a leave, the rollback does not undo what
> dsa_port_switchdev_sync_attrs() set before it failed, so the now
> standalone port keeps the bridge port flags (learning), STP state and
> VLAN filtering of the bridge.
> 
> Undo the join as a leave does: take the bridge as it is now, clear
> dp->bridge, send BRIDGE_LEAVE, then reset the port attributes with
> dsa_port_switchdev_unsync_attrs(). When switchdev_bridge_port_offload()
> failed and nothing was synced, the reset leaves the port as
> dsa_port_bridge_leave() leaves any port: standalone flooding without
> learning, the forwarding state, and VLAN filtering changed only if the
> bridge's setting differs from what the switch needs standalone.
> 
> Fixes: 5961d6a12c13 ("net: dsa: inherit the actual bridge port flags at join time")
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
> ---
> v2: new, found while reviewing 5/7; also resets the port attributes
> that dsa_port_switchdev_sync_attrs() set before it failed.
>  net/dsa/port.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/net/dsa/port.c b/net/dsa/port.c
> index 7ebdc9ce6b92..f07064384f34 100644
> --- a/net/dsa/port.c
> +++ b/net/dsa/port.c
> @@ -548,7 +548,14 @@ int dsa_port_bridge_join(struct dsa_port *dp, struct net_device *br,
>  					&dsa_user_switchdev_blocking_notifier);
>  	dsa_flush_workqueue();
>  out_rollback_unbridge:
> +	/* Undo the join as dsa_port_bridge_leave() does: drivers see the port
> +	 * out of the bridge, and the bridge as it is now
> +	 */
> +	info.bridge = *dp->bridge;
> +	dsa_port_bridge_destroy(dp, br);
>  	dsa_broadcast(DSA_NOTIFIER_BRIDGE_LEAVE, &info);
> +	dsa_port_switchdev_unsync_attrs(dp, info.bridge);
> +	return err;
>  out_rollback:
>  	dsa_port_bridge_destroy(dp, br);
>  	return err;
> -- 
> 2.53.0
> 

Please review this patch.
https://lore.kernel.org/netdev/20261207022358.37700-7-mmyangfl@gmail.com/
