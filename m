Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615419;
	b=HH8GuOaS3qwGoWP1EHxcsUnMd2qnyQuD3yRxehfAao9QA+x7hB21d0l9URNsq0a27fxT
	 7xGvmaWMr85o8ajmIzAyekHiAsKaFpmHpksvniybBdHXU2F18ELOxhj2tyYsMZcXIwmiC
	 /Vy8PHgDm0zw0Z3tIk3u66QkJivzSJb7T5CkfC8OW3uVFVnUgwto0nU3VtC32j4uQF7BQ
	 iQ8stHbI2ldDLSdRDbFLeB29nsAfxW0uLEq4eCxpPxadkoUAy/2IBJ6BzVp/QgMg5Hc3f
	 MHZ535u4sOD0z20pH9o/ONPovrtXElUi09UJIz9kmks/GSMP8r8ip/VbH0T25N9bGsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615419;
	h=DMARC-Filter:DKIM-Signature:From:Subject:Content-Transfer-Encoding:
	 X-Lms-Return-Path:Content-Type:Cc:Date:X-Original-From:In-Reply-To:
	 X-Mailer:To:Message-Id:Mime-Version:References;
	bh=u2jA6j+jLA6dllL1NAud1CMqWWjQMtdXs+STb08H2Ag=;
	b=zzhoojvJ1Tj5PibytANQ3XXfBQmLJv4NtY9eCHVvOuWgDn/Q2jqBTlf5SF2AkuinhY5I
	 Bjd29wyY6/moK8cFy+PMi0BeY2AcLBZ2X29eYcadYhucGtZIxvD/mEJAc42sKAsrgtSBE
	 L0K9aY31e9wuguCp2PwWt3LBDjIfoMh4zLjRKgKp+RzWgpcRjsGI+Kxc4uO8sg5xFPQiX
	 d/PtIZfa+P/tEJo/Fjz1P2f+I8++R0B764b6rA8nPSe/UQR1jL8ek4tPQNXUCKVmqJ3uk
	 vEonQis3TJn8mztKgFz/e0mUI9ECtPCfKMNuEQMiLRy9Dv8RU3kVyV187Hemf552w/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=UlkoKeSx;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C587C606A685
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C587C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=UlkoKeSx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798615413; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=u2jA6j+jLA6dllL1NAud1CMqWWjQMtdXs+STb08H2Ag=;
 b=UlkoKeSxvmAswtpaasjsSqv/VPW3RqD+hVkZDvhWqBUpFQY6yOpFPFBMbzUYHOxpTbLoz1
 rucnU2wVAozY5kRE1+0sMHY/1NhlTY0PKiklb+OMT0oiTNYzQLvjLZ1UiH1qpBgYzCuNNN
 +c1KmRwJUJvXs6+LEQC69P+ZEIyLCAgGLSTWqcO8ho3Y7V73Jia0bZPclvqRoKsQ2xbNRS
 ItFB2x+6p+muAI0AoCRZOubAv95b9F6/BpNUzZX2hBU0vv5mnbQ2CWErgCBye7A4QSU+aU
 ne+WrHGlWkuXtr7i9TPyL4txUXjv0KuNiTlkAbzPXuQ6OBk3nuOTvW2KLg+Asw==
From: "Xiang Liu" <liuxiang.277@bytedance.com>
Subject: Re: [PATCH] mm: vmscan: do not rotate locked folios to the LRU tail
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b34b173+d26ad5+vger.kernel.org+liuxiang.277@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Cc: "Xiang Liu" <liuxiang.277@bytedance.com>, 
	"Andrew Morton" <akpm@linux-foundation.org>, 
	"Ridong Chen" <ridong.chen@linux.dev>, 
	"Johannes Weiner" <hannes@cmpxchg.org>, 
	"Michal Hocko" <mhocko@kernel.org>, "Barry Song" <baohua@kernel.org>, 
	"Baolin Wang" <baolin.wang@linux.alibaba.com>, 
	"Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, 
	"David Hildenbrand" <david@kernel.org>, 
	"Lorenzo Stoakes" <ljs@kernel.org>, "Kairui Song" <kasong@tencent.com>, 
	"Axel Rasmussen" <axelrasmussen@google.com>, 
	"Yuanchu Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, 
	"Baoquan He" <baoquan.he@linux.dev>, "Lian Wang" <lianux.mm@gmail.com>, 
	<linux-mm@kvack.org>, <linux-kernel@vger.kernel.org>
Date: Wed, 30 Dec 2026 15:22:51 +0800
X-Original-From: Xiang Liu <liuxiang.277@bytedance.com>
In-Reply-To: <20261230031607.3230862-1-matthias.goergens@gmail.com>
X-Mailer: git-send-email 2.20.1
To: "Matthias Goergens" <matthias.goergens@gmail.com>
Message-Id: <20261230072251.1797227-1-liuxiang.277@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261227101357.990838-1-liuxiang.277@bytedance.com> <20261227192558.949354bdecb16afe88423eed@linux-foundation.org> <20261229070153.2580621-1-liuxiang.277@bytedance.com> <20261229131615.559130-1-matthias.goergens@gmail.com> <20261230031607.3230862-1-matthias.goergens@gmail.com>

On Wed, 30 Dec 2026 11:16:07 +0800 Matthias Goergens <matthias.goergens@gmail.com> wrote:

> I've now run your patch itself under KVM, on mainline 19ccdec18fd3. Two
> variants of the slow disk reproducer, one for the whole VM and one in a cgroup,
> ran out of memory in 40 of 40 guests without your patch, and in 0 of 40 with
> it. I still think it's the right fix.

Hi Matthias,

Thanks a lot for the thorough testing across both QEMU and KVM, the
OOM reproducer, and the Reviewed-by / Tested-by tags!

Showing that leaving locked folios at the tail (even a single 2 MB
folio or >= 32 locked pages) can stall direct reclaim for 16 rounds and
trigger OOM with plenty of clean page cache left makes the impact much
clearer than reclaim CPU overhead alone.  Catching the khugepaged path
(an uptodate 2 MB folio added to the LRU before unlock) is also a very
valuable point beyond readahead.

> It doesn't stop all panics with the mapped file, though. In newer, shorter runs
> of that load, 2 of 100 guests panicked with your patch, and 2 of 100 without.
> The two with it came later, after 8 and 12 s, and almost all file pages were
> still mapped. I think that's a different problem, the one that patch 1 of my
> series is for ("mm/vmscan: wait for a contended rmap lock before giving up on
> reclaim"): if the vCPU that holds the file's i_mmap_rwsem gets preempted,
> reclaim can't unmap any page of that file.

Thanks as well for distinguishing that unrelated i_mmap_rwsem contention
case and for running the 300-pair large-file read check.

And from your earlier reply:

> 664208a30604 is in v7.4, so I think the fix should go to stable, too. Could you
> add this to your v2? Please use any of the results above for the changelog.
>
> Cc: stable@vger.kernel.org # 7.4
>
> Tested-by: Matthias Goergens <matthias.goergens@gmail.com>
> Reviewed-by: Matthias Goergens <matthias.goergens@gmail.com>

Sure, I will add Cc: stable@vger.kernel.org # 7.4, fold a brief summary
of your OOM and khugepaged results into the changelog, and include your
Reviewed-by and Tested-by tags in v2 once Andrew is happy with the
direction.

Thanks,
Xiang
