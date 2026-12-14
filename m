Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273037;
	b=msDUlhZmBO+rU+tsvNOFvQB4fwwt9aKJbVWIq9u1ttlBlceUzBnEryKCi02B9s43wBIF
	 uyIeaO5bsLiQ16dgXFMAO3+bYd/LJ72e6UgYTFv3UbF1UYZia3AVUsG2m05aIbvXR84/9
	 WDCC7Tf60G81kSSspd+7cKofX5y9FpbmPTOgIBCxFjlj08UVXMdeIa0eTgHwovIovBoWI
	 EeqTbz3dn5//KNtujjRYLZpSwwxbMRaIhVmzM/lyPsoJoopj8W7wG4uS19/24yPvJLwRv
	 gydxU3r4UIqBjkA4TbEvCadrwEOvvzXNyS8XbWbHhn3t3IOZOLvq4eY+sOzUi0bmhqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=9yGCWf2QLjCTbkYr811++oGyaNAQiuc+stLIJdyqqmc=;
	b=ePQ3zULKGOGtFm1xBvSdotY6uERcjDXtMkmjgthKqUgdju2NAeZXjaiLL2aHP+j7BVLl
	 uC9DhyzFmT44jnzeUiKOgnF60bjZlrwtpu1CPmwtvYAq2YGP/lDb93/0hmXmRsW869/aM
	 V1zLA7OQ1Rg4bcq6/d5pPsESOUx3qoeohdBtuKrrwcDuU6LR1PHxBrJsK6aL6LI9BBvbS
	 /TI7LOUEV2hrEwqXdg5UtjPvJNmMkcyLlWqhUbk98ZXtGjBUWKOu1XqU+Iu1+kCQQhx99
	 OJbwvonbkObvnsHMBIP092Ny6quGWsamyxLsC1Rmvxfu1XwUdgniPg+gRr/FbsMDKRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JPUFukYy;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A7F3606A6B9
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:30:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A7F3606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JPUFukYy
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71be386bb06so7872790eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273036; x=1797877836; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9yGCWf2QLjCTbkYr811++oGyaNAQiuc+stLIJdyqqmc=;
        b=JPUFukYyqLr3dFqX0o9lrqXyE5+RIfTp8ZqyhWolRN1RHFyW7dyoepERdX9XPPVKbs
         g6LBDAfvZqpIwyuoLHlp64C5/lu5CedB+2bM3btXqjUc8W3bpnDXuf/3kO5iW8d63TWT
         P02eDVol6eDzFm53k5SS27qcEVLUz7zzOrCvb52vPF43PGw89bO8R9ltTjmUhBaXMWfw
         029Hhmla2OW2yVyNe/TCgDUjHddK2iHtuGHgkD9WDX5qV3tAm17dktBn0XmDvVu7A89a
         9CsWLfnrq54a5tgyWdzJlZHEOzRjNlBoAijCuzUsw7IDw58rKTjGB1YqVCnmyh6Gxm/L
         0GUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273036; x=1797877836;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9yGCWf2QLjCTbkYr811++oGyaNAQiuc+stLIJdyqqmc=;
        b=yzvh1GVRoxnqLxOZm7KYei89GEF6rJieMQVKvqMTqRYAeSFBdXO0LdPwh9yIZZKT73
         PekMgMV1179eesAqz82breGO1nZYiVuIwFsjQCP8Ruj9ink/v+W9wsqL0jHhzOx5NQNc
         HUkeXktW0XVJsOA/CbiTEytGhZeyRxC8IjlxrG4yX/yyCaovKzSkWexbj/8M4Yv7GwER
         fX+ImWaBOXGrgCKX0ZjfqVpfVuAFb85CiL7GBrb7GdxGMMqv1Ez4n6KjjTN3F1Jjlkwa
         wZbx+eZCgTs21TeGaUzA/ucvrPyUssTbhT2tPLWwdd7iPuJH8DNjo6a0XJzbzGJO4/Ok
         aSwg==
X-Gm-Message-State: APuU4Z/bPlTZeGtDldcphaPDAWKUio8DGW1U+LPDC34kwDQkWW0kTpZQ
	yRL8FGFRRAPjDDdfZOLh7K5Wi7ST0d51XPNTo6F2s5HjTmxSAILR7UVBPX/oMkf/bPY/pbgm8qf
	X3BGPsDpEvTBXEAB2DkmrjEqHQsu6gj4KFcwesSlKLF1+ALeqlXM2G7gb2XfLR/NgSeeJfgbPmU
	pYgm6N5UmF5/jjeJxs1a7Z9Ub7DD9Ced8DQ0X5p55V/supX+6tWW3s/08=
X-Received: from ilbdx10-n1.prod.google.com ([2002:a05:6e02:420a:10b0:51e:1b8:eceb])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:205:b0:6f8:2e98:cfe3 with SMTP id 006d021491bc7-71c5f9f1058mr6897630eaf.10.1797273035788;
 Mon, 14 Dec 2026 10:30:35 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:35 +0000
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
Message-ID: <20261214182938.3188494-17-dmatlack@google.com>
Subject: [PATCH v2 16/18] selftests/liveupdate: pci: Test bus numbers with pci=hpbussize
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

Add a PCI Live Update test that boots the next kernel with
pci=hpbussize=16, which makes it reserve extra bus numbers below
hotplug bridges, such as QEMU's PCIe ports.

A next kernel that reassigns bus numbers with the same settings as the
first kernel may produce the same numbers again, which the checks in the
next kernel can't tell apart from keeping them. With hpbussize=16 the
reassigned numbers differ. The test uses the switch topology.

On x86, also pass pci=assign-busses so that the next kernel reassigns
bus numbers. The generic host bridge driver used on arm64 and riscv64
always does.

Signed-off-by: David Matlack <dmatlack@google.com>
Acked-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../liveupdate/pci/hpbussize.vmtest.sh          | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)
 create mode 100644 tools/testing/selftests/liveupdate/pci/hpbussize.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/hpbussize.vmtest.sh b/tools/testing/selftests/liveupdate/pci/hpbussize.vmtest.sh
new file mode 100644
index 000000000000..dc2af8247720
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/hpbussize.vmtest.sh
@@ -0,0 +1,17 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Ask the next kernel to reserve extra bus numbers below hotplug bridges, which
+# would change the bus numbers of bridges above a preserved endpoint if they
+# were reassigned.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+pci_vmtest_preserve_below_switch
+
+# The generic host bridge driver used on arm64 and riscv64 reassigns all bus
+# numbers, but x86 must be asked to.
+if [[ "$arch" == "x86" ]]; then
+	TEST_CMDLINE_STAGE2="pci=assign-busses,hpbussize=16"
+else
+	TEST_CMDLINE_STAGE2="pci=hpbussize=16"
+fi
-- 
2.56.1.987.g2ec0ab4260-goog

