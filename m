Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743336;
	b=xGu790UCMt9qgD5XQAPu2+LJq3UnDVtnyvn70GbO3T0Xa5971axeoWWs799bFl3jMufY
	 rt8GqrmXHRjbyhoB1CBzFxLunJGQ5iT8H6dGgxLOx7619D0lf/cx3cFa3PXh6RSXdNOYt
	 SE2thE4i52/ZvwIrAQ/7bJy4wEneLUbeeKqSu1jzOEb9gnMR5Rdj1/0iBMjq9wq0Vrg2O
	 /9dAvj1d9oJxaXLMTdSL5iqzUlXoqEAsPYrkekVeiDlZOetoBPNRRMDa/tL5t/vdZhboq
	 e+DA0Ylku3zswZt0w/uUJ6FoYM1IDbD1qzfQHtlEOCBpfCn6IFpFP0usa/aCz4ItfjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=u4ZSTPeSxKtRlmrIQC/rWa+9Uaw8vwpEVsxu9yrv9UI=;
	b=DhFakhWK9W3jvFhIIzvQIHUleJgOUO3Gp32y8MCbS4cCH34Am58c8mSgA0KDjXnEm2BX
	 hxLb37ONfEn62XZvRnTxz4SXpQmOsWuDqjIjuXb2oM2HcuYF+K3i47mJHe6/6FXH11/3v
	 cqrYeB7nJG4qt99gpJEB6CMhgZtNsDbibF2HXFaKhgYDWbyKy1PlWHQJc3zx1a3d7eKgG
	 FPyMERKe2lWDm5DvfN2prQ8IkccgIQWWaJ4uZPXGigwxQhHixFuoUimBDZSgOweg0KVbd
	 +2E9QgK2aBwLOJM/N0D0JUCmi6+oW3H71cSwIUGRFKKbKq9/YPUugf7B7dJmPuI+ygw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0R1IhBoX;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E2A606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:08:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E2A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0R1IhBoX
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c3a79f3793so2869268e87.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:08:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797743335; x=1798348135; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u4ZSTPeSxKtRlmrIQC/rWa+9Uaw8vwpEVsxu9yrv9UI=;
        b=0R1IhBoXHVEYNn7Lwoy17S+gzuPGuatZOOM+x8eDpfWtGorSeggq5OpInBGqk5Hgum
         vTK9qCDoEWIgVcFpyBLlvvNr0emEDlP8bR1a/s00Gg5T8V2uNaa0DG85r3T3ofNREPdV
         khp2fj+eBA3bPJXPhUypToa1gV+3l0XmKqwKZ35cC8419VWK+3adHtpVALRjvqLS9Jfn
         kv++7D2l6Foimd6sOmeAEF3GsyxND9rZeg0bY2Ki3pnUrMj7TfZahnc5t38Bwmy/jNZA
         9Jt1JXZTFxi2v0h7FheFVRV0dqNYRk17X5HRnqTAFZ1gpwVpgV/A7/1fLJxQtQwLjG1n
         5ZIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797743335; x=1798348135;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u4ZSTPeSxKtRlmrIQC/rWa+9Uaw8vwpEVsxu9yrv9UI=;
        b=k/W9Va9Tp+JehaKlKLeqjL7HIqNryjIwsnzjYVmBdZmXHQYidr35bR/kfdwRnV/ubo
         2ZEmFfquTGT7Q0sXiV/uFae6p9VFMF3+9q45wvg0x6zazSaWI9AJeLGfhgTCNWZXoEi+
         WlAt8+YYo8Cde30fQzjdRl8DI4q4FBb14tktn4tg+CCAxvfAx5eJGxLMoPoFQw/fYJWv
         bAckR8PWFSgToS/QZy7wOkYe0Q1UleyCF2QwkFiqMb9W0OHTsZhGTqL4haYZqHe2FanK
         MAVyx07rBgzdmicFRZMmDkYVId17F3cn6Xu0W0t8zzQQOnFSYuhkVVIS0RQvwPUTmM5X
         pzmQ==
X-Forwarded-Encrypted: i=1; AL+hErFkYw8oc80CmXLm6fOZqdURXk3no+Gm4QgIPe1CgC+CWeSohMZpyqj9Ep3WaPBp5qWt+RGzmOAClWQ8r5c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHD0Yz6qRfeAEpw2dYFqkX3DjPPACPp3pJRfAWEXveMh+HyV8l6
	zgNmWjs07eTOQlVAt7OVkZHcl1BzulSz/iqutHkYnsX0eDM1gVQvkufK
X-Gm-Gg: AZFdTZcxNl7wqiICA7foB8X31KimwCB+UYkfZ6EwI7o+zDdE5C/gxTUXERfIqEzB7pD
	egJ1U24GOX1nA6EVJSzQVp+bIv9yij7KMirgpjJvIMLxA9SQNZ7YklhPhhJhS7WCB3HTh1I2vDe
	99/Av075QaPNpKo2/llqWbtVs851r+g2BPCTOlVkSatovakzbJLRewFB79IOM1jjCvQ8yGtlJ7G
	dhiw93AxbO7IHHia20U7xSR+Xxhtw6QVKRoeMst7gMp4+S1C6Yrl/Eo7DrpgVdQL5050bs+zpA7
	uI5gRMcQNAonh6bKXsoA3/4X9EqsTX0dLaXZo8XC+NiVelKUhU13OQa9sbrJrRVc3y1q4sKr5xY
	nPQvDOk5SzzEiQfDV1TLxIkqqo6/62puNy7eds+iqsgONbWhtEKexNIlYXkg0jzVP9uXUYDQz1B
	z4Wd5xBK5Y7LRuWj0mEP3p9xCfhusvJbY5phcExO4fvQPgmFUkMa9aQf5390DhB5uvsdWacGnI3
	0LRtzX/DwBKYohSJgzXI04GxfpZ1OFL9F3+SN0wy+8sS9J2zVPVxbhTq1tF35p9IjsaArmlRDoq
	WerIK5VVtantn3fJczM2X3hLP+Snxlawu3D4F9RMC7XVg3XeRdBUeRCEvKEMbLWZPDh7fEjAS3c
	1
X-Received: by 2002:a05:6512:31d0:b0:5c5:7880:4a1e with SMTP id 2adb3069b0e04-5c580a305aemr619869e87.35.1797743334465;
        Sat, 19 Dec 2026 21:08:54 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1b4e4sm729088e87.80.2026.12.19.21.08.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:08:54 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, linusw@kernel.org, p.zabel@pengutronix.de,
 ulli.kroll@googlemail.com, linux@armlinux.org.uk, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH net-next v16 2/3] net: cortina: Add CS7542 CPU network datapath
In-Reply-To: <179744728053.3136.5983795390339355853@kernel.org>
References: <20261213-b4-cs7542-ethernet-v16-2-0cf059deb94b@gmail.com>
 <179744728053.3136.5983795390339355853@kernel.org>
Date: Sun, 20 Dec 2026 08:04:54 +0300
Message-ID: <179774309438.12.12360085804332987154@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

> Is the 16us CS_NE_RX_SETTLE_US deadline a guaranteed hardware bound?

I haven't established that. The delay comes from the vendor driver.
The current draft waits at the tail and can process an earlier frame
when the next descriptor is CPU-owned. I still need confirmation of
what orders the DDR writes against descriptor publication. Neither
cache maintenance nor the traffic tests establish that ordering.

I've switched RX mappings and syncs to DMA_BIDIRECTIONAL. Before
returning a buffer I clear the cache-aligned range covering the
header, data and FCS for a valid single-buffer frame. I clear the
whole mapping on errors and for multi-buffer frames. This addresses
old data on reuse, but doesn't prove that DMA has finished.

> Can one unexpected descriptor permanently disable RX on this port?

When the buffer list is valid, the driver can drop an errored frame
and recycle its buffers. If the list or ring links can't be trusted,
I still stop RX on that port. Advancing the consumer in that case
would risk handing back buffers whose ownership I can't establish.
Recovery currently requires rebinding the device. I saw no split
descriptors over 23 ring wraps on Almond+, but that does not rule
out a split on other traffic patterns.

> What happens if the reset provider doesn't implement the .status op?

Probe fails. The drain sequence needs the state of NI, DMA and QM.
The CS7542 global-controls series supplies all seven resets and
implements .status. I've documented that requirement and replaced
the undefined ARCH_CORTINA_ACCESS dependency with ARM || COMPILE_TEST.

On Almond+ the QCA8337 supplies the RGMII delays on its CPU ports.
The MAC must not add them a second time. I've clarified the fixed-link
example to identify which end supplies the delays.

I've also changed TX to linearize and zero-pad short frames to
ETH_ZLEN before DMA mapping, and documented the 64 MiB no-map region
at 0x1c000000 for the supported 512 MiB memory layout.

get_device() alone cannot preserve DMA translations after unbind.
On teardown, if I can't stop DMA or assert reset, I retain the DMA
buffers. I've excluded IOMMU-mapped devices and limited orphaning to
unshared skbs with known socket write destructors. A persistent
failure still requires a reboot.

Thanks,
Fil
