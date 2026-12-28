Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468702;
	b=JBsSGFyYD/mQKl58NmccMa2ZN73CcFsFGldRxZ0DvpxQ36QdNGx9JBy15tO9pvrKqHT4
	 LaKnZr1GAu5WGj6PIxir/x1YfODkziqI1zU8rguNuK0lICe1IjyNJTaWhCWs1EAD8qLhQ
	 kH7xf5BvDuoYW9ebcl2dcD8zfaPIDJFUI6v9jzWjM+GB0H6FmaQ/5U9MxAMBDlYVLraWV
	 nAV5eh3viAp6gR+WSRPA7JdlZBZvjeRKl0xuGp84tRwLRrVziJOhDPM6Ti+Q7vRUDyeLZ
	 JWc2iElXwNM+UX1eJ8f+QredZ3KuYhEJs14wd4TU1cRi3Btv//b6JvPJjhid4tNQyCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468702;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=VrhJaYvkI9OYHrywW41y+cZBH8RC0eNO92ZnGZxL7ag=;
	b=FXetFePTOGtqnhaBKe2fAe0hSGFVAUyUlke3iRI1uEK+IjCpOzoumVdK/wuKR5hJVH6o
	 AqKYMyVAW+sJsuvCj+0mvjwJ3zJAHkCtrL1MlSsuGBXU0pGSEBcAH2Xgt7zlBxYvSYtdt
	 b9WOf7dFdF8u0eq/McrB1XnnmEGgJCeN+mOnd88JjKj/rZ8uSHcPCkiuodBfNWrB4YRjO
	 7dBU72eFS8GmJ4Kz7l9b7hls0vYEb8zHZKeQ/Zicwv5mRcNE+Y4MM4/g9mCI2zwuVPaSQ
	 afloodX0RX+QLOyVplPx/8Kuy7lMhJAKeK2eVa90znmDpa/FVr8n7JDWx2wZFs76sAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=zXdQBgi0;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=h0Y+zaR1;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBC96606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBC96606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=zXdQBgi0;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=h0Y+zaR1
Date: Mon, 28 Dec 2026 15:38:17 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1798468699;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VrhJaYvkI9OYHrywW41y+cZBH8RC0eNO92ZnGZxL7ag=;
	b=zXdQBgi0zqXagy5QVplhZFr7KEzsITQM6a5QZ7EMY7M6nwV381MPlWaT+CxLSFuHjgwUBt
	Pq+A3PMy5jyFJriqfo+7crr+JmI+22xQuZrHPG5aVion7bH1f0G6dB05gtJZ6mgFi2IbDB
	jzQMQxDiLNacB7xKvSMEp5eqQieHdINGSqvyH7CKPtAyz6HrqLAsTKzWS3H5pGZDe9U9WF
	FOr4m0iIQ2nCjg2woLcNIVROjOuvmQv9HwSzMWpKrusbys7CwD2+AgTyTiPt8uQDswJqI9
	B3jbRuIV1Y6KYxjrLaNRZRY6xPyppP5GXIwAIZ40d5HYV1mrrwvH1fj0zGPPmw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1798468699;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VrhJaYvkI9OYHrywW41y+cZBH8RC0eNO92ZnGZxL7ag=;
	b=h0Y+zaR1gCLjuf25j4prQ9U/9aU9L0Uj0W9LaiCwRDJY3Bj++0f9Qj3lBbD/wQLxRhc/DD
	D6kGKPTdXtv1XwCg==
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-um@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] um: link .lbss/.ldata/.lrodata correctly
Message-ID: <20261228153328-2eb05c6b-b068-43e3-8c55-f74483991b92@linutronix.de>
References: <20260923153523.987904-5-johannes@sipsolutions.net>
 <20260923173523.3675aee4f2fc.Id8b553b971d1428abb1bd1222016758314af3098@changeid>
 <20261228145931-eba2f149-a7c3-4e07-8062-11a0e70d6619@linutronix.de>
 <b04f9faeca31934955fef2f8fb2dc6260dc29aa7.camel@sipsolutions.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <b04f9faeca31934955fef2f8fb2dc6260dc29aa7.camel@sipsolutions.net>

On Mon, Dec 28, 2026 at 03:25:53PM +0100, Johannes Berg wrote:
> On Mon, 2026-12-28 at 15:05 +0100, Thomas Weißschuh wrote:
> > 
> > > +++ b/arch/um/include/asm/common.lds.S
> > > @@ -11,6 +11,8 @@
> > >  
> > >    RO_DATA(4096)
> > >  
> > > +  .lrodata : { *(.lrodata .lrodata.[0-9a-zA-Z_]* .lrodata..L*) }
> > 
> > For me this bit has the reverse effect of what the commit message promises.
> > String constants end up in this section, not in RO_DATA() above anymore.
> > So they are outside of __start_rodata/__end_rodata.
> > Which leads to: is_kernel_rodata((unsigned long)"foo") -> false,
> > breaks things like kfree_const().
> 
> Strange. So before it wasn't even considered _kernel_ for me, maybe it's
> just two separate issues?

It might also have been a clang bug originally, which has since been fixed.

> IOW, would you have noticed at all if it was not considered kernel? But given
> that it's is_kernel_rodata() it seems you should have noticed?

I think the problem described in the commit message would also have triggered
the issue I am running into now. (The static "none" fallback name from
alloc_vfsmount() is actually freed). When I drop the explicit .lrodata handling
from common.lds.S, everything works fine.


Thomas
