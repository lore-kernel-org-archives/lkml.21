Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316288;
	b=zBZcYOh9oNC/VjmG+X5F7NVc8utYnIwhOJH0tLYeWeC8jxipzLfrXg8Dm0+N/s/EHKeF
	 A1YFKAJn4B1ol7InPVfx/3AGUaULwhwLJzWCJqzdLOVPNeF7KXgQPzo8camNuQh3McKWs
	 hk6H0hi0t5+vlDKJpc4LXnI1B1vEEElQKlqLGPqxnLSRrNQWNb5S/fjenl+wqZEv0Im7a
	 8qds122pVN/T7UZTBr0zhs723vVqxGuVs3JymLFPM8XNQBQ/rOsGB1pylxlhYMpD/l+0R
	 tzwVH3uy1V/loBCk7qTCrbQusKOETk8QgouoH8l7ynuUWj58CcGCGWX3VV0C/stM5Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316288;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=w4GUG0i75UsXCyst2ehAw8baS2pSu63WP/yw6TDjOzA=;
	b=BjQyua26TI5SiND+CCJKPzYnETfJla0zw5SCjiTgtqhFqHvY2YaTExK65Ma5y7aIJfGh
	 8pIV57KpW58ljl3OP60IxLKFXj96yKl08sjcDB0dsxHJ9DqgOS3CyB5dJjuf7xuMLPkA1
	 6snFlX0nl0Y9nIVEvcNRjwGZnuTEVkC0Y+lhtpDZVVFGBS+BwRZIdPl+tEDRRkXLSZ3MF
	 JFiYkzr6CcY/Zh5ESzlpuBoe35JwE14PShpObxi83UdiJu9Ud30pJoUZaYSvRkasNphFm
	 qNB8W2nT5q/hJMEhAf5RfD8W8QqfDNdBVL52dSO+6IXve9K8w+VZ/vb3Rl9hcMmKp6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=skuJzrfr;
	arc=none smtp.remote-ip=95.215.58.251
Received: from mta1.migadu.com (out-251.mta1.migadu.com [95.215.58.251])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D91A5606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D91A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=skuJzrfr
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NMLLT+6mvsIHq9bml4fZ5IWitJtGbpxKms+Z9SR/fNo=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797316285; v=1; x=1797921085;
 b=skuJzrfrnAKe7swiHg274r4YMieA6LHF0I710jD42ZrM5TbyrL8oDw8WZ3wVwXy4c+fblPaI
 dThzUXB5DeDoKGNEIHfE5lWpn1I8e5ijZYnxBaRtqZXDAkJOrSI+E9MmdByzWk9+Dl6DOFGKTCR
 QPy3tL/y7Ex/CWO7CtDrDSa6Rl0TFFjW8/IyfsLmu5BI6K0l7p+zmFI/T1gUZwOZB+8VN27uOfx
 Ee2gugG8xSPR1+wktaouddNMcnNzrd+FLRVwhHLKEfzdGyLZ4cFY5j/E/iF/4QwUiEOd9lRnEqo
 /7Xfl1nIW5AuDhKNcjoiCEHlvSswUy7K75qCzrfQzgTwA==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e2b3aaa99a73cbee;
	Tue, 15 Dec 2026 06:31:24 +0000
X-Mizu-Trace-ID: e2b3aaa99a73cbee
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 14:31:21 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Jonathan Corbet <corbet@lwn.net>
Cc: Chen-Yu Yeh <chenyou910331@gmail.com>, alexs@kernel.org,
	dzm91@hust.edu.cn, si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 00/13] docs/zh_TW: process: add translations of 13
 documents
Message-ID: <ayDeuerOiK5MDg8x@wyuan.org>
References: <20261123110637.172045-1-chenyou910331@gmail.com>
 <axFX9FWlnpyuoXUd@wyuan.org>
 <ax93PbuIcWfS9Y0C@wyuan.org>
 <87pkv3x3ew.fsf@trenco.lwn.net>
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
In-Reply-To: <87pkv3x3ew.fsf@trenco.lwn.net>

On Mon, Dec 14, 2026 at 08:55:35AM -0700, Jonathan Corbet wrote:
> Weijie Yuan <wy@wyuan.org> writes:
> 
> > If nothing else happens, I will send the merged version of these two
> > series to Jon by Wednesday at the latest, to avoid getting too close to
> > the merge window.
> 
> It's already too close to the merge window, really; I've already
> settled docs-next for this cycle.  

Sorry, I was being very unreasonable. I've noticed days ago that
docs-next is already frozen, so I definitely should not try to do
something before final release. I must have been out of my mind,
sorry.

> I really prefer to see larger changes before -rc6, and try to
> stop the flow entirely after -rc7.

Sorry that I didn't keep this rule in mind, now I've firmly
remembered it.

> If you get me something quickly I'll consider it, but please do not
> delay.

Got it, since it's a big patch bomb, I won't post it before final
release. Will polish them better for the next round.

> Also, FWIW, I had somehow been expecting this work to come via Alex's
> tree.  It doesn't *have* to be that way, certainly, but it's good to
> know what the actual organization is.

Yes, Chen-Yu and I were trying to do our work base on Alex's tree, and
some actually were in the last round as you know. But this time we were
doing a relatively quite larger patchset trying to fill up the existing
gap, which unfortunately took us more time to review and reroll. So they
missed Alex's tag two weeks ago. Then I was just thinking that we did
not want to miss 7.5, so I wanted to send these to you this time.
However I didn't notice that everyone's time is tight especially at the
end of the year, so this series was again delayed for a while longer.
But yes, I should definitely stop trying to pushing this series into
this merge window at this point.

And I'm also very grateful to Alex for taking care of our work even
though technically it's not his responsibility. However, sometimes due
to a lack of communication, misunderstandings occur when picking up
patchsets from our side, e.g. the dependencies of each patchset. I'll
more clearly mark these chore in our todo list [*] later (I didn't cc
you as I guess it may be a noise to you :-).

Thanks for your reminder so that I won't throw a large bomb this time,
and I've kept your words and Linus's in mind again: If you don't have
stuff ready for when the merge window opens up, just admit it, and then
let it go.

Thanks.

[*] https://lore.kernel.org/all/axLEPpZ86clPDNYX@wyuan.org/
