Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667680;
	b=5UTgL3ZfGnUCLOWHs1CqwNFXIQcBmuPWvelPIozBds2KBPLtNVUfSEdDzlBrQM0OpnoD
	 EcXyJjTCuvw9E2ag1jvFAj/+IDdxtCImAYM1goK8rUlFQeZTfBsGMHBfVrFD5Mpzc3mDP
	 xeRvgY+cqs2jw9Uvx1qTobaoP9kk3KScaYpXkCo6Ll2HV8D1Bn+eaPDe7QrkScuWLUe3h
	 P0NnNyvHNBd4+OAtYLjy2mzz1dCMu+3dGh/H7a3Gpzuo93MnzGChj+zYOE1+XDKt+wviy
	 s++0uMfeYDcmJKFaLRT7DmeQ3sIV9Rq/DZnf3313mK0/5f3QTEufFofVcrOL86juAAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4O3OJA0nBbUKA5hCJahsNBVisrpjyt6TeSG9T6BscEY=;
	b=Ozug/RxpF6nDwohtnA7u5o5LgAKQ9N1JXbKIeW3/gSUTyrpRydmt+lhdiX05GKrWWfQv
	 XKywvoMkcSWBAcXi/NDGwvdNHWHneT3biGrEIwvFohqzWn5gwum3MfTYexPKpqKoy8ug3
	 UPVhxx/jy2K/OsdztpdZCm6UaNwDftafVZEy1JMbsTyXJEb5u1rkniCDhOaMvd2oD+NlD
	 nDoEOvNKSfpH+VkSATqBpYhJ557HCWMnyaEuEqDvfVRK0ASpeQKBpDNkykBYxKoJS5Vo2
	 Piu/cJ/JtFd91T+BSRBL+gkfF3IfyakSCQk0PeTzEtnxCwlAtYEJ54uHu6p/AzceEWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XnN3eYOi;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EDDC606A330
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EDDC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XnN3eYOi
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so4746273a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667679; x=1797272479; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4O3OJA0nBbUKA5hCJahsNBVisrpjyt6TeSG9T6BscEY=;
        b=XnN3eYOifZTvYMZrF+QR88RL4prYNimQHUQp7dSR9Q7SfdQpnWxqHbMr9D7u4C/6IF
         s8FvcwwhTmUieXzUunr1FlDDMqONiTeQH3QjSOYDaFGO43AMeERF0VfrKk1M/eyMNQN0
         TNichWiHCI6qI3CISbcyBfL1kahvsAAGfBnVlY3pW+Nm4XOt13uKj75gVq2UQtNxbmJQ
         m5uqxTEFDes5f7cSaX1GkkBTTHATgKR/yEFiUTMd9LOng0j7M6y0aZp984k1r6c14Cav
         rK5oF66AaJO2SVOxNa5PSmDVTSlPub4lgBdkuyxHNrNY+VMvpBA6iMBWj2kM4JPHwW8n
         91LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667679; x=1797272479;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4O3OJA0nBbUKA5hCJahsNBVisrpjyt6TeSG9T6BscEY=;
        b=DG7es61tEJWtqZy5JH7K24Ur73phXnt0NEJ5YVzYUyoDKNJPsgxzooj2GkZJFi0iI9
         881sRiJmoTz5c8WzrNo9syxnOgPnWGB6cVnM6p//CqrCzNdZjj3mgTY5cyDJVwvsnwkT
         0RuQEpEard5FH4eJDk08iajLfbrE1qKnzv1K4j2r6ZGpPaSdAPd2dYNma/bki4VvYUaG
         QPV5AZrNTaKj+C9f7rZooCyK+sKVS52TQ8WWRTwLK1OcjjC04Xbqd1dBraG8sqW60taY
         zAbZtLmEDthPs5H2IuGyuJaf2+G+z/12XKDpRCCxsUXH2yZr+xOMBcEb+8aiky2siHwM
         S0Ug==
X-Forwarded-Encrypted: i=1; AL+hErFx1jo4DivAHHAWb21ldoPbrjFetrUx+0QBZW1pqkWNxsT4gz7072c3oHTHtivgy16bzPP9m6BAUOv9QK4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0z8IE0dYEQGMAJWZbLzxhWCuAxbhIXy/oiFxapp5BkB+qCExq
	fplkHMx7mmLcyW6iw1mhfMpd5bCW7LhaWUFyX54lmf2BRbWdvKxPkQa2
X-Gm-Gg: AZFdTZe9fJhfZbM4jGm/2Lu4n0E1pumnpPqiR3N9GQ2wMV/UIomNtq5RNXL3E73uxsB
	nqCYQ7fZ67oOYRfWNEk3+LfHojMoek/bqSrNAyuIUeRb65n97S5nfGMF5CLXC4JmkwKugDTJxSI
	kEcpQnMCrSfUjbHwSP81SXRJFPtOw63U+u8j4/CsDxtZ2KUQqAMSwBO+mTTejqmcaZw/4W9B6Ne
	B9MaDWUKRsYPp2lD5PuGmy1ZW+tMwKCnIGkYPYLM6wQKafQX5hoM1j62NaTy9DTT5iGYOTe/5Hc
	6nyl3s9x1gmrK8FAw51BQ+yECwHzNEgS+c2bEy+o96Xu/PCRw4ubOB76+jGRhgj0WpPYLt2QPzy
	9KLaCyYfYIacHCNAlhufLvXEJUIhn2LAeTZQTUcbUNW9sqrzIVc8Ey4aQBBQnqN4e8SoFbEhphH
	FKxCAmC5L6iP2fAkcDa868L8VVEkP5w6zg3Z0NP9sgoU/ZgrGRjpClPYA36AWMbY0SmYD8Xmgls
	Y1NCTiQVt7oVYdxOzYAb5XAytSjuyYhyO+5f0UcizQNJ3auYmoxTuZ22JQzv8CKnsWYukAWmzSW
	B8HH5zlCrRBzTw==
X-Received: by 2002:a05:6402:4506:b0:6ba:b340:4d1 with SMTP id 4fb4d7f45d1cf-6bcc115d117mr6807696a12.21.1796667678780;
        Mon, 07 Dec 2026 10:21:18 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb4461sm3565077a12.3.2026.12.07.10.21.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:21:18 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Mon, 7 Dec 2026 19:21:15 +0100
To: Baoquan He <baoquan.he@linux.dev>
Cc: "Uladzislau Rezki (Sony)" <urezki@gmail.com>, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	LKML <linux-kernel@vger.kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: Re: [PATCH v2] mm/vmalloc: Bail out if in softirq context
Message-ID: <axb5G37Z7B0L57mi@milan>
References: <20261201173727.90526-1-urezki@gmail.com>
 <axYhGg6Op8nFoO9q@fedora>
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
In-Reply-To: <axYhGg6Op8nFoO9q@fedora>

On Mon, Dec 07, 2026 at 10:59:38AM +0800, Baoquan He wrote:
> On 12/01/26 at 06:37pm, Uladzislau Rezki (Sony) wrote:
> > vmalloc() is not allowed to be invoked from the NMI,
> > hard-irq and softirq contexts because doing so may
> > deadlock on internal locks.
> > 
> > Commit 04aa71da5f35 ("mm/vmalloc: do not trigger BUG()
> > on BH disabled context") replaced the deprecated in_interrupt()
> > macro with explicit in_nmi() and in_hardirq() checks, but
> > unintentionally dropped the softirq context check.
> > 
> > Example:
> > 
> > <snip>
> > vzalloc() in a task
> >  spin_lock(&vn->busy.lock)
> >   <------ Hard irq
> >    irq_exit()
> >     process softirq on the same CPU
> >      vmalloc()
> >       spin_lock(&vn->busy.lock)
> >        spins forever
> > <snip>
> > 
> > Restore the original context restriction including BH-disabled
> > task context.
> > 
> > Use WARN_ON_ONCE() and return NULL instead of BUG_ON(), so
> > invalid callers are reported without triggering a BUG.
> > 
> > Cc: David Hildenbrand (Arm) <david@kernel.org>
> > Fixes: 04aa71da5f35 ("mm/vmalloc: do not trigger BUG() on BH disabled context")
> > Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
> > ---
> >  mm/vmalloc.c | 7 ++++++-
> >  1 file changed, 6 insertions(+), 1 deletion(-)
> 
> Reviewed-by: Baoquan He <baoquan.he@linux.dev>
> 
Thank you!

--
Uladzislau Rezki
