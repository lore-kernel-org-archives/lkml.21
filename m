Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636635;
	b=T4El+CwBf0s/clGtD2tZOds+G97wJRyoynw7UdSOY68bm0wigyupglro/Om3xV5fmrgJ
	 u9O+m7p/HETE5cpZBF8EZ6ljrtlJF6JMAaiwcJcCA5R3VllqRiB7T6CGIAxaRtIWDLRFn
	 VAv9ooTkS9D0qwXylvB7tGSVN/EoGAKcnd5svzqigf+7wWRVrySF0T2DocO/dklJw00HY
	 yXTdRJQPje+DevyyHR3hkf8NKr0GH5q+3SzMl/AogH4d0g8ZH3ICAUCXSy2ZYhh8h/xB7
	 rxe7dO99tW2x7rC6meBTOE7zdHT3t9OBJgpPMi26pZELoLK3jbM389x7OB0Bcfn25lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=L3dqlobB2ImqqLzu2AnM20Su5ZFOwTGRLDhlUm/4a8c=;
	b=cq18g9DiMb3Zu5W04A2/MLRwt8RMDDZyS1iszTJ4jqfmXExMkrrSc6LL2JkTeLh7zrXP
	 nvwc4syyBTaFKzqPiTLQixBKo3UxzBEnF9dj8xmlqEWT5L0Rs1WP4LcpXmxvczEwZL4Wo
	 +kU8XuKVeJFJKgAwAjfOL5UO5khHQ2N9whWEUZvJSoQL3362SDXjTlXFjluhCd3Q169+p
	 Vq11UcwRgK6P5/6MoNyIKCuWc7hWs9EbCqzR1iafwE/pF8DUxsXskwUWBWdNprrX351UK
	 UhJVwXbhhcZLn3XFcW3X/WBytuo/NTwhI6NF/qRsYKYaqlTgMTAaMG/NBE1pO4U2/kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ExmWCQEB;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29883606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29883606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ExmWCQEB
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bcb13eb3a3so1078955a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:17:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798636634; x=1799241434; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L3dqlobB2ImqqLzu2AnM20Su5ZFOwTGRLDhlUm/4a8c=;
        b=ExmWCQEBXh0ezbwGgwG79+f0yKMpO65ECsEgLg1CX2T0B57fTU1pJtWKi6mQTfZehu
         m6oG8eEMX1Lt4vbHIbK1l/jx36SLhnbrDj+NAy9gd/KA/m1uPPCqOGS25iS/Bh2IFjJ3
         8EuEvWMCIjKH1XkgFrCypuqQje2CVdLaCrpZPlPPxE7qJ5tGH8FaNwg5iAaQQ9ZZmAiV
         WOSe8HzlfEBgNYCKpqfrvNtivcnQ6nNXWLLmSgf9DSxl5N6p6wQSK1U5umZQz0RFEt7B
         sb710ZM+EplFm0Ku5KFaEdhlpC11fq/ToTl67Bj5GjWE7YZsnGGTiMh50rm0+4TUQ4eI
         nuig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636634; x=1799241434;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L3dqlobB2ImqqLzu2AnM20Su5ZFOwTGRLDhlUm/4a8c=;
        b=GN358g0bfvvGRsfLAltvKqvt6170L+BEgR0bTsg4g2SzqAXohWcHIhI5yWANzTl0wK
         awSdV4GzJS+kjoN0B28X1JhSm+Fe4UuOdJy/SGor8+TnovqNlD+tm4qqQ+P/QHKImAcl
         T2qhwWjSkf1ThO3WzNDBYKC5UPWkI8aOsoXcAslO+Srpq0BMtZKu9vowA8y4y/cA4tBi
         0BsRmgFs1NjeQ9krD2eP3mLIm5tqoIL9AVSxFmNvRhozWGhcyJrebVa4KG65GpYg7rzU
         +XnAA4W9mAt/LwDO4oOQShUlzPyT7FMjhICe+FFic7RWoN+hAdx+wYSx7uCo3ptBcbqP
         e9Ng==
X-Forwarded-Encrypted: i=1; AL+hErEUhAptOKj51HL2NAAVAhluOpcKqF/V83/1YUCVG8lJHQ5+v85bhhFMjkqupPEsPMP8SNNpGmg5BGYETEY=@vger.kernel.org
X-Gm-Message-State: AB4q+uESm7ETt9ARjhgI/OfGJL8FUTM3l8M5gSqEV5ienEXUWTOYOyfL
	jv9KJelEmNkNr3+NM+LHjYAoXvnEwsyBGbgTgjhzqt85Y8p3cihfQJdt
X-Gm-Gg: AZFdTZdHv3ZT7XThHDMRuyqceeWgZk39NPpPetF6F4r2ksD4DOhUO1dnFKRUL9XOBCc
	ASoRIsU4hDs00iQ5gjd6eTUUYlidF+Zz3/Wuznx0xR/AWmLHuxOcXzkHPu8wVdJv8tGV1jY8ZvW
	xgZ794bhXEisJObfI0VP6Jf3k5LDF2mhGRhSy1oGMcjUaosLqXS783JlyO3tPUaccqCkoEzX/By
	cnj9X6jkwSIHdshlaLRF4/6xC/r3tK04EWHehLuKJnDl0lE5DALdpykjx0q7u+6zlYP2eaND+yx
	JyeiVhofA2F7GVpw2J/RU8vfIP8mQCXDhytepzLDjFtfb8KI45/GeKAQnTiHv5Q8aRS/G1qahqD
	tNfXJU6StdrmoYKIEWabRuIhdpAqx81BP16em69rMy2dGYqHIfO/hgQYFyNJwP+8sUSB2IlAgpQ
	9G6QSIl9Vczm5THhRZnZCWg5BuYRVS8Sa2u39NN5DLbExwY9vVEhL19LsPQG2tzD3joJt4W+AbI
	bymfsKlV/j2+8QiHfATEPPUAb6Hw9sNjEWy2i/Q/772Mixb4w7eaCM9q0HrWXaWPHwXlw4G+uAr
	C/N8hyLtXmE7odbzalO5+aY3beYW8nxGFEwnjKa1dBTfFF7SQXUcHXuGWhXFBjVxTcI6Kcu/h/i
	TXA/osJkx
X-Received: by 2002:a17:90b:4c90:b0:3b9:c2b0:864f with SMTP id 98e67ed59e1d1-3bbbb7c8b8amr23324954a91.51.1798636634502;
        Wed, 30 Dec 2026 05:17:14 -0800 (PST)
Received: from localhost ([47.82.70.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbcb53e62asm25879573a91.0.2026.12.30.05.17.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:17:14 -0800 (PST)
From: Guangshuo Li <lgs201920130244@gmail.com>
To: marek.vasut@mailbox.org
Cc: lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	mani@kernel.org,
	robh@kernel.org,
	bhelgaas@google.com,
	s-vadapalli@ti.com,
	Frank.Li@nxp.com,
	cassel@kernel.org,
	dbgh9129@gmail.com,
	kishon@kernel.org,
	den@valinux.co.jp,
	nm@ti.com,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: Re: [PATCH] PCI: keystone: deinitialize endpoint on remove
Date: Wed, 30 Dec 2026 21:16:58 +0800
Message-ID: <20261230131658.1745182-1-lgs201920130244@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <a3db8ebd-0a99-4436-821a-f12d353ea6fc@mailbox.org>
References: <20260916080030.2960608-1-lgs201920130244@gmail.com> <736ff398-98fa-43bc-9771-1b0d4c2a591c@mailbox.org> <CANUHTR_AAKH13fRAwLY5wzMjhWuzwET=-359ZMNh0VU4tULrKg@mail.gmail.com> <a3db8ebd-0a99-4436-821a-f12d353ea6fc@mailbox.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Marek,

On Mon, Sep 21, 2026 at 04:46:44PM +0200, Marek Vasut wrote:
> >> Could you maybe cache the mode in struct keystone_pcie {} instead ?
> >>
> >>> +     if (data->mode == DW_PCIE_EP_TYPE) {
> >>> +             pci_epc_deinit_notify(pci->ep.epc);
> >>> +             dw_pcie_ep_deinit(&pci->ep);
> >>
> >> Would it make sense to make dw_pcie_ep_deinit() call
> >> pci_epc_deinit_notify() , to avoid duplication in controller drivers ?

While checking all callers of dw_pcie_ep_deinit() for v2, I found two
issues with moving pci_epc_deinit_notify() inside dw_pcie_ep_deinit():

1. dw_pcie_ep_deinit() is called on probe error paths (such as
   err_ep_init in pci-keystone) before pci_epc_init_notify() runs, and
   on PERST#-driven controllers (such as pcie-tegra194) where
   pci_epc_init_notify() is deferred until PERST# deassertion, whereas
   pci_epc_deinit_notify() invokes epc_deinit unconditionally without
   checking epc->init_complete.
2. pcie-qcom-ep and pcie-stm32-ep already call pci_epc_deinit_notify()
   explicitly before dw_pcie_ep_deinit(), so calling it inside
   dw_pcie_ep_deinit() as well would notify EPF drivers twice.

For v2 I cached mode in struct keystone_pcie as suggested and kept the
explicit pci_epc_deinit_notify() call in ks_pcie_remove() to match
pcie-qcom-ep and pcie-stm32-ep.

Thanks,
Guangshuo
