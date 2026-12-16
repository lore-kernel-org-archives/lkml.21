Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444426;
	b=Sv398inPCMZBmB8CGY1KBjm4EdHlDEKAD8W/DuUQYSEz20MPZOPRNq+k4oVKdP2EjhKX
	 EQYi4LDc1L0IqgAIEdZFLSAR8MFA68x4G+OIfcXcPrrxY5oT2YuhQEk0bdufVWIDwOuTM
	 kcmehO8J059LyvvAB85FlNxERL+iy3kSVuPB0EK67mve6MUopxg1KBHFkoUE0VdOqKxJu
	 XOfJS7RPbmFU0KT1rXz9ZbE0wuBIAFshfqDYQ2vZW4bz4/lTa3gC9Y2y0SiXQsiqrm0jW
	 ul1yDSSmyhSuuMZnjwJj7H2F7Y/ySEx58tqCPdILV2yRR8cy1tTk6fwwCEkWmFapEjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=I0FJh9ZdMnWennxTLOuQ8lrjVyqzbbMP8n6deSWXQpc=;
	b=cXuqiQptBvYGhqrdWmHmqZE+IPpqSx61xm4DZf4JLz0G+xdCmdM1CyJMBupvrN9FDFkw
	 w2GjsvB85RN0VnumUNwApiKEMQt659ae21DiHoRXtXQG3u8kmyR9dB1jkbPrY45owV/DH
	 YYKRCq7hPmfwuSDHEF03vw7OhBLlNFY/x+C4W3qXu3v0BasARMklTiEFzOU11/+mdsJH9
	 L1xJMNs79Pot68ZoaCUZYU7+CoMgMVcozFIiUk65/yiGqEFHbdvxc0/Onus/jhYKWaSZk
	 24rexKgKclIhLMhDq7hiaETPWuQ6/cq8zlkruA5HIkXKXKYFEKATxlwLL+1zZyMIdrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VH6GcUy5;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC93606A339
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EC93606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VH6GcUy5
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-722196b4357so695942eaf.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797444425; x=1798049225; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I0FJh9ZdMnWennxTLOuQ8lrjVyqzbbMP8n6deSWXQpc=;
        b=VH6GcUy5zH03RiovnvdG+EHt5G6xkYZZSTy9S8rJEFiaN8J6CMdCAQNw1KHg4seA0G
         3DG3NUE1tJYJoJ0PBFPkITiYZf0+gTWGQM651KynyDkjmNj2o2c/2q6oZU5r7V+nk8XU
         rmb9OVxpGaNOXxHGhMzlC8VM8NmZ0dOiyeBl3aMOh9JeNhLpm4uGK9xHRerMKVfKrzj9
         Cfw/xMXBcE2lLlX8rtLOztZh05cPzRt9ISsI0DLcsdwcKJjUIVG9n0BQ23lAdsr0H8Vm
         030QNd4XmUP25JHSGW4MQQ8eqbmSpOnqsDwcUO5gPHKiCsBUgnbbb47PdE9Ea8JxiL9U
         E/Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444425; x=1798049225;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I0FJh9ZdMnWennxTLOuQ8lrjVyqzbbMP8n6deSWXQpc=;
        b=1kNw0qW2npCuVWAiUyiijwV1KXlPHkJxLpQ7sOupSJbysnry40RePRNX6yRziSH0Y0
         nLGpplT8zU5cP7LPgUle2xSZHhlL0zIsf7Bxfbh6sviVMPyWmJOu5qISEfLYZoaJvBa4
         CrfN10mlOAv8D4HtcBdyfCbA21BsetKZy2ahv8JxWYFoV+uFmcoCPNQGqd6GCCza+5yO
         LWLYgVyzXrd0nmltuvEOZbsVTQOqIbBEcWnehu00gJCeqj5v8YAaC4b2H3NBgu9qotHJ
         WnAWel6SbCUx6e367yZA+OGJmq7QjuSxWB+G1e657xh1ZQE1EPzfCg+BbfSlmxb0exXc
         eROQ==
X-Forwarded-Encrypted: i=1; AL+hErFI4iWgUOhuh5h+dL0Oo2ViCuHeHdHed/mJu93RxRsFJi9njl4I/VlD4vMmJiImqw3gv68xvOCjk1Z17gI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjrlAw21GBKLXQoEh/9hKHZsMdJfolyEJW9JOPb/5/HuNBKzMt
	wUx3lAVyKI4wMdfQ05DYYFElo5H3+dfTLjz7Pw/0dPHjpnNWjZ21HL9Tvn7+jcF3UXGcSByNFG7
	FX9UI7/H4HrXsRN0yCdpLeQYOVeIz0vt19g==
X-Received: from iozd7.prod.google.com ([2002:a05:6602:3287:b0:9eb:4e05:f782])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:6ac2:b0:71a:e0bd:ad07 with SMTP id 006d021491bc7-71ff0432afamr2508949eaf.42.1797444425102;
 Wed, 16 Dec 2026 10:07:05 -0800 (PST)
Date: Wed, 16 Dec 2026 18:07:03 +0000
In-Reply-To: <f7a5807c-a63c-595c-7454-88a11b11253f@linux.intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216040921.1060098-2-rathodpriyank@google.com>
 <ayJtUyhQTkdEKJKw@wunner.de> <f7a5807c-a63c-595c-7454-88a11b11253f@linux.intel.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216180703.3046975-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI/DPC: Avoid NULL pointer dereference if Root Port has
 no subordinate bus
From: Priyank Rathod <rathodpriyank@google.com>
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, Lukas Wunner <lukas@wunner.de>
Cc: Bjorn Helgaas <bhelgaas@google.com>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Lukas, Ilpo,

Good point -- I agree, skipping the TLP Header Log dump when
!pdev->subordinate is cleaner than risking a misparsed Flit log.

Unlike AER's PCI_ERR_CAP_TLP_LOG_FLIT, DPC has no hardware bit indicating
whether the RP PIO log was captured in Flit mode, and LNKSTA2.Flit Mode
Status clears to 0 on Downstream Ports once DPC takes the link down.

For v2, I'll check !pdev->subordinate first, log that the RP PIO TLP
Header Log is skipped, and jump to clear_status so RP_PIO_STATUS is still
cleared. Does that look good?

Thanks,
Priyank
