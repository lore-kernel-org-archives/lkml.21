Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796011811;
	b=B9sht3iOKpghPYYXIUWwH6pNAzpKYOdiQeAinm/V5SLEoYn1oN6DvGrJNTwoYGBS1GZo
	 npd0nYa4b541zkOM5/xXzdDwBUA6yu3pNGgOwtE8q3JPhkRsPWduMBd4Y20zEVEHYL6va
	 A5qjvsx7PvivGdbkVYkEDAnsXvl9RH/WIn1eUHp+/NVlxU/d2fgyQlhfcg5LxVT3qOuEM
	 2+azUc43voyjtWQ55D45JPZ2pIqs/9B+OCcEPE2TjQaaF4OLVw5TIvmarYQd1kqHD9H64
	 l4uXBrcuJ4/hzo2s3PZuAQaiehuOlo+zn8zkfdVs3jK7DExZewtcj6Hed6BXcoCqBlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796011811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kgy5KsEnRCpGPfi/oYp4I5CLDu7ORUTF+vEEZ3+0Ncg=;
	b=bzatOd8AsYTYi/u765LRWHsPGSNHksnwja74hAczfoB+5fr2BoQPCYuQFWPGhNE1lARv
	 gOZqdFae88+crzNJMCC86jh45Wrn1j0EXmyuBjia2OLZvZUXD1qVpNppiwEn+boLl5cfx
	 Rs0Lc4GRLWAfPNGD8H63fgEndtRtr5y83kZoQ1pJTgQugMZCJ43/sLTkaQSUR8X9zUJ6l
	 HbqvLWegEpa0W9OYs0aP1Vzr/pTfkVguteHh6bzUScPMjaev582T98yR9IN6YgvRmRB9Y
	 T08wJsQ8gd6hMffsNqSSFcxjWogc6cLYBEvh9eKZ0+NgxBxpXGUWI4/ojPDVQHCujMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EQ+XCzi+;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E51B606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E51B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EQ+XCzi+
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55c4e670fc6so74768721cf.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 20:10:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796011804; x=1796616604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kgy5KsEnRCpGPfi/oYp4I5CLDu7ORUTF+vEEZ3+0Ncg=;
        b=EQ+XCzi+rLEXomduIgO5OSycBpkg8TXkvrlM9E1uWnK8cXEAOcXPuJv8ipz8U1DLRU
         VZ6wu6kl7AayubKc14rX1i3/Ngmg6k5AvWy5wRu8O+uANgOkoRbuDRP5F5G68LdeXfJf
         jIWqYd5as/YGpivA2bE5snEP6tqQB2ODTyfNx/pZJkXzIs/gRZO15xhhEsvZHvnBwjyv
         uK0OjujmriqEJCbC3qYyjHHxqxP3wJw2JqQaMHsnqy3FrUDpxBQL8y7kQHaP/doFZGbl
         ctt8hLilWaeHm7QPXWXzYLhRDO7ZUR/Tc+fao85tsfwsbZNmkfq53WprxAM8QcTl38fY
         yTsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796011804; x=1796616604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kgy5KsEnRCpGPfi/oYp4I5CLDu7ORUTF+vEEZ3+0Ncg=;
        b=BoExxTs7mAgV8xlgP/O1q/5Rpz2JnXhGhPCtdIBMjphYrqGOA3ggcPP3t7Z30pIeQn
         T5rypYli2CwrWhYlMjUbAfZ/HGh1AZsExgAHZCypHlGpTgKfTRO1ixQk01I36rlrjfVQ
         QmbUbol8cmCsyhh68WZQS9c2swBLpqy3HTY44ycCfe18qaUAZbfrvPmCA9hnVxbRAb8W
         1Ew7WkXUknoLGMkkXwHos8/0nFOieDyMEnjfAZpV8lwRCiHtDGJbG+Ak7GUA+dPuTVWj
         Y8OYzFmpQll/NzXR7XsvDEO2+SCjs+xuP+BKfxxi/NkFFxverJB83fdyNHceOg1bekqm
         h2fA==
X-Forwarded-Encrypted: i=1; AL+hErHkS8ixOPzclv4gZEVmJ6kvcqK6EtNPWFBB2OP2euhk9fBCpVch9Fk9VEW1JxEPcwH4+GZgKGtzAxMxD3Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KYjrBE93Ooa0NEILSFfyuryc1dGi9vC3mTjmW4t4ZMInfEQyp
	ld8QjIKrtgH0glANspj+eZ/f+/omi0roNstbilukMhU90SpO/SUMHOsm6D+kh8IySqI=
X-Gm-Gg: AZFdTZdYiX8DHiRpwxdL1AY0RQp8bqfDQowLazlagDyR02Lo/KIuWQLt6OzsCz2qI5e
	rq4nsZh7+L5p0vBCxaMBDgeb0HUBPkUnme8IDwAd2Sm+yZQB9v4kSlgmBAzsb/wDbX9Ha53nI86
	uqIiJAptHY9Y9338iVvJAJCC8ZKF25ZUr4+PZ+yYtXuD5GZG/UywDlVJJTM62RwMGUbKXQJYhS9
	L6FVzkr1OmX5fphKVnO10VfrHk2ANLJh/bOpd8w1oEYqYsMTS2NeDe0Wd+lcUESWS2CE+rdTVir
	1xGH8AB6MZIUvy9EjG2xHtsmXxGy6GMC0AwRW12EyY4fqqZ7oVMYarGmE1Q/srdXfMLcT9bX9Xb
	BW2mJHldLFaKgm9abkNpuq4UvXNkuT9R+Y/Qf+v3I6c4zQj6Kp66xBtwn9pVefZQSeTSxQNTDhR
	ojXA/AkZ7b6BUlYYgkXYiHr+jvfBcrvByyw8JHJRnYEVp8tWr8g/Yp5sO93FT+Xp0PSA6JmTAyB
	bxSh5Pd0mt92PzgFhUxK/etiVv9WNKeUWb32ioUA815EbGYluqCMMvSXKb66mtynHd+rTyHdgIA
	Z5F2KyTY21m/P2DI0U0W73e4pF02/mhw9too0RLzhy/7i4LJH19Rvk/00zYW1YOWHy/CKA2j7aY
	L8kU=
X-Received: by 2002:ac8:5d08:0:b0:55b:9d8d:f299 with SMTP id d75a77b69052e-55d769e8964mr622347081cf.21.1796011804473;
        Sun, 29 Nov 2026 20:10:04 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:c430:30ff:570a:a90e])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7c654585sm265881001cf.5.2026.11.29.20.10.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 20:10:04 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Zhu Yanjun <yanjun.zhu@linux.dev>,
	Zhu Yanjun <zyjzyj2000@gmail.com>
Cc: Li Zhijian <lizhijian@fujitsu.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH rdma-rc] RDMA/rxe: Bound MR copy and flush chunks to MR pages
Date: Sun, 29 Nov 2026 23:10:03 -0500
Message-ID: <20261130041003.16909-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <87a40abe-30e3-414c-ac13-ed166c91239d@linux.dev>
References: <20261128140840.59003-1-bugs@stellman-greene.com> <cc328545-3721-45c9-bcca-fa4d851bc6c6@linux.dev> <20261129001904.79077-1-bugs@stellman-greene.com> <77aba02e-64a7-4987-80f8-46c5301ac106@linux.dev> <20261129135306.80838-1-bugs@stellman-greene.com> <87a40abe-30e3-414c-ac13-ed166c91239d@linux.dev>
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

On Sun, Nov 29, 2026 at 11:16:37AM -0800, Zhu Yanjun wrote:
> Can you find anywhere else where mr->ibmr.page_size is assigned a
> different value?

Yes. ib_map_mr_sg() in drivers/infiniband/core/verbs.c sets the
ib_mr's page_size to its caller's page_size argument before it calls
the driver's map_mr_sg. For rxe that's mr->ibmr.page_size, and
rxe_map_mr_sg() reads it back with mr_page_size(). rxe_map_mr_sg()
accepts a page size smaller than PAGE_SIZE when PAGE_SIZE is a
multiple of it.

One in-tree caller that passes 4 KiB is nvme_rdma_map_sg_fr() in
drivers/nvme/host/rdma.c, which calls ib_map_mr_sg(..., SZ_4K). On a
64 KiB-page kernel that's a fast-reg MR with 4 KiB MR pages.

This is from reading current mainline. I haven't run NVMe over RDMA
on rxe; in my tests the 4 KiB MR page size was set by the test-only
hook.
