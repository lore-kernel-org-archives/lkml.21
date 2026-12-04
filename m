Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796368765;
	b=HB1PSVm9ozveVs3EBO2EKXNqWd7jzQCbcMVZlxqGYE3gDEIUhEph5SE7WtjBmZMggIMJ
	 JKmZScNgixfERq3i8v0LQLwoTiDxqdsGt8nytJ7LJeZTk0A3GD/J4YS3NWYiGDNwsD0sc
	 yY/cdjOjbRkV0/QzP2b58+u/h+calPBo+gRBtOx4e5CM+6ajYGoLX+scEgB3oJIp66POm
	 CgFrxQWAFxe3BhHOvrJggNSn2E0o5WhP2F5xnzHVdSSmqLYMLvQeD+Br+SucaQF0mwTlb
	 o3sw7RSkbMPkYRz66O+0k/G6m8NSXbFhXSWBCoPZjQdfOpDlC9fmzF/obHwHMl7eGUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368765;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=aE0lTcuvVzxMpDnmczJzSZxcjVvf4Jz0hwj8v9EWDFk=;
	b=eduEClMfWdlhUKITU1imCRuAYz/txmzlptBw98C12JmMN8pgdavZBLqEsHBgnzcsMWWf
	 m/yAWPGJrQ+nDV1307QW+/GKnd+iZdzE/Ug2rFzqIsuPUvYkrovCJ2d1+RYvvhLKMS5YW
	 3VuG8SXbGbGR5zp0jxjy36oFOxHEdc5Q0YuwTw1vS8VILCS7r6Xaa9LU8e7JD4S4pSbW7
	 5EqNmz6Jwb7ruBYsqmamVedqZbfHaSS2th6QxsAK0/9vn0L7nLt62xOTT5Psmaz1aaXLV
	 8Yc8E+tP1s7diby4eZlKYpomG8xu9AJKowoSbbk0cHXVYExuzzaXQuNezErUR91L6fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uI1vil8+;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 108EB606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 07:19:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 108EB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uI1vil8+
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8a06cc097c7so456454b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:19:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796368764; x=1796973564; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aE0lTcuvVzxMpDnmczJzSZxcjVvf4Jz0hwj8v9EWDFk=;
        b=uI1vil8+61yjV3WFUPbTBxV2WMFXcDfwlcBvzLDp2mYOGWF3pMyy9zU8hZJxY7qPqJ
         2UaNSmY3R+UltunYUS0DMyLJ8jyF41DfO5T+xKa8xQPUQ0Fs8rRgXlBCrdcyq+c3VqNA
         iK40aTReJXyl7go0ThoMKzdTE22Hca1Qh6wozoTwsw2jj0M+6hfq+Yc8mfxqQ8JJKI5K
         /st6rrss3osghsTYXyTUaUtpMbIZnZQSD+qsityZqS3Vq4D+VABDCZxtWpUVUeShQ3gE
         UJX8APo+NnpRzo0DuM65mlKL+nz8+DtptsG66Uk2gSbziM+LKjY/DYZlyZLCdJgJhKxq
         ZYrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796368764; x=1796973564;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aE0lTcuvVzxMpDnmczJzSZxcjVvf4Jz0hwj8v9EWDFk=;
        b=pVReg7bOMUVs75UOXrFpvBH6kVcu4t33lGpfh6lZaP6yogIlQpUc8oeZHVeCpjoFR/
         svv0jSfvk53cy0v9e61YQq5RibcnUWlYFYm8Ba6RhWTTd728bgWIA0ZtVaTlrTbqf/SR
         4xycP796f8YEoumIwBFbtXYTn2SpnSngtMY6y71FHbSj8q+jzqqvDKR04xZ4FKJWFwwB
         H3GILOm3JEL7GKpyr/28WVSCjKiQB/ki9SlgG6+3iH+RNjcsV/jAMjJDK1dL/C5+h4MM
         bToZNDlvKMxWEh4XlRy5YiCzXa1YI4trYFDFnNuSlCc5B6ysyKoHFIS4xhsKKrhkmQcJ
         CW5g==
X-Forwarded-Encrypted: i=1; AL+hErEQsvHl5peA9hEbfM5dU9TrRep9MnRkIEV4Fs/KgMrOAVUDMWX9LS/UMtVq3CcSaBKE30nSpoe9XGLg91w=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mepqeqo7J0eZPHtlykADrjMafB2kV3tU0WXUtC1yB8sz5if0y
	VEtyy+ZPi36bG5Fds9ZtDkWH8ghfnJI6nhxrYuRhwHA6MAC5fNfIMfc8
X-Gm-Gg: AZFdTZds3HnvRj/TwI7m565hHRHIovMn/z3sq6oKFaDSMKZf79asKAItwZ+VruVrU38
	4yOpDcgRXxZLS3sDQFafvl7kS3eMFlthJbeE7KY0LCtznCq8pH1OKQNqM0JGxd7Piz/6HJNDgE0
	hGmrlbXUeaICHhZNhS4A97YJhb3vEymyyy6JPWa34BXbiXXqPXyuupv68pHRBAZpexa17o4qti9
	PAZtMsTFqHk1X7J3cQdRt7Gsw9WU+2vtGirroSeqquYbF3D4jZVLUGM7UO5Tf/v7SHEgDnZT6Qg
	9a64EbDBbho2lwZRyDTeS5/XlFoRznXUllgTju+Ss59dwNLF0W94t5vX4gEsJ5djm6MmseUC5Bp
	bHMBwYiuC40Wizhdem0Fy/6C8nyCzCTQt/HXf3lkWfvY6RXMl74Wq3SUgzBhPMRQ6uyGfuNVRhz
	JY0gmt5PhaGXHasIACiHn3yFgL/uYdAJLaoBVyYYYGbjoyAyDe6GrUyj2H0M37Kx+7c1rOm22R7
	LttregD8i2ypB0M1v1yWvaksPc0jw1yj16d3Jn9UtT7/I36bOd7vlHYPtYvP4IghtT8BVDyjOyO
	hJtoX2Xk5CawQevdlauC6Po2AkD9mNxY7GAdUCBjotowsDa6BSjcqVTlymO5
X-Received: by 2002:a05:6a00:148a:b0:8b5:c1f1:e947 with SMTP id d2e1a72fcca58-8de2dfede06mr1356000b3a.50.1796368764180;
        Thu, 03 Dec 2026 23:19:24 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.5])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13391da3sm908529b3a.43.2026.12.03.23.19.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 23:19:23 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Youngjun Park <youngjun.park@lge.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org,
	Johannes Weiner <hannes@cmpxchg.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yosry Ahmed <yosry.ahmed@linux.dev>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12 0/3] mm/swap: swap tier phase 1: priority as tier, per-cgroup via debugfs
Date: Fri,  4 Dec 2026 15:19:13 +0800
Message-ID: <179636774764.87499.10640834415902060703@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261202084826.2131931-1-youngjun.park@lge.com>
References: <20261202084826.2131931-1-youngjun.park@lge.com>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Youngjun,

> Interactive groups should get the fast tiers, and batch groups should be
> kept off them.

This would be useful for us. When batch jobs share a host with
latency-sensitive services, a burst of reclaim from a batch job can
consume fast swap space that a latency-sensitive service may need later.
A per-cgroup priority ceiling would let us keep batch swap on a slower
device and leave the fast tier available to those services.

Using the existing swap priorities for this makes sense to me. I'll
follow up on the individual patches with implementation comments.

Thanks,
Lian
