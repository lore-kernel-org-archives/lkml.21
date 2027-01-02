Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.59.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798890426;
	b=dfuzQnnBC/+IguyKLhfJDsde7w4gVm7ULqDdBTt/g/r6Br9kWyeaerm2NpyGOXIueCob
	 PqRD9MNYpT5H+elUGXMdBe2DRjwSfHM7ZHcXEQnHJMKJmbyjgZRJOwL9n/eVoNgdKcUfa
	 L5hoLI8dF7BakdmzOlvlb96djhXNo1wIkTVSlvm89UE242JAZXSM5OceFiNTIsACItdDI
	 zcl0JGfEbLIAtFdUxw1vY7RuLPbKtw/09VBLCAX2XOMgtk+2RBTslxd3CGoC2dCBIBGZl
	 5WjxeuaniqCZTpBRIOcbcN3jF8DKgrCCcG4y7Aa4XRmiJZxgEouD2vHeQ9pHuqkZnhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890426;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=dN28xuDWAS1Ft6J9um16xhdrB1DTQXYeaTGkvFog77g=;
	b=dFaq8ZitARTL0HahUcl9NMQBKhagU11UnUFvOWxUGtkVGRGQy0XSyhV+TPMpaat+T1n7
	 GoOr2malJbxqtfnuwq1HAzZS7RCTV9Sw4gMU0rRURreHRLht2/4YMtp00hSfZWBbLHrAK
	 so99jcVZTTGyPSDJrEF5B5bjONK+jnq+6e7ve09A7iAOgAvhVKgHKi+olJg2xM7ZePB99
	 cnEBNjxGZT0aChEgwEfrl820jNAO0YcnGVo09q+qN8sZQ3TPMO8e68BQxHTu1+AdvlfYk
	 owsEgBVSfxDaNWHEDWK8csv3U155u90MHUStNyGuLybm1d7FRaPHBUitYy45KXVgsBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1wt.eu;
	spf=pass smtp.mailfrom=1wt.eu;
	dkim=pass header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=vXczoKoI;
	arc=none smtp.remote-ip=51.159.59.229
Received: from mta1.formilux.org (mta1.formilux.org [51.159.59.229])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C3EC606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 11:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C3EC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=1wt.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1wt.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=1wt.eu header.i=@1wt.eu header.a=rsa-sha256 header.s=mail header.b=vXczoKoI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1wt.eu; s=mail;
	t=1798890417; bh=dN28xuDWAS1Ft6J9um16xhdrB1DTQXYeaTGkvFog77g=;
	h=From:Message-ID:From;
	b=vXczoKoIo5iJPexmw7+8IaSfjCZNf5OZctOLIj8pt6+PKyLfMCsqhZmxSTfZxntMd
	 zTPSLx1rdG6N+gNoiMQ8SJMuUPdDZ+lewPdYXW8fKSYHsY2A5J2DWo33o0jrpZBXjo
	 Dq1bm/V4WUMluooGPlNW5FiFBr+M6Sory2vOTVkI=
Received: from 1wt.eu (ded1.1wt.eu [163.172.96.212])
	by mta1.formilux.org (Postfix) with ESMTP id 248A5C06C7;
	Sat, 02 Jan 2027 12:46:57 +0100 (CET)
Date: Sat, 2 Jan 2027 12:46:56 +0100
From: Willy Tarreau <w@1wt.eu>
To: Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>
Cc: linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/6] selftests/nolibc/test_file_stream_wsr: Close the
 file on all error paths
Message-ID: <azjjsMnlbTDELLy1@1wt.eu>
References: <20261219-nolibc-test-resource-leaks-v1-0-8152e297c9ab@weissschuh.net>
 <20261219-nolibc-test-resource-leaks-v1-5-8152e297c9ab@weissschuh.net>
 <ayewjWabCw9Vk_dL@1wt.eu>
 <1c5351d6-9293-4e0d-a5d3-457a1c0c314b@message-id.t-8ch.de>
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
In-Reply-To: <1c5351d6-9293-4e0d-a5d3-457a1c0c314b@message-id.t-8ch.de>

On Sat, Jan 02, 2027 at 11:58:36AM +0100, Thomas Weiﬂschuh wrote:
> On 2026-12-20 11:40:13+0100, Willy Tarreau wrote:
> > On Sat, Dec 19, 2026 at 11:28:06PM +0100, Thomas Weiﬂschuh wrote:
> > > Avoid leaking the FILE when the test fails.
> > > 
> > > Fixes: a5f00be9b3b0 ("tools/nolibc: Add a simple test for writing to a FILE and reading it back")
> > > Signed-off-by: Thomas Weiﬂschuh <linux@weissschuh.net>
> > > ---
> > >  tools/testing/selftests/nolibc/nolibc-test.c | 14 +++++++++-----
> > >  1 file changed, 9 insertions(+), 5 deletions(-)
> > > 
> > > diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing/selftests/nolibc/nolibc-test.c
> > > index b3bdde487c0e..2db25a62cd20 100644
> > > --- a/tools/testing/selftests/nolibc/nolibc-test.c
> > > +++ b/tools/testing/selftests/nolibc/nolibc-test.c
> > > @@ -1040,19 +1040,19 @@ int test_file_stream_wsr(void)
> > >  	errno = 0;
> > >  	r = fwrite(dataout, 1, datasz, f);
> > >  	if (r != datasz)
> > > -		return -1;
> > > +		goto err;
> > >  
> > >  	/* Attempt to read from the file without rewinding,
> > >  	 * we should read 0 items.
> > >  	 */
> > >  	r = fread(datain, 1, datasz, f);
> > >  	if (r)
> > > -		return -1;
> > > +		goto err;
> > >  
> > >  	/* Rewind the file to the start */
> > >  	r = fseek(f, 0, SEEK_SET);
> > >  	if (r)
> > > -		return -1;
> > > +		goto err;
> > >  
> > >  	/* Attempt to read back more than was written to
> > >  	 * make sure we handle short reads properly.
> > > @@ -1060,17 +1060,21 @@ int test_file_stream_wsr(void)
> > >  	 */
> > >  	r = fread(datain, 1, datasz + 1, f);
> > >  	if (r != datasz)
> > > -		return -1;
> > > +		goto err;
> > >  
> > >  	/* Data we read should match the data we just wrote */
> > >  	if (memcmp(datain, dataout, datasz) != 0)
> > > -		return -1;
> > > +		goto err;
> > >  
> > >  	r = fclose(f);
> > >  	if (r)
> > >  		return -1;
> > >  
> > >  	return 0;
> > > +
> > > +err:
> > > +	fclose(f);
> > > +	return -1;
> > >  }
> > 
> > Yeah the classical trap of the multi-return function. IMHO this one
> > would be even further served by using a ret variable:
> 
> We already have the 'r' variable.
> 
> >    int ret = -1;
> > 
> >    if (...)
> >       goto leave;
> > 
> >    ...
> >    ret = 0;
> > 
> > leave:
> >    fclose(f);
> >    return ret;
> 
> This would stop checking the return value of fclose().

Yeah it was just a simplified sketch, it would obviously be:

	if (fclose(f) != 0)
		ret = -1;

> I prefer the current structure with the explicit err label a bit more
> than the 'ret' value coming from the default initialization.

OK as you like!

thanks,
Willy
