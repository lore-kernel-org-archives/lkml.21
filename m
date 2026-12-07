Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612962;
	b=O6sXJjZKedpr1H9l2swkA4Gw717SZJ8zh7ho/IFN7tmAkESg3f2NM0IC2xmug68xL5Q1
	 tk4lpuojN8rOenMXF1yJaqnHWem6jwqLcpAkfRChoNM63tT1SnUhDWcpY6EmA5ShYTxCr
	 P9O1MApTZIjfBIiRELFpnmvnT3VJneSwRovOH5ihxgHBiQJADv9/LDSeuV6jhTPNnB/KQ
	 YrSLURVi408qk6L7TVZj3YaAdHN1alKEReCuzItHCTd/fFLcnmO+/+ReJqmDKyrV/Yvxt
	 1dIOozTwxBN5M6SQrywIudGyf9r8vpVNUyrMhs1UKQw6CpaB6NHm904p90LjUHGiMeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=mPgbQP/aR6D/KfIYUhR3azbtIiGDUTgPtla5hWP1Gpo=;
	b=T2o57KJ2pkm48kn2izFh9kY+SK0ZGgynd2KAvG5IBmWY8fKZn1crFfZ4h91RqCKq9lHa
	 g1yDwPGI0sHF2MUlAcT3+BEEwWC1Vyg3uyBsZpQt+Yc0PmQxfSo0PhUsxRmtIhgmEXUg/
	 EbYVBqEmCDroi7zINGag2vKPyCSppPPPmM9n/FdwujnoImZoRjNFzNGaUJEQ82YlLOV1i
	 LCo9E+84Znz1mZlLXzD1hSxskIPzoWQzv/H7PyI9LeFx6l7/59moiSLyTLu9ycnzT7k5y
	 +T8ecTIUvEqpwXVfFfHLghy2AIlTIs1L6X6+rWDhxBFwQVTeS9syaPklbMtp2fjyCtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UBt3CW3N;
	arc=none smtp.remote-ip=74.125.224.129
Received: from mail-yx2-f1.google.com (mail-yx2-f1.google.com [74.125.224.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC2DB606A333
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC2DB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UBt3CW3N
Received: by mail-yx2-f1.google.com with SMTP id 00721157ae682-8b70fa0f163so1618367b3.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:09:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612961; x=1797217761; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mPgbQP/aR6D/KfIYUhR3azbtIiGDUTgPtla5hWP1Gpo=;
        b=UBt3CW3NYFiNDUPughBkeLiuphNKTlKSeYdVkQKmIGbL/V3eqyM+6F79feJ8BnKPJa
         QLgqzYXYOAdrUDJSUCef6XPswbQI05PwjwqbAuZkPCSwxG8/3Cpekj0j2alip8yApqWU
         f8fvS0wQ74RCHnD4EhEw0vHrwkT/d5vyRgegk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612961; x=1797217761;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mPgbQP/aR6D/KfIYUhR3azbtIiGDUTgPtla5hWP1Gpo=;
        b=fydaTXJIDyiuJCDQMhr/dmK7PTNeoOVBhgXaOGr9/RCKSKS6mRI4Q+0DYltsWLB8bt
         1uA4T9TD6+3XwzZ9TBKrJ6dKRwbOhgOPxBpiHLK98ZdOazPDqY+PRl7XUHHZY5Yorrg1
         Pz9GDV2tn4NolCO2AKRCH9bCWuHVWd1kUMCNsHshvIpNLJIhxBrNqjbN285DEmSGHhCU
         f/df+RHv1I8oQBV3isLd8MQ1Bs4EveAKm5cTtev+aRn9SKtNtwpM6sbc1Ty+dW96+1Ad
         wOyxQlaf5xjBtlqnN8QoSNc4VdkD9IH+K7gZAn35y840nRb5Bwb525GFsDoMd0YGaYeo
         ac3w==
X-Forwarded-Encrypted: i=1; AL+hErEGP9jGRO/bR1keCq1BW8+PGHZ/OrLoKIP2cn//OvdZE7+zzUqPtL+3ZAosoDgKuCqqxnF9diVbtubgoVU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfA9FbMf46v0sOscMmD2YNpTk1ZdOLMmf/+ENKqBlf6Ajgr99j
	Wo89KGvMfIqUXV5L+mQLeXwW0D2aY6nHri4GGc6A6e+XUWSjaxpZoIsY1M6EHZELOOE=
X-Gm-Gg: AZFdTZcvAk5Q/9rYUZXZq6mQUy+H4JR54nyuOhjXtguO36QcWLGdrYETcEX99b6Jr7O
	75HJbIIm3A7qa9puSa+GKnrSltlHe4wLhWSBoZM69RKELe4e77ve/oHO1NJ/zbJqYWzDqCeZt2e
	5gAkgOpan5OXaqimg35BgTv+xh1qdxHQIK+wud+pKtAditT1eAZIVp4VtWxn/0rtBPj+ZH3PuJm
	WWTKV0DqwhTvkGUZjArLyRgKQYDfd1ogWzBKL7IF+rD22m2QzXoGDMkUc492jCXZ26a8mRuc8HV
	nRTPyQmwf0zLWrkpy8X774ksZKq8z/0lQLo6ekEbtG/+fA764S19hLxlj/k97kTU3mtW6JiBenA
	CFa0dkryROMR/JBVZ+cCoF/yehVXy/iuwrpkiCLbuhNXb5/eyIi1w+6SU+cSfkQzpajOzbbeipe
	65THx2IQVfu78amDq0vAwBUCw8fe/oY1JM2eQ6O3o2n/xMy7MoQxWfbjbfYFpYNGvkZRHL7g1LD
	mezsTZmA9N0eHvh7ATxnNtJbUd5KKh1EdXLNoHdLLWc9VBxgxXknM25IJZH5xK0/i9DvvlJWeip
	487aFpkBkZwQZ19Eyv/ejpzD/WufdrcPg+Iv0pcm5hq//f46mQqJXulAvvJXzB3Z8hkuGR3c/ee
	CmZTjm2bOrtGv4hE77J2oOcOh7UbTAsWnRI40QM9C+ebDI+Hcar0U96jF0jPnLKht6fGjD4Gsib
	rJqhzkw9alaNp5AlY8YNepdz3PUAWXl6sYym1TW3lP6CFlEWUMhklWO/UaqrBFQv+jkK0s0CzUd
	ScrEQG3SQ4o7S4o9+5xbss=
X-Received: by 2002:a05:690c:442:b0:8b4:f1a7:4190 with SMTP id 00721157ae682-8b660dd2e3amr33272647b3.104.1796612960970;
        Sun, 06 Dec 2026 19:09:20 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660868dacsm40568167b3.8.2026.12.06.19.09.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:19 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:16 -0800
Message-ID: <c44f2a374ab682b8f4488b3c0a33c383f783f344.1796415960.git.chris@chrisdown.name>
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>
References: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 1/6] mm/slab: Enable SLAB_FREELIST_HARDENED by default
To: Vlastimil Babka <vbabka@kernel.org>,
    Harry Yoo <harry@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Hao Li <hao.li@linux.dev>,
    Christoph Lameter <cl@gentwo.org>,
    David Rientjes <rientjes@google.com>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Kees Cook <kees@kernel.org>,
    Marco Elver <elver@google.com>,
    GONG Ruiqi <gongruiqi@huaweicloud.com>,
    Jonathan Corbet <corbet@lwn.net>,
    linux-mm@kvack.org,
    linux-hardening@vger.kernel.org,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

SLAB_FREELIST_HARDENED obfuscates the free pointers stored in free
objects, and catches naive double frees and frees to the wrong cache.
Most distros already enable it, and with sheaves its cost is small,
since the per-cpu fast paths don't touch freelists. Measurements also
show this quite clearly [1][2].

So let's just enable it by default. SLAB_BUCKETS defaults to
SLAB_FREELIST_HARDENED, so it's now enabled by default too.

SLUB_TINY doesn't rule SLAB_FREELIST_HARDENED out any more, but configs
which set SLUB_TINY are still aimed at the smallest systems, so keep it
off by default for those.

Link: https://lore.kernel.org/all/auITixAJMfLtfa7i@chrisdown.name/ [1]
Link: https://lore.kernel.org/all/179312451613.474906.1475329637924619088@kernel.org/ [2]
Suggested-by: Vlastimil Babka <vbabka@kernel.org>
Reviewed-by: Kees Cook <kees@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/Kconfig b/mm/Kconfig
index ec91a4cc6c83..c4e62ed40b13 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -208,6 +208,7 @@ config SLAB_FREELIST_RANDOM
 
 config SLAB_FREELIST_HARDENED
 	bool "Harden slab freelist metadata"
+	default y if !SLUB_TINY
 	help
 	  Many kernel heap attacks try to target slab cache metadata and
 	  other infrastructure. This options makes minor performance
-- 
2.56.1

