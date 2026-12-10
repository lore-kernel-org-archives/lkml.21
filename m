Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929788;
	b=AfKXRVlhKZkiFcPVMKm98RrsQcoHbrX9exaFq4JLz0iWzsTV7rA+rWK1wi+zaSPXOJ1F
	 ZMTph2vWEe2RJufrbf/Wjr7jmVmV13aQUuRDuPGY8E/yAQBoWrRMJsc1ZBE0MLTuK3Tcr
	 djlG9T5Cn7KHBPUWz/Gk2ZsglOf+pj6aJkjE1LoIh2FGLZR9m3H0CBaToiFg3SJOi0WFH
	 g7nkRajvGJ/jZ4/iOCMpVa8bSkrGISFQn1J35PneY2A7iS1HHT/dhANvFPbI/dpget4Pd
	 vYCM7l7cu7DWwyiFa4pmOT4D6oeaGDHBH8ZJF2C+sl93/Zrm0OGLHJySNta+0aG5NtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4qWVuVk7IF40tE+oQZ4mtcDlnaR6rgNfcqsTCh6RR/4=;
	b=QraTjUgaw7GxEB5Bop+v47PLTxBbhED8BUcesmKCkl6nNdVdpnoGJUl9yo06vJpF8pBo
	 sDfqmtfzlNsukbmdAuVBPfUbN0hAOd+BX6rjGZfzwyctZ5hJIDiwZX3iZpVZc22788xBg
	 xZ6bxqYGZ1kC+CulwsE9TGV+jl6x4ob3jfGwQDCwuDOpBMXHqS7wR1EauGh9XnwMfyT+2
	 x7FMQUqqqDnGbIx222qLAvHBouLOAtXlpmRvwBW5LLjABpWHFXtPsqXzgAvjYo1wXTlCm
	 mhjIBBnGAnzx9s+KqzkfibLoJEffGqVkQvhYkzEd+td/JbMrzUJF7gESp0M/qqO72ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KZXUkUBl;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82086606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82086606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KZXUkUBl
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdebc913d7cso137615a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796929788; x=1797534588; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4qWVuVk7IF40tE+oQZ4mtcDlnaR6rgNfcqsTCh6RR/4=;
        b=KZXUkUBljEp8xxDMa5EcOUVG3DQEcz0tFqFi9in4PFKZj/H4nmmTpURBMLWvvhPS3j
         7YVJGwOdlVDhCGFXp2DvCYKW8og4+Y2FnGfMpu0rg4UaXgSTB5Ug0HE3aBSpc47sJ5VT
         3BM6t+cdde5j+csngcFwrqx2lkJCIhXKOe1rupEcdlevaCMzpA2aRYHC2ZrSyAKbUz/k
         osSIFzPVm8MJa2kefKw2lzHj2lOojQ7LcEkUwA+wi6OaWcKP1EELI4DYihhMD5VsfMlo
         ONCOk5ZLYDmsvu2D/X6QI/d2xIHNQyCkE1tFpd1cadEyFhZlB1jzEi0P7ylhtKFcJ2QH
         6J5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796929788; x=1797534588;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4qWVuVk7IF40tE+oQZ4mtcDlnaR6rgNfcqsTCh6RR/4=;
        b=ezPRn5cXzaFzA302nZ+7aChYqImqLsoVcK+pHbs2zyt6EH3RCXAduR4WQMXnL0czRy
         O929KYOdJkwLEFe6SQnWjPkmHxW6ZuTEMMnBdPUMBiW0kU1xMuY9YbB8l7P28hlPvREe
         Rz2Qi+AFo/xTihS/3+nN8WasHtGCma9dm+2bVfIAmNrwmB3h0zt4eg4seZowrhrjBX1C
         lqfgvfbvkz8w1PtlXDYszU0I+IOH3Ah0uCNN+8kiU5oKDQ9PI3uHzmfyE86LeqmosOEs
         knZIYAbO0wAkFHMGURC6q/9Uon4CTWZrYhXnh92Tf33XFNjdFqgqvDCsTHm/gkB8C3XZ
         aB5w==
X-Forwarded-Encrypted: i=1; AL+hErE+2ywOUNeWdF4zhPyRXOHItXckg9+r2bflUWK4SVQjl43nhlD3f7pZytaOT1FrBxuW6dD0fYaJ8a6PgNQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/dXHfFhff+GlmyocgYlOgFvIIKJba8FqkXoPAuOKqmdrjDMsza
	/G7WjZfLgmw+QUMVvuKnbmfIMlaur/8ap0uZx0GnaBNDO2JrdNS8n6m4yzLVsOFK/bULtdYr2FZ
	roGww/qEZBWxYp2IFTIU9A7PsHAPlJjs2DQ==
X-Received: from pgby2-n1.prod.google.com ([2002:a05:6a02:6502:10b0:cd6:23e7:ad7a])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:7fa8:b0:3f9:9897:4ac with SMTP id adf61e73a8af0-41f3248cdecmr175047637.60.1796929787768;
 Thu, 10 Dec 2026 11:09:47 -0800 (PST)
Date: Thu, 10 Dec 2026 19:09:47 +0000
In-Reply-To: <20261125182239.2291980-1-rathodpriyank@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20260708-pci-aspm-fix-v3-0-6bd72451746e@kernel.org>
 <20261014205117.GA1665327@bhelgaas> <atG61oicHbsLKiib@debian>
 <20261016220900.GA2020355@bhelgaas> <20261125182239.2291980-1-rathodpriyank@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210190947.4030724-1-rathodpriyank@google.com>
Subject: Re: [PATCH v3 0/8] PCI/ASPM: Add pci_force_enable_link_state() API
 and convert Atheros drivers
From: Priyank Rathod <rathodpriyank@google.com>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Bjorn Helgaas <helgaas@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, 
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, Val Packett <val@packett.cool>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Rob Herring <robh@kernel.org>, 
	Nirmal Patel <nirmal.patel@linux.intel.com>, 
	Jonathan Derrick <jonathan.derrick@linux.dev>, Jeff Johnson <jjohnson@kernel.org>, 
	Qiang Yu <qiang.yu@oss.qualcomm.com>, Emmanuel Grumbach <egrumbach@gmail.com>, 
	Matthew Garrett <mjg59@srcf.ucam.org>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Manivannan, Bjorn, Ilpo,

Gentle ping on the note below, as this ASPM rework is currently blocking
pending upstream series including PCIe Lane Margining at the Receiver
(LMR) [1] and bwctrl bandwidth scaling [2].

Manivannan, please let me know if you already have a v4 planned or if
you'd be okay with me taking over and posting a core-only ASPM
series/RFC (keeping the ath* driver conversions separate) to unblock
these dependent series.

Bjorn, Ilpo, any preference on the API direction outlined below (keeping
pci_{disable,enable}_link_state() unchanged and adding a separate
per-state refcounted inhibit/uninhibit pair with Downstream Port +
child device support, vs. renaming pci_enable_link_state())?

[1] https://lore.kernel.org/r/20261125-pcie-link-endpoints-v8-0-19d49c17c05f@google.com
[2] https://lore.kernel.org/r/20261119-bwscale-v6-1-9a9a715fcb46@oss.qualcomm.com

Thanks,
Priyank
