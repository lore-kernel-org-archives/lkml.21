Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938391;
	b=vkZ1+BdqJgUonbK2/1zhHkHJzt1zeoFLnMAqORm3ohybFAhaSYPGlpokww/hAJRKVu1w
	 CyGJ2MH+y/zEi1DpLPp00ymE6AZXxgY9CnJGwuXT2427fixMYMb4sowBFxvNpWoBBXI4m
	 WMPLXuyZfDCtkYEHb8HUHNA8+54j85zhW6h/4Jci9W6fZ9IYhppjjePBGkzkr3Wus7C7s
	 urfJcJ2LZiiiaWsv/scpO5JlNckFbvW70YUbYutFLFokBhHIC9zOMyzUYVP+gC7chPXBT
	 OTYd74emQZ2/F9keJxErQEN4goKLcxMAU01DlLHRPIEvJfmhydI3U76hS+9AnLkbulg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=FuvvgENELxyxvUtYTs2ATrK7X+ujpj/7pSJlKY4le3k=;
	b=rDsk6dEJWUyHrLX0ZE4+arb6K5K6vmU6tDvyG30GLmS/aj5VXnANTFOIMUizyAwxl2qN
	 oQqYUskaOieH/0/KJd0TeX8WEHWkwJoS2ENLal6A3p1njd9J1AwZ4gRP7VNfAR03of7xo
	 znocbTvPBHrDDsYT/3pw9I8Isq/cfAPKt1Msndus0pUwc+P1gj+nfGbP8Jh5pS0t5v9Yk
	 MIpVK9WxNhooYqknKOTv1DEIN8B18hGPiDJPL5qSWBd3sc6OEJalbRqJBDoRk1erwktHA
	 Q9x5xjCIawVozf1K2dKBYvsDgorHAbzjlLjUQ0NvNc95LMQQXLha58sLgMh+Y/9jQgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=evrBSeaM;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7940606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7940606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=evrBSeaM
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so162057a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:33:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938390; x=1797543190; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FuvvgENELxyxvUtYTs2ATrK7X+ujpj/7pSJlKY4le3k=;
        b=evrBSeaMv4J3bDHkAbgbLLIMXFHATsP37wFySDVbb1FqmgHaBg8+cUcPl4TSC0DXoD
         zZrwfubJjewIdvxPY56Ui8+pm7w3kao/u56zAqetYgE3Q83CAHB82ZTEk6xOMzAxB92n
         aEZakX+fVrsy2azNggnSCHbS8FQ2COCldeHzUcSGDEiN0dxcMGz22/39zywgjvTEzpPY
         cc7YzzOLF7fxftbAmsXjO6Em2Ki860aaO2edaOlSvEiZT5o3CpdSzPxKD3dm1JiU2f4y
         jSE8ouR2RSUkOM6D2TZHYFbLIIEIDf0Lve1IC6RjxgeP3YEx+6yJCcStE0XEtLuK1Y40
         UZpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938390; x=1797543190;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FuvvgENELxyxvUtYTs2ATrK7X+ujpj/7pSJlKY4le3k=;
        b=DcFwbq+wHa9iNKVBAsfcb3gk0gfpnL9cvuiEnglspUmEPa08pR4ty6qb3IQKaN9OVM
         R/6f9bfBZRBsORsWw71K4iu3TP4o+i6iu/bhsZzVu6ccf+hwd6dXIUUH2ANth223XAvs
         70zk9N3MgrN8vqitzyguFm8GZ9Y4tW3ITP3zXvPQ65yjRO/5OXTQej/8a123VLAKLOeU
         QloE78a+kqsmmrC/q07x82Zr54IhlImUUpuZV5rzNPOBR6Yr+xkbC1CEU+wkC8cI6Jt4
         mJetFdMjEiNQnduvrjuUbnBCOYjD7WZfP1BtroBr9odAVp9AsYapj8JWRUm2KNHmPg3c
         M7+Q==
X-Forwarded-Encrypted: i=1; AL+hErEIobFsFYTdkUzaY7uVYWt/jVVy66B8sTJawPpSprvTFXikcfOH+AQV9vUNBZUy+pGgp7SnXt3iGo1dh6U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjMx1cqzjD9VFXXgtlPgo1O4apUPh6+rm6Du231VU8e9SSuPgV
	uQJMrQ7jPWuqKNSPf8MNoJSlpxsfv53P1KebLeHDuMXW3or+cEHpjCxK
X-Gm-Gg: AZFdTZePvbhJs7nSFeyXZbCcFmElyw8AdhGXmWg8/vhDXOEdFy0nHn/6A2ltkeUWTm0
	ULakLmP0cBXcaOPW325glAjSgbTdU5MvszWgvGr2nombtczxbxW+GH+djpzjt1fFeQApBfvrSt0
	+XILX6osMavVSO9Gesyi4WMAcFLzNUlfSrfxSnfNeHOuGTcR13A1XXylaM90VdnwcGLzmrtPXPn
	1rJUZp3La2hsSmW21HHgAgVGZcz15j+TGu/Mmf5ay/uC0K5JgTsvqMnFPdMpwRGZUqKvUgaVlFx
	chZ9I/Ej0HuJUgzMd14SmQDq07AO/+338UPPTCEEaR8o5hLNFq6SbKISSLfCiSStgyBCOed7L6i
	871/pRws1XqCgxo88SJvErtdjoDZVxcBAhkzX+aUq9VYs5VW6broxRFNcvFqtfeRhB0MhF2qSqi
	b5YmhFJyezhpLkNrARiDAY2X9/6pc1FE1K45Y5pBvEu/xldnziFuKJOvSEjPPqHKtMA8tc0JlQS
	Rl175Uh9TFfkwRSqBRzhTB1V2z0bzSnWfxcBAELjBHleYO5LlfAJ7EJIz0gFPsBsOgsmHMnRuZw
	n686KGBGrJcYz2pTEPM1h9oHVXM=
X-Received: by 2002:a17:90a:d88c:b0:3b4:aed:d423 with SMTP id 98e67ed59e1d1-3b8ba834872mr333174a91.57.1796938389992;
        Thu, 10 Dec 2026 13:33:09 -0800 (PST)
Received: from localhost ([2a03:2880:ff:4d::])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b9587b34sm626059a91.16.2026.12.10.13.33.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:33:09 -0800 (PST)
Date: Thu, 10 Dec 2026 13:33:08 -0800
From: Bobby Eshleman <bobbyeshleman@gmail.com>
To: Jia Jia <physicalmtea@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>,
	virtualization@lists.linux.dev,
	"Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>, kvm@vger.kernel.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v8 1/3] vsock/virtio: split socket lookup from
 locked RX processing
Message-ID: <axsalKPCagmKdB6c@devvm29614.prn0.facebook.com>
References: <20261209145249.143330-1-physicalmtea@gmail.com>
 <20261209145249.143330-2-physicalmtea@gmail.com>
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
In-Reply-To: <20261209145249.143330-2-physicalmtea@gmail.com>

On Wed, Dec 09, 2026 at 02:52:47PM +0000, Jia Jia wrote:
> Split virtio_transport_recv_pkt() so socket lookup is separate from
> processing that occurs while holding the socket lock. This prepares the
> receive path to retain a looked-up socket across multiple packets in a
> later change.
> 
> Keep virtio_transport_recv_pkt() on its existing per-packet locking path.
> Pass the caller-provided network namespace to the locked helper so reset
> handling retains its existing semantics. Preserve source validation and
> failure handling.
> 
> Signed-off-by: Jia Jia <physicalmtea@gmail.com>
> Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>
> ---
>  net/vmw_vsock/virtio_transport_common.c | 132 ++++++++++++++----------
>  1 file changed, 78 insertions(+), 54 deletions(-)
> 
> diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
> index f225f53ed4bab..bebf63115b263 100644
> --- a/net/vmw_vsock/virtio_transport_common.c
> +++ b/net/vmw_vsock/virtio_transport_common.c
> @@ -1774,6 +1774,80 @@ static bool virtio_transport_valid_type(u16 type)
>  	       (type == VIRTIO_VSOCK_TYPE_SEQPACKET);
>  }
>  
> +static struct sock *
> +virtio_transport_find_socket(struct sockaddr_vm *src,
> +			     struct sockaddr_vm *dst, struct net *net)
> +{
> +	struct sock *sk;
> +
> +	sk = vsock_find_connected_socket_net(src, dst, net);
> +	if (!sk)
> +		sk = vsock_find_bound_socket_net(dst, net);
> +
> +	return sk;
> +}
> +
> +/*
> + * The caller holds sk's socket lock.
> + */
> +static void
> +virtio_transport_recv_pkt_locked(struct virtio_transport *t,
> +				 struct sk_buff *skb, struct sock *sk,
> +				 struct net *net)
> +{
> +	struct virtio_vsock_hdr *hdr = virtio_vsock_hdr(skb);
> +	struct vsock_sock *vsk = vsock_sk(sk);
> +	struct sockaddr_vm src;
> +	bool space_available;
> +
> +	vsock_addr_init(&src, le64_to_cpu(hdr->src_cid),
> +			le32_to_cpu(hdr->src_port));
> +
> +	/*
> +	 * The socket may have been closed or reassigned after lookup but before
> +	 * its socket lock was acquired. Listener sockets have no assigned
> +	 * transport.
> +	 */
> +	if (sock_flag(sk, SOCK_DONE) ||
> +	    (sk->sk_state != TCP_LISTEN &&
> +	     !vsock_check_source(vsk, &t->transport, &src))) {
> +		(void)virtio_transport_reset_no_sock(t, skb, net);
> +		kfree_skb(skb);
> +		return;
> +	}
> +
> +	space_available = virtio_transport_space_update(sk, skb);
> +
> +	/* Update CID in case it has changed after a transport reset event */
> +	if (vsk->local_addr.svm_cid != VMADDR_CID_ANY)
> +		vsk->local_addr.svm_cid = le64_to_cpu(hdr->dst_cid);
> +
> +	if (space_available)
> +		sk->sk_write_space(sk);
> +
> +	switch (sk->sk_state) {
> +	case TCP_LISTEN:
> +		virtio_transport_recv_listen(sk, skb, t);
> +		kfree_skb(skb);
> +		break;
> +	case TCP_SYN_SENT:
> +		virtio_transport_recv_connecting(sk, skb);
> +		kfree_skb(skb);
> +		break;
> +	case TCP_ESTABLISHED:
> +		virtio_transport_recv_connected(sk, skb);
> +		break;
> +	case TCP_CLOSING:
> +		virtio_transport_recv_disconnecting(sk, skb);
> +		kfree_skb(skb);
> +		break;
> +	default:
> +		(void)virtio_transport_reset_no_sock(t, skb, net);
> +		kfree_skb(skb);
> +		break;
> +	}
> +}
> +
>  /* We are under the virtio-vsock's vsock->rx_lock or vhost-vsock's vq->mutex
>   * lock.
>   */
> @@ -1782,9 +1856,7 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
>  {
>  	struct virtio_vsock_hdr *hdr = virtio_vsock_hdr(skb);
>  	struct sockaddr_vm src, dst;
> -	struct vsock_sock *vsk;
>  	struct sock *sk;
> -	bool space_available;
>  
>  	vsock_addr_init(&src, le64_to_cpu(hdr->src_cid),
>  			le32_to_cpu(hdr->src_port));
> @@ -1808,13 +1880,10 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
>  	/* The socket must be in connected or bound table
>  	 * otherwise send reset back
>  	 */
> -	sk = vsock_find_connected_socket_net(&src, &dst, net);
> +	sk = virtio_transport_find_socket(&src, &dst, net);
>  	if (!sk) {
> -		sk = vsock_find_bound_socket_net(&dst, net);
> -		if (!sk) {
> -			(void)virtio_transport_reset_no_sock(t, skb, net);
> -			goto free_pkt;
> -		}
> +		(void)virtio_transport_reset_no_sock(t, skb, net);
> +		goto free_pkt;
>  	}
>  
>  	if (virtio_transport_get_type(sk) != le16_to_cpu(hdr->type)) {
> @@ -1828,53 +1897,8 @@ void virtio_transport_recv_pkt(struct virtio_transport *t,
>  		goto free_pkt;
>  	}
>  
> -	vsk = vsock_sk(sk);
> -
>  	lock_sock(sk);
> -
> -	/* Check if sk has been closed or assigned to another transport before
> -	 * lock_sock (note: listener sockets are not assigned to any transport)
> -	 */
> -	if (sock_flag(sk, SOCK_DONE) ||
> -	    (sk->sk_state != TCP_LISTEN &&
> -	     !vsock_check_source(vsk, &t->transport, &src))) {
> -		(void)virtio_transport_reset_no_sock(t, skb, net);
> -		release_sock(sk);
> -		sock_put(sk);
> -		goto free_pkt;
> -	}
> -
> -	space_available = virtio_transport_space_update(sk, skb);
> -
> -	/* Update CID in case it has changed after a transport reset event */
> -	if (vsk->local_addr.svm_cid != VMADDR_CID_ANY)
> -		vsk->local_addr.svm_cid = dst.svm_cid;
> -
> -	if (space_available)
> -		sk->sk_write_space(sk);
> -
> -	switch (sk->sk_state) {
> -	case TCP_LISTEN:
> -		virtio_transport_recv_listen(sk, skb, t);
> -		kfree_skb(skb);
> -		break;
> -	case TCP_SYN_SENT:
> -		virtio_transport_recv_connecting(sk, skb);
> -		kfree_skb(skb);
> -		break;
> -	case TCP_ESTABLISHED:
> -		virtio_transport_recv_connected(sk, skb);
> -		break;
> -	case TCP_CLOSING:
> -		virtio_transport_recv_disconnecting(sk, skb);
> -		kfree_skb(skb);
> -		break;
> -	default:
> -		(void)virtio_transport_reset_no_sock(t, skb, net);
> -		kfree_skb(skb);
> -		break;
> -	}
> -
> +	virtio_transport_recv_pkt_locked(t, skb, sk, net);
>  	release_sock(sk);
>  
>  	/* Release refcnt obtained when we fetched this socket out of the
> -- 
> 2.53.0
> 

Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
