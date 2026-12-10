Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905546;
	b=NxZvx9mtGJGyp84funtHxgSgoRua/jne+XNOZMTwGNM3LHG6ETzZRbbWNhJLiamBDkEi
	 UdIL7BMuTEFfDtF8LVzdPT/G2IJTz0HoYnDI1H58BB4Zcx9zkje0rVG1LbXYAQEb/TDAO
	 ElMWBzQVTVOaWR55ZNYuTueww92LFxD7QyQDw9IqyJrrawukKNpoUoJNPMXOQ/227gJ8i
	 hyRcSk9P/lXuMWbC0lXgggEtegQFOftJ87RQISWuLbODSqtl9nMXNzf2u2+iw6PtPj8r9
	 YxcF936T3c5LWp4sTH6fWh+C5O4oahPvYf7z9hRS7lkb04A5IKYW1Zka7SK6hPv4dXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sfe3qR/VuqZrcIIv9wO+odL09LZ/kMf8Ax9jG0dLMMA=;
	b=mnXocukdGCxZaSFrBnbPBSbG8XKyaCunObIA1tWU2DvkR90sceJXYtx5qnZQQitn7zuW
	 Ksz78puSGBhLbpBOQECGMd1AnUNBor1+2eH/L1CBoe20Ck3/mSWNh6/sz85JJUAZOAAuf
	 AWl0QHv4IHiknz0BDF/YmffTAmKAh8F4bGgRY82bz+XmZ5WkLX1ajVXyDzaxcSUl1qvOE
	 6AgBcJTP7182ulbkiqVRJyc4Qpo1jq1VFzJgISLcGNZNGnx4KlzCby4NqIwOGkpI1vSvH
	 1tGOaisrQt1Acynp2AGuXazIjYI/du5GSRBeEHfH8TSa4+ueT5AM3vIi5k5SMncauwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LndqIZ0w;
	arc=none smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89EE9606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89EE9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LndqIZ0w
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b51871c5c4so6890477b3.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:25:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796905544; x=1797510344; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sfe3qR/VuqZrcIIv9wO+odL09LZ/kMf8Ax9jG0dLMMA=;
        b=LndqIZ0wo2C6Jorj46xUB9qZ+8JJaP9VTNzIvMxXOwdgQtsbJY40XandHIRaPGBzRK
         GQr2p5BYvQ+FcFcWL0AlzsO7zET6+rZj91G8zObqvNDwPHwyhRQTZWu4HqCbfTmXXDAe
         ix6JQnK/2M5egGd3x37i9zhmZeBAJX/FAFW3i5kJVPI0zSQ/uUBCORw5zS9iw/eeAq+0
         8uEToGY2NsbB2eaf7GOpxdVpkepOhfXmyw8bza/EHqCkGzr1Z6Nsdxa4LFRJZwvxUOqy
         2VPjUjP6IlN+n9I4dEMkZtItjV0broOxxDP6xkzXEo5xaEKbo2piAOOIdNY8KJrUiH3W
         rMzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905544; x=1797510344;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sfe3qR/VuqZrcIIv9wO+odL09LZ/kMf8Ax9jG0dLMMA=;
        b=1jv2IiVYUP7DYaMM/F1l9OUZ2eZiYfPf1d+Yo0y/+FSMZRgRyl9Rm1oRqqn4T31srn
         8NTvE2iIsqOwTLtEpdEiHyChl5JPUvifBw3sFDDAFplWEXOP2N88mPUoqxbXmjAcBRXb
         XEa2+rAxBHPLxSNuMj5LY3I6UMqEjP9lGPBASYkJE9iaa1sAYQ9cH0NWyoHjSf9xBqkj
         065xTjTLLABRZE3/dHFfuJUn2bjVz6yvKjEwBaHJe7fgcKjjToDj2Hgbhr4g9t1KzwIt
         CSsinFCSrgRlNx4Bo2RJvRPrxxWjvprHyhFtiKawDRO4d48B5mP9p2Dki2DIlMYYAPTa
         TZwQ==
X-Forwarded-Encrypted: i=1; AL+hErEBfZjEfJNBaNxth3cpjKg6tZ5F22aFh67rLT6o15oYiTXa+Ho5mS+gsCSnoZkkDiMjg2Xn9tHUXh8mBDQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/aBufO4IvFk80wdvdJ0wS+fcpcuu9YgNwE3ODIg/+6O/7GIeUM
	3ST8ver3m7aKZ/LTqU/+C2t8GjVr5K8vF/O2DzppEhzDbTrcXlNCkgc+
X-Gm-Gg: AZFdTZf8i17D9qinW5MkqO3SPCHTqPT0aArMryj+NupKr30e+B1Q2jnRoooet0zgsGt
	vksz7jo3gi/O9Yno95NqjiSJ5yVbBsRUnjhdQf1Em53/qTISWO3j3/w41jlZXMfJkeMwL+j/eBJ
	rymynTNXoqnvi8ZdAoZ4xVwIYjF8jWTnY51oxvBGKa0ckgVjh282ZsjJNlCggmDVmM5fwOth1fX
	pkiFQuCBkwlq4xHzS2eH/9vVX44kPhhXqCgA9IF9po9AUc27xj5SI1EyuD2aME2OjkXY6Vz/66P
	lshdOg500kfPDdukV7u0y1285Fv0qGxyr0wphPB3MUOO9X2TjaJuJre4l451zQZZDgFUs0k9fMk
	gpLjFgPR9ytTtJ2Gsa9CoWNcBM49AUBvTWJoZ0vMNveSJTrGKNxl/T5jH4xdpdEO1KFdOJSj222
	vpzK7PMwVh2usYoW/0dqCGq6aFBACLkniPdtfa6mqCLymv3vrZglM44ca/4IGx29mpbVDCSQKRf
	lSNMLC2DIRf2fMuxuNsrCq9L4JIvZ1oeiB3Izz3NhfhFevl+TprMaNWynD/p1eXaIHNDqcLFXZ0
	cwQAmkZ6CVYOmk0hU3AhAwd7b5JzMnJ/gTcUYp6+AP2KuTs+D6wUn3lpzltbAbLWspk/HfZ6vpa
	ATfNptXWFsXSaMb+3roW0+G7C9S6HJ97Hp4Pm9xPSjvyFp09fossT2rDjNN++vXLzvOWI57/+jl
	yKYppk6qMu4AeuqU8MooMpDx7dFQFh7e1oDNEMNgc3
X-Received: by 2002:a05:690c:2612:b0:8b5:4dbe:283b with SMTP id 00721157ae682-8b748572300mr11198527b3.4.1796905544486;
        Thu, 10 Dec 2026 04:25:44 -0800 (PST)
Received: from mando.xantu-atlas.ts.net ([2600:1006:b06e:3429:3008:2ff2:3872:bb61])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366ceb7esm23312857b3.33.2026.12.10.04.25.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 04:25:43 -0800 (PST)
From: Jorge Barnaby <jorge.barnaby@gmail.com>
To: Bjorn Helgaas <bhelgaas@google.com>,
	linux-pci@vger.kernel.org
Cc: Lukas Wunner <lukas@wunner.de>,
	Daniel Stodden <dns@arista.com>,
	Krzysztof Wilczynski <kwilczynski@kernel.org>,
	Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/1] PCI/ASPM: release a bridge's link state when the bridge is removed
Date: Wed,  9 Dec 2026 23:31:09 -0500
Message-ID: <20261210122521.17130-1-jorge.barnaby@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi,

A pcie_link_state can be left on the global link_list after the bus it
describes is gone.  pcie_aspm_exit_link_state() releases it only if the
device being removed matches link->downstream, so a link state that is not
released by that path survives the destruction of its bridge.  The next
teardown under the same root calls pcie_update_aspm_capable(), which walks
every link under the root and dereferences link->pdev->subordinate -- NULL
by then, because pci_remove_bus_device() clears it before calling
pci_destroy_dev():

  BUG: kernel NULL pointer dereference, address: 0000000000000028
  #PF: supervisor read access in kernel mode
  CPU: 0 PID: 132 Comm: irq/46-pciehp
  RIP: 0010:pcie_update_aspm_capable+0xae/0x120
  Call Trace:
   pcie_aspm_exit_link_state+0xfd/0x150
   pci_remove_bus_device+0x112/0x170
   pciehp_unconfigure_device+0x1a7/0x210
   pciehp_disable_slot+0x66/0x100
   pciehp_handle_presence_or_link_change+0x73/0x380
   pciehp_ist+0x1bd/0x1d0

  mov 0x0(%rbp),%rax     ; link
  mov 0x18(%rax),%r13    ; link->pdev->subordinate == NULL
  mov 0x28(%r13),%rbx    ; &subordinate->devices  -> CR2 = 0x28

The patch reaps a bridge's own link state in pci_remove_bus_device(),
after its children are gone and while the bridge itself is still valid.
That enforces "no link state outlives its pdev" regardless of *how* the
link state was left behind, and logs when it has to step in.

I deliberately did not try to tighten the free rule instead: I cannot yet
name the path that leaves the link state behind.  Candidates I can see are
pci_function_0() having returned NULL at allocation when the bus was
scanned from a slot other than 0 (then no device can ever match
link->downstream), and a re-scan replacing the pci_dev that
link->downstream caches (pci_scan_slot() reuses existing devices, so this
needs a removal first -- it may be circular, but I have not disproven
it).  If reviewers would rather see that root cause fixed directly, or the
larger lifetime change (freeing the link state with its pci_dev, as
suggested in the August 2024 ASPM sysfs UAF thread), I am happy to
rework this.

Observed on a MacPro6,1 (2013) with an Apple Thunderbolt Display.
Hibernate (S4) is the only sleep state on that machine, and the display's
bridge tree is torn down and re-added on every resume.  I have not been
able to reproduce it on demand, the trace above is the one cleanup that
was captured in full (kernel 7.2.15, the crash site is unchanged in
mainline).

The patch compiles with x86_64 defconfig both with and without
CONFIG_PCIEASPM (drivers/pci/ builds clean) and checkpatch reports no
errors.  Its one checkpatch warning is the missing Fixes: tag: the leak
predates the current free rule, so I did not want to name a commit.
Testing on hardware with an MFD switch upstream port (the PEX8717 case
from cbf937dcadfd) or another Thunderbolt topology would be very welcome;
the new "ASPM: freeing leftover link state" message in dmesg reports the
bridge if it happens.

Regards,
Jorge

Jorge Barnaby (1):
  PCI/ASPM: Release a bridge's link state when the bridge is removed

 drivers/pci/pci.h       |  2 ++
 drivers/pci/pcie/aspm.c | 44 +++++++++++++++++++++++++++++++++++++++++
 drivers/pci/remove.c    |  1 +
 3 files changed, 47 insertions(+)


base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
-- 
2.56.1

