Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056267;
	b=HHbDxlN8Ep56PuS1TMOb/ZCSRMIbbp+VorBteVmwxjokmVSIbT7xfslGMF1eGnRozXNG
	 K6/JY9Fdpd99fFV191UUOiaKj7oqrHuZf55G4LkIwR5oUlME1JLo8tmQfPnv7zaGz6nyU
	 /lKzcTGcEobNpowuzjMrbOi9BQJzvhUfrOd9LDYrNGFYL5E04GqbtwvCuN41KExIzFVa2
	 kg4zTYC7aU4vtWs2o/0HkC5YJ1UBQNd6yxG9P9SNfa3IT+5C0snjTFV1N1no1cdnjZ8Su
	 +PaLr4JEmaqGT2T2T76Wcp+vC+kKDUdSyvMrD1lrWztkYnJhgRIhjYBUlI4Aa92Gpig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=FhSlRCOGus4Q21B0hzIsfpkO88jfrRqvD3RWW4TgwEI=;
	b=HSOfIq10iIDnGzZ90k7gJHZCq7YycwqMIfuTEwuHCjQ3X2NnhwCzdZ4xk9YotWKu5v95
	 BSAZvXsR7SVZx1ZQq6hf1XEwcyG+9UfS3HEeh36BrW8xVZweFuT4P5ZJ5Wf5ec3AFXLFY
	 IhznCEnbvpeCgmgOyTRHCh+UJFFoRt0Bpw3dBBw747F39IAGYidG7HIxh/I1FFk05c8OS
	 PKfRsC5DhiM5CZ1HuUz5a7vD58pnAMbA0tR8ZfX80H4jOG/LOKpSJ7xTrP7dW43jUn6UR
	 KQQZif2YnQu/yRSIfDxfQMKJ1IoOeHQYF0pacHmUDi/DiXg1yQ9U16UOhyK2es2T4vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V28UFObY;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D316606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D316606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V28UFObY
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb61185057so67953255e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:31:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796056265; x=1796661065; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FhSlRCOGus4Q21B0hzIsfpkO88jfrRqvD3RWW4TgwEI=;
        b=V28UFObYGTTzrDQhl8pUjgxJemIi09rEaBwFqtJqlbzbuJFcn9cAXFhEsqdzmwulA2
         lu1wmzUmjYstr68xUb3t3pqkWQQ1Fkrcs7OZFXVGysyp4rbFVWdp9fYRhGFHXrOnyew0
         1qMds71GpOLXP232MfUkP2Q1QafaQslVJRm0Wetgy2TiYLKcFLSCJy/oxYu6jI9ZAPfp
         RR/2+wsVh11hMFSub2GQfAsZ1mWPdHsdptd7zti6vB2NxX6rnNF02DIKzoxMQlMQAhAq
         sXBZvVkepVBjofboO5D5GLnkqU0TfNtFL6fhbkOwW3wu+U4ej2cLUXWS9iylprsqgYJx
         mGpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056265; x=1796661065;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FhSlRCOGus4Q21B0hzIsfpkO88jfrRqvD3RWW4TgwEI=;
        b=HoZL2EY8ClEg0ds0Pb/GGvBCtcbNpfjvxmwwLSfE+ZijALJGLlK26WnJ+imoVASHus
         11+0ZO4FBiFN/rSJzDAwqv0XAqcnrBLhWomUpogrBsTazfnGKJ7wHTFEMPfPfGxvBcf6
         Ov9j8O8aceb8UTQAxFwn7qxpWFOSoDHgHOSFkFrymImpE+Jue+zweEBDAIxGwR9bexSj
         9W1CBLt+vn55HaMjX5VNXVNYPGy3iDQXXMdvpIHREwziUmj49aVbdO8CFTx0OqD78SIn
         bQkgq3gg5UylXNZTvQRZO6E7d7xsRtSW6Wzm1lPcevhw9JENxbZUIdHDvW5yMWDu7I0d
         aQ9g==
X-Forwarded-Encrypted: i=1; AL+hErGmUs7XjnhztPJzCaMlWMd78vb92CQEIed8xQzyUhiiI5Dmke64GiLUzWMDLgzZN6ZFCZchrIV4yl8jyvw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oF/yUjktnJ/7y1n6+M/iYN7gfSN+0X9wto0XIinFWSC0H5k2u
	/n1NAP2iGisr74JhTbysipHlzQ6oDZ3HiEvP5a2g5UlwLr1l3hcudOLpcMNljJ/2OQ==
X-Gm-Gg: AZFdTZeQm9fHPQxOJsuLt5l6HA2XNsI0TmC32ezeH13T/BPn+vinlxDTHr1Q7OAdjg7
	prtD1ptAQyNEqLQRjIHm3/blSOp3hOGfjS1EeHcHExO55RiM3ifSLxW9TpeuEwfuszrCMkn4zVF
	M5GKOMQQLVozOq34LPngwgzAxrpfBaS1oMTQsMNoctQlWbNT6c1HIsEUoPfyhLsRfTeCmOB4Pbw
	siAG+lt0oTKg5RtcMiD4dF4ex/Ew0VxE+iPW657tPr2jI0U3lvZ9CcB28uLzRai8GEXfR0TBepB
	xeq0ASWrRfe2Ru77xExJT5A8Nm55jntTpIu+zBAkQ1L8DR7qw/mGNA5Mjm4XRA5UjdGC7TKCCsb
	KfWwNsERHjAvMDQj9RCyAXpepppjr0PPFEb4+hkvflFP0vIpFYwWmxXeIXQR3DWuaEq87RuUbur
	7F4tkn79GgtCHc0xOB312I3CeH7Nd2gIQNEFCW4EpfvSEH5yhIur1QzAXfunMHchRF1x0x00vJe
	C6ROgFXzm/2pQ+VMlrNK58zsyuq6p/JisxE+sO3DjQrtAhSSTpiGrwCoEjxUsmbBWEAE1Qq0oiV
	ffyQEqKZitHyBwSgnu2eaILEa2yTp9gHfchoHyB6aP26jKUV12BFcPZtQiCu+OM+QX2mhMt1xU/
	27x7keY1Rluy9yDV4BWaoKw==
X-Received: by 2002:a05:600c:8b5c:b0:4bb:741d:ea0 with SMTP id 5b1f17b1804b1-4bb8880f621mr747388925e9.17.1796056265113;
        Mon, 30 Nov 2026 08:31:05 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm631028485e9.2.2026.11.30.08.31.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:31:04 -0800 (PST)
Date: Mon, 30 Nov 2026 16:31:00 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: catalin.marinas@arm.com, will@kernel.org, rafael@kernel.org,
	mark.rutland@arm.com, lenb@kernel.org, pavel@kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, thierry.reding@kernel.org
Subject: Re: [PATCH v1 1/4] PM: hibernate: Add arch specific hooks for
 hibernate_map/unmap_page
Message-ID: <aw2kxK1sy1uoO2HS@google.com>
References: <20260918131656.3710047-1-vdonnefort@google.com>
 <20260918131656.3710047-2-vdonnefort@google.com>
 <arIYNzM7kiKlr21r@kernel.org>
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
In-Reply-To: <arIYNzM7kiKlr21r@kernel.org>

On Tue, Sep 22, 2026 at 08:55:03AM +0300, Mike Rapoport wrote:
> Hi Vincent,
> 
> On Fri, Sep 18, 2026 at 02:16:53PM +0100, Vincent Donnefort wrote:
> > hibernate_map_page() is called from an atomic context. This is
> > problematic for Arm BBML3 systems where the linear map may contain
> > blocks and is allowed to split as splitting is a sleepable operation.
> > 
> > Add arch hook so arm64 can define its own implementation without relying
> > on the direct map.
> 
> I posted patches that remove set_direct_map usage from hibernation:
> 
> https://lore.kernel.org/all/20260917-hibernation-v1-0-7f7dfae3dbe0@kernel.org
>  
> So I really hope this patch won't be needed :)

I see this was queued. So I will drop the first two commits of this series.

-- 
Vincent

[...]
