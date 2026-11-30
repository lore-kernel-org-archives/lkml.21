Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049622;
	b=GErIQQZ5gjJobKphjoaWj6b/PRYizFExMBSLyqihro0TkNLAPf4TYLEj34PegBGyPbBU
	 IqAJo0AxRPTE1y/Fl8rkExslKDOQSLq9e1EfKHtTtF+FYjg9vpwcw6RD/nBS3Ixf8bkbV
	 ycyMu6dIrOP1o+f7aLJegD2+AJGtGH0eAKGk8/m2gpuhSSWDI7QDEIGd5wuaKG6e/b7wl
	 9ZQFXC4S+lVxw6nE8yw24y1owjn/0OHUBM6JBx1iYereYLRk5tuq9QO86dAHc0Zj6ILVK
	 3+jcs02vZ8UN96HvvINksuouR7gjRE5OvncFWAPTPxGDFOjVFPYg41iWOoWqSPQnaBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049622;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ikkeNYz3C+9mCbgvvS7OBKEYx9psbfP4mvPHYNwO2es=;
	b=z0F3jyURhiIcPGNfXTzsRccnRMJgm2XnXrKtnMC6059adyOKpkuSLXF0+Yx39bXh+9nc
	 qMcp/M9iAEpnbDxCk0ggDvnOMUNMIA+3sB2MtX0LONm5l6t9+yOwB5a9U2D6KYvH0puZ1
	 kfXmC79vZ2npTjyMo30oG6uZBlv6k/zbn+/mTM3EYh+luR1huzeS+8xblU/zXrFZxfGQm
	 fkbu5NiP2VPJ4TkBX6OQXQDMZsHaVDTCghiU8U9YDZO0bg7UJ0jNavNiZ8VMKC9qk8pal
	 wgZz/ytOV3vCI3ZNi00nYHgYSSxvoqjDXE5LFVw2hWz97XFHW57sHytUIfh3JBabduA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=Ow0w5InP;
	arc=none smtp.remote-ip=91.218.175.81
Received: from mta0.migadu.com (out-81.mta0.migadu.com [91.218.175.81])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1AB606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D1AB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=Ow0w5InP
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GiDLDqiuVc6u2VD5l9IPcYoSO+opSg1hIApysAkpiSI=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796049619; v=1; x=1796654419;
 b=Ow0w5InPGBIxVVDJFoEaHPJwYSBnKdYOSUg9rKWQ07BN9rowZ5SSHn+fNgFEb0oRkR29/3Yt
 FKrsdLg7bQB7/wVcXGV+3p8wx8jZDbn+WBZEja5eZKN6xFc6Q6JpDb7Il2j2UrccRmz8DrL4bym
 eNVVkV6IOr9IB3fGHH/ZptRYpycWGF8f3gOCfj1c0fEL0hnYiB/8fp814QemAEHs7xbDrqfHozb
 W1yepD3SPl/7/kNvbtLyvRKPQG71XAaqUg6FaQlQ8GXEFqyOSQcl3Q9deMn0F62Hnv9l/aMPYWc
 Yf6HFQOOaz+r7dpg3sdjtSGlIc2AoocMoiys/6XtMB/JA==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5c742610d8159681;
	Mon, 30 Nov 2026 14:40:17 +0000
X-Mizu-Trace-ID: 5c742610d8159681
X-Migadu-Flow: FLOW_OUT
Date: Mon, 30 Nov 2026 22:40:09 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Dongliang Mu <dzm91@hust.edu.cn>
Cc: Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/2] docs/zh_CN: cleanup headers
Message-ID: <aw2KyTPrbWeCR02Q@wyuan.org>
References: <20261130092246.922704000@wyuan.org>
 <8de8ce4c-9bad-4730-bfd8-da8982958be3@hust.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <8de8ce4c-9bad-4730-bfd8-da8982958be3@hust.edu.cn>

On Mon, Nov 30, 2026 at 10:26:46PM +0800, Dongliang Mu wrote:
> 
> On 11/30/26 6:01 PM, Weijie Yuan wrote:
> > As discussed in [*], the Translator field (and related ones) is
> > repetitive, redundant and difficult to maintain.
> > 
> > Let's remove them to make our source clean.
> > 
> > [*] https://lore.kernel.org/linux-doc/87o6cvrs27.fsf@trenco.lwn.net/
> > 
> >   [1/2] docs/zh_CN: remove translator-related headers
> >   [2/2] docs/zh_CN: remove Translator field in header template
> 
> One minor issue during b4 review:
> 
>   ✗ BADSIG: DKIM/wyuan.org

Yes. After I sent these out, I immediately tested it with b4 to ensure
that it could be applied cleanly. And I noticed this.

The output I received at that time was that there was one "good
signature" and one "bad". But they sent it out just one or two minutes
apart. I was still wondering why that was. Anyway, I suspect that this
problem has been present in my email service for a long time.

...

Hmph, just now I tried again:

$ b4 shazam https://lore.kernel.org/linux-doc/20261130092246.922704000@wyuan.org/
Looking up 20261130092246.922704000@wyuan.org
Checking for newer revisions
Grabbing search results from lore.kernel.org
Analyzing 7 messages in the thread
Checking attestation on all messages, may take a moment...
---
  ✓ [PATCH v4 1/2] docs/zh_CN: remove translator-related headers
    + Reviewed-by: Dongliang Mu <dzm91@hust.edu.cn>
  ✓ [PATCH v4 2/2] docs/zh_CN: remove Translator field in header template
  ---
  ✓ Signed: DKIM/wyuan.org
---
Total patches: 2
---
Applying: docs/zh_CN: remove translator-related headers
Applying: docs/zh_CN: remove Translator field in header template

Interesting.
