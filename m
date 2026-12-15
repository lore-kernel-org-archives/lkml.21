Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376580;
	b=i8Vu8NKeTxlYVbfYpcOnApNKcyv2v712EERZowAJgkrNcdPlxEI9dxv1rfQYdpGgI1o8
	 eoFFZOM3y0ppYeWqc5S77DK9AL/9GnraFKqfYzF3Svi6/mlEsvg+wAePeQTSw9oE4GOwE
	 H4xaLQu2xer+4vrCWL46jFxLsr87j1NxWvKLN8ots++3JnG8b/4hUiS4+afYy0xERbEeF
	 Dxr6vijgBLfm1LVJgMASZbhFK/BBlJO4rrErA0/q/t0CVFADNBNb+HJbQF4fzk48yEUon
	 KPnHYA9gvVHnCo6kQkl5+HE4zh4EodZ7MpJ7caWnlKu0bB2Zaxql8vaGKom2wKz7kuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=3iUEzAl/ORiP/v3CuSaiwbd/iNdh4hxFRt7dZzIEjO4=;
	b=vI5phZrAUvXZFdp3li0LZ5udpxwTY2BcREPzNJtb6raOvRXAi+qz+pSV48nuYYxB0Sfk
	 2oCrqclMpo4fYAvSAtp0+4DPUMK7YJkqjF5SjrdKnLxor4cD0fJ78wFvXb7TH97aQ1YWU
	 OliQFamUcbf9rS7go2z5vQcEJHHSbBm8iXLY7C6vmlyBnpFg6P++Xq679REAaaEfbzSeY
	 W4aswU+6amoQjvEd4IWTMpPdm9sTl5m7/rCaQxwnDP8wNq6c44gpP22ozF+i9vOsKMEL5
	 tWXlUCAUJRnJMjcluQE8st26iKZJu0wSnW63xqBV2gZ/NF9k1skAnRqB7y0jq5hZqTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NeJ3HOx8;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A55E5606A326
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A55E5606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NeJ3HOx8
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1250862a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797376579; x=1797981379; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3iUEzAl/ORiP/v3CuSaiwbd/iNdh4hxFRt7dZzIEjO4=;
        b=NeJ3HOx8E78yerwFGBZXxS3fakBNV3yz/lVJzFbPk26t4QdK74OMyM5DX9NLbxoAfN
         M/7G5RqgKGdfEYVRGkn7JpFpymE5ERQLOSEZ0VWqFDGv7VmdQWmdccguPd9Obf3JsPVs
         8tqT9ApTSU01eR1nMZmW8V6OCF2FZp33mNZPqP7Niloyr2Te6DGu9ak+6GxwgT5Jh8jt
         zXnbCp2ljQQYLI4SUOoI1zwR81umwegEZlhv3l7B49viBrVIp3yYcMdJQ/K3S/4n24iK
         mgUFLCJHUBzrzvZqvMRguKIeDBKFU2J3CxRq2MxlLxNIByOCVpSkfKw78n8zFkhEja4Q
         GmQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376579; x=1797981379;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3iUEzAl/ORiP/v3CuSaiwbd/iNdh4hxFRt7dZzIEjO4=;
        b=lRJiglNpd5ww1ayZ6MgCLxAvWH9wTJaUSSEr1bzAvT4gSz+FZMu84Mq4tXnpZlAzHO
         rkIWFoT/Fs4xFX5EbQLf5jCnszrK+3FzAfUwuAZTa8MGh4pBPxW5d1q58XdFA/CI4dAz
         fAvZR0tJ9gnSBd5oVnfAAg/smw2SO02fRJcNCKb4A5ymZ9TZgWk5gkLwJfpSiBLGfP5A
         gUpLsBicKvvasxOUo4gOtr62Uc3NtzSHzhhCem2zJAyVIZzfuqCOlIvj55/8Mtv1qO4I
         dv7HzfwDE4rL3pE7GcXB0SzbSi1/DhZlr5HhbFo+U8Tj3fDNzxzfEIffrZzPU3sb2GU6
         QQZQ==
X-Forwarded-Encrypted: i=1; AL+hErEjcMC6CG7XbXuEMd7YbuKHaRPsTERTQdxO54y8l1Bma6ixxevQRKeJyDUQqMxfwv6qB5XuRTCN8h9ggmU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxOORwIAblW5U3KzAufDWKzfZcKaxV0gonBNAPQof3BAKgLmML
	e547Gne2WaTC/OtudA8V5A8pxqorO4KPWKpJ1G+s6cfKbcoAoidsl6tPF4LQgAAmVDWtidb0C5y
	AF/0UTihwNqrWfhRvkyLLslSyoLaJBgWbnQ==
X-Received: from pjff13.prod.google.com ([2002:a17:90b:562d:b0:3a8:8d0:61eb])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4b83:b0:3b9:47d2:ebc5 with SMTP id 98e67ed59e1d1-3b94c958b7bmr127477a91.19.1797376578856;
 Tue, 15 Dec 2026 15:16:18 -0800 (PST)
Date: Tue, 15 Dec 2026 23:16:17 +0000
In-Reply-To: <20261204181556.1418843-1-yazen.ghannam@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204181556.1418843-1-yazen.ghannam@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215231617.142360-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 0/6] PCIe Flit Logging Ext Capability Support
From: Priyank Rathod <rathodpriyank@google.com>
To: Yazen Ghannam <yazen.ghannam@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-acpi@vger.kernel.org, 
	linux-edac@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Yazen,

Thanks for working on this. I went through v3 and left a few comments on
patches 3-6, trying not to repeat what Sashiko already flagged.

One general suggestion: consider caching pdev->flit_cap unconditionally
in pci_flit_init() (like pci_aer_init() does for dev->aer_cap) while
keeping flit_info allocation and counter setup gated on flit_is_native()
and info->err_cor. Right now skipping pci_find_ext_capability() when
!flit_is_native() and clearing pdev->flit_cap in pci_flit_exit() leaves
flit_cap unset on Cap v1h Endpoints and on systems without _OSC bit 11.

Minor note: on pci/next, vmd_copy_host_bridge_flags() shifted down in
drivers/pci/controller/vmd.c, so patch 3 will need a small rebase.

Thanks,
Priyank
