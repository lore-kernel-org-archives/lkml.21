Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351808;
	b=3bhIgCy1AHEK83pGUJWvF890JUVdY5DUBlpKBjGB+/2BC36iYHAEfBz1HmYGMOxm3ity
	 /ZD8BsqKELK/QCuAqin0+7kHUqC2CwdXKQdUuE/ZJdG92Vkrv8NMuz9UUHr9hYdwlRoy5
	 +xiHsuh0i4UXvfo6azKuIruUD6+vOt0BQS2NNexR1M+ZpR076y9Dfgy6KcEX89qS5YaBI
	 ihtqzv1GxOIfBXjqEaF33q/kQmO5ZyoButDDX0XIWpTJRKWAlEgfIX8+x8cWFiW6Tqndz
	 JI6FwQUMZEmc6O/k6YFzDCu1BYR1SqXBe/YfMRpuiLpCK/lUVqMYQfOlYQSgEyEzhsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351808;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GW0X+vOC0KoibXmz5duBwfzxzGy3jZXtPeQ29dNcmhk=;
	b=A5oGagx0q1naB6MG/c0J2UnWt0UjahmJ8XvfhoKpBPSMfAnuXvr2AQdd5hlQGfetqPOV
	 rvJ+1SL9Jjrm5ikOfxC9MZ/SfXbRsLO3io9o3oQjYEjTlAkOT0Vc6vQ68dnu+FOPuVr/6
	 9UyQTcSV/h8dZvjnUChqtdN+qyAWqfK01Pe23HbWNZQQqD17zmW52tOsiHGNA7eifKu4A
	 rhg/F9v7W7bWrIrzz4TJYU4lRhUEBUdGQAuYQ3vqvlUEYpkhA8NYljLm0yOg8JBKiR/vX
	 6xkHfC7zGyFeI321gtKdKDkHZB4pTBQHmJe6HpRVTBRNViRnw627pgqwPQatKbwIo6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=agCgMbmG;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RlQi3VOO;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A801606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A801606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=agCgMbmG;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=RlQi3VOO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797351807;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GW0X+vOC0KoibXmz5duBwfzxzGy3jZXtPeQ29dNcmhk=;
	b=agCgMbmGQM6p16f0ISB2etR9riciDROJmI7ETSvAPz3c3gEcDPRvBxMjitl4Y2+V/tZ9TG
	q9UorgI52PbMbfR9m+r+S7+rBPpwFh2kk7D1uWgncH1xu7qSAT1jcHtIabde2jWbALdD7c
	EmGPkepI3PdG9ahdmEJsAuwY6py6cHI=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-492-tYRS7m2eOSeDiIrky70m5Q-1; Tue, 15 Dec 2026 16:23:02 +0000
X-MC-Unique: tYRS7m2eOSeDiIrky70m5Q-1
X-Mimecast-MFC-AGG-ID: tYRS7m2eOSeDiIrky70m5Q_1797351781
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a009f82bedso6817985e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:23:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797351781; x=1797956581; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GW0X+vOC0KoibXmz5duBwfzxzGy3jZXtPeQ29dNcmhk=;
        b=RlQi3VOOvN1l0+yywXLDF6uRF9mG8P/H0hQpZ7R1uoP2iATVx1CPZHsQ3PEHq4zHUp
         6q3QT8LOSZzFRXtQhMl1O6p4bfSxCKZ2CrpNJXxjQeisHnprMtW5KaZuiK2abQIlSu57
         3LMcNeRlZsX9wLI1wnO6etgbzbolu3HXpFWsxCCYSJVOWweW2DKBxBcxE98+axLfFPYG
         Wg0oTOywrZrkmClN+pHgli3aSvmpELhn8nflXzuyXh8Z+4sEGoAkSsw4jb9usoC9diug
         XbVMR9FbYDH9OxQEknlZoSgFF2nv8tkyUPIs863zuYV4/x07JjeRi2q3ZZdyNd5s4M0F
         SCVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351781; x=1797956581;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GW0X+vOC0KoibXmz5duBwfzxzGy3jZXtPeQ29dNcmhk=;
        b=VfdmyubFtxwUQtJ5gHxqMw4pMHL22tecJ7AXG8+eXiyTDOuN6TsPYdcqGeceOZ/bOU
         AAl8rgm66OQxmBuzC29r0UxEmdlAJWMTXyv5dWyjwwh9SYTmOyUSKJKXRXhkFjQxIIYH
         mpqEH7ML8Jdo6PNRN242L8eHs8yHn4rye6pZ+T4NRWcZ7Hl9+wTTF5RRLoR/Dbw0nRn+
         8knyB6HHLVDtuicen/IveHBp+/HO/I32k6fgCQsNEAm9BdYsY9c+NcThSC7adM/ysbqU
         zxZNJrAK6XWM8uC7N30edrP9gZEYse5827nfe1O81XO+iG8JUBdUF6Wl2lel9iM9OJkn
         oPXw==
X-Forwarded-Encrypted: i=1; AL+hErGexU5akOaQxSpFw+GKCjaUQVVmSVNQPUedPWgfgqU+taVI91uDIX1zbbOMfyESt9K73WJfn7H7LzNewwY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVLCEd2svhp/7dMuV/H8uYNrfF00IAyHk1/U/9dIlbVrEK4MV9
	yivM6jWrZb6qki8tHokyDF9ocSbbfYUD9Y9C6mTwZVyjZ9OVHsjQNVYO5S0fj+cASjWV7XAvTo1
	jkfvwsJ8JhnbeMG/SeIhAwBE2VAZiZQVCfkTwPb03wXx/EcocgB+wopSvsPNkNf1rKw==
X-Gm-Gg: AZFdTZfmQyGfemRs3FDkHwj9bSvF2cskjotjwSKvTmF21uZKctPjSWwConZvYvRXkZG
	i1eo6CyvV3gdR7q+b+mJlvGA4g4NepbRYsInv5Q4EhNTiKPcKbXp2R73hK8fcJQ0eaUjSGYpiA1
	BkaBmTQpbygasR+juJmvrBtlggV6n/+Gcfn52P5jXssoqCshI1knL2OdTbxclBfe7B40nhha2q1
	C/inMjRHcZynP2sl59aoIG6a6cOdjs//ZZW4+yuBFoZP3TC3xXJDffFCr/yZgj0E4A1OFdoCUAS
	DjpobeDTT2i7hk5bc8TkYEjTVW5VQ3rKBc3MXhaCZG9ms7KWS7QNJENSL2bnmRiJqyRoarOJVK9
	ed5tAc7/9N+P3+J4L7GbnY07LwBbSE3vBrBifMFYTiiPAq07st78qk3YuAiKSJXWU
X-Received: by 2002:a05:600c:1d06:b0:4bd:8917:2e1f with SMTP id 5b1f17b1804b1-4bd8c1bec8fmr51313085e9.22.1797351781308;
        Tue, 15 Dec 2026 08:23:01 -0800 (PST)
X-Received: by 2002:a05:600c:1d06:b0:4bd:8917:2e1f with SMTP id 5b1f17b1804b1-4bd8c1bec8fmr51312395e9.22.1797351780718;
        Tue, 15 Dec 2026 08:23:00 -0800 (PST)
Received: from sgarzare-redhat ([80.116.143.202])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9286deeasm708915e9.3.2026.12.15.08.22.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:22:59 -0800 (PST)
Date: Tue, 15 Dec 2026 17:22:54 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Michal Luczaj <mhal@rbox.co>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>, 
	Stefan Hajnoczi <stefanha@redhat.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	"David S. Miller" <davem@davemloft.net>, kvm@vger.kernel.org, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net] vhost/vsock: do not use SS_UNCONNECTED for sk_state
 in reset_orphans
Message-ID: <ayFn7OQ7GudPFapx@sgarzare-redhat>
References: <20261214-vhost-reset-orphans-state-v1-1-97ceb06b193b@meta.com>
 <93654266-4d33-4189-a96d-2445c7a061b2@rbox.co>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <93654266-4d33-4189-a96d-2445c7a061b2@rbox.co>

On Tue, Dec 15, 2026 at 04:59:40PM +0100, Michal Luczaj wrote:
>On 12/15/26 03:47, Bobby Eshleman wrote:
>> Commit 3b4477d2dcf2 ("VSOCK: use TCP state constants for sk_state")
>> intended to change SS_UNCONNECTED to TCP_CLOSE, but missed
>> vhost_vsock_reset_orphans(), which still sets sk_state to
>> SS_UNCONNECTED. That value is 1, i.e. TCP_ESTABLISHED.
>>
>> Set sk_state to TCP_CLOSE. Like other cases of the peer going away
>> (e.g., RST), recv() now returns EOF instead of -ECONNRESET.
>
>Right :)
>https://lore.kernel.org/netdev/20261112-transport-reset-state-fix-v1-1-5698375f52a9@rbox.co/

I saw this patch briefly this morning and told myself I'd take a closer 
look at the ML because I thought we'd already fixed it, and in fact...
Thanks for the link :-)

Why haven't we merged it? To send it to net-next?

>
>Note Stefano's R-b. I don't know, but maybe you can carry it here.

Feel free to carry it:

Reviewed-by: Stefano Garzarella <sgarzare@redhat.com>

@Michal but since you sent it first, feel free to resend to net-next if 
Bobby agrees. Or at least we should at a 

Co-developed-by: Michal Luczaj <mhal@rbox.co>

Thanks,
Stefano

>
>> Fixes: 3b4477d2dcf2 ("VSOCK: use TCP state constants for sk_state")
>> ---
>> Signed-off-by: Bobby Eshleman <bobbyeshleman@meta.com>
>> ---
>Something went wrong with ---?
>
>But anyway
>Reviewed-by: Michal Luczaj <mhal@rbox.co>
>
>Thanks
>
>
