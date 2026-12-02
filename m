Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214524;
	b=3sVTjNwnMs21Z2f0IHodQHH0VvX43g7XwfaNzDGJRD2RLEHHs75OAlpzxX+nVMYfNyRw
	 JnOdFDSJkUkRqfkaVYc2Mrp2aRtmfA5ShKDNSqae6QUC68dQcU93wHAnNgaaiYVabEpnb
	 ZyVPBAkJAmWOoiFmTnOCXM0/pC2J4wJtbeOuYpdH9VLl0+nOkN+/ygDDDU5TWfZ72tbCD
	 wHbE8hRx8fT/Ku3A6Fds7oX4Mw0KYkuiy0t7tlLpVJrz/rYKB7kEzfGc4YR+fpRWnQW2k
	 co9ZCp0ZRCX8j4qNZUmexrKgk5ZM05LSHc0I2Klv/M9ZPGFtH+aCYQfiImDomvbrusg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Developer-Key:
	 X-Developer-Signature:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RmZuP90eSSKXkhhtlYLFuDbxxqwkLEZK8ROjOvC0kCY=;
	b=LBLCpgc4owp+LHR0GEMrU2HtdVm833/02Hh0qKKzxElYNpbPExiF7Ioww5NXYa5L50t2
	 qe0vP+I+l1UM/CSA1wXmv8XvTjxPH/H2JJ+pEEBPKiHpO+3nkBt8pmxO+5UdXjcRKwuJb
	 8K9m4ZDzE+mQUUquWM/XhJ9aossopBZZAcCmXteww81dQIhTmJfMZeXudtqSLdjk6pLJx
	 Y+iOWjC//mRmP/VrdjICY+sMN/dov+7jJ35VWSZNw85TrLGjo/ertX/At3yVCXxqPrLHv
	 xGdb1J2/+ou1oimq4p2FrWD5VIWGj3LghwPbVU28ESIKrdYrQpbIxc0bHRb7vUO+Gog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ardb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UlBgwrOM;
	arc=none smtp.remote-ip=209.85.128.70
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com [209.85.128.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA26606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DA26606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ardb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UlBgwrOM
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4ad3d35e899so105081895e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796214523; x=1796819323; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RmZuP90eSSKXkhhtlYLFuDbxxqwkLEZK8ROjOvC0kCY=;
        b=UlBgwrOM+EPUexcAzL9G2X5SYmnV6oGbjqd76ySRcVNBKIpuUZLRqF5fYiGRvet9SD
         zKkelRvwaRZVk3HZH+3r9O8XtYWIbIyb4hk0TUubvHFS5sq8XA5wX3mfH2ZmsOjcX6cW
         vOEc2X18UQERKSgyPPIRuRLBeB9cIy6Tj3z6yM/8C1rkVQg4Cahz/ydrLvnGvwVshMRD
         Tobc1sq7xOALFuIz2N+4KjzwnY1wfJg1VBEbQojqBJVuUvSnX9iVh4qPqglVsuBP4U5+
         C6XZsNo/DVBZJOIQakP+9rF7GS9mTPlGQ1zBO+iQbktOW2W/JffVicW4Q5+wAocEUf8h
         E9nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214523; x=1796819323;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RmZuP90eSSKXkhhtlYLFuDbxxqwkLEZK8ROjOvC0kCY=;
        b=H1Q9fcaofXd8vbhLXzS1ZPWz3pBJvV76iqZ7y6+Fq3m9AOjj6/IkRA0++Afr4V3Xer
         mquUmzCcBK5S+ydEyp/MoxwkOFgOpzr2Y7HhDtCSQsC0J+z7BxiY32tm9CumNFKiPcVU
         TVgvTEGKlqnAgG1bWslrmbASvESVjhWG2wjhalngc3pu5RNOSXBDY0dpesZzLwXi6yH0
         7tkwyypjcHvF6cYNa/VTAydeifAt2dToM4/l9xiNR4UlBpYwpv7VBg/7aW28nfMKzePt
         zuUYXjQr3xSd4ypvgg7YtLInE41mGI5z08bXW0oCzEAxrmwoyi4Q0MrpDK0acOZbDu4F
         Zyzg==
X-Gm-Message-State: APuU4Z8jEHqA/NDf/xPWGjux5UD4dt15Cy6Mh6b0tErZQewgCTLSRhti
	+lZEACyrDquMW4F0PySSXt/CQKk8LoDBBKS5crxbw4VA+IOzL02g2kTzRWYPosNb14rL3jxvgg=
	=
X-Received: from wrrx12.prod.google.com ([2002:a5d:444c:0:b0:4a6:3bea:7832])
 (user=ardb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:600c:a0b:b0:4b7:6a8b:9df2
 with SMTP id 5b1f17b1804b1-4bb8882432bmr786757155e9.25.1796214522438; Wed, 02
 Dec 2026 04:28:42 -0800 (PST)
Date: Wed,  2 Dec 2026 13:28:00 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Developer-Key: i=ardb@kernel.org; a=openpgp; fpr=F43D03328115A198C90016883D200E9CA6329909
X-Developer-Signature: v=1; a=openpgp-sha256; l=1081; i=ardb@kernel.org;
 h=from:subject; bh=OMuQOo5ZP9F4M3raSmoshx0Guko5V31qHry+T5c9Yh8=;
 b=owGbwMvMwCVmkMcZplerG8N4Wi2JIVuA70LEgzVplmxOh8Ulg428Fm+5eT4522b2ji0vWgv/R
 fS5zX7bUcrCIMbFICumyCIw+++7nacnStU6z5KFmcPKBDKEgYtTACaicpiR4UfP5YUvN/+I+1dx
 v7dN7/qXwrwu5T7WjetP+h3xyO6tMWZkuK2nN/ei4P7Wm8c27Z4opO66sopl+vTDl4V2iN/XC5T Yxg8A
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261202122759.1436053-4-ardb+git@google.com>
Subject: [PATCH 0/2] x86: Fix bloated SafeRET fixup alternatives
From: Ard Biesheuvel <ardb+git@google.com>
To: x86@kernel.org
Cc: linux-kernel@vger.kernel.org, Ard Biesheuvel <ardb@kernel.org>, 
	Borislav Petkov <bp@alien8.de>, Tom Lendacky <thomas.lendacky@amd.com>, 
	Thomas Gleixner <tglx@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Josh Poimboeuf <jpoimboe@kernel.org>, Pawan Gupta <pawan.kumar.gupta@linux.intel.com>, 
	Atish Patra <atishp@meta.com>
Content-Type: text/plain; charset="UTF-8"

From: Ard Biesheuvel <ardb@kernel.org>

The SafeRET fixup helpers are expanded into the entry code using
alternatives patching, even though most of the code can happily be
placed out of line. The remaining logic can be expressed more
succinctly, resulting in less code bloat in the entry code itself.

This reduces the size of the alternative from 67 to 25 bytes (or 49 to
22 bytes for the NMI variety)

I spotted this while working on RIP-relative codegen for vmlinux.

Cc: Borislav Petkov <bp@alien8.de>
Cc: Tom Lendacky <thomas.lendacky@amd.com>
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>
Cc: Pawan Gupta <pawan.kumar.gupta@linux.intel.com>
Cc: Atish Patra <atishp@meta.com>

Ard Biesheuvel (2):
  x86/entry: Move __FIXUP_INTR_SAFERET fixup out of line
  x86/entry: Implement the SafeRET fixup check more compactly

 arch/x86/entry/entry_64.S            |  6 +--
 arch/x86/include/asm/nospec-branch.h | 53 +++++++++++---------
 2 files changed, 33 insertions(+), 26 deletions(-)

-- 
2.56.1.915.g69d5ec7298-goog

