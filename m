Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798673899;
	b=q5qspJl+WkdsWNF0Z2bXuq2WKWDy6bUoOiVLQyyFRdDJkpA86QLsHoNVJ4LPOlcbcTqt
	 /hUCphh7uv3RdzEgqCMTpBY7XgemZOtwi5PdQdwFGHsnKVhgfV1y4RXxerGoSkRQlN9HJ
	 gIyxsnroUqE4Nzy/uMi2Yqay9EdaLqo1igEYENiG4ZR6JVJS2ismLsh60BKKlnqd3S9R/
	 rmygp62jFOyqQehR9WEP9T5p4TxxJk4/dOIvoBTCKjAEsbri7yAth4U08JSxl6p2edxDT
	 NGomQUMahKXmWzRZwcdpjS/gdypYd8IYONMua+chq0ybrwhLpSQ5K8JRQ5uy3aRpBVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=OXruOe3rteXG7Jim29YEzl9es5R5/tdo4gxL5KqF2l8=;
	b=AIPq8Z6Fs2GIA5Io3ubiTQH9XVPuwvQhw8v2DIsHPCTobNlHOSLqCLQMRLz6yjei06Fg
	 DLv1dG3A/fupTWEPZkoJ34k15B/g9gUj3Hn69Ft2uJGMFRuimctBXwVooV9GwMu7njbhd
	 m7+bT36PhaQnyBIv5zVtQjLPMbDziFQROlJ0goLb9+UXx8FWfKOuKvrA/3BOk3JZiaj9c
	 Udb49y6Tx7VjuGOaNNi317Cc4ZNuIXzzElyR4IIsCvGYEFw4AeP1WNf1yMcyZkwSaGRWR
	 VlktnBwiYKWEUjFKZ3bl/u9GMdp9xvk/5GUi3tt+PHXvh8P98t87UirDflQTmy7KnLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eq/z50eH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C98A606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 23:38:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C98A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eq/z50eH
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f1cf7d8e5aso2255076e0c.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:38:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798673898; cv=none;
        d=google.com; s=arc-20260327;
        b=SI2pks4f7L1SfbVg4Of3Mn4FKIrhVYxEyQlA4AVRD0WUzYtw9uV4mwlgsmb2EiDpbe
         Ij2bE9kGNMMKZ/PIQW92hxfzMdKNYNAm1xcPn5RgYOZhcFR8BOYvozMtbxDeOcj4duRr
         2Chmd2vdbve6NwdiQpKv0xsVbP3lnn/oVCXK4ThxG5UBAHAWiqF4PTGLhDdVduk288hK
         C+5Notl1FrLwfa0DXr34vF9k7smoOnY8tRQoVquy2jPAsC4BblToIj4cY1bmxo5nK/7l
         Y7iYDAT/ubGMrsx0hqExlXysupLeNbaFEELW0rEVSjR099sA19fhuNHbneDWDuI60qB4
         pteQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OXruOe3rteXG7Jim29YEzl9es5R5/tdo4gxL5KqF2l8=;
        fh=Ng/Vc6YW31asiDRHX/Wgq8aMM6JiyEEcQlTM7VmHkr0=;
        b=WpndOaSFB7rMN2JxCF0RFNF7nSr1+oQmY8q8uS8ZgzGxJ+OTZigOMyanIkp7KHkNH6
         Mn4ZZqIYvQ9a3fwRqGwsOq135VnkXW0DunhoYuJCTUVFv8HtHqJ3JKYA9WuKxYrQLxaH
         +owQJc2J8deUfALJyW8DpqhX6DPNFQ2NQyo1AU0Pb5Tv0cDA5Kla/flp69GzKB+ODtEe
         Oq7aqxu6viFPif8F8/4Rd/vAOlJoOmpDKnCkWmRpwrttoH8RFTp+rLbdyykITYgt8g61
         37e/IqfoK46fTm9By3DmsHxtVmXFyZIV7H/Kg+viZuIDVfH6tXVWDIP2RqvJhzKguma0
         9eaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798673898; x=1799278698; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OXruOe3rteXG7Jim29YEzl9es5R5/tdo4gxL5KqF2l8=;
        b=eq/z50eHLZJk7Q2TN5nQSAW835DXatQ886MnhXHBedLDJDsE9TkmMJDeDL7vJDO1a3
         jLEs2gGsVri9VW+NyLvMzWOH3ovswAxVpZwDDyjpmSKvvkhl+P50ZhvZ7kuJLabpG5H4
         q7+DzWFstVqCM2ptwArNRzEFk7P6FTB99+nntVvSv4y9gDvikVcKu5ie0IbJJTDMou9z
         hZ0y9WgHqiLXRbW/3rlQK5YepjnsnMUfqhRMkNFj8y89ri1J73m527146boqFADsYXxS
         AxRnqG87gud/VTW1x+xxmRWAHmSf0HmUTdeDOLhUuD0Jkfm2nzWZIBrMN9XwZoN3/6NU
         dEXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798673898; x=1799278698;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OXruOe3rteXG7Jim29YEzl9es5R5/tdo4gxL5KqF2l8=;
        b=pWzcJyXsJiCVl1SrJ5CdbrwnyWQy8nolHcywEOGpBaxAA3bmqetQgJmeXhInzMLg3G
         3lM+nN80XHn8etK2VVDdU6Gnhickcbl9s/mB1e/2uVMarFgKLnxhXm9MgQJhFUxQThqV
         Eot5vyLqZ31uuivS05CeKEiVuzqJtyrZwbQ4afL20TWl7CdMp6Qin0Ga+/0PSc44IZXY
         1iv+DFh7CIheB6qmDvpxAWhdC5jPNRVuv+3HjEGLUeUHvEPlO1fFeQ0DSKHey222XByh
         Ygbe2JnvKX/8abmpTeExXFOWIi8Tbf/9X4vY5t75SzPpCyPEu1MdOO5tL0HeBojXatNl
         uGdg==
X-Forwarded-Encrypted: i=1; AL+hErH/s9OyLO0SkFYOAGfgFeSMqOk/fSexThXlI7DGF3zMqQ3ziDEI76FYmhqlAvNXKqm5hFYagi6+d83op+E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtcEN+8+0fXr034TqUPyYd2dpXaYBVaQ4/JkuHIw+VdLDtvgwR
	X/M0Nata7cvyBz563LuUCvZ5y8v9/QtDsuuxzf4KtdH3/El0kOl1B0uNmZhV9fZ7Smiykg5HIT7
	YbbgN2ZibdNANaTY0kI/WcHH6i8qtPa0=
X-Gm-Gg: AZFdTZcqbqb+8KxOP1xm0/iGx4FmexZLiZ4uEXARU9dfjQd6swoKA566SWUJj8f8hFj
	gCaw1W2Rq12032WiWYkrr9T6k7zKR8jB9rcR+Rw+BDNTy2mU5pOCHKMDe7CXdKvt2ZhXQ1OXqxj
	+VhUpxIv//QmZwWNhbDILcdeW1LglAd9Y+3C1gL5evoNnsGx8WOB5y52OAYKPlqSNTxOkWMi06Z
	uyNGAeU4EOhm94w2QEvTypkFxJ6XKn3pfVYaE2mfaEMf4HVzVTx9aPkADjVTUYCJIsJSKOaUZ4W
	+5YIHeYZ161udMZetQWIKa9FKnLyyBIINMUMDbOIEkPL5DhfkBWuJ7nD1v+cRuyaQDEyNyU1X2k
	t8P24i42khdd2b73vqtzo5bYiwPzCFM/fbjw0Cw1rNIPj0OsxXGfjMx2Nqd2hwB4OPH+djRd0up
	yD89h2obTNGj6+zeFx8IAO4S3qdS9levOqsaTu8mDuCwUerE+/2xwvMyj13SF5RrgtrX7j9O9ox
	dRzQxPnXKmjqJBYbkMX9Ff+MLkIg4wnwdvpssV3QqgRM6LT7VNFXNHIWx5qE8Xy0C38bEupnOAx
	bdc=
X-Received: by 2002:a05:6122:3d10:b0:5ea:c9ab:bd86 with SMTP id
 71dfb90a1353d-5f1f4bff594mr5866277e0c.21.1798673898370; Wed, 30 Dec 2026
 15:38:18 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229-tail-page-v1-1-bf2edd86f0dc@gmail.com> <azVAZIa8orCs-E-e@kernel.org>
In-Reply-To: <azVAZIa8orCs-E-e@kernel.org>
From: Ivan BUSH <zzallirog@gmail.com>
Date: Thu, 31 Dec 2026 01:38:07 +0200
X-Gm-Features: Aa3M54phS0LZe69rZSnidaIE88AAxfhDFjlaTy1hp5CHm1t4jRRf3y9YamzoGSw
Message-ID: <CAB03pJr63SFxbX=yg3ct_1cnPRPFOtyfS6tzTiASpFwB8HGbzQ@mail.gmail.com>
Subject: Re: [PATCH] mm/page_alloc: inline free_tail_page_prepare()
To: Harry Yoo <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 30, 2026 at 09:40:53AM -0800, Harry Yoo wrote:
> > a tail page with a corrupted ->mapping is still reported.
>
> This sounds bit scary.
> Could you please take a look at what went wrong here?

Nothing went wrong, I corrupted it on purpose: a test kernel cleared
->mapping in one tail page before freeing it, to check that the inlined
code still catches that. It does:

  page dumped because: corrupted mapping in tail page

No other BUG or WARNING in that boot, selftests included.

Thanks,
Ivan
