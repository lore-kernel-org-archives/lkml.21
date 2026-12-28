Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798425897;
	b=sJkTChlo3vEU50Nc+wQU8f51W8YZoEyOlpaFys/KrJwwmfYqyzX9/tLpby5yK1zl20YW
	 jCRJu8A+XjZyEHwjLCXI1j0K3Sst+DYBJfo1BeG/FtllKTI1cUHVBK+M4DrUuLFIlvkcw
	 Yf9CSVqNGD3fd2b08QxP8XQ8tRxFkpLQ43w0wJhjLrknprONUbCIDdsHntukPVjsGFi2P
	 7o/pzGYN8u4rDVpqo0/TWdHMN35v+qR3ExLohrLJzhV5CRl5280f8wNtHrj8aAzaZ3/Es
	 lwyvbSOh4IPJz5FbBcEjh4jW1/Lw7t5YEieFS1QYfTl0oqVyRQEPhu7UZiUFK3s4X+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798425897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fsEA3TSGha+/XIfpwBdyTO4WyX0FANTI/OTXvD3YwmE=;
	b=2nJ6BBtvYPkiTRqQl2uNYJ1NnNDHFmw/MA0GE9jdwJSJ0vqs6vIchcb8BJH1nfDOZoc/
	 5H18uBMYiKFIoMcOZFXfwsgVsWd7ZL3720I8wXG++kq1K+U8QzBH0lEmaBM3gpHd3cZf3
	 OlwkvJdSnrC9iohRHNiDZo7qZHpLMDtuKRtCeginyq/wWJWD2nHsvmA3dv6+VPKEeDC0n
	 Hd0n/c1H+QHz4cwu3Xo/r21jsYr1m8fvGwsExKiAnaLYqRcQyIJn3nXvtpcjI7NgTN7iv
	 lCcM4MzADQ9DzlF0SZetOFVUOniPQe+y4DINgtF0/dVVEJTbIdFHLwpgOSHmvwtPSuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnxnjVHr;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6806606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:44:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6806606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZnxnjVHr
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bb73499772so3085098a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:44:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798425896; x=1799030696; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fsEA3TSGha+/XIfpwBdyTO4WyX0FANTI/OTXvD3YwmE=;
        b=ZnxnjVHr53XzYwqafvD3duRqauCgs3NCchXMRkUO4dEAagnf4Kk0U5Jvw+8Bfpymzz
         jlifIQYelzVDTtwmPiaHVSr2T74+k6yNZJGFSURklPe0duQzkYQhbPsoAGMXmPUCt1T4
         mXulNhD9PRYHZN68piHkNuhugTKXlN/lMmkE5yL2BO0fREv8mtznO4/w0Shaqe4YJvii
         cSNu0zJmNV9VNA9negaobmw7xJvPfyj3VOCVcJUXKmFeliBsX3SRnwKcEywTX3aKrFV9
         KOmKg66RpdTVCenf2yTGddrk0o75Vz2UXkPp12qo+JsSIsWIMLucrETUNq1gLybybZ3k
         MZmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798425896; x=1799030696;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fsEA3TSGha+/XIfpwBdyTO4WyX0FANTI/OTXvD3YwmE=;
        b=0AsCGOZLl83PkZ9GY24ldhk/2ddVJggjd8GHqqQ4YVfbgrD6dT/5NUrrEl+iVSkjEd
         nhM2sQs+Es59C4IserFgn0zf1s4c2Epp4W+cY+nS+4x0R6p9rRowjcZPwxOl/uZNEGVw
         q+uJDNMBnbjQCA2lOcacaIUcIBQSwarDhXg6+4FwveD03/eoP0JI3qJ6k+UuREvyI+E8
         /6pO2e9etzS7X6w4ykqEN5Sxpv6sKs9C7wD1rrEiOvQxdqa0Z9nEqm9XD0JrbEZOaPYr
         uLCSFlmKxBoOEfISNNnR5BCuoc2tmiRXqOTz9bFi1zf048u7YLhmaT8LYofCZ+V3hBJ0
         8kGg==
X-Forwarded-Encrypted: i=1; AL+hErFO+UsITv4UyaUum8AfqkqDti6g8tSX/tpHmQpBh1ZsqtK8hjiZMtKUXDnobcpkOYhX8bryx+JM1pu/vTU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+YDA9UcbdhgGeiN9hpTS99E5HpJykM8n1oRbwehMmgl9UWRVZ
	mS2+HE2S8tnzHpaQkPG4jYD/5KwvWw9zHVMabk3hbsL6bWOxzzRY2hHz
X-Gm-Gg: AZFdTZeLS08c2H3mbjrXg11P/N+F4n0TL9tGTzc1mCckGZpjUjggPh9SE7VjRMmqDgz
	sVysKuicelOxqkXPB1KoFVrBDRL0V6PZxCVR+xEJTBVwILFt0vMVDL6dHCcZWkNR1NouVlUsBdA
	nPVTi2dmaRaxULaF6el9Je2N9Z0hDeCfst/FFos9zb/Z/TpjtCqk54hRs/fRt/m6UiBtD0Y4O79
	vjyb3yeM1kVc/pKttFrzPI8tPeP6wkg6vFG8uCrPrzjSl/ye06oV0j6B7jIK6K9YlKbzYHBs4F3
	YbaCdwj4IF/xWIeatFykdyaZ9JN+Pe6SOin9FFmivDuq1rFSowBA8oOlY7ENVCjZqHOUogQt/O5
	sS8A04yKwCV8K1JwcOntateHmthvzBjwBvVjU8de6Hf62tGx1dAB+EXWPucQQZmriaF/e+Vatc4
	KW7+FCYhRZX5sBxZ90I3UlserQNkVUPJYqw8lH1I5EpGjKDX/ubRU53GdC8npEfpG4p+DIYOE3D
	egbPvb2a8VIDJCP1OtnpIq12UBhdI64dG2WHX0rqWUpB/NJGe0rWgzTS5qjFojIRtjitabH5MkF
	abVuR/5hVZ2Fo+jpmlO5zWi2iiFnumrDalB5WRQvd9gnI33+2USJn/bpauxXDG8Gza5F78qewKt
	yQba/k/qFL7JKluViNziSllwbRrqq+rVIk+lyIgN3FipxRF5A1Pi7aYdYvQ==
X-Received: by 2002:a17:90b:3c08:b0:3bb:c133:3f48 with SMTP id 98e67ed59e1d1-3bbc1333ff9mr15857045a91.50.1798425896184;
        Sun, 27 Dec 2026 18:44:56 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm18915732b3a.12.2026.12.27.18.44.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 18:44:55 -0800 (PST)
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
Date: Sun, 27 Dec 2026 18:44:53 -0800
Message-Id: <20261228024453.89861-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261214193310.1954-17-ilpo.jarvinen@linux.intel.com>
References: <20261214193310.1954-1-ilpo.jarvinen@linux.intel.com> <20261214193310.1954-17-ilpo.jarvinen@linux.intel.com>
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

On Mon, 14 Dec 2026, Ilpo Järvinen wrote:

> pci_bridge_release_resources() and the BAR resize rollback release
> everything underneath a bridge window using release_child_resources().
> Releasing children does not differentiate between PCI resources and
> other resources, such as regions requested by a driver, so resources
> that are in use can be ripped out.

I ran into this with a failed SHPC hot-add in QEMU and tested the
series on that case.

Setup: QEMU 7.2, q35, x86-64 with KVM. pcie-root-port ->
pcie-pci-bridge -> pci-bridge with shpc=on (02:01.0) -> bus 03 with one
edu device at boot (BAR 0 is 1 MiB, no driver). The memory window of
02:01.0 is [mem 0xfe200000-0xfe3fffff] and has no room to grow, because
BAR 0 of 02:01.0 itself is at 0xfe400000. Then two hot-adds on bus 03:
an e1000e (fits, the driver binds, link up) and a second edu device
(does not fit).

On pci/next (82b2a2eebcde) the second hot-add gives:

  release child resource [mem 0xfe200000-0xfe2fffff]
  release child resource [mem 0xfe300000-0xfe31ffff]
  release child resource [mem 0xfe300000-0xfe31ffff]
  release child resource [mem 0xfe320000-0xfe33ffff]
  release child resource [mem 0xfe320000-0xfe33ffff]
  release child resource [mem 0xfe340000-0xfe343fff]
  release child resource [mem 0xfe340000-0xfe343fff]
  shpchp 0000:02:01.0: bridge window [mem 0xfe200000-0xfe3fffff]: releasing
  shpchp 0000:02:01.0: bridge window [mem size 0x00300000]: can't assign; no space
  e1000e 0000:03:02.0: BAR 0 [mem size 0x00020000]: can't assign; no space

The BARs of the e1000e and the regions of its driver are gone from
/proc/iomem and 02:01.0 is left without a memory window. Setting eth0
down and up after that gives "eth0: Hardware Error" and no carrier.

With v3 of this series (applied on ad6a20c6f7bd and merged into the
same pci/next, with one conflict in the #include lines of
drivers/pci/pci.h):

  e1000e 0000:03:02.0: BAR 0 [mem 0xfe300000-0xfe31ffff]: can't release; contains resources in use

The window and the BARs under it stay as they were, and eth0 still
comes up with carrier. Only the new edu device is left without BAR 0.

A second topology where the window can grow (one more pci-bridge with
mem-reserve=8M above the SHPC bridge, three edu devices) behaves as
before: the window grows from 2 to 3 MiB and all three BARs are
assigned.

Each case ran twice with the same result. A build of the series with
KASAN and lockdep reported nothing in these cases. The BAR resize
paths were not tested.

Tested-by: Yifan Feng <yifan.feng@bytedance.com>

One case is the same with and without the series, in case it is of
interest. With a second edu device in place of the e1000e, so that no
driver is bound on bus 03, the hot-add that does not fit still releases
the window and both assigned BARs, and nothing is assigned afterwards:

  pci 0000:03:01.0: BAR 0 [mem 0xfe200000-0xfe2fffff]: released
  pci 0000:03:02.0: BAR 0 [mem 0xfe300000-0xfe3fffff]: released
  shpchp 0000:02:01.0: bridge window [mem 0xfe200000-0xfe3fffff]: released
  shpchp 0000:02:01.0: bridge window [mem size 0x00300000]: can't assign; no space

Is that covered by your pending changes? I can test them with this
setup too.

The test scripts were written with the help of an AI coding assistant.

Thanks,
Yifan
