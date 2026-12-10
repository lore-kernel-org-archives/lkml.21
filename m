Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938335;
	b=xrnXyjrnQpvQOAYOa+1nXN6AQrlrC/+zI0tth9+0jKxIAwjrOTmUlTGjmbTa8sf+WK4h
	 p9ZTzd+027VaYRjCm/pFu/j0hwh1t1RcUJbIZofiTF9bes9TyzT8ZrlcZmw8KeAXQp/Gl
	 ekZZyXSnvAQfiEo+fMtIfD2d6h89UZIF03hr27Au+7mJg9jhRozEIKT5cPdMgImpOVaQW
	 VpD+8oqP/uWM5/3+isi98YhGqoGTWaP4o/lxtGNpSL9oCFKKNIqss7eWVqYbdHW5YSDVv
	 P5AXRCPe31DioMXNFzey1JqnamlwcBA0Sargo2V2JGyec4coPnrf/3Jjvv8ZSUwgAWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=LBb657agYG2+quZXejmEFISybHHB8lsaAxao+Ch90V8=;
	b=SzN4kbm6vE0Rgp2mi3BDX22qmj/YD5xtX34Z5H51dgXVBsX/uUifocAwucE+xs9FO+Qu
	 pmuhkHTrhNTx73GuF6SB7b4LM8gjku6E4QL5YRd3ajVRvFhLf8S6r7w8e+jDMvctRGBBz
	 k7D2/tALrWxKZ1Cn4RdbguVL3Z4N4bIZz8Vfibl5pdzFGak8h5VU2bfjwcu+p/ClkAMGh
	 vrWFaneYePuvx63GMupJ1Y9MxLB//NEJu9IbzAdsyY3iXbB8hWcwaenTGNT5wjnUN+Dte
	 f0IBkWHxWSVIc+aPvU7RYZaEb7xxUFpTLzvpJoOgelvQxcqb+ap6ZG9PatbdhNDrAtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNpMfJFE;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD2C606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DD2C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNpMfJFE
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f01f296937so1579465ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938334; x=1797543134; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LBb657agYG2+quZXejmEFISybHHB8lsaAxao+Ch90V8=;
        b=GNpMfJFExkIo+A54JwUzMXMjihN0fjopqRsy0VfC9/5AoC+pn8glX//h4J83YzTo4y
         VP2FtcGEYpeL3JYBEPGoZosZVGVVyxPZrOaMVY63u5/aaTKInATS94zXbJwXDgdxia/A
         YWvrN0Vs7VKO9NMvPfkaqToqQf/wTcFGObJ7DkWg5IwJ9UaLF9QFMMiQUU179ASMiGzR
         6rE9eHL3MUhimSmJpiaXNwIWskJKbxX7JucTxTR48sYwHSg97jcSyRiAGYKJ1cEHuxTx
         ws5hQpITMs8D6iVvkdIl9P1NvTyF4+ZHfroVtKNqmFx8FxX0wWw3R9vtiWKHKnZH2NdL
         6APw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938334; x=1797543134;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LBb657agYG2+quZXejmEFISybHHB8lsaAxao+Ch90V8=;
        b=EmhhW5QL+Gob5YE2dyxLDNN3tJiQNoV4J9WAsjPLp2N28AS9/vf9UUNIy1zCX3aao/
         nHwKqTooz3XhG+Yq3gl+MtgFwjvq+wkJpkZzh1PlyV0AgEWYLxts1KweCmPLKay+zK2T
         +oqCSqDj4m5PxDjbkdEHiWqEJ0QO+n6s8FUfbg6bPfh6a/ynDoAdi32dNYDRQfLsR0zo
         +S6yIhvnM1vlSYQGkvNBfQkdd0KwQ6vBuzNVAnPuLbM1bqSWjpHH8B1620E3Qe+0jfnU
         Dc8GbvrTb0U6C9GsEmg2pLKGEAEy56zGjoYgP50O9eMV1/MEWxNRKNiFCerZTKYx5GYf
         Nuyg==
X-Forwarded-Encrypted: i=1; AL+hErHzlec6XrsXylZN2AKFiakI9XQ5376BvZyyOSwBPRON6MXZn9qzMtNTUoo556W7YDjwL/LLZJlAMuuQ9+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyFbFg8Uw8pjCquf+REFiFZcexlhFHETWuSXWTkJsGbKOntIaQ
	Mh6/kyQC5FwWtb/kek394ng745pcZN/Gp8t2ZR5Y7XgTzB+3lisEEvU0
X-Gm-Gg: AZFdTZdkuf4YH0oKTsf/jFlgNGi3Fs4Hw09EZm4/MySjP82m/gonlM3uBDSzDG9PA0a
	kVTQdxMx7eJlZ+R7d+SrRgG1FYWBrckfxNQaVjmhimeWHlkCphVShC5bI4XCdsK6QJG2sx0FNkL
	uhoI9lHhotczZHo0vyC1eJms8MC8C3XMVML/EUmqcFW0MZ4xWop9CUeyFBYaL1X3gKoMOQddimO
	HwR8ydvHXCU6QmNt8flWDX/BgVZqt+9Sr3Z43XqRdydpqx+HTNfbDF6CuOMHb+J+g1KDRsDQM7H
	NcpyzyqtcwF53oOQn8xW0bACFMQhGFrabXurRwEbpPsudYqDpz38kla+Ias0FcIHgpGnvbJ20+p
	h8qViITmbLbTjQ4JJChIDkANKactRYQBmR03Z9mgwpOc9lV0fTu7DxV+wUg0sDzR6qZbLZSBQ8z
	iv9tZ3VxtLRon3++9OX/jctKIyyLrsWtRy2DfOtL9CFcPaHgLR3hVAFiHYpPpbzUzt9erPkVWpK
	ZHZ2wSHF7LPD53Swsr07I1PZTLYKdszldi9GCTwWWb/LGU33vvzan2cJAOMCCQtLEzlTZ2IEVxH
	m4JpudL5fPIpUrQdcuIJ+458
X-Received: by 2002:a17:903:1a4d:b0:2f0:96e5:1850 with SMTP id d9443c01a7336-2f47bc323d5mr6009735ad.58.1796938333851;
        Thu, 10 Dec 2026 13:32:13 -0800 (PST)
Received: from localhost ([2a03:2880:ff:8::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a19b0sm1606725ad.42.2026.12.10.13.32.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:32:12 -0800 (PST)
Date: Thu, 10 Dec 2026 13:32:11 -0800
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
Subject: Re: [PATCH net-next v8 2/3] vsock: factor out connected socket
 matching
Message-ID: <axsaW/AI7l7o0TU2@devvm29614.prn0.facebook.com>
References: <20261209145249.143330-1-physicalmtea@gmail.com>
 <20261209145249.143330-3-physicalmtea@gmail.com>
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
In-Reply-To: <20261209145249.143330-3-physicalmtea@gmail.com>

On Wed, Dec 09, 2026 at 02:52:48PM +0000, Jia Jia wrote:
> Extract the connected socket lookup predicate into vsock_connected_match()
> so the virtio RX batching path can reuse the same matching rules.
> 
> Keep the peer address, local port and network namespace checks unchanged.
> 
> Suggested-by: Bobby Eshleman <bobbyeshleman@gmail.com>
> Signed-off-by: Jia Jia <physicalmtea@gmail.com>
> ---
>  include/net/af_vsock.h   | 10 ++++++++++
>  net/vmw_vsock/af_vsock.c |  9 ++-------
>  2 files changed, 12 insertions(+), 7 deletions(-)
> 
> diff --git a/include/net/af_vsock.h b/include/net/af_vsock.h
> index 5549298c1ec6b..e2fe5c0390dae 100644
> --- a/include/net/af_vsock.h
> +++ b/include/net/af_vsock.h
> @@ -330,4 +330,14 @@ static inline bool vsock_net_check_mode(struct net *ns0, struct net *ns1)
>  	 */
>  	return mode0 == VSOCK_NET_MODE_GLOBAL && mode0 == mode1;
>  }
> +
> +static inline bool vsock_connected_match(struct vsock_sock *vsk,
> +					 const struct sockaddr_vm *src,
> +					 const struct sockaddr_vm *dst,
> +					 struct net *net)
> +{
> +	return vsock_addr_equals_addr(src, &vsk->remote_addr) &&
> +	       dst->svm_port == vsk->local_addr.svm_port &&
> +	       vsock_net_check_mode(sock_net(sk_vsock(vsk)), net);
> +}
>  #endif /* __AF_VSOCK_H__ */
> diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
> index 44cee74519555..52640f7e15565 100644
> --- a/net/vmw_vsock/af_vsock.c
> +++ b/net/vmw_vsock/af_vsock.c
> @@ -324,13 +324,8 @@ __vsock_find_connected_socket_net(struct sockaddr_vm *src,
>  
>  	list_for_each_entry(vsk, vsock_connected_sockets(src, dst),
>  			    connected_table) {
> -		struct sock *sk = sk_vsock(vsk);
> -
> -		if (vsock_addr_equals_addr(src, &vsk->remote_addr) &&
> -		    dst->svm_port == vsk->local_addr.svm_port &&
> -		    vsock_net_check_mode(sock_net(sk), net)) {
> -			return sk;
> -		}
> +		if (vsock_connected_match(vsk, src, dst, net))
> +			return sk_vsock(vsk);
>  	}
>  
>  	return NULL;
> -- 
> 2.53.0
> 

Reviewed-by: Bobby Eshleman <bobbyeshleman@meta.com>
