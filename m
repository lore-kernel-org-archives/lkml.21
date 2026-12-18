Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594366;
	b=ElsxSpXw8uJcuaf/7GpjYoUNKtiu8XQa9qwmtPvl9M2/mLT0i17yzDyYBVJLPRhYwSr7
	 kkysuMMtNnqfXrtPhNcqiX0zLTkXmEAs9K6rziPJoX9R304jX5ExfYD+uf8SL52Q20KSC
	 dF1XaVtjl+Dj8Dp+o/kgIebjpdlPtxZoOWWZJevc3zXWWJIXfMpIRrSE++Ucq9xJ76v98
	 C9U6bKZ+nm7Eyfy07kAOEXP/jBi0vvVew2/JRE8ExupIn+WYJwUCNGQRA9tiM6Bt/I4Ph
	 yk3nRsBj94wtXS0jVCmuIT6e+wJMlemXC8Hai5RIJYpU/Ar9MvJ7rqCd1BYJHfRyQUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=j1028Db5tMzaQ5Jlx/hQ0Z2o15u3+53GaNhxqgRqLRY=;
	b=s0ggb6EJgbsk1jhh3cgpQ06M2fUi77WhDlcaibBX14Ce6Ro1bsAinhSm3AK5nfhYIhFF
	 5gJu9ib3njlHLBXsF38fpQ1bHK2bjMw6x2vioQDkuBR627rW0m/Li2aCzi4aJThDx5Ii4
	 MpUHcxImRh13MZK457ygDSMq2nHJHN/dE5rJx7/OrMkq9MvkH+8UA2EeFPlDsW1V5nDsu
	 QPPOs2niBvobXWbvSV2BWg/kFcINbQbzJNPGFLb+zmsW0KPNE9oliqdjPOQQTmNlZec/E
	 bo/aspdtM1IEvdABwjUoQasV8fOnGx3xpk34OfRzu/KrUD8Srt3KncXBvRrH4MfYzsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fsPS6DYZ;
	arc=none smtp.remote-ip=74.125.224.137
Received: from mail-yx2-f9.google.com (mail-yx2-f9.google.com [74.125.224.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE76F606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE76F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fsPS6DYZ
Received: by mail-yx2-f9.google.com with SMTP id 00721157ae682-8b507dc8215so2315007b3.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797594365; x=1798199165; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j1028Db5tMzaQ5Jlx/hQ0Z2o15u3+53GaNhxqgRqLRY=;
        b=fsPS6DYZSi8mQWnx5FHv+bDT7UYyktZKOQWHwSpFlz4i72hmW/kVI6Cx3kFj4GTbR/
         ZefxEi46SdGtCb+2Am1zGFAx+Ji2Ac6i/lKzAduQl+YuCKjp+TvvM4uvgVaqCROsYkSQ
         GfVsfzj8C+TpmZYGvjzC/U3uLeuQT9fyahkdghHh/KXi0y2kjEGPizzLMgrgt+3ZUfVu
         yiGRSia6hcww4qh0qtehgddWFfdF/CXxhlve21QsxcoMwJ6RtFr1ewM/Z31zAGnukf/F
         wVJqnVGp8oU0odxT9ci7W496Ec7bDGFnrze4318BeK+mACkDzK2kKipwmcGg0n93LBH2
         wudg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594365; x=1798199165;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j1028Db5tMzaQ5Jlx/hQ0Z2o15u3+53GaNhxqgRqLRY=;
        b=o8QDAvpqYD3i8jxgnViBXZ6Tv8L/jVXwHN1hOa8SruEm33qV3vAAZlASQAyO9R5Ct9
         pzFZ3uzm4mpJM8fIX1jKT9r9pcdzCqxdreT1k1IjM6RccqG2yrVSyrjpMsHa4qboXiSG
         oxVcZgeauh6E/8LL8ipnRPd144ayvpTNN49oZ6M5d6OJK3KZ+0beAEMbJr4GvjZrqsof
         xbhk0QO0HnddBOR5X5rWlp0A01N/17QkMV/28hFAdt9okojJtQDuAf8/67hJU1oy2EL0
         8u+r6N5cbEaJV4gka7OyJwr0AwVN0EfFDWSChSxV5rfTZ1YzhIwje16NpWsyl//CZvZB
         UDIw==
X-Forwarded-Encrypted: i=1; AL+hErEmSJ2Vx1qC+jYSfJFy8AM8QFBzrb9NSC7GNGymYcJp4AcV70blvjmej80EaUhIqVqF9ZBukJFCzhFWPYk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGD39CYo36lkZkIEblSHBVPp1FfCNWR4HfnzQ4A4F2FdGXAKZYT
	UoDdjxLiI8X4Qh82PzCrMuwX/GTxGwVIuTelYC2PxoUMtjaxaaWi5NR7
X-Gm-Gg: AZFdTZetWCmlEDmHVdaknREufesNMhjIB/GbE79CHRZvAzC+rRMVuoJlAP5k2OxYyeT
	n1QKw0+K0JC7u3FyfwoVd7fTAXq077rnJmVL7Z2PuhYWgSFQ7KmLsR6wVx35/UGReeAIN1wHR3J
	1UIZ/e+BucSCbmj6j0JP7Q0Fwukhg10BO247mYf36cm1qkl7iVZLwg5rz4bfiA37qlhksfMqbTv
	1Om3tNEI6d/VIW7oEDxYtBm1hc6qcFb/gHqlMTl2FBb9UKBq+vuWRy7FpG17DR5NRyKPe4zleTI
	eg7JscZLEzohkaG8XPzbMu2qWe2xYK1kVhcKG8Q/GmA8dr9RCF0ynY/ssqCOitIFqxfJ0pW7F+d
	D5ARf152i9NPN6QFuEzd7pROcBMAwvfMJQKQNq3hb+DHZBSWeCaLA1wzuYgt4kHMpnEVRhMkx/N
	BCutz/YilnQuDBfaqPqedCHIOd5pYSlnZ770Y1Y76HcJjE6FYkk2QlCzje99qTKhHi1kfXcYpfM
	TB5qhyqnfJa/KVyDmq90/8galbzsfQUkxM4/+J/L0eIlETUA3eAhN5XezKDtx05aoa+KByJUcJ1
	v8R68pImyoV2uJ2Nq9ghYb1pPMn/8Y7HZ3oxHHqlDt2EV1vvTGQGlQzTHA==
X-Received: by 2002:a05:690c:78e:b0:8b0:f116:122c with SMTP id 00721157ae682-8b7f3ae89d4mr7454157b3.8.1797594364928;
        Fri, 18 Dec 2026 03:46:04 -0800 (PST)
Received: from [10.0.0.48] ([71.69.222.122])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7d04d8515sm27465667b3.4.2026.12.18.03.46.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:46:04 -0800 (PST)
Message-ID: <b6678338-15b7-4eef-9b7a-f3a8d5f52bf7@gmail.com>
Date: Fri, 18 Dec 2026 06:46:03 -0500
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
Subject: Re: [PATCH v10 02/11] nvme-keyring: use user_describe()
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
 linux-hardening@vger.kernel.org
References: <20261218-dhchap-keyring-v4-v10-0-12bb3090bc9a@kernel.org>
 <20261218-dhchap-keyring-v4-v10-2-12bb3090bc9a@kernel.org>
Content-Language: en-US
From: Martin Belanger <martin.nvme.dev@gmail.com>
In-Reply-To: <20261218-dhchap-keyring-v4-v10-2-12bb3090bc9a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/18/26 04:30, Hannes Reinecke wrote:
> The .describe callbacks are indentical to user_describe(), so use
> the generic function.
> 
> Signed-off-by: Hannes Reinecke <hare@kernel.org>

Reviewed-by: Martin Belanger <martin.belanger@dell.com>

> ---
>  drivers/nvme/common/keyring.c | 9 +--------
>  1 file changed, 1 insertion(+), 8 deletions(-)
> 
> diff --git a/drivers/nvme/common/keyring.c b/drivers/nvme/common/keyring.c
> index 87cb51e1f5a7f330af4705f4058f661d15f5984a..04dc2f6007f2576519d6c7eec112fc37137cbbd0 100644
> --- a/drivers/nvme/common/keyring.c
> +++ b/drivers/nvme/common/keyring.c
> @@ -4,7 +4,6 @@
>   */
>  
>  #include <linux/module.h>
> -#include <linux/seq_file.h>
>  #include <linux/key-type.h>
>  #include <keys/user-type.h>
>  #include <linux/nvme.h>
> @@ -42,12 +41,6 @@ struct key *nvme_tls_key_lookup(key_serial_t key_id)
>  }
>  EXPORT_SYMBOL_GPL(nvme_tls_key_lookup);
>  
> -static void nvme_tls_psk_describe(const struct key *key, struct seq_file *m)
> -{
> -	seq_puts(m, key->description);
> -	seq_printf(m, ": %u", key->datalen);
> -}
> -
>  static bool nvme_tls_psk_match(const struct key *key,
>  			       const struct key_match_data *match_data)
>  {
> @@ -85,7 +78,7 @@ static struct key_type nvme_tls_psk_key_type = {
>  	.instantiate    = generic_key_instantiate,
>  	.revoke         = user_revoke,
>  	.destroy        = user_destroy,
> -	.describe       = nvme_tls_psk_describe,
> +	.describe       = user_describe,
>  	.read           = user_read,
>  };
>  
> 

