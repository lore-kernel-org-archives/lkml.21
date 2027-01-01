Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810283;
	b=WZUcfRqm9PuMZbrA9xLkMrb7QP80slfH4LVws7/TXqKFzLNiRfGVraVyxdjO68vBKn60
	 WxdVekUYFr7KpvP8tzvhIU89WVq+V8jSX5ND751uE1/MnolxyWmYOlJiM/NNGATTGXzvr
	 UtThtWv6IYilbLV6Y1EF7DXIa2w/AHT2io2TaLxgDT+6twNDgtb1mBIntoXzCBBe/A/E1
	 01eKDdNuzYdlXFMZV1T11W83F4Dt+gu7ITcqOj31qsWtF+cXGQrBZpUCnTBOG04gJuNsL
	 FRAvi1pses3n/8/LlcXTFILozrRMS5ERjlBOLGcRErzKfKvcmKOXcMbJc6PU9ykdY/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/Q11TtPUO7L6JPRwQNZl8r8hpxR7ZVXnYVNHWJorPko=;
	b=IxUIqhU2QrBNk8etrHQ9v4vFxStmogneeTPN+49IwxM2kV8o8M+Afo5r1B2w1qsdbOQi
	 Hr7uTgrh7JbUUo/Z6ebE8e8b+kdP7yd3oLj2w5uAs+B1UQt4YfSUfySpB9AbwaWdqBvRy
	 ogD1MTNheJpllPzxkegh1b9xWF3oSwWpRfIK2dxQ9HNq7YyEXx4agZwzy76N5CJXjm0I5
	 tSwTXVHTfnyQ+fHSPydj899anxRyfhHf/HDAsujecoWCSJ6okVvdoR1ZlHb7chrxOXO+P
	 dMmoKJvH5GKvkG4uf1qBcO5lgWh+SCmAbpd/w5s3FwVgvwF4hmtR+H372UaOdYqkTEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQCoHHIq;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C505606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 13:31:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C505606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQCoHHIq
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so4074118a91.2
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 05:31:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810283; x=1799415083; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Q11TtPUO7L6JPRwQNZl8r8hpxR7ZVXnYVNHWJorPko=;
        b=ZQCoHHIqP+6/a7gI+ouol0yarCEkX26YPL2kGWf/FcTg6KtmLbfHMzn5qoJEToSfyJ
         ijn/nI052tOp8A4vOZaLQ8Lr7eSKZcQBGh9Sk8qJWrzNpuQrW2RYw1LRfBi9mZBJS8x8
         lEl2VpHI0/if9rr6NpF9Byla8drZsz+QmxNnxWp1CWeCxr5G18Ui/9O5h1c+ONGVKOjI
         BB1ZZPfvjIFQfQt4t7HJwhOGeJs3nrSMW/+eRuMZzAirfH4wqqZSrEU1s+CstGtTlWmN
         Kc9ctNd5U4kbybdHVpqra9j2tv0FRONSs5QuDo6aXbEgKaCrMbwG6RrcytxVWjxl5Fs5
         TxpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810283; x=1799415083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Q11TtPUO7L6JPRwQNZl8r8hpxR7ZVXnYVNHWJorPko=;
        b=sFZK5aQASeQ39l2hGyLfk7iZb23dVKgult2TFW6bNxz8ZzOW4it3Msu8TGGZGKwdGl
         K54Nq2C+Xd00REqztcx2+9FUMKVAmnhULJaEdmzxILBXy+2T1HCTlrub/J6yF6Wo/XeA
         +O69oHtb2J8VL05iKutelQwmfNUEgJQPPlb0C5s7ik3QwX4tRldiXkdoIC4F+Rmw7Lf1
         9DHvYwyzvzyZha0wI6UU8+L8vIGrmJHWCW/xjeBJUTXxUrnVZKpFps26i5jTDLeCmzbS
         8ILt1++Pz/Or7MYhHXN31Z96EAqs7nxollHGiP9Yh9h5cjw6m69j14KPoMWUHNp6sADU
         ZUaw==
X-Forwarded-Encrypted: i=1; AL+hErHJ6a2Z3NYCi+aj6UuFSOcgaWTAv3E4yZ7y+hSzv4Eg41KBsYTbQPhms4mf3r47aeDQmyIlfPup8T6V9d8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhSIXxnuRytPyMeDbYt01+AYv+kCqHhJd0Efm9EfGkCzhgK1In
	XOgYMVQUsULtd3XanTQHJkHegKRsPcPP/mruqCOEm4PWoUo0Ui9HKFKq
X-Gm-Gg: AZFdTZdf9QXNRI841ODHRhNZEzCj6TqdF7k12/RNd6sOZxgwm5qs0zS9X2z9GMQPQg9
	eihrmwOGkzIJ+R17qIozcXLATZnde8pDfTIxt1nbRXMeUcgJNfHMHXTvJBt1urh+8v1vtJSoDen
	bmqfhxL4PcMaD0RV8d/EuGyx83r2P7Rom+xS2sgqTBXVNTH6kOPR9q7jrj+WOxRUzM/4Nm/91u1
	XUz7USLJLYX0RR63DuSDf9TziACkcDmEYiuSEaqTsRY9mBTsdwS0CGPTH2z9FEdTCTCsVTu2gTm
	dIKXoOLosaiU67JoHBxw+lERoHuQi1fGFDu2KiI2cnA7KhhHnbt5tTBGSUU9SPB/Q6cYg2hLXuX
	3mWTvwvyhAEzrWMDuQ3nHqkUPq7muUTnwhjF0biDc632ennicTxYPCo9ylboo1gbJCSr+Yl+izK
	8o85S7hXrzpoG3m80oDSoCzBP28Sz4YR39KibLwJzzvIa9EwZf03kjz9r2mmgxQ7pX2xdokQdGO
	d1H/Kjyw2n7azj2UES4HWIhsM3QYnHLQQwSYDwvNOtUNTN/GVTK4VDqhff00cVtIFi7MsNUfTVs
	IoVhOSqz33vC38Ss6Z+NKAFEWKMiq98im5+ASxJ4QeO3Ih3bgiMPrsZpST13
X-Received: by 2002:a17:90b:5110:b0:3bc:97c0:c3b4 with SMTP id 98e67ed59e1d1-3bc97c0c8c0mr11307159a91.21.1798810282904;
        Fri, 01 Jan 2027 05:31:22 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcdd41d7d7sm16073957a91.16.2027.01.01.05.31.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:31:22 -0800 (PST)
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
Subject: Re: [PATCH 2/5] mm: kmemleak: do not block the scan thread on scan_mutex
Date: Fri,  1 Jan 2027 13:31:16 +0000
Message-ID: <20270101133116.749214-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222161059.2390225-3-catalin.marinas@arm.com>
References: <20261222161059.2390225-1-catalin.marinas@arm.com> <20261222161059.2390225-3-catalin.marinas@arm.com>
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

On Tue, Dec 22, 2026 at 04:10:53PM +0000, Catalin Marinas wrote:
> Writing "scan=off" or "scan=N" stops the scan thread while holding
> scan_mutex. If the scan thread has passed its stop check and waits on
> that mutex, kthread_stop() never returns and both tasks hang.

Reproduced and fixed. Tested on arm64 QEMU with KASAN_SW_TAGS and
lockdep, on the mm-new commits, before (7fb4c4ab7631) and after
(ea31b177dffb).

A manual scan takes 5 to 6 s here. With "scan=1" set, I start "echo
scan" and, 0.3 s later, "echo scan=off":

  before  the scan=off writer was still blocked after 60 s, first round
  after   10 rounds, no hang

The change looks right to me. -EINTR just takes the loop back to
kthread_should_stop().

Not covered: the "scan=N" variant of the writer.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
