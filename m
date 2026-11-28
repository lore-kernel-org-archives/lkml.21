Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795894441;
	b=s5aFnUDtHLEmVb2qgGNG8RRc+KRgHalhEGwvnAN2d/jm+Fi6ZvFyWTgfK7SydcF1k5l/
	 vbEQ0Kqs44CC8s2BYBZLdEES3yUO2f3ThWFNOPbm4ClSyHw9VYGYpq4/wVhiIq4694bWx
	 Jd6ermg/vWr4jfzoq0XYGCi0/R7MEd0/r5cWTduXt4m6JiuPFIzJ45YeKGxNSNZRpAxcx
	 YYNXQBp1NnoUTp4wP6jZ5I+0aEG+/zKqnILOUlQ2Lz9ZFTrau5FS+/1C18L6dVQyxwjpx
	 Ki9bLBcwZ/i2oO1QlZheiz6kBhE3cfSm8tklzqGr0sQqsZjrURG9bDGeXyx8AnHZL3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795894441;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WUb0G6rO4UkvcvDTmP7ryxSR1FuYKWgugsGQzM6GTtc=;
	b=Dth/+m1leegpRdJtLCkcOExIY3iOnsmUXBC9mCErbxf+MA2XEp1E+OwdoyLFqYlP87NL
	 915IEEnedF2BxOzUaoMb/7pMnwX8GLEl1YdkhOy8PixO89BdtkXDrFjtQvFZ7f/HQuk7t
	 grDlPL3Oskc/hGP3Mwnr08PAQ1JVdcENjGk+sZOMrWqiQuqFPCKVAffjN07PgcdLtU23A
	 Yqg0oHXUzf6jDff5pBsLwfG2yRH4NNKg3ngPLt8s7rCli2UBcU/k5KHtvQr9bB2C5HwnN
	 OXFwjhiitDNU0URwXRCfymKxjmTeTMlxW+Od0narjZCg2xN7TS42fLZ0Ub91xhu4q7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=LK6yINZ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA56606A31C
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 19:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=LK6yINZ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5AA51F000C1;
	Sat, 28 Nov 2026 19:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1795894440;
	bh=WUb0G6rO4UkvcvDTmP7ryxSR1FuYKWgugsGQzM6GTtc=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=LK6yINZ8hIFuNqX8x0ij5M6YFKARUYyKoeVpBy/Qj4OjKcnebhEyv3jXLWvsGVZmX
	 TeUVNq5yCI7SoBnYR8eXm2hhl7e/BOeelFlrYfRPmFJPc+d3hSvWVybyi0P3gMj288
	 wLEkNEpUkdg3FtMTCnzuJJLHg0ipl2J68qMG1vDM=
Date: Sat, 28 Nov 2026 11:33:59 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Greg Thelen
 <gthelen@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tmpfs: reset the memory policy on remount with
 mpol=default
Message-Id: <20261128113359.b00a515c68fed161efb7fc37@linux-foundation.org>
In-Reply-To: <20261128190302.24895-1-evanfengff@gmail.com>
References: <20261127230015.30733-1-evanfengff@gmail.com>
	<20261127161049.aa45a628196a82f90021b0f0@linux-foundation.org>
	<20261128190302.24895-1-evanfengff@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 28 Nov 2026 11:03:02 -0800 Yifan Feng <evanfengff@gmail.com> wrote:

> > hp2:/usr/src/mm> egrep -r "mempolicy|mpol" tools/testing/selftests/mm
> 
> I can write a selftest for the tmpfs mpol= option if that is welcome.

That sounds useful, thanks!
