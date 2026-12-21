Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865341;
	b=A7wOD1q/IyDfgZz1jDS3r+s4EXVeO1q8jtJyWtTiDr3G7dNvp4LJj92y1eBxJVPbmJf0
	 hFnGg4IKvVqnQpVHOUaLZngaFyS/RHqKEUYrxPzHXsPcdFLmxEh95al+3aBuml0DUECAd
	 jg2ZVFIrQ7phKgQZv4PlchdiSxBl5hcN1Pgb6BnIZVltjHaOjbrCxohHJQ78pCx4MV4V4
	 i3zDtv2KjHXLRIvz3QJTSm82kQE/eSAto7ZLGnr9KIfYo8GXaMCT5DrMdNxTp9CT0hAId
	 2Gp2vZE68iYU4cBjse71B05lZW6rS6Pv9DXrMVEv0h4whBl0DtQuFZAulUYcy3ANUKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=9c2HiNddAqetaqsZMJRKcL4AdMZQWVHy0VYU0n0S808=;
	b=4CNI5sFnv/k7ofuoFiJT2PrQ/eiL8kb5udLGLLuZMoSSfZuNPKg1aEqFY9rhn63xuFq5
	 SuOlfO9RuqsnnkvbQXOvVdJO1g/qCTbXlJqXX7Hpk/yJVotJy5h0UOy61/vYAYTxyK0OL
	 eXiwWlK1yLaNNiij85vR28AFH918JI+xKs9LOQihz46IB02O1bmKq0vdac6H9ahJayk+p
	 OuGiUHUhCtQZ5TxiPVAwkiADvppZUybThNq8xoutOpADJIPC/JIEQZ1EiR5078GCMpfce
	 PBZbR0U6owoU1XtKujwuoNjxTWjZwUSSaJ0T7aT9HC6iTaADgPID+gzJBz7dT1phZ7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UhlXG4ep;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CAFB606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CAFB606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UhlXG4ep
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eeeb4fbd5aso1193932f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:02:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797865340; x=1798470140; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9c2HiNddAqetaqsZMJRKcL4AdMZQWVHy0VYU0n0S808=;
        b=UhlXG4epN8L3w9rPMQzd60YUlzJvQhMKiav/LOAef3EjoArpkx/XwXVOj25jS/Pkgh
         OOeuK1rIektE/xeGFs77LaxUmHLIngUOy2FhtYkdQFSvv17g2pMZGQZKk3Uiheo2A47L
         RMo6l9r5HBtWgtorh1l2X0567m71evXjXX3jg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797865340; x=1798470140;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9c2HiNddAqetaqsZMJRKcL4AdMZQWVHy0VYU0n0S808=;
        b=JEJifG//P49Xh/pIRmjydEpifsemPd++/zJSiMVFMywrhZVRD8XzZGaTYQZDFVsKE2
         rRqm+mCzSvkmu3Wd5gPQ0temBsYeuYRfFcSBnk6WlowLxhPXuXDtdV2/O9K9d6PVCsIL
         Iu4moek8FK5cLmBJeT4T0hV1omZ01Su1B/AlEZ5n7OfajOXNeEOD1bXM5FTlY0p3HNj8
         lCMWdp9e/zsmEZus9vfhLyzGRrFNXrBQKfqJ+OfyGosagHpiyEN17cFc9nYsefugpqec
         ePsN4ypchi1A9aW1aL3kNCapIUdi8NoyxO1meBnfixycqzHTyw46em7Iqpu0Q8WwSyCV
         HdVw==
X-Forwarded-Encrypted: i=1; AL+hErGzYXiwL29tnp4mbM4MvwrM//FNFsNDAljA4NW01FGQ6yNtWB5DJUWwAUnzLfQUroAPylxs9byvVxj5alo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGT5CGfY3FBMjA6PLdBZ2W5UPYkScwzv6g6HAHdz8Mum9AVvw2p
	E2F7vITdNE0cDSApEj7aD81j97Fm2cTX79LFhGFAQN8kS10PFfEynitAlczv3AjLVUw=
X-Gm-Gg: AZFdTZfo7gVB0/sls5cCd7XxGaH6pOWxNPE2SOCGkMqX2/BlWvO0KXp/NtC4O38fTWV
	ivn59gsSr5PWfY2RvDUBAU/q1yKUHnuViDpHqL+opONknaH+rXZlYb9cpY3y5TihNYdM5TUkUjc
	GVSVkDU0muiad5/z6aPxE4z0AklhT8RJCODeJAEr5FhGCefEqWrEkR78pmraFhZ92d8qvwZ/vqR
	JjxOHuyxWmDEwZ5jXMPX0y1pHxXmH0HJVypaCN9H9A/67aAWT8PqSw27PYplNXZ9kTSCBrI3lzQ
	7/A2ORxWaIMfPXSKYiGLugD45QGsIPS2eQzXFruJ0yi2t5urEgXWE8FfitTnaCB7JZijgNXJWob
	DruMhZGnZz4pELaoWq6kdvRJ3Ijc1ExRchliiVg7atz9q8gtOgMyXTDtJ2Dv2De3Wzk1o5mIWu2
	37DEActicTgYhcO8k21AH+T9QSMzTEqE60fAC/R0li87biH/nDpJjYinupdKljkM8cAlC0FyIz5
	1tt3ZnmCIdqIH/pKqqL2ElsoziX9l+dY1eozJ2El862M6VWR7WWT4Os1gjFGWRNobtVvWhzc+h7
	aYYjJX3w0srcVhmkRBthXx3BRnqP3hVjy9zfS/o8VyRGJwuEaMpVVd8yhNCqzye9AczUdK88W5r
	hvA5sc0Fqxg7Wn11bWAaa7QHtE3pp/b2/iLjp8GELlLYoFdIuFE1OGOj1jjPQZDJtIRqvI6bPM9
	B62TF+Bvdcf28GVjZoZ+vFgzFgpVx2ZzfqUWYRBygtUi1izj0bNoj7GONA/zy3Ru4JQR+ucmPea
	F6OS2Lmvg==
X-Received: by 2002:a05:6000:184b:b0:4ef:da14:d2a4 with SMTP id ffacd0b85a97d-4efda14d551mr5609080f8f.11.1797865339869;
        Mon, 21 Dec 2026 07:02:19 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f46147sm17848209f8f.11.2026.12.21.07.02.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:02:18 -0800 (PST)
Date: Mon, 21 Dec 2026 15:02:15 +0000
From: Chris Down <chris@chrisdown.name>
To: kernel test robot <lkp@intel.com>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>, oe-kbuild-all@lists.linux.dev,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/8] liveupdate: expose incoming session state in sysfs
Message-ID: <ayk_dwokAfDX6Mvf@chrisdown.name>
References: <5f91ff4300bb8c7edacabcd5e19ae727aef5896f.1797802756.git.chris@chrisdown.name>
 <20261221121842.6RpCe6Ib-lkp@intel.com>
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
In-Reply-To: <20261221121842.6RpCe6Ib-lkp@intel.com>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

kernel test robot writes:
>   Documentation/ABI/testing/sysfs-kernel-liveupdate:10: ERROR: Unexpected indentation. [docutils]
>>> Documentation/ABI/testing/sysfs-kernel-liveupdate:10: WARNING: Block quote ends without a blank line; unexpected unindent. [docutils]

Whoops, the list in sysfs-kernel-kho from patch 5 also has the same
problem, so I'll fix both in v4.
