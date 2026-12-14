Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273034;
	b=d+BpJaQdpFXg94BNqwvuOA6xAq434OILOV+bcNDTjve4GpHO1i4TEHtw3NU8RNH13r2T
	 KRToAn9Upt0SJE9oYMaMWjhqT9zfbnOaZqakClflybtXlrIJGOJeok0iJTRNbn+dghtwu
	 26OxawFBBhSuagb83w4Y43jg8fcx4ZoCWTlXxa9+TZUHy6dwBtGEf+ZhGzx5b9tU2NuH8
	 H46K7HLhuiUPmUPGovvp8tKt8Glww7jr2C8BS9KDFy3BDzOlBrikJcaxUgxiNVcLpiapQ
	 +C9Tv2wmr3HTktEV+Rwzc7ePvDgj/G+pablUrJKIRSETxaRAMLKUjoRlKT1WSvAMlXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=jFwuyY3q8KqsoKfYJFNrYE3mj0XM5Zbnl7D2vQ8b/Ck=;
	b=fZDiGgykRNAbrJGcxMRYFGDS0pczuBxA4aiPAcf+52xnh0H6SPaV1U07Ob6FyZyqOc8Q
	 gfo699nDYS1r/SbhCY2CE26EIZe+wKrz2ZrhYejvneWzmS5yDLpAsMve5mMtfeNcfhKy0
	 S9p1Zeqr9XZem/Cpjqk7XbJY4kJLf5Wz/RHTAefipQWN5piI3ha7hxhXBm54ZFpgnywXj
	 g5Pn1z+YIprKrbIM5m46ahfkm8Yyn/K3FDCNm7/rt84O2p4PwlhGciZ/cDgXriKF5SplT
	 H3o3iiA026eVGP3tk4E4gIom2uNq6cOEi9MkPrWqotdcXGi6vQ0OVdfMqGsg4ApS0mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p+NC1BFt;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBC160A6F44
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDBC160A6F44
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p+NC1BFt
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-716e232332aso4119277eaf.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:30:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273033; x=1797877833; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jFwuyY3q8KqsoKfYJFNrYE3mj0XM5Zbnl7D2vQ8b/Ck=;
        b=p+NC1BFtu4FVQfE7+23TiMMOf6+by+NuoO2aeSzlcejz7Q+szbIj9GtzJnRSK+0LJg
         BGQE8X8RjPEcQiXkqHKqEIkdd83cniZPQIU2YIYR3dv3JUwAqaz0g0PeuIkuTb1ynt+/
         LDWcQODQvVeO6A7mSjMMyJ2jf29GAdOzcpaPjBcvSyo7DirjLHCn8eT4Yyvav15UaJ9t
         3nzha0bVJ8csxtch0U4gPU8rEeFNX/uB8F/76PVUNFImQ7NRQKyJTRaWH4ldhSKMGlyp
         nuh6/I/KH2e6zNBf62f86OQUp7avh6gK8HlAHdOkhxuX3vnE9uczv5O/HgvhW9PaQU1A
         ik1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273033; x=1797877833;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jFwuyY3q8KqsoKfYJFNrYE3mj0XM5Zbnl7D2vQ8b/Ck=;
        b=CA6pUhaArnzdJw5F671TZYCq9bg9jELNetyBnaQ3qKWys/yHJDuE6a/RFGh8ReY6ue
         CeaV7qSy7xXba+YEnHWPwgaWdab8OTFT5rp/CocLKTerq5VDVvBoSjbFNsoGtsdnVy7Q
         HGngNiEihIl21XAUKyo2fxRvlTFsYmgKH2llJrjP4LV8ag3Oh+KQPCHRKYFJm5BLECWs
         SP2A9R3to7afOg+ggAezn3wqac+A0XTMiinGbmkg5y7PNBsMsEWrqn3jlwN3MPEVhFJb
         hHsQ74t9G2lEagaQycH/AIbgXSTuTnDkFolXhn0b6Kf8CwEd/TmxsoiMHu+SYGVSG1Po
         egyw==
X-Gm-Message-State: APuU4Z8qEFLO5GBkGD/PrGTJr/xi/9ZwQNNwJ1C9wqBYQ/xrq3jF1sCJ
	OutJK2lSRv4/of/tzckuRpR22v8Di3oVnjxGSThWNA7rBUXRBpEz6W6SctWMQYVqC6aqjB7UYiX
	SiMHvAc21BWiyz78q5ZBF9dHLD2Vrl76PUc2kCXcO+hUIfKub3x/h+3mpRkuLszUquge6QEhzIQ
	AMtodUpW0AHhuZ8P7LUK8VFzB75yszFcFqb/xNbjmnc0FnbZBN2b8eWmE=
X-Received: from jaav5-n2.prod.google.com ([2002:a05:6639:1c5:20b0:622:97d:f535])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:2d0c:b0:71b:e442:ad56 with SMTP id 006d021491bc7-71c623b4655mr6095754eaf.55.1797273032232;
 Mon, 14 Dec 2026 10:30:32 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:32 +0000
In-Reply-To: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214182938.3188494-1-dmatlack@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214182938.3188494-14-dmatlack@google.com>
Subject: [PATCH v2 13/18] selftests/liveupdate: pci: Add a test with an
 endpoint on the root bus
From: David Matlack <dmatlack@google.com>
To: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org, 
	liveupdate@lists.linux.dev
Cc: Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	David Matlack <dmatlack@google.com>, Jacob Pan <jacob.pan@linux.microsoft.com>, 
	Jason Gunthorpe <jgg@nvidia.com>, Jordan Richards <jordanrichards@google.com>, 
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>, Mike Rapoport <rppt@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Parav Pandit <parav@nvidia.com>, 
	Pasha Tatashin <tatashin@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
	Pranjal Shrivastava <praan@google.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Samiullah Khawaja <skhawaja@google.com>, Shuah Khan <shuah@kernel.org>, 
	Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a PCI Live Update test that preserves an endpoint on the root bus,
i.e. with no bridges above it, next to a control endpoint on the root
bus.

QEMU reserves the routing IDs of IGB's VFs (offset 0x80, stride 2) on
the same bus as the IGB itself, so the two endpoints are placed at
devices 2 and 4 to keep their VFs' routing IDs from overlapping.

Signed-off-by: David Matlack <dmatlack@google.com>
Acked-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../selftests/liveupdate/pci/root_bus.vmtest.sh     | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh b/tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh
new file mode 100644
index 000000000000..ed6e3ff14b5c
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/root_bus.vmtest.sh
@@ -0,0 +1,13 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Preserve an endpoint on the root bus, i.e. with no bridges above it.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+# QEMU reserves the routing IDs of IGB's VFs (offset 0x80, stride 2) on the same
+# bus, i.e. devices 18-19 for the IGB at device 2 and 20-21 for device 4.
+pci_vmtest_add_igb igb1 pcie.0 0x2
+pci_vmtest_add_igb igb2 pcie.0 0x4
+
+pci_vmtest_preserve_endpoint 0000:00:02.0
+pci_vmtest_bind_control_endpoint 0000:00:04.0
-- 
2.56.1.987.g2ec0ab4260-goog

