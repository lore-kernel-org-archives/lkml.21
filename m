Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001881;
	b=UZ6HyIQUS/SJyDoh13kpXEZzbau3GPx5SkYZTXJEal+YtpNYt5cckFHwkrqwFGMHd5ky
	 WqLbZJUGiTGVLif9x5LJkxOmI2clNt2f+NHYRZ2Nc1qohmIi9d8bFSWaNQlLBPS/w2VEd
	 W1hbHhYmnlddjKAYlNUnH8DNwr2mxw1E4e9cClLzYO39Q/0d+DEGL8zmwf2BkgT27Iwh8
	 bcHKMM93p/JEZ4/seZ7c6IsDTYLLw9Y8HdVCWmgz+yMG00WdbUb/KuH7lRASuyloXNf72
	 zV5KhUKFb140vCEkxyEo2yDoln4R9jKP2jPeEcE772raL0lgSQ3CQP+rqR792puOp1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MFJ7e8rG1Dam9L3Mjnp/Gud73dgGPn0lvPNHqs8fUqY=;
	b=TzDKyHgh/1OqvP47Ogge2SSmv3xvKaCC0V/OvpFBdnw73zkFma5bzp9QTsVraT82RXyq
	 p+ULC1wZvngR9cLPucZlt02UT8mbfLXbuxVqAoOUaGCvl4B8rv0NKTgClW28YkZVZs1qt
	 oRaA+FGvdxgq2Le1z35wJP6JUACt9a1yKlUIn+LIemQN0BM3/2ohCIK14YvAmBKOzZjr5
	 vRKHJnEOXNkmLXfXBhHz4dHDPE6EUjnnjCQXzNMLVDsTF0Pb57gRAsl3JTqiapzcheyUO
	 rL4f7qYVCflJq89AloyCvQii0GQVJlEZSN+bO99HY+4+U39zThkcKB2xZDFXq9cuXSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LOqfZyvc;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8931606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8931606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LOqfZyvc
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so12080205e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001879; x=1797606679; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MFJ7e8rG1Dam9L3Mjnp/Gud73dgGPn0lvPNHqs8fUqY=;
        b=LOqfZyvckJ7Bw+qLdVjAG0YvlJ2vyjmoKE9nc3CM/hFq8Ex0d6i1U/BcVcJXKsnyJe
         rya4i73Ps31nAymwRWAa2DOru2XiC4q9oZt5bCXDJ3sKRTh+FIHG9jdYBHnHXe/D/f+l
         Z42Q5SZGwwq8idlM7BAYTnfukqQyf/+H3L/9jnHEeL3EwSxhqWvKrg0mULg9akRxNy3g
         VqmHgzN2M1yFv6GS5TGo+Ds8gDqoEMqHL2SYj4vzbuhoSdKlM0KKuYRH0PetqVJ4qGeK
         SETlk+UhOozbcP/FMNOF9KN/e6d7ZTGPAd3mujfkcLs4LlDyCL8QvqzvDGcu3zn5Bzkx
         eynQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001879; x=1797606679;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MFJ7e8rG1Dam9L3Mjnp/Gud73dgGPn0lvPNHqs8fUqY=;
        b=JJunC1XNGENQEfyd98OKWpF0ZnGBOLhN6lK9rBX5WcsQtVEd3kQNWXvFTVwBJKAXdt
         H8v3R9STw7y6U65CAVXq8PpAVvHDcXAKr9tonm7RSbp2L/uIJQa9dz3xmdi13HHuo8mc
         b0ygUBl0ULFbjWwy50aAEqVeLBXW3h0r99FgcXh2Tj/9YuhOodGLvW4kj6xIY4bfV+IE
         2z/JYTcMUK3xvKgK98S646w22UnNHTTmLjR/dUgKP7M2PGlXLaft0bmNNtHB45/4yHjH
         tioVm6t2FIHi1rCPmUzwLFHUFcbgdxdbrGMTmT+eMyQl4AFhgNSCB12BvTRbLGW3kwFQ
         rrpQ==
X-Forwarded-Encrypted: i=1; AL+hErEJ+aM9l3iIJUhmj8G85uaYLUPj1M0bbumNND6GVHBLUSuwjRzyqruByw9qPzuHLjWkoaErdweFGp+6Pc0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EwL24wVB+j53VoWPQePMRyEBA1/NgHo0GswjiBdlSxsu/0dVt
	S2TsCd3w7RonV/O2UUzrbWSJDAkqf0jiXLkhJ2o8Xw1s3jDDPsjDLrSu
X-Gm-Gg: AZFdTZdKbKVCPXQjoVK2NIGG/wp+qBkkwDCVZX0hAtXAsv/KvcloQetjxevCIMYlhKg
	ESy6EJLSmIY4ayE/ezy85trXTaSxgU28BnpKI6jdE2lIk2FeRfNHzKK9wMFHGZF9+zD0zqTrhVF
	rBzHejStDo5vvps011NRoh6q3/B459HQOQuKZxSVb5yu7y1kg2Jah+hJV5M5uUoGlxI38srlafs
	T960tWslCkcrmcfv4gZYVx1oG6Hn2Tj0RIOn15ZfNfG1RNjbKMbJveL9GVDNN5UFQn1ZvhpAuqd
	mj5VThYZsZ8t6ruFKOgzu4e0ExpwJwOizb9jKVZhINgnn3AKJNHcX4s3YGFvm0nnGMzN4KRtdoI
	03fEmacySGeLyJcvnUNup+K3zudm+If0Edp6wsLmK/R6OqzmN2yVQconbx8kpZUN0dDEvURIdUr
	sYY8EXqIRAhvt8qknQl2dhqUZw40ZZz1QahpLLBvY/Xa2/FDqgT+D7KvgWSo+AFChwNVjH+0CCF
	WnjgQQRcszpGJnz+QJE4EfM5Mi0Fe7rwCbPhYFtB4z0E+jVAut2ilxOgsU10XfYyfik7MSBrW1Q
	iqcK0Mnr/AUqQeWk+F0xtumSnauJEYy2j4EQoEX4hSug0j5BwD5s4ihiN7/Kc6IQiA==
X-Received: by 2002:a05:600c:3144:b0:4bc:1ec2:10a5 with SMTP id 5b1f17b1804b1-4bc27a30d95mr58495185e9.27.1797001878917;
        Fri, 11 Dec 2026 07:11:18 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm55451255e9.0.2026.12.11.07.11.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:11:18 -0800 (PST)
Date: Fri, 11 Dec 2026 15:11:11 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Martin Belanger via B4 Relay
 <devnull+martin.nvme.dev.gmail.com@kernel.org>
Cc: martin.nvme.dev@gmail.com, Sabrina Dubroca <sd@queasysnail.net>, John
 Fastabend <john.fastabend@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Chuck Lever <cel@kernel.org>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon
 Horman <horms@kernel.org>, Willem de Bruijn <willemb@google.com>, Donald
 Hunter <donald.hunter@gmail.com>, =?UTF-8?B?QXNiasO4cm4=?= Sloth
 =?UTF-8?B?VMO4bm5lc2Vu?= <ast@fiberby.net>, Hannes Reinecke
 <hare@kernel.org>, Christoph =?UTF-8?B?QsO2aG13YWxkZXI=?=
 <christoph.boehmwalder@linbit.com>, Eric Biggers <ebiggers@kernel.org>,
 "Jason A. Donenfeld" <Jason@zx2c4.com>, Ard Biesheuvel <ardb@kernel.org>,
 Herbert Xu <herbert@gondor.apana.org.au>, Alistair Francis
 <alistair.francis@wdc.com>, netdev@vger.kernel.org,
 kernel-tls-handshake@lists.linux.dev, linux-nvme@lists.infradead.org,
 drbd-dev@lists.linbit.com, linux-crypto@vger.kernel.org,
 linux-kernel@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>
Subject: Re: [PATCH RFC net-next 1/4] tls: move the key install out of
 do_tls_setsockopt_conf()
Message-ID: <20261211151111.4f0c9007@pumpkin>
In-Reply-To: <20261210-keyupdate-handshake-rfc-v1-1-42c927f5b26c@gmail.com>
References: <20261210-keyupdate-handshake-rfc-v1-0-42c927f5b26c@gmail.com>
	<20261210-keyupdate-handshake-rfc-v1-1-42c927f5b26c@gmail.com>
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

On Thu, 10 Dec 2026 14:11:28 -0500
Martin Belanger via B4 Relay <devnull+martin.nvme.dev.gmail.com@kernel.org> wrote:

> From: Martin Belanger <martin.belanger@dell.com>
> 
> The next patch lets the kernel install TLS 1.3 keys for KeyUpdate.
> Use one function for both, so that such a key takes the same path as
> a key set with the TLS_TX or TLS_RX socket option, including device
> offload.
> 
> No functional change.
> 
> Signed-off-by: Martin Belanger <martin.belanger@dell.com>
> ---
>  net/tls/tls.h      |   3 ++
>  net/tls/tls_main.c | 117 +++++++++++++++++++++++++++++++----------------------
>  2 files changed, 71 insertions(+), 49 deletions(-)
> 
> diff --git a/net/tls/tls.h b/net/tls/tls.h
> index 60a37bdaaa25..1e7b2d1568ad 100644
> --- a/net/tls/tls.h
> +++ b/net/tls/tls.h
> @@ -147,6 +147,9 @@ void tls_strp_abort_strp(struct tls_strparser *strp, int err);
>  int init_prot_info(struct tls_prot_info *prot,
>  		   const struct tls_crypto_info *crypto_info,
>  		   const struct tls_cipher_desc *cipher_desc);
> +int tls_install_crypto_info(struct sock *sk,
> +			    struct tls_crypto_info *crypto_info, int tx,
> +			    bool update);

You've got two 0/1 arguments, one 'int' and the other 'bool'.
Being consistent would be nice.
OTOH lots of true/falue arguments get pretty hard to follow when reading the
code (of callers), named flags read better.

>  int tls_set_sw_offload(struct sock *sk, int tx,
>  		       struct tls_crypto_info *new_crypto_info);
>  void tls_update_rx_zc_capable(struct tls_context *tls_ctx);
> diff --git a/net/tls/tls_main.c b/net/tls/tls_main.c
> index d24e86e7f42d..71977a8f4860 100644
> --- a/net/tls/tls_main.c
> +++ b/net/tls/tls_main.c
> @@ -618,6 +618,71 @@ static int validate_crypto_info(const struct tls_crypto_info *crypto_info,
>  	return 0;
>  }
>  
> +/* Install the key in @crypto_info for one direction: offload it to the
> + * device if possible, in software otherwise. With @update, replace the
> + * current TLS 1.3 key, else @crypto_info is ctx->crypto_send or
> + * ctx->crypto_recv. Called with the socket locked.
> + */
> +int tls_install_crypto_info(struct sock *sk,
> +			    struct tls_crypto_info *crypto_info, int tx,
> +			    bool update)
> +{
> +	struct tls_context *ctx = tls_get_ctx(sk);
> +	int conf, rc;
> +
> +	if (tx) {
> +		rc = tls_set_device_offload(sk);
> +		conf = TLS_HW;
> +		if (!rc) {
> +			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXDEVICE);
> +			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXDEVICE);
> +		} else {
> +			rc = tls_set_sw_offload(sk, 1,
> +						update ? crypto_info : NULL);

This line isn't long enough to need splitting.
I also think you could kill the 'update' flag by making the caller pass
crypto_info == NULL (or have I misread the code?).

> +			if (rc)
> +				return rc;
> +
> +			if (update) {
> +				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXREKEYOK);
> +			} else {
> +				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXSW);
> +				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXSW);
> +			}
> +			conf = TLS_SW;
> +		}
> +	} else {
> +		rc = tls_set_device_offload_rx(sk, ctx);
> +		conf = TLS_HW;
> +		if (!rc) {
> +			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXDEVICE);
> +			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXDEVICE);
> +		} else {
> +			rc = tls_set_sw_offload(sk, 0,
> +						update ? crypto_info : NULL);
> +			if (rc)
> +				return rc;
> +
> +			if (update) {
> +				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXREKEYOK);
> +			} else {
> +				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXSW);
> +				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXSW);
> +			}
> +			conf = TLS_SW;
> +		}
> +		if (!update)
> +			tls_sw_strparser_arm(sk, ctx);
> +	}
> +
> +	if (tx)
> +		ctx->tx_conf = conf;
> +	else
> +		ctx->rx_conf = conf;

That code could go inside the other 'if'.
(The old code has an if (rc) goto ... between them.

David

> +	update_sk_prot(sk, ctx);
> +
> +	return 0;
> +}
> +
>  static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
>  				  unsigned int optlen, int tx)
>  {
> @@ -629,7 +694,6 @@ static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
>  	union tls_crypto_context tmp = {};
>  	bool update = false;
>  	int rc = 0;
> -	int conf;
>  
>  	/* TLS and sockmap are mutually exclusive. A socket already in a
>  	 * sockmap (i.e. with a psock attached) cannot be upgraded to TLS.
> @@ -707,55 +771,10 @@ static int do_tls_setsockopt_conf(struct sock *sk, sockptr_t optval,
>  		goto err_crypto_info;
>  	}
>  
> -	if (tx) {
> -		rc = tls_set_device_offload(sk);
> -		conf = TLS_HW;
> -		if (!rc) {
> -			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXDEVICE);
> -			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXDEVICE);
> -		} else {
> -			rc = tls_set_sw_offload(sk, 1,
> -						update ? crypto_info : NULL);
> -			if (rc)
> -				goto err_crypto_info;
> -
> -			if (update) {
> -				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXREKEYOK);
> -			} else {
> -				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSTXSW);
> -				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRTXSW);
> -			}
> -			conf = TLS_SW;
> -		}
> -	} else {
> -		rc = tls_set_device_offload_rx(sk, ctx);
> -		conf = TLS_HW;
> -		if (!rc) {
> -			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXDEVICE);
> -			TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXDEVICE);
> -		} else {
> -			rc = tls_set_sw_offload(sk, 0,
> -						update ? crypto_info : NULL);
> -			if (rc)
> -				goto err_crypto_info;
> -
> -			if (update) {
> -				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXREKEYOK);
> -			} else {
> -				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSRXSW);
> -				TLS_INC_STATS(sock_net(sk), LINUX_MIB_TLSCURRRXSW);
> -			}
> -			conf = TLS_SW;
> -		}
> -		if (!update)
> -			tls_sw_strparser_arm(sk, ctx);
> -	}
> +	rc = tls_install_crypto_info(sk, crypto_info, tx, update);
> +	if (rc)
> +		goto err_crypto_info;
>  
> -	if (tx)
> -		ctx->tx_conf = conf;
> -	else
> -		ctx->rx_conf = conf;
> -	update_sk_prot(sk, ctx);
>  
>  	if (update)
>  		return 0;
> 

