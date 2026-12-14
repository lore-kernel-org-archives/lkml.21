Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797215075;
	b=LX3NBwXS6+sRKW5cAsqBoduOSE2Krs72CfPtWy6laatPE52sWkff38JcSfr4aos/Jihy
	 izTqnFAI0xCSJtcLuVGdStPQ3+opLnRO4Utkydry7dvEgSMN/VXqpmZ0nnKH1FY5USiTI
	 Hr0PZanIL/Z41Weld9jttflFMNpFZWcZweFJJAOCkii0scrn66VhZo+k4BPF7QH0MJKko
	 oj2U/mLEWgNZqG0ARztb6X8NHa1IdER243N5gAnJ1wVj6vpJAf6R6g94pOzIxOabYw7TV
	 AMVRAt9wyFEbcx+x2Hn+SV7ZVqISFNspfTA3QNUrgizmWEMPpDX3ZVtMPimA4N5gnoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=e96Ri2UPKE4530F2mI43T/bXX6ckv940baKy/RBubDo=;
	b=ydSFchCVK2Yv9ggz/4fAsUlIaSqskkLF28ws9VlITE2UbO1muflP+PsMpNHuUdUFF+nD
	 rC09yQNWHvV33M/5kTTWApsBnRQHO0lfv25nAJ/XtfDt8lqfi1DnHxrRSZKnvyjXVbWCD
	 t9lfeMPPhW2NYsXb7my7zOpYL2Z8/UwpwZfS4vbxgDyjPakfNbWpolngOq6sireVKQY3x
	 eg5ulPoEClQPNyiYI9VHhLc3cuNS/8ibapMvDBZGNeVCBZY4cjM4H18zilagBIAmiNWLZ
	 9H1l7k9ii+7GEaf7Kx4xVtyTI6InH98H6LommYEcUZSFJbe+5PPXRl21UWNKvyd5MIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsZCGdy4;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7183606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:24:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7183606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QsZCGdy4
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce13249fff8so1013374a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:24:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797215074; x=1797819874; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e96Ri2UPKE4530F2mI43T/bXX6ckv940baKy/RBubDo=;
        b=QsZCGdy4LfUME2bcElBxDZilLjphB0F23yrm60Jr3GIJeuyvj7E7LbFkAGwlLFh8oY
         qkdelorde3nZfWpKs+7oUuc4ewitmlmGFK6C/LexwXTNHM9aqqmolEJJV4eUiO5Mxf9X
         JXtAm+n5YdesO1TDrGWEMTzA1u6KVQ1qAtSSes2YYywXk5TOKQarcPadayWN2C5ZqgYA
         XEYwqhjL0LNFcXM0OgNLYa+JkdwyQmYnP0j6/PRBJcaJPDsjEAlK4mxHqUaqqSSnKJlz
         hl07OjK/RVlYHVkjbx2zE0XUkJzLcE3paWpBRO/sy/fd3c6VpqQoPCCfnzCSfNqb7IJ/
         U/Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797215074; x=1797819874;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e96Ri2UPKE4530F2mI43T/bXX6ckv940baKy/RBubDo=;
        b=gJ1k2uPI+ho1sgO9aR871UQq0Zm+5eClo4nGgJGMCbaFWtzuaCcuaUjySwjesYzpDu
         UqKDSsk+kurvoJoOrZtSUilpz7cFDJD0ZpXZFwGBYJyB81ZjF0S4cT/eyKY70MK/A/Uk
         0i16zSR4AdWsohsSndcFdj+2l5FXSCNE3IcMB+9lHUKEUkNBHai1blRdRCRrk7R/95x7
         XNCCH+NLc2qE+w9LeCQQKdQ2ZwRW+e7kWS2ITIBDpVXLtfjogpvq6NAYFsJ8TJdjsDrX
         fRx1oyhjoKXEhkM9PEA+OK7aeXsVlvPj8Pm+zIC0vGHRuMREGHhD3qWKywejZ9gqke86
         OreQ==
X-Forwarded-Encrypted: i=1; AL+hErFmYfUhEJMLvQ0lIoytqXNOutzjDQUtLXgkEX8jqtsi5Jz6znkIZV5DXkMKg1H9PlZtI2yrj5d38Q3TiDE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9prIbaVGVYKy3YeDc1da0LN40YilcjFSlYfWhTXuLxG2GXWuBH
	0MFeBEC85/Zivh8FtXgA8pj9vLwEUxZsRtcmhWbqNfnpa0vKGt09nNop
X-Gm-Gg: AZFdTZebsLsIgdMalvlFl3wDSpblPr2LOCKt9URfrEoyxeK2i07rIJ46IcZcsuX/TC/
	d62/Ps5fJaAzj/BvShqWtbrbTR8zHx6KbAvaIidA+1Gv7mrpqEcfQJqiv2wMIiffgXes1rZrKqR
	Jhq+a46gv5pQ4aTj5ADXQ3SJ+2EEKxCOmtIL90cEVmzrbzJYbnYD8oVjYKfhmae2cbBH2+tIluo
	8aLZXERWPnkpuCPZ/vDqDmKyn1JlZubH/gzfnF+BiPrYa4j1bx+EGfo2ZzPGdp4tcDpxxDvYs0l
	qiAD2GXeGi5Cn6vwg7N4sLd0a5ElZAOH1vmkgzqotECr9XNjiY4RLLzhsviTlsE5/zCm4phCOBf
	xLMnlTGb1DCW91RAvCV0lP8611evioh88uB+sFsll6bNttDnGhF23rcYAHAhdTcP5IvUm9pNL0E
	Fi3xySFOg6fu4TtVdf2KhQ7ZUCRdVvuU+m+Qkmg9bpd+VURnMFLpRkm9sgN5yP391/jwLuh8+al
	UDlGzTsJmI7odlhj9h3sU81Z3/laFn5GeGaNeO6G5ilYzJbOElnoryM289voyDgh7Q4gxpNzaMw
	0Y2X8wP/Zox/wOqihr2F5FaxqKCe9jtlUBjK+AyV+KLI4An/+H83/qAPVnUtLUfJ8990CByfgqH
	sKrJLUA==
X-Received: by 2002:a05:6a20:2d06:b0:3e2:d2d5:68c5 with SMTP id adf61e73a8af0-422b7411ee0mr3399338637.49.1797215074021;
        Sun, 13 Dec 2026 18:24:34 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.8])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1e0a5bedesm480234a12.14.2026.12.13.18.24.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 18:24:33 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Aveline Noir <jm5905938@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Barry Song <baohua@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Brian Geffon <bgeffon@google.com>,
	damon@lists.linux.dev,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
	Kairui Song <kasong@tencent.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	Michal Hocko <mhocko@suse.com>,
	Oleksandr Natalenko <oleksandr@natalenko.name>,
	Qi Zheng <qi.zheng@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Kairui Song <ryncsn@gmail.com>,
	sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev,
	Shakeel Butt <shakeel.butt@linux.dev>,
	SJ Park <sj@kernel.org>,
	Steven Barrett <steven@liquorix.net>,
	Suleiman Souhlal <suleiman@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Wei Xu <weixugc@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Yu Zhao <yuzhao@google.com>
Subject: Re: [PATCH] mm/mglru: clear the idle flag on explicit folio accesses
Date: Mon, 14 Dec 2026 10:24:20 +0800
Message-ID: <20261214022419.38109-2-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <179718255268.388778.6537896078957883212.b4-reply@b4>
References: <20261211-mm-mglru-clear-idle-v1-1-935825d3a967@gmail.com> <e1103b8e-e943-4b95-a223-b68447a24da3@kernel.org> <CAMgjq7Cx0NRNQvqZ1jw-FuFnMbGLrUgKrTf_s6uwVPT8Vy=m6A@mail.gmail.com> <20261212092649.40485-2-lianux.mm@gmail.com> <179718255268.388778.6537896078957883212.b4-reply@b4>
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

Hi Aveline,

On Mon, 14 Dec 2026 04:22:32 +1100, Aveline Noir wrote:
> If that sounds right, I'd do it as a v2 of my patch with your
> Suggested-by. Or we could make it a two-patch series if you'd rather
> send the walker part yourself.

Either way works for me. Feel free to include the walker changes in
your v2, or I can send that part separately if you prefer.

I also have plenty of resources for testing. If there's anything
you'd like me to run, just let me know anytime.

Thanks,
Lian
