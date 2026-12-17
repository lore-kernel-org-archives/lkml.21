Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543953;
	b=FZho/elecx/Tm2jmnOA6Do41TsNbkPF/wq1h0/U2wmh6L30kv/+hdDpyqyMhpnFTRBW2
	 NpPObNOqWXIlQvkrxyO3SxEs/639M/aq+Lt2/K2gLCHztCZgWgqygH6EOW6Js/I/s9BmO
	 CoEyBo9TQrYT0CgfR8ckg7Va1MJNT2qkW/nQSXQ/R6Nyw70Z+6ST92vbXROBIsFar0K0x
	 /Vf59GuJWcum+7cxYkyancKLxuNRvqj4dmvbSd152kAdxRyvu5NFGZB1smTu+iJGhlZ/J
	 btmYGJtjNRlUXNmxVtzYQlG43ra33hlrvSAIUdqAX1JgrIntiRTFj6IttfjTYdsZX4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=aNSFuDUq869USr8M8ff0W+i0e4BzHm8jbklno3/4zMI=;
	b=P20dEmLZ9wFVqr6RyYwmxGvfOxjfhRoj9my1NPR2WPV3pSvZRK0rV2WLw/71G530PA9l
	 7wBIbOZaeOi4VOmEsVy6Xw/i8472YJd3zqQz9Wx4MRNdx34KzfHDIQiP88THpdsaryJNB
	 qBpN7lDt6fFVvGkcNOjn/UncPZHlsoHGtSv3+Epb4dtzggnAWkI/ViJM0MdxInNolK2QA
	 UpmlTmCBbYyZb9TvHOBWc9wTisj0pCnEDY2EKrIH9b77JrKT35FFFe1i5+A90sraiemaS
	 ezh+PVFlh5cxjqfn+2lTi6mYYM+CRizP0nODGietMIsiJsXhgSTqMOJykt3Lo0uho4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NOC6pjMN;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E049606A337
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E049606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NOC6pjMN
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-72738a1be9aso1057098eaf.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797543952; x=1798148752; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aNSFuDUq869USr8M8ff0W+i0e4BzHm8jbklno3/4zMI=;
        b=NOC6pjMNbdxSk7ZU/N+gjgvWJ9BT0sSZBjpzY0rfIggUjTGW4L22vhz4OAZ2mzvC0Q
         EzaxGcAkpIREHieWerN9aU4qA1frIKrJ3hbetZasL0+djqZqKmuYi6mrBBiplkeVdlhz
         +b9ysdLfZrL658+PE4r1TGw4YmRN6d1iKliG/M26GmizGug1bj8w0QYgXIbRNzOIYgc2
         h73DyHPe3lU/ku55asJ2t+86oap9ndbnmhENPakTp2kktXqjQv9jT0VgVJyGNUdg3ni3
         ridsIoo810b8NOdQWvYbZnNUDMdRFYM/OVI9QxeDzeFurnMgT+f1sztAZYFkA97jOSTn
         rOGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543952; x=1798148752;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aNSFuDUq869USr8M8ff0W+i0e4BzHm8jbklno3/4zMI=;
        b=pqnyPQXoMwwXB4lnWl5oBqjE3Hqfjf/VX1MSECufTefL3ySr2ezDBi7mkEUx3E7qZh
         iYMG6THMhvqI39N6oJIF0oeyKPdkyJstbMuoIh5TaNjaFx17QzdxznmgQlwDpzSgsnEC
         KimH5+rMOZ/CSK3WytJx0Ap8A/LmqwYxdcEjLW9drhXffV/ZuO4T2DuckHx4scrVecOV
         DbjzowMSOwgCHFRk1MiGtfFFmeNRO2lvboJDpnyvcMgd3S87ZXazsUwglSMIBw3d5sRO
         J2VMSnO2kXbnKbbtZnpjCrj8uTY0ub7vgstLII7YEZM9ohiDngkWwpRMLZ/8i3l7gi1r
         GPNQ==
X-Forwarded-Encrypted: i=1; AL+hErFfkOL1L7F3ZzqVHAhUQ5NE0MBydrTUFU7Y9aG84LDySmsRXevzSRwsdV9rEz60bKIBO1kV1WWRhBW0vqE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGV7AUVIF3aL5yH5Y22JOS57WVpOwb3okh91O3YGAN2sn9PGME7
	TkJ03/6IA1t5OT/9rwbW1dO/5OL1IuUEEOxkPFwp+1TZEjccFXT3SG6bd5gFYMS3a6hi0J8+ABP
	E2wlgO4Gb9E+TdoLLuENHZ7EW999aqrVqQQ==
X-Received: from ilb21-n1.prod.google.com ([2002:a05:6e02:5315:10b0:555:2fa0:8426])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:c1fa:b0:582:4f94:d9ce with SMTP id 5614622812f47-583c00d34a8mr105556b6e.35.1797543952146;
 Thu, 17 Dec 2026 13:45:52 -0800 (PST)
Date: Thu, 17 Dec 2026 21:45:51 +0000
In-Reply-To: <b7f82a7b-d37a-476a-a822-e520f4aff31c@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
 <sashiko-outbox-274606@kernel.org> <151ac8f7-523f-420a-a952-275258fdb9db@gmail.com>
 <20261217180611.1137866-1-rathodpriyank@google.com> <b7f82a7b-d37a-476a-a822-e520f4aff31c@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217214551.2086490-1-rathodpriyank@google.com>
Subject: Re: [PATCH] PCI/PME: Handle PMEs without an interrupt on runtime resume
From: Priyank Rathod <rathodpriyank@google.com>
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Lukas Wunner <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>, 
	Lyude Paul <lyude.paul@maintainer.cc>, "Derek J. Clark" <derekjohn.clark@gmail.com>, 
	Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>, 
	John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-acpi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Ryan,

On Thu, 17 Dec 2026 13:57:49 -0600, Ryan Brue wrote:
> I did have to clear it in a small bounded loop, because the pending PME=
=20
> doesn't raise an interrupt here. If Root Status is 00030009 on resume,=20
> clearing it once gives 00010009, the port's interrupt count doesn't=20
> change, and the port keeps waking up. Clearing it again fixes that.
>
> One question though: pci_pm_bridge_power_up_actions() only runs when=20
> resuming from D3cold. From D3hot, could this lose a PME that the port=20
> reports on behalf of a conventional PCI device? If that matters, would=20
> you limit this to D3cold if it were you?

On 0x00030009: bit 17 is PME Pending (PCIe r7.0 7.5.3.14), so clearing
PME Status once lets hardware promote the queued PME into bit 16
immediately. Doing a small bounded loop under data->lock makes sense =E2=80=
=94
just re-check PCI_POSSIBLE_ERROR(rtsta) and
FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta) =3D=3D pci_dev_id(port) on each
pass so a queued downstream PME isn't swallowed.

For D3hot vs D3cold: pci_pm_default_resume_early() already sets
port->current_state to PCI_D0 before pm->runtime_resume runs, so
pcie_pme_runtime_resume() can't see prev_state directly anyway. If you
want to preserve conventional PCI PMEs from D3hot too, you could call
pcie_pme_walk_bus(port->subordinate) under down_read(&pci_bus_sem) right
after dropping data->lock (guarded by `if (port->subordinate)` since
RCECs also bind pcie_pme). It only touches non-PCIe children with
PMCSR.PME_Status set, doesn't clear port->pme_poll, and avoids any
async workqueue races.

Thanks,
Priyank
