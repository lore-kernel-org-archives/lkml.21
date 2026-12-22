Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969305;
	b=P/+hT1SInAdOPei9C719Ug85oE+n4721oT8zxY2vTmggChq5Lxrxq6sIFBbO7zC++47V
	 Bx8UUvEcMVrBzb+d5lQQd/SY5NA6Z5lk38Up3u/IT0O7wkI3nraZ0QEK25EPV7QzuBuri
	 ZoKhswoZOxkleOFZUzYRPJ8ugInosRYhJOzcpLMhoEk3fddRizTIpV9Y0kKTgWxmb4TBe
	 GTH07ylyk8ilQaWCjUG7yN9YjyzqZz1XyNSJu960ew69U9A+l71g2Okomi9coad65kV+p
	 hbDm6+zHaVJ3RFUAg7jJp9zp1m1hRAvcJRSDBMHH3Hq0R8T9fXA7hvR2/N+tM2Xn+qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=YB4sKkxuP04808R5ZGEN/1dQnpD+eJ0ueM7+S/JY270=;
	b=g5QpzTm8o+srmFhTNmtuc84gH8dvRIlOVA1jkv0c+thjNHP+YzBeB8LcLjaKzCMvzu2m
	 fs/HzrsEwhqSPEIX2XiFi5ylh8ZEQ7i8wFGui99aLkYsKIeNRUNBdzKnDxRD+IgugpQ5m
	 EPkGczdh8F0ICplW1vq0UMqBmXyqUxWtsiWIRlZV2aowHrt2CmWhJRwvXw58WdnTYmSFm
	 FKeGL8v9xAXjhtoMnboZf3QpJTo0awtQn3X41vuKuBRshHYZk0KrvwnCJ8O2khVebMuNF
	 FcPRgg9/nQ5jN8YFDSRGPAJZTsyGhtBChY7LJdtfeeDyWrBv9xQplmex47azT+eMIGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YF7tbSoY;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B82C606A33D
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:55:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B82C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YF7tbSoY
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-588b3b686f7so1241765b6e.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:55:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797969304; x=1798574104; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YB4sKkxuP04808R5ZGEN/1dQnpD+eJ0ueM7+S/JY270=;
        b=YF7tbSoY1ffQ2Q00aWtSSPHHbtyi7246Da8YP3jueGVcIXH1Ft4h+9vzJaHUQmntUC
         yGyhlAB4OpVkEYrF6SBkUxMkGdrcs0tSmVppLHpSD7Sn6EKszp8umc8/YzVH7v7F+q26
         o65XN8D4ATP2GFGWbbaxWCuuT2+Wp98PnJWexYHaqbWQfDROhqqCTzEOgFqe05r2BqOV
         LaDFdx/qThcwChy7aNVi0f7hRY6Beqfj9joyaDvLSDn/QpFMAmmLD3h/kdA1BO5g81mN
         1nbQGCx9uqZ1fKcAgUKbZ8KiQMNJ6r4E4XVOMs4G/0C4zeBCVDv41pRZq353Iids+Ywz
         nKCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969304; x=1798574104;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YB4sKkxuP04808R5ZGEN/1dQnpD+eJ0ueM7+S/JY270=;
        b=RWV67X3aUznTR4grJCEjoTmghS/+gNg5y0Oldv9qwQIq2bUakkRLdCewEKE790LQ/g
         2c371u9fwAv8K1+yjvuw0GOEWnrRCKJYWhOhLwTX46DZxONhhU2Np5ZLXyWOen4EtXaV
         NuW6ITrWMQ7J0tCvrKgCd1CE3ZC42ZJczIRf6E19OWsSxx4L88Ja5rCPMPHy32w1D0pL
         qCXZLd3M8VKDXhFz7KoZfLE5aw+gT+RfZSYFxJai6YZwQK9uOPaRboC0R/VC9eNTANRM
         +ZGpSsrAnh1UoZHmFOfKlPMo0tipYLXcqe+fUgjHaPrte0F5g1GDvF05gZPTtLhEG/pi
         zXPw==
X-Forwarded-Encrypted: i=1; AL+hErGXx0Xgi1JlJK+sG0M8tyKrnP/8crxS13rf7sD2gnZ5SvWt/h2OqpyMHRV7glVSidxMeD3ceJeTS7h+QbM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJcPXw/XDVB8Rwg/170Hzf9yVKjDD8odkdy66TIMBfQN5c97f5
	Zb9boZRGo8ocPgYbf9tnCvvqQ47NMptWQgA3ZAOmGOGrBQ+i4mMQqSknyVruCdFuv3mR+kUQ6VQ
	LQcSvyi58/paIEr+KSLhzmtA7Azyry+rizQ==
X-Received: from ioo12-n1.prod.google.com ([2002:a05:6602:864c:10b0:9b4:c92a:b174])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:538a:b0:587:8a9:4662 with SMTP id 5614622812f47-589a2728064mr2869806b6e.12.1797969304072;
 Tue, 22 Dec 2026 11:55:04 -0800 (PST)
Date: Tue, 22 Dec 2026 19:55:03 +0000
In-Reply-To: <20261221130417.85432-1-zhujia.zj@bytedance.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261221130417.85432-1-zhujia.zj@bytedance.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222195503.423678-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI: pciehp: Fix deadlock between reset_lock and pci_rescan_remove_lock
From: Priyank Rathod <rathodpriyank@google.com>
To: Jia Zhu <zhujia.zj@bytedance.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	Alex Williamson <alex.williamson@redhat.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Jia,

+1 on Sashiko's finding.

Dropping reset_lock in pciehp_unconfigure_device() also lets a
concurrent pciehp_reset_slot() trigger a DLLSC event during
POWEROFF_STATE that re-enables the slot once ctrl->state hits OFF_STATE.
Meanwhile, aer_root_reset() / pci_try_reset_bridge() don't hold
pci_rescan_remove_lock, so once parent->devices is empty they can skip
waiting in pci_bridge_wait_for_secondary_bus() right before the
PCI_COMMAND quiesce.

Thanks,
Priyank
