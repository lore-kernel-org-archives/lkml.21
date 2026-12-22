Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797912977;
	b=mS26a03XXplO7kTL00Exv03kan1jOg/h7onkhb4vsf8VIDkm44+Q/yTp1hqJ7zfuIiEs
	 65wM/q1yOW2oX3qmzU8Ok3IXr1604ESvRt/6++oO1C0Ixo6p449dtaYVg+lifiV1sCrlH
	 lme1OwW4JtsAGBFhOxdP1BRs4EJEs6/oiBmVhzFzw6GFEajuy9eX28ZSN7k/3lQJeUFbp
	 +v0l5JQIV8o3VfVWDm2fPkKYnKfrWCx921lZqESamgU8FzvBNTesvUUEN7JzhW1UN2U/Q
	 uUh7HVUlboUytd+hHlgWM/jZ3Z69QyWboNAy3LUVQyF1PGqikoNXbZM4u3t3e1DvAiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797912977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 In-Reply-To:Date:Message-ID:References;
	bh=H4sqLZtdJsLzaB2sJJ6ngq+1fpHnGDBmtfVm3NlP+Dw=;
	b=DyfjceL/BuWYARYCCHEyZsd27N/uwodLLFqeiAPObvKlesL/zjHLBmex+8QPOmvIy/uo
	 g+CeQR/Nh8HZ+I8eK/yGOplFZN0A6+zUHeptc6u5DwvAGn8Euh8+u0hMWvXrUw6KDZlcp
	 NxW2+6fbfDr97hBMxt2g6pt2uthO/pYQxLnnOvaWGqNCXYuXdECCkaMx/lnkD2w7r3bPQ
	 +3YK8He/FQcqJF7QxIIHPE2V0Q5WEQaVQmF1dxourfmp+X9UTDZzFepJmftIf3DAwoqlT
	 aXyZWObuI4DAQmkh/f1MPlRPidpXvVFo1xB8ieiVMzyObkd7TXi+LP32mnCzOqa06xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e9ZYfDDl;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6557A606A683
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6557A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e9ZYfDDl
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso256463b3a.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:16:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797912977; x=1798517777; darn=vger.kernel.org;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=H4sqLZtdJsLzaB2sJJ6ngq+1fpHnGDBmtfVm3NlP+Dw=;
        b=e9ZYfDDlToKMiPy/75QeUqnBx58qEdZzDYOA1LavgKRFTQpoS2uV2GI0YGaxCgpjsc
         qdo9RrZ3csuFWqC3AwTdqHlbor/PpQ0RE03Q4rBh1gZjqwLXvYGLfdSls2zAuTyv/ACs
         +MXjxBcUBlHGS1qWwLZLYNTzeAQyqG7EODsGPHK/epwNdgxkzjqjeBXfY2Ayqt4FeFCk
         l2TYNZ9A8COnLtrI9fKDavi2gYdZz38btLwF/TbszKZgvbNfiQuV4oF0tNmdh+NitYGV
         bYevnNyDs5xfkj6EzycJyR4T2HAcU0QEzeVGlQio8XIvYhS63XSVLtFCne74z0X2GCnv
         jyNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797912977; x=1798517777;
        h=references:message-id:date:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H4sqLZtdJsLzaB2sJJ6ngq+1fpHnGDBmtfVm3NlP+Dw=;
        b=oM9dGWOIwmVfCYcC7IYU/p7X/Fpm2V93gaZELtSOswaXOkOs9c0Sn2JEpGCT190wHx
         YMCKlN8mSAAEJ5MpLFCvBo/DSAlfkOQTaep2jsPN+IKjTiLispMhacMKp+n0K5FrOw6Z
         Wde8ELdKhT7JM2s0Tz9PlsYBoa9B4Rhonlxl2c52qA4MDSOUpEwVLryd3HosHgV/vrLW
         n5fU+mT9P1urNQZo4U8rwk4XhEDssM8Osyz6ICv5EQkluLrJTiLhaWAI+yEfuHrj8t7/
         jV1vYSRkLyk7k2PH7dCIIXqoX62HrG3qp9s70nIESBVuvTsnfoBdVKemq2GtoBTMM+oB
         h8bA==
X-Gm-Message-State: AB4q+uHo/2drUph+F14h1ddAOOlZpUfEj0i4MSQcLtslq5Oe0sTe5tul
	RMsR02C4IHjWxyAFuvP6Fu36Yhq/rXqY/oiGaloSus6qIvMR/z+Fxf9x1dAWAg==
X-Gm-Gg: AZFdTZchb44UPAr1J7FgCpy2S4Y39kr4GlfrZeLIfbscET/KvMrk3bSabNvP0DdX2Su
	gXVQADszgpJZ1G/SOYcf/9hHyV4DAbpZXiY3M2dm69sgcwHTTpcqJiLfZid3YOG7dyyp+P/6sJM
	/USE1vt/ukZgd2l96o2Aay0qdhFb3wa7r6dgsel9Ps/mQRis2Ytvlg9tKtM9mv21uNvlLqFLrtd
	nOSiQtzFhsolpnqyH/Mmbv9YRQZaEBR+thdEblz4GBZFpJEbBDZG3EaDBsNcTituDFpVJE6ap90
	4iGV8b7E07Ld16r2iq2zFsz3Wd3jBloVQK79a9gNms1sGEHQf4XIbdETDgBe+2JY0mSPS0UGQeJ
	gccJNnHl7jU4NnObHh4D/nF5xdvqCGbqXMu6lMgIKB2rr61QcMkSuwOj1DRkIBU0o/kf8FsRRkX
	Fygj7giUf6VFEU8rrpV0BJ+Ou7v2jWQfaANvNagBYBz+gEAQBOnr2ZHnQkGPIky8FIUdDhqmZy7
	nRj4B2YEM7gH0ZGW3/4ymfuXoUtOctiYJfAoNJ0VHIpoYkMRvpA56fdVgxO14tUWF65n2QJj3dI
	2Z19s0I6IZbwbk03GOu6UXm+VbtPA+IWjs6/Got5lunouM/p37AIUaPLGNLjERgoASqQAQ==
X-Received: by 2002:a05:6a00:aa0b:b0:8dc:85e3:abcb with SMTP id d2e1a72fcca58-8f26f675997mr1311473b3a.3.1797912976533;
        Mon, 21 Dec 2026 20:16:16 -0800 (PST)
Received: from pve-server ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462928c5sm6908891b3a.51.2026.12.21.20.16.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 20:16:16 -0800 (PST)
From: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
To: Erhard Furtner <erhard_f@mailbox.org>, "linuxppc-dev@lists.ozlabs.org" <linuxppc-dev@lists.ozlabs.org>
Cc: linux-kernel@vger.kernel.org
Subject: Re: WARNING: kernel/locking/lockdep.c:4448 at lockdep_hardirqs_on_prepare+0x26c/0x330, CPU#0: swapper/0/0 (v7.4, ppc64)
In-Reply-To: <adee3157-3c1a-4659-bb75-b5cdf6a8afa3@mailbox.org>
Date: Tue, 22 Dec 2026 09:35:47 +0530
Message-ID: <ld5ic63o.ritesh.list@gmail.com>
References: <adee3157-3c1a-4659-bb75-b5cdf6a8afa3@mailbox.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Erhard Furtner <erhard_f@mailbox.org> writes:

> Greetings!
>
> Getting this on my Talos II on v7.4 with CONFIG_PROVE_LOCKING=y, 
> DEBUG_LOCKDEP=y:
>
> [...]
> Console: colour dummy device 80x25
> printk: legacy console [tty0] enabled
> ------------[ cut here ]------------
> DEBUG_LOCKS_WARN_ON(lockdep_hardirq_context())
> WARNING: kernel/locking/lockdep.c:4448 at 
> lockdep_hardirqs_on_prepare+0x26c/0x330, CPU#0: swapper/0/0

Thanks Erhard for reporting it. This has been fixed by this commit [1].
Note there were other fixes too in that series. But if you are testing
things, then you may as well try it on latest mainline tree, these
changes have been merged in there too [2].

[1]: https://lore.kernel.org/linuxppc-dev/6a02babe73f316616cf829af3ddbbfc61fb4066a.1795603946.git.ritesh.list@gmail.com/
[2]: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/arch/powerpc?id=2a1d5fadcf6989956f9c4885c3451864cf0db560

-ritesh

