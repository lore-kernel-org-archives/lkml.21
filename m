Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965932;
	b=WqTYaXv5reHxO5qFzw1ljzUL3DUPbGSAXi7N4w4580qWbmkV4PEv9JDLIu4YZbsKLyCa
	 yn+R+pPNTc6M5gmIzuzC1iiiPO4epTYC4bFicU1ZgHHksDBSSWY6m3TrRQ8KL7ddj7bJK
	 +qF2J8wrHnUf+Grw9ApgWARtdUxqG06rgj1HliK7dz7DqPo4k8QpZmY2HbHzAOVgxULSj
	 UhCV4EpjMgO+gqruh8oDA9TL81WZG9XHV80zGd/ZgYXSDt+a30nw1YJTXUircVcscYgRx
	 KsvGcFq5sHs2cd55alqE+lSDqrzbtaISypLYFRCZraGZI11ulNmgTPBCKxf8YYOsJnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ib1/7idG23RCYgVuWTIcJ8zkf/UpMVzFy50opsZPra8=;
	b=OTGscc9AMsPVu4+W+2B4wbq8twjJQzgi0axeYMEXUWUGSQKBEZMB1IKV5P85gj4qoUMn
	 GtuJCpzIrWV5YCu2qY5bExyqNG6xOUl5ZLLwx2A8aqVjKNuAm4qZ54Y+TBGsYfQf88F3K
	 nfDQW8qED1JqZZFTq0xBD6AA9gDE4PbsbOSerE9uA5CCuEE8VfhsdeSr/LvAUNBWvc1hh
	 5ekmdcthWPIVhhpO5YHKrLWTAp8b0+Dxie70wVj3AUtonAvivL5cmv2oGf3PaDYxmzxkH
	 6hThm6AT7M+QgrCXXsfrSB6bPIqMOn+gJCXZXoDWk/zT/kuORRmEZi20aQmEqy93Kbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o1QTfFaA;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E541606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E541606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o1QTfFaA
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bba05c1250so1474372a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797965931; x=1798570731; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ib1/7idG23RCYgVuWTIcJ8zkf/UpMVzFy50opsZPra8=;
        b=o1QTfFaACUypejR5wT51C+ogxNGcY8IVSSWDje1+aXUh4OCrj7ea8OPGeUc26dFl8D
         QtUbcA5Igaj72dix+yspR5iT7GW2jamSFdnTuomGyhOO/h6P1/yMjepZYMQ2eF9SGlG4
         4lXqQ470/ec/3ZXeMvnouCjSgRJsve77V4UZ7g7slVBrTlY77hj8aKSr6pey/TL410FA
         na8N9tCWtYStXNAH2HJKxny9A9fDxBYdUNG2GOB4su5PwxyBYJziypbiyL5bHwPYc2KS
         JxIkpFAlc9acu+l0SrGtyTNtlnyn5XAZKMXDN63fdmNmg3nm9O/+xh/hui16txqSDwuH
         pvHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797965931; x=1798570731;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ib1/7idG23RCYgVuWTIcJ8zkf/UpMVzFy50opsZPra8=;
        b=zJlYk/Srp3D3zxkpS+mjcUUkmf4RiXGKwrzTut6ENrpmbZOdDCsAdsG5I9hyekg+N3
         Vk2q0uCtFImSAD6Kd/XPn/h3eExG4FyzLd184i+NiZPFNGBWOQKtG086RCg3pB9AGGRQ
         Ps6MKowGHhQP0bNUExkkRkjYPlPKz0bVWuuCyzx9fPl615OyRlvtKziYBmd0BaCcNK8E
         EJxM/pw19IRKyIhYGlQti1NEjVh2D09L8+AbE0/KPeFDmhHcDEFfUJAtPhLwzjXfxn2L
         YOgIExscN4UMteEanNUoGSEL9gz0xrk+jpqidKOXDRGaVSwaYotXE9lOJsHK9pb35b6+
         ua9w==
X-Forwarded-Encrypted: i=1; AL+hErHdXUhmWSENH66UUc5Zz5T8CXNdTRVHn72Zvl6mUdUDVAFEmY1XIPfiQrsOEHruWah1RadMCFiGyzFIJwo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAAJCAJew+NT8OQg6WBU3FbSogTggnaTVZN0tgvEHrK0yfoStf
	02xMcm9rnh765uWoCeD3HrJx4Q8jX90XNQi3C194QC1wCKttxKfq2NhG+d/sitJzUUsnwrHyeoV
	aHRSInZm+QyCtnRxd7dqZ0TvYSZ6/rxkY8A==
X-Received: from pfbkt22.prod.google.com ([2002:a05:6a00:4bb6:b0:896:c545:14b])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2784:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3bbbb7daaa1mr2796248a91.46.1797965931350;
 Tue, 22 Dec 2026 10:58:51 -0800 (PST)
Date: Tue, 22 Dec 2026 18:58:47 +0000
In-Reply-To: <20261222111803.35010-1-loy.christoph@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261222111803.35010-1-loy.christoph@gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222185847.321391-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI: hotplug: Assign bridge windows when rescanning
 non-hotplug bridges
From: Priyank Rathod <rathodpriyank@google.com>
To: Christoph Loy <loy.christoph@gmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Christoph,

+1 on all of Sashiko's findings.

Note this also conflicts on pci/next after commit c72fca32f8d1 ("PCI:
Add pci_bus_size_and_assign_resources()") updated
acpiphp_native_scan_bridge(), and acpiphp_sanitize_bus(bus) in
enable_slot() only walks &bus->devices rather than dev->subordinate if
child BARs end up reset.

Thanks,
Priyank
