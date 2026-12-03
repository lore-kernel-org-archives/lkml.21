Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293591;
	b=vHKA+HRpaZZ5NLH4fgxiXiHklFXkkb3Fu6BPoId3A3y+BMqK8Zutr7NrLgDE4Tkt7vCk
	 d6xVOkdJdOyovzzePHcXotLafevcadkoGt9KNW70l/yFZVtgWLo+1JKZtPBRZ5LD/PpGm
	 TurxdMh1puBhveZWIuJRlHc3FPXYwm3te/t3SPV82JEwo/hkRBlgD0EscYj2N5qhPMuge
	 tFnwWRCApVgQRwhyU8VHfcy0Vy8MCGwys4V4R8n3WNAqCg89dxOl6s91SoLSq1EGk2wvg
	 wUxkqNtDg+nABvUaJiJviMh9KB730NjDHBC4NH1KfpLBvuXPDTHM7BY7dz4aOJ7Ymdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293591;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=GGJ6H1loSXenb8OPcEfZ/dWzXH6eer+tDKs1j4dhOSc=;
	b=QOAkzk8KNmW2PnT/JDvI2L3JlfbjKs4vPmxnMW5PYvII9NRwc1KZ/h5mariV1LnCHqu0
	 unt36dDIWIiA4Aq91M+yFy0J1oTc8EfU0lRkqOKH2mDH7N0XlulI068NGLPjcPoPkzHfk
	 sa+DN2WNg1PxQjRLiyc6yeSSirDOPhNDA9h5iZhNq/Isx+HLaHP8tJ7yOCsOL/Me1dNgO
	 KWN/RUH1YVp4WQkr5sLkoVLTROXi+OlW/yYRfSsylMP1DIiISKG4o9m657ISrCa5aI3OX
	 35/ThxF4d6BDSV3/rT+/zK5xm9OS4I5MLWiNQyULOCX1ZqlJccnS3UZ38KKwBZLp6vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fS2a9mhA;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8C5606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB8C5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fS2a9mhA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796293589;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GGJ6H1loSXenb8OPcEfZ/dWzXH6eer+tDKs1j4dhOSc=;
	b=fS2a9mhAng840U2yi4p7mvLE+Wnb5Mqyk+ouWUvHXetmKX7/I1buGBpHK9Gx8g++D7GlY3
	6pgvrJ9SFxOuCq1I4DutlodLUetlFt4N9c3hWjWolRLCNNydlB2iVyxDpINNF+NcLIXU98
	rn0fat6javjl6AI2Ue779TwWE+d15pU=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-454-tK92he4yNuaXvDhmHNS1aQ-1; Thu,
 3 Dec 2026 10:26:25 +0000
X-MC-Unique: tK92he4yNuaXvDhmHNS1aQ-1
X-Mimecast-MFC-AGG-ID: tK92he4yNuaXvDhmHNS1aQ_1796293583
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7646318BE380;
	Thu,  3 Dec 2026 10:26:23 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id A534AB89;
	Thu,  3 Dec 2026 10:26:21 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Thu,  3 Dec 2026 11:26:23 +0100 (CET)
Date: Thu, 3 Dec 2026 11:26:20 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Christian Brauner <brauner@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Andrea Calabrese <andrea.calabrese@amarulasolutions.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] signal: simplify next_signal()
Message-ID: <axFDzCGO7sU1WyfZ@redhat.com>
References: <20261201203145.299191-1-bradley.morgan@linux.dev>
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
In-Reply-To: <20261201203145.299191-1-bradley.morgan@linux.dev>
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

On 12/01, Bradley Morgan wrote:
>
> _NSIG_WORDS is a compile time constant, so the compiler unrolls the
> loop anyway and the switch is just duplicate code. Same thing commit
> b7a8d7589a632 ("kernel: refactor: shorten has_pending_signals")
> removed.

Reviewed-by: Oleg Nesterov <oleg@redhat.com>


> 
> Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
> ---
>  kernel/signal.c | 27 ++++++---------------------
>  1 file changed, 6 insertions(+), 21 deletions(-)
> 
> diff --git a/kernel/signal.c b/kernel/signal.c
> index dd770e68faee0..c119411aa9ed3 100644
> --- a/kernel/signal.c
> +++ b/kernel/signal.c
> @@ -184,7 +184,7 @@ void calculate_sigpending(void)
>  
>  int next_signal(struct sigpending *pending, sigset_t *mask)
>  {
> -	unsigned long i, *s, *m, x;
> +	unsigned long *s, *m, x;
>  	int sig = 0;
>  
>  	s = pending->signal.sig;
> @@ -194,7 +194,7 @@ int next_signal(struct sigpending *pending, sigset_t *mask)
>  	 * Handle the first word specially: it contains the
>  	 * synchronous signals that need to be dequeued first.
>  	 */
> -	x = *s &~ *m;
> +	x = *s & ~*m;
>  	if (x) {
>  		if (x & SYNCHRONOUS_MASK)
>  			x &= SYNCHRONOUS_MASK;
> @@ -202,26 +202,11 @@ int next_signal(struct sigpending *pending, sigset_t *mask)
>  		return sig;
>  	}
>  
> -	switch (_NSIG_WORDS) {
> -	default:
> -		for (i = 1; i < _NSIG_WORDS; ++i) {
> -			x = *++s &~ *++m;
> -			if (!x)
> -				continue;
> -			sig = ffz(~x) + i*_NSIG_BPW + 1;
> -			break;
> -		}
> -		break;
> -
> -	case 2:
> -		x = s[1] &~ m[1];
> +	for (unsigned long i = 1; i < _NSIG_WORDS; i++) {
> +		x = s[i] & ~m[i];
>  		if (!x)
> -			break;
> -		sig = ffz(~x) + _NSIG_BPW + 1;
> -		break;
> -
> -	case 1:
> -		/* Nothing to do */
> +			continue;
> +		sig = ffz(~x) + i * _NSIG_BPW + 1;
>  		break;
>  	}
>  
> 

