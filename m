Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386222;
	b=IQlbcWRuQ3f5xBI9YW78Dq+FAH3iNPLUhNvxLbUXZOk8+OEFxq5IisU3RLLUKIyryIXm
	 MO7KmGYckWdCwH2XQKSFxQtxLSM8SbfFgE9ulcs8kIQg9bIw7uzDBc3NIARWDkIq0gV23
	 oYG0nxkKTqEC0o1WbK6BWIoVmU+Dt91nfq2mqmRgNGIE6gc0oi2hQwNkG74xiQM19xVLE
	 MBBONH4UUN/z8MtwL5pD0hHliAcFzMTjDBUpx5UlsxdgZKWV5IitRyRF79ZXtagY7xjRH
	 JmcbAqwvy+9l/ZMR0kgDThOsBxnSPwfOiTEJtEvClnfwAGzUbU6wKanSdq/ERXfeg5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=POk7ZdFDakXgLN46oEzyW7a945Dd4vzqSlHkKpLoP+0=;
	b=KqbWRgj5neHRHWmpBfTMMDMR9JDf//VD8ZsDbLfv37JGINipIQymMcZwxA8uYQ+FAcAx
	 2J6a7H9IlPDgMAN/Pbbh5jj7cUmFlG0g4v83vR1MKNGwxFmc7CKYnHgMBSB9Rtdz8SgOo
	 WWT59vHeUDWczVGGzKCJgI0uKjbI82bUv1gajt1UsoKUc6XLcu9QKYDG1iKm0fzK2xIwT
	 tvqaTtXcMaU/gGE+NFpw7n8w1Kg/uoyK282Sfq/b0+pwcF9XkYgqqXvAqZDNsr1SWVHl2
	 b9kN4NtYT2GdPgsc2PFPcDz1R0BwpBr1gNf0lN2N+Qu9SSa+XPR/YUEC0nZ8cCRvlYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GWt3+k5u;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4738D606A332
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 12:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4738D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GWt3+k5u
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-498f5fa5103so559992f8f.2
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 04:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796386221; x=1796991021; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=POk7ZdFDakXgLN46oEzyW7a945Dd4vzqSlHkKpLoP+0=;
        b=GWt3+k5uN9bws2amC3w+QsmE0ScCFqPN4V3NN2z6Ae7szeoEwxZ5C04GePgfN/NHZN
         SA2eWpy2YWYk5AewfD8cldUMdsXyijKYFUpP1mwGf6ID7IAUym1ZYoGkSuFOngzgcX4i
         jqjmsE2I6HSKVx2oWpUcCBctCvbWfLx1latJRiGTxi8TlcX2dCz5/n75uac/YoI3sORb
         Dkcq7gGGlxTL8+nHIkcFjeSOMd7ck1fVfM3be+rnDT0u/QQYmoQA2nEYNIIc+Vjp7wPt
         yL4dOp0qvWe0REE2eIL7ipT/8SvMLrNTUQTdBO46keWuBn4ppTuAd94tv4EImMJ2DJUI
         rR2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796386221; x=1796991021;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=POk7ZdFDakXgLN46oEzyW7a945Dd4vzqSlHkKpLoP+0=;
        b=RmUOwSz6mGTFKQUHWSbAooEEIGJjSN4jAlJDB4dyNDJSXeRxa+8HhG2UhShd6qlpEi
         v4OOpO5xrntGAh51tV/FN8Vwb4heM3BQKgd95tMRmybbOoV8Q1EtGEam3aEE43Ys8she
         g3olxeapIEVvgK7UqMe+Mvor1F3AWUvDasINd5YfUvlqdHZa1iEf6Q6g7VS0w6n4FI2P
         FUqtA6rCQR8+bEHXAeSXPZWiRx7eVRePDCJXsbxV0r+D5PFo0VzFygXCysnPqXG9Wt9I
         CAniraYylod/wMvpua3fvjAwq3v7Wrzgr1Uniydb9jHPuae/TBcO8+VWaYMzzcaRwThk
         L2Ug==
X-Forwarded-Encrypted: i=1; AL+hErEFZwbQ/Uhg+qe6ovS+mnQFyS/M8pMk+EKa33nS34NlZmL2P9LnSWtmP4umvX2gVvvVUUcKRov60SlA7fA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FfGRFyBAI4j6W+zN5OCWZg2CCeuLFYhNKpwrCdVJhQgN6mBWe
	okMuTmw4QpR4tkGzNHHm5pkdxdJA54G0w0lzxFBE2yXfs8S2hfSPHX3riNUV5nBsFzA=
X-Gm-Gg: AZFdTZeZXKmjIdKDj2M/Pvr3Mhff9OBBl6czshBnwiuytY8QSnlvfVdA2Xd84LhuIs6
	++9+iULwYU0SUvgCffduZLcy6I1fvsZyPxWtlEsliTG8hr/kO7Qh7P1uAj/3yAsMkeyEkijIUoE
	jyKo853o0rzKd68PbcPiH7xB56CaLWZ3lEqTRI8vINuYf35NP/RBVh3z/DxQM02rE3Vv1UUZptE
	p9p8mHjbK+Wbwq8b4viOQRYiiAc5IdTpODRO7W1GZNhJGquLRBwVZioD29fF/0/uD3BSThzAxi3
	/Q7xaNyQJ/WkOvqymJq9Av4aI6V5EAN7t6pZfPaAzQUb3LVkJr74AP9wDwl5C7JJYZm7TppnZI7
	L4j1k6XSHd18zc9hIzwp8OejvEtB6baynVvnNXXWqQc3lHX3/ByoAmrsnFKFTnYebnfJ7uBsW/N
	Q7azZ1SuZYxYiz5wByyHV6r7MTdRkw3YEalG/SXbm6QxGXxC/s/4Nl9PxH8gD6akjidjGsVKTLQ
	sk2jKwal/GGJivZYWCEFR31qgcXcIm3nENl0BcrFkES8Ts2aglAdrZvkoLFg36W3EJShD6F5U1X
	98uC626/AyO28FJKVk9dgON79D/tfVnIYXzMGAv1FA==
X-Received: by 2002:a05:600d:82e4:b0:4a7:76fa:87e9 with SMTP id 5b1f17b1804b1-4bbeb8eb938mr34305175e9.21.1796386220771;
        Fri, 04 Dec 2026 04:10:20 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm47208565e9.7.2026.12.04.04.10.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 04:10:20 -0800 (PST)
Date: Fri, 4 Dec 2026 13:10:19 +0100
From: Michal Hocko <mhocko@suse.com>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>, Muchun Song <muchun.song@linux.dev>,
	linux-mm@kvack.org, cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 2/2] MAINTAINERS: add myself as reviewer for memcg
Message-ID: <axKtq-b62IsP_pab@tiehlicka>
References: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-0-afaab853ab3a@kernel.org>
 <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-2-afaab853ab3a@kernel.org>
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
In-Reply-To: <20261201-add-myself-as-a-reviewer-for-the-page-allocator-and-memcg-v1-2-afaab853ab3a@kernel.org>

On Tue 01-12-26 16:04:19, Harry Yoo (Meta) wrote:
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>

Acked-by: Michal Hocko <mhocko@suse.com>
Thanks!

> ---
>  MAINTAINERS | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 4eb8aebad2ce..1607165b4c23 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -6866,6 +6866,7 @@ M:	Michal Hocko <mhocko@kernel.org>
>  M:	Roman Gushchin <roman.gushchin@linux.dev>
>  M:	Shakeel Butt <shakeel.butt@linux.dev>
>  R:	Muchun Song <muchun.song@linux.dev>
> +R:	Harry Yoo <harry@kernel.org>
>  L:	cgroups@vger.kernel.org
>  L:	linux-mm@kvack.org
>  S:	Maintained
> 
> -- 
> 2.54.0

-- 
Michal Hocko
SUSE Labs
