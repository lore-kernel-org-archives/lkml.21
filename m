Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798093678;
	b=3vvZI90pKyx6m90O7B04MSoUsG1KoTbf6q5opMDPlNhOlS4KKzu74rGY+3MlNVXkZwpb
	 ApVV5MQ05YDPWJXeRTnOgQNjXhJ7O4hI3Pp/Wj0tDYrPAIpUPQiHt8u0qmM1Nz5P4DHT5
	 r7sB4rnic7/D5ioZdqjdz0c6fLBIvpLrxL99eURedVc5/LNkc+FctXnefVB4Rket6LzkC
	 XyfqAR2JQHlTCOKA0m1buf5bt07F19I3PvvxHGJPDWoQ75n8JB+rgCg7Atrv3iT1Ey8lu
	 VhA4NH03Lu2yjBno/E+fJqwCGHRqJOoEE4WOD0qszxLzVN/ceDb2phCDMXmwjuauNIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=yuAnaTbwA9NkwzT4KAssNhxxnbOa4FDSTPHd4ii7R6I=;
	b=faHqUwSn6433NTwKP4APKQmgaFWYk8XqAmEjvR83ziD50if5+XKLKaCPkmZcqS5ZvH2Z
	 2SZK+FZY9KKJ5UA9O66yBPnlviSioZFGAh+3TZ5wP+p6VecTi6zVb+TD66lvqhKWDz8Cm
	 fZiZAzvurvZLyfSGwlLvIAqc/F3WPhaamRgJD/hWdeem/jn0BLgpL9isHyf5CV6b6gCf9
	 /GkoM2Ag/isLaqWAY/Y3Y+d3J9TVWSZWftmMMmIYMAmy8YW0gca5jC25oQPY71AsI2SW7
	 GznETS8Yx7lkI6TaN1hJS5A3++g14nAzAeoRInFKyiEmFHmruhJDqbJOFnzGcVh7zTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nz8fouwn;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A826606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 06:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A826606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nz8fouwn
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c5c110dab9so1666753e87.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:27:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798093676; x=1798698476; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yuAnaTbwA9NkwzT4KAssNhxxnbOa4FDSTPHd4ii7R6I=;
        b=Nz8fouwnCdTlgfXUH5lUVYnFp3KhA6jHp75XsihwMAq/HZweGkeG4G46+3x3JztcoZ
         WEiCxIkZ/u0VCr/Si+kugkAxPI+WnsVC3COSGvX9EWE/ec5kdyJvqPIBtmMj1djGNxI/
         4jKIFCJ4RW48BzjLfADxn4NjogEL4oIjFrek69YdUa/v9Av8BHre/qRkJe3qWrPV4RTI
         iVG+3LAq07epCeVYsA3tmylGV4KourvHEG5jcxASiLnLD0FOz92+RaQEjbLnvrxH2Bnw
         yjQxYD7XR3PVcDUHQi6FEN8rFE9otJl4C2/azqLn+sFL6dTG6W5Z87L6cWzTMqPy3zPQ
         QEYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798093676; x=1798698476;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yuAnaTbwA9NkwzT4KAssNhxxnbOa4FDSTPHd4ii7R6I=;
        b=dVp8EvUrHzBMUzJXYSWRyNo5jdKy9jFvkXXtIw5nCFVdT6tuInt6qy/JEUYvn7eml8
         GcK3ZPm6UgG2pU6QfC5FdfAXszKPb0uSEPLomeGK+HR/PB9iKPyPPc+7PH9caRV96t+K
         F4WPXGff+B/vu/5hb6KL7NJCU9jiW97rWyUjoiZ0glEPZX04k03sms6K/wbLAFPepIlN
         tn7x9kfLhoXGuLQhX0z3rXFW4Vqg7/vm5j4nF3472nKej+qkWFzm49Lzp6IOm4u4DxQO
         /C37SpegWyW+NS1ZYT6i8o4ISz42qZOUBal+bgXQbPHdhOC30lT/fIa/MAAg6qbNLK4H
         zCiA==
X-Forwarded-Encrypted: i=1; AL+hErFFR2gRfRWyp1EtCq35Vt5s7RkjnG2vu67g3WiskxDscSEukN1lGPeoVelPlU4+d8Pfy2yt885i30V6opg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFg9yNyfDKkXXtxfR4NjjaKrfQg+5G4aY0biS9DBwARFCtqaI/
	6W80dSgGJ7vmvbzvADeZG3eAcqu3a3OFTekg/ZvIO6l28QaBVfCrKDgP
X-Gm-Gg: AZFdTZf7xv8a/Ogzk9GJzbo0da64T2pjqdlZp9C1WI0/oLlkYJZXgoeasF2xbHw7E3M
	o7IBpNjnDWQnW0iUqIoAyBwUbM7OZbHHlLd0p3L2RJPLfa01kZGSdicuZeIQgyQb3/++s05XG3O
	6W7OjRRJqXQgfTXH/8K3WwJbIdexZHqZrl3/Qp6tAhnQWSM0bm7lAjjKOtn3DaPj0Sut+eGtg+j
	1u7v6JyWnYdnPEiCOP2MJoSX/TBk1xbGuVrFOPZTsz5R7zU5XzDtYl/vJpJAx13JKzjyTLH0RpF
	R2BiXgcXTy40rK2k2TFlfFdZQHZkQPZoEqaoqYgSbExoBOEAfsX05gwk5uXZJqLU/VeRZN+W5zE
	RkI9f6f689HEpihx9D//1gSVc9PIAH/IO06xNMh0/7l+7x+yv9d52oRXwDNgmJsUOSV2wfyGOJR
	wPCJqYfIDlTBKL3lrGCYtamvzdAht2jD4N+mhx824Myz9b4ZwwZn14kHdSHT80dgq08BRYt670V
	XHSyMVGwWnRjUVvOziIQae6n8WKia3OXaFq3WrfJp9b2MVe02AffzdJWQ5GaRD2ZYaHLGVM+dU/
	MTQRaF+bWe+qTa1NZczvCfpGqu0nNWsfPytNVwAemPANWocis3Ug6a8cdFgbBsDtH9X1eoHVo1Q
	NuA9sAsLwR8RO45pyOmD3uK1Zq3rb50CLm0rV038c0Qofl+aaLX6gWlmn
X-Received: by 2002:a05:6512:b94:b0:5c5:85b8:2df5 with SMTP id 2adb3069b0e04-5c5a3ae5a9bmr2004815e87.1.1798093676089;
        Wed, 23 Dec 2026 22:27:56 -0800 (PST)
Received: from pc ([87.110.86.243])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c583a91aa7sm2762887e87.0.2026.12.23.22.27.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:27:54 -0800 (PST)
Date: Thu, 24 Dec 2026 08:27:52 +0200
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: Quynh Anh <quynhanhhh75@gmail.com>
Cc: netdev@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-kernel@vger.kernel.org, mst@redhat.com, jasowang@redhat.com, xuanzhuo@linux.alibaba.com, 
	eperezma@redhat.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, gregkh@linuxfoundation.org
Subject: Re: [PATCH net 2/2] virtio_net: whitelist the vq index in
 device-stats reply records
Message-ID: <fwcxf7kmfy4fwb74thn2uhdhw4dnyzx5ashn2kbtdulc4cqwtd@qewkccbmqf45>
References: <861d40964ccb42293ddbb2e2396cd011e311652d.1798075773.git.quynhanhhh75@gmail.com>
 <1386b2c790650136ff995bccb2d2ef49970d6d6e.1798075773.git.quynhanhhh75@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <1386b2c790650136ff995bccb2d2ef49970d6d6e.1798075773.git.quynhanhhh75@gmail.com>

On 24 Dec 08:42, Quynh Anh wrote:
> hdr->vq_index of a device-stats reply record is not checked against the
> vqs the driver asked statistics for. vq_type() maps every even qid to an
> RX queue and every odd qid to a TX queue without any bound by
> curr_queue_pairs, and virtnet_fill_stats() then uses qid / 2 as the
> queue slot in the output buffer:
> 
> 	offset += num_cq + num_rx * vi->curr_queue_pairs +
> 		  num_tx * (qid / 2);
> 	...
> 	ctx->data[offset + i] = le64_to_cpu(*v);
> 
> The output buffer is sized from the requested statistics
> (get_sset_count()), so a backend returning a record with a large
> vq_index makes the driver write 64-bit values read back from the reply
> far past the end of the ethtool stats buffer. With all device stat
> classes negotiated and curr_queue_pairs = 2, the first write lands up
> to ~3.0 MB beyond a 568-byte allocation; both the offset (vq_index up
> to 0xffff) and the value are fully device-controlled. An unprivileged
> guest user triggers it with "ethtool -S".
> 
> Only accept records for vqs the driver actually requested: 0 ..
> 2 * curr_queue_pairs - 1, plus the control vq (max_queue_pairs * 2)
> when control-queue statistics were requested. Records for anything else
> end the parse, the same way a malformed record is handled by the
> previous patch.
> 
> Cc: stable@vger.kernel.org
> Fixes: 941168f8b40e ("virtio_net: support device stats")
> Signed-off-by: Quynh Anh <quynhanhhh75@gmail.com>
> ---
>  drivers/net/virtio_net.c | 14 ++++++++++++++
>  1 file changed, 14 insertions(+)
> 
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index b2bf34a..9692950 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -5068,6 +5068,20 @@ static int __virtnet_get_hw_stats(struct virtnet_info *vi,
>  			break;
>  
>  		qid = le16_to_cpu(hdr->vq_index);
> +
> +		/* Ignore records for vqs we did not ask statistics for.
> +		 * vq_type() maps every even qid to an RX queue and every odd
> +		 * qid to a TX queue without any bound by curr_queue_pairs,
> +		 * and virtnet_fill_stats() uses qid / 2 as the queue slot, so
> +		 * an unvalidated vq_index writes device-controlled values past
> +		 * the end of the output buffer, which is sized from the
> +		 * requested statistics.
> +		 */
> +		if (qid >= vi->curr_queue_pairs * 2 &&
> +		    !(ctx->bitmap[VIRTNET_Q_TYPE_CQ] &&
> +		      qid == vi->max_queue_pairs * 2))
> +			break;
> +
>  		virtnet_fill_stats(vi, qid, ctx, p, false, hdr->type);
>  	}
>  
> -- 

This series seems to conflict with 
https://lore.kernel.org/netdev/20261116092445.3391334-5-lian@is.s.u-tokyo.ac.jp/,
Could you check whether the issues addressed in your series are 
already covered by that series?

About the patch itself - the comments in both patches could be 
significantly shortened. Much of the explanation is already covered 
by the commit message.

Per documentation (https://docs.kernel.org/process/maintainer-tip.html):
  "Instead, comments should explain the non-obvious details and document
  constraints"

Best regards,
Janis
