Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594332;
	b=I8h7lv0LejOAyiauWrqVX8tHzwl96PV1/0C/h00wgkqP2KvKwR27v4sAe1ORRSyDMxA9
	 4+iC1Akn9IICrTb+3NbwXS1SphAlOouzED/mapkqd8fuQcN8NeYd7aAIGuBuvEVmeCl7i
	 a5PISik+aCh6gSpAaU53KA1NDEwauGwhKQKLddsM4lrYWU2dpZ5JjccF7Mw/MIMONxHXc
	 qrf3ZYzRNMgVgnQ9rHvWAqLyOGw6SErl1KOJyhULLOHphDM3+IDbFpi6Fnp8lyBMK2sp3
	 R2KQTOGoZGbgeDF7RK0WfQCGHlBZPR3ag3qIycVDbzlhJGRJtwfVsz3IwGpiWMzOshA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yWRxK9v/p3JlQ5vD0BnXt+g+HBeDryP6yjHBq0nBcUw=;
	b=dt2+L+5VYvZtmsndI9M14zZK+qcbEfQz0hpx7pOvPyVSKJFyQjVvlTY0v8MvY0xbmD4A
	 K+2QmHd2I5T0hh2TMLIA0darSsaD9PVdpgqS+MCx4BjOuv2RyanKl8aTZA5WYaVUel01C
	 43NSo9yzC1U4vuHXG/8UJ8ulFV8F8sih03LGKyFRsoj1dXCWQlLREHrEZMybXWTXs+FXG
	 9zCznbaTWnePMAlmC08r/cC/or1YttFaz1puTPgR2PzVwt0pT6lpvcbN5eogrTEgH1kkf
	 gKII+sA8Yfo4OhVXJi9e5EsKmXPADEcIIDK2vrQip9hK+b7gp6pdx+A3LAvYVnRXbOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NQ9lK+u4;
	arc=none smtp.remote-ip=74.125.224.132
Received: from mail-yx2-f4.google.com (mail-yx2-f4.google.com [74.125.224.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A22606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20A22606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NQ9lK+u4
Received: by mail-yx2-f4.google.com with SMTP id 00721157ae682-8b7aeda37d0so7054187b3.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:45:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797594330; x=1798199130; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yWRxK9v/p3JlQ5vD0BnXt+g+HBeDryP6yjHBq0nBcUw=;
        b=NQ9lK+u4imZ8VmrjVHMbTp3RjRcbkzOzAoDlsCskpeh8UUqQZyVpD0FlaJlAYwqnJG
         BStbl1AsHGZ0NpdcJ1JW72jz9LeS9VfO/1NE0rzMKACa04Elak54T8w1l2PIkKUZ+ZN3
         WIXWiVqSqodkzTLGJuomau3UxA2X9ZWxWd5fwnHX9bh1cXycI5MyVTogqRgpxVl/nLhp
         htkZdoHZfgUctWr0GYZ5+TvrBx3TPUPjqY3kamULw26sVTiGne7uRj4pw9N6ntAT1G4E
         ifwS21B35PZi17k5Ar5X1OwvwcxqhRNDr3dgna6vmsG5PWVrM/VSzcYR+N3Qn64ZPEqJ
         +TKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594330; x=1798199130;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yWRxK9v/p3JlQ5vD0BnXt+g+HBeDryP6yjHBq0nBcUw=;
        b=DtD1ogfbQbgoLt5iOraD2hIEf2EJ5GJ8F9EVcMGNDxBbh0PJsw72yFsimuW5bwNNFO
         /al8rj0tsr4cVe1XA3kUCZL7s2B/sW67Lv0nL/rTTcN8nbCvUCFObN0joPqP6dDce14W
         WwUXkMBcaB4LsJ+9Czw1FJF+ggKfhjZ88UkotVNuMo2yzIuUz+ervBmxAP7y6NDM9LgY
         uzyguPkj8Rv/irt2CJza1ZoQai6EqF/HC0awIcqUdHVqS0U6hiu52RXRhBu6ts6cs+0G
         rUAtRqCpxurDjn8GTH4L1yEPLtb7gDxKiIGvtMx5pm9AYfQgCJhuoqsTZ26SdMz2araz
         A6ig==
X-Forwarded-Encrypted: i=1; AL+hErGnQE6J8qyW5uGggJHAwOAHNuEXhyJEeLu3oqwdJI2KBykWa/bOA3eLkjEeQvGLwTTLyScp2An7dQHJTj0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjLg9LcjpscpBJSZLs8urULo8dnNBVy0xdh927fKLPUNCBJ4vP
	di/4bzv6xOlwI5u8A3FRSdtORmARe3B1HSUaxBH8vVqLFc44KAysan55
X-Gm-Gg: AZFdTZd2SOUjzg2gt1zzm+j4LSn9I7FyNSVPZO/06Nkro7HtHmGl3kKnzEqrFBSn+4o
	IWast4AzO0pSmA3KHQ6uIz+jiSrWJJFHoObwpVmLyTG9cvlk+mJfhJrtZHC6O12fjWNNjZ2Jzpz
	D3KxKfIdhImntpkU82wPiLYeDXa2wS0wVyWvuNAhiSIhIYwJO+iIwTCHGsM+atSK4WsIXhHegVF
	Ss5gOT5Gbucw1/hso4CnxkDAQBYTSkEWKNYK0sBosVn6fvEzQeFnd8Wl/Spy/CJUtNGxoc5ovuK
	lvFeor+CQLCwN2BSpfmC13uXovbBOV6Boryvzfm53MVuA6jQcej5jeXuFMBbrRYIf2aagRiI7It
	dYzC8LXzmHgbV3D3AUb9f+JF42cH2WURwPx17vVx7q90JVUjff0eUOuSn/uqTyrGw44GDA4CwSj
	EQphRxAvSjnSNyMCkUBWkqdDON1m1KzSc1V6CLNUh/zVdLuJnMmtnskVIw8zy7aW+dMQDahzp4Z
	xbN16rA/xmmkYEcO7ghqU9P0xtRnAjqW/IIIw6hZIXzcPK1DvIUdrYALFA1WTnVovK8C93rPleI
	XVIscEQGxHDxAAxHwkOqn3AKszIy0WPRq6pFuD2bC0Z4EqR7yk5DQw7r
X-Received: by 2002:a05:690c:7007:b0:8b4:f326:c4e3 with SMTP id 00721157ae682-8b7d89f6af1mr21474207b3.39.1797594329931;
        Fri, 18 Dec 2026 03:45:29 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8482551sm52708187b3.38.2026.12.18.03.45.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:45:29 -0800 (PST)
Message-ID: <955ca69e-c994-43de-ba83-a1f2b23489fc@gmail.com>
Date: Fri, 18 Dec 2026 06:45:28 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 01/11] nvme-auth: modify nvme_auth_transform_key() to
 return status
To: Hannes Reinecke <hare@kernel.org>, Keith Busch <kbusch@kernel.org>,
 Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>,
 Sagi Grimberg <sagi@grimberg.me>, Hannes Reinecke <hare@suse.de>,
 Chaitanya Kulkarni <kch@nvidia.com>, Eric Biggers <ebiggers@kernel.org>,
 David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>
Cc: linux-nvme@lists.infradead.org, linux-kernel@vger.kernel.org,
 keyrings@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-hardening@vger.kernel.org, Martin Belanger <martin.belanger@dell.com>
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
 <20261218-dhchap-keyring-v4-v10-1-12bb3090bc9a@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v10-1-12bb3090bc9a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/18/26 04:30, Hannes Reinecke wrote:
> In preparation for converting the DH-HMAC-CHAP code to use the
> kernel keyring modify nvme_auth_transform_key() to return a status
> and provide the transformed data as function argument as raw data.
> 
> Signed-off-by: Hannes Reinecke <hare@kernel.org>
> Reviewed-by: Martin Belanger <martin.belanger@dell.com>

Tested-by: Martin Belanger <martin.belanger@dell.com>

> ---
>  drivers/nvme/common/auth.c | 60 +++++++++++++++++++++++++++++++++-------------
>  drivers/nvme/host/auth.c   | 44 ++++++++++++++++++----------------
>  drivers/nvme/target/auth.c | 37 +++++++++++++++-------------
>  include/linux/nvme-auth.h  |  4 ++--
>  4 files changed, 89 insertions(+), 56 deletions(-)
> 
> diff --git a/drivers/nvme/common/auth.c b/drivers/nvme/common/auth.c
> index 1fdc4e4ed0b94d8a36aade033f19e17463f15632..02ce7b577ef6442bfe2babcf4a5b4de2d8bc9a1e 100644
> --- a/drivers/nvme/common/auth.c
> +++ b/drivers/nvme/common/auth.c
> @@ -317,37 +317,63 @@ static int nvme_auth_hash(u8 hmac_id, const u8 *data, size_t data_len, u8 *out)
>  	return -EINVAL;
>  }
>  
> -struct nvme_dhchap_key *nvme_auth_transform_key(
> -		const struct nvme_dhchap_key *key, const char *nqn)
> +/**
> + * nvme_auth_transform_key - Transform DH-HMAC-CHAP secret
> + * @key: key holding the adminstratively configured secret
> + * @nqn: NQN to be used for the transformation
> + * @transformed_secret: transformed secret
> + *
> + * NVMe Base specification 8.3.4.5.7: The KX-HMAC-CHAP key is derived
> + * from an administratively configured secret. Each host and NVM subsystem
> + * shall support:
> + * - transforming the provided secret into a key applying the HMAC function
> + *   using the hash function specified in the secret representation with the
> + *   secret as HMAC key to the concatenation of its own NQN not including the
> + *   null terminator and the seventeen ASCII characters “NVMe-over-Fabrics”
> + *   (i.e., key = HMAC(secret, NQN || ”NVMe-over-Fabrics”)). This transformation
> + *   ensures the resulting key is uniquely associated with the entity identified
> + *   by the NQN; and
> + * - using the provided secret as a key.
> + * This is intended for use with key management solutions able to ensure that
> + * key is uniquely associated with the entity identified by the NQN.
> + *
> + * Returns: length of @transformed_secret on success, a negative error code
> + * otherwise.
> + */
> +int nvme_auth_transform_key(const struct nvme_dhchap_key *key, const char *nqn,
> +			    u8 **transformed_secret)
>  {
>  	struct nvme_auth_hmac_ctx hmac;
> -	struct nvme_dhchap_key *transformed_key;
> -	int ret, key_len;
> +	u8 *key_data;
> +	size_t transformed_len;
> +	int ret;
>  
>  	if (!key) {
>  		pr_warn("No key specified\n");
> -		return ERR_PTR(-ENOKEY);
> +		return -ENOKEY;
>  	}
>  	if (key->hash == 0) {
> -		key_len = nvme_auth_key_struct_size(key->len);
> -		transformed_key = kmemdup(key, key_len, GFP_KERNEL);
> -		if (!transformed_key)
> -			return ERR_PTR(-ENOMEM);
> -		return transformed_key;
> +		key_data = kzalloc(key->len, GFP_KERNEL);
> +		if (!key_data)
> +			return -ENOMEM;
> +		memcpy(key_data, key->key, key->len);
> +		*transformed_secret = key_data;
> +		return key->len;
>  	}
>  	ret = nvme_auth_hmac_init(&hmac, key->hash, key->key, key->len);
>  	if (ret)
> -		return ERR_PTR(ret);
> -	key_len = nvme_auth_hmac_hash_len(key->hash);
> -	transformed_key = nvme_auth_alloc_key(key_len, key->hash);
> -	if (!transformed_key) {
> +		return ret;
> +	transformed_len = nvme_auth_hmac_hash_len(key->hash);
> +	key_data = kzalloc(transformed_len, GFP_KERNEL);
> +	if (!key_data) {
>  		memzero_explicit(&hmac, sizeof(hmac));
> -		return ERR_PTR(-ENOMEM);
> +		return -ENOMEM;
>  	}
>  	nvme_auth_hmac_update(&hmac, nqn, strlen(nqn));
>  	nvme_auth_hmac_update(&hmac, "NVMe-over-Fabrics", 17);
> -	nvme_auth_hmac_final(&hmac, transformed_key->key);
> -	return transformed_key;
> +	nvme_auth_hmac_final(&hmac, key_data);
> +	*transformed_secret = key_data;
> +	return transformed_len;
>  }
>  EXPORT_SYMBOL_GPL(nvme_auth_transform_key);
>  
> diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
> index 9a3da74dec5aa818538dfbc36fd27f7f756cc059..295e0a9533c8995c32781324650d73b6bfedbf13 100644
> --- a/drivers/nvme/host/auth.c
> +++ b/drivers/nvme/host/auth.c
> @@ -22,7 +22,8 @@ struct nvme_dhchap_queue_context {
>  	struct work_struct auth_work;
>  	struct nvme_ctrl *ctrl;
>  	struct crypto_kpp *dh_tfm;
> -	struct nvme_dhchap_key *transformed_key;
> +	u8 *transformed_secret;
> +	size_t transformed_len;
>  	void *buf;
>  	int qid;
>  	int error;
> @@ -436,22 +437,21 @@ static int nvme_auth_dhchap_setup_host_response(struct nvme_ctrl *ctrl,
>  	dev_dbg(ctrl->device, "%s: qid %d host response seq %u transaction %d\n",
>  		__func__, chap->qid, chap->s1, chap->transaction);
>  
> -	if (!chap->transformed_key) {
> -		chap->transformed_key = nvme_auth_transform_key(ctrl->host_key,
> -						ctrl->opts->host->nqn);
> -		if (IS_ERR(chap->transformed_key)) {
> -			ret = PTR_ERR(chap->transformed_key);
> -			chap->transformed_key = NULL;
> +	if (!chap->transformed_secret) {
> +		ret = nvme_auth_transform_key(ctrl->host_key,
> +					      ctrl->opts->host->nqn,
> +					      &chap->transformed_secret);
> +		if (ret < 0)
>  			return ret;
> -		}
> +		chap->transformed_len = ret;
>  	} else {
>  		dev_dbg(ctrl->device, "%s: qid %d re-using host response\n",
>  			__func__, chap->qid);
>  	}
>  
>  	ret = nvme_auth_hmac_init(&hmac, chap->hash_id,
> -				  chap->transformed_key->key,
> -				  chap->transformed_key->len);
> +				  chap->transformed_secret,
> +				  chap->transformed_len);
>  	if (ret)
>  		goto out;
>  
> @@ -500,19 +500,20 @@ static int nvme_auth_dhchap_setup_ctrl_response(struct nvme_ctrl *ctrl,
>  		struct nvme_dhchap_queue_context *chap)
>  {
>  	struct nvme_auth_hmac_ctx hmac;
> -	struct nvme_dhchap_key *transformed_key;
> +	u8 *transformed_secret;
> +	size_t transformed_len;
>  	u8 buf[4], *challenge = chap->c2;
>  	int ret;
>  
> -	transformed_key = nvme_auth_transform_key(ctrl->ctrl_key,
> -				ctrl->opts->subsysnqn);
> -	if (IS_ERR(transformed_key)) {
> -		ret = PTR_ERR(transformed_key);
> +	ret = nvme_auth_transform_key(ctrl->ctrl_key,
> +				      ctrl->opts->subsysnqn,
> +				      &transformed_secret);
> +	if (ret < 0)
>  		return ret;
> -	}
> +	transformed_len = ret;
>  
> -	ret = nvme_auth_hmac_init(&hmac, chap->hash_id, transformed_key->key,
> -				  transformed_key->len);
> +	ret = nvme_auth_hmac_init(&hmac, chap->hash_id, transformed_secret,
> +				  transformed_len);
>  	if (ret) {
>  		dev_warn(ctrl->device, "qid %d: failed to init hmac, error %d\n",
>  			 chap->qid, ret);
> @@ -565,7 +566,7 @@ static int nvme_auth_dhchap_setup_ctrl_response(struct nvme_ctrl *ctrl,
>  	if (challenge != chap->c2)
>  		kfree(challenge);
>  	memzero_explicit(&hmac, sizeof(hmac));
> -	nvme_auth_free_key(transformed_key);
> +	kfree_sensitive(transformed_secret);
>  	return ret;
>  }
>  
> @@ -628,8 +629,9 @@ static int nvme_auth_dhchap_exponential(struct nvme_ctrl *ctrl,
>  
>  static void nvme_auth_reset_dhchap(struct nvme_dhchap_queue_context *chap)
>  {
> -	nvme_auth_free_key(chap->transformed_key);
> -	chap->transformed_key = NULL;
> +	kfree_sensitive(chap->transformed_secret);
> +	chap->transformed_secret = NULL;
> +	chap->transformed_len = 0;
>  	kfree_sensitive(chap->host_key);
>  	chap->host_key = NULL;
>  	chap->host_key_len = 0;
> diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
> index a4a2a5cfd823f921a9e9503f41de51b846c43296..150818d7009d8c2fca96e12fd54fdc1cb6b68882 100644
> --- a/drivers/nvme/target/auth.c
> +++ b/drivers/nvme/target/auth.c
> @@ -295,17 +295,19 @@ int nvmet_auth_host_hash(struct nvmet_req *req, u8 *response,
>  	struct nvme_auth_hmac_ctx hmac;
>  	struct nvmet_ctrl *ctrl = req->sq->ctrl;
>  	u8 *challenge = req->sq->dhchap_c1;
> -	struct nvme_dhchap_key *transformed_key;
> +	u8 *transformed_secret;
> +	size_t transformed_len;
>  	u8 buf[4];
>  	int ret;
>  
> -	transformed_key = nvme_auth_transform_key(ctrl->host_key,
> -						  ctrl->hostnqn);
> -	if (IS_ERR(transformed_key))
> -		return PTR_ERR(transformed_key);
> +	ret = nvme_auth_transform_key(ctrl->host_key, ctrl->hostnqn,
> +				      &transformed_secret);
> +	if (ret < 0)
> +		return ret;
> +	transformed_len = ret;
>  
> -	ret = nvme_auth_hmac_init(&hmac, ctrl->shash_id, transformed_key->key,
> -				  transformed_key->len);
> +	ret = nvme_auth_hmac_init(&hmac, ctrl->shash_id, transformed_secret,
> +				  transformed_len);
>  	if (ret)
>  		goto out_free_response;
>  
> @@ -357,7 +359,7 @@ int nvmet_auth_host_hash(struct nvmet_req *req, u8 *response,
>  		kfree(challenge);
>  out_free_response:
>  	memzero_explicit(&hmac, sizeof(hmac));
> -	nvme_auth_free_key(transformed_key);
> +	kfree_sensitive(transformed_secret);
>  	return ret;
>  }
>  
> @@ -367,17 +369,20 @@ int nvmet_auth_ctrl_hash(struct nvmet_req *req, u8 *response,
>  	struct nvme_auth_hmac_ctx hmac;
>  	struct nvmet_ctrl *ctrl = req->sq->ctrl;
>  	u8 *challenge = req->sq->dhchap_c2;
> -	struct nvme_dhchap_key *transformed_key;
> +	u8 *transformed_secret;
> +	size_t transformed_len;
>  	u8 buf[4];
>  	int ret;
>  
> -	transformed_key = nvme_auth_transform_key(ctrl->ctrl_key,
> -						ctrl->subsys->subsysnqn);
> -	if (IS_ERR(transformed_key))
> -		return PTR_ERR(transformed_key);
> +	ret = nvme_auth_transform_key(ctrl->ctrl_key,
> +				      ctrl->subsys->subsysnqn,
> +				      &transformed_secret);
> +	if (ret < 0)
> +		return ret;
> +	transformed_len = ret;
>  
> -	ret = nvme_auth_hmac_init(&hmac, ctrl->shash_id, transformed_key->key,
> -				  transformed_key->len);
> +	ret = nvme_auth_hmac_init(&hmac, ctrl->shash_id, transformed_secret,
> +				  transformed_len);
>  	if (ret)
>  		goto out_free_response;
>  
> @@ -426,7 +431,7 @@ int nvmet_auth_ctrl_hash(struct nvmet_req *req, u8 *response,
>  		kfree(challenge);
>  out_free_response:
>  	memzero_explicit(&hmac, sizeof(hmac));
> -	nvme_auth_free_key(transformed_key);
> +	kfree_sensitive(transformed_secret);
>  	return ret;
>  }
>  
> diff --git a/include/linux/nvme-auth.h b/include/linux/nvme-auth.h
> index d674d8ab26e6b3b4b297ebaefa3f33b8ec97bc0a..1c5ce635b169dd0747c1344e9adcc14839776cd1 100644
> --- a/include/linux/nvme-auth.h
> +++ b/include/linux/nvme-auth.h
> @@ -41,8 +41,8 @@ u32 nvme_auth_key_struct_size(u32 key_len);
>  struct nvme_dhchap_key *nvme_auth_extract_key(const char *secret, u8 key_hash);
>  void nvme_auth_free_key(struct nvme_dhchap_key *key);
>  struct nvme_dhchap_key *nvme_auth_alloc_key(u32 len, u8 hash);
> -struct nvme_dhchap_key *nvme_auth_transform_key(
> -		const struct nvme_dhchap_key *key, const char *nqn);
> +int nvme_auth_transform_key(const struct nvme_dhchap_key *key,
> +			    const char *nqn, u8 **transformed_secret);
>  int nvme_auth_parse_key(const char *secret, struct nvme_dhchap_key **ret_key);
>  int nvme_auth_augmented_challenge(u8 hmac_id, const u8 *skey, size_t skey_len,
>  				  const u8 *challenge, u8 *aug, size_t hlen);
> 

