Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836441;
	b=NwDyChmpIMWo8IAi/SuJ7GYKmvH1X6nEGrKn3p3Rr5/q9aW5nj0pWdmqY0ndNGRONGq+
	 5ErfRT38bMn+xaS913eLPHFagMtGu35SYMvJw24ua3erBW4lY/+UUZ1QphFtoSkK30ux3
	 JlCSPabQFnjtLgUg2nUNpH6ii/uQydm3AFB8+vziDkc1C4dn8yTDdLwPHfqLaZqtBwS/x
	 kYFvE3adsZIbrevh7zhtJhjKlQ828gJLJbb2agK4dpwtCP2kUo8fYP3CAHoJ59uNJ7Sd6
	 worG0cTlsV+DNhZh9NIze8FwcM/yF+6KT5Go0cE6usy8813wOvBuyISXXKjJh2zfzUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=TVYBPaK178R5DqXkDi72nNKm/3OnfPauEa/v2ZHmItc=;
	b=fqbSUHqVzw/Nz0bSNsb5U97TUTPf6HzLmvhuDawWTBioa253rUYcEUvBG1QGMvb7a1sB
	 vmVnvkz+yj6PcEDQAhsssZhbSdvkrd3YmXw7YzeudFBH5Ri1H8aK4fpP7DDecnXzrZqK7
	 L8vwnBDTKWF3u0xqHaFiPrm43XfnzwJJX0kOVNZ67kVGitw6FEaPixMAmOd5G3tPEhzJV
	 Csgj3fbFLdT2qdHlkuTG2BH487349GVeMCQoDde7dcAzV/PcxQuLsyn9A2O31S/HVF87T
	 q+EQ4sxH6PPS5LFFduWGo/zpLQ1KFgHoDcAvXr4fINN/PPb8gjSrg9jUKQgxL1aL/8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Wz1Dh47Q;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAC72606A336
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:14:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAC72606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Wz1Dh47Q
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71ad5f20016so704886eaf.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 09:14:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796836439; x=1797441239; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TVYBPaK178R5DqXkDi72nNKm/3OnfPauEa/v2ZHmItc=;
        b=Wz1Dh47QCgbGDPnQrbIEXTPZF+SNlwiCao4qPzSUfz1s/KSVs7CP6afBk8QsCuZbzC
         FZhtxKiMXH6mh1iJf1SjGG5+FM6qFnqChSOZzBH5wlxITYh/z6QfaWBYigp6CbPysGxy
         8Ji+uY2PNmrxOJ2fY0m23aqss5rET4+BYVFyRR3WTpd4jfvZMkYoMgMOfuKy3dZOkcIu
         Fn0XoLKy0+3WhtywFQgm3VO845dEgVThsRg3EKnbiZ1KK1fQ0cAaxj7iEGgckNL1fyak
         Ck5t7mneb4LquBeo+wIYNgAr53wRs1rq+5hS/nsLNHYDwvwoJ0IYsVDb/QCqgROn+rTQ
         kpDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836439; x=1797441239;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TVYBPaK178R5DqXkDi72nNKm/3OnfPauEa/v2ZHmItc=;
        b=p8B7NzzMFdLxrFVJnaC1pSyoqSOw46i2+/BXeNwWrIeCgaShEhkG0TN8jeNa7YqI3H
         MaNUeLtjYEvJ8tyXa9Z0eoZ2U8kdAc296b50nEimkR4zuRhgY3H9/CBvxcPKVB3BXu9g
         4ezFlxX4wnaDRHOROFV9dxD/HDG11/DpfAnSk1YU9KF6qj4rjsB7IlZ+VajPbXmB++C0
         QszowheejDSrUcp9aoK7aWnpfrmKXatCSafCkntNqBuTIbBylO7xj7M7VzwX3kE2LtkO
         HLaO1qNFIqJfHtHI6MsS0QL8spdanfaf8D33pEHo46Spjf/UsR5h23O7nKNtAZ5kc7K6
         3Uqw==
X-Forwarded-Encrypted: i=1; AL+hErHmngNH2KlB97oWwCigsVBCkPko475aVP0f2yUc8FGZvBvuDyOuXiAM/XP5K2i4UmidWwf1AozTi1EVa3g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+oVr2rETEYWDBnalX7MKOiCYDJnBCqTgEx8nt/mqUTuTOhhwZW
	RE4SpsbydFBKRpMU75U3OVXGKiZ6gFSpfSdkF58Qjz4gXDATI0mfQI4J7nCghwbb2Pg=
X-Gm-Gg: AZFdTZeJM/880b1FE0s1xlMMZQCl4ifa63kJnEgTx2gJFab79YO2o96U71/GEATYJGZ
	lZjiPiNRmvd4LAeTRibClfHUawrj0GHLMB+qbXW2SAMx+dMGLup4idoCDc9E8nYkeanYlAxCEpB
	TVpvGxDZQMVpN7R4PAO7ng+LZ2mW+peujUWJO+RuqTtxttFc1c+OvyJvIx6vnsdpCayrY3ge2sa
	y4s5fjQcsOtCttE+eILH0zlvKCAdMkFWWDvnXwvY4vF2l2k6e7DR1k6FlXM61mlpaOvRLwIyrof
	svd2ad9bz1Pvm/C5LJ4bNAXsGt3s8NQJbj0twkUzlRex+OEkixZowgL6Y45F8GdvzemFmlxIdup
	dgKSseil630HqU9YYOyczYP/0nCZGefDU7fdKm0+/8xE+fniFpAWJc73Np/hMS9bIfZyX88Ols5
	WvEEtAQ7mvJZf09X4whZt4NF4CmFZo9fgGIuuOLp3boj7d8xoMDLTEFzVU6disrNY+AVLGTvrwN
	hNtxEj7Ypq+OUYQRJKVph9hTlRKZLeZelwPWHWqcJYODddo50XhZzzDYIYOZnWLTrCMlrlhk2Cw
	2YyHfIX8nBxf6IUpiN2itGc+mtF/ZpnpJAWllFR1UsNBmX9el98N9P3qYd4fAFSMQA0VNl4pjst
	oLxA0M0DrVAyxdooeh1oUK80JJh5ZdbuzKvtBuA/u0N7zGcM=
X-Received: by 2002:a05:6820:c3c4:20b0:709:529a:478f with SMTP id 006d021491bc7-71c29a5b28cmr1759384eaf.60.1796836439642;
        Wed, 09 Dec 2026 09:13:59 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d965b9asm2656928a34.14.2026.12.09.09.13.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:13:59 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Christoph Hellwig <hch@infradead.org>, 
 Nilay Vaish <nilayvaish@google.com>
Cc: Bart Van Assche <bvanassche@acm.org>, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261209165908.2656293-1-nilayvaish@google.com>
References: <20261209165908.2656293-1-nilayvaish@google.com>
Subject: Re: [PATCH v3 0/2] null_blk: stop using page->private
Message-Id: <179683643868.30840.17466833458831494115.b4-ty@b4>
Date: Wed, 09 Dec 2026 10:13:58 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Wed, 09 Dec 2026 08:59:06 -0800, Nilay Vaish wrote:
> null_blk records the index of each backing page in page->private. The
> index is only there to work around radix_tree_gang_lookup(), which
> returns entries without their indices.
> 
> Patch 1 converts the two page stores from radix trees to XArrays. Patch 2
> takes the index from the XArray iteration and stops storing it in the
> page. After the series null_blk does not touch page->private.
> 
> [...]

Applied, thanks!

[1/2] null_blk: convert the page stores to XArray
      commit: 738fb34042f28fa6b54ec42c21d5aca030828475
[2/2] null_blk: stop storing the page index in page->private
      commit: 5efde7da12992ad3b1196a9e850e0fba71fdfdda

Best regards,
-- 
Jens Axboe



