Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798388031;
	b=JhJLEhMLsrxuqy+3qgtmtyGCAy8VfzgVjFH7YTNcFSQrZyG3dq5FXcupG+6q/HJfm7EA
	 GZQ06/3bmSHVHl0uZzsQgtr/BkcefJhGKJR3D5Of3lJxUCu2+HnNvxftCU/LC9ElWahZ2
	 FENXt5XpJOekssKWEEsbaaxBKjY3hjVCKR9ngULXST2epMr4m/RSH+lh0yuGL0DONuYS2
	 rACexk3Yyp7z05EY9a5TM4K7txJ8epLzlysv8cevuBRCy5gSIH2xEh7vOOU2ZjW+xonap
	 f54fJpuR53sIy2afal0978qSjt7hDlVIDmgu/eR+0knD0JyqIWDMrv6dpT0WGIsYXSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798388031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lRLRHlQOCt+iVeUUKYClIflC1I71YSmeHgKvPljRnEQ=;
	b=qhQc6cyxtH/AtWod2r/3V45M1/pzbxf7wsntV7ZDo2I+DTCixFPJ5zbk5xq3yrcUvU6q
	 KxD2hEOQStIFOOY+6gFelGgHU8XDWg14245FR+lFfohw0aVbo6468p1j1Dn3jiHNqbzj7
	 9hnqY6knGCUOx+d0LtzohLftYonLPeE9+yBkMhuFhYyXLPGwfTKjiBbmJTVy6XChW+yfJ
	 MF3HSKSqOdqQoHWBwVOufOTDVXnlTpsc6V7bCmzf5m/56Jx2x7D5sGeZ9ONbqdjS6vJRe
	 5a8EExKONsGgSnOA5VRad2aGPvg6hlFaW+sK7XjrVHNd3iM95dMMRq+Fc6oCdXAklQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="e/YWQwIJ";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B6C606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 16:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21B6C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e/YWQwIJ
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so42272195e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 08:13:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798388029; x=1798992829; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lRLRHlQOCt+iVeUUKYClIflC1I71YSmeHgKvPljRnEQ=;
        b=e/YWQwIJruY94cO74asezzAGE//6Rz7FPi/a1WivZWeLTUymFkH2o28wBvFoDwR6dz
         RxlpgmgEEAjBhLWQLr4kgESzsrA7Mu+9JY29HZlmZf6VaXuHW9bPGBmiKCZbQG9JNhDZ
         vRQ/kt/BAnOWH4wBUw9VbgZ7bf4V6lMFtCPU/nTE0McyAapvmmj7KHaJ44qoJkqyp0hW
         vHyag3ZpO2K2mLmzVYKXISTYsiBPA6efxH+KT7lswW9bDNHW1yUQM+1sOYvpjHecJRy1
         R4dro6MpSg25r+y5HmnBRuOGaqYh39nKEImpBYa6fuedKXdh49zYpz51Dc716gdQNg32
         07LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798388029; x=1798992829;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lRLRHlQOCt+iVeUUKYClIflC1I71YSmeHgKvPljRnEQ=;
        b=bX4AzxOexe9wmT73YP2DWyzvGyUUhX016D1aNRFjpXPYBS3388IhtyBhvap2/IKk4t
         B8BqWGcbSxE3nuDlzhpoto6iIOszadZIof46/YYDm1LKm9OFjGMk6QELoHzL+EkdJ6pU
         lqI3XmYhrn9j5miD8AbiFHuE1zbUXlxLbzCVxg9nIe9UN9VLA2+0YlRolEJmJ39BQxFC
         ETLVYrp78+QzWUrTBMcso7bf2o0+3PFx0fb0CwtUc1n7T7Q7cSrX0HhxbQY5+DZR1OZ1
         kGmN/npB7BpSpKsC8O/R3XZRmUOSbHNQDrpEuhyKKRRJVH83EAW+uifg+j8VaV4FxWaO
         FUKg==
X-Forwarded-Encrypted: i=1; AL+hErG/FutuMDV65PTrEyt72id2yBbSeYW6wbNcRSEInhv8/JWfYEWrxPX7IiJAc9asV8seixPaM2+1XtdHcPs=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6AWY1W4PLULSnfu/gcjZWYulIoEF7EaCPcvqWa2hqxbf0QNEw
	R1c8EXC9bazTZNkdmlDzPR+j5BB3umLzwnXanT8tFGpLSlTmL+M3MO/U
X-Gm-Gg: AZFdTZdzF5NuUc7YRaCmodMZ1kZazvdcLgtfMQ3u/cZq36BGMAEu7Lnh6SCHBRA7IM9
	UxsOMWY4LbOuvCM73LFJtxkFp4Ybg8ovPh4VSvKIleFY3Ba5ZDogYk9zZNj3X51yLtEbHuwHCOZ
	XMObVZ/TjlKat+SCtAqC/GwIpsUUcME+7ymkeGUvWqdZV/vnhKvY8kOr0cjNdWZpSPcjXNQCvMG
	NLPUZQpyzd08xXOavm07yrjvg4MZyK4hdahm/Izbzlqg/GkIpU+J21vEXoJtnVkmabLX9q2PF+Y
	J6YM1Zkm9kXIZgVtI4fHJe1CPit6dGy8csxtD41AogIKn0gIdSWI09KukVuCiGNJmLhZ7N834HE
	T2580SQtptLGZ3yjULvTUnivUaI9tSQecMi4ye/0TuGAd0keX88/bv0o8sio6i8z+cisSB+D9Tu
	sMTqBQ0sXUC9LFyFAZ6+3SPNRr5cZyVtKyl2II/AobQm3z4kcIXVYBMk6WxTJjqzQvm3gY14v4b
	joB2D+sunrN8sAQwoz2q8u9MTieZmDT5cdDddzfY217zUw3GknDI1vHF6tocBltIlOYVJoeaOu6
	IXsy45j3ADKRmjUOUeXHeaihjG/aM+7IU8xrnvDkzMg2gdaOms+xIp2HOZgRKE/ISNpniQlnWfa
	WzSFZpSXpa6s=
X-Received: by 2002:a05:600c:5704:b0:4bd:8348:62b1 with SMTP id 5b1f17b1804b1-4bdcf8aa300mr207532365e9.13.1798388029318;
        Sun, 27 Dec 2026 08:13:49 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bddfe1fc2fsm209230835e9.0.2026.12.27.08.13.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 08:13:49 -0800 (PST)
Date: Sun, 27 Dec 2026 16:13:48 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Austin Schuh <austin.linux@gmail.com>
Cc: Xin Long <lucien.xin@gmail.com>, Marcelo Ricardo Leitner
 <marcelo.leitner@gmail.com>, linux-sctp@vger.kernel.org,
 netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, Willem de
 Bruijn <willemb@google.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] sctp: take the RCU read lock in
 sctp_bind_addr_state()
Message-ID: <20261227161348.670a663e@pumpkin>
In-Reply-To: <20261226235438.466890-1-austin.linux@gmail.com>
References: <20261226235438.466890-1-austin.linux@gmail.com>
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

On Sat, 26 Dec 2026 15:54:38 -0800
Austin Schuh <austin.linux@gmail.com> wrote:

> With CONFIG_PROVE_RCU_LIST, an ABORT that arrives while the application
> is using the socket can trigger this warning:
> 
>   WARNING: suspicious RCU usage
>   net/sctp/bind_addr.c:419 RCU-list traversed in non-reader section!!
>   1 lock held:
>    #0: (sk_lock-AF_INET){+.+.}-{0:0}, at: sctp_setsockopt
>   Call Trace:
>    sctp_bind_addr_state
>    sctp_sf_do_9_1_abort
>    sctp_do_sm
>    sctp_assoc_bh_rcv
>    sctp_backlog_rcv
>    __release_sock
>    release_sock
>    sctp_setsockopt
> 
> sctp_bind_addr_state() used to take the RCU read lock itself.  That was
> removed because its callers were thought to always hold it, as the
> packet receive path does.  But if the application owns the socket when a
> packet arrives, the packet goes on the socket backlog.  release_sock()
> processes it later, without the RCU read lock.
> 
> We found no way for this to cause more than the warning.  The backlog
> runs with the socket lock held, and addresses are only removed from an
> association's list under that lock.
> 
> Take the RCU read lock in sctp_bind_addr_state() again, as
> sctp_bind_addr_match() and sctp_bind_addr_conflict() do.

Performance-wise it would be better to take the RCU lock in this path
to avoid the cost of the extra atomic? inc/dec in the much more common
paths.

David

> 
> Found by the tests of our userspace SCTP message bridge application, on
> a kernel with lockdep.  A small program that aborts associations while
> other threads call setsockopt() on them triggers the warning on net/main
> in every 20-second run, and in none with this patch.
> 
> Fixes: 3cab2afb149c ("sctp: remove rcu_read_lock from sctp_bind_addr_state")
> Signed-off-by: Austin Schuh <austin.linux@gmail.com>
> ---
> The fix and this message were written by an LLM coding agent (Claude)
> working with me.  I reviewed them before posting.
> 
> Tested on net/main in a virtme-ng VM with KASAN, lockdep and kmemleak:
> the reproducer above, sctp_ifwdtsn.sh, sctp_vrf.sh, lksctp-tools
> func_tests (v4 and v6) and the bridge's own tests pass without reports.
> 
>  net/sctp/bind_addr.c | 13 +++++++++----
>  1 file changed, 9 insertions(+), 4 deletions(-)
> 
> diff --git a/net/sctp/bind_addr.c b/net/sctp/bind_addr.c
> index 31737f144c7f..0b20dac2df1e 100644
> --- a/net/sctp/bind_addr.c
> +++ b/net/sctp/bind_addr.c
> @@ -411,19 +411,24 @@ int sctp_bind_addr_state(const struct sctp_bind_addr *bp,
>  {
>  	struct sctp_sockaddr_entry *laddr;
>  	struct sctp_af *af;
> +	int state = -1;
>  
>  	af = sctp_get_af_specific(addr->sa.sa_family);
>  	if (unlikely(!af))
> -		return -1;
> +		return state;
>  
> +	rcu_read_lock();
>  	list_for_each_entry_rcu(laddr, &bp->address_list, list) {
>  		if (!laddr->valid)
>  			continue;
> -		if (af->cmp_addr(&laddr->a, addr))
> -			return laddr->state;
> +		if (af->cmp_addr(&laddr->a, addr)) {
> +			state = laddr->state;
> +			break;
> +		}
>  	}
> +	rcu_read_unlock();
>  
> -	return -1;
> +	return state;
>  }
>  
>  /* Find the first address in the bind address list that is not present in
> 
> base-commit: d1073e098336e9e00a8621ca7b39ea029e87bc31

