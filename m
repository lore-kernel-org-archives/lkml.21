Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618472;
	b=gf1a6hRfa5qmjrtXZIsd4wnX9PRb2B2GuxVWltb6zl6jsMkvnbIIb0b4iRHgi7bk9/Vm
	 w1jybKKbG2s/3WAwmHUDPe78gGDgHvtnv22NIEomybEBd+nXABU9/GNgbhzlCubIHEnpx
	 6VwSGEQHtTwz8EG4wHVDoDHwii7o9XSmNCnA1LnVNCiO69upzxaYDBmgZRpMdML6ZneU0
	 RVzOAJ+hwn8qGhyXx42DVOETalCwfrH/VreQ9PW+qJisj3esJGqygvGqtpub8Xno7q8o8
	 WM3vbd9ntNP1mJ+YblikiRMF1o2A4vbaFSqcKwo5WTs1yGcul/DxsGID1olcm40ABKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=RgLHmCdRtBmXsow5YznTtUEJrAaRnfHl3s32noJiHug=;
	b=SJyiextlrmeWQ80vhf15EsRW52Q7jAaiIJ0Os571BWqYFJRnWSey3o1MVp7Y5AXcNkdi
	 gT7+ArMTXULsazXoFb6GuM1g0YGTI9/NJfrMHoa1SNQxKqMOaZzhG2erdUz9m65gv0cCx
	 GlNFXmHOmz4xvO5wsNxXPXRyMioJGSnd2ohuc7NtfNiufhNf+aHzixvW7rr9ifAsDzTuf
	 8I4pM+RjRasFXE2W4Iov1xFCybk74hV8YINhPJ2gdTEp90PiCtltEbdxrS6cRnTUqiHcM
	 XJZmERHh5kGoUOYZtzqb4lcYvmuW8L6fzGDBkdz+ce/Q8LctnMDgmZmueuqQabKpDvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ExImu2OC;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28700606A687
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:27:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28700606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ExImu2OC
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-5804a635d4eso2834177b6e.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:27:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797618471; x=1798223271; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RgLHmCdRtBmXsow5YznTtUEJrAaRnfHl3s32noJiHug=;
        b=ExImu2OC1FPZZ2qOqMh+YRFQVENzwysvjj2oW7S9hE/qSK8QDBlskf0CO7BKG5vzlJ
         M/314hYA8dHKzbzg3ikauMCitrwuWgCDHvPjknjEpxyKLuBNaThCnignZ79q05giUBaK
         39YWeciVHjQQ4Z05LNkru1bkpmwOgDHooP64DchMGhpJWkfLotETqPLzwek1DJsfPaZ3
         eAXs8ngohVoPG37m05zUc6bPaHnzNXRuLm3mRnPdF8k7NGw5i76kjgZdZhZ2pd1GHNqR
         IQA6xU7GINVWxwj4xVgkOrZPF0jzvh1YNUZTatE23EPSSFvtAPBxsPqUJgNEnwxLLH0P
         Om3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618471; x=1798223271;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RgLHmCdRtBmXsow5YznTtUEJrAaRnfHl3s32noJiHug=;
        b=0l2h8zC1l2P7TV6VbyQoAZetJ6cTtmTlUBAjF9KnseD4W9EAYF2bqswhc3hofw/aOg
         usJU55tmH9P99CX2OimusqPN0irmuh6bV3YU2KJ5IOgLaUxSTWghKrxGsRhgVN3FDoKi
         NksLAqF43Pi2vTSIrIj8lyOWAbP0AeclGHbtLUekDi1g0l353E5KEe68Renp9mZNfOdi
         7r0F5T0OISpb/AKMEwpv8+vFfcX8KxetYKCVJVq+F8MpGJYEs3k8jnX45j0feTLKddzi
         AFNXtCGJDmfWLEllWKBdN6zygcZsLUo4l8EvOtxPH4PEy0pxwQ/M/DJeJ47hdbh8kVhB
         sUYA==
X-Forwarded-Encrypted: i=1; AL+hErERMsyx51RraJ+Oxl6fhWFialRBjVXXOkSJ+R/Ps7PQkJY4lVwFDY0aqZSPyByIMbnsfopdsDOgq4trFI0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOUAoRPMdnrFqLwQP8nVgKFvkemXnybTGK3OPfJPJDhq7BQ+m1
	Lqs6uZF09LnMLRz4YhBUv/dr7am799v+IaJ1qzxVO8wrOVBd87hX7XXj1TnswJZfUCiRWZ6ovXm
	joESGBJnXy1wybx+0zQGRJxp0JwnHNLxVvQ==
X-Received: from iohp25.prod.google.com ([2002:a05:6602:24b9:b0:9e9:e318:2af9])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:2389:b0:572:75e6:1d0e with SMTP id 5614622812f47-583bcc414b1mr2496502b6e.5.1797618470789;
 Fri, 18 Dec 2026 10:27:50 -0800 (PST)
Date: Fri, 18 Dec 2026 18:27:49 +0000
In-Reply-To: <20261217-b4-pci-link-up-timeout-v2-3-4a120cfcc83f@amd.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217-b4-pci-link-up-timeout-v2-0-4a120cfcc83f@amd.com> <20261217-b4-pci-link-up-timeout-v2-3-4a120cfcc83f@amd.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218182749.2253560-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2 3/3] PCI: Extend link-up delay for AMD Pensando Vulcano
 upstream port
From: Priyank Rathod <rathodpriyank@google.com>
To: Brett Creeley <brett.creeley@amd.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Yishai Hadas <yishaih@nvidia.com>, Shameer Kolothum <skolothumtho@nvidia.com>, 
	Kevin Tian <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Eric Joyner <eric.joyner@amd.com>, 
	"Nikhil P. Rao" <nikhil.rao@amd.com>, netdev@vger.kernel.org, kvm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Brett,

One minor note on setting this on the parent bridge in
DECLARE_PCI_FIXUP_FINAL: on hotplug slots, board_added() runs
pciehp_check_link_status() before pciehp_configure_device(), so the
fixup won't have run yet on initial hot-add (only on subsequent
DPC/SBR). Also, clearing `bridge->link_up_delay` when the child is
removed would avoid keeping the 20s timeout on the port if another
card is hot-added into that slot later.

Thanks,
Priyank
