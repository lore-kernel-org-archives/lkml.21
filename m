Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293052;
	b=qd7VTl0IQrUY+0DClHgkPOEVJkLIl8pydvjRaNcV2mmD1Hja015EiYdKouv4GTvMJujz
	 6BGzdxQX0oP9VeLwEKKyXsQPbSG53+dkYEivYqz6bU+uHES4Jq9t6HqGOP7hk7ir9jWPk
	 AuV3BCatRU6EWKRd8IaUey9fVRdOUIc0v9C+y0pKf9cdlM+o5nR+rF6t5Pw37HCnAJEQn
	 sa1rqMICueBtQgfsZ/jn2Nsqs12TJLyqV5URFqfGUp6FHggxCcDfyoiQCjNVjxXQ1sX6Y
	 a/xrAEwtC4VlX3VXViX28JCZcPm87mcnMzaXEE8Qkyh0j3WntzgXY7kS5PtFwyPpsHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=H0nSbS9clLuVbe3/geSfjabgQQm5kGNGXHpw9XyvZo8=;
	b=5niU5F6gko4VPe0nlRCwDy05zpFihUPGQz58oLa52O0+KorLWvRp8OqSaelqijZFiItd
	 x69vYM1lCn1TxESNaHeR7A0/bobbSwPajfOMJnsLxNX/HceN+cbCi9yWcqQuXK7WHDTu9
	 F5khuj8OgzWNGGClVsfrMwiz2Cw7neL+FM2InoIBWmAZxQB0cO1xhUAvfL3dT+ycjdXis
	 PLdL+rD/7hbchi7WprTLDziUthetM3GPR/031V7iJIUduOR1j3U+3AggBYKKeKTF+1UxJ
	 tPKOPD96ak+QLLWhLrsu8ybyzMPyha6ScmmoXAWln+Ovk/7N6K9z0RRMGgUpp07/IyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=HbajHw3J;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E867606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 10:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E867606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=HbajHw3J
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38747f42472so452245eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 02:17:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796293051; x=1796897851; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H0nSbS9clLuVbe3/geSfjabgQQm5kGNGXHpw9XyvZo8=;
        b=HbajHw3JBJ59BN1O0mSb/ZwtDEfPoojdlgb5e9ZZClP1sfIPuIr+2hqPkBXa7i8Awc
         /9WsnEw4+s+3mGUg3s5P+0fbkpqZrT7iglcCERHpTJigNqjxdFiBkEMKhwIxRZTpZVc3
         ksRFZuC/YXrjypeoLVLWVsFISYj/xe3VaOC0Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293051; x=1796897851;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H0nSbS9clLuVbe3/geSfjabgQQm5kGNGXHpw9XyvZo8=;
        b=rwUpvXMGD+6pFOer5acAjQKBsfJefrY/zaxhT7DAsXHSMF9WjKURwqBmmdhwrKlAwI
         VQMyhbRq4jtu6cTqko1zcD4tAoFmxtWE/JvCjEeLIug11F7rqS3s1JraeV7QevoKmlUv
         pM3MRTduccnRBO0ap1MAAnR5AC4fg1SiUXWd6/I10hs5K9mqDW4XPMJnGUQ+IID9OpAe
         bEULmudV4zR2SfRYAdnbvZX4LgsmpC4acY3JpMyYAbKgyKn2ZavthRy0MA16iFunsbf9
         USeDNnTdV9w2y0oJA58dy9nBJ1dD9MkHCpmdCKW1OERqFN3howam2CkJAT7oQkEhwtP7
         8xHQ==
X-Forwarded-Encrypted: i=1; AL+hErG6NMIfkcqBBEZgvAP5o9+wZA3EOlWzl6X1edJlTxVhs2/37pgzIiPMPktGg6fMZPfFZQt1Aq4WzTlMR/M=@vger.kernel.org
X-Gm-Message-State: APuU4Z86xxM/t7Zz199LdCCAL3YgYzhl+O53qaOY8IhIJuyJBHOCfTRr
	ChmZPzbhIhQ7AjsPN9NdtpUkhyhU2wcAlzr3i4NiPxhKTtrGFUEqx88yIzFPKVSGZg==
X-Gm-Gg: AZFdTZdZXcJe3TdAap9JjHbp9aWNsjkk0Dnif8dBPbKcp+y7g2AR3m+C8Bucjem2t6q
	QtDms9J5Ax9u8HU998oDt0v4CpZ6CRgYkjV74wFaqslPEZD/iJw4XI5Nd5Zel5SnBC8xobRg9ul
	0HTU5YmfxWZJ1jEfIt1lahB8gHHxlz03rBE3Ss/FL21p2c99sF/SD70ychkG1U3fr6d+vAbe7Mp
	P1Uzf9Oxc3nFpiYakrVATkc3CIgR86NfWj25lrE5aqItp+fJ/efo6adnRoqMHUc8JQG046GcqxA
	DJKcbvEp/M3AGBUz0aDZq9QUv6/oIoLPbKOmeqff421W16Yb5cOuGThi4jkI1/snG/OEVHhijoJ
	cpKYB0ztE3gF0XPY4Qi7mNTMPmIx4JuewmG1tLC7p/pesmZJcVX4/RsuwMuI30iTjalm1ykuK3P
	1B916WSx3HqaO6J54VVBvpETzlWHbdukbqj8fC4IutADQZmIpTaCZwsW587lywzBF+eF036UEMc
	YP8XWpX+LHNPE2VAiBRtlLOFK8hdsaVH49c7T8KiovJL9FQfg72AYSLlCocDAdOSZaDGse7LqC7
	bYoeM7aMcdppVfnsj8R+pvhd5Mo27KP/CtcmqrmtDr3zOS3JnuWNzDoz4hqSQTKfswZ9Zg==
X-Received: by 2002:a05:7300:3a94:b0:387:44af:35ba with SMTP id 5a478bee46e88-38744af3881mr1275566eec.42.1796293050573;
        Thu, 03 Dec 2026 02:17:30 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386b9bdafb5sm94366079eec.9.2026.12.03.02.17.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:17:30 -0800 (PST)
Date: Thu, 3 Dec 2026 19:17:23 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Chris Wiseman <chriswiseman@google.com>, 
	Barry Song <baohua@kernel.org>
Cc: Nanzhe Zhao <nzzhao@126.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
Message-ID: <axFBO2PYHbKo83Vq@google.com>
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
 <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com>
 <aw_SotsMY3wHiNcQ@google.com>
 <CAGsJ_4yuP2KhSnPzn00h9qDSjqTcs=QXmQvCbNWUPvSF9ezaVw@mail.gmail.com>
 <axDcRh5HUDWJQXfe@google.com>
 <CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com>
 <axDhwDyXvP7jRmoP@google.com>
 <axDknU_Jp0asc1nS@google.com>
 <18eda4bfd6c242a5.3137322e32332e3235332e313736.202733.0000sendgmr@google.com>
 <axD1mD2liCtT5rfN@google.com>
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
In-Reply-To: <axD1mD2liCtT5rfN@google.com>

On (26/12/03 13:58), Sergey Senozhatsky wrote:
[..]
> I think your patch will go in as is, no need to rebase, the remaining
> work will stack on top of it.  I guess we want shrinker replacement,
> just need to figure out what do we replace it with.

An updated RFC series is at https://lore.kernel.org/linux-kernel/20261203101411.3609533-1-senozhatsky@chromium.org

Not to fork a parallel discussion, just posted it early so that folks
can start testing it.
