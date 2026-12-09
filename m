Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781788;
	b=DZfa/gaCFbAr1gvA23iFeL5W7Gl2HxQxEZJWkjWrhGJWYSQ/0lmbXPJtI6r4ggeFsbPw
	 9zVLyYW84uxZLKoDJ3pRl0v1j3D0bIzF0fPpE6AFnK6YOs/HuZIqQFP8zPmRoox6eqpku
	 nsJUqX12GKrjMTm+a+rJOOEC2za/0XGC0xMy635YbBc9BzaWh6Vq4ORIr1ziSzvuTW2MG
	 b8Fth6dw0xckPdBE7U0QsKzieSHnLW11szbUVgvIMRq8oncixmf/vH+ueX1aRvykfjW5V
	 no5Kx4JzACIlDc/Pd+zBYOxoaFLgVqFYWZV9Il4N0MqsZk8M2wys9K56SxP82qsPlag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dSxTuosV+rhOsczANEK3iLG2vtpAPg+MiyP/kHxk1WY=;
	b=noRQzJJ/MqYTnfLHvdvtXsS/SKWq9jY+d81mtoBXyizlIKQBKdMXcnuNoZYROeuS3B+K
	 xFD0VBhn9k5Zg79bmOzmpoQV1T9bLDqybUdYrHVlZOIkTIgDt38b4lep0yAf1L2HpB9GJ
	 Uoaucfy8OdOmvidLbOLSrhDbr01w/IhvN8chyd2FnCiTOSp66sxolrZDG60LX3jItrIwM
	 zojTbKeHox+1vKt/J60TdcAkLCfiJtyV5zQ22s58Uayd9bXnDrH3ZsulbNPUOX5whPmZ4
	 q8wpav4DFKNstD3f3FpL8mpqQdAf6pAWMLupgclESsQNlb9FB6z5c+etcaAzY3OLvtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QjUojPNy;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBAA7606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBAA7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QjUojPNy
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0481b35c9so3100375ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 18:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796781787; x=1797386587; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dSxTuosV+rhOsczANEK3iLG2vtpAPg+MiyP/kHxk1WY=;
        b=QjUojPNyuTUaql88ZdUL5ruJ9md2Wv3NCHSz8Fz7htLm0oQLaBz622mOtIZ4DmdQe3
         oxnAfiTGTcig5vLXjcMsr7A0umXgYEIwEoTSdLHvw5J9Qvn1y9SqjzUlBj2RGxhe+ohf
         sHnGGePSZ/dug0CKd+ciGp7a//mf/3IDd82q8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781787; x=1797386587;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dSxTuosV+rhOsczANEK3iLG2vtpAPg+MiyP/kHxk1WY=;
        b=kdfuznZtS8R5f48ecq6IBq15xVu0ASuHBR9zZXpUJImH60TqzWxE9C3H/SIuDOKYb/
         iWYEavCuqF2eVdqURRW4WVZ4BhgmEa16OGEGOi4KN3wdIiEXnAherm1gTJCms2ozW23W
         sAEAGUWR7ttOGmOmrDyNQ4Uv1xdtulZVCJCSfFZ5sBmlXGIfg4CFs4LPW3Op5radlohG
         s2tjmOrQs4lOU+cKMd/kMFsCZzMKLY67b8SRHVegPbeSeYG4l8LMft6psffo+DSAl9Rp
         ukJw5RV75+omT7oDBk8o/6y3DJUKn0jPRHauXk5SsB33FJ8LCtN5dAc8vhFvMbokM7zE
         ctpw==
X-Forwarded-Encrypted: i=1; AL+hErF+ujJBL6qyKZ1735YWZrhcl0CszX1JUmA5Y0XHCRgQZLdUznEXh7VGQhVuArpFTu27hYYvngNzI7a/8hQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmOaEjbsz+5TySoZTQH3Xx+ywgM9s43co0lURog+MPuIDsnvKa
	PZJQWmwfjNPklQmrf+FxL1EevAnKZ7eaxYSlpAOOHnSVhojciTrfqd+lIdJb8jCP4w==
X-Gm-Gg: AZFdTZc/Mjwnz0kRiavkS2qsUMo2CbcJ1aZ4kWXlYg44DgzqOX3QOFMlwIg5DI3vQH5
	m+66m0nMpWT2uIDm5GYiqIZ446dAkkzbgZvgKiobbI40PuZbQf7Rk3p0YgMvqW9lEYR8eYHyYzg
	jBYB5Z+tdKTbON4nncsEI78PbxGl9yXVEMyDgogTjxxofbNt4aqeKoarISvy5aUe7xUuObfroWU
	b1NlFbjoXbKDLSOCVk9+JVzrstg+9uH1lvuW5XPdH3JWgeFScUEZw4ftZsXpeLmu5LX8tdKzgAy
	hu2IbC0e5rkDmJsCJAnMLKgjVfFT7ac19ZXca+cnq9PjetvbNhpE7HqrTtjq7ShCPu63e9PxEIM
	hrMbMIHfSZ+wQ+VMVXdn23z13GEPj0gNL99jVfnF8WQNW2kwC6kRd8keo4v1JgoG4R+8bjXtG6f
	vknI4l7Ieie1w6BmzBRjNkLJAVEFK37TmomQPGJo/YYE749psYmSKTe9+sFV0jkdd19Q+fQPS/H
	jyvnKfo/hv6mJJ3sJeEiQ7p7DjHHA5EpFIr7eo5hd7TLQb6AlnkvZZJYtWO9eU0JAw8nrGhhjfu
	C74VkPaEe8D0TXDtUKwgiHjsklCoBx9rPIv1UQHiJ3V4k0I9Hd6UMDaCmCyGta5UmoPkHWOTYx2
	zWK94x3PZIlQk
X-Received: by 2002:a17:902:e54e:b0:2e2:d834:a40f with SMTP id d9443c01a7336-2f42c34b574mr13239755ad.9.1796781787105;
        Tue, 08 Dec 2026 18:03:07 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:12cc:5172:e86:7603])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3dde73sm5172455ad.46.2026.12.08.18.03.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:03:06 -0800 (PST)
Date: Wed, 9 Dec 2026 11:03:00 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Nhat Pham <nphamcs@gmail.com>, Barry Song <baohua@kernel.org>, 
	Brian Geffon <bgeffon@google.com>, Minchan Kim <minchan@kernel.org>, 
	Richard Chang <richardycc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Nanzhe Zhao <nzzhao@126.com>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [RFC PATCH v3 0/5] zsmalloc: replace shrinker with deferred
 compaction
Message-ID: <axi2jKUf0NQkPjeR@google.com>
References: <20261207115852.49249-1-senozhatsky@chromium.org>
 <axiIkDkzZaxRyK8-@google.com>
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
In-Reply-To: <axiIkDkzZaxRyK8-@google.com>

On (26/12/08 22:47), Yosry Ahmed wrote:
> On Mon, Dec 07, 2026 at 08:58:37PM +0900, Sergey Senozhatsky wrote:
> > This is a follow-up to Chris's shrinker removal patch [1] and Barry's
> > Pixel 6 fragmentation numbers [2].
> > 
> > Removing the shrinker avoids mid-swap compaction stalls, but without
> > any automatic compaction we risk regressing memory footprint on systems
> > that do not run a userspace compaction daemon, and on systems that do
> > proactive swap-out without hitting memory pressure (no shrinker
> > triggers).
> > 
> > Replace shrinker callbacks (now removed) with deferred threshold-based
> > compaction in zsmalloc (plus a runtime-tunable zram sysfs knob to
> > configure or disable it).
> 
> It's unfortunate that we don't have sysfs knobs for zsmalloc to set this
> tunable there instead of doing it in zram/zswap.

Yeah I also agree that zswap should have sysfs knobs, just like
zram does :)

> Should this be the first one? :)

Let's think about it :)
