Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798830132;
	b=cqkI2aW/R61DCBKR5s0F8m+coQh03ihv7FM2pcwTe4ZIhDZL5mvqJKZwTX2s+8zXQFRm
	 oavhMeJ2ugkMftM5acPt/v+jP/DGG7EduxF7v8+AaDS2IgRmh8vi/O7s2HiGQ/OM525f7
	 5U9WAZ2Cr9J06jCx4CCOh9a3OCNoOOInyTXjWhQ9lk4yrZE6f90CeV3YuPEa8wqRgdzTp
	 v4DkHf8cjYf0TTjW/bU/Idwg2V5n3lfL0iB01AEgIELUuPAAdxDDJuq6KMT62L/X5y88R
	 tmJG5xTQ4NYAUiK0cmCD6a/+MazGl1U5HzIQdG3NPr6yy1TL9/5Xhr6QgPk44VYBRJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798830132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=14eSbvn8WmieTXd9N9fPzabc+x31AP/TKMDO8QaKXX8=;
	b=d4qm+qqbzSEkY6dccoynlRhHyqjsN0hW3oOn3vRgplRPuYKT2bkuocuhGp2FN617ejnw
	 BFwlt5RkpaclncGYrPDnhqGzO5IsYut7othMy4UuhlZ64kXLOQ/Cab0TLIbUCPnSvTS0o
	 dhWjE/g4NpvclWgNoFyyJO3I/+zetfC/tcuenIJX9h/XcjJlnD8TEq6Jp+pVZOzoLRQMj
	 1+KHDJ6Fd94B92e7uSFtFpOAvYRDx8gWtgflYJAyU5xeuZreqpPNvrVipiZCfeqIpqDr/
	 Jkbg1PA7IElLoMf3Oifksaira2LgZlP3JcVzrbbUxjj8AbcaWrXLyVOoJ263wfhzKUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ayVyGB9o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97638606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 19:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97638606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ayVyGB9o
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c56c8410f28so1671199066b.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 11:02:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798830131; cv=none;
        d=google.com; s=arc-20260327;
        b=iURp4OKi4k1/fYqRzduV2HdQAzV7SDwo+d6HY+HDeg9Hjsh9yex961NMVqVSzQQvut
         1GjLwk1sKSYCYkVd4BAl6ZbGqYQESDsxj/dP3CrG+JSWrvPekGNmBr+kB5TxgkrSz4K2
         jf/48ic15CjuPWJt2zEOzaVtCgiUpseIRwSEEqqPUs+SVAdSO/dnJt3dx3zlbtz9RRJG
         S2yVc+6hwDBQdoarKKgmlm/Jp55ku4PEEzMtHnnshgKQLg+CD+WEhcVVhnxB1KrnWK12
         gvc+UCaYXF1llBnUhUizYEr2JPkv9rDq6qoZF5EjWW0tEwdMUBEf8hUlLd8+Tk6g5RnB
         lTcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:mime-version
         :from:dkim-signature;
        bh=14eSbvn8WmieTXd9N9fPzabc+x31AP/TKMDO8QaKXX8=;
        fh=7E0wFz4bQS1JIudskWS29kFB1o+wHJnzL6jFTGW4zKw=;
        b=VwK+chJ/XzMgYM/g1mZeJs5DDyMy6zndz4hmWXApTNds8oLZXhW3Ci+G6HfRU0UmRU
         TdeVnk89adfb87RExhke2LILQ1JfMCGavj8E/8GsYrJjmV3sLb42yM+IrrwxM1exiGq7
         tOaSXTWtXfoec0D/k1nWSwWk62MfsLNLYn+AIBi768oFOStJsiIpVVQS52WlXII+RyRa
         /mRVUZblvr07AA7sLBfRLSO5V+NPRJ4tjMvGVuZ5xj1+lk6zY7hMGYSk/0Nw3zeMZ5FM
         nF/ScQZQ5d+FR1ulcnVfA8BPb81Tns8hoca5210DJb9yAZa8+vFU0IHVilg/HeDESszP
         sPng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798830131; x=1799434931; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=14eSbvn8WmieTXd9N9fPzabc+x31AP/TKMDO8QaKXX8=;
        b=ayVyGB9oKtz9PaeJsKvqd14lpSl1dLNyca+1bTRb4TJFpIOWTu9U0oue3Qg0sD0U6p
         OjpJYtrVTVFR96aD2f8l6+MEmnABD+FDcuJc60THV6Jk+ELZElpiRvz7u2cX1zwW92GZ
         dVSX1i3KB1ytHaunh294BI+XntJe2IJO9rhehU8s67f4+g5XDGKaVgy6gfzh65Z7sNF/
         rhZ0NxzOVwyGgiUaJAFrjdJuC3zHn5HBkhfCzwJJ69ivrl/jzZeiPdZhECtuDCyS762G
         aS6J63nvkQ+HtAKOTRdTOoB65p3EsjN67XZkveGJc3G7ZHYuTDZmXDmnXcXyTXhahRZP
         fpnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798830131; x=1799434931;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :mime-version:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=14eSbvn8WmieTXd9N9fPzabc+x31AP/TKMDO8QaKXX8=;
        b=e6YcWDrUKpZbj1ogORJ/aZl2vmDf+/ZrPPyHj8L7SP1fSy1TW7uhEjRFGVMmtkHlLd
         xLkOhdPpv7ue5M/mqHN1wTL91LCH9LrpdxgS05MglZP/Gq93za2UFR6ILCLCFcZ4PdI5
         KNCO5MKJmvX1u2nkw5Ive+1ZaFUg+Z1fAMaVnXieVnWJ+E9Au5kFhOdXJAEHNpnEZHha
         0iOXBk3Nfx89kYQAvOUb1z8ubEhLZtak7OyBzbAlQ1t3pd15aA3m2JFlX8kYlRfWPkFF
         HTyi4Ag0sOLv2R/aKYbOmkvo6onPfZlzfztWeFX3dsOn3bMS0Mq3Ggm3XLSCZDX+eX4q
         CJxA==
X-Forwarded-Encrypted: i=1; AL+hErF/GUvQyAGyeJ+QDvCCSZrYkAy9zKAWlTkuqAyNdCqg4jP0A1PfaOcP7etqL8FMAjT+zSZFuMwJu9PZtGI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzwbgy7NJ4A+hvN+q1uZfBSyp0qWQvwNXfmlu4mFPn0hoecgfz
	e8NYUSpGvzr9dDdG99eH/sSmuruQ9X5tgIJ+9cJea1KBHA0QZrDsPRS4bExbAa/QdbK7hhZDCRw
	k7iVhFao2PYo8Gqqe3dk0uKrlM8WPiGWxSUxG
X-Gm-Gg: AZFdTZdF1mw7+Hq43aOnhRal4hZT5oEfHwkWvvSdtLqQvLfiMKJ7kBklCasi7dB/slt
	ZtqWuV2dPDJ9tmtIdBMliuJ6pMcqucyq9G4xdTGXyHELJHDWC1Ux0wLaMfmQRPIvV47nagWgdCc
	e8CFIXhP56SZN/m9FL13AjnjrNJ10SiaYzVYHwEDvW3ZNNa1bTIZ6Uj5RPGa/aXC7I1aVDK41Vn
	3G4VusWzHXWF2eVoxf8wZvLzsguwWbiYxGhFCc0cQOoY0LxP9p2aU0aOPRGOXVvTZCl9fgpw7ai
	Brk2BAw27RxXTCnOfUo4es2QlLrevIH+B9PnJbRy8e3kowLLk98D44Dx4YYYvK/VtM7CkF+LoDe
	3pJmNcVZ1fYdQwniZpx1zqBr1m6WqiijmO1n4vSRpYL+cP7RzWLZQc84WL/Fe+tht2QcaTFjdzk
	AtY9uaQN3VkobanFgWmuCgXKLOWz6MaHjfm5A=
X-Received: by 2002:a17:907:859f:b0:c4c:c62a:b9b3 with SMTP id
 a640c23a62f3a-c59ea825753mr2032944166b.22.1798830130793; Fri, 01 Jan 2027
 11:02:10 -0800 (PST)
Received: from 844359873254 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 14:02:09 -0500
From: Marco Sousa <marcomsousa@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <azfaOuiCn2VdvDaE@wunner.de>
References: <20261231-pciehp-no-hotadd-in-suspend-v1-1-f177211a5855@hsal.es> <azfaOuiCn2VdvDaE@wunner.de>
Date: Fri, 1 Jan 2027 14:02:09 -0500
X-Gm-Features: Aa3M54p4zXOwUsxrYosfHajeKBZrJEc4kOvAy6KKGPvKl3Snd0B_03JwOxfydi8
Message-ID: <CAHRsBfbgfPMpKtX9zzu6oarFhQAPg2EfasqjRiMJO83+5xkCqQ@mail.gmail.com>
Subject: Re: [PATCH] PCI: pciehp: Don't add devices while the port is being suspended
To: lukas@wunner.de, hugo@hsal.es
Cc: bhelgaas@google.com, rafael@kernel.org, westeri@kernel.org, 
	superm1@kernel.org, linux-pci@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Lukas, Hugo,

I tested Hugo's patch (applied cleanly onto v7.3.6-arch1, exact
diffstat match, local usb4-dock-pre-enum workaround disabled,
pciehp.dyndbg=+p) on my ASUS Zenbook S 16 (UM5606WA, AMD Ryzen AI 9
HX 370 / Strix Point, BIOS UM5606WA.321, 0000:00:01.1 [1022:150a])
with an HP Thunderbolt Dock G4 (8086:0b26 + igc 8086:5502).

It prevents the s2idle hard hang and the "parent 0000:00:01.1 should
not be sleeping" race from the exact failing precondition
(0000:00:01.1 stuck in D3cold with PCIe tunnel 0:5 <-> 2:9 already
active and 0000:01:00.0 / enp96s0 absent):

  [  175.215832] pcieport 0000:00:01.1: PM: calling pci_pm_suspend
  [  175.216968] pcieport 0000:00:01.1: power state changed by ACPI to D0
  [  175.221269] pcieport 0000:00:01.1: PM: pci_pm_suspend returned 0
after 17699 usecs
  [  175.221394] pcieport 0000:00:01.1: pciehp: Slot(0): Ignoring card
until resume
  [  175.251290] pcieport 0000:00:01.1: power state changed by ACPI to D3cold
  ... (Last S0i3 Status: Success, pm_wakeup_irq: 9) ...
  [  175.291025] pcieport 0000:00:01.1: PM: calling pci_pm_resume
  [  175.292023] pcieport 0000:00:01.1: pciehp: Slot(0): Card present
  [  175.292079] pcieport 0000:00:01.1: pciehp: Slot(0): Link Up
  ... (0000:01:00.0 and 0000:60:00.0 / enp96s0 came up at 1000 Mbps) ...

Tested-by: Marco Sousa <marcomsousa@gmail.com>

Three observations from the trace that may help with v2:

1. Why this happens even with pme_is_native() == true: 0000:00:01.1
   is runtime-suspended in D3cold with the docked PCIe switch already
   behind it. pci_pm_suspend() calls pm_runtime_resume() ->
   pciehp_runtime_resume() -> pciehp_check_presence(), which queues
   pciehp_ist. Here pciehp_ist ran 68 us after pci_pm_suspend()
   returned (175.221269 vs 175.221394). So pciehp_prepare() blocking
   hot-add before pci_pm_suspend() is what prevented the race;
   disabling interrupts + synchronize_irq() in pciehp_suspend() alone
   would still race unless pciehp_runtime_resume() also suppresses
   hot-add during system suspend.

2. Caveat with pm_suspend_target_state != PM_SUSPEND_ON: in
   kernel/power/suspend.c, pm_suspend_target_state is not reset back
   to PM_SUSPEND_ON until platform_resume_end() (line 550), which runs
   after dpm_resume_end() / pciehp_resume(). Gating
   pciehp_handle_presence_or_link_change() on
   pm_suspend_target_state != PM_SUSPEND_ON would also drop the
   pciehp_check_presence() call from pciehp_resume() unless deferred
   past platform_resume_end().

3. Minor note in Hugo's patch: because pciehp_resume() clears
   no_hotadd and re-enumerates before dpm_complete(), the newly added
   switch logged:

     [  175.310892] pci 0000:01:00.0: Suspicious
device_wakeup_enable() during system transition!

   Deferring the missed hot-add re-check (and clearing no_hotadd) to
   pciehp_complete() might avoid that warning too.

Thanks,
Marco
