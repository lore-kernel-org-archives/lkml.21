Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797026234;
	b=MgF06Itjq0MYhPE5/Xc0n9JLbnf8tGZgqybAu+pdy0MLesr7WUBH+PKq2S6fHR0skbta
	 96bqOXs6JW6x5TEvkQSx/MBwapozwbilJ38NKKhjIOsGXJer5yQ95WF92C+vgvPsgXFHG
	 CPnyO2hBW3R7TswCiGcHbOvmgO++EjIN8JDu/HUs1yzvmvokDrP57cHgmOGMF4lk+DFNg
	 rv5Gk0N1PESPhtEdo1eXMZvhc3tTo6wEXxKQyZKELkGsXEI/DlRbLivGkU+wPUHA47w/W
	 B5lViOtpWqNRtzDeO82IkwTlTnR2ZA56H4nFigvgz6rcOuuVLTq/uk2kKZVjGlxv62A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=3AZ1xQGUIuYNqrZv1x5nbrjMUAhFGeEDkRjcz0f5DmM=;
	b=rYXuz9NF10S+j7sl6yH0oZOCN0m7+Qphv1YcanGwanfFurH7RhMQRLxC+nU+dF17N4k5
	 91wRPnoMFXwZBdus9vgolTl5/KZtcihfoVGDtZR/gvRzrdTKefhjv9zXEHv46J1N2eYpq
	 LEzLdHUCfsfSexnFd1l1ebrnvjiZztEcHAS+FAT7w1wD37J+PWVRCNjzs5BMFCCUNZry/
	 33W9J/sYAipJMpnaW4XB3eM8VgV6rnCHtwZQxabJhIwvKQlNNms9Q9v719jBDSo90nTL3
	 Isi4h8S8N9+xeKl7yP1PJJLI9kZQUBdHwQHurn5RtfP6FK64hZMg5AflCznIkq1ZwUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=daPV6vmg;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3AD606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC3AD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=daPV6vmg
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f1426c0ee8so21426065ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:57:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797026233; x=1797631033; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3AZ1xQGUIuYNqrZv1x5nbrjMUAhFGeEDkRjcz0f5DmM=;
        b=daPV6vmggucr9yKBdozN4h+vmxP7yXSPMBXQ4WSZH49aGcbjNYzUoaiGknD7ht4n97
         WxbAD7htvqCeysxdlEzFrPA7OQNjwNrJpwq1yEncjeUmHY/zVQDOB0ck1YD0TOg+5UKW
         kDJzNGbTyzJhYs5eqy5Ei2NC4lyXrltjgK8+j900/sIPPDHLG0V9koLqvDbl75f9vLaN
         nBaarEHd+0yoxTseo7W8pY1ySHW5H4xL9lqYxqN1zl9Lwxf4g5rE73/dVTt8JWgbGmuH
         FVjg8erLGP3DtvmD5yUgP/38II3/3J9FWF2vSkCaDKda8YdUwhIks6QvQQR7RyLHVwlj
         f8Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797026233; x=1797631033;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3AZ1xQGUIuYNqrZv1x5nbrjMUAhFGeEDkRjcz0f5DmM=;
        b=KtyrJ72f4y0lqT45xtSBy2pjWGIvLWDu6VG4ZT0xj1nwLKSwKYNf9zKOyVqFwo/dcE
         f7EvBEtQHO3WC0a1HgAwVD9Y30jhDANdIuN4XvB8hwJAhLbTqA1rm4Euuw7KkSuBHNu+
         2vuxfuDZHrZpCejFDsEav2mARXo30yovpUY/kD5SgCHXjTewlCBMF6OEvh8LiGVSKDT7
         STxd18+BPrbNqePnpp1ua3FgnkU/eGIPZ0lbPF21PVgkHUgDPgrbN5+zkgqr2zoxO3WN
         nIZVH70YHxjNResK23jjUpx4JCRhibVCcfejn3NC/m56cFCB4gublgiQm/bVvGImQdgw
         O8Eg==
X-Forwarded-Encrypted: i=1; AL+hErFQCsd6t8IHYFOLywLPboGPJQHLtFUAtGrXfAthEdYZFPP4BmRHXtYP0TpQ7vnhYPOLw5SpH0sigAiOVyg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpDqJUSE5yijR4APi6JF2CXfj4Jw+eFFAIndBGZ5HqPYQH8/Jr
	fVz26kxUbBZmXYPM++FxQHIHa1slko4g6i9gNqLUhtiCrZIPumCCRJWYq2jAhwNtHmcHi2mithn
	2zKGM6UyOF+73QX2dqiDjuQdAIgnX4w6R9A==
X-Received: from plky2.prod.google.com ([2002:a17:902:7002:b0:2f0:56:63ba])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:f8d:b0:2f1:950d:f7de with SMTP id d9443c01a7336-2f47b58ad0fmr38751555ad.3.1797026232990;
 Fri, 11 Dec 2026 13:57:12 -0800 (PST)
Date: Fri, 11 Dec 2026 21:57:12 +0000
In-Reply-To: <20261209235848.2707-1-ilpo.jarvinen@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209235848.2707-1-ilpo.jarvinen@linux.intel.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211215712.255089-1-rathodpriyank@google.com>
Subject: Re: [PATCH 1/1] PCI: Restore resource when firmware address is
 outside bridge windows
From: Priyank Rathod <rathodpriyank@google.com>
To: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, "Maciej W. Rozycki" <macro@orcam.me.uk>, Yang Siyuan <hsyysy@163.com>, 
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 10 Dec 2026 01:58:47 +0200, Ilpo J=C3=A4rvinen wrote:
> pci_revert_fw_address() moves the resource to the firmware address and
> clears IORESOURCE_UNSET before looking for a parent resource. When the
> device is behind a bridge and no bridge window contains the firmware
> address, it returns -ENXIO and leaves the resource at the firmware
> address without IORESOURCE_UNSET, although nothing was assigned. Only
> the conflict path restores the resource.
>
> Restore the original range and IORESOURCE_UNSET on both failure paths.
>
> Fixes: 0e3281839742 ("PCI: Sanitise firmware BAR assignments behind a PCI=
-PCI bridge")

Hi Ilpo,

Thanks for catching this.  Leaving IORESOURCE_UNSET cleared on the -ENXIO
path would otherwise propagate the unreachable firmware range into
fail_head and subsequent assignment retries.

I traced pci_revert_fw_address() against its caller in
pci_assign_resource() (where IORESOURCE_UNSET is set up front) and the
retry/failure paths in setup-bus.c, and verified that it compiles cleanly
with W=3D1 C=3D2 on drivers/pci/setup-res.c and merges onto pci/resource.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Best regards,
Priyank
