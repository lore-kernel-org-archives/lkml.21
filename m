Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797016311;
	b=m24jFUeQvBvy5mllVpcP7Y7Dcfx2sMUsHSgK0S8mvH2RtrIST9by+nj7muAwDtm52MgJ
	 K5mQ/c27NG8NQiKejCEbF25OGatzMZT1Eeh32SIEoJhkbUAgglB8hadMOoq/rMc4ZcI4s
	 BYyECpiiKH/H5Fn5gmQdADUeKUFPIuWnG83g0/Ag8P0TWtVUlSKIJJEed089ah/BDhPr4
	 6FLoWxn+0OjPbLFwjmGKpsHnN09SRWTJco3eLIJHJmm+rYAt+rgz9Q2Bcri1tw7//x7xQ
	 8dq6bZ2fSYPrLRzgUNYVgQzAklOz/hWGtas7unAnxJ4ADdoeph3K9rfp+UAcfTS7sYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797016311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=qyXd25waYfWM8h8HmQ2nkpJAbpNVP39Po2BU2eYrT0c=;
	b=yIg9/9nRxzK4fIwz1u1eYYrhwgKxuhAfjtwtS74ulq3j+gbW4UkYrGdhxOSdhPrbXYaU
	 uLAMWLLepcuCpLEaEWA50RqzS7TKOpmjYrrLSjg2JdJygJY+RMPOoAI5Z+/trrEWikmLq
	 Xi1KNEK+zRcoUGHs6dJDhZEMm3cIo22CtzArM49ZufRp6QHs4pImVd2FhPmUj3a42k9S+
	 cqwQsUb3w+L7XXvPuTVNllD2l/ynPiylecFp0babgdWN0wklfuK33xlF1tkraAd8CB4n6
	 b9FLWx1EguUEyvadrgEUiNPfnO+OYSVDNf1k3ko4uwYSxveo5yJb8maOZP3bxhEAGlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=k9cRQFIp;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFA3606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 19:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAFA3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=k9cRQFIp
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b335eeb340so12963787b3.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797016310; x=1797621110; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qyXd25waYfWM8h8HmQ2nkpJAbpNVP39Po2BU2eYrT0c=;
        b=k9cRQFIpL/GhHawEO7GQh76ZGcappUBBo3Xf4LCS4DB5vSDX3UnIOEj6RnJOczEHNC
         Kf4zqOyvkdbx1Zv01EgtH7ZG0hAaPDQAfCPZ03yGduvIk32NNAwiCDIRWDdgIAu0hx0O
         NZgOd5o6lPEbw8qF3E3bAShxxXKZPJiSF8o/A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016310; x=1797621110;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qyXd25waYfWM8h8HmQ2nkpJAbpNVP39Po2BU2eYrT0c=;
        b=LFucoGaH9ze02Ltykg/Gta7fDPLs9YTLvnsZntjWrcyRWcYZNQJmVPSyMb1KxgX2UA
         YayvJwzSNbZeT7kgKcKdoAMtWm2srKpYga36RF1yXreLtQpLLNcmazCvu/X4C5zzrGlm
         DJOdBO000vEQY7z+wqIuLxWXEgdk36TaXga9J0cQoHZ+x278l/ELMY8Ul1Rq/Nrxm2a6
         /53RN8X55jvRT+h2pJT6HPjK+xVxN4Gi+zJH0mnGSCxauEpW88WeNgOijcmzr9tIAtsq
         cvGl8LfO/CWSn5SPCa738fR4fwcDuHOf7x0FrO0Gkbl5HxQYcojyI/nPk6ZxDCbJSQjb
         Lm/w==
X-Forwarded-Encrypted: i=1; AL+hErE9MSaWXAuAIIMkbJVTosJZ/SwO0+7eInqM7+314+PXRdcEin81ypAsp1zYBwTYRevWa/0mvE8c8ToIhlM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUWUKBf0C9Orl19+BKo8hYx1hQuLTbPg223FxKgwSNLSQAdRN/
	yuQZA2jm7mLzzQ9dla+iGMHVUijUYySTGGfsbGfvL39WxnBWuZLcKsqZUakSCraebhM=
X-Gm-Gg: AZFdTZdH2ULIGRczvp+GJo1rBIQ5x37sFBtYD/Nv8e1Ww2wUKhPZIBht1Xj6cVgE+Ah
	4CGBXxEtr6HBvaeOGfyrLZdj3x5xWl0PoE66MDipGkkTHfmX8I7KuUaof9PzI3PPeHOQoGcuzNA
	lo9uPaL4wp0Sjtf48RzlWUE/cKdUpfupJq0Q7sCVtSSMJfk+1aWvEujGbSwAe9Zi/QasGGYuE8c
	VFRRen0653N9ecGRYJ0xnZA9wvtHDSJwLXUDZCyLAzx1v+EimynRsl7cq4FTEggr2LNcd90ijnm
	PnqA/FQt2TRNOl8BFna5yAphE/pTumZMpLtdOOLd4RdvGwq6gGQE7lbmZYvkS2APs71436DlfOY
	sAWGBw6hXp/Xzx0W9i6o7NyEsx7HRCAR2MfOtHhMngEiMw88BaYb87R9iWe7fcoXWDH5g7bjQ/O
	JeJF4RtI+3YnHyvHHirekb+gzSRPI1Qjk5MJnQXmZO/nXQeOiOKQVOb3TOUGyD4wdGXWpWVWTjm
	MYTOK8FytACBPARjtRKqU9mcxYpZSPikcSAnIz2XjjLqldlUbc2/VZgyeZjmFFONJw4CDYyZzFW
	R/P3oDO4w/VQQBLnBSD18RDtFkws6BrOJ7Mx23+UT2AsIqcKXzIngP6mAlj30z5mLYbNj+/kql8
	5Fhv5vZT6srPITG1g632B6v++Pj4XBWefPWsjplat2FRSLyVbJJIXJ14BY4xLkQNVIJWqPtr1xL
	5n80oK3Iu+u1mkv4nbTaIVLEis9tTXvAuy8o+9IUSNlkGwqQUGELeUE9iHtWZaVRp0b447S4RO0
	w8/GQEUe86Hs6lEbFo=
X-Received: by 2002:a05:690c:a188:b0:8b5:a078:1ce8 with SMTP id 00721157ae682-8b75ead7826mr13433267b3.64.1797016309788;
        Fri, 11 Dec 2026 11:11:49 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec1ca10sm14185307b3.44.2026.12.11.11.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:11:49 -0800 (PST)
Date: Fri, 11 Dec 2026 14:11:47 -0500
From: Chris Down <chris@chrisdown.name>
To: Mukesh Pilaniya <mpilaniy@redhat.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 linux-doc@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, kexec@lists.infradead.org,
 kernel-team@meta.com
Subject: Re: [PATCH] mm/memtest: don't overwrite KHO preserved memory
In-Reply-To: <6ec93cc3-c6a0-42b1-9e01-23526ee7e13a@redhat.com>
References: <c703bd46244910a2af6dda58277c4bb101204103.1796785170.git.chris@chrisdown.name>
 <17071821-3202-4010-9e69-11786b35192e@redhat.com>
 <axmSHD658nhKrC8r@chrisdown.name>
 <6ec93cc3-c6a0-42b1-9e01-23526ee7e13a@redhat.com>
Message-ID: <axxK87BxpolmhEgv@chrisdown.name>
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

Hi Mukesh,

Mukesh Pilaniya writes:
>I hadn't checked your other patch at the time. Feel free to use
>Reviewed-by: Mukesh Pilaniya <mpilaniy@redhat.com>

Thanks for the review!

We may also want to hold to see what people think about my other patch [0].
It makes for_each_free_mem_range() only walk memory that memblock itself
can allocate, so it fixes this for everything that uses the walk rather
than only for memtest, and then memtest.c doesn't need to know about KHO at
all.

If we go that way then this patch isn't needed, so I think it should wait
until Mike has said which way to go.

The two do behave differently for users, but not in a way that matters too
much: with this patch memtest= is skipped on a KHO boot and with the other
it still runs, but it only tests the KHO bootmem.

Thanks!

Chris

[0]: https://lore.kernel.org/r/21a9ce57421b8b8ed1989300da1bfce6cdecd994.1796965745.git.chris@chrisdown.name
