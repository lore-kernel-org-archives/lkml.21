Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491062;
	b=yS1xXm/TEmmvkdDTGigrNInQEfHynUfAPU2BZuC8MfvofF2zkG6SAv02uAGdhBmNBEje
	 vIgBw6R9CQ1ps0yZapJDRHGAAJGEKXrddht+HdcbFCToKMpdvuGhcDDgMC3ZY/H+SHiAf
	 2qzTcNVX+dS0jPTq5MTpQJHbkH/YttXuK5lmQ4ttDAzi3bsfRs7UjmZd/M6jxBuqU/9Mh
	 JT8gQAW9yDZlkRrs3TFVO6QhyrpzM9sUyU0+HZsrChIpZQuoqfo9Bt3hxYdPZSOmOSx54
	 9KjI/3Ex88xLAB6YLsidk9ztl5a/ZOtp2Hj3zOZJAyUqeYkSI/iLwKuuM4sOzlNrIWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=auBWSiP+O5RF3yO+VkRCDNMrD0BBSx2z7VzI5HlZ3Ek=;
	b=oN+wEHcU5400HcMD9Xq2b+v8aGoTdndRR7dTH8QizFXCc1r9pKjRv+oJRfzQe1xv8EPk
	 VHkzixNN2UWkp+U/e/4eGMCSSGqpX61yG33cjtVSf+Ri91ON+z9bNogY/dvX24MASYXJo
	 BYJYLA7iyIppcXHgNtCv6WUQ2oiFXiigeot32LTt+es09ceYU9Iu8ufTir9ff0EJ9xJZ/
	 OHo2f1LqtHbWbX85yVXWzlBtGj0S32v0X9JbZNPvcX+hF9GG1TYWeEw9fqrZfj7gZlKVi
	 qGzGxqJ27G0os86IsY14KsC5/LgS/sn97BRNEyXaaR97eCm96eIPGSdXAFgWu1A8XfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OKJrJfVV;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A69C606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A69C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OKJrJfVV
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b14c80b210so431140a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 09:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491062; x=1797095862; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=auBWSiP+O5RF3yO+VkRCDNMrD0BBSx2z7VzI5HlZ3Ek=;
        b=OKJrJfVVbKtGy9hmWV5yldIXaNbrLK/3O/k87xrtfk2CSpb7Bh9gz4fiWPppLF6TYs
         IW5f0keFv13qeDJYzm4+0v25df7ZWOvkMeGSitanOx8nHCj2o0/eiAg6993waSRfcQR8
         biGPmI9N01UqFpjqtDANSA9K3WAyEq0YLPv9iXnTD6z+J7wjt4VM9FLjbFpqTGhEjCS1
         amwywhVNJlFm5s+n5cj0XrgEX2abUeKSnzx9MhJJYP/3DRyh99bZqRFdAImWvvQETjUH
         UToLcZfP/uM9FGgBH1lLdylma4rI2MYvjryEDrE+/HyMFPmNZ7urgRPHTJ0K3sNE79IU
         UnHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491062; x=1797095862;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=auBWSiP+O5RF3yO+VkRCDNMrD0BBSx2z7VzI5HlZ3Ek=;
        b=HJg0gLZhb1IvMXbbZLCMVdojr/gy/3UjWIXWgyYVIoxAmJkUTTLJaJu/X0DOJnfLok
         nFAOiSOOzoNLowWDVwJH1VFzAQukgCH4L7osFijgSAra0POtxCHzOelZ5/RGlB6eOJCS
         +EyfixOD/wZX1M8uAa5WPD0l7ngCn3ImIaGPP6KLiUW7/jEePSiUIcmznOK9Ywu3Pr6G
         L7ZzCXO1zdHai8S7ZUEOL0i+iSwmUcyV3XVi4zCnKDMnC3l2vhmnOZpxgkHExeCNbAYp
         wexviVLjOfVAcWpMIY7V+RAHnfkrWnHvc6hqQgPV5Ev1xkBRme9lZwAhhhE54eh0h/UE
         k1jA==
X-Forwarded-Encrypted: i=1; AL+hErHWORJy8sv4BVMzYUEiej5AkLnwtx4QMZ3WQFaMOL0SFlxXr9qKnvugF7xLnTa/Sf/b2+BM90SiopOnDvU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/hXevQQgUHToKjYvWUnA/hLPvt1svM4iaTAeWBS/JE+AALktT
	MYUjbZc47czGNiftj1afjQbvoegv1ZBLaXI6GOgi/A3lplasmbZwFy0R
X-Gm-Gg: AZFdTZf34R9WVqDAS7bfq9TdaRsJ8DM8Fcp1omyvdTA4LGIcwthRbMKTDgueUiKDG8K
	Aov1h9ELtD0bF4lW8q3TrGHUB8S5Z5BLpvPLE0/m3Sirpvyj7XGOZrOzE2rX/6gIRyFbOGwpC0G
	LPQ4sozq4lCIJhxE0kNSBgrtG//7SkUvIpDcXJ87rgU/QTlmGW3muQ2xZfHjBoy9ATDlPv8otJt
	CWHmLailRRg1N+wEYC+qu03tEI4xA2l4C7Ly846iVHC3I6ILnqvpxvaF0YNui54ITKeQD7MG9+I
	IVRxElMttXVJ6wM9yL/c/fe0cd5htMJD7zk79/KfebwwfwKAWphZjQ2PknZBeiucj5Gi9PCjdfI
	5ZZhrFyT9hgB0UKGuZEPUHmmLC99kHlblZYY1cV8Tn4LVEWhkAK1MVQKPFu+otkdXApVH9fyUnm
	KzT0EtNOKA1KTAr8L4+pfmz6Rq8r9NdPdz21Z+NFoLexbOyi0F03eyezPkF4RQH81yshILnrKJC
	9vPbTXkXLldntgBj6p7Y40PBwO/T3XxkIUgO/2BJxHzlLv0a4BTIMe/tFc2T/ClvW5aeHlPyhqK
	kYq0yI3hiM94kmQQhWh2sLtI0qooj6OIkvv+/+Ye5RODTP/nIL2MopoSqSReUbNx1VVo/1wlaRl
	8iFSDbl1rG5JCHhWnS2UfMalLe/RISRHfpG6+9GH3UR0PVU9ELT+icxFWpTLhQg==
X-Received: by 2002:a17:90b:4b02:b0:3b5:29e:11b0 with SMTP id 98e67ed59e1d1-3b5e0600d8fmr4435842a91.17.1796491061613;
        Sat, 05 Dec 2026 09:17:41 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm15381867a91.3.2026.12.05.09.17.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:17:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/4] mm/damon/ops-common: implement
 DAMON_FILTER_TYPE_ACTIVE operation
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 06 Dec 2026 04:14:38 +1100
Message-Id: <179649087812.104716.470941636811035781.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, damon@lists.linux.dev, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <20261113051711.89274-3-sj@kernel.org>
References: <20261113051711.89274-1-sj@kernel.org>
 <20261113051711.89274-3-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Thu, 12 Nov 2026 21:17:08 -0800 SJ Park wrote:

> Implement DAMON_FILTER_TYPE_ACTIVE operation.  Use folio_test_active()
> to show if the folio of the given memory is on an active LRU list.

Looks like this doesn't work with MGLRU, though. lru_gen_add_folio()
clears PG_active when it puts a folio on a generation list, so
folio_test_active() ends up false for pretty much every folio on the
LRU.

In a QEMU guest on mm-new with MGLRU on, the active probe never hit
while meminfo showed about 130 MiB of Active(anon). With lru_gen/enabled
set to 0, the probe saw roughly that amount. The existing DAMOS active
filter has the same issue.

Since some distros like Arch enable MGLRU by default, it might be worth
handling. Would checking lru_gen_is_active() for the folio's generation
make sense to you? Or maybe just a note in the doc, if that's simpler.

Thanks,
Aveline Noir
