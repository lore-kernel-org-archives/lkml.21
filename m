Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797642495;
	b=LEAyVWzfXSSCobQj/mClvENy+tDs2bvIs/WxJgIVxoxmRAxk7CNkCFfIP/oAs2zZGuwz
	 S7EyZ6kaEYp+mkXekJeU98hRoWdNFErGRd32wPcAt6Fs5PNGelkHplMbMqJuiRm0fGAsW
	 zFlRkkeF2fb4agx4sc6cL2cdnx7yEG4z0RTfP/MKlTWLdb5Fru7y4QfgfJBbBwPcHCDkx
	 0jONzkQoCgickAHg1DN5oTm7wWPkUnouSDShLSkb6rQX8tQFmr7cFAMUsojROlwFvb0US
	 QgaoJldfKgLwQItHSjQRTJNxVGZ1ZNcxPkbkmXJo9SMWMugFoBXiWlC7jeZjyo8kQNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yzKyPTNbihrUaZjZrsl2iqwdQj/+P1LIZD/kFEG3U+M=;
	b=tJrcF+rv//TMzUo0mxPSUVtVh4EoVRn/VU8UFElWebP0znM4Nj8NDOW4gOdKgMB6vr5s
	 kE8tTn+IPXe0FbAgzLvxaZ3SZp4KrN4akIpirPCC6pPt36yS57uED2MknNGdz3JKiRxDi
	 oYkkwoNggIRFwyRbQWen0RUbGx558echiR3EJqewEUqVaVZQpc0i6EkTwl+HXdM/JkZKO
	 w7NAKqxnG6t/7j8D4/lx7g7+VxJC86P58CkhNwNm7IR0vdFnZ6LYOQ3AdbKqtWwoMtwWy
	 DylzvhxWB9IzVLn4IRMg/VUCSAYf3Fw+DUrDQIh+cbxIVJt5LCSD/PV8ifEYmMdv7kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pentad.ai;
	spf=none smtp.mailfrom=pentad.ai;
	dkim=pass header.d=pentad.ai header.i=@pentad.ai header.a=rsa-sha256 header.s=google header.b=cnuXksbz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3781A606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3781A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pentad.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=pentad.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pentad.ai header.i=@pentad.ai header.a=rsa-sha256 header.s=google header.b=cnuXksbz
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-53dda625f63so1568210b6e.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:08:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797642493; cv=none;
        d=google.com; s=arc-20260327;
        b=BJk7dW265vcF580UeK5yEaHGxXhJ1COYF7wjpZAOzky8pnk9pcE3W+HtPffh9siDQ3
         z5VZunui6MSmptpF0cX7An64/Fb5xuDlfVYcwxEwf/IGd6rsksHrD+azFDI/x5j4fAyB
         tjt//vVHPDl9ZIls1nIPeNHC3TZpdPsTWlO0jueyeRrxWW++rYfjPwBtkPVMdnkmgD0o
         xInaVDySQ36XfzsWvmJ/S3ePViMf50KwADNbhB1/80IfSXFrdt/CzODT1AvXP3ru3pjt
         HEFhE/1Mm0vB75ahfAu/qnENoofwEx0UlIFvmgLTWUG/inHdxAB9WXgsn0pUpEmiK1fS
         aOGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yzKyPTNbihrUaZjZrsl2iqwdQj/+P1LIZD/kFEG3U+M=;
        fh=NcDzwHfuo7+NJALtFDGiWZ6v+V2T1yiMaGKsvjWlv80=;
        b=rSg8o2XoonTPtvd5pjiTcf+R0Ca5I735LBGWr9LsBLX+pbjog9MJLKaag5YOe6TfLW
         dmZ29HRXdTjWhC3h8y+67DlpsZLhqHiS6Uz3AaqeKZSCwocbZ1QaQTMh+AYibYEqWaaG
         c8hE4vP6FfV1xCf6PPlKvVTYSZckB6VNgEpazKBTvo+Y1wFq7zOCDWhTe33ImeKbu2XL
         DODJU6mAw+1TQ1RBmqnUZpMqyxTJd0IYByoB/jfJqA64hQG9XfTHoWyuQxGJas3kwi39
         mE0dQm8p6FaLNh6rQpJllioCxiWbAJwQ18cJvOnaMReJtTJL1Sh0nWCi7EXs2ijHg6iG
         5cHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pentad.ai; s=google; t=1797642493; x=1798247293; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yzKyPTNbihrUaZjZrsl2iqwdQj/+P1LIZD/kFEG3U+M=;
        b=cnuXksbzFbr8EnAOwJQDGd7wxtacn0ABJa3xSMMjTWRfiLJxjt2KetTdYQE3S9BaTj
         wM2N/D87aAWTOmsAUgphm69d7aXLJTQ18fi/k6LCuLBmT6inm30q66IhUsLm3mYyVXu4
         8jrvlePfLvsifrAoKCKUzJZvXwdG1/YJnL2JW6WYBnRton4ATzeZrNjVSdav777zCu09
         /tUqzP1/vVfbI0bHytTttum7QLgHE0hs4f99Ct1wVs37kj514Ho09AWzLAPhvwCn2Tqu
         HfQadZn0+tMGEPNWFmBand0zvM+Mr5VY1+lQFdKIm63JP5xrkOd2bOfjLla8G/8KYfRj
         273Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797642493; x=1798247293;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yzKyPTNbihrUaZjZrsl2iqwdQj/+P1LIZD/kFEG3U+M=;
        b=WclmPRvV1s9Od4TPo3jC2Uv0iLyEcmxZwgCImZ84NLZEww/Q9XgTcm6IkhOl9tuSDX
         HeOaIFD1S6VQS1hbXdWe9ngSmaXuO6hW2gmJAUNdyvx0YRjIzst+LNhJAHqyPwH0Nu58
         cbdMcfT5JVNY+BuOh0XP/f6cgB8205uO92OmD8xAMuXxfzPkbVU6KZZT/HkC00xMChnW
         03aCABdjgToeowiWTfJrpfquZEvnqfnymmB5qPPhJpfgu7lH0PvDT2dTvTFwOVpJ0ROd
         Q1kkasFuZ+lvtHhvP3vmftDT+zAHcoTUfeadZzWkfUw3YUEFHB0qbSwekk/5DxqzG+Q+
         II5w==
X-Forwarded-Encrypted: i=1; AL+hErEjwsBzmqRdMjbAPqNe+HqH4lKJNWIy/GXMk9xT8pVo4TTkde/6tILhBry+5+GmKzcweRS1rWQgE34s/68=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRg5OWeDNueq/u/npcK4JMRzZkFwgsUB8QAGJ8Vsj5K0wxETWD
	q4gmK6/RcdsjDWD4Kv8E3LSNRk2xMf5qIKLd9+jAplu438KY10scvlpSVdJZOdiw3hiPOcrBxgV
	eDwEVhv28HVfiVxoRrvM7lV4gue8u/MWgeU+kGqtTEsrueL9bJ3/1zjjOD1MoFg==
X-Gm-Gg: AZFdTZeRUwumcas3lY0pd+vLgQuMxaSPFi21UiewDEn0k4jyH+Wn68BAUErwRAz1h+F
	EB9Cm69hvWD8A64Tzs+5ColIbUVjq+f8g4y1kq8xyZf/LlDg9Ugt4C40Ook+3jlBxKqxHt/LiIh
	kEmeBAliMHgw9njcMvXspthfaX9C29GM0D7XZqfI7zvo4H03YlGCKaUijlMH7NR6VZGKtn2OKvz
	Av147QhdfP7ah4Hg2d8Zx0ec5GnzhwKiPNKwkYm6qjbkt0iEpPNGeQ3px9RXl09tTkQPT3ATwYZ
	7dfPb2+B92LJQ0Y1qADgs8fr4lWa/i7vmPAUPwgEDZyFOJdqz9h/DjqbcxA9huevPoP5tO9tvOa
	EPtK/2DJ59yLSEvnLQybMfEVkHvnRVl5x6ZnXgbpEZMw3ulfBGH85weNvJnA=
X-Received: by 2002:a05:6808:bd1:b0:4e7:851c:23f5 with SMTP id
 5614622812f47-58542c07c73mr318605b6e.59.1797642492974; Fri, 18 Dec 2026
 17:08:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218220842.97513-1-vdubeyko@coreweave.com> <ayWy1VwicI2CWpl_@linux.dev>
In-Reply-To: <ayWy1VwicI2CWpl_@linux.dev>
From: Kendall Clark <k@pentad.ai>
Date: Fri, 18 Dec 2026 20:08:01 -0500
X-Gm-Features: Aa3M54pHw-PyWcxttHtAyWCl8KMdf_dfJsi7NKMDxLG7A7pacsbL3HMTT0Rsmws
Message-ID: <CANR4QdvKWFm3EfhSGuZb5guXqncqNm7gjUu0qnMs9A5VG-FO2w@mail.gmail.com>
Subject: Re: [PATCH] mm/page-writeback: flush memcg stats before throttling on them
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Viacheslav Dubeyko <vdubeyko@coreweave.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	slava@dubeyko.com, sdimitropoulos@coreweave.com, bly@coreweave.com, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>
Content-Type: text/plain; charset="UTF-8"

  On Dec 18, 2026, Shakeel Butt wrote:
  > Kendall, can you please test this patch.

  Tested on db76e4b3b62c (v7.4-rc7) with the patch applied as posted,
  against stock and against a revert of d9b3ce8769e3. All runs are KVM
  guests (32 vCPU, 6 GiB) on one shared x86_64 host. Arms were rotated
  in blocks, and each comparison below is paired within a block.

  1. Reproducer for the original stall (fdatasync, then a small append
     in a memcg near its dirty limit, peer cgroup dirtying 0/24/96 MiB):

                       stock      patch     revert
     worst append    1659 ms    31.9 ms    30.1 ms
     median append   1087 ms     5.2 ms     2.3 ms
     zero-rate sleeps   2114          0          0

     (Appends after periodic stats flushing only; 7 per kernel per
     boot, 2 boots for the patch.) The stall is gone. With the patch,
     the 24 MiB peer case takes 26-32 ms in every boot, against about
     2 ms on the revert, with no zero-rate sleep. That looks like real
     throttling on fresh stats, as the commit message describes, but I
     have not confirmed it.

  2. Four PostgreSQL servers in one memcg, each driven by sysbench
     oltp_write_only (4 threads), with 4/16 MiB dirty limits
     ("pressure") and at default limits. Median of 6 paired blocks,
     change vs stock; p99 is the worst of the four servers:

                            patch     revert
     pressure TPS          -0.4%     -51.3%   (revert slower in 6/6)
     pressure worst p99   -46.7%     +42.1%
     default TPS           -2.2%      -4.8%

     Under pressure the patch's TPS is level with stock within block
     noise (+-15%), and its tail latency is lower in all 6 blocks. With
     tracepoints in balance_dirty_pages, median per run:

                       stock      patch     revert
     zero-rate sleeps  25107       2184      57236
     stats flushes        10       2216     242878

     So the gain comes from far fewer zero-rate sleeps at the cost of
     about 2k flushes, while the revert flushes 100x more and still
     sleeps more than stock.

  3. Our own workload (a storage engine doing bulk durable loads in a
     16 GiB memcg with 64/256 MiB dirty limits, and a scheduled reader
     alongside), 9 paired loads: load time -5.4% vs stock (7/9 faster).
     Reader tail latency is inconclusive. It is dominated by CPU
     scheduling delay on all three kernels (reader service time is
     0.7 ms everywhere; no arm showed a stall longer than 400 ms), and
     the paired p99 ratios scatter on both sides of 1. The host was
     busy during this run; I will repeat it on a quiet host with
     balance_dirty_pages tracing.

  I did not test the always-flush variant, and I have no bare-metal or
  large NUMA results.

  Tested-by: Kendall Clark <k@pentad.ai>

  Kendall
