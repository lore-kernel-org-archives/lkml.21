Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797033802;
	b=CfXQXFsfp0nhWRMPLdYv40HTu0QhLGX09GE8wtywlMB5gH2z9/LzrB8LOcoJwiVHqLZp
	 j/mTpqch1AZy+xS2WSYhwgLXg54dNWPuCGfwXzJOpcoDtBDrRsj4s4kgszBkXTWwR5G+p
	 BXHsbi7/8UnP2XbTaNGEez0Myf5/DokdmyR1t70vfZDm/1LupQhCmOz9CfhfMpaTEfNoq
	 V26YIanev26omM6ukInpRb61lqSNqDiAIPczJwl5sl1N46XNj0BZH9iWXujU0mTKrWQu4
	 HGxq1pH20wbh1hJ5PwuRYcm6UwEfy8fUwNG0hCTXQ5ql8ZwsLVZiwWR+1681AfxpUMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lgyPh5/hYPH4AoGy/BVP8hs0UC0PLAjzlB0HJz3rKzU=;
	b=jxPqrrxWgRhlyNRYExItdrok8UAxaVfzyoJowjJKvoUnuDt2PjlHEQuGxzLRglbVTwIp
	 SLSYamTgr0mDWI0hxCxxYS3PQnPP4NsrS937GqesytsxZRGshxBR0DNj1vl/UYzS47Vyd
	 Dfc5qjNx7iy68pYwXZGUFLXqyzs1zGPlBrJKBgoupViGFvYKx79t2eVWzf66eVNkxO5yc
	 Q9uOp8jd3DBfY5En2AClu/5ViHEyLLEKh8v8o5QYF/wTA6c6U3Oi9KGFqdNMalbVKbze3
	 mNXVcd/vc5qWz+wDWugsNeyCiTRXu8V9omGTsU2fCGsNB498NdHUorlzM1VNVjLte5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Cob+J6y3;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C814606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:03:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C814606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Cob+J6y3
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso1200604a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797033801; x=1797638601; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lgyPh5/hYPH4AoGy/BVP8hs0UC0PLAjzlB0HJz3rKzU=;
        b=Cob+J6y3U13CNiW+uSPIdHGsoTi0YowWgHx4IG1wLgDcR8qBAOHtPCBIaeQoDMV9YY
         MMCh9vcN2p/vlkY/xzcuxNzQGqTzkxxt1KFLBNp0zhUHheNn2IDi4bWhZK9yeVIg8ZMt
         Tzz5ARV2PugAWGSelpUHBOe60svNmdu5+CiO1FG2nXcw35bjXSXjms2ytVw8Fqm4bHgE
         WuI8qB3MY1Y6dwBCvNRfXOVG+5KZh84mosfzn+4XSx1O/uOSpXXvtmWAcmRfYCeJm0PO
         n+epB54dP82aXRWXGaNf3ddhDQ5UjpLqBJTbeKuVxRmm5GMnzfYnC3Taq8j3/whDdLAt
         HYhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797033801; x=1797638601;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lgyPh5/hYPH4AoGy/BVP8hs0UC0PLAjzlB0HJz3rKzU=;
        b=kmy+uw3c8RKc9GRaSEThyOSZYPrlgC1nQDg8R/v4De9ZHKtgDKNosOUY3TMCMhn8PP
         zuiyIwHdaukCsgnWdLJb4Hf2J+5jmE74TwGzzMDjQlHo0B01X5gsgRdaJyeFR5ifVWgU
         TYaaK+GLpcQdNqXDTR56NuinHIt5oo1UwyvgPIY/BCIHQQ2qOBoN0y6K4u2JXP2/bJsd
         /AfOyKvnqi3eZWq1LQCJlQ9ul+0YebXQC2+HLW69UxA8mJ60K4lqqih3G61yrzwD6V0O
         59l4sfSy2VJb6RaZQYrzMtccE0QZCmmKuDQUNSQd+IqvZMHWXoRPECvEmr2/zXQtJ+wY
         KYzA==
X-Forwarded-Encrypted: i=1; AL+hErGFx/yvwFl3F9GIWC4jyRLQxfdnXfTPSxijXsyWDbmaMYoG2ny7vLbYnRk0CzgsXQjyoi+vQy0xAnqjsTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmBud5da+DD/Rj7OoM7kAT6h8i7t1Flmk0adm5sYK+9pgUDeGJ
	xPz20dvuB3l02gMBsbn5ouguzjk5IQzh0cTBMdTLXqNz7/iRDg+ZdDjp1M4jKuHR7PFGuYj/iPb
	gvbMM6OxNdSEMsnJpueNuw4XNoNCWo4H4pw==
X-Received: from pjhu34.prod.google.com ([2002:a17:90a:51a5:b0:3b8:6470:87fa])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:35c5:b0:3ab:e588:c275 with SMTP id 98e67ed59e1d1-3b8ba7e88d6mr3571661a91.20.1797033801197;
 Fri, 11 Dec 2026 16:03:21 -0800 (PST)
Date: Sat, 12 Dec 2026 00:03:20 +0000
In-Reply-To: <20261111-erst_missing_id-v1-1-ac12ba315d3e@debian.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261111-erst_missing_id-v1-1-ac12ba315d3e@debian.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212000320.1071426-1-rathodpriyank@google.com>
Subject: Re: [PATCH] ACPI: APEI: Fix ERST record walk looping on a missing record
From: Priyank Rathod <rathodpriyank@google.com>
To: Breno Leitao <leitao@debian.org>
Cc: Kees Cook <kees@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, Borislav Petkov <bp@alien8.de>, 
	Hanjun Guo <guohanjun@huawei.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Shuai Xue <xueshuai@linux.alibaba.com>, Len Brown <lenb@kernel.org>, 
	Liu Xinpeng <liuxp11@chinatelecom.cn>, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"

Hey Breno,

On Wed, 11 Nov 2026 07:50:01 -0800, Breno Leitao wrote:
> Remember the last missing record ID in erst_record_id_cache.missing_id
> when erst_clear_cache() is called on a failed read, and skip it in

Nice catch -- breaking that infinite walk against buggy firmware is
super useful. One catch with keeping only a single `missing_id` is that
if firmware exposes two bad/missing IDs, `erst_clear_cache()` overwrites
the first one so they ping-pong until the cache hits 1024 entries; it
also stays sticky while `/dev/erst_dbg` holds refcount > 0 or across
standalone `erst_read_record()` calls, which could hide a reused ID.

Tracking cleared IDs in the cache (or keeping them marked until
refcount drops to 0) would cover multi-record firmware bugs cleanly too.

Thanks,
Priyank
