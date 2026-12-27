Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798338499;
	b=1YMjTRVW86QK8EGFt9VDn3y2t/t3EtwyeK+Auf9MSnPUiLLQ8Dd+0QXAPUPtmlWI/i2e
	 9YOB21gloX1cfVGsuv3Cf/piHCB1X4+dFsSry+7s0beLc83zctlTdrDedIf8vQOBIUVKt
	 u6Vmiiy9zUa3g+It0rskBFVcK3N2PdOFPFKhYGXAZ21SKY27Egp7HTwW+eYardCK8gerA
	 T71g6yT3JFa9MgLUad4m+UwZWNBkAGP9UAZMGDrIXWPv64fjQUuDOFdeYyCN/AIVXFR7S
	 tXV0+6xjmJC4gXyvI/GitIIb7xNzwv31zzkazJYTltD3dRIUlJEm64S+gzUjchWcMeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798338499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WPO0gVCe6FczlfKq1CNbcsCPlFEdr7rKjzaeLaT/FjU=;
	b=gIBN6LACReOMztdFr+Z/QP8xbqfcb1vzrJzgqh/CPCY288YJHhzZ54m0aGZKxJvCw92P
	 kZ2S5m1c9c+qy4hWU6R+cKX3dH0is7060qhFBuDKZGxt+8C8W0n9BspwYMU2Zto8vDYo/
	 cKUi7CUI7Tn2maAllkqsPQpy1g07YPKoMncBCfEocEl8ENNhjsVXldIG4A78NP8D3+uu6
	 f40JlN3KbChaSL1DIMJeXJ1kiSLHtpXsa4JfudmL23lfY+kMleCi0t4LIyJcUwqSJabxy
	 DzNnYmVmxxX0uLsIUlngkOzJB4u4yvsYuMMsyA9wvJY0STlVroxEwlish+2wT3Yzu6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="F2R/WwQV";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF7E606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 02:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CF7E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F2R/WwQV
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7245847eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 18:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798338498; x=1798943298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WPO0gVCe6FczlfKq1CNbcsCPlFEdr7rKjzaeLaT/FjU=;
        b=F2R/WwQVq4KiWifqUtP9qMfhJZfk9193kT5Zz+kj/XZCGsJebX0Bv/Ud+h6eqXZaNk
         LuD2cPYfielRiffP3qeMfX2aMhJ54djPIoNPf/ehAwCbTrGt03+9IzfzEXsnov2zuWpv
         wyHBiTlK4PEEbI+BpwTkPbs6QrQnXIUoKX6R5tP9SgPBRbGOKcrpzTSBvOZcWAg0m/7a
         sxTCxt0AEjAja4kACSG0yrGV5yaLdYYBZrOd9Eo1yPwH3vyR8a1DXq7ksghdi1FVa9HF
         QHclxgRpWrDgZ7mTx/axmBmYvb9nMpDxnbwpXPN2ttfC7L3MYd4C2/MttJJgzUrU7h6s
         9GAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798338498; x=1798943298;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WPO0gVCe6FczlfKq1CNbcsCPlFEdr7rKjzaeLaT/FjU=;
        b=w/fUnn1Cvto7cJXWgClJTTzgxtxkb64cPFGaF+zAy0Bz7vfQyCIZVMF8lnkfP907hU
         w/j3hfgOLcosjZS6EmL3h4jsWrQaNl93y6+Bs3WB1ZlJsJIzWRIoVkh4Mo1zGrzLN9iU
         rFGBj287exl959w5Ogo/Du+8n5J/hGeR8Z6eHSb3+/W+m/ybttWEH3MbyFMIFZSaX/Yg
         FoYCB3Fq1Zgbm6gHOH66s3f1HrCQ1vo3E/OJItqZDQ71R/Hgffcl22slpaB1P1GttaqN
         8d13+7MTOHl56x7o8yeOUlU+2dlOZCzqNU6/1xq/c02eZYXGcGu+x17h9Uul24eed3lB
         uFMg==
X-Forwarded-Encrypted: i=1; AL+hErFz+ZBcLem1hkXJlixFOU7/jpDNBMckbqTsU3EuqQtQ9XJ6kHYFdTHriVaYjAERkYOsctWv3ajo9Vf89XM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwHk0rYejVup41oxlGWCTlfZNqCW3okW1BehCtwmceNbEpsVVz
	hUWO+Nl+Zb4rYZUJ7WQcaYFymBE0N0K/u8nJ/9lwLRqBfcA56akW9wca
X-Gm-Gg: AZFdTZeZME6CbfG8y273FE68B9TGmF/nZ4WuziNAtidBK5CVxoM55WxI8DrDxi26Pig
	HglgO0yQMsF46Yezl1LLOOZ+1T/40bug1/MNzcQe3V8nfBzIx+57Ob3pEVySDXCaLt9baUjd7SP
	m5MIN1C+/Zv3Runy5cUbj0pVb4fEepth8yC7xIUlnqqP/eKRp3kYDeqyIMx8CP0CulXQA8jpECS
	zMZSnp6Iha0wUSsvqhswNhFPOln3Qos7zRSAUtYoH7YJwtxWwYih/SAZXTLGeaIAEzu44ZiyFo5
	olqapK/sme//bqUamnFf43G1uz+pGBHGbmyYfGqI2cXS4CxDGeyGFUunAx2wHqH+O79NDoHTi8b
	WmKw9yCt6wANip4ZV94KuRhzRJjso0zs9n2gDNb7UoZKoUMZJlfS1kXv+qcOQhN/I8LJ/5D8tXl
	fhQeumzCnZUtleSfcS1CQihbwY+E0nKcEqMBkntIbAfLPqm1obbqb79GdeOYSMHX03hh5VT4Onj
	UA5PCM/ZMCqGLpYrS+7DnV8JrWnv9wGw6vgfYNnQAIQtVW8bKOnfsVXYQsdkEAP7bqBVyLmnPgH
	cXXqmfLF8dvW9prfEuKzWxyN31w3szh0xcKB2zNbIFJtUnA6c5vsQ8WwUU/E87sHc2pOUHR4R66
	s4LXgqlh/bDcSaArUcixPs0t+LP7ThRYRFdXFdVSc6P6bhcc2rs+rKLXw8emEel8fcgIlCGks76
	LPMYeOwv/3NtYlxdIq
X-Received: by 2002:a05:7300:4349:b0:387:5117:e0 with SMTP id 5a478bee46e88-38b2785a3c2mr24214735eec.7.1798338498088;
        Sat, 26 Dec 2026 18:28:18 -0800 (PST)
Received: from localhost ([106.222.205.126])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm53413396eec.15.2026.12.26.18.28.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 18:28:17 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Alex Markuze <amarkuze@redhat.com>,
	Ilya Dryomov <idryomov@gmail.com>,
	Matthew Wilcox <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Tal Zussman <tz2294@columbia.edu>,
	David Howells <dhowells@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] libceph, mm: remove the last users of __page_cache_alloc()
Date: Sun, 27 Dec 2026 07:58:11 +0530
Message-ID: <20261227013245.4e924092c6-1-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <c6480a20-99f1-42e5-a7fd-f04ee8ab6b7b@clyso.com>
References: <c6480a20-99f1-42e5-a7fd-f04ee8ab6b7b@clyso.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Xiubo,

> No need. I just updated it.

Thanks for doing that, and for all the testing on this one.

Aditya
