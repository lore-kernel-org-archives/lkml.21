Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156107;
	b=Kgg3VuuEISQt8WzVOXSwB3A3fn0A/fDbKcEQWDxpNc9zkxbybRh5U1Jo13/BO+3MIVxE
	 t2LFgfuuUjWlRTmd6xeeVlFGlH0lu9+5hTFOuTYFHqP2klMibM2owqCpmPjYIZ6BqQSEs
	 bAe3goLwoGqerUMkppzGEA8q7m0ngEo9aY803lIDeey05kFyBuNwlUrtlrwVhPWW72uij
	 tJsSTlPBS3Al/5WOFeKRvuLbtIymMysUygeXtTwo1xEsu5lj8fGmDMOoRTMO53Sbxrc+J
	 CdOdpJuuSTO29ltIpGkpXbS+2973cJQZI4u9db6IaWrlMpYsAxXIMFOIm+4DjEGPhYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156107;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=grFAmn4OyMsmVr7/CFRDUrEyds+ZEYDFkscRxxwL9BA=;
	b=Ux9Eco84owEeFHO3wCXgRpuNnswP7xEOzEYLaJujFl+coSoMVZaHKGe2jGxFvAdjpnNZ
	 3RIOLWsQGuddT8pEsHqfEOmXcfsrIFIP8echVmUF/vYXg6aK+EdlH2Iw5qqQdkO9RaeLb
	 BqB47cKlwFvaMrGn9caUjVklBy+xlK1Ioe/MIdD6z92tWawvPutrSpHpFPWdLrtTk1R4G
	 1qt2rXLvRdbcmS6M0fhMUgTxU0E3My9koLbtIuB5lMqLMeZIi80bpS5lxQskIb2G/eZO6
	 WiHzoKOYVm9X6ixM+ZkYjZrCCy02eA4xqal0N3yljjEjQIPiltf3oTb/bG8jzux7PbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6671606A336
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 20:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6671606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-862ac6a951dso5246570a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:15:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156106; x=1796760906;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=grFAmn4OyMsmVr7/CFRDUrEyds+ZEYDFkscRxxwL9BA=;
        b=XsMNBldvTu4kJXw9K5g1oKfxXxgyP5E4lVZCQu50mFmK/0Yjt5ROsBPl7ai3TSkoMk
         5FMaIEBdL+jZ6Agfmbk18RrA0bkuNxD+lSvCVM5+acIyNDXtkpoGSrBpulqLu7OjfJh1
         pmf4K/+6C/nvmTtRXYNkqYHpuvJKs+PTJSQGjn4EhHQCjvjREpgNDjgCUnpiSmzfO3ID
         IHz+eLnuTGbA5tkSMcCjwWakevLG7LAJ87/0/BfL9XZVbGegJRWILJ/dapTsCdZ7Wzdz
         c26wJZRC4ckkGOsNOxbm+fBOS+LGzcMCo6PpO6wpZPoBqHwjj7PpkVBnude5AKKSDzE+
         7zuw==
X-Forwarded-Encrypted: i=1; AL+hErGvi/iEHszeepRNYQchW2/5rXTccK1WOjTD9i4Z0zavmxHw0y3GEwj7A1lcxfNAmxYb/+L0ZyuaxysEuno=@vger.kernel.org
X-Gm-Message-State: APuU4Z8A+gNZYo4j+afbSsnv7NVssacuZeVyRbgZGxo/xVx31BTbJMmu
	B2nnb6nVAgtAxfK4q3Hlgz27xjpOu/sia4hJdwku7vTg/akBa/jiOMjm
X-Gm-Gg: AZFdTZeQazVz4u4lqEhSsYIJi8tLWftlygK8VKjsbb0yR2SxF2a1YLVk5FrmYrUnAn8
	fJJT5rEljdtS2g2e96dhgSZbqlXzHCxKlH0sFWM284CJg/ySkjHGrrTSCEpFVEjYQLKwDWAz4yt
	c0wcAuz3WY9hKAtuJAkSXiMVPv2XzzAfTmb9uInhmlgAzh/2fwdLbUQcxFbCosHPs4IhxX0Yper
	hvj2Ug447NM9BVdfdM5B29+kVw1SH4g78Ak1FRCK30fJPowZOML1roeMY+RU/tLaDZWf2mAFoNc
	sOU6+5GF63Ks8ZUJArVouWkTSw5qS/wjrBaNsas7f46NGx79VaviiodHMDx5AiGNLZpGnSYfPr7
	/+plChSU8aHRTcUwyHabLmMgof3qVq/FmDpAKGwOcrca5fmsgmpVA41K9UxwE6Deur3C3e0vLif
	PIFgDsPJlwG0bbXUS92GBQVIt/HpM/1WiYNpH47vLnIPGQDF8ak3sDKD+nTo0dk1SKK4XMNa6vl
	/vAQ7hFX0rZfm4n9q3/a5/etoMgwZil1Hfmdr3lP5F99RH8eEAhk++E03HI1S05y1BTdGB0R/hz
	jIFg5A1yAC24fg2OmHv1v5l0
X-Received: by 2002:a05:6820:55d8:10b0:71b:85a5:c1c9 with SMTP id 006d021491bc7-71b85a5cd11mr13215180eaf.48.1796156105717;
        Tue, 01 Dec 2026 12:15:05 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:866:d34c:147f:96d5])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863169105b7sm28575155a34.22.2026.12.01.12.15.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:15:05 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: "pstanner@redhat.com" <pstanner@redhat.com>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	linux-ide@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ata: libata-core: Do not use pcim_enable_device() on PCI resume
Date: Tue,  1 Dec 2026 14:15:04 -0600
Message-ID: <20261201201504.1308278-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <022e98e0c153e1e306fd06bf9198c25f32645389.camel@redhat.com>
References: <022e98e0c153e1e306fd06bf9198c25f32645389.camel@redhat.com>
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

On Mon, 2026-11-30 at 14:00 +0100, Philipp Stanner wrote:
> That's evident from the *very* verbose commit message, which I think
> should be slimmed down a bit  :)

Fair point, thanks for the review. v2 will have a much shorter one.

>> it would need a pci_is_enabled()
>> check in pcim_disable_device(). I can send that as a separate patch
>
> That's not a good idea. This intertwining makes the API inconsistent.

Understood, I will drop that idea.

> So will pcim_enable_device() still be called somewhere else?

Yes. The probe-time enable stays managed: ata_pci_init_one() in
libata-sff.c (used through ata_pci_bmdma_init_one() and
ata_pci_sff_init_one()) and the probe functions of the other drivers
still call pcim_enable_device(). Only the re-enable on resume changes,
so that it balances the pci_disable_device() in
ata_pci_device_do_suspend().

> ata_pci_device_do_resume() is used in 28 files. Will the parties other
> than cs5520 be affected by this change? That seems quite likely.

Most of them suspend through ata_pci_device_suspend(), which disables
the device, so the enable on resume matches it. The exceptions are
drivers whose suspend leaves the device enabled: pata_cs5520,
pata_triflex, and the broken-suspend path of ata_piix. ata_piix already
skips ata_pci_device_do_resume() there and uses pci_reenable_device().
I missed pata_triflex (sashiko pointed it out); v2 will handle it the
same way as pata_cs5520.

> That change looks suspicious. I would expect it to be unnecessary if
> all that were changed in ATA were replacing the pcim_ functions with
> the pci_ ones.

pata_cs5520 does not disable the device on suspend, so any resume path
that calls pci_enable_device() raises the enable count without a
matching disable, whether probe used pcim_ or pci_. That is why its
resume must not go through ata_pci_device_do_resume().

Moving all of libata to the unmanaged API would touch the probe and
remove paths of every PCI ATA driver, so I kept the fix to the resume
path. Damien, Niklas, let me know if you would prefer that instead.

Weidong
