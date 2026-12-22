Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930482;
	b=DNfXqoYRExYvYo8vA7ilOzgMuo/J6nnmlEc5q1Q2WbZguQ9Z1x7HV+gvyneNvN/nZ9+o
	 wQPCUKwg1nvTCBvi23l/9SyuZsxRvRFq4HuN0QXQ8L2Xj0tU1roetrqSvroUMasL3RgBe
	 Nn3QY0umSHl7IbZxzoOp9m8Rc4DzK1u5BsHEZhwSk87MKihT6VC/y5NwSNm7BhfsldahM
	 pGjHYQr8V59FwWCQ2AkOygwZ2JGhpNge1rii0aKcuZ7qQAmMVZMEavAGtNQSo0f5CDg1U
	 zFVBq0cjNDcawKtxeuF7GLUUqY+bI2vZBXhtMBRuKkP00J6FfBs8kS3oIk5+cnqa8rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7Trao/QNXZVTJH3gzZh5LEcFUMQFvu+/lp9zAm46bXk=;
	b=gMv8drB8VWTPs5hlTOYE+I0ObSx5gBSQjhRIiGkOAEyUQIeGu/nxU2S/1JsZy/S4TM4g
	 RzrT4tNlBK8XFEP2W7Z+TMPXALeGdQM3StYN8SuVyj+pB4Mks1GT8axTR/gqf8NUTrvS+
	 aVcF5GlvEd8+lGDErR52bML+84RkVTq0f3pYZAYjFtn81gbpiumucspS3RPw6ZQvthyWE
	 f14t8XMFCNois/ad66f4Q4HaQfN0h2Tp8iXeDY5V/E1GKar5ZkIsITBBccFi38NShr7c6
	 civnCXfwBAdW64CzvGeDpEiyDRLN81l0Df+j8jPl0Kyh1W2bswVA9jEmqXt9pihTa7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AbiRNkgY;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C710B606A690
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C710B606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AbiRNkgY
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so263424b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:08:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797930481; x=1798535281; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7Trao/QNXZVTJH3gzZh5LEcFUMQFvu+/lp9zAm46bXk=;
        b=AbiRNkgY3wqd6qiPFQ2PVj5zQXhJlrDOa1mC3MCpcgS1HDgjRxmrDQGp/XeSspSTFF
         rIEwuUwfgRufyT/Wm9x6RsGr6GTiASbiI4nYgrptl6p2q5zM6puxkZAA4BhaABPkQn6J
         6KBIT4mZWbBvUAFBjv8BzvQIB7wDBWb9YyimV0362N847sjhdUUUhQdf9TK+T+pTcgAx
         Q3jOp4oNWpL33dvT/WWo4IGz3P9zjQW/RRxnVOxz2wLhJpwS5H+HKs4Gf8oa0LLAJsyR
         /w11HeYZrSElLRU13WMcKV21M6hk3inRYL3U3gUvwgOjiId9b0OZjmXbV4uuW4ktkRTr
         MmKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797930481; x=1798535281;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Trao/QNXZVTJH3gzZh5LEcFUMQFvu+/lp9zAm46bXk=;
        b=JM+aw3iR0AFUi04HyH4zBehghkQBMJmcONi4lLtZr+jCp38pjBVXaehEzMhyIhEbQH
         fAlOWDizv5MNC28d6dAoIcDDT4UrWj4bK8hhVUWE2vHvY4FYFpxmybG35UvAqr8XpzAZ
         daT81O2gmI68nSdPT8GNKZlk6DyLLc6eSFY4EGK+2WiJSG3eOUUQUiEl1PmqMie83YZF
         o7xe5O/Ql8JI0zbte7fHQQ2vvgFPucYta3+BF4JIWVbcIxih5tlt1QkQKGrNanqediUT
         cFccWt9m3IF2Sq0G1OHW2C9/X/2l7GDPQPaicD7qCTCkUiTWOAJ7Qcbq2ZaPo6R0Tx0G
         APCA==
X-Forwarded-Encrypted: i=1; AL+hErHzUWgb2ywl4TracJIhkfuqHcOdbfkk8dte3zhxSpqQ7jjBc7POFXM7yMG3R+V2NgUjLSnLWwgco7BqJOA=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1Z3dM1v7+SDbWdzbKQ0RXQaJQ8UO6ji7inX006a2iBG5htQfo
	EqZoAp8w/pHMVXdpET7D5C8UcP6CGy3S+SVB/uohWGIaFKqV1pqCPBUf
X-Gm-Gg: AZFdTZdR9P8P140mg0K1i2NQ1Q3i0ueCRqhO+HwYoBxph6HIgW9TdKFEFENf9tBYhpM
	gwRn6Tr7XZp2SV25l/pvH7X15G+QmxyMfxsEHD6iXH5Agtz74r3KiGFpQFor45Ru0+OcmiViWkc
	zgwpERwp5XUgtLXh/VpSCd6rBlaqy8i7uAy6AM8yq5lJ8EtQwdIkhn8Z19rhFcAV+osCJTTDJkL
	LM9CBYpz2YFrsCcPqNidqtXSzGyhskEPgxhvvWwlx9tjpAUFL0aeybUfWpu1d+YFbLZUKDU53KD
	vFUZCdOmqMzUUdoKh/3DIkoje+nPZXFaSMSKNmcvjacheo44ZszpD1mhT7oYSw73/F6wP2Kcp/c
	ZfmLxxB9RrGwuWkR6XprcPzySUhSuvVl+JeqFRJF8T7UoERaJOvacOwY+k1M15d7vxbP2pMYwKD
	lGr/P0+7yHgryPHuXlOhJZXH40WJQcuh6DZTzf21I5Y8FIqUyYgPPbjLrxBQlUO35d+su7ILE1W
	qzWeXR+7pl+eYAATl8w9URkYFnmWhy1KEKwiEByspvbB63cBsI9eIk+9jE3V46S6LFYSnksNZZs
	pSeSCvDuojJF0qdFGSJc2Xbtbi8ANR9RD4bGyEy3U2YJhRSGe2W2CmRJRsMpkzfya2M52OE8LBI
	XjOsToHU=
X-Received: by 2002:a05:6a00:3d0d:b0:8e0:a955:34ec with SMTP id d2e1a72fcca58-8f274d8aee3mr1250720b3a.44.1797930481045;
        Tue, 22 Dec 2026 01:08:01 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.11])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246258b96sm7759640b3a.29.2026.12.22.01.07.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 01:08:00 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Minchan Kim <minchan@kernel.org>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
Date: Tue, 22 Dec 2026 17:07:44 +0800
Message-ID: <20261222090743.24057-2-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222023229.57936-2-lianux.mm@gmail.com>
References: <20261211163954.2782889-1-yosry@kernel.org> <20261211163954.2782889-10-yosry@kernel.org> <ayIjmOQFqxfKdU8x@google.com> <20261217114002.82045-1-lianux.mm@gmail.com> <20261219080037.83640-1-lianux.mm@gmail.com> <20261219103917.15356-1-lianux.mm@gmail.com> <CAO9r8zM8N2mNL3kZnATcUSKhGbbOhFn2SAs=2tA5i+p4TKd8Cg@mail.gmail.com> <20261222023229.57936-2-lianux.mm@gmail.com>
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
Content-Transfer-Encoding: 8bit

Hi Yosry,

On Tue, Dec 22, 2026 at 10:32:12AM +0800, Lian Wang wrote:
> I was wondering whether there is also an opportunity to batch
> frees across non-consecutive ranges from the same pool when
> the caller already has those entries available.

One important detail I forgot to mention is that our production
kernel is based on v5.15. Sorry for the confusion.

The gaps I described were observed in swapcache_free_entries(),
where the per-CPU slot cache can collect non-consecutive swap
entries, and sorting by swap device can further disrupt their
original order.

Looking at current upstream, I realize that this particular
behavior no longer applies following commits

  3b644773eefd ("mm, swap: reduce contention on device lock")
  4f79384a25d5 ("mm, swap_slots: remove slot cache for freeing path")

The current freeing path already passes contiguous ranges to
swap_range_free(). So my earlier numbers regarding batching
across gaps are specific to the older freeing path and shouldn't
be extrapolated to current upstream.

The question of how often size classes are interleaved within
a contiguous range is still interesting.

I'll repeat the measurements on a recent upstream kernel under
higher concurrency to get more representative numbers for
this discussion.

Thanks,
Lian
