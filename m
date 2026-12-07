Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612963;
	b=UgQGardlJcz6uYzRiU7JRo2Zt8NQcIZW2Y+Tkqa/kgHhBRBMke+68MRjaSK3DCO0kTjU
	 q/VWohJ2lPiuo03M6ffhshoUFXD2Bsm8zQCEqvPmGXoKGJz6SrU3YpRHWbqQQLcCFG1e4
	 DNHKJCk6P477sBFWJllr59K7AJzIkvc0s4TyoiMIJ5aSqcPmOLEj8JSNtgjG1UMQIyVZY
	 lGir5mz9iS7CPw8zF2oCPOYXL4t/BebLIscA259PUGmaSnyV/wAJ6RI7bRmRli+bXq0Fg
	 pRX+m28hbwK1evFOE1XiBuxQwckoOaF5sPHy9dlruQazBilU8JpSJGKlrUrTp663X8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Ap+MvXGaejsMffsYh8q6dTEpjHnoiRmM6A/4VSxux7w=;
	b=Uvhqc/VBq7Cnuz2uSA+ocREhp4Nq/OoYI0sUTHFRDP4urDGKvPY0xi+LdwJVIT+OLtJd
	 oHlPrgSLlWgQpAVOZx0Sd915W3nH6xfcr3S49cQem0Cd93iUitSEDtbyHxSBK9fpAADYQ
	 k/GWcT/zCeiOzMZMu4KJ/psVpjpT5Tv/j38N2q5GXha9HJ/EM78xSbWYZDNXrkBeG7PVx
	 wLZcJ9KIPRglIw/OX/N4j3v4vnFZmpIG9yCwI0C4PlH06GUsS3ALR//RrOLFpWN4rd8bc
	 /87X3ws6uzaEmfWbbW6EyBEcOJcAg9jhF31u9fe4rhcuO2b1iODqAnq8Xnq0+sir+Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TbvxA2r7;
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C88A606A339
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C88A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=TbvxA2r7
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67990a45e02so2644328d50.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796612962; x=1797217762; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ap+MvXGaejsMffsYh8q6dTEpjHnoiRmM6A/4VSxux7w=;
        b=TbvxA2r7JQNV5HrwZeR8/Wh+1bG9WwKkYKdvDkHcKSlGg2JrLJJv6Xn+5ECde8ifzG
         burOWxN8viB014A1Slk2C1VAupOJr1wprVxvyddsg6Sp3VNUAVlYqKQUZTEmWQLaU4QC
         Fnos5y674Gl1gXNK/ZfHlToGBQZhcvudRf2uY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612962; x=1797217762;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ap+MvXGaejsMffsYh8q6dTEpjHnoiRmM6A/4VSxux7w=;
        b=tNsV1ozN8jRj/hc66OFeV5nC9CGfv4HaXEaDG7rj5SBcH58cZgd+xaXXrQ8P5SyEOU
         e0jAiwJ7qf8LflqJfto3W4PJnDKiGA0Jsuvx/UdCxNAOoMN55RczYIW6BpsPEXQcudwH
         Pm12UJYawbo3hrZO7EFwHjdc1Gp4kMAAipeKnlqXAsMtZBY/hFNei599ghe7PIRNQfKl
         y7jbbVja3Gpd9KrvuMu5u+lSB1/P96tvHQtF8tw/pvGNfVd/u1M04IGh8BzMO30mU6Ov
         tJCHk9mRlyIfWpvtJN2i6Dy1fAGqrQxI+0HxzTM+kLRggDrWh2zEC7FmhOvbqZNyXkVP
         DKew==
X-Forwarded-Encrypted: i=1; AL+hErGxII3hI70jhUs43ZVEhRmw2IyQu6FWKtgBq2e9C10gJmHixGlfoUI51yZSA3C5DOfyVJHX3VpVz9uK63E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQ7v3r4hShTkSZz/Okz1S0WEa2w08jtb8djCuUtQqHWtoXZRBt
	KIEZtCUqAK3C/PBlT9a8KD7j1IpwgjoZE3TNY6nmHo70toBNGbqnBFxTboxRluV0DAc=
X-Gm-Gg: AZFdTZdOMbv0FrGc/EYFcN+T/l7ZfKAsXfN85M/mnRhR7R2TezugQNfD1vT1PAky/eW
	ww1dew9yLk6rBfPgTZQiHeYd/adHc63aZdBK/QdAFsDoLoO9YQYh3smcKvooitJQRr3G8Nfh3ii
	aW+Yng/+NdOcRR4EZ7fAPD8rhIz/pLrCYFYadLiadAuX3TKnXYiZh7YsSt7/6ROyFnkRvoTbvaT
	BBp373xgzcUX4uvbkuHI1XC/WDHA5M0nUNOCBwfHKNPvhQAdO6qVr9Iv0OJLDG3oE3CUIKwpxqd
	4a0F7f3KkVJv+WJRAik4VE5JoDkCOjArw0kJt++UYq5qTK//QfCP+K3h52O/+AEQe1feSEJRbtI
	oQZ/IXyvIoIMMMN7aH+95LPeHgfYROAFwoUnEDqk5kOrPku9pajzYlLrVPS0WY2p3KamqbqZ6R/
	uf6xPMPRBqqkgp5iuT/hNuJw9URmtzo3KZ9gYaIO9Uhyy4eiIKayMafOq0CeKeSWY8OFhgWv+m4
	dWT/usGJLo+cYKXe26kJe6T+JPcGWE9aFOUfHaAmtJ5+C+oWqEbjIDjS60qP2+LQ+f2qIod8C9w
	xbR5BBTbtomeT74a9XdHw/NXoRxy97qiAJBXdcPw89iCcv+pVLAy29Wiy4ZfQpCQxNgf+RZS2AL
	IKJYflUqx0zwdcHVGDaos4eab7ZaVw6qce+BtX0hVOTPJYKJuVhZrGZ/h88KKR6EoZo0rL3wRmj
	wxVdcbQzaVj5kbjzlUkQ4jBOQGLFVkcDxxf3XYjH7elAx5X3iwGD9/ENjPQEpxyNTtVrbr9K11B
	uAD2MAyyzA9eO4EBaKsmpY=
X-Received: by 2002:a05:690e:1181:b0:679:9e0b:dc48 with SMTP id 956f58d0204a3-67f72486d6cmr4965256d50.102.1796612962231;
        Sun, 06 Dec 2026 19:09:22 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c08875bsm3973072d50.5.2026.12.06.19.09.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:09:21 -0800 (PST)
Date: Sun, 06 Dec 2026 19:09:19 -0800
Message-ID: <093ab99af0cd962d11d55a003de935ebfefccc36.1796415960.git.chris@chrisdown.name>
In-Reply-To: <cover.1796415960.git.chris@chrisdown.name>
References: <cover.1796415960.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v4 2/6] mm/slab: Enable SLAB_FREELIST_RANDOM by default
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

SLAB_FREELIST_RANDOM randomises the order in which the objects in a new
slab are handed out. Like SLAB_FREELIST_HARDENED, most distros already
enable it, and its cost is only paid when a new slab is set up.

With it on, the same system level benchmarks didn't change measurably.
Allocating from new slabs does get slower, by up to about 30% per object
in a microbenchmark which does little else.

So let's enable it by default too. SHUFFLE_PAGE_ALLOCATOR defaults to
SLAB_FREELIST_RANDOM && ACPI_NUMA, so it's now built in by default on
those systems, but page shuffling itself stays off unless it's enabled
with page_alloc.shuffle.

As with SLAB_FREELIST_HARDENED, keep it off by default for configs which
set SLUB_TINY.

Suggested-by: Vlastimil Babka <vbabka@kernel.org>
Reviewed-by: Kees Cook <kees@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/Kconfig b/mm/Kconfig
index c4e62ed40b13..dee16cb0e238 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -201,6 +201,7 @@ config SLAB_MERGE_DEFAULT
 
 config SLAB_FREELIST_RANDOM
 	bool "Randomize slab freelist"
+	default y if !SLUB_TINY
 	help
 	  Randomizes the freelist order used on creating new pages. This
 	  security feature reduces the predictability of the kernel slab
-- 
2.56.1

