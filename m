Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798856239;
	b=OLdtEvOb1n5tGA5trn1kA5pIaDgUmXlXR2DlmH1Z78VWucv3GbzvlFt8xYxzODS6UN/j
	 GO/sVTJbwlQermuRfIKuAxyYHiU8Z5bduS5DfKBDAbZ7yeIlaXrKQNBhy2ky1fADQ2UVj
	 YNVMg5RVACF6Z3eZK3z2z2Me0427GqbSWx4zYDDgjAemK7O3vg9Ml+rF+DowcsvjwN9Bz
	 kXhPjKkJ5qXI6xmdOwDugXNSCbak8l8gSoJ+hvlUYZAyo3BgycNFHxVSaM6DMNE6SYwbw
	 SW/QQ5qeuofSLvhwROifrQxGFSeQEskTyrqvZa8YluqX96EtL+aN3qbUFHXX7tZzzUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798856239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=E9ILf8bJAsx6HOSDWqZZhS/cKLdyCM8fzzx3Goiur0w=;
	b=lyKO5x0PgX9ju9EzfIUOUFt5f7B+IXuyvUNALT+r8V5H9KMAUYu3tqy8QFg/XzzLPojB
	 DfiiE5t/Og1NVlDzSIY6aa+IMpFY9Nn09p6C0PNQFAfLModrzhz2Hs6n2u4eXRJ2FqjQF
	 9FdoC6HnObve2h6gVXfjU7mLm0bVZOE1OBb5EL5IEnlV4rdJNc2QlRM+dvcEo6jeWwgQw
	 iZKShNibp7RWnbrTMScqBWXWyS7KYacjIG+T+hNP9nWS19cXsRa+t5MjW5sG7qX2yF40u
	 pEwvoPfIz4UlBpZqgqd2NZ8BsAGQ7RznTEIBnL/nPWV/Rk7cVkCu3yX0aIlY/T6zltw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=p2ZWXkm4;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 945BB606A684
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 02:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 945BB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=p2ZWXkm4
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so63462905e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 18:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1798856237; x=1799461037; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E9ILf8bJAsx6HOSDWqZZhS/cKLdyCM8fzzx3Goiur0w=;
        b=p2ZWXkm4ltUWmYmGCMCEDi/WmIp6OqJR3dnxHWSURHY9olHyuoND/hPo+jz2WTtrW0
         hAzHvr9pDou+0bhyZSFs7w5FX4cyReMeZCoT4gSugMzd16si+ebjIh/Q3FJamR/eY+7R
         V3tjWb0KVlwIOI/DMmN02tWTzXUW25KDhSydx1yp4W+lBwB8NMC5Ic1SUN1Nc6AazrPU
         pKJ4QPj/4LqnzfVY0dBUdKaYb53glS8edJdegp9j7C/OZ3NVnjuKp37qQW1TRCguvJ3t
         WQbSDIzrImYG/leTEPqO0915VJgHlQ6pcf5OBRuzUlMUF0SkzPD1dR42/mKHu42dUwOX
         3QOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798856237; x=1799461037;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E9ILf8bJAsx6HOSDWqZZhS/cKLdyCM8fzzx3Goiur0w=;
        b=CiYOkxndCoCihF3upJs1WrM/GBUSBES/0MzNcrIrndagN4BXH9ZtDJegoMt892rqBb
         GjkhtSS8QRQJr/7/W/gdHMNYZHfSXlXA7tmH1xYFUhRlt3uCYxaFPGDS04sEdm/dvC8/
         +K5vis7Yj51XewiF9y4LNbAkt96mkieDrZ0jXxCAvwOEsMe7BpH6y/OBUeXzu7ElWZ4s
         t14+0Wlve3PHSn3NEm5t+rw17N5Z1O2FO5i/MJfFNiiSUSpfmVS8G+CBkWaIUGBVOqK+
         cbd+DLx6kkQzb57H69lmqaXN7Ti+USDbg3hkMpxtfhZ7JUlHUQrdVckQjYu8eRk+XYRX
         2auQ==
X-Forwarded-Encrypted: i=1; AL+hErGc48o9qeKEWy6E49JMsVBlyPvnvmtKQ7/4DnaBVp1JC6deYl1gBFFv+M4/MPyGS1ZXQNWFk0BMzBX6z5k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO9lcVpno1ZwUJb6+X+CJelPVTL6uF+SJP8ctIncvM8hdG2moO
	ZjEm8VBQD7QL3GJjuVi0AX8rZYw3Omk/FS3kUFmpELSVMTbFAiYhsDILdmqNpo3k9GY=
X-Gm-Gg: AZFdTZfeXNUQejuAcyvfTdwo2XHFKNpdOFVIT5IQP8MIIa6OtsHGRUi/2LtVYaUant8
	mhXHQl9bmF4SKIYSArnpFiXaync8v0zYC1LaeO2UNaUboOdvLHTkowEz2BIkRSFVyrbjyEGmvy+
	q+PJwQPQSKqEgnl3rtkusyfCSbJHq0EFimTDEeIpLZXRM2BAR7nhuu+6VhzsPZvxhW48+40Optw
	Hzor3IvyTA3WpN37KZngcZS8v8pGBPLIsLZ9xyE6FrtPtMlXdKP56FaetjhCTqHL22YYMYpVVH9
	/qouEFld5pYAt4e1A1DM15Xzr6ea53gShBGjOhUDllshgnKqPwDMHfdKVArSymVwrH4ATQisOqb
	HNfts53mkfQlcn1zmcaDBUBVEC69dFyDkO8EuUQt8TuIdOGT+0iA/TsDJtGdbzKcoBXw7AjTc85
	LH5yrE4ZYA9BSxzbOhrazBaOP9kUFzl87h6FpfLxhUG0HEkIa+tGai1gnMUZ7EpJGmra9JktG2E
	jx+CWA+Pi46ep1YC+1Y6usQDXP6V/h/uxOWgR/tdKCQa9cXwnXE+o0bhTIJNNrcdJIeAJSkk2Z+
	3+HyShERa+Ip4LF92AbWM1b23Pq1ZfuxCDKEJx/gat8mJ/JV/G/bM4aoJP+ibsRdqPREicFLP92
	7oEeZsw==
X-Received: by 2002:a05:600c:800e:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bdcf8ecfb2mr450929785e9.33.1798856236804;
        Fri, 01 Jan 2027 18:17:16 -0800 (PST)
Received: from [0.0.0.0] ([2a01:4f8:c0c:e703::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm686104695e9.1.2027.01.01.18.17.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 18:17:16 -0800 (PST)
Message-ID: <72626e63-5bcc-4a94-a053-cc8126091e48@clyso.com>
Date: Sat, 2 Jan 2027 03:17:08 +0100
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
Subject: Re: [PATCH v4 01/30] libceph: check for a new interval for a read
 sent to a replica
To: aainscow@uk.ibm.com, Ilya Dryomov <idryomov@gmail.com>,
 Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 Alejandro Pacheco <ale@alepacheco.dev>,
 Daolong Zhang <dlzhangak@isoftstone.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org
References: <20270101-libceph-ec-direct-reads-pool-migration-v4-0-21712ffd582b@uk.ibm.com>
 <20270101-libceph-ec-direct-reads-pool-migration-v4-1-21712ffd582b@uk.ibm.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20270101-libceph-ec-direct-reads-pool-migration-v4-1-21712ffd582b@uk.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Alex,

On 1/1/27 7:19 PM, Alex Ainscow via B4 Relay wrote:
> From: Alex Ainscow <aainscow@uk.ibm.com>
> 
> An OSD drops a read that it got as a replica in an earlier interval, and
> the client has to send it again.  calc_target() looked for a new
> interval only for linger requests; any other request was resent when its
> acting set changed.  A read in flight to a replica when, say, the pool's
> min_size changed under the same acting set was never resent, and waited
> for a reply that would not come.
> 
> Check for a new interval for every request that was sent to a replica.
> 
> Found and fixed with the help of Claude Code, an AI coding assistant.
> 
> Fixes: 117d96a04f00 ("libceph: support for balanced and localized reads")
> Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
> Tested-by: Xiubo Li <xiubo.li@clyso.com>
> Signed-off-by: Alex Ainscow <aainscow@uk.ibm.com>
> ---
>   net/ceph/osd_client.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/net/ceph/osd_client.c b/net/ceph/osd_client.c
> index 0170e5a08df3..fd587dbb6c0a 100644
> --- a/net/ceph/osd_client.c
> +++ b/net/ceph/osd_client.c
> @@ -1692,7 +1692,8 @@ static enum calc_target_result calc_target(struct ceph_osd_client *osdc,
>   	last_pgid.seed = ceph_stable_mod(pgid.seed, t->pg_num, t->pg_num_mask);
>   
>   	ceph_pg_to_up_acting_osds(osdc->osdmap, pi, &pgid, &up, &acting);
> -	if (any_change &&
> +	/* an OSD drops a read that it got as a replica in an earlier interval */
> +	if ((any_change || t->used_replica) &&
>   	    ceph_is_new_interval(&t->acting,
>   				 &acting,
>   				 &t->up,
> 

I just noticed that your patches 1/30 and 3/30 overlap with the ones in my 
series: 
https://lore.kernel.org/ceph-devel/20261219-b4-libceph-upmap-primary-v5-0-91a551b848f8@clyso.com/T/#t.

Even though mine were submitted earlier, I plan to drop them from my series. I 
think the remaining three patches in my series could also benefit your 
changes—could you please double check and help review them?

Thanks!
- Xiubo
