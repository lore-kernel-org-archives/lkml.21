Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360376;
	b=UktUdAMzkbORxWcj/+uT6uDQ4c1FXTEdah8RV4tFcgeatZzqVfU1rBx37ONB70UhuTP7
	 VqmB+QyP+PNzdlJCKGT5qlXBRpNcu8VOcaeHfrI/o9hUoEpACEEwvIPY9L7ATK+UEbFJV
	 lRTToO/R/gXEP19oJXzBnNqVfpRDrilQ873zNUKqRnKNoJcnua4GEWGGQp/GiHurjxCY/
	 M3MKq9IOd47cixSDoPbCMni24PohtLRZXOAc8m5qL+3e2oAnjoc3ef4h4bsXI4rcEKVc3
	 gnH/UUN/VXklHGahDoznJX7B7X0SabUlWVWNFOrmwm0kZg5uVD5W5IdHGeqyCuTVWQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
	b=XusydstpDdggKKxs9nlWsz4QswZouVykpyCgiXtB62A2PzZb4nvKVBY4gHHQavbyGYmX
	 2vkLNE6FTkr1X4mm+GlFQyKjU1kZOzp/2ka3m4xV1KgvmaytKO3qaNSpFrYuC6OSnrUYh
	 gl1GOdkcaoUxGQCGTKaVc6MSES7Mj+zb5rLrvwlef1BQBQ0PaPVYtYNL0O0MF674oR6iy
	 HytMgoutRCBhv8BzFjMdckbBOPGmpmwe9DS4dKi5ZjWQGBQrVe9wN2Ds3FpR2H2p91aTs
	 I06eOMoFIhQlwx7e+VRHsaGstQ2RKQjYZE+vFFPxKKT/nqF9gTGA9BiU5uK/V5YbZIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Ne4SzxIp;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5534A606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5534A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Ne4SzxIp
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1054967f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797360374; x=1797965174; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=Ne4SzxIp0W/xzrQaw0BS+dcML3JC6Ib144/6d+xP1S/goQhhCXeTYhxOpdqQUQvV/f
         K8xVu6vIbz/xZ4xR9cMuPDmgH0wo7R+2RXCqk1vA0NdZPo6DAE3R3gYtRN8DQEFBc97t
         HNlPeVTrNFJmZHLF+oGciXcBfKZMSVm4WdgSU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360374; x=1797965174;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=k7qYn5MeOTrNSkLKYZ13SzUOgkTIfwGP8Fqv2P7/sIxG2cc181D6g3FiK/jT+c/YPl
         DWIQGFLu0kghbNito/AFvKKfFs1MIGwyC/szZs7NZ9xS7c4vkaPviX370OL2O3s7ytop
         qCxjauqrv8Y06u+mi4yCOG5grBre6uY0ACH94izuv15EPet92ja/4FxSyOHlDDMdlS5O
         yK3lbuE3/qoGc0WNLZ02aAzONgNtX7nAKMHBHtxJeukg9ger9yj5cq6ufULyM0neagXt
         nziycnaBFhamBOEZiTRcqWYNZsAf+YA6Y8G+/cv6Rod2tk9F2nrgQctFc/hfqQQO/SgI
         Cacg==
X-Forwarded-Encrypted: i=1; AL+hErG44p1c6As4tstwbSn5ghJ/3uDq9KX5aQzsZL+LaBIAvOwhRnF9iHC0YhhR26Glef4P6qxqJcIzAAPweUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHILsTcwWy4LmVXI0tuD4pezTp6PmBPNXwNo3XfZ0s5OiwI9qYy
	xq2oUvNtPJhz0tptV4BH0WESBVzWCmVSX3gg9rJxbV4//Eq0j/NSJPys+2cgBEO/lMiBYIIbd6F
	bAKwg1d7JYtrY
X-Gm-Gg: AZFdTZe/mZSvep4m9A/lTvRRUaj3WhmCakxouFr5ECN/epkC3a2+Iz6EXysFuQtvahn
	VAW5q6ZZVAex2+N2Vmh6L2TYs0dys/gvMkAar0TmBnO5iuRk+OhJ8zdU/oLU7uqiS0PoTkquVjv
	lm9w0OEJK75s833ML68Xq08XcpekUKmE/nh16Ztc3QVyKidYjcFcJmpsTBYuA+3MWq2xfMon5JN
	Rgpx/OeZmL+3l83UuRmX39MrgYmrgomiTTvATf86SeSf4kWzSJsKXuXLqNUF09AQrYXGMRmAmUt
	kWNn6ZfMk109LINsBsVXnOEY6QarFJUy7RafrlwVScWOCZU0yv0KR1M2NBBjFc4T0I8NbKU5jy3
	DfmbtsAhIX38N+FF/eHgFmIRlYoILVJ/b8e4WFyqYIyrUh7V5ryMw8dSl7x7n/k8giZM+QtCao5
	0akkY0fICBoOngkpqp5gmtTQXSsFNa+QosdxpZ2AHswj/TEYJtJTpJexP6ylcEpl0WJdEIFKIUt
	EMh/8zeSoHGT6sxrvE65tYfW58ufPEftZ9k48LvGmChVbfLYcVX4a6xbBJg0KnQrZQy7pTvhmEY
	Vw3rsMpnruuoTvbR24P68NHfYaWWVgAdrdCt0RZjCc0y3DQcffi8YEacLQmztxmWvxpuTDlkuR9
	0wmkFnz1vGQNbLjaN/U1DTwr2ICX5XXXR/mCP6zYeiUJzQpd4WSAJGBph+fxATN+QuMeZxnUck7
	ParRq56BRpRLNugIZ2s7UwXWS7otv+9Wdeju9fj5omCXOoR1qi0IPIZdxbt4RNXTMSy+QZ+BK2j
	DQ=
X-Received: by 2002:adf:e00f:0:20b0:492:b1c5:6db6 with SMTP id ffacd0b85a97d-4ea5ba88f47mr211175f8f.6.1797360374308;
        Tue, 15 Dec 2026 10:46:14 -0800 (PST)
Received: from localhost ([89.37.173.28])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm174881f8f.48.2026.12.15.10.46.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:46:13 -0800 (PST)
Date: Tue, 15 Dec 2026 18:46:12 +0000
From: Chris Down <chris@chrisdown.name>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Peter Xu <peterx@redhat.com>,
 David Hildenbrand <david@kernel.org>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org
Subject: Re: [PATCH] MAINTAINERS: add tree for execmem, secretmem and
 userfaultfd
In-Reply-To: <20261214-weirdos-v1-1-699b26b65b3f@kernel.org>
References: <20261214-weirdos-v1-1-699b26b65b3f@kernel.org>
Message-ID: <ayGK9O4HAo_xQBFd@chrisdown.name>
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

Reviewed-by: Chris Down <chris@chrisdown.name>
