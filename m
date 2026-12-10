Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914163;
	b=rZBcz8ETv1bITSkrSXw7tvizu3+b55nht6aR95UOQ0z+Sj5ZsRYfv2Z4lAv7dwBCJe+3
	 e/xVovci8A7pLxc/tUJgiCwHB2gDdvkxm9TN9QOPEexKTTLgzzzuW0omIBCjmMc5TiGUA
	 0/EmMZpDq02HrFzxfdgoy+5KnT7XN97IH5Fstc8zDAlOig01an36ncoKNF6MkYGVQtlV2
	 CkzTM1JQl8AxzI17j1pq9ueCxq55NCRXKVqBPRh7VAgMfHY9mj6tZLongxg2brqSX+6pz
	 /BaX5v4You4a0zovOfWbyWLaHuDajlIJ2EuZYKuYcUZMtT/RJBEidfhBOLbBbrtBpGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=yT4puwbwtxcljbdb4gHo6PRZaA0hUsVQZTN1v2bGzt8=;
	b=TE2OSQhVFLaA39rXfjQzLqZyC+i71SVyslfV3QFwIhXOddH2hbiAodZjc5HgVgmBBe4W
	 7oI2MNLcisoM/7PRLCFp5psm8dZBv5gRCUgtzgZ6gCQKDwvZCRWYfbuLZm4AiFtPBcNgS
	 W8vC4zkeRfn514Tmhi2isZrCbi0IYbHkA/6JvdTZ7YY1BA060NQHFMivP86+YiclHOEQ9
	 ojRPTB32F1wTTJbNmC8Ia8OgvLmd5WQMe29zzvbq+0368zuu+eDH+Da4ZprRDNWEuV8p6
	 6djyM8vUgGbHcRmk7j2VeMWCUH3G7bamUvQfuB0sEBNXoJ8G4Qgzv6EW6CNUiX+Q4Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IISoumlg;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E229606A681
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E229606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IISoumlg
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso1098966a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914162; x=1797518962; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yT4puwbwtxcljbdb4gHo6PRZaA0hUsVQZTN1v2bGzt8=;
        b=IISoumlg5GsR5d19ehmERsi0+vvzyC4iWZXiWVB5PkcQJlkWtosn+CeqzOCAdqsKdE
         I4Syyd2mgZbxZZ9Gn8KBlTuGsjPHTyebqyvArMjyCyxmC6i78imb/V/GpVwEbITA/XoM
         GHsIM/2bFmjXP3zuSSKPytO0hmGfpVagDBjM9hwsXlprj3Fbtr5C06INGDdeBaK3hU0Y
         +AjQGwxX+em0IO9TlC9a/TE+Nolp4M4m2yxazkRRPcEB0gQotYbQuq+A7vLHW01SBmXN
         0SrEGvnPF9pA8O6qkzXf3QrTEggvfb418wbYqMP9YaBDZsmkbM13Ynk6xAYOMIe4kl0e
         6/Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914162; x=1797518962;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yT4puwbwtxcljbdb4gHo6PRZaA0hUsVQZTN1v2bGzt8=;
        b=zoDyN0K48yjHkH56USTLhyrswKgYrcIccUPUirp5NRWSpzU9xMIUYcHvAjybyK9wSB
         FcP9CtBrP3rjIrGExc3D4rdrqJD5QpimF0HnkoAk6KRTiOBHXk6ONSpZg9NJfnK35Eth
         /VXSniT82ek/S+mNIfXjU+2+qCZ1CU6Vg6UdQpRxFtyTSL1oSFqGEYqnHPJZlOyAcHWI
         /b5BVLlNabFcG5hk/uGrP3dwe1J8BncgKhNq6G1EPmLda+mCHRydH6PoOBgW4B3YJffg
         EowciYIwhvnbKO+1K3S0fVtR/VrS06kpsWR6wT5L5x8XpGlbL+cW6iEr0B444eTtU/nb
         sNxA==
X-Forwarded-Encrypted: i=1; AL+hErHjwGlKOePLB/UhQfoh32/BZ8vR0NAqh5CPfM2y51SAK9FEL4gg2nchnZJZwovyA1lZYNHBheYuqIWXC8Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEu7G6deJ4GfCEPFyryjRjDathw+aaNJgXmBUMDJWVv1QTEcpwj
	zi+HsxI07ScH86iuHQmGkDteXO2yb6EQidcHP2FSU1CLyl4Yn81RVA4d
X-Gm-Gg: AZFdTZdaxh/EaO6qz2KDgqCWpDfTpj/fTTdSny5xKMxmabBWugVlf6a43ndc3ikvFjo
	bj4L5D2pfMF/QjE4q1IxcvfXWaNm9VF+iHyqCBho+E87FSbrhjeg3qyixD3rS8qvsmJJL10rjrF
	QwUhYA3V+sezYFIImD6L7gT0BmU1erF/9RULtFTt876Ga81Zyf0KLZLAAJZciOM44AaL+BSWweQ
	HMh/HKyJVgkWLjdAfeKeXLycneoglSq5VcAMbcl0s/R2eONuCToT27aEKAFG03B10fLxs80l+BX
	u3nsYF9OGVCzHAiR1F3T88beRK+WAZ+rO9OjM4fJjHj3o3W7YX3nWijyJxUiW+YZbA50gy33OoL
	h0v5upEk48YFl1hLdlLZxOGLbWG1ugSRjnyPgJ/HAtEIgtmM4nBvNdtF4/+53N6lkM/2Jm+vJBL
	UOxaZzopu3LW5d38lirLxDpZNry2y49df6eRrTTP08BLqF8PSRDJJuSUTU19ebIAV0SReZTdz/F
	KXQlhef+dfRnoLNLKPSPkWEqWRAY9y8UUK9NJk5JnvVAMgxI3uagwyAX36pAuecLlhtxucp1kRe
	5m1sXE7UCQIwKi7g21rUjRzehy2/Jxr7K0AKt5m+W1Ev5XddZ1K6YdScFK7+hijA2BWlZGe47KL
	etqT02JTNQZa2jTD/0bIz8RYcNRW5NkF587XT0yubog==
X-Received: by 2002:a17:90b:270e:b0:3a4:945e:bc33 with SMTP id 98e67ed59e1d1-3b86f34ad0dmr6478989a91.47.1796914161836;
        Thu, 10 Dec 2026 06:49:21 -0800 (PST)
Received: from cchengyang.duckdns.org (36-226-209-114.dynamic-ip.hinet.net. [36.226.209.114])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a12fc514sm3653520a91.17.2026.12.10.06.49.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:49:21 -0800 (PST)
Date: Thu, 10 Dec 2026 22:49:13 +0800
From: Cheng-Yang Chou <yphbchou0911@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Mike Rapoport <rppt@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"H . Peter Anvin" <hpa@zytor.com>, x86@kernel.org, Arnd Bergmann <arnd@arndb.de>, 
	linux-arch@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, chengyang.chou@mediatek.com, 
	Tejun Heo <tj@kernel.org>
Subject: Re: [PATCH v3 mm] mm/fake-numa: map each CPU only to its own node
Message-ID: <20261210224349.G1402@cchengyang.duckdns.org>
References: <20261209153749.15475-1-yphbchou0911@gmail.com>
 <20261209154039.GV2883950@noisy.programming.kicks-ass.net>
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
In-Reply-To: <20261209154039.GV2883950@noisy.programming.kicks-ass.net>

Hi Peter,

On Wed, Dec 09, 2026 at 04:40:39PM +0100, Peter Zijlstra wrote:
[...]

> ISTR suggesting deprecating/removing fake numa support for x86 due to
> qemu and friends allowing spoofing all sorts of numa topologies in a
> more consistent manner.

As Mike suggested, I replied in the v2 thread [1] and asked about this
there. PTAL, thanks.

[1]: https://lore.kernel.org/all/20261210212707.G974e@cchengyang.duckdns.org/

-- 
Cheers,
Cheng-Yang
