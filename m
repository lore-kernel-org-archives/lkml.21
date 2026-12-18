Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564989;
	b=hsn9ARiBGfML0U09DrYHrJaiM2dxtgtZ7KsYa6QmqUdOBuJpdNYPcolBN3vjlR9WxQUd
	 5OnuotSYH7rFlxI7ssklYgw7DxZ0Nyh1knVRmyrjx+0mCmnDwSYajJOqO0FN8mU5R0qN2
	 tE3I5ptQRw8P+kpymyyrxqq5W/T4j3fTXZH2Th4mIY2WNK13MPnsZxB8tn5MWJArMaEbB
	 YA4ko/9DKGiVzNlzBho1W/8BNMEmTxR9bmINg3vhlokPTrfryWtUTVlEPpBXmQJAsQwK2
	 tmmfeYRO9tJeti9odaqIj1rp3lHzJ+hGA13F12UxB0jBWxH7D/qws5H7NTknP5o9pAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=pyN032oty2YOobolhDikooRgz1CyrGcEHt4u1Q9AtFQ=;
	b=GlVAYG7+4t3kPgGtxpgSjwsGwNB34EaZopXPHSeh+FmI0GmFx0+b4kSMnE1qI+LHeq+Q
	 bwJrZopweOzvn06/Hl5FurJhClZ6+QXgeMQY2g5khf8jSCwgvvLwQ+LmENC7VNu5XnPD0
	 6zchzwvWZijGVenBmcwtt/BWjCJNud/KgaKL2yRTlrzgCoVv0lRvsSXTb7AAqLVvWTG2M
	 fWcnnSWeB5eI2Cisj9r9lXChN0097U/MHpEdCqjSANLqPg16gtFY21KPFrMpt1f8BRJ2t
	 nl6KckzYx4vAKo4atRxlDB1N/pym+tvbDqf88g677o3H0IZj0AWsPqMVW3kgmvBE4xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gdtlc1vs;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52CD8606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52CD8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gdtlc1vs
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f53b32627eso22157215ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797564989; x=1798169789; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pyN032oty2YOobolhDikooRgz1CyrGcEHt4u1Q9AtFQ=;
        b=gdtlc1vs3kydaGDRUFf0FiKuV821xEWF3/mH+m7Abwgjio25lpNEwG3fFw2qlwvCiq
         rlTAuc0nQHOOK9nsvUPRFwgaXfGOkQ9ONt+WJwARdAJsult4bF9b2oy+W3o8q1TWIU+5
         wkeRR72QoGPqo+HO4NaVXrQo39WSZeaWbMcXS+BAnGZvJk9cavGSJy+skSRRISNRJlKe
         gunJGKf72EFzUzlBKB6Up+UPFlJiappTrXcsASlG1CNRhoAz3OLaEvKddYcA51yDNwW9
         WKsOK9kptBHflkgqKflxy7YT9nSnj4i2WBsuMNitkYNXbQNByz/23mjjOvuoqmX617KS
         tVlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564989; x=1798169789;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pyN032oty2YOobolhDikooRgz1CyrGcEHt4u1Q9AtFQ=;
        b=FzqpOTBpCvaHoQZbvMiW+QyL4jnFwhGbym7ce+bt8zn6wR2big9f0D2gVQI0qDFdES
         6pWye2rmj9UosuF/H55sQZvtmRzmWpoUj6V9N/+dKe5VTZPs+Nc9RPibSQhPBy/htjQa
         /H5g5JXR1SMWnUknfTSoELTOBYVZypVWVW3qP4EftldqE6czAfW5pPl3ZgnY3J3F2JFA
         B/uTl3yttmQS2RX55c/XOtG8fAJo9jDh3HPwSZ5Tp+rTkEWruEobGOaq+zg9eOVZpjyj
         2+LjRuAuCYYLRh+umt7x1J6rK7XI2IRt8bgEEq8Je6skVogLb7vxA/zC7LGlcMTg/3us
         3d0A==
X-Forwarded-Encrypted: i=1; AL+hErGIrw/tb92Vm708QxbV8BTsxqOg0XPlymUT8+lfK+cwahxPipAmFX8lyBy3wCb+DU1yh9aT/iRzT9TrwHk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGm/Rd1LNFXwSgw7/nj8bgBSSjGRHkibPMz2hjtXXw9J3ss5mNH
	4ejqFbtbhkZm3IoDmxlCC1/glOU4G2jnbu80LW3gKt6PgHA3ypGU+W1YqVB8gGUYI/obwet1DsA
	Eup3O/28p2I4LFqXO8Aipnt4YImJJW4o4Rg==
X-Received: from plfh14.prod.google.com ([2002:a17:902:f54e:b0:2ed:1d20:a33a])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:2acc:b0:2f3:feb7:1cf8 with SMTP id d9443c01a7336-2f548fe94dfmr33377655ad.52.1797564988348;
 Thu, 17 Dec 2026 19:36:28 -0800 (PST)
Date: Fri, 18 Dec 2026 03:36:27 +0000
In-Reply-To: <sashiko-outbox-275753@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217170427.754875-2-rathodpriyank@google.com> <sashiko-outbox-275753@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218033627.3472701-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI/IOV: Add error handlers to pci-pf-stub
From: Priyank Rathod <rathodpriyank@google.com>
To: sashiko-bot@kernel.org
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Good catch. On a multi-function device where function 0 becomes ready
before a non-fn0 PF, pci_bridge_wait_for_secondary_bus() only polls the
first child device, so pci_device_is_present() in .slot_reset() can see
Configuration RRS (0x0001) on the non-fn0 PF and abort.

Handling that inside .slot_reset() isn't clean:
- Sleeping in pci_bus_read_dev_vendor_id() with a timeout would block
  while pcie_do_recovery() holds global pci_bus_sem (and
  pci_lock_rescan_remove() on EEH).
- Polling a non-VID config register like PCI_COMMAND relies on RC RRS
  retries, which on architectures without CONFIG_PCI_LOCKLESS_CONFIG
  would spin with raw_spin_lock_irqsave(&pci_lock) held.

I think multi-function post-reset readiness belongs in the PCI core
(pci_bridge_wait_for_secondary_bus() waiting for all functions after
reset) rather than working around it in individual .slot_reset()
callbacks.  Keeping v1 as-is here and leaving multi-function RRS wait
for a separate core PCI fix, unless maintainers prefer a different
approach.
