Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740285;
	b=16dI65ndVD7ZwHnrH4Pe+sRDAbqWKzZilqdrppotuBMbXWEFl79n6fYFFVa0zN1Hpq+A
	 bY6gIZrvAUSi0GRtFMZJYXSdBPZjqjmVDg5LjkHQvFjDrH7ftg6a7hmqmOcBtbg2eryjj
	 BOUr85rJ7lPLBknCE0WZJRGlAWDOvEBRWvWsViuv9+z1scKROhc0x1s7AMN1nwflVtFjD
	 mF82dEJV7XOh0mv767piy3rYNAJXRc2CAz1wwnj1+xL30VVEePlBozoVcb1B/uNNV7eJh
	 yZfBNdireRbP1AcbuVwG26hIDihOQrss7ZWda3GM0GEME7h0KCLvzuIsuWlNYYPPfuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zTRTTYy/zjoQ33Xu4HAcMZRVY8q8ahd92JH9vUu1obk=;
	b=yMwJUcMlLfAaCziz4wTYURmdb+/7NzM7Dm2bO7p62B6lS/2VDY+nt/mgi5MbSzpLJEYK
	 y0PujcCnU7yyJghCXu0npC2Msh8Fk58PB0o/9dBi8WYVD9spBTU5EB0LNNV3bQn8Tpx3S
	 OPHm5zOy8zGmE3H6x+Ln9K3596NMoORhIoj3E/Xf9c+mmHyAWmGvqqIKIUNva7nFo6yr/
	 z+AXGi7fwS36uzYjq2TQnbvBgbXGwuYt301npKbvBICw4mZBNkrysReuoTnVXx7NouHI2
	 O5wxrjs/JhRCYyc07v6DSQBQ2Y8vQyOpQWQv+bPTrgEQP8/0KLia7mxwIXL3N7DPj4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="yYnVgBP/";
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D526606A339
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D526606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yYnVgBP/
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f041f88577so5078965ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:31:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796740285; x=1797345085; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zTRTTYy/zjoQ33Xu4HAcMZRVY8q8ahd92JH9vUu1obk=;
        b=yYnVgBP/YVBZ+S+yDnk4qqQ9/Q2HPxug3SQq7Gv7vsPMMdxE+EF12Y+D2UzpXoQQoq
         /Fz9gQGNu8zhx6l2aMfNOdjGNcwijY6KN/mo+ASWU/1aywqeI8GEpnHHk8P8nXKeyWAT
         dvPTqRVWJeArSDTBv+Z2dhpZofjT1Ya16Gjum0ewyI9ED60QbyJS4vv8m8GBgYX2XEBQ
         txdSFtfKehfP2ng8oWRCjYX0FJtKlQHvHI15IjBx7iCSpIBPz1e7xVydPU7HnU96cqv6
         YmqQn9eAx2zDeu7dku8q09C/p7uJdAn1JUqq1asKk+Y1nUQNre4w54z0J+ChxaYZXEoq
         bV8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740285; x=1797345085;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zTRTTYy/zjoQ33Xu4HAcMZRVY8q8ahd92JH9vUu1obk=;
        b=HSDokQ6d+QVoD2Qk/Hb3v6LZLfvCMHPt4es723ljjO7JhKcSci6ycAlDfQLKBO2Xpd
         fftraLtZzlGzBHmRFmK4PXFm4AOEZ9whB4wne/qkP3a3yYYA+iuFGu+0/qH43Cf+z5VV
         CBAtwmpxQTZjNGMexQM6y0t2LQMLvkU2Va9RON6j2/REvC3fnzX0dANbAYhrjGaNtPZw
         rBfE7NB2+jqNfgHC99GJtnFu7OOZRcX1UUrStW6dPmlL84tV6tsPJo9zsrI2NAgfG1Uu
         h9faZ9DzG5+lynUr0AI3XhKYsfTxxCcw+1vYnlPc0oPZlbP48HYyu8NbPvKbj5ReLW0+
         O/5Q==
X-Forwarded-Encrypted: i=1; AL+hErHvwmqkW2anO+yGWXuWAC9Jz33LL/gYfrOqL4lTNLPI98eP/ah1OBRXMS/iQDrYKIQEFhGnE1ro3tfnccw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUWT5eWygGz0Y3E+UdjrGzkIdWbEVGdM86/Eop0/+qMVjOYoQS
	KFx4zs94sfwyP33bpnz3fGSvNrWUS+oOw1rlDmVbivpqqz8iA/efOo+3k1XcA/M7Qut4tUfvez6
	/AMPv
X-Gm-Gg: AZFdTZdpxYEoXkxFFQhN6JwKvBsI+fs/E8T8Ik9HyetS66p4D5da3B074Y6Mi7xh0Ke
	EDGf/F1OHYh3tvfwfim8rzB11Cg580krJW7sFbCcKJ7zl4t5YQtK3MIylnz3LfUT7ij73QvIxUu
	GK3jlChQzYvf9MeYIE9M7Xc7PQH4fZHcPh+U/Rr+GZmVPlT6/p0PadKJNjrY12NIP3nnD7M6ogy
	SyonbyRQYIgD1Zy1xgL0jz4N/kzjqxG8E/bf+DFeZDcHZOIALS/afHwCLWJYhdyJXgLEWpCvfeX
	++yRIwrxNHcepdJ73nX1NAgpD5N0zuC51aVOZjh37ebEPfrJMIIYAd80+NbtfsoMy1QN5l4Np/1
	CKDAop38UmyeIFf6Py+2fQxQXYXfl4UvQApmMovhvTFAedEXZZP0+iztdTs7uJaJEK/x5CHuUCL
	meUVD6qZ8TQHD728awTaiPky0GLRLZwW6722StlfynpeQf3hYSSUu9sNDmsnyoA6juQOMV67qEn
	2wnpcORD5Y8Jwto3Pj07zVXXbVZjof0ftZsJbPBkcNyvRiGzXcN7ngg8YjqmjT842tdaRCqQEQi
	7xtBKOn98IJoVDZFbvG8bU8MEixd5A==
X-Received: by 2002:a17:902:e887:b0:2f0:25ea:8fc6 with SMTP id d9443c01a7336-2f1ba15e0fcmr136072615ad.28.1796740284770;
        Tue, 08 Dec 2026 06:31:24 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:3cc0:305:3786:f7bb])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm69438285ad.46.2026.12.08.06.31.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:31:24 -0800 (PST)
Date: Tue, 8 Dec 2026 08:31:21 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Weidong Wang <weidongw@illinois.edu>
Cc: Bjorn Andersson <andersson@kernel.org>,
	linux-remoteproc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Zijie Zhao <zijie4@illinois.edu>
Subject: Re: [PATCH] remoteproc: elf_loader: Bound the program header table
Message-ID: <axgUudkKiLacrouI@p14s>
References: <20261111-c3-n021-v1-1-17c9151d0245@illinois.edu>
 <20261208061527.1263920-1-weidongw@illinois.edu>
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
In-Reply-To: <20261208061527.1263920-1-weidongw@illinois.edu>

On Tue, Dec 08, 2026 at 12:15:27AM -0600, Weidong Wang wrote:
> Hi Bjorn, Mathieu,
> 
> Gentle ping on this patch. It still applies to rproc-next.
> 

Thanks for bringing this to my attention, it somehow fell off my radar.  I will
hopefully get to it by the end of the week.

> The recent fix 05966e0227b4 ("remoteproc: elf_loader: Fix overflow in
> rproc_elf_load_segments()") checks each segment's data, but not the
> program header table itself, so the e_phnum headers can still be read
> past the end of the image.
> 
> Thanks,
> Weidong
