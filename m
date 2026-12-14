Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238030;
	b=oJgdMUnuKC9DZvp8Kbm8wcUi8kAj44j715LqkFbBvt1F8Ev5gv2/sfhL2xfQ70mfnUa2
	 v01XaaDD59HZ87Nphjeb/ntlYbIhTRGntArajRszJ56V9GIal0FcTBOfJxNGG9aM5IzeQ
	 ghzcngFpzwvJyAp/x72uoblfd4PGt/DWf4NixL6Yw7gmbBm5s2HvRDnjo7559E+s6Wedo
	 Ety7DLUjvcYkZNgNzZ3Nne8xl8WbqQIQdi4oWs/gNojUJilFLBNLReuUVGVLPfkO3RuZo
	 e/rVFWsUE740uKesgKbBwK7DfZGiJ+2YhCVr8lbDL4GdoZIyK/4CYG1VNgadDqCVn3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238030;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=u1Gj/YHL84IEhv59fWwhE8V3JgA6P+iMuCA+SmPzs5k=;
	b=N0zr0Hiz6F20hODDtIoAEo7cqBFy5DQkxcV5JdutMsBbvuF4z5STcKZsgxNf+ihR0fY2
	 7IZiYTwvHF3rgr/EAMjSi8pJZcTDLR9NNAIpb6JL1Zs6BWEQrrvRjr4l1FbUA/QD0/COr
	 fFG5cUyCeeRMkNYPdrPWhkLIzA4Qk/69pNwMmyqQMzEzX8Fo1J2+aIn6GbSAkwAllipvc
	 7cxG/u0QrsnsRgxy8jUD55Qb9gUesoR7KDcj1zV5lwvHaPXF1LX7X9dB7QHgyRQn3xure
	 ZJv6U61m5qR5Evjsb+p44hBodnLTFdY+hoUQ7EaqCuHo10T2ZuFwGWt5VJ/B9dfItNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZIpVDGqX;
	arc=none smtp.remote-ip=95.215.58.72
Received: from mta1.migadu.com (out-72.mta1.migadu.com [95.215.58.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C359606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C359606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZIpVDGqX
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=AGJtcCye/wZ/uC+7OKZSSkfkdaXvZFksqW/4UsSUteI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797238026; v=1; x=1797842826;
 b=ZIpVDGqXBCCKGb6NxuI9bfrZaWVFR5/7ijAVD6HsPmFGrjB93LIm4p90J3lJJ/HE8ll/KIYC
 c8AUCs09JP6Y6fUkk/41+DWRS41XRZEE9QH89iU9PCpzEyYMKBb02/pz74iTISDWVZLJ8xOubYg
 5IbbmxXtAw5ZBG2F4yVHJghU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 9a286f4b358e296a;
	Mon, 14 Dec 2026 08:47:05 +0000
X-Mizu-Trace-ID: 9a286f4b358e296a
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 16:46:56 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Chris Down <chris@chrisdown.name>
Cc: Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Dave Young <ruirui.yang@linux.dev>, kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org, vschneid@redhat.com,
	sourabhjain@linux.ibm.com, srikar@linux.ibm.com,
	kernel-team@meta.com
Subject: Re: [PATCH] kexec: avoid losing kdump when panicking during a kexec
 reboot
Message-ID: <ax-tAMAatcXGeiUm@fedora>
References: <82aad498df79af288947b49d4f4d4a99ae1dd3a7.1796800197.git.chris@chrisdown.name>
 <axpkSs_EJASEZmI6@fedora>
 <axt1VfnyAg5a-4x-@chrisdown.name>
 <ax-XMbd-_PapAX4f@fedora>
 <ax-kTmRfUKAsfytc@chrisdown.name>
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
In-Reply-To: <ax-kTmRfUKAsfytc@chrisdown.name>

On 12/14/26 at 08:09am, Chris Down wrote:
> Hi Baoquan,
> 
> Baoquan He writes:
> >fixing it is adding .shutdown(), but not fixing kdump. I am very conservative
> >about this because I doubt how much we can really benefit from adding lock
> >or whatsoever to support vmcore dumping during kexec reboot. Adding a lot of
> >code and complexity to make it is not worth.
> 
> Thanks, that's fair, and I agree that adding the missing .shutdown() or
> fixing a broken shutdown is the right fix for devices left in flight. The
> reason I still care is that finding which driver is missing it, or is
> misbehaving in it, is much easier with a vmcore than without one.

I personally do not suggest spending much effort to add code complixity
because all the on-flight DMA corrupting kernel happened in 2nd kernel,
usually it was intermittent observed and mostly it corrupted initramfs
region because it's bigger. We had never met corruption happening in 1st
kernel during shutting down or jumping. The special handling of virtio
.shutdown() could cause that failure during shutdown period. If you
research the virtio device .shutdown() adding and the followup fixing, it
could be an exceptional one, that's why I said it could be not worth
solving it.

> 
> I have an alternative version that I believe is much simpler than this
> one, and it doesn't add a second lock. Would you be OK with me sending it
> as v2 so you can judge it on its own?

And I suddenly noticed you add CC to kernel-team@meta.com when I replied
to you in last mail, you are probably from Meta. As you know, I have an
conflict and argument with your colleagues in xswap/vswap thing even
though we agree to collaborate, who knows. I need to stay out of your
patch reviwing in case you might think I am against you. You can repost
with new way anyway, I believe Mike and other maintainers, reviewers can
have a look. If I like your patch, I will ack. I will mute if if I still
reserve my opinion.

Thanks
Baoquan
