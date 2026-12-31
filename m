Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798722906;
	b=RUmenVSNhRe18+FnHUlrBnJAJzh9xy+b7QmYdnfxNSRq9K+pfg+mjP4DZCzM4FJrcflm
	 M/jACMtIPcUquBqd8JDkuKCR/z4nU57NkCJCWOo5aSF86/RYmFHG66zvrlgLaH060UaR0
	 +0RzYyBGv6XDwVxRmR9utQshwCWhrwnkyQ+vIIlX+asv3FpOVzYdmgIzujZ3ikxrC+aR7
	 Jlq3A/prrvfbI9P9vjYRm0fD7H2MCNwJscVlen8baSXXzGwDLLKjyZPyiXOVvDGiplhQH
	 D7wAhao3fwxWeCKobi4EBjvFUDRzIGqRtNxSOGUaKgTcgkpTB9A3po2TUajBB83SEXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798722906;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=onYJPJrvo5pg9x41wQkf39p+UUBgVgZDzHBMn1FdAA4=;
	b=yY5tQFQBZtj/2yuLUM/JFfq+MkVypLxiJsSiJ2Rb5LRvB8a+a/qCnrKwXFJk40ZM3dEp
	 bfbu9sN2l+EFDvphSMNMh/SkO+Dal8dA4upA1XdmCAO9mRTzNoJRhbw0p6jS0RC9LNl4b
	 9DWdE69qJS/zjK2Hl7iSa1koCmEr0b230NSJVnxhExaSCckNafiyovBJ1ZV6dnDpoyh9U
	 /qggUVaBMm+yLpmymD8IcoBX0UI/aUUWQN3rfeH+1/0AvlcNXv36KKW9bRUYZnNMAGn3e
	 etAKIIwHkIgtmKnmItVBWK/bkXrEpb+47Ytr1fyf09g1DOc2dKCBr8TDsdVQUEBJV7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=GgWdCDL9;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EBE8606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 13:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EBE8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=GgWdCDL9
Received: from omf09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 979B71A02D0;
	Thu, 31 Dec 2026 13:15:02 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf09.hostedemail.com (Postfix) with ESMTPA id 135FA20025;
	Thu, 31 Dec 2026 13:14:58 +0000 (UTC)
Date: Thu, 31 Dec 2026 08:14:57 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: David Laight <david.laight.linux@gmail.com>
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
Message-ID: <20261231081438.4df26d55@fedora>
In-Reply-To: <20261231130355.7fd497ba@pumpkin>
References: <20261231105725.293069-1-david.laight.linux@gmail.com>
	<azY3vdarOoutNWl-@ashevche-desk.local>
	<20261231130355.7fd497ba@pumpkin>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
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
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: 135FA20025
X-Stat-Signature: hcw75ij1hi5r8zpgfiyoj3esbeasy4ad
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18X/pmARgC6EY7+/oDf/nlb+BiO0t6qFYE=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=onYJPJrvo5pg9x41wQkf39p+UUBgVgZDzHBMn1FdAA4=; b=GgWdCDL9sJfjHTnaGh47wmUrQ/9H9UWg5G4OWZ+CAVOdyqzpFMmeZHEunNkeWc/FH7fvz1OhWSW59r7+3MmJxj3lfthGf7PLYtBSC/cARrTISWizZrsgJ6VIflGuMWgKoDY47dTP/jWZBo+FoxIhvj4DxmNeJLWYE45RaWgg0nk=
X-HE-Tag: 1798722898-817136
X-HE-Meta: U2FsdGVkX1+DFyzSVpYgIJfK7hsfwIBguy65F6B7/6HUnEBX7GJrBwOwhxSswkrbAljhJIzrjtg1sl8JxiLzSs4sppQE3HLaVNcPTEutHGAoIita5qclX1TecMv+4cgoWURUyI205ipuniIQwdPjs2zeJ41iQyW6Fb1M7jCsmA1le9SS0W4yNCxEv5eDuMG0ZTFkAss7VtsQlt6s8ocWlnnBXbDJkC6Pz6Mpgp8HKEOJKbeeGzO1QG4r7lUIqEpcomzt7/rpOCDchQ5rJGwD9rDXvG06HEHeyPpM9e+aSyoTO+esroLQpShGRiyvvrjeMbqsq0NXO5z48FcpTBBTD57+JOLNvsZFg5iSFopSzAtxTtC+ih5P0Q==

On Thu, 31 Dec 2026 13:03:55 +0000
David Laight <david.laight.linux@gmail.com> wrote:

> > FWIW, there was a discussion on the similar patches
> > https://lore.kernel.org/lkml/20260624081806.120105649@kernel.org/
> > 
> > Did it fall in cracks?
> >   
> 
> IIRC it petered out, but it was much larger than this set.

trace_printk.h is no longer in kernel.h

  https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=4b9cae768eff5f92c9383738e8bff21fd3cc3eb6

-- Steve
