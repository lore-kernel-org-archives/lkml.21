Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797188069;
	b=Z50/mk0aaQaprvrADSzgTKN1N8w/LXPAuc0u8TwSzvIdEC2+cabKXAGnk4HPFQF81Q5F
	 RcHSFAbQ+GABAylIXIs2lbVfpt2pi7F3gyV47S7Tb5XcFV3ybtJgxgpBDTB4jUP3B8rpa
	 sGgFcwnDcanu5dIYX1FCJA2NC8/z+T0pa+aVDfHOhPoHlykwxndsoV2QqzLkl0g484U6n
	 3edsN1KrpqB+0lakfMgaR2JdjF7uUt/ia4QXY2D/ybYiWcOFsBMQWuMPdwv77LTOFGcD2
	 y3Xlsas0YN1K8vx6gaBnDZj6wPOeTu8XkFBL9Hdf4g+sjyS6Dnv9CNo0zar1egHkByg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797188069;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+zEabWU0r3c6Ocn0NizS9olFkym6j96AGe0G2MQ5yjM=;
	b=c2ysUPwqeXORMXdf143KVNuAfjoLQO9hmi9If6UV3gHLhHvvrcTeSNHD6gMG/oXnMs6L
	 2S7soc5ti/UMy76l/jpFRz6DiZst5T2ZM8vbbPZEycN5ycca4PBK3DzB9ql28E2otOdBn
	 u5ZM/mE8UGy6naLEAESW+AALPiPbFQdX2DbJGjSM/4XoE7J/tbrvwWoJu8TxBa+1mP9OZ
	 YvLX0czPhR4yzJrssrp6NCb7XXP/FHfajux4DAxfugkcaH7gH6Hp7H79d9NyFbYAK1U1Q
	 ldqkSd+vZ34Ie3fmCrF3ly1o6wuxFl2XFWyvXR8neC/3QnTlugxsE7NpUT8OuUbcTtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=fi62S5G5;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA521606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA521606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=fi62S5G5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=+zEabWU0r3c6Ocn0NizS9olFkym6j96AGe0G2MQ5yjM=; t=1797188068; x=2112548068; 
	b=fi62S5G5f/maw8XKASf/Piq6smg66ocsF+rbFRG9cqNSwK1EWyGy+UdvmVIf/AcwjeeKxskWYIN
	w3vlWcXfd3JhsjbW3HS5BHT1G7NCGYf9MPwGKLtI9CfyFmkZFyHQA0DUfqRLHQtP14DebjvUSgS9m
	hjbZRg5NvksJY5bLqzQGDHANtfZRzohRS845FWO4svx7wg5bR5l+uDZOhz0Rl2jn8dwaBhf/WlYQx
	WCLcAxKcJwghgBFNKBOGcl1M8pbib1b3UDIvO64OJyJCyWiQDlNo12tTvtsUtYqBpEUl+0260kUGb
	iGeV4KfQaXplb24jJBin2loCYD648yAAE9sA==;
Received: from [179.93.15.111] (helo=[192.168.15.3])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <gpiccoli@igalia.com>)
	id 1xcoiG-00000005ZM2-35CX;
	Sun, 13 Dec 2026 19:54:24 +0100
Message-ID: <390ec1c5-be4b-99fa-108f-4eeebbe92e1d@igalia.com>
Date: Sun, 13 Dec 2026 15:54:20 -0300
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.15.1
Subject: Re: [PATCH] pstore/zone: Free the old buffer in psz_free_zone()
Content-Language: en-US
To: Haoxiang Li <haoxiang_li2024@163.com>
Cc: linux-kernel@vger.kernel.org, kees@kernel.org, colin.i.king@gmail.com,
 gmpy.liaowx@gmail.com, tony.luck@intel.com,
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
References: <20261213130630.1195741-1-haoxiang_li2024@163.com>
From: "Guilherme G. Piccoli" <gpiccoli@igalia.com>
In-Reply-To: <20261213130630.1195741-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 13/12/2026 10:06, Haoxiang Li wrote:
> psz_recover_zone() allocates zone->oldbuf. However, this old buffer
> is not released in psz_free_zone(). Free it in psz_free_zone(). Also
> make zone->oldbuf NULL after failing to allocate zone->buffer in
> psz_kmsg_write_record() to avoid freeing the same buffer twice.
> 
> Fixes: 0dc068265a1c ("pstore/zone,blk: Add support for pmsg frontend")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
> ---
>  fs/pstore/zone.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/fs/pstore/zone.c b/fs/pstore/zone.c
> index a3b003f9a3a0..06184daae121 100644
> --- a/fs/pstore/zone.c
> +++ b/fs/pstore/zone.c
> @@ -764,6 +764,7 @@ static inline int notrace psz_kmsg_write_record(struct psz_context *cxt,
>  		zone->buffer = kzalloc(len, GFP_ATOMIC);
>  		if (!zone->buffer) {
>  			zone->buffer = zone->oldbuf;
> +			zone->oldbuf = NULL;
>  			return -ENOMEM;
>  		}
>  		zone->buffer->sig = zone->oldbuf->sig;
> @@ -1118,6 +1119,7 @@ static void psz_free_zone(struct pstore_zone **pszone)
>  	if (!zone)
>  		return;
>  
> +	kfree(zone->oldbuf);
>  	kfree(zone->buffer);
>  	kfree(zone);
>  	*pszone = NULL;

Thanks Haoxiang Li, the fix makes sense, feel free to add my:

Reviewed-by: Guilherme G. Piccoli <gpiccoli@igalia.com>


