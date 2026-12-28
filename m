Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482885;
	b=Lx7rgIwgq4xEEeN0Ex2bztmKoN1ju60uN6okTGaFmmRLDA9VqqdiqIEtjPzrIhz9yM7y
	 dKMCbZvYq5pHFkDMdXgqR7/2BMBi1sWgjzDpk/+gCkz9JvNgWhmcOZTzv1ePAAmnUJsFk
	 00D6kB0kwmH7D4S5uaePmvduvd8073Q+KGDzwvmczwYp/C4QLFI3z25SLIy+2R6cAZS3M
	 giATOnT3oewpu4+ebs7OG6GUVFhsgQrSv5jR4BUz6lHph5nL0C+lK0qc+hN9F7g8/iFgi
	 3XjklH9Auq88tCnUPXYwUa9PhBWjhqvqGl1asY5PXK2n/4YG4qAgdItWlArxvetJKQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=MXsR/IJ3rS29xl1lliqkimEgplMEQNWcC2TwnmHioUo=;
	b=yRs3J1cnlBhe39TjdPCXKJrgQO+wm9GQO75TNZykOyHBRoplo9J4iipHWckw5hnxAoud
	 GJJntb3lC6Hr3QzTPqBHgkpSX4loRVLbZ3abAFBEhXBtO5wTQKPJ4jLwdciyp2dU9tdzE
	 YwCM7KnLPOVhaWGcGXMQKrYqPPm+ZGAjHXwU/hzBAMgeRBClGb14t3wWFmbh+E9voVWSL
	 VaO6Nvzh0x5h0+0ad24QHC8IsIM7nORLaibmjU316g6JapSCbz4LO7A5c5NGn012XoP9M
	 rL9JpNHbebX6n69aKjhUQsd4Df9XEqMk0LeZv8OH5m1ZmILhQoDa5AodPyz+agy5tVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QO8484si;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19508606A684
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 18:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19508606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QO8484si
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso5282309a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 10:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798482884; x=1799087684; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MXsR/IJ3rS29xl1lliqkimEgplMEQNWcC2TwnmHioUo=;
        b=QO8484siMjzBWWmUZvctk3N7GwQvDBNajsjbwmifGdmyvHtu0BOrx1EfBbpDJ1tEzF
         +r4HQKsJW7OqA3LDZ/FG18L2D2xzR47CCPepWjWbuVhfPH4WwjUcSZfwFhB41jepvPZq
         nbmUZZ+4/pPXsZpqFZ7TiLg7eFQEl3x9azK72IqlMz4bYknv9xuDoeLRPhJZtFqbg73o
         CA45t8kkrx56Ks9dEBgHEWdhml73PJDyrHujbLnEgwx/mDK2yxVSRGDmhf1eCTV3RY2a
         Be8+mSgTkGXLdJB+6T4/DRvjrBFCkYwDgRqgdAm5vZV4dL4BjAX7ewqmPsrEsjKrGiXa
         MZyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482884; x=1799087684;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MXsR/IJ3rS29xl1lliqkimEgplMEQNWcC2TwnmHioUo=;
        b=eo16n258hWHxUHxgMLkOu5qfRgS4kP/4mW/IlJ5jzex3v+F9YKCq5d+n12Ru8uYM/3
         XhxzbxqR3IolCpiRVFb5SMztYWo/ggu03Xz5lkcgPKDZQ6Yuk5zxKOO6BjdtJj6bDJ6u
         5gVKWgxswW1lN1YlvbtTztqMTOxzGwVtHexNfZ83ID9L9AoYo8KihKg4FV7Q5KLWMl1p
         PZYVrWwOx5FYP2DdTKZH9aZm9oGNgcXeqyvUd4x6lQKdzESX/ML8G00FNuDFdS/4tAp6
         euXTJigGtiRCLepKhrO0d+3/LSHYycQPwsnA3Hs11ccBNb1xUnUoZ+xbH7psWY+ZNZpe
         QX5g==
X-Forwarded-Encrypted: i=1; AL+hErGtshsRisEBlOxVuv1dTh13voorcIxD4NWiAhwAloaJSTMNw0PhtkX14r1ecT9uJKSMhBBjcfBGamuvkwA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFo9ztgu9lLWlAHgrp2+/8VBiBJW5kZyhDit1+KSE6RsVH9s/fI
	petD10DTpj1b4WcJa8qajgCRoszINoVZRYKCW3OMFYhh+tLS+3BM4h7Obyv/EcZyIHE7QrUMAg7
	LlwPt7tVHo7u8iEhjl9L22uaKjIuPmptdbA==
X-Received: from pjrk1.prod.google.com ([2002:a17:90a:b681:b0:3b8:dd9c:f522])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:5590:b0:3bb:7b71:4f9 with SMTP id 98e67ed59e1d1-3bbbaeb5c2fmr17828595a91.2.1798482883759;
 Mon, 28 Dec 2026 10:34:43 -0800 (PST)
Date: Mon, 28 Dec 2026 18:34:43 +0000
In-Reply-To: <20261223-amd-usb4-rp-no-msi-v1-0-edf94f443358@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261223-amd-usb4-rp-no-msi-v1-0-edf94f443358@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261228183443.3159005-1-rathodpriyank@google.com>
Subject: Re: [PATCH 0/2] PCI: Disable PME IRQ in D3 on AMD USB4 tunneled Root Ports
From: Priyank Rathod <rathodpriyank@google.com>
To: "Mario Limonciello (AMD)" <superm1@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Mika Westerberg <westeri@kernel.org>, 
	Lukas Wunner <lukas@wunner.de>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, linux-pci@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Freeman Z <SHD-ISAC@outlook.com>, 
	Aico <igotmysoul@gmail.com>, Marco Sousa <marcomsousa@gmail.com>, 
	Joe Curzone <jcurzone@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hey Mario,

Thanks for keeping PME enabled in D0 and clearing PCI_EXP_RTSTA_PME and
pme_poll.

+1 on Sashiko's findings and Lukas's question.

A few additional edge cases:
1. pcie_pme_runtime_resume() clears PCI_EXP_RTSTA_PME unconditionally,
   so on a non-ACPI runtime resume (e.g. NHI/pciehp/config access or
   sysfs), any downstream PM_PME latched while PMEIE was off in D3hot
   is discarded without servicing.
2. pci_pm_runtime_suspend() ignores pci_finish_runtime_suspend() errors,
   and pcie_port_runtime_suspend() only checks bridge_d3, so if
   pci_target_state() picks D0 or set_power_state fails, the port stays
   in D0 with PMEIE=0 and data->noirq=true.
3. If s2idle aborts in dpm_suspend*() before noirq while the port is
   RPM_SUSPENDED under SMART_SUSPEND, pci_pm_resume() ->
   pcie_pme_resume() returns it to D0 with PMEIE=1 while port->dev stays
   RPM_SUSPENDED.

Thanks,
Priyank
