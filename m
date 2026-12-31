Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713121;
	b=N/h4W3dudWKYYcrYSiwyDlO6JWZNGc0CMhbXj6fY+25LU7KwrsQo58qSH+CrBnW0967s
	 DTLeaPxhKFZ3sWjGCToSQrnVCGwX+b435UyGmLCn84JkiBtJKHP5uM29nVzFurok24LpY
	 hDoNHO9zSOYEAKogOfC8Fe5kuUGul6pnONRLCNh3hd5esuyi4yiwRU3+P4NO1r+3r15sd
	 Zv9JLfM/D2Rhn2yOEqnkdhWuiWqh2K09dr0O6yQRvU84YPDxfj1Yi3cxeyxwW5xNVIFsy
	 ognL0ZXnKIOF/Apqt09WG5FxUsUMHVrX4pXOPuiIU3cwvtmXpVwk3xfJ4cj2Wlke2hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9bw9DYJo3WPv6nzIu9xupDLgKckOqeaWbXwt5kFWaJo=;
	b=z/xQ+2DGL6Jntvf7OS05t34wxvSv5y1yyt+r7+b2nVzCZDDXiaxWHuov5k005AKervmE
	 ocx/HH+1DgonA6NyefoI9sX5YsgHuBq1NCSHttkkVFCYiiI0kd8I1mzMLZ5n1l0UIMkjS
	 5kHFIak4AW83e+rs2ZgejVSKKhnaq6SbpXvjo//duPqrYJIb29krN7S8+vsQUxXOfj1Pb
	 03hESsz/zXY7rT0n44nNjCpj1Lzz1WjZYKAjgDPN8sEjL43kECA4sI7fHJbfsyxMeUr/q
	 ozWuvHJAjSza89dj+KUGVdArD5YbsnG3/r+4XXvCr7pXAIER58PiPvTvCgnphGxLG8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="SsGj0Sj/";
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6920606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6920606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=SsGj0Sj/
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so6710262a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798713120; x=1799317920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9bw9DYJo3WPv6nzIu9xupDLgKckOqeaWbXwt5kFWaJo=;
        b=SsGj0Sj/GpcTuhqI8u0ZjwRIbL8c5sRrVn5IwA4d1qXTQvTi4+JRL/xbezWHewouwb
         qS1MFQHAmh/WESCjjWplYjFACPm7pbnnJxA5Y4o2XBT9HnjK/2HwGw8V3+qMace3thM8
         XVEv6eOy+jOPPoaMWL5IldGbiXNXqc94DrTUClUOKN0/R4QqgROSByKUkMci+uIp705e
         cqgJDUhGofJsXRWt5f8A9ibKAr3ma3MQS2lnq3Dp7JzVsTibMV1nEvE+5Z6v6eVIs7lx
         ZY8y5IbGLE7msJhwCzHwiy5WSSOjSz0sjx3l1CsECWDO9D7lWR5lVOc47eT3Y79jq1Gr
         wdEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713120; x=1799317920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9bw9DYJo3WPv6nzIu9xupDLgKckOqeaWbXwt5kFWaJo=;
        b=Sl4kFej5ZurZTlEBqT2a3ZSplAyiKi724qUno3lYygtw2ZLy9K422EpYs08/PoN11m
         uT0oYC5M3QUIWoI4Iwv0GkjZ3JF7i6qpJkz27UHoxFQyWO/wMEnzY9dUOgJJbw/jWMLZ
         0Epl4T+szbWeuOKuCEju+q5Obj+EcqE2+q2Magawy+cCBJdSleLKlWXG4RaazLq/IN31
         jfROyuUN5a4PcmrSIHDVDS4e/nii2c3eQV3Pjy5IrrKt1+xnM85g5pQ7rtcWg7mmkwCG
         xoBqtH6828JYgGpE7HRTjX9xSdl2E4QQvuS9Px0jGDBovb8/sydSNS3OXCNBvJpypYKB
         77Bg==
X-Forwarded-Encrypted: i=1; AL+hErHe1aBaTwOjjSqBlwlVwxD5H462mTbqv5T8FHmY7JlasDNYsRDfq1ze9MMgMgzoxF33t0fzhPLZVDF4T4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHue8MTXalW9CJMFlKTbTC1jzmGg3iJ/FZqI8mWloGzyOJlh+B
	3xDCx2BuoVwByWWVHbP3kADMRvDoJ0u5OYtP5Fxjid6A6I7NtDaQcpwLqkoaKRjKA8l58SpClBv
	w5R5thJs=
X-Gm-Gg: AZFdTZcs41DfmKJILyf5pMivZrF8axApWbenb3K9uu5Phu3GrZeOgeYlZv97g9tvSOJ
	Rs2rXQn1n9NeYHTbRZU5C5vDaND8Lp37KGRzVMupuOl+3HCiTVPHqwRMd5MdNioMwjN7SV4O0i5
	5alR9ypnRL0jV8MrG+Jlge+P6vDle67PFLJ3P8CX3cFthy+BipDNzL8fYcIYrYCvfL32I/GUbbL
	7LQEGBPRD+fcAgNmwie6cHw9YsfbOHWjr2ubzkLEx2kcE6GHdnYcOPMw0+VoEcO0RBi+lmYGbTW
	y85H1NEJKg0n/xKEOF+Vz/QRl3kZ0tjtdRy8Cq7SCW6ykizIYEYaDTHRSu1ztQdq11W5+JuT1QL
	aA9yxra8XU1hoUwMrXfVXPJuqbfOMG73NMO9nCvEGUP3Hb7gLclNLDVyfujM3Zz7BmOGgK9nZCN
	NEvz8Vrv4DFWU+xYmFnzzo9Vf7UFJwm4aYpKwmnZXi6v4ctB68Ugdpd6Gdbs9ZmCwRQ3C3fGqtl
	6k4kXDAZnsfSUQZLa1Eed4eWJLiyLLeDARmQ/Kw6BectLWVyTaU0qVolhgF0kzejPRHPbD7SbKx
	lr32jHJxAkRpcqnOuNs7tz1T9DLXX7AFBXWLTCb5oq+oiQGMHpbMkNz0
X-Received: by 2002:a17:90b:394b:b0:3b9:48ed:e89e with SMTP id 98e67ed59e1d1-3bbbb7c79b2mr23028595a91.43.1798713119977;
        Thu, 31 Dec 2026 02:31:59 -0800 (PST)
Received: from localhost ([116.132.239.106])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc95d30c93sm20916543a91.12.2026.12.31.02.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:31:59 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: vlad@drpetric.com
Cc: linux-ext4@vger.kernel.org,
	tytso@mit.edu,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	yi.zhang@huawei.com,
	ojaswin@linux.ibm.com,
	linux-kernel@vger.kernel.org
Subject: Re: ext4: silent zero pages in files written near ENOSPC (7.3.10, delalloc + dioread_nolock)
Date: Thu, 31 Dec 2026 18:31:56 +0800
Message-Id: <20261231103156.2993071-1-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <CAJuH0wCpN=QLvc-XeCst4ZKXCug0YWRMdvNxs+nttQnoT3P-BA@mail.gmail.com>
References: <CAJuH0wCpN=QLvc-XeCst4ZKXCug0YWRMdvNxs+nttQnoT3P-BA@mail.gmail.com>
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

Hi Vlad,

Thanks for the clear report and reproducer.

I reproduced this on v7.4-rc7 and traced it to two issues:
1. ext4_convert_unwritten_extents_endio() falls back to zeroing
   surrounding blocks on split failure, silently overwriting live data
   written by an adjacent io_end and marking the whole extent written.
2. Uncommitted freed blocks (s_mb_free_pending) are counted in
   s_freeclusters_counter immediately, allowing regular data and
   non-reserved allocations to drain the buddy bitmaps below
   s_resv_clusters and trigger transient -ENOSPC during end-IO extent
   splits.

I just sent a 2-patch series to fix both issues:
  https://lore.kernel.org/linux-ext4/20261231102756.2988662-1-sunjunchao@bytedance.com/

With both patches applied, your reproducer passes 25/25 rounds cleanly
with no dmesg errors. Please feel free to test if you have a chance.

Thanks,
Julian
