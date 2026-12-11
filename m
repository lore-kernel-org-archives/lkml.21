Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024812;
	b=Q/lDs0bB5nzNyTI2PgjRe1c6EziVKplK27H5QLpksh4mNl1fiKpdX8keHf1csvq33kaD
	 CssNHvSVS3CXrCxKqc+5RzG0KB1pINWuyY9HSV55WvijjVmmop4mpnXrH9oTP0fr9TUe1
	 mYV4JuUgms96+FSwtQ0CTJ4ZICF9ajdd7GkIms3xWFJ/cST+T3lOqo0Jqg9DR5FZuMx9j
	 CVQpqe2sQUbjXZGIwO5QMvnGOWIgYFtSenPEULhy1thXCs8xWxBPlpU4aBuwV5n6EDWHW
	 r+AFnQnklMADjBro2IZghBrjrYr9BGeY+xdy2WRaelIoG0IPinfKhAi0AW+fF7nXbGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=c/W2EufhlgUfqMCJG+n2bio3RLzsr+WzL+HvxwwCZBg=;
	b=Mh/6j0NXyvu75Oo0Q/YaS/Qp3Lv2c6SFHEMVXscEZ7Y7QrZXdC6SGOH6qlayb01BI4jm
	 ng6ewI+gGYUijMrW+/LgMs5hbz43Lswz4RCBPfw8O/zIabMJjzBb3YwfC0+pXkSGMwlYY
	 Bw/ZkRW605RGE7J330xfXfkY+5BsuUvI7tcRHL/lxRcnhy2/wuIBNZcHPaqTq6/GAnKFi
	 nwJK/WPIX+jrqvQltjX5BwUE/9kPlRL2EzAFSbaBWfbyJFAyK4qDXsJEgvAnoPFrFsdvu
	 fjZyGlH8DPeGpNgDcCaJhlKxSCufvOW1r43fNoAdN5XUmqog7GYWzGsE6wmha8nX7kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=huDEHbY5;
	arc=none smtp.remote-ip=209.85.222.200
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB85606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:33:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BB85606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=huDEHbY5
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a37bdbae0so207430085a.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:33:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797024811; x=1797629611; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c/W2EufhlgUfqMCJG+n2bio3RLzsr+WzL+HvxwwCZBg=;
        b=huDEHbY5fJI0dhHFIxKjFRm4kmnEZ1SsxGqeNPx51bkEpYJNhmtNhfLFGzbRk/f5OO
         LO3Ah2UDYqryu0DLBwm0dvcJh1uhLz0AMoTazpf+mCua3YxLCVBUsq3o7A2okFk/pbsC
         UQXFUrOqqPQPzdO2rxJP4I3dFhPpeB2WdVNviA00sei9KkM4qwsZi2/y/vd3sTg0Viis
         knJ2EM/yCcp6nERuq7cfsqIhmcYPCKlSR3lpKVw9F4RYlZotAdk1nzMDsyqF3BijqZTj
         cABNvQOEgW+FQ/3vXqp7XV8ORT1vCqgWxabwFBTys+Xclip9bNDJKDLQ3iGlGq+L03em
         bMuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797024811; x=1797629611;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c/W2EufhlgUfqMCJG+n2bio3RLzsr+WzL+HvxwwCZBg=;
        b=b8+cgWeXksyW4IUYDTbPlS7WYtTGch7iEeOF6523+RINZH/ogXjOsySJuQ39Gr7j74
         7qT4OqQDJ9AvlJivJgw5xLcFtHv59YuAaiYClQSeq9xNmxh2B7bOKzWFLHxc+q/+KhFv
         bo21mmEYXUL0tH2CxOWlf0FaDGM8F/Q06DdZXLMoktQiagF3mB8A75Ve4qMht3Ux8RxS
         hkcbk+kTyaimVcyovNgYIb+WbkYSGv6lpHaCpedbXMSK5T6H7vfvAF1IHygkdwKsYsSW
         kVMUbuN5NgfyoZm2blsPVcKKbnmJYfd7Oj3InYx7ojS9AvFwka6QJP8GwOAqORh2+tD0
         kbCQ==
X-Forwarded-Encrypted: i=1; AL+hErHmoasHY2PWQkh3EfeEkCOdDobKIPHssn4RifcnH0hDOR+WotVptuqurrLw+y1c791XsKiW9Au0lqh0ePo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wvAizzX69DjviP/mgucHnEU+VsOO2sVi9GtCzCUrTBOIY/0Ar
	9g6Y7c+hbDQ1V1syCnbMoYAJAtzPUxUeZX6EKU3LPxPZcdNPwpKaNL2qKEzjpmWiMU8t3+lqvfr
	r5Es7eg1v0w==
X-Received: from qvbob3.prod.google.com ([2002:a05:6214:2f83:b0:921:4456:6f33])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:370f:b0:949:b8b0:1b11
 with SMTP id af79cd13be357-94ae6d75df8mr669679085a.44.1797024810624; Fri, 11
 Dec 2026 13:33:30 -0800 (PST)
Date: Fri, 11 Dec 2026 16:33:29 -0500
In-Reply-To: <20261204130610.2419077-1-liguangshuo@mail.sdu.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204130610.2419077-1-liguangshuo@mail.sdu.edu.cn>
Message-ID: <willemb.230e033ee01c6@google.com>
Subject: Re: [PATCH net] sfc: falcon: Fix potential stale NAPI thread
 references on channel copy
From: Willem de Bruijn <willemb@google.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>, alex.austin@amd.com, andy.moreton@amd.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, alexanderduyck@fb.com, weiwan@google.com, 
	hannes@stressinduktion.org, netdev@vger.kernel.org, linux-net-drivers@amd.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"

Guangshuo Li wrote:
> Channel cloning copies the NAPI thread pointer without acquiring a
> reference. If threaded NAPI is disabled by an earlier thread creation
> failure, a later cloned channel can retain that old pointer. Removing
> the old channels then leaves it pointing to a stopped thread.
> 
> Clear the thread pointer before initializing the copied NAPI context.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 29863d41bb6e ("net: implement threaded-able napi poll loop support")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---
>  drivers/net/ethernet/sfc/falcon/efx.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/net/ethernet/sfc/falcon/efx.c b/drivers/net/ethernet/sfc/falcon/efx.c
> index 0c197b448645..d4431b706475 100644
> --- a/drivers/net/ethernet/sfc/falcon/efx.c
> +++ b/drivers/net/ethernet/sfc/falcon/efx.c
> @@ -466,6 +466,7 @@ ef4_copy_channel(const struct ef4_channel *old_channel)
>  	INIT_HLIST_NODE(&channel->napi_str.napi_hash_node);
>  	channel->napi_str.napi_id = 0;
>  	channel->napi_str.state = 0;
> +	channel->napi_str.thread = NULL;
>  	memset(&channel->eventq, 0, sizeof(channel->eventq));
>  
>  	for (j = 0; j < EF4_TXQ_TYPES; j++) {
> 
> base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907

Please address Sashiko's High finding: the same stale napi_str.thread
copy bug exists in efx_copy_channel() in sfc/efx_channels.c and
sfc/siena/efx_channels.c (sharing the same Fixes commit), and the commit
message understates the netlink napi-set + ethtool -G UAF trigger. In v2,
please cover all three helpers, note the lack of hardware testing in the
commit message, and target [PATCH net-next] (currently open).

pw-bot: cr
