Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676775;
	b=rNAx7LPbVXwuiG62SY9hvFtBg3FWvmokUS+U7PCvcfahciBKlGN9wh9ic8DwaLv+r0/g
	 hCH0T4rnjWcvZjy7QI6WNTHc+gs7NqWqzizFbu/xxyRe6aCXgwNHlgK897X3UloyLIpIW
	 IJeeXN4Hms2gbwlCDbH9muWpmUGEdXzwOFjK5gql+SrzTkvoF10mtrPyQ+qQcOplfJlj8
	 TDL3ucdm9oZ7pmqzewhMPad68VTvi9T8Bs7J8dHzbnla9xRpHnBgd0iRUyIiGsgZDPliO
	 b0hDxebfDOhqkxGz1IZzJSnwpg3DyM7og8BoPgyJSah//XYreeISN7oWwFeCrL80Wqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RbslyladbL8/KNWRWDVN+Gszxqq9yf9QHVExq0S6mKE=;
	b=n9QbCAPunIQ0b+f/GdC4HhknzxxBAOR0u/xo8CB8VNOz7kpu/kxZPNzA8odSNnBzvkWt
	 EQsjzQvMIIGFWwekl32ZZQt/LGTBYzj83fdZQA6weH0gBxWWcEiVCMvo/vDUxBkrIvvBh
	 f5/tFGSEbUpImgEx5V8fjKap3pLplKQ0fCTpwyWMHWJBYYE2LcFWWvXujDfPVcyHlFJXt
	 qAiN+XmogsbIVtbRZ1Ha9QRnfIV1nXI3GOzAG3IneYCx+s+fckgKdgo1ix+dev886w4wC
	 F88ZUtHX1s2lkzE+De870zPXtouL3Adx9knsTKf+kFLfc8WXax+SpJ4W88OUDobljxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eSn67lT3;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB97A606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB97A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eSn67lT3
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so1881350b3a.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:39:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676774; x=1798281574; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RbslyladbL8/KNWRWDVN+Gszxqq9yf9QHVExq0S6mKE=;
        b=eSn67lT3oBpzMV4zZVNJPl3haFrPSKkQhI9LPMh3JgFFe4oZ1JgQlraxe/mw2vGrgN
         ywxuJNUwO+cO7prpYbOplvqIrOMdcAiSa/xe4pL1DpnCSDV9rUTfPKe7LWOEvwf4uOGI
         /Qy2mqHc2oP/Aj0Mt3LeWq3LbIzogpLwKOe4UqlaAqFEHMpeVmDWvGfWfYMiek7B8OCQ
         S64ZssEqzwf7uzmJLrqAy3JamlYqCorQM6yG5L9dFcxC7SwL1xHyQiJX9RK6rXBEhh4x
         EvQ9yngdGXha/wpd4ZRxpiA35MXj/BltCzzE+G4yebahmj8fjZX3kOFdjUs0M0lMyBJu
         Kpag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676774; x=1798281574;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RbslyladbL8/KNWRWDVN+Gszxqq9yf9QHVExq0S6mKE=;
        b=sjOvu6GT/e0cv8Fb+xltVu+E8HkcNdtJdsmcGR0E/I8smT2+msZ9KcAlZqQTJ7Yl+h
         5H/DSUl/SZS0/hen1FydqearQfUky5aoEz7IEXjx1QC0c39R7+CZQs9Qr7zb+/ingm8A
         3ik442+5f4oYmN2ZQ2+0DLmWTRrMjGjotA2UQCXRXM7PLFDKDwQhaElDl4GFx6LsFNcl
         VBVWpbSFx/nIkLhkHwWac0u0XBRRxVvnLbj/+Z8NS7oru/hfEYgGEWAXq5MOywGYRpcU
         i3H8r2InZOEFB/QKWBEpJWISZW6k5iDGHRL5wfsX3VAtJxEN9zzYW25cTs3+7/UY0pBi
         rWnA==
X-Forwarded-Encrypted: i=1; AL+hErH8052tPRHS4IV++9PZWmclo97G/r6W01AAv17OlyK52dDMEaEW3tLsfzHxzRjrgNZOZzWH4AmFGEZh1AU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHeXNJao09VokaR0yTBuqeMrRCDVoUNxbM3PjoAgx+tBSt0lrF
	gE/Zy0RuRdGSeQs2R+u53gTtKnUnjCnDsVzUhkEbbmZHjQdb3nret77k
X-Gm-Gg: AZFdTZcrM1rpPeVqZizY4CXvOnwtYW0pPH9ieJUGpINx0TPJhVZ075szRlmidUeslAy
	oKubaIcquV1Li14t9jGbuWB7msn4ZSV9opmouejcQRf1BCMNGPrvnMXBjwLt3BngnFDKiEoZtSN
	Ba+1OEJS0XPqYHrcxuuYi3cyLueUQ/kPAAYnqyhU75QkcJIqJaOwxAvP0bVsXQIYoh8RQrofT4w
	6brrb3MdsgfFbfMNv9DAeRbTutA7HK4RMwoYDbAFS1MHXN7xhs06UCX0Uw1hWkrDE2KaDp/BcXc
	VINmGIoesmkvouqbHLJUs4Dd6aQ6fse9s/R+oLs2GSsdHUOjgaoc/2i95OmaMM5cAvyfzAmbD5D
	gxZfiQuEZBIkCPpa6VZX+yLfiDi9r6B/B7kZGbMOInhD9TZgcAimbhKzzu4hlWzIyVjVPrTihCx
	5A6BUkt1o4mHGn6lJX/i6AnLxS1CQWjntqEGt7GehWdtv926XYYj+t2ZpITziRs4jc0eOhPg5FD
	yUvhsOdzKSdX6O6wcxi3OtbxdpXI8uGX6SV+teQTK/zqUKapTANKj22rSPB9vVpxE23RQKHDvkm
	R+sT23kZKuFjv6bbsqZ64XGtLKlclrTuZnYU9UiJNR6z6nVIrcooj0gaiGRbnt0dXzuIFtsNUJ1
	9RMQkzAM=
X-Received: by 2002:a05:6a00:418f:b0:8dc:926f:26e8 with SMTP id d2e1a72fcca58-8f2460c8eadmr1039073b3a.10.1797676774024;
        Sat, 19 Dec 2026 02:39:34 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.10])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462530e6sm1026905b3a.26.2026.12.19.02.39.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 02:39:33 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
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
Date: Sat, 19 Dec 2026 18:38:54 +0800
Message-ID: <20261219103917.15356-1-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261219080037.83640-1-lianux.mm@gmail.com>
References: <20261211163954.2782889-1-yosry@kernel.org> <20261211163954.2782889-10-yosry@kernel.org> <ayIjmOQFqxfKdU8x@google.com> <20261217114002.82045-1-lianux.mm@gmail.com> <20261219080037.83640-1-lianux.mm@gmail.com>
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

Hi Sergey, Yosry and Barry,

On Sat, Dec 19, 2026 at 04:00:22PM +0800, Lian Wang wrote:
> I haven't measured the CPU cost of sorting yet.

We increased the concurrency of our production workload and
collected another 30-second trace covering about 2.34 million
objects across four zram devices. We observed similar patterns
of interleaved size classes at higher concurrency.

I replayed the size class IDs in userspace to get a rough idea
of the sorting cost, using the same batch boundaries as before,
with up to 32 objects per pool within each
swapcache_free_entries() call.

Compared with merging adjacent frees of the same size class,
sorting gave the following results, including short batches.

                           Consecutive slots    Gaps allowed
Extra lock acquisitions saved          1.20%          33.64%
Extra CPU time per object            1.43 ns        22.46 ns

With gaps allowed, this works out to about 84 ns of sorting per
additional lock acquisition avoided.

One thing I found interesting is that batches with fewer than 32
objects accounted for about 69% of those additional savings.

The replay only measures the cost of ordering the class IDs. It
doesn't include handle lookups, locking or freeing the objects.

Based on what we've seen so far, I think batching looks quite
promising for our workload, especially if we can batch frees
from the same pool across gaps in slot numbers. What do you
think?

I'll start working on a zram prototype based on these findings
and compare adjacent merging with sorting in the kernel.

I also have a few other ideas for reducing lock contention that
I'd be happy to share. I plan to post an RFC with the updated
code and measurements once I have them.

Thanks for the suggestions and the discussion so far. It's been
really helpful!

Thanks,
Lian
