Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117257;
	b=VBdOkIDV4yalkK5zTmaTSh/oU+sQ96h4ZsRfIV5RZKmwhZfo0tmcpOcaCuQeHSXjGPGW
	 ta95ZOT1SETRn12TdOoInemygqaZO4NgiHIrEXKCcKd+5uIK65AXikZ1Vc3aYNjGzioA5
	 XXJKQfGAqpkbJgXbX3D+2/vd+aQ8veC7sqTVG8OxF3UyaluH+NQG18JcUUO3Nt7M+JFuW
	 ursNzV0vOKJ5a1f3+8HkyVWhCfuC5BnfZPM2oHZjTVIGMmobq3y1lNsUOXSMz4t8kF0mI
	 gf63LeOF4X1gA/WSZVhLJHnllF2BwUyunasKUQpfYj1giyOddrQfwsVwFDNGv5MYBcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=i2r4COp+WYeEx9iARQVXNxKUsmtqlSI918BMqI8SuP4=;
	b=3oqUcw6RtsGqkTd0jqWneuIO1Dx9X1FDteL5WHnNTz+8QoWXycurIyHcB8qwntgn4H0h
	 YA0nuoH//CIeHE2OWR2uYXCuN5pREYIeJILx2loAAFNk/Jo1DRXA6BO/BGA5Q913EAYmh
	 lpKoHwhLjTsqjH1iC0BnmmHM2hXgOvypgENb1vqmcUa+8ey5ENyoIDg+MPld5ZP6oY4d0
	 SuydjvTBGxeX+blEOjA0W9ffa+TUDP0vtlom5fnC18ydDOrfnO+ms7+5eppV71xtiTAz5
	 2eNhwrwv/bC5KrbYAmRp4dwmLefuqiXEmP2/Sydn2mWfoqJzsPYOI34AQXSWF92bpog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=XwfJGArv;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40AF6606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40AF6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=XwfJGArv
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so23132635e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 05:00:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798117256; x=1798722056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2r4COp+WYeEx9iARQVXNxKUsmtqlSI918BMqI8SuP4=;
        b=XwfJGArvgU/qFs0u2/QLjEwxgdeHYCpD6R9XSfAvoS9DtCNb/33Z6VUngdWvXwtAwH
         sEWkvIAiiVo2NUXSMve/+impbNYJk3z8VFaBTScEvtBwbe5mp4RPO+AmxtN6rF2dlZiy
         M7HZd1U+RpiauYCle2kWh3S6w+/IExTqkixuOFuWU7tlPKRnVr/Si+LeE5Mj7dkR3hkK
         xO9LewmagvMjLokehc7UfCZN9NOgVdRii5rrPaAWjMirS+k/6FwpRGNreBW5fKjvwjSq
         EtqZtn3EEqZ/RLFmDRgWhcMOOJvc9bLz/NHZqB8V8JxhXXxgFk5QE8T+jLDLqjAR+4oW
         QS4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798117256; x=1798722056;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i2r4COp+WYeEx9iARQVXNxKUsmtqlSI918BMqI8SuP4=;
        b=IUs7qzhLmD1uEMJKOAgWarvtURmiMNyaR9r6IvDruQALRJ8hbaxxUHKdyEkDpg6T7B
         xJdXIGlb2weeN6DvbA9/n6fW1ccDgECeOjV0cBoQWxV+v661O1Tgxo3JTdoPubDFaiL2
         4/mW0AYKjkHuIb7XNKjoZNWVIGFY7UbJlm330MzTDKZ8i2XDechAr+hh/tUZS1oQq8p9
         l+ahRk0Y8iqLs8GhnR9I6YeCx+bEUjgySzoiGV/i8Q+k7xeVfQAZ1ap2MLXIVc+yzrte
         7a0v8xAEZd8xbwjq49EGNvy5QUnwl0qb66R4Dw9uaW04SGY56gvTl4NuhUxB/YkTVM9+
         YC8A==
X-Forwarded-Encrypted: i=1; AL+hErFUBvsf4Pw2+yGPlUEB/P//x13L0yBSbM5/ts+SjDEJYwrK5XnQpmlehxvP0kn/8hjIfKAL24Qhr5DaQas=@vger.kernel.org
X-Gm-Message-State: AB4q+uHX7WqBRR1KrtXE78Qlay/XiE/IzkDqW0NAdCibjJUp/q1XMR/b
	AjFwWbmdjw6cnSGoUIxgIicd3OyLT/gDTEXHJVjJvnsJJW/bzvgjpwo3tIWv2Fmuv00=
X-Gm-Gg: AZFdTZfSHbzvMxVBKuUfQgC1wIZvvOcNged3ofiA46xPsWS0rhfgDWgI+s2SGeq5+eF
	2Jnd2Aove4OfMIHtS4LRF87ANLIV7yvSH6TKmeVNL9SeLc57FXOmATcOhmEUgSF3FSmZ+8h4f7z
	su7zrLhFgG611h3umyV6BNLAHAoKZnNJmFV9YrSMfgbkDRBCx00NCivB1IPifyTOlbzIZE3SBf7
	iNDqYRnBGBQ80NW3Iyd1X9K3MVfGa8ae1QzKGkqeRuBeO0fxebJMRalUQhGhzL9BDgwEQlXBpXz
	BR4hutS4Uxs3Kp6UvxppAspt+9RhgWom+H1mvPktCzlMMrTOlthZupDHbmj7U/Rw9tvS7vVi+SG
	nqFE+2MeTO4PdVPMLwTadPL/Lo24D2PTKxd3Z1FbrV1Ekd4+RXPo0nwxuVhnnVhAUJqhiMxo+2q
	Yo4gC0DPu0x85xJiVs/efddZfGCOgsqF5M5LUHEhU3HCn10fAH/TcBymT6oHwxQl4iepdwy6y+a
	mskKoRwGH6ubsgdQwMN2dHRZSGebdZ2JvBKWYiKctrzhTohd6y0vLvJm8unO05Q3bOkzHgrwtBl
	mVjfMeWQ8MDrfi8rgKtQ02sQHShIBkb7AlwfJ8ZKPbZ6AS7WegvXhZpryy3uClbglfYzzzpCPhq
	o8vtYDdr6bVqdN9nUqn2PqJAe0GDBaZr+U0GtrCh/fE9zGlJVeHfeSpY0gzQfH0G5mjDVnmvyRJ
	WwlsIAFMo=
X-Received: by 2002:a05:600c:698e:b0:4bd:c0ee:2045 with SMTP id 5b1f17b1804b1-4bdcf8c7015mr166305665e9.34.1798117255721;
        Thu, 24 Dec 2026 05:00:55 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm4107747a91.9.2026.12.24.05.00.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 05:00:54 -0800 (PST)
Message-ID: <ff6612ce-15ff-4d3a-bd1b-4a9a59d0a8fb@clyso.com>
Date: Thu, 24 Dec 2026 14:00:51 +0100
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
Subject: Re: [PATCH 2/3] ceph: clamp the MDS result in ceph_async_unlink_cb()
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <20261221134958.810317-1-max.kellermann@ionos.com>
 <20261221134958.810317-3-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261221134958.810317-3-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

On 12/21/26 2:49 PM, Max Kellermann wrote:
> ceph_async_unlink_cb() passes the server-controlled head->result to
> mapping_set_error() without a range check; values outside the errno
> range trigger the WARN in errseq_set().  Use ceph_mdsc_reply_result()
> like ceph_mdsc_wait_request() does.
> 
> Fixes: 2ccb45462aea ("ceph: perform asynchronous unlink if we have sufficient caps")
> Cc: stable@vger.kernel.org
> Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
> ---
>   fs/ceph/dir.c | 3 +--
>   1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/fs/ceph/dir.c b/fs/ceph/dir.c
> index 232e9089543a..860c98e46bc7 100644
> --- a/fs/ceph/dir.c
> +++ b/fs/ceph/dir.c
> @@ -1268,8 +1268,7 @@ static void ceph_async_unlink_cb(struct ceph_mds_client *mdsc,
>   	struct ceph_fs_client *fsc = ceph_sb_to_fs_client(dentry->d_sb);
>   	struct ceph_client *cl = fsc->client;
>   	struct ceph_dentry_info *di = ceph_dentry(dentry);
> -	int result = req->r_err ? req->r_err :
> -			le32_to_cpu(req->r_reply_info.head->result);
> +	int result = req->r_err ? req->r_err : ceph_mdsc_reply_result(req);
>   
>   	if (!test_bit(CEPH_DENTRY_ASYNC_UNLINK_BIT, &di->flags))
>   		pr_warn_client(cl,


Tested with a forged async unlink reply result (5307392, -1000000):
without the series errseq_set() WARNs and fdatasync() of the parent
returns 0; with it there is no WARN and fdatasync() returns EIO.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
- Xiubo
