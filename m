Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493707;
	b=Wyliy89ta3KmUP3iAl24WZ2PHSrktcRL33jxl319VYQGYkrMszL7DvmTuz6LRMMiT/hq
	 3r4aK9XngG9KpmqCRL2xPSUHr/QwUQa2cqj8yGdbugiFGCvNlyr9e9wpihfnTD7Zth+gR
	 nLIu4sXPDDijTpQxPo+zOrZUYHKV+FvKexhOJUjVTifd3OfQAPZLFR4cLmN2Vsfp23J6p
	 fKKkuHbqcqwlmNxzRrzVM4b6c45BLen0jKFwirnLhDZ8JWn10LLN/yugIDthtbeN64sGl
	 kumlt55mMuepSykcTG0o+2SGdeQ4cHwV8IF/aXmEBtSveRijzP7C/74xQrcTKaRZvwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6TPW1xsnBh+dC/vtVX0C2wYR3UCCxoacq9fXRNXMyoI=;
	b=Z2ZqCpbM8OLXLoJvOd0izHoE3y75yRrGJW3uL1PRXl/GgTMOCNrhwHFW4BuuHsGjzWGR
	 Zwhv07dqQylezMTaSO46NKxNZd7yGXc5Yb7AGyQ3DNZurBo3sdMm0WjWIdugfAb9mqnWB
	 XOYYDk3nQ1v835/q9Pvitp7yGivtFTwXUpifOcXi61oU5S456QkwkJR3piuWYc9OOxhQw
	 l0sPr9aMEriJuYuM52/Kox2BHT1YXVGizcnMh/4cxwIicPLABX1Ba+J0JMxfDUDFIj7W5
	 +YNv+rdjmb4Z1qMaWFLP/odeIAryYAbVPFkX9n4HoftKTVStrrY4fIMkM33SoLuOvGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bnL245dk;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC1C606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FC1C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bnL245dk
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3282db206d3so1198741eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797493706; x=1798098506; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6TPW1xsnBh+dC/vtVX0C2wYR3UCCxoacq9fXRNXMyoI=;
        b=bnL245dkBThHB8QwE/dtDnL6STcV8TF5pVXX2xn8COF/1/3O1nt1bOekJVovxRoESY
         93lSQJFakh9bewy9iydwnIYkJ06t3XbdO3tDmsVEEpJY/kA3JqrFFnuF3BfXua2JKkSg
         KFR0hjcraF/cO1fLrGZq13tJGGtdkhVQhPHyg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493706; x=1798098506;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6TPW1xsnBh+dC/vtVX0C2wYR3UCCxoacq9fXRNXMyoI=;
        b=AFgR3CAyZpJx0IZkekEC2LOQdvs2v4d5TSyCsU+x+/fWbR9pGSVzTsx6ldMzTHDRuv
         1UnmBkHVnkGOQMOJaayrSxDeQztvHD9xryr4YDY2pkUueEo80yK0br7Za4LWTADvsatc
         yZq7cUu6SKpv/vdw5QLfZrsZQxZ+gxbkdQQxHQM32oHJv4DYMFlcXt3qejqbfQIY+mzM
         bSHq5SbqgOLXW0R7Sitb4W8RQeJ6Geou91vP9OD3Fkb8TFHqzEcKonqGtr8wxtkNRlaJ
         qYdctL+Wj5VR6C2KAIbejMnKrrH8hMLyJFvJyPnVq4InqVya9zCmSo3oQ1WUoyMoBfEz
         XZxA==
X-Forwarded-Encrypted: i=1; AL+hErG0UOykgR7slJAY7bvI2muK6fRFrJCav5LJOmd+OXgaCOVvfzdbHMpkE+Gt8vPnn4+3ZbVtkdvFBGjXjVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3nEmkpImIjR9bgro5wLcZNufbrhh4tfzJDLxZ+N1GH8ku0ApQ
	qBdsOLkpa9tYVtXHdfeXfARxc/lyRGHOaiHTV1MVC0xHUlTfOg/lflM7FrWogJrXyw==
X-Gm-Gg: AZFdTZec1fGDCdeD+tc6iQ4yzuGtafxUEsoJdePs3zWYQi0BuvmMfhG1hreU5w2C8Sq
	Ccr88fztBE9xaV/Hbepce9r13fv4MjFy2xq2QocmYZqghnuZfL0vU3O9baSrs0DIpVVk1hckHbl
	tkNnBN6CLhneyZejb7bPYYXbGAX1Ixy3UJrXkIuX4GvE5xEoB6Bveus+RmR5d9FipTqG+Pl2XnY
	cDrQIR2iWB826nn50HeuPW53eIWaciRMZxqhJJO6KqDcyYTOd1dqxrfKJgq/bokAnf452S45w1u
	YLddeUy5axsykd6ojqGfkLJ5UFrK1gWsaYcF7VHAB1WQ92x04ppf9Qc+jO4wk6cs8gNOghM+dOG
	FMQInHJXoRTeCF95cgzCP2YZSa8oXEx7KR3hsV9E3hubWpCp2If5zPdzTGGcmIJ12nprpCsPlrj
	Zz5TVGIrKcOf+CpYEo28QJhS72fboWsUbT0F1KbhqKvITD5xOUAuvZnvUU7Ioq7UQSN8Kv74wEU
	qp2SBN2a/ghNPSoAitPJcvCKPVU/4uGxaEBZ1k2xs45Uj4J9cW2K2XI9toMhDiZwGrkI5TYryH1
	OP+afJJCNW8acyTdBWxJ6ZmfvVarghE7bg2ZnLT0ZKMtdraGimFKXLDtfox9vbDWCR2v6m75AHU
	lmHLKFRAFIpPqWOk=
X-Received: by 2002:a05:7300:80d0:b0:36a:1709:458 with SMTP id 5a478bee46e88-38a7262b5bbmr1301107eec.27.1797493706239;
        Wed, 16 Dec 2026 23:48:26 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:d977:9565:d36c:70d8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm20439807eec.9.2026.12.16.23.48.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:48:25 -0800 (PST)
Date: Thu, 17 Dec 2026 16:48:21 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
	Chung-Wei Lan <zwwe1f@gmail.com>
Cc: Minchan Kim <minchan@kernel.org>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Jens Axboe <axboe@kernel.dk>, Keith Busch <kbusch@kernel.org>, 
	Mike Snitzer <snitzer@kernel.org>, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] zram: set dma alignment to page size without partial I/O
Message-ID: <ayOSEt-0B8iGFxPX@google.com>
References: <20261216135548.226368-1-zwwe1f@gmail.com>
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
In-Reply-To: <20261216135548.226368-1-zwwe1f@gmail.com>

On (26/12/16 21:55), Chung-Wei Lan wrote:
> With 4K pages, zram has no partial I/O: it reads and writes each
> bio_vec as a whole page. A write stores all of bv_page, and a read
> fills all of it, whatever bv_offset and bv_len are. The queue limits
> don't say so. The DMA alignment is the default of 511, so direct I/O
> from a buffer that starts 512 bytes into a page passes the block layer
> checks and reaches zram as bio_vecs that start or end inside a page.
> The write then succeeds and stores the wrong data, and the read
> changes memory before and after the buffer.
> 
> Set the DMA alignment to the page size when there is no partial I/O,
> so that the block layer rejects such buffers.
> 
> Fixes: bf8d08532bc1 ("iomap: add support for dma aligned direct-io")
> Fixes: b1a000d3b8ec ("block: relax direct io memory alignment")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>

Reviewed-by: Sergey Senozhatsky <senozhatsky@chromium.org>
