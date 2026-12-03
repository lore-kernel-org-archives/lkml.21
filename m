Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796272972;
	b=JI1R0vbszOj6aXaJUzcHUOuNjPm7+C1BKw9QMAGiBCwuMI/pROzKqLiEQlGvz93VZo/n
	 ax42IztE966g2SG8gl3Wn6igtKuS0npUC3SXVz2rvXxydv8IorMRfSaJyjr+7PRvjg8bG
	 H3ZCjjGqpec7HM/u4keuluogj200Y/GMKuWdgh71CsWXDi03q5/muFjuyCy8D8W4ilWZl
	 iRY3bqdtFTVSFN7D09II85TbDFcG5EqjJ6esK63uaek+xyWOoIkMhEqtUeZ+1kOADfCmx
	 scKZmbU3S+f81eVNcJ0Djm6AUGLV5VR/P2NXawTx/lioUCr48dO+FQkwtwvgF5VG9RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=29pVTGFZ+iOfajAyVjga8CdGZdLn7PIIlGHX0taBX1w=;
	b=EuoQr8hoZKZsSejVSFDVE4Vx1/AF/0pahKCPEFGSZgAokJuDTJJ7zQcMlwgDzAuQBNWJ
	 Y0xML9QjN4v4tokmwszptFjQaIVtoOMwSRCLLt2TtHgiJCeDHeNRTEo0/JfQQM6nDbpUQ
	 1TYxHYkzTAuiX2l2xTRq5/sLps9XjWwsikhJtKoe/bIjbW9kiHvf5+8/Fvwo8ROZRqZYG
	 cZTqgjDpL0kcRlTnQXQur/u2tV9cT7B5eemzNmkJmybbSgmisTyR33bFC23aAoiM6Vj/h
	 XXz4z6XWu1/uHT970en5hjnTfL4KotfhocIBCkrV7o0QH1LXadm5C9yIo/nHXrXD5hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--chriswiseman.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVGUdf+Q;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0A4606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 04:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD0A4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--chriswiseman.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nVGUdf+Q
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-154e9d2d94fso6067482c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 20:42:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796272971; x=1796877771; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=29pVTGFZ+iOfajAyVjga8CdGZdLn7PIIlGHX0taBX1w=;
        b=nVGUdf+QnWAj5Citux79duA3fnUjlRFNfRCQoCvzxsqTNlRdrioyO+tiTKCWd3kyaX
         nuA4fvGVQIFQ/Leqal9bci0oRel6/pW1fhcC/hAywtT3YWFDFfgROXBtE7qgtGqUvplT
         s3mIE7mAgn29pFIw0Xs2w8g0BBq3D1edCOJKsWZIa9CMhFhzBi9VQMmJYdnRinYHo99/
         xHSapHZoGbSCMxyD1EPz0Euqy+ppMa6AuEvmBEsuWeOZ1f/QHGfQXItHqVvV7nDIWPG3
         HAE1614p7n6V/EWpnzYgN18KjFVSwaCo6hvYq3BtQ8UBMfuOYJ3EBBK6apJCbxaivwm/
         xH0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796272971; x=1796877771;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=29pVTGFZ+iOfajAyVjga8CdGZdLn7PIIlGHX0taBX1w=;
        b=LC17iY1UbW/YYmJem1pcRr7kF3IYtBdV/YyyublwPMgeTWZUgMDPbcnqD1V74VlABr
         ubNuGY1r04NH33TqIiWDqLmBYalJOaqEGsZ3bKEnaCEyULUwQCRojMZ/6xLFtqwmNsWZ
         VbPtXGandN3C6GePN8VDfmOJWZ4hn0d3VN1sU8fevMCumjvZcPZSJjRz7ydP9FjYXSR3
         skCMH1GjLMSXxSRC8Fts/GGLfwAsPCGFmrLYieRWaJDPVkP5NsGSa4PzZVQSRaCJA6T8
         GHY/kNb6ARjTtvleYFi3cBpyavaksEX1MHTHbELcs9NacfO1pmFTapYwmsxhbMvrUUdy
         4WIA==
X-Forwarded-Encrypted: i=1; AL+hErHUVC7u4V3XYhEX1DlcATc26qz4Liqv/Bdv5j8OEyOBzVPFX5w0YKhmdQLgyEF66gtMoU4nekvOxuqJLME=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZCcft5cTJxxAlAROO25z1dO6H/eYG0+On7gsccZN4myZCsur/
	Cf6FDnH5Nsnz0pbqmhSQnZUygzE8AWsmo1AyC84slmnlgNRCN+C1IZ8UfWZsEs7aZueMc3j0oTc
	uw1csiFvjvbVWmoFNhz52tvuI1E1ybg==
X-Received: from dlbpv6.prod.google.com ([2002:a05:7023:906:b0:195:d59a:94bc])
 (user=chriswiseman job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:38b:b0:1b5:2dce:1b6d with SMTP id a92af1059eb24-1b55689ab30mr52362351c88.17.1796272970245;
 Wed, 02 Dec 2026 20:42:50 -0800 (PST)
Date: Thu, 03 Dec 2026 04:42:49 +0000
In-Reply-To: <axDknU_Jp0asc1nS@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
 <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com>
 <aw_SotsMY3wHiNcQ@google.com> <CAGsJ_4yuP2KhSnPzn00h9qDSjqTcs=QXmQvCbNWUPvSF9ezaVw@mail.gmail.com>
 <axDcRh5HUDWJQXfe@google.com> <CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com>
 <axDhwDyXvP7jRmoP@google.com> <axDknU_Jp0asc1nS@google.com>
Message-ID: <18eda4bfd6c242a5.3137322e32332e3235332e313736.202733.0000sendgmr@google.com>
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
From: Chris Wiseman <chriswiseman@google.com>
To: Sergey Senozhatsky <senozhatsky@chromium.org>, Barry Song <baohua@kernel.org>, 
	Nanzhe Zhao <nzzhao@126.com>, Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Chris Wiseman <chriswiseman@google.com>
Content-Type: text/plain; charset="US-ASCII"

Hi Sergey, Barry, Nanzhe, Andrew,

Barry, Nanzhe, thanks for the Pixel 6 numbers.  32 MB to 182 MB median
(622 MB peak) is a real regression, so the shrinker removal shouldn't go
in alone.

Sergey, moving compaction to a background worker gated on
zs_pool_can_compact() looks good to me.  Three quick things on the
sketch:

1. Can we make compact_threshold writable after init (like mem_limit)
instead of returning -EBUSY?  Android needs to tune it live without
resetting zram.  That'll just need WRITE_ONCE() in the store and
READ_ONCE() in zram_schedule_compaction(), since slot_free() doesn't
hold dev_lock.

2. If it defaults to 0, removing the shrinker regresses anyone who
doesn't know the knob exists.  We should pick a non-zero default from
data rather than guessing.  Barry, Nanzhe, could you test 5 and 10 on
that same Pixel 6 loop?

3. The 10-second timer doesn't know about memory pressure, whereas the
shrinker ran when reclaim wanted pages.  Not a blocker, just the first
thing I'd watch if the Pixel numbers don't come back down.

Andrew, please drop mm-zsmalloc-remove-shrinker.patch from mm-new for
now.  Once we have the Pixel 6 numbers, we can send a 2-patch series
with Sergey's patch first and the shrinker removal second so git bisect
doesn't hit a regressing commit.  Sergey, happy to carry your patch or
rebase mine on top of yours, whichever you prefer.

Thanks,
Chris
