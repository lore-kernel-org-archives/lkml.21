Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719067;
	b=pqPpqnGVRp6XliKMwWAQ9POX6wBZhKoajHjQylzNpRpHqhfoJm6hRvJKEdg6fnK4/Dcn
	 i0vZzJUErdRRxg8uOiD4jeaSH3jDwZALZhhJsptQoSTbhRFWeo4iPyQCzVQZWq6sb6GGi
	 /jO8RSo3TSl1O/FYNeFUCwWlY1av/GpAbJ9cVPwpdnaG5J0aipXKTKm3fsLdUje1fsmgo
	 JIy0Lsy6chsJAKl7uVg96AfGJ8xBVdpA3JFFIPdlfk9xJe1C7Yn2H7JhP77HeoeFdII4L
	 RiQlh0rPELf6pswhgidEoKMoyXX0KvisZ8Rz7Z/ptq6VRvDc/TVmIN8jk8DEa/vyN9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719067;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uQtMKiLF1bn9jnXrVvFHmN1cpCgirZA8Wet9bo4yeBI=;
	b=CeVEN6DCm112dvLLBL7AezzQpZiLd55TilY927ekcWlRLBspvJ/EST0i9wlS84utzvzL
	 94RGElvEU6vV3LG1mPix8GEWtYm7QGOdkSvATTaRNCi2yhQbvoHga1vFdz+aL9kRV91GP
	 TCdGxEb3Km817i7rC35Uykp4uKwmFyub/vgg+VNsclHlvpb+EXgrs+Q1ukvMgciFKEjc1
	 2j+XvGnP3mw6spFraYU8XTif9Nrw+J2mvAG4dl7ZNp0KP1EWmUozvBCGqZb+U0fzclVU7
	 UmhzgcoQD3hjCsN6jraTiGBqVyS+QJ4xd2bf9uxe77vS+1eo9eOBcia1WjZqubKPQlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="B/bsmwGY";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="SW/Pa7Ey";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6288D606A69A
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 08:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6288D606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=B/bsmwGY;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SW/Pa7Ey
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796719066;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uQtMKiLF1bn9jnXrVvFHmN1cpCgirZA8Wet9bo4yeBI=;
	b=B/bsmwGYoQxaGI2UaKkS4nasd8DZa602gUJQx+Wdl6/3XGWLC/sxhhVLfcdTHkpZlppuWI
	n7W0kw7Ivi2t6STvflu+3/9mTZZEAZrMS/9xvoxKQS28dbG0nB1vnIk+JRB0m99n4ScGiR
	MZjTCOtLc09/I0qCWkDZNnYeSAQfZ0o=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-450-vCBdUuNHNJ2-c5eYM3j9kw-1; Tue, 8 Dec 2026 08:37:44 +0000
X-MC-Unique: vCBdUuNHNJ2-c5eYM3j9kw-1
X-Mimecast-MFC-AGG-ID: vCBdUuNHNJ2-c5eYM3j9kw_1796719063
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4a20e41008cso29413845e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 00:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796719063; x=1797323863; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uQtMKiLF1bn9jnXrVvFHmN1cpCgirZA8Wet9bo4yeBI=;
        b=SW/Pa7Ey+4pJWVRUfvyTvWheQbTajsn+SjLy8jILe4DF9/JwbhRiGvq3kEQU08EZXL
         /Upj8uhpWvSL8uBwq4bX3WhY5H1pIH2A3FCZNWtD/t4BZOga397bWKNnR7zr7Cw4V36+
         clbnuK8j0HF+hFOlF57mET7IeJJ+27Q3/v3+3yJlbg2AOtupeKyog2+oZwWqgFVN9IdN
         GYiapz4P9Y7gTHP01Tdr63przLwB37wEapbBbeDOgeRHrXwemqW9rMgCdcx/VejOlZP+
         7HqTtx99OHyG4HoDygXyE6vY9npudcfrv8qvIqIFVvLsj78yL03dzanp0k2hplK12yH0
         LVJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796719063; x=1797323863;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uQtMKiLF1bn9jnXrVvFHmN1cpCgirZA8Wet9bo4yeBI=;
        b=13VMJrhWElVO0Egp9luIPMNAafzscsb4A5PdzaxghqwPxS7lOVseWoFQWbHO13pGNh
         mse+F0F+ghUyy0l7zr88CupnuCL+SVqMM9Lc98ZTKP5wbl3viIvVejAzZ1E0DqOCJ0CS
         8pr71QcqmFSkhv3lugFiot/toXJabRoJ6KWlSZnLNO4AFvEOoVtBDu3bQWt+VhFjufQT
         i8Z3ApJEKoGDtQ+G5NFe1goHR4PO5l4OPwJ93My5ExCcu2MjGKEpZCx3NiNCJFuw+z4T
         /I8D+KyLA84fXslURcSImXTPNq80A3XnWXw5ldkUGG4+843Vs45XCGW7MVDUpMRfTnxq
         yi5w==
X-Forwarded-Encrypted: i=1; AL+hErExqCrwNyOYnOfwgH045cmqa9L61CjPW378Ae5LFDcadSzKosuTkXIPprZmLUmxe303a89M389sZeprlFM=@vger.kernel.org
X-Gm-Message-State: APuU4Z++hhKaxcFgcyQinwLGF44pnOJyAoy4l/MC405yaJIybEV4aqRC
	IyN2F3K3ny+LRlh9tdKOsZebfkODfiZJoJfULSPquEu2iedRZ4iXE1Q2KV9FI5Ug70bInRHA/bl
	BQus5GzN3mEFXq/TpP4vfvfIf4ILA0jqTfSWTdS/GWCFWIUhVyiDD60Tv6L2FUix8eQ==
X-Gm-Gg: AZFdTZevRBC9IjAByM3qX2hJZoD/6QWTGdFEzYaobdHgN9+1Cl8f/qnUf4/RZ0cxoFW
	os7pVD3nQjoEf+KQvP3wlJ1jincxeFuEorLPrxZurOHJtCNe/HhGJu2VB5fpj4cFvDAhhSCLFa7
	1nE67Qqy6bwMJ02Y5/IDYTTUxlULEm0cVdBJFLWjx0jUhuxhmRBPqzuLeTxjnAYTI4XzXoooAr6
	BNjn0+ClADwLFYYLizo0F3rOwSZS8vR5eveBk7jeHOdPHzoUw1l1Mw4Xla98jl6lFYWZ3i99aOs
	vf9X5KWQIQ8ax2I7Bf3OcXgFJmT/RuYEmh52A+vN2cFZxscD2Bu67U8ceQ5SMGbSiZacJDIBAPi
	HlcxAcZkuR1LVi/wVgulgvvrgxbBHFHe1Mi7q2THw
X-Received: by 2002:a05:600c:3b04:b0:4bb:db77:2a5f with SMTP id 5b1f17b1804b1-4bbeb8bcf84mr248607775e9.28.1796719062910;
        Tue, 08 Dec 2026 00:37:42 -0800 (PST)
X-Received: by 2002:a05:600c:3b04:b0:4bb:db77:2a5f with SMTP id 5b1f17b1804b1-4bbeb8bcf84mr248607385e9.28.1796719062489;
        Tue, 08 Dec 2026 00:37:42 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dbf82ff3adsm9147676f8f.19.2026.12.08.00.37.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:37:41 -0800 (PST)
Date: Tue, 8 Dec 2026 03:37:38 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: Jiaming Fan <fan.jiaming@hotmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Yunjian Wang <wangyunjian@huawei.com>,
	Zhao Gongyi <zhaogongyi@bytedance.com>, kvm@vger.kernel.org,
	virtualization@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net 0/2] vhost_net: do not spin on TX errors that a retry
 cannot fix
Message-ID: <20261208033649-mutt-send-email-mst@kernel.org>
References: <20261206132636.17250-1-yanhaishuang@cmss.chinamobile.com>
 <20261207085801-mutt-send-email-mst@kernel.org>
 <20261208024322.10786-1-yanhaishuang@cmss.chinamobile.com>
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
In-Reply-To: <20261208024322.10786-1-yanhaishuang@cmss.chinamobile.com>

On Mon, Dec 07, 2026 at 06:43:20PM -0800, Haishuang Yan wrote:
> [Resending with the lists on Cc, the first copy reached Michael only.]
> 
> On Mon, Dec 07, 2026 at 08:58:01AM -0500, Michael S. Tsirkin wrote:
> > So we are trading a ton of performance for ... what exactly?
> >
> > You send a ton of bad packets, break your networking. Why is this an issue?
> 
> Fair point for patch 1. It costs throughput in exactly the case the
> retry was added for, and the case it fixes only hurts the guest that
> sends the oversized frame. As Jiaming pointed out, Zhao Gongyi's tun
> patch [1] makes tun reject such a frame with -EMSGSIZE, which both
> handle_tx_copy() and handle_tx_zerocopy() already drop. So I will drop
> patch 1.
> 
> Patch 2 has no such cost: -ENOMEM still falls back to the single packet
> path, and only -EINVAL/-EFAULT from vhost_net_build_xdp() are dropped.
> The reason I still think it is worth having is that the same malformed
> header is handled differently depending on sndbuf. With a limited
> sndbuf, tun returns -EINVAL and vhost drops the packet. With the
> default unlimited sndbuf (XDP batching), the descriptor is put back and
> retried forever, so a single bad packet, e.g. from a guest driver bug,
> stops that TX queue until the device is reset, and the worker spins
> meanwhile. The guest only hurts itself, agreed, but the batching mode
> should not turn a dropped packet into a dead queue.

Why not? It might make debugging easier.

> If that is acceptable, I will send v2 with patch 2 alone (also fixing
> the missing \n Jiaming noticed and the now unneeded vhost_tx_batch()
> call before the drop).
> 
> [1] https://lore.kernel.org/netdev/20261129020508.70428-1-zhaogongyi@bytedance.com/
> 
> --
> Haishuang
> 
