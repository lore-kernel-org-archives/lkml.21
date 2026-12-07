Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606530;
	b=mZIsd2IfyHw/z23fnPSLhYZv3S/uFi1m2lWtUOsSKKZczhwJr3uo5pcyoU37Yd2x4GDE
	 CWha621GnDwjqPSDH2ITT5o7qCSYE+vBz8O4v9DjVVg2mR/lBtGsdS5ZyJ9lGxaYrJwUd
	 5B2uMkBzN8YtDzMkgqtaWH5mShhGfm0Jxels6B40BkmfZ/PyIIXewJWd64C7kZBDypuY5
	 sT88qyohoReB+ggh0Y8j7Et+uEpmT/DvQUwii1ZbMI1l2ydcMvbxSHxUkE+qm9ZG9mVvx
	 wHEDI3hwygH3d+E/cPK4nya59S7RX/OXGJaSqt1S/XBLTFPsfJkLhPUiEXh9iPP6Jgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+XMcLGniIokhS5GTgsast5LMUrzdDNXsgBzExzYACY0=;
	b=KRNkN9wguN2CCGk+qyzrr1H4lVumI9ExqinbCxEk8DskgAgypjNran4IR/mZIoWWBYqx
	 tugYii6jrUwlJVB7jnhJWOJvuKgZj3G8vJ+ABviGolOnGKsBUI5kKnIHaoHZtHdvUNTBN
	 ezbDKpZaCBBusvPhmV7WUc3tMX1Kke6/byeorm5ZJkFRxr/jBPhJ3GVKSIM+EBk/s8fG1
	 EmBNVwMsIUW1iqABWKLPicMaxQdIAEx2DnagXR7ZGLMCGRrfxdw+Jb2J92kVw5mA0OMQO
	 W/BrQ4kqUovINDYtfA5seM0SK0ktz2N3xyT0L62JkWhBbfkNjWyZ6Eir5vDb+X6hdYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpA28bSl;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BD5606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 01:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35BD5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpA28bSl
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b2382bf051so1328147b3a.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 17:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796606529; x=1797211329; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+XMcLGniIokhS5GTgsast5LMUrzdDNXsgBzExzYACY0=;
        b=dpA28bSlMlFpih3csvuENVRBhfUfVVP4t0bUKkb8UvbWbN0xhparHo7BmvN2Xr6QsI
         GZ1Es/VL4nSSEsy+vvxCRC6qQhvKaw2JOizVMRpqCDPxgemtpFTFXv5lKHqSDnCa/Yv+
         /pfWIPMAJ2atj+Fek3vk9Hxg1rJNbex3xk9bFh7zmR81sZVaiJUuYnYr9+lhNNJ4XbaD
         gA8ki7OfsGTJJyUGH/4Kt5MFzNqyW9fOrK4WgZcG4xA+r/oaKUs3DEMgt8Py4RbYl04O
         9os8Eed4tf1ENkoVZn+yJQyVHs6R3ibFpUGLZq9nYGoZKfQlH5oEQxBz+1h1Tb7LbK9S
         T6iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796606529; x=1797211329;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+XMcLGniIokhS5GTgsast5LMUrzdDNXsgBzExzYACY0=;
        b=xxJ2gCAJoWUhG672QBVDyURDd3UxyDcSGOZe2AIozaXhnoDD+YuAjgoMyV9uGSC84F
         A5QeysXlspqVYgfeBbYp6pSxayfi8vrBmvTpqRcohMLEhGxiZkmdUHpwfuCOQdggI+W2
         +NyUYdy9mz7saZU2zONXQeZGrOLk/l9LDqcUwLJ2/dtkHZZxAlvxkMc3ZPkIQARdkGjg
         4FnZzaO9X4f/0MEzdNYg/FbRVUWmDTJJZPkZfYVYUORYHsPznLo+GE00xnFTD1rpc6xR
         Nbpq5MEJyOEJ/7XrA8HaLRSAZCTgwrACkaEOZ3tF9N4wTHPDfd2tN2Dl3AYCCoAOABeF
         U5SA==
X-Forwarded-Encrypted: i=1; AL+hErEXBt3XkM/sHKMAMB5MPJIJ7tXeG0pV/EkLXkOfCy0ldxW8hehJRaXLQpTtHOl0pea7F/XrAN+cDX6E9PM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYWUZ8+4A1PlKHCwfCP4uFve0fY7HVvXVHXfryAQ8NN/Matx3Q
	vF7XmgLYsC9rXlmIz6BmriGUfhvTltjaXDyr/1QpgqiPjjlv632EF/gx
X-Gm-Gg: AZFdTZeomzmmA2aBQ4UKUqH+1dN6PZtrTIWltJ+Ka1WblPPNsFazwUDbKqdO+K/kCt7
	sNSimJTpa5NWNo6mS6Der05gWH1CIklDN+UXsTRKIK3tSDuPtX4VN2+SF4O2aITcptFbwk/Vmwr
	wyWcSisjPNgWeDSCQgZoKe4TXp7yfgO5qFw8EAnq0GDhEkkrGFEr/r0gm93cKgQtZ2BPR4uUVCa
	f5l4UX8Ul4EiBdkeXJo7eguEEqjF/+POLg3iMCoGFCAPYlwCfYG8mhiQuwum6YcEqC9Sps9+y1E
	BmmWjQRD1rs8WLCFoDq7mUSryLTzATaBYMoWIpFy3Hl1aBVB0Tkvx5QGtYmR2M1mFH2gVgjjprS
	pyQGeY3enyzrKc1AnLwUbiLeI12haCQoCml3FFO/FUzdTGij0MOgZc8y422FpPRbT8J+zXznqGF
	l4xgwJEKKOJQZq/bm2RWTCchlLHKMxPg7OINWJa6U9hEprZKMiFnR2QfY7xaz57JGU3VznDwgl+
	KKdqWV1vx8bEbgQi4Q3LCv+PpCySES2QF5B0kRwSTwjxJkCAtxiJYCnVXIGfAHYLOpH86764KOT
	+TaE1Ge2y44BeXAtp1QAea1nIB3C+LRmJHZE9ppk5LYTyHPhOHq1rhAorpMOnYXx
X-Received: by 2002:a17:90b:2804:b0:3b4:1877:8d35 with SMTP id 98e67ed59e1d1-3b5e063d909mr8551158a91.52.1796606528975;
        Sun, 06 Dec 2026 17:22:08 -0800 (PST)
Received: from DaejunLaptop.localdomain ([98.98.232.245])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc16c86sm14345285a91.4.2026.12.06.17.22.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:22:08 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Christoph Hellwig <hch@lst.de>
Cc: daejun7.park@samsung.com, Carlos Maiolino <cem@kernel.org>,
 linux-xfs@vger.kernel.org, Dave Chinner <dgc@kernel.org>,
 "Darrick J. Wong" <djwong@kernel.org>, Amir Goldstein <amir73il@gmail.com>,
 Brian Foster <bfoster@redhat.com>, Pankaj Raghav <pankaj.raghav@linux.dev>,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v3] xfs: skip the fsync flush when a later flush has completed
In-Reply-To: <20261204084516.GA19163@lst.de>
References: <20261126-xfs-fsync-flush-seq-v3-1-830f5dd79fae@samsung.com>
 <20261130125841.GB27971@lst.de> <20261204072352.4356-1-pdaejun@gmail.com>
 <20261204084516.GA19163@lst.de>
Date: Mon, 07 Dec 2026 10:22:03 +0900
Message-ID: <179660652311.4447.4478686023544145945@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

On Fri, Dec 04, 2026 at 09:45:16AM +0100, Christoph Hellwig wrote:
> Are these tests on really small file systems, or using a VM with very
> few CPUs?  Because I haven't really seen 64MiB log in real life for a
> long time.  Including these numbers as a worst case might be ok, but
> I don't think they are realistic in practice.

Mostly the small file system. It is an 80 GiB partition, and mkfs.xfs
gives that a 64 MiB log. The VM has 8 vCPUs, but even with 32 the log
would only be 98 MiB. So yes, I agree the 64 MiB numbers are more of a
worst case than what people actually run.

To get closer to a real setup, I reran dbench on the same partition
with what mkfs.xfs 7.1.1 picks for a 2 TiB SSD on a 32-CPU box (32 AGs,
1 GiB log), in a VM with 32 vCPUs. There v4 (v3 plus the write cache
gate) is 2-4x faster than base from 128 to 1024 clients, and its median
max latency stays at 1.3 s or below.

I'll lead with those numbers in v4 and keep the 64 MiB ones as the
worst case.

Best regards,
Daejun
