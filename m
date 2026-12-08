Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704207;
	b=ygQZ0um72OuxmpkQ1ePxsovY9ARa3a0k4fE0IrpuaV1CkTEN8zA/IP90OMOGfQHO+YBY
	 pxscTrg8fPyiWd0dKcg4aXq4hFdIlKo2hIwIuW4glrJWEyoS2OB3zJ/4BM9U1xFTGPjtt
	 Xz7IbugdHvmgnIetG4siiI6P9jDstA8Gb0QDP4F5zJSd87Az4LzfYhu6fyCFlCim3iggh
	 IjhWBmKeQiFXQ50qhsry7/DmhVqkm+QEQnZf5NAoHSui1yX/ECLGgRM6dkYtKhx3v31Ky
	 BdsMkNPSVpif0yxLrZW36s9lV9H4Sk0qDYXUszyJViPkIFI8NV4EYa+S9GSIuKXoZnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=w1B2adrUzYuu8v16hzID7w65a8y+qrSIXy4fIL7DN8I=;
	b=UhrD1OQ1cyflO6KzRTgsHxVNPWjbOOCd1M7MMjb8gr6nv3v0ARczntl0+175clNfAsjA
	 igaweptxY3QzElsspD7MGF0xmbYe+g3s/GnxDHqJ+vMOkKTnMZc/7wZHKABym/uDgn2gu
	 JKyrQuW7IuD74A5mAgvN6pvyupzrN6HtqXg1s6Zlx0h/JYdju4UjM3GI4rOs3xGBAK0dJ
	 UX2gfh8+wcbI4FYci6TArzf56hwTUatTybdChIJyu9XUytsKWHzYlIxeFi/sRLeETtfrl
	 jmqnkQk9un4dTH/mqx27942zjjvfdZATrbOMrxwrWDtLDel8YlLRrGYB3nYnYgnmofw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHDEfsSS;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2776606A33C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:30:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2776606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zHDEfsSS
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b2f59de176so3230144b3a.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 20:30:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796704206; x=1797309006; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w1B2adrUzYuu8v16hzID7w65a8y+qrSIXy4fIL7DN8I=;
        b=zHDEfsSSV99W4CYpjCe9mR9CglzPMSo9UbwbuMXvB4xqN1jqekL3rKKK5u4zOfPOkE
         mgwg90rLs+7IOpeqKUa27ACyWFY4aMCRx/xfI+wUb4hU8scCFsaUEzlU6Q9p2ooja/q+
         lRtCjnNqtdW7j0NtOZy5V2biByjlcCnaaoAfbLB9Wvr36/nnzsF6ln9hVpfouLyCRf+n
         AIQRnPCp+weEPSTTQ5p5VEfpF+f0yPmotDEwiSDIPvrPYH3n/mIJ3sfuTyWGD9INna4e
         lJrPmAv3QTu8RMxLvJykyXaqD/DwgXweb9TMK7aZLLW8QD/xTfJ4th++9+Ol2VmQkP66
         UZpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796704206; x=1797309006;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w1B2adrUzYuu8v16hzID7w65a8y+qrSIXy4fIL7DN8I=;
        b=EdqPdhqEvOxumBvXw4bWrHzhkK0miLnipHewmHKKNlKJIcsA5eUy12ZT//p+RjUHK7
         TGnWHDNFhjswhA2uNl1XLd3DDX4wXx59wQDhvAcJGCrq7tXsQE0frzRkR8bjUppj5dBj
         yi/c/ypsGD2QNSOVtEdyXMt+RFil1MYGGwA5MshmqiZNnxqHWcPZzfZrc62jNoqR4f32
         KfojaYzEAahWHO3aRynPwol938LAoOJOOn1Fzef0W9k6tL2TdZZ6kjsfw/WymYvGt7FL
         0tRxy5qmgTOHRK0vCSf5M7TkuP87+B1v7ZsGGfLFP4JjBREtpH0ALsImuuW9czIOeECZ
         IKzw==
X-Forwarded-Encrypted: i=1; AL+hErHlCEAgY/Il+yw2wukI7gpe6LB5dsmOYNAlxds60jGc0CW35Jxx6gFOv1Z8rn1uZRz1/onOYJfJfDeKtJQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9sJLoyHfmu19FuSuV4VUthncDV5QGTwOGK1McV//Xio6IF9DLh
	xfFj80hB9LpuZEq7zdRc2rTI/FkU22yNQoP4Nk75kVGVkzELrMU67MkK
X-Gm-Gg: AZFdTZf1c0LBpnYmHCax+TR7j77J9cVfhPoPBdC5hTvxxHAMfyCuLmZ8xqZiwoFTx8H
	LmZr6KWn3KydK3cs9DBBVya3zVSTEKJCupxQWUCmupc6k2HHMIEImkSBTgIqgCDJq/QrC6DkxUn
	XwaMDIJCNWQBEwBml9n57LMlrCHZm98c/kKveEGCGQf62VCdE+RijRBsCPOl+AGDaxcRehggcbK
	7QdjxQ85g7q/Omq/UlcZhMGQCGSn4L8/pgYw62KH6PywElEy1JvSoBKquceZbvlisiX+ZRAJJBn
	ED8Sl0LFR7unZfhCmChWy8QUk/4EsEnG+1Iw5tPj0hUx3yDrhmkzm5SOReKw89JXPHyydKXayrD
	NKTP/khWmUXyGpYbz6WoL70YmGdcUJkk5e8cT0G1fq7BxJ4PskoKBXC5Uo5cb7XQ5Z05mI4WCMm
	aiicJi7A4mVxvicE7o8pk7gbYdrTrzrOPCQmO1XpahmfVySWty8g6BhkLYy/5RkPJmffA1cpqJF
	uLdBaOAlKAdOgKu6nt77a9ErLIfNbEwPHqW95PsnSz0NxnPZYMgZiiUy1J1SVo9ld6ZrLCCBzsk
	WD8Q3aDljcIB27K+QNXKRDHgWjZjb2YPLzCmScbz5DRUnM7R/tpCqMZqpXn+jga6Z8a0kxfWL0i
	GcimDnX3qdxmOruE0dE93zMHlVezkPQc6K/o=
X-Received: by 2002:a05:6a00:929f:b0:8b6:33a:a4ed with SMTP id d2e1a72fcca58-8de2e8bb411mr11881511b3a.55.1796704206036;
        Mon, 07 Dec 2026 20:30:06 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13397305sm7126512b3a.44.2026.12.07.20.30.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:30:05 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 04:30:04 +0000
Message-Id: <DNF2HH0FVIQL.1IAYICOMTTJ5R@gmail.com>
Subject: Re: [PATCH bpf-next 0/9] uprobes: Don't stall fork() when mmap_lock
 is busy
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "JP Kobryn" <jp.kobryn@linux.dev>, <bpf@vger.kernel.org>
Cc: <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <oleg@redhat.com>, <peterz@infradead.org>,
 <mhiramat@kernel.org>, <jolsa@kernel.org>, <akpm@linux-foundation.org>,
 <liam@infradead.org>, <ljs@kernel.org>, <surenb@google.com>,
 <david@kernel.org>, <vbabka@kernel.org>, <jannh@google.com>,
 <hughd@google.com>, <kees@kernel.org>, <mingo@redhat.com>,
 <tglx@kernel.org>, <x86@kernel.org>, <linux-trace-kernel@vger.kernel.org>,
 <linux-mm@kvack.org>, <linux-perf-users@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, "Martin Kelly"
 <martin.kelly@crowdstrike.com>, "Andrey Grodzovsky"
 <andrey.grodzovsky@crowdstrike.com>
In-Reply-To: <2c336bb5-b497-4b1c-8ed3-1e1847fd5fc6@linux.dev>
References: <20261022015712.1297331-1-alexei.starovoitov@gmail.com> <2c336bb5-b497-4b1c-8ed3-1e1847fd5fc6@linux.dev>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 10:30 AM JP Kobryn <jp.kobryn@linux.dev> wrote:
> Are there any plans or would any help be needed to move this series along?
> I wanted to share that I tested this series as of e34ea5098071 on
> bpf-next/for-next.

Thanks for testing.
I didn't get to v2 yet, and you have the rebase already,
so pls take it over.
Don't care about authorship. Feel free to tweak patches the way you like.

