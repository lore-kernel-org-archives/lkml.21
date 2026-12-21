Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834443;
	b=4Nhy6aPW1t+OBQubUbhIAD0h889FtF5GJb6cffQNhyVXtRbnN5+1s42C4DEH0ri63Ito
	 9+Jfhp8BGCcvUvYuHlBMZeN5tZknc6TcFJynz16UZHr3ihRpyxkFNieEVpCcMXECnpv1L
	 bWbdX0P5PVDZT/pMWfGB0E/KsoQS5x0u/quChhRQ//wFigxA3AdBdRdjne+juezVmjUpP
	 rJgwkQW+XCiQ+2tJiy7fTZlImJH1gILyIkB8klUyMPrPZSLOOsGx3RCkOmhofjrJKchfj
	 tBj9hQj+xqiYy+82KhSQtaFS979lM32PlAbjt/sHqZGxVqhB6R18UR4dDJnoMd3ZKIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Nn5oAuqILSwcT3+e/0JAIbzgszFyvfTi7A+Cr9OFnL4=;
	b=H4ypTkNI9nSnYQ4LgGjGTu8QZ3SC3HrN1Ve8yuFvK0vDqdeeNhZiSjtG7rgoDYZMjry8
	 EmByU4Nb7GMCVltFBHPtbYbmzy/xnYm1K9Fntp2OSR8L8cKHIHkrG/WSQ4EfqOMWle6rF
	 aMeJ4EcAF7pf22X4GGkLn0K/LjL+6ENjykz/6rEoLrOEZ7S8fYQ57T8E6DfI21yUYVDDA
	 +Tf4O8MlSdGSOZy7vHaRq+QYtwJegrKuCeJL5ZUn0PATQMLGafzJex+zjHPdHTPw/DPm5
	 E+E7tNY50EdDKIgyLkG5QigHKYFY4647t7RaizbLRhwPu5SNhgFygpFCzZp2gIUg7QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qE6drIbd;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E2F606A33D
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03E2F606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qE6drIbd
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bb6edcff86so1367867a91.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 22:27:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797834442; x=1798439242; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nn5oAuqILSwcT3+e/0JAIbzgszFyvfTi7A+Cr9OFnL4=;
        b=qE6drIbdSm+NvpdUy0uVcT7NHaxp2ExcJXH2sWmGuizwyROUBFnO1jm5XtJcKL3A6X
         HhF8xSw2zQVR5uBTyW7fH4L2txqHXQoBAhltbetGuK1X4SDz5RgcY8NxdUjMDHbFu0a9
         RnSmBCgoJERhc1ZRY4ySyHA/bMxfDQVhHuvaaHbmP0ZfkdzHiv49qZfwy4eMTFvk55sj
         v46YbYe9OzIPvCLv47Jo6k79I3brvLuYtgZPzzf2YUCJ8g+GCTPK/ZZ3jYAlQ/M7BlCg
         J9f7g1EsqEJlRX3OWNWKfd81uSslvmS+U97+g0OY7dnCNpiINRhsy1ezOutXsLdWF3HP
         VACA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834442; x=1798439242;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nn5oAuqILSwcT3+e/0JAIbzgszFyvfTi7A+Cr9OFnL4=;
        b=hPMoj3ohL/m0A093iEj3QDPQP8q8EsOvCll1UUgNjchvfy6lGYPxnV5XBjzkDAgqPu
         jMntizo8/hBqoJQQ8RXj7V3hdaYEJVLaQgYGdYsiM9XcIFF403zuheCPi/UTuoyuamtv
         iIM2V0NgtgAJRWJMaLaAlqQg7yZPvr3fo/y5FJ279MOat5ZYqyGr/pSxQyp/9ZIrYuBx
         Ne/c6IgeNPIGgC+BfKgN6yOxbkOZQ98xSVYi9Sy6UOm81dwPUr4FSoMVwgX9PFCe0amS
         NwfrUAI6tGAFM0QlcVpRcRrnxjJjEO6rpSErNlufBoEWCI1rFAfKEBJqhUQA5+Gy+eND
         ck3w==
X-Forwarded-Encrypted: i=1; AL+hErG6HrIfo7W3kxuXYp4VW0cRXxcRU32MVXe8zq1e1rIDw4we4uwj5JVo1sktpjvNHqHqtYUY4iqrWSipB9U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJSRfmdTP0BGpTR116jfDB9lehHmSAzR8GZOXGXSQ56ze46I/Q
	Pow4XOPE7+/5eeniMPhVR63GtuFiezjldprjZ83t2xXcYggcq9t/NPT+UXm6X5brfYkCo8+tf+e
	ggqcJePdWPiTfqCLDsTvLz6j5VbEKy4nQdw==
X-Received: from pjhk93.prod.google.com ([2002:a17:90a:4ce6:b0:3bb:7778:db05])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2704:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b9b6540e30mr4380153a91.3.1797834442199;
 Sun, 20 Dec 2026 22:27:22 -0800 (PST)
Date: Mon, 21 Dec 2026 06:27:21 +0000
In-Reply-To: <20261220145252.12310-1-runyu.xiao@seu.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261220145252.12310-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221062721.3267342-1-rathodpriyank@google.com>
Subject: Re: [PATCH v4] PCI: shpchp: Fix poll timer teardown and cleanup ordering
From: Priyank Rathod <rathodpriyank@google.com>
To: Runyu Xiao <runyu.xiao@seu.edu.cn>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jianhao Xu <jianhao.xu@seu.edu.cn>, 
	Ziwen Wang <ziwenwang@seu.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Runyu,

The two-pass cleanup_slots() split (pci_hp_del() before draining
slot->wq and pci_hp_destroy() after) and serializing the SLOT_REG(i)
masking look good.

One thing I'd fix before adding Reviewed-by (matching Sashiko's note):
taking ctrl->irq_lock unconditionally at the top of shpc_isr() puts the
spinlock on the shared-INTx IRQ_NONE fast path and lets shpchp_release_ctlr()
hold it across up to 31 MMIO read-modify-writes to SLOT_REG(i).

Since ctrl->creg stays mapped until after free_irq() and INTR_LOC is a
side-effect-free read, checking `!shpc_readl(ctrl, INTR_LOC)` locklessly
first and only taking ctrl->irq_lock (then re-checking ctrl->irq_disabled
and re-reading INTR_LOC) when non-zero avoids that overhead.

Thanks,
Priyank
