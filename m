Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810298;
	b=S/wKkgP/15SBchWYNUBuVJLlFaqvXOTmR9kmjbSfFzkpJcMVGfkhpsIioUf+yqMPstVd
	 Fq14vCIejPqGHhRBKQUdVJngFxmQRB51Fflte5QlIPL9orx4ftgBIGI8IYh6dYq6pPV6j
	 hRYts3PwjzQ4f+/jOzhwEamalulrV92woILYln37ydQZC4z1nrwIL/OCrL3wBECw2Wr7d
	 Tvw2co0ZHSv1MV7hUMaL3ImLB6NEvDZ15xyFY6flIU5DqmsDhQGgt16i/eprcAxsxbI1k
	 Gw2kqrqrK9xyUCMgSOLcyXOf8YSkWKhdFG1KSxX1tOMFs/UebR+jJmR+pjCbKJPhyqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jgh6lhYVjdeagYC0uNcT4uhKpWwYrwpM7gSP/UDdW+A=;
	b=X90dWq0n0MkrHNen1+/RaJPnaIo6x/CDfXI741P8JXAuYMhnEQd54fzDnYGxPNceIKdL
	 MdURVkSepZihI9+SxLn2GXM0RNC+zYO1yxJZVq8MTUkH4yBsnQexKBgAJw+1qi2PjZ+hp
	 dYAsVLL3aCUmxHqq5Gr9ybIZsXv17Ozk9y5aejvLmRY8EqYtds8uWUa3kxsNy3XpmaK07
	 hRHtT393hPlMHbo1pg3HMkzL6EEg8mjCQPJnNu4iQnZAZeDU913bOmw0zPOlZUgHmD+RU
	 JJ4B7DKdfH/MNkU5zYHe7Cfoz6wfMs/TtJQCW0RLt2BOIsz8FUAeFHHMv3ckidBWBcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RX+L89pH;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 343F3606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 13:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 343F3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RX+L89pH
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f71330bc20so74853855ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 05:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810297; x=1799415097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jgh6lhYVjdeagYC0uNcT4uhKpWwYrwpM7gSP/UDdW+A=;
        b=RX+L89pHRrun9MsPpPQsWa2Aa/dW92lHxcDt98/8VTGc7nKYLBpy3eM4nZ2znBmI8h
         0C47XbrF3Ma0ZlkJ0jFgZg5wdIAdnwaeKPICvrsn2RSkyh3ZZQX2TBtzd9cmZSCS/FuM
         rWLGPSXpWOt3U1HQW14ZT7OaDy7QKbF4r7XR9To1EogHNaj6M/1WsXj39I2/HK3w8Wy+
         +9H1qTWqahfkyiQUkyfhUepEQC4kzETG48CV+65O0k+rY8wTvZyQeM80CVIb0cyyHdPQ
         3zVzVeYzd2v7wzrt9YgflBXEkZ8iqtz6pl9rWdc3sALUkkixWj//yVabd2vXP9QsnHOr
         r4bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810297; x=1799415097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jgh6lhYVjdeagYC0uNcT4uhKpWwYrwpM7gSP/UDdW+A=;
        b=0KngHcRwOqeYCy997NDHGVdioos52HMOVTsw0Et2JIMdU26s+bxx26bNGH1bf6R3xG
         Duyb5isfRqrtbHLXu5YywBxzrA5XHzjgb3Urs2wUGc32cJDt1pltK0NNEQkmyQAwpXOX
         z3WtVyVLhQPayBhQLPN798iNyjpfyDHlZWu7iG8JmETNz2jxmPXU51QJBo2QXQJ+GV9p
         gp3eFSsyuCDZ3rE5lJfCH97Q4szfDTmbyWxAiRS7HXyut0pz2ERMI/uJQflnn+2EvoeQ
         X+883ATabi4BcdywpETCbYyERSxsnuaNZwBDnNh41WLQ3UrWpgsSmQPA8IpbOzaIffr2
         +6rg==
X-Forwarded-Encrypted: i=1; AL+hErHDbA8X0Yz00iYV2Rsu86i0co4ILjsuSsiaVZTMv0kqTJ0AAAtw1z5N3YG8+LVkAQhKe8aqTdOk7w+g41U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHi68Ux1c5B3YRqU3VEocnJhG35l4PGJpG3hgxzeAymBj2JGwja
	H5FjcuQlMA00qH0jqGQKhy5VFEwD9g2p0dJ+ItYJGQVfOsVULsXSSm8c
X-Gm-Gg: AZFdTZf7y2vGcvYASi36zXqgDFQ6fmqNjnPKbc1cd7CfA/Kpg430tlUt+OLYpN3Gv6B
	ShEnywuzS90WYitLfZQfksERqKJfd0lc32JQ73qth6vXEg+K3vyCxqfGWQyCDEIkn9BwVRLYro8
	Db4aUcyUfzN2p/VHXK5NNgxdqWayC43ZDAaFKYgfAgScOHMy2hajUC5Db5+4fORCW9B7B5nsJBG
	gZ9aT5RRm4EInyfNpb17PhiVSjKvlEWawth+WqMmsy4olc1sckrtwZt0vilIAM4NVag7+qXesej
	ZhR+qw9L9Cfd7xyvs8extcKzHigb33QxDTouWfqkpisj5+XcC4k2dFvoHJyL0Ke0aLXfowz9kMC
	Ib+stU5DOHPAbW3iiSdeb9cyPDjgkdfa1zLc5XbEZqIp+wf1UJuJF5NfsgHVeMya+xWmNNfSmmE
	a4HvQQ4vkMbsSfGMOx/cnCvrhXn0ZX8ot+FScWvIPmxIpOgvrYkh4Uss/ofIs8A71AVo99fi8ag
	BlmKU1JHFTUg3D6rnieqhF0wWj+PhldadWdRQICPx5E5TxSJM7ElGXBFGVe6sO25ngRt5Cc4FeZ
	vpEz8BpR679AltivoAb6AG1suBEsXwd8suTwJ+45eQ8kdkejQW3EbFxcR9Kr
X-Received: by 2002:a17:903:1a6f:b0:2f7:159e:1b95 with SMTP id d9443c01a7336-2f77233b3fdmr308422355ad.26.1798810297433;
        Fri, 01 Jan 2027 05:31:37 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7fcc0bb6esm130939995ad.4.2027.01.01.05.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:31:37 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Catalin Marinas <catalin.marinas@arm.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Weilin Tong <tongweilin@linux.alibaba.com>,
	Keqin Zhang <2024302183046@whu.edu.cn>,
	Breno Leitao <leitao@debian.org>,
	David Hildenbrand <david@kernel.org>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH 4/5] mm: kmemleak: stop the scan thread with scan_mutex held
Date: Fri,  1 Jan 2027 13:31:31 +0000
Message-ID: <20270101133131.749660-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222161059.2390225-5-catalin.marinas@arm.com>
References: <20261222161059.2390225-1-catalin.marinas@arm.com> <20261222161059.2390225-5-catalin.marinas@arm.com>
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

On Tue, Dec 22, 2026 at 04:10:55PM +0000, Catalin Marinas wrote:
> A "scan=on" or
> "scan=N" write that passed its kmemleak_enabled check before the disable
> can also start a new thread after the old one has been stopped

Reproduced this case and confirmed the fix. Tested on arm64 QEMU with
KASAN_SW_TAGS and lockdep, on the mm-new commits, before (216bb802c3d7)
and after (902e31654).

The window is narrow, so both kernels had two test-only msleep(5000)
calls: before start_scan_thread() in the "scan=on" branch, and after
kthread_stop() in stop_scan_thread(). A module then registers one object twice with
kmemleak_alloc(), so that kmemleak disables itself from outside
scan_mutex:

  before  a new scan thread starts after "detector disabled" and stays
  after   no scan thread left

"echo off" with concurrent readers and writers gave no splats or lockdep
reports.

"echo off" alone does not reach this case, as the writer checks
kmemleak_enabled under scan_mutex. It needs a disable from an error
path.

Not covered: the double kthread_stop() case and kmemleak_late_init().

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
