Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237189;
	b=vxquKgK5wNlXiSCtx22a8mhNmdw9EdoRK+LJZtCGVeiG+Gc0f7m+KufX+47WdndC6PXO
	 T6rE2vXHz43mJU6CyMN75XE6Gmo4LEQOgUIckkMNaq0MlwO8QIVCTdyNhFVFopgRUeyTF
	 xoD42mCzTC4Q50iXtP3yB3qM2Adr4xlK6ymBwK4WEEIZZDh1BPplH5Z++dJEgCcZoIZmL
	 ProV7XVioUtTVdhtesMPyXZqJGyQAIU4+xffh5+MlcmBCuiapH33JjzBjiFMAemvPZpxB
	 hF1mJLNdw+VNda2LyLHmPS6NVb9FNDXdYlD7HnoYAHIsOjcCTbjjD3dA5nh3k0MgBqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=mFSQ6lCeuVULi4IZWO+4hvyqHx8X6xxlt8GXi1ShbqE=;
	b=VTdmdWCuKcbXN3scscLqh+Hy1c2BBUMLYRSuz16leYfIrfen4SKkcumx7zFP7BkE21aN
	 SsDs9sL7wEtdk7vUZxM4v44Ad1Gw+5J87K2G/ote2/jJXLhMSB+QKI+IzMH60RKY+eiNT
	 CwvZ9sQo5ALj9MCb0xpJJcMxTfsOwfANhba69d4MeeeyRPFannJwseZfBO9khEVujZTfr
	 gr9EYWXjDJB09vnDk5g09miHzI7Z8qgsSv3LqPHatU83IY5oCns6WIEGfVtSXmOKsZAov
	 0nagtPCbQ3ay9bOrIcgD6jD2fifQNJzqLYP30lPGslxnQUV6jcN6yM9GH3JoWVqQrrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qwrDcBe7;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99EBD606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99EBD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qwrDcBe7
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-498f5fa5103so1764975f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797237187; x=1797841987; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mFSQ6lCeuVULi4IZWO+4hvyqHx8X6xxlt8GXi1ShbqE=;
        b=qwrDcBe7eMyuXpMoGQxHFm1eRCCvuZ1S0hYXVdsNF47WS49dasbac52SAb1uC1H1pQ
         y3TiYvlNosW5M7VJNvLqwXOrcj3+Qati43Rk6YeJS9z0Kks0ApGg+ehkdjryEh9wMhFp
         mNsF8UF8QUPW812fLtogQsuTS7s4U61bdDO2M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237187; x=1797841987;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mFSQ6lCeuVULi4IZWO+4hvyqHx8X6xxlt8GXi1ShbqE=;
        b=TOEqX0/aECD8CP+ThDbdWTdjtilyfV5PBlJ8fDoQ/lQDZE5UYINWWUtJHtfs/IgnuT
         wkvIMyfPQ9tfw2t00ciY1C6bzzcrOFXsu9nPWfgWlK5PGoOUbfXMgcGNCJZoDv/GQ+Ng
         jWxNy51NE6eFNLBmfjjzbS51xaKyopjFFJGeKO8VCQpD9SjjGjEETvH/qgAV3Br2Nt3w
         7E+PYjHJGVTnRaFYYQjBEJjH9FlMzBZvoAmxo+o6jLXUYV2CIFFg19wiSH/VI2H6hVrB
         1FNQpq7ZOtHB/nVe8uRtNq38Nayrn6vBy9+T4DJLpxpqExdtIhakLMD7Vyl4Hk7jeETH
         3gng==
X-Forwarded-Encrypted: i=1; AL+hErFLiQBKZK8wH7eEV05JPfn/I4U+OPQHK7gXpXkpTgOm5XOnJpbd0NjdNLqt6mhjneMC+0fjKm/UrpjfUvY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7IivGjW35j0luQQ2n+hffNnjW4L0C0v16GzXusdS2gYIgO+Fg
	VGAJWE8L1rrHU3p1QEvcr5mczXptJkCzWFuN5rt7GgMj69z06EonP3kKyRh6qmR3mWk=
X-Gm-Gg: AZFdTZfRIgwz7dW+//NmFdouv8RzCtAh5raexjMryq2F1wRSHF5HvuGK37ld/N1F3mB
	zT2NN0yPAEXFZggnXKUk19MowGaaUzV/i+DrGwYaBcYxjyBBlybT9w7SlaSVFxd8c1tVsl7s4r6
	kbxif1JYF+jiXqg2SKzZkSa5920GZOXf2FjRgF0D7vYFh1uBd9tYZ8nmmS8XPqXh80heCO1cNQC
	NfnY87/4vPuUuANp3+p60vJvLa6NzJtuP80MSpA7P93mx2YXujCRKVBSXt8yxaB00Lp6cXGU8M4
	PQE06OA07ri6gFQvcBjagCnMjyxfklmtZJVsR9X7p5vHfxwvtx/cCcOdVmIA9JsJj8lVSVQDkA/
	Zr7Xsu0LrL3+pdo5hKEnhG0QKd4vw4br7g1ieyBzwdXraU0bhpTs8LEhMt0wxQZR442S1IiWuOz
	uMk0G0bmxcSz1Mjg1JZ78Y9sXJqFNtA8B5wG5osD2Ay4C64Vtka9S5i6en0MQZF0gcaA7O5GMw2
	uXeUb+qj84TYt1251afNxuEP/Tg3HDI6sY8Wh8cOoKY4bcg0f+pEVnWpWpAjNA+vbMENSlGn5Xg
	UcudIblPt7CI9yWd6XPH7uGM4GWlA8CPKpw6rPikfZjApDxCpbmV9u22YIx41XoP5TATmGAcFPT
	n6yf4fReZ89gMm35szXnDhSDl/2R6/GrCYz9+F59JVD0xG7f8dCcjyQFroqruDoa8LoOzNOAYGP
	8Nn9Pq5iUGCOYI4bNQ5TyPdWg/7Yu7KvimHX6dexwLzXna8hHIA8Jkc2kPzjcKenBOsaSkjnmdI
	j3h
X-Received: by 2002:a05:6000:2502:b0:4e7:3a6c:906a with SMTP id ffacd0b85a97d-4e73a6c90cbmr3595349f8f.28.1797237186936;
        Mon, 14 Dec 2026 00:33:06 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209425sm8546303f8f.10.2026.12.14.00.33.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:33:06 -0800 (PST)
Date: Mon, 14 Dec 2026 08:33:03 +0000
From: Chris Down <chris@chrisdown.name>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: kernel-team@meta.com, Sang-Heon Jeon <ekffu200098@gmail.com>,
 stable@vger.kernel.org, Vlastimil Babka <vbabka@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Michal Hocko <mhocko@suse.com>,
 Danilo Krummrich <dakr@kernel.org>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] mm/slub: copy only the requested size in kvrealloc()
In-Reply-To: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
References: <20261211-krealloc-fix-v2-1-5529228a262c@kernel.org>
Message-ID: <ax-pv95mSuQP7oBk@chrisdown.name>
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

Hi Harry, Sang-Heon,

Thanks, I've reproduced this and have verified that this patch fixes it. So
feel free to add:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Thanks!

Chris
