Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798725915;
	b=XovWok1IUkOWzzSBhv0ZQ46f7UJBThTvcYCK7wRU1S90AtV4zV74ympkBS0oUln+Zk3f
	 C9jS2JAXZRf4ueVJKLfttZycnV6cRDU16jQSvKPng02CLX7RbixYM737o+oh+1370WObV
	 mkNCiCyV0FXhbkTZZOBQR3g3ckwGxHefhgm5E15+NScYn6lBLqkH9C7mWWod7bAW7Az0n
	 ttMDgk1XyM+nW3DbOtGUVnIVrM2RlrNka4oHjQHMRCYdVojM310B1xvMoFkj4d5E0vhly
	 rBWC6m6doH+Y3DeNiHeiBgXgILybeuKMelx3DDWrsaUIRR5x5ehWq/OF84OXpFE6Pow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798725915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qDFQksBVEqOuixZJSeb4pX3SR8E4Nh6r6ps+0T9A+po=;
	b=NczQYyvz5D2eYcZc9ECuNLGDOeWlNXI/XJJ9fjaBgL0wkRkg+rppJqEu4ISdv1XQg477
	 aJ/BVDlJusy7j1iQsjycRTr0IaXVIkvvoXgVcv9nlbTN+VefcQGcQW7/aJDcq1JrnM8DP
	 9DzHsxMJD4u3r7YO9SZThOLtDnz2R098HJ7dKrmk3nKxqcE/dAz7kuoyoBqfdCDOQdqsb
	 FcRU2FQITZjqmNHnSsbLx8v0fb5RoxWwqvlpGCknKsu8yRyQFZGtWVqHWtbfdFEuQCzbo
	 LzrhodxmWCrUtnT41O8WBcFZucOuqEcz6f+SzSjxO1DXRoEFL2dRbradVJkNeAVbgMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ssNAImFp;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66864606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 14:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66864606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ssNAImFp
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f13ac1b5e1so5648228f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 06:05:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798725914; x=1799330714; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qDFQksBVEqOuixZJSeb4pX3SR8E4Nh6r6ps+0T9A+po=;
        b=ssNAImFpEsbX8mWpKfp2lN4kK8akr+DuVA02iFq5eQZj4Fgd/bABBr6F2sVqa1iP+t
         +c6AI7eoaXpcjlzQbk2uJwsuB32UzcPXgjLFHSa0RwHOM5v/Qbpo8odPK+reIgNOXPJL
         lUidQHnkM4DVAx7XHeI/TBmwOsJjIJSKEi0RDNwaptl6X56V6e03qT7W1BGop8oFiCBY
         O8k5vLySb6N+3hrbpW7tF25KHEPjF0q2wTw0wzTjWJashYNrWVmpd2QBNAfBz2szxhkO
         uW2ZOB4rJGInUZdgsu4RqafITIMstPZsW2Yq38LcgyRwfXm8TozDPeekZUhWxPp9HC/8
         JRpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798725914; x=1799330714;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qDFQksBVEqOuixZJSeb4pX3SR8E4Nh6r6ps+0T9A+po=;
        b=z/R0DEJ/VE6Vp+NNOAHolIQCj6iOv6rt8FG4XvJOxSbih7Cw3eK8Aw24DY2rY2Xkps
         lHOrWttJTn6VDArbdNgDxpwZEhvAnKubGZyUOU4u2guIxJ2U/ppcrKGIyCLPiDkQcL7F
         LTIEqi3JDaIOMtoJMiN682ArfadzsfZPruvPuHU+SPDkfqn2gRqcYsPmM/TPJKKSV0sV
         E59NiVSzNqjJeZFBc0R57OzDfB5z1omsEbi40P7KNfRNbR2NJAJoTZRRqQ0NZN/+LpVM
         tG7PeILNgwwEn92lYQjmw79y+l4hP8JSgEBM6I2PFXt5fVTE9Mfsh4R5DwgLrwhEaNmR
         g8JQ==
X-Forwarded-Encrypted: i=1; AL+hErHpYqWQo8EVYJqNLSlDHIb0b+dMnj/5lsNuOY7mVRXRPRpuQPipE7pCn62Zh5MHtvAP/KCJAcGndWycr/Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3rm1jX3piKrvOMvLNlWbW+eIVyE0GeBoXNACsLSFWJu3aWR2r
	1AeuojX7VXcsVHSBU0Mf5fWc4E9yBGwWq5GYzkHrqbufkZKfzO3tBaQb
X-Gm-Gg: AZFdTZd0vUNlVjIwdtsEnUck88F75wIPH0YMvsFZii7h/e8fCnk9KIl8aaKN/8VmzlU
	kmyoBJ/LJ1GGcbcZMTUhY1lp7ZKHpFownqfaaYBCVGH+k2HFmj9lvuKqPAGQSGV54YHeCvDUiaL
	dGP0s68AZEPLxpFtfI9LjTEzloCv1Q8RKXNBoForAt2PcfnvvUy0Pas+PNsjd+PJeyXTtnCQ6jp
	W1Kscmvw+B1NsMbS4ksbWXJiJ1aEM7MdxyygGTVOx/fRh68Yvy+sbgw684EKVB2ig4q8rV/UP9P
	Yz2uwBp/48xIq+kPCL7Ix7H+/dRz18WoqvunO4oKhv71rPmB50s9Q3+AyxFExWiO6NIy+HV4hoQ
	WhCC8xGtWmzair6eZEAJdEDoDfLJZI8nWAKnX5/LDPNa2OrhPOo4FEL2Kw5cPiiXbeGb9eLPEkN
	0DAltKVrGlHmKjSr3Li+0Z7zAZQ9LNuKoTOoONBbI053uLD6LfrnkgYD0Ve2e7FPPflFlsezWHo
	5tkMg890PnCv+gfSV0knIGV8eAi7j+Fr5+/gDjloyhz86SsQBvXdpAjWNtVyYSbWtMFEk4BjnKA
	z6gm7VT7X3BxzzDkbQjHX/z9uNBA+hR3aU15VSt5eEJIdzBwztQhhKzTE9bybett4l6gfHG+zX0
	E6TWIYIfyL0u0fUIkt+RFPZJu1JNZZ8Y7
X-Received: by 2002:a5d:5848:0:b0:4f1:8712:ad36 with SMTP id ffacd0b85a97d-4f18712ad72mr750875f8f.18.1798725913778;
        Thu, 31 Dec 2026 06:05:13 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e47cc58sm52138367f8f.36.2026.12.31.06.05.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:05:13 -0800 (PST)
Date: Thu, 31 Dec 2026 14:05:11 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Andrew Morton
 <akpm@linux-foundation.org>, Chuck Lever <chuck.lever@oracle.com>, Daniel
 Thompson <danielt@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Jason Wessel <jason.wessel@windriver.com>,
 Jeff Layton <jlayton@kernel.org>, Jiri Slaby <jirislaby@kernel.org>, Joel
 Fernandes <joelagnelf@nvidia.com>, linux-kernel@vger.kernel.org, Mark
 Rutland <mark.rutland@arm.com>, Masami Hiramatsu <mhiramat@kernel.org>,
 "Paul E . McKenney" <paulmck@kernel.org>, Puranjay Mohan
 <puranjay@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, Yury Norov
 <ynorov@nvidia.com>
Subject: Re: [PATCH next 00/11] tracing: Remove trace_printk.h from kernel.h
Message-ID: <20261231140511.62f38d80@pumpkin>
In-Reply-To: <20261231081438.4df26d55@fedora>
References: <20261231105725.293069-1-david.laight.linux@gmail.com>
	<azY3vdarOoutNWl-@ashevche-desk.local>
	<20261231130355.7fd497ba@pumpkin>
	<20261231081438.4df26d55@fedora>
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

On Thu, 31 Dec 2026 08:14:57 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> On Thu, 31 Dec 2026 13:03:55 +0000
> David Laight <david.laight.linux@gmail.com> wrote:
> 
> > > FWIW, there was a discussion on the similar patches
> > > https://lore.kernel.org/lkml/20260624081806.120105649@kernel.org/
> > > 
> > > Did it fall in cracks?
> > >     
> > 
> > IIRC it petered out, but it was much larger than this set.  
> 
> trace_printk.h is no longer in kernel.h
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=4b9cae768eff5f92c9383738e8bff21fd3cc3eb6
> 
> -- Steve

Looks like I'd missed that actually getting applied.
I'd remembered a different (larger) set being proposed.

David
