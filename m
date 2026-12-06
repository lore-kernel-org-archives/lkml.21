Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596551;
	b=Iuvj1eNF6GIo1JCfjjEAd6n9I6OaDhrfv83DporSd1hg/hE6ec7P6z4x8U4TBXy/Q6t7
	 BwW9uLJCC1S0UXOqNg+rX+gi3LxmwxlNOT8SExFjOXWVbrnYjI7g5rNdAFvH/anr1wMgX
	 Q4Q1U4XSZqxKQ9lJdkh1ViW7EcOXlMs+pXNZRW2tkXP8Z7+du2WSrJORhwDKZTSFTOY18
	 jQ2sQ8823+2YJR+w5wByehykiX5IGQKKh9F7nchlX9jOGx12zde17+BdKqiySak78uZq+
	 /5gHB8mUUwYb70wkFnKR+yYmlNdKoHtJnvF7k9z3OLT2+RzIjZQn2EVXzTnhqGXvszg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=GyfcbjGYW0rMYCexvAYAIQGIcd1e2FYXmo0g3MezSk4=;
	b=zeSY7w375VgSuK8EYPL2oEomaAiQdypmKH3R78YcsW68jPxeoVLRJEXZ8wmkTqUzaFYY
	 FTrEXCIn2D12SlQwAC5/8dl7QZcojoZYeWNOEYuZWdj4OK9o4yXydq79TPf7jxUiLAW1E
	 UGJt8HkeK9/p9f9G6SdZf4V632WSge6u8iWXOdcdctUzQqRsxJ5LUvGg3GSBQjuDyJOh2
	 NC94vA8XDyxET+40Ty0uf/2Zpw/71DaO+uYOE6WrpvlgW1oQDt89dBEl/yfEmeGBqf0qZ
	 2X+/nS3dCBc9Sys4CTRGc39pXCYE3cUXV8CFkqWIwblpq5H29Ji6HuoelzvTPnma1Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FBKHEIPG;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30C4606A332
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:35:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A30C4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=FBKHEIPG
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b5981c4834so23508917b3.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 14:35:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796596549; x=1797201349; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GyfcbjGYW0rMYCexvAYAIQGIcd1e2FYXmo0g3MezSk4=;
        b=FBKHEIPGl7dJbhpG5Q8VChwGn0HfEiOKkpZAKR8gkq3R9+mKHksNoGVmfFhhT53J7r
         roEiUuNlhtMZajO6e34oOPS211cwuJl3pMZ8bE6PYj4Sgmt2aQ5nS6bDfwMoJYUma8TL
         eN76mNMaULtPfS8RZPd/KMQsjcsb4BhvooVO4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596549; x=1797201349;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GyfcbjGYW0rMYCexvAYAIQGIcd1e2FYXmo0g3MezSk4=;
        b=xdRKiZkvwK4YmxJ8j9cvoCavlnqDp77CZl9pv6Rsk7tP4ho9C3e6OyylmNuxyjKvXE
         Mn8AKcJkEjrVmKqg+LqGFtpdbhBvJjpHCi2LNrSHSY4YOM7gCDnb3NFkSvv/U62bSCv0
         czQSvamfNtZv8Va7k0Ez+CNf5Aum5pzVYx0AcRDFFsIwqSRCJrKO/fU9GfCSGisv2azl
         isaFuuS0IhCYBa1mJakjsjmma4tJUCcbZEbrpzG+A3GHBRiQRZjtYwny8/vXELyxdQ1G
         +WfJdvumT17R25S2mCkGs9LYqkP+HAO1Vm8J/F0hLm3AE3XgBgPcKnIno+e20nJ/2eCi
         BHbQ==
X-Forwarded-Encrypted: i=1; AL+hErEwp4LDyAN2WDMKcfEIM+YK/+qw3/H2mH6+gs5CUTEbs7JS87W/vfcvZpidbpJ1rz7rNw2lMmvotelDLrg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3DiJ1fq21Io3lCRWiNJSm2eFwhN7m7Ujqri+hNmbzkcbZz3Bp
	xz4evQdzSBEpVZnGCJlqfeMQ2KEeb7oo+iI+D6xHSLgfBPcMFh8gbU1Mdu8z1OND9d0=
X-Gm-Gg: AZFdTZeTkjw2OhvT/8K+SSEhFUJtfkwrYflRP//KhSWvLaA0ufscn44lS5vFeT6bfn9
	jIkiz5eXNUjQdUv6uIzclGECBVqN7EqhbwONW0JiE2rZxtwwWHUigtWYY7XR1AgSLiVh/IuVj3R
	mnvZFy8Iw/UCe4ByMh3u6FakWn3MET4Ss4uJ5CuldlflY5u8nr3te5I9CiCOXHj70eMcv6X9rTR
	EmPJ7xIHTGFxjLezy8056WQf5TWtVHWwGyo139Y2Zay4k2AFiTu/OELJTvg15lgzRx5CiCNnRJ1
	Tqfjnng5bxCz7xf0SRErebxqdcMiJQZL6/4uf7ZYWmHNyPcjLsVKblPmdaC0EnV1Br3xWNKiYN+
	IGV6jlDAfDFHOmfWroA57xFeZ9PSggw6ACGnwZPxjaPXwLmlVGRHRvIuhAaEgtZp1kzvkfzSLpX
	SWYHlVcvgP7/Yui4vDsbsi3/jEj1NJ198w7TH6MTSPGTuKNXHN9Pl8oOWqNLAPTCVcGA7su3EvU
	ArQHIAy2GR7szP5lkSE6NN5pVNSlpdXMdyJubvBSSTdRa9/q+bNjAM3A4UCvt0RsxWvC7c+N6LZ
	8kERqQ/JzXhW5iNoHUdG9P0MIALZHcjt4iGToi2qlU7/SnXpMz6adEOAHQjXJBZrQuO6EWhVFPG
	F9uihOBozFmpN57Svver4KlEBrai/FB/9Wx9ebUdtsXFtoZ84me0mIBpbygljwFSkrqgeh7U/M8
	eHSIe3VTJhwPmSGUnVzQzZe1tdePiW20Y+IYrudVc4iv2lehnuBmvSEEp/1es3W+c8nqUGiRm6W
	uSrq5QC58kzjXeQc0WTfSg=
X-Received: by 2002:a05:690c:68d:b0:8b3:4deb:7ce1 with SMTP id 00721157ae682-8b660638d48mr39208757b3.14.1796596549593;
        Sun, 06 Dec 2026 14:35:49 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c087b48sm3756656d50.7.2026.12.06.14.35.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:35:48 -0800 (PST)
Date: Sun, 06 Dec 2026 14:35:46 -0800
From: Chris Down <chris@chrisdown.name>
To: Sasha Levin <sashal@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>, Shuah Khan <shuah@kernel.org>,
	kexec@lists.infradead.org, linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] selftests/liveupdate: include <termios.h> for TCGETS
In-Reply-To: <20261204123303.3067471-1-sashal@kernel.org>
References: <20261204123303.3067471-1-sashal@kernel.org>
Message-ID: <axXjQi2uEWQ_QHw_@chrisdown.name>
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

Thanks, this looks good.

Reviewed-by: Chris Down <chris@chrisdown.name>
