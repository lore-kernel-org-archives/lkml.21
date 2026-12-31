Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798688939;
	b=lQKHQDAx5l5olv6qSLLetlAizDCXFSXVO9fGfBNsW5Vr6G+6r+OhmAnGmTYFYzv7hypZ
	 GeOUL5jsZ46T5lpjH1uiwWAgFw8IRubsVLYEayu+HAEVnRhygQEZoyJFzz5CIxcSJVrAv
	 vINW0MU52Je/DlJuSpXMq2ODiQ6M+Vs9Bh1UI4lBQyDknbnGJ9jk01BDa4lf6xjYK17+D
	 dJ1x83ktYYylPdxykUqzpgmVEeXG+P+cdrgTxNYUCThkQujAUUuYDfcviQYxQ160mPCzP
	 pmIDE9LwavXC+d05jvufhwv7ZkibaABhk4+FwcqKS0y/zG/B/sWV+nIy7C9F3gbJYvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798688939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uSqOupwTzElZ3U1ICqC+2gk33aZKWm6brMrU2A6T9OU=;
	b=SDZ1QJHRX+Er0iklZwCQp6YKujwt3uS1FNLF1pAoM6EdDUPvCFIlPptTRinBedoWwvM0
	 pfXXnGifbJSlovWDZC0FOARUXvUENbbf+aCblj50eRY/4Qyc4gu535vEMDMKeU+JNXCCx
	 NMl6EGzuF1X/cRc6EF8LDKDmjtntXsevpoW4XXCWPVG/awtLcdGlKbxcq+YPu8MyLjDH+
	 QgwXSSbcssZWEtRZK7AP49XYBlQk7B1ba8n9ps989tpVcZ5drfRMfnG3iFpkaNCBuDBmB
	 9WrsYW/h0JXZN8+qSCPAPaDD1te7LjVX1XaqFWY80kmforgafu/SXZcYLGd3AMM/VJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZoxY2xns;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18EA9606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18EA9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZoxY2xns
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f23caebb97so5153674b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:48:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798688938; x=1799293738; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uSqOupwTzElZ3U1ICqC+2gk33aZKWm6brMrU2A6T9OU=;
        b=ZoxY2xnsjhuoXrjQF5gmnML0htK1RlhtCTSh7UHJXv11vcYJS39eonvCP6v9TowJ2f
         vmAJt5HSZWCg4TPqwsPZcKDjLOPPZ7UGkXVZaE5MJyq9DZ4wijGtllI+2pZi0Wf7va9F
         hBrcOIcORo+VlJdqmuogRl8iyRKOMrRoFwILgjwmlrgfsCX1XA+8oKp84NO94VtvJqeA
         V/KbeJAumDvkO5s9PXUajcQUNaCs79eR382Hl0Ee5aMz9FDIvSavb8vTImGRjEMYipmx
         dryUy/szZszV1Emdysj28B6rKS2l34Pd6OH+bAxHKv2x8vxDNFQNW9WKF9vyyUxy2XnV
         +49g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798688938; x=1799293738;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uSqOupwTzElZ3U1ICqC+2gk33aZKWm6brMrU2A6T9OU=;
        b=Bm2fXqQs/Q4rrCYB3cJGIhgYv3ahNtSgRu0hV3Q/z3D7N3smdbUBLA3m3OizVPd69l
         SIj52N2eSusnnsj6Svivi3UJ3y66ktkHNEFKi7wNoh39AresOaxK5rv2x857caIIBCr5
         6nKWqkJpg0u3PnqmKQoGnYlY0cyPdCylMoFW8QVA3h115H6voo0LhnFn09U+p1NtWisD
         4pmNTr6C3Pr3e1oBBaDNVKOAappQDdbz7ESQ2ux3EgLRnIVtsjwrRKMjuvwZ7TlgLV6i
         14H25mvnXMQFBiiMXYacfT3nO0aJ4nCGR8r4ZkZBWIhSgBzHa+1FknTrU4kToxSXKzV4
         gUgQ==
X-Forwarded-Encrypted: i=1; AL+hErEro3dkq1iskw2hKzto/OmxS1RIt4TWxcx7PqENEtRn3aPXLKvcKNqa9SVS6V7ipktAuvsHb/ni6rAZkE4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKdp2zkVSHIRHJ6SMp6AG17QU8KV4sUwTn5Pxbt7WMOIPhhXHC
	+MrnvIkkEkiwYI/KV1VURKLtYP+NphKqqRHFf8VJkrtS+GXWzT8rAJ2S
X-Gm-Gg: AZFdTZc8rC3a/44U5Lr8VoeywaFthsYNkFDBtuQm+YKTi7sU3cXCc8WHmVJ6RFEfKzJ
	jFXpCLGlGvw+mOG6Xtda4AuY7mOtyj1Znp4zIUO2VGhH5uCfQgiSupwfc3xjdd3Pz22dLDw3lxV
	Bo/bi6YbAh+TJxxBDSsFezGrOVwrJq2IR9IIrFUF/S9EtAJdpUpClZe9HayRbnHsNxwMD6TqL/L
	IeVDEh+8lUPZZxk48fSD92W24OMZeOb0DYJwqOFnd6yQEURZlkDD6BKRRllRZEUG02bryc8OLXM
	Cjcxx/rU0YxTgFrWPi2PbNoRX0+67IkB1jB7m8yjnMS6XfY0LYeKt7UYbSsC+KFsQazP45TedbZ
	jPTep4uL8B2JM7jzWy0dpLBX1L/odANnC30ohLPOYlWSydupaVCqLBKCHj4G2E3S44xy+/yGb8q
	Bq8VWZiUZ7E+jDDddRYwbtV5XFfsXubkGfcrXzikF8Cv+lbekCi/shJvyer5MUA8UmLY0rxJwzp
	UJjRCowxXhoNd+IytqGNwp5pZHHfZkvEdzaB6PP3bSReCJae/94XslwL5TGdi4fXVRh/ykbFnlJ
	xBHmWMls2GXEzu7HU8t7SRI7Tl3260cF9UD3Kuda2juKIvgvPdonIK+DT1xwY74a6mgHxmxMq7K
	IcPRIKPVLHqz0qmD82BjQ0Auogr1C4G6Jxl+pA3321hjsM+DmeOUb45AT
X-Received: by 2002:a05:6a00:3d44:b0:89a:8a44:5db5 with SMTP id d2e1a72fcca58-8f274e35a7emr22544570b3a.44.1798688938393;
        Wed, 30 Dec 2026 19:48:58 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628e3edsm26319209b3a.45.2026.12.30.19.48.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 19:48:57 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: linux-pci@vger.kernel.org,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lorenzo.pieralisi@arm.com>,
	Rob Herring <robh@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kw@linux.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	=?UTF-8?q?Micha=C5=82=20Winiarski?= <michal.winiarski@intel.com>,
	=?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	amd-gfx@lists.freedesktop.org,
	intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org,
	Anthony Pighin <anthony.pighin@nokia.com>,
	Jesse Barnes <jbarnes@virtuousgeek.org>,
	Yinghai Lu <yinghai@kernel.org>,
	Alex Chiang <achiang@hp.com>,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>
Subject: Re: [PATCH v3 16/16] PCI: Release only PCI resources when releasing a resource tree
Date: Wed, 30 Dec 2026 19:48:53 -0800
Message-Id: <20261231034853.69106-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <622e02fa-6cea-e0b7-282e-f1e922e4f0d1@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com> <20261214193310.1954-17-ilpo.jarvinen@linux.intel.com> <20261228024453.89861-1-evanfengff@gmail.com> <622e02fa-6cea-e0b7-282e-f1e922e4f0d1@linux.intel.com>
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

On Tue, 29 Dec 2026, Ilpo Järvinen wrote:

> I'm not sure, but maybe the pending parts of the PCI resource placement
> generalization series would address it. It usually does for the cases
> where something was first assigned and fails later (but it's not clear
> if it helps when HP actually ends up consuming some space for real).

I tested them. Patches 09-14 of v5 ("PCI: Place resources to either
edge of the window" to "PCI: Add debug printing to window sizing") are
the ones not in pci/next (82b2a2eebcde) yet. They apply cleanly there,
and also on top of the merge with v3 of this series that I tested
before.

The case is still there with both kernels. The hot-add that does not
fit releases the window of 02:01.0 and the two assigned BARs under it,
and none of the three is assigned again.

The other two cases are as before. With the e1000e and its driver in
place of the second edu device, 09-14 alone still release the BARs of
the e1000e, and with this series on top they stay. In the topology
where the window can grow, all three BARs are assigned.

> If not, I can take a look if you have more complete information about the
> setup and/or logs.

Thanks. It needs only QEMU (7.2 here, x86-64 with KVM), a kernel with
CONFIG_HOTPLUG_PCI_SHPC=y (and CONFIG_DYNAMIC_DEBUG=y for the debug
lines) and any initramfs with a shell as /init:

  qemu-system-x86_64 -M q35 -m 2G -smp 2 -accel kvm -cpu host \
    -global ICH9-LPC.acpi-pci-hotplug-with-bridge-support=off \
    -device pcie-root-port,id=rp1,chassis=1,slot=1,hotplug=off,mem-reserve=0,io-reserve=0,pref64-reserve=0 \
    -device pcie-pci-bridge,id=pb1,bus=rp1 \
    -device pci-bridge,id=c,bus=pb1,chassis_nr=2,shpc=on,addr=1,mem-reserve=0,io-reserve=0,pref64-reserve=0 \
    -device edu,id=edu1,bus=c,addr=1 \
    -kernel bzImage -initrd initrd.gz \
    -append 'console=ttyS0 rdinit=/init panic=-1 pci=hpmmiosize=0,hpmmioprefsize=0,hpiosize=0 dyndbg="file drivers/pci/setup-bus.c +p; file drivers/pci/setup-res.c +p"' \
    -display none -serial file:guest.log -monitor stdio -no-reboot -nic none -vga none

Then in the monitor, the second command after 03:02.0 (edu2) has been
configured (that takes about 6 s with SHPC):

  device_add edu,id=edu2,bus=c,addr=2
  device_add edu,id=edu3,bus=c,addr=3

Before the second device_add:

  00:01.0 (root port)   window [mem 0xfe200000-0xfe7fffff]
  01:00.0 (PCIe-to-PCI) window [mem 0xfe200000-0xfe5fffff]
                        BAR 0  [mem 0xfe600000-0xfe6000ff]
  02:01.0 (SHPC bridge) window [mem 0xfe200000-0xfe3fffff]
                        BAR 0  [mem 0xfe400000-0xfe4000ff]
  03:01.0 (edu)         BAR 0  [mem 0xfe200000-0xfe2fffff]
  03:02.0 (edu)         BAR 0  [mem 0xfe300000-0xfe3fffff]

After it, 02:01.0 has no memory window (the prefetchable one stays)
and BAR 0 of 03:01.0, 03:02.0 and 03:03.0 is unassigned. The window is
sized for three BARs (3 MiB), neither free range under 01:00.0 has
room for that, and the 2 MiB window with the two BARs is not put back.

The kernel log of the second device_add, complete, from pci/next with
09-14 and v3 of this series (timestamps removed):

  shpchp 0000:02:01.0: Latch close on Slot(3-1)
  shpchp 0000:02:01.0: Button pressed on Slot(3-1)
  shpchp 0000:02:01.0: Card present on Slot(3-1)
  shpchp 0000:02:01.0: PCI slot #3-1 - powering on due to button press
  pci 0000:03:03.0: [1234:11e8] type 00 class 0x00ff00 conventional PCI endpoint
  pci 0000:03:03.0: BAR 0 [mem 0x00000000-0x000fffff]
  pci 0000:03:03.0: BAR 0 [mem size 0x00100000]: can't assign; no space
  pci 0000:03:03.0: BAR 0 [mem size 0x00100000]: failed to assign
  pci 0000:03:03.0: BAR 0 [mem 0x00000000-0x000fffff]: resource restored
  pci 0000:03:03.0: BAR 0 [mem size 0x00100000]: can't assign; no space
  pci 0000:03:03.0: BAR 0 [mem size 0x00100000]: failed to assign
  pci 0000:03:03.0: BAR 0 [mem size 0x00100000]: resetting resource
  shpchp 0000:02:01.0: PCI bridge to [bus 03]
  shpchp 0000:02:01.0:   bridge window [mem 0xfe200000-0xfe3fffff]
  shpchp 0000:02:01.0:   bridge window [mem 0xfea00000-0xfebfffff 64bit pref]
  PCI: No. 2 try to assign unassigned res
  pci 0000:03:01.0: BAR 0 [mem 0xfe200000-0xfe2fffff]: released
  pci 0000:03:02.0: BAR 0 [mem 0xfe300000-0xfe3fffff]: released
  shpchp 0000:02:01.0: bridge window [mem 0xfe200000-0xfe3fffff]: released
  pci 0000:03:03.0: BAR 0 [mem size 0x00100000]: resource restored
  shpchp 0000:02:01.0: bridge window [mem 0x00100000-0x003fffff]: non-aligning 0/3 gap 0 partials 0
  shpchp 0000:02:01.0: bridge window [mem 0x00100000-0x003fffff]: non-aligning 0/3 gap 0 partials 0
  shpchp 0000:02:01.0: [mem 0xfe200000-0xfe4fffff]: candidate 0 not within free space [mem 0xfe200000-0xfe3fffff]
  shpchp 0000:02:01.0: [mem 0xfe200000-0xfe4fffff]: candidate 1 not within free space [mem 0xfe200000-0xfe3fffff]
  shpchp 0000:02:01.0: [mem 0xfe100000-0xfe3fffff]: candidate 2 not within free space [mem 0xfe200000-0xfe3fffff]
  shpchp 0000:02:01.0: [mem 0xfe100000-0xfe3fffff]: candidate 3 not within free space [mem 0xfe200000-0xfe3fffff]
  shpchp 0000:02:01.0: [mem 0xfe500000-0xfe7fffff]: candidate 0 not within free space [mem 0xfe400100-0xfe5fffff]
  shpchp 0000:02:01.0: [mem 0xfe500000-0xfe7fffff]: candidate 1 not within free space [mem 0xfe400100-0xfe5fffff]
  shpchp 0000:02:01.0: [mem 0xfe300000-0xfe5fffff]: candidate 2 not within free space [mem 0xfe400100-0xfe5fffff]
  shpchp 0000:02:01.0: [mem 0xfe300000-0xfe5fffff]: candidate 3 not within free space [mem 0xfe400100-0xfe5fffff]
  shpchp 0000:02:01.0: bridge window [mem size 0x00300000]: can't assign; no space
  shpchp 0000:02:01.0: bridge window [mem size 0x00300000]: failed to assign
  shpchp 0000:02:01.0: bridge window [mem size 0x00300000]: resource restored
  shpchp 0000:02:01.0: [mem 0xfe200000-0xfe4fffff]: candidate 0 not within free space [mem 0xfe200000-0xfe3fffff]
  shpchp 0000:02:01.0: [mem 0xfe200000-0xfe4fffff]: candidate 1 not within free space [mem 0xfe200000-0xfe3fffff]
  shpchp 0000:02:01.0: [mem 0xfe100000-0xfe3fffff]: candidate 2 not within free space [mem 0xfe200000-0xfe3fffff]
  shpchp 0000:02:01.0: [mem 0xfe100000-0xfe3fffff]: candidate 3 not within free space [mem 0xfe200000-0xfe3fffff]
  shpchp 0000:02:01.0: [mem 0xfe500000-0xfe7fffff]: candidate 0 not within free space [mem 0xfe400100-0xfe5fffff]
  shpchp 0000:02:01.0: [mem 0xfe500000-0xfe7fffff]: candidate 1 not within free space [mem 0xfe400100-0xfe5fffff]
  shpchp 0000:02:01.0: [mem 0xfe300000-0xfe5fffff]: candidate 2 not within free space [mem 0xfe400100-0xfe5fffff]
  shpchp 0000:02:01.0: [mem 0xfe300000-0xfe5fffff]: candidate 3 not within free space [mem 0xfe400100-0xfe5fffff]
  shpchp 0000:02:01.0: bridge window [mem size 0x00300000]: can't assign; no space
  shpchp 0000:02:01.0: bridge window [mem size 0x00300000]: failed to assign
  pci 0000:03:01.0: BAR 0 [mem size 0x00100000]: can't assign; no space
  pci 0000:03:01.0: BAR 0 [mem size 0x00100000]: failed to assign
  pci 0000:03:02.0: BAR 0 [mem size 0x00100000]: can't assign; no space
  pci 0000:03:02.0: BAR 0 [mem size 0x00100000]: failed to assign
  pci 0000:03:03.0: BAR 0 [mem size 0x00100000]: can't assign; no space
  pci 0000:03:03.0: BAR 0 [mem size 0x00100000]: failed to assign
  pci 0000:03:01.0: BAR 0 [mem size 0x00100000]: resource restored
  pci 0000:03:02.0: BAR 0 [mem size 0x00100000]: resource restored
  pci 0000:03:03.0: BAR 0 [mem size 0x00100000]: resource restored
  pci 0000:03:01.0: BAR 0 [mem size 0x00100000]: can't assign; no space
  pci 0000:03:01.0: BAR 0 [mem size 0x00100000]: failed to assign
  pci 0000:03:02.0: BAR 0 [mem size 0x00100000]: can't assign; no space
  pci 0000:03:02.0: BAR 0 [mem size 0x00100000]: failed to assign
  pci 0000:03:03.0: BAR 0 [mem size 0x00100000]: can't assign; no space
  pci 0000:03:03.0: BAR 0 [mem size 0x00100000]: failed to assign
  pci 0000:03:01.0: BAR 0 [mem size 0x00100000]: resetting resource
  pci 0000:03:02.0: BAR 0 [mem size 0x00100000]: resetting resource
  pci 0000:03:03.0: BAR 0 [mem size 0x00100000]: resetting resource
  shpchp 0000:02:01.0: PCI bridge to [bus 03]
  shpchp 0000:02:01.0:   bridge window [mem 0xfea00000-0xfebfffff 64bit pref]

With 09-14 alone the log differs in five lines (the three release
lines and two "resource restored" lines) and the end state is the
same. A build of 09-14 plus this series with KASAN and lockdep
reported nothing in any of the cases. I can send the full boot logs
or run other patches on this setup.

The test scripts were written with the help of an AI coding assistant.

Thanks,
Yifan
