Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797273039;
	b=qXRwwOP52qNHHeC+M0GwtSR3lVUpClekOjSGFMHbcv7qtbcYKPZoDPKnDjWoVTga6sCj
	 /xx0A6Gu1WD2I8HyOibtTzGu61Cqj5umkaihB2gaXY/BvjHumLLegQYJmNYAueDf6KHXK
	 IO/OsyeTAPrz2ojUG0f6rhXzFMUPOgR53luVmjLHLrRAOdPiS443d+4VaV3bnsSFl6UtM
	 7CXZjoHa2+7e1xRdsPuZWjrDw+UJXn8/NIxxeWu0lnDQqhzwr+purGwbWnYwcEJA/eERS
	 sKYBteeelEht7+X/aEIrMkCOlhQoDfnEHdltIuNRwC+8x5RyHBy7l/jPZtcuWhd7S5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=GEvNX5t2UvnrX065iqhfBzVNV2zpgk5A+qzGnN2k9Vc=;
	b=Pbk1smdiodK8xCcZYN6v6jZ6dLfxKQUb0U6SmXRi0TvlxZ+pMWfrf9uodTU+uQY54h1s
	 R0j0wFPtupTdnSy9cMpQpl9qgVTx+NRxpsn+fa/lO3ftKxOYoWAbERcM+YPXJWnO86fhM
	 cVkjdvIn7nstKuD+pnthWVhkS5am0NiaDWmqR9zulIZ2wkbiXWQODtrxshSklGbUdudx1
	 2apxtRVGBixrtIziGWjFY32juUDlnSjSDOxPwtd9XiXxS0AsbqhrmNuXRjcynCus7k8OL
	 72DQI+gSf/s5b/SOCav9x1sRofAElsej0ZShgCpNOQESAwl+CAD87HubswZxuso08KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lCo9IuNZ;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799C6606EE63
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:30:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 799C6606EE63
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmatlack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lCo9IuNZ
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71be386bb06so7872870eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:30:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797273038; x=1797877838; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GEvNX5t2UvnrX065iqhfBzVNV2zpgk5A+qzGnN2k9Vc=;
        b=lCo9IuNZgo2KTZ0yjryPdKRCxr9Ki1ctFvZzmWG/tFqKg854criAsO7iWAY6qnnQ3b
         qEfHOZyD+3Bzr4Hv5QwOi6Ff7qAwRT9ksJtBfdsCgqqmKhPkaFHdrwagTohQoN17lNum
         hIonALKm+BmZZ309eL4aAFb3QWsZnf0DGZaje4yo92hR5Vmay6mUfg9YrTdSIvA7CsYn
         SlaBSjQyh9Uj30A6x1G6VrTAXSL1Xf2KElDS0y9fQQgUm860scOHtzmTg4lQknoXQhu2
         6MG3nxtPxEdjOHm7Cgzq7BnwJYAPkTBXMUfm0JV9bu+pd8sO1NUiA3eUcHwAlO2GvRJ9
         mJlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797273038; x=1797877838;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GEvNX5t2UvnrX065iqhfBzVNV2zpgk5A+qzGnN2k9Vc=;
        b=IrzD6M6WMU/R54dLE0ukPOBcu8vUMB1kxcnSPTYbVRHG9edqCIEYluQ/9f5Do+VQbs
         lUyzOS1+WZdbBHU1uOSy7PDIS/vRiTw7z49VIB6fMIxitm6SwM4yjnq6G/xmqb2mezrx
         uRqMW5u6FNoly+bU51JZPBeFcELCz1iozjCOcEju/ttm90nfae1B0Nz9vasJsA55CTal
         XIfajBK/gvBea3EmnKSMrS222z1ub0jfNQngsiDCoA6g9RlGXk4H3ELq00qy3Zc+1h/i
         sRDy6SwtGlwsBgX40URTT7+akRfqrT926evPeH1SkaewnN3fzstOBomoeeig3HY8k2ZJ
         p1WA==
X-Gm-Message-State: APuU4Z+K6GjwaeAxwZGw5YY53Gl2OoRvALTo5cRvP7ceQGcHV/iJTlie
	WXAIHBdKqPCsJTEIuSbEcz7XHSXiEiL3D9y1z+0VQFj/ale3Nx563iuiJe5NnQB3RZgJ8Nnnh4V
	i+yMPBDOZxgg0CEn6NeVYzDwbUy3sXaoofCjkzGPvuq8e20HdL2VdlDe8+RjRQA7TzwJ8Wtgsyr
	X0Qkw7Eb0U7ucHyTE27I0TZ9x+djWwawLVDlJ7SoTWLF/Hn9XoFDAE9ZU=
X-Received: from jaox8.prod.google.com ([2002:a05:6638:108:b0:621:cf09:7a23])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:160f:b0:71a:f5b7:e0ce with SMTP id 006d021491bc7-71c5fb50e0bmr7315532eaf.24.1797273038128;
 Mon, 14 Dec 2026 10:30:38 -0800 (PST)
Date: Mon, 14 Dec 2026 18:29:37 +0000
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
Message-ID: <20261214182938.3188494-19-dmatlack@google.com>
Subject: [PATCH v2 18/18] selftests/liveupdate: pci: Test ACS with pci=config_acs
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

Add a PCI Live Update test that configures different ACS controls in
each kernel with pci=config_acs=. The next kernel must keep the ACS
controls of the root port above the preserved endpoint, and apply its
own to the root port above the control endpoint, which the test checks
with pci_vmtest_expect_control_changes acs.

Signed-off-by: David Matlack <dmatlack@google.com>
Acked-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../testing/selftests/liveupdate/pci/acs.vmtest.sh | 14 ++++++++++++++
 .../selftests/liveupdate/pci/luo_pci_test.c        | 10 ++++++++--
 2 files changed, 22 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/liveupdate/pci/acs.vmtest.sh

diff --git a/tools/testing/selftests/liveupdate/pci/acs.vmtest.sh b/tools/testing/selftests/liveupdate/pci/acs.vmtest.sh
new file mode 100644
index 000000000000..be11f49e18a1
--- /dev/null
+++ b/tools/testing/selftests/liveupdate/pci/acs.vmtest.sh
@@ -0,0 +1,14 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Configure different ACS controls in each kernel. The next kernel must adopt
+# the ACS controls of bridges above a preserved endpoint, and apply its own to
+# the root port above the control endpoint.
+
+source "$test_dir/pci/pci_vmtest_lib.sh"
+
+pci_vmtest_preserve_below_root_port
+
+# Bits, from most to least significant: DT EC UF CR RR TB SV
+pci_vmtest_expect_control_changes acs
+TEST_CMDLINE_STAGE1="pci=config_acs=xx11101@pci:0:0"
+TEST_CMDLINE_STAGE2="pci=config_acs=xx00000@pci:0:0"
diff --git a/tools/testing/selftests/liveupdate/pci/luo_pci_test.c b/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
index 56cf7ac228e8..2aaccacb54f0 100644
--- a/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
+++ b/tools/testing/selftests/liveupdate/pci/luo_pci_test.c
@@ -11,8 +11,8 @@
  *   -c <path>        Optional. Endpoint to bind to the test driver but not
  *                    preserve.
  *   -x <reg>[,...]   Optional. Registers that must change across the Live
- *                    Update on bridges above the control endpoint: "ari" for
- *                    ARI Forwarding Enable.
+ *                    Update on bridges above the control endpoint: "acs" for
+ *                    the ACS controls, "ari" for ARI Forwarding Enable.
  *   -m <bdf>         Optional. Device whose config space is written to mark
  *                    the phases of the test in a QEMU trace of config writes.
  *
@@ -592,6 +592,12 @@ static void check_devices(const char *when, const struct pci_snapshot *taken)
 				check(!(now.command & PCI_COMMAND_MASTER),
 				      "%s: Bus Master still enabled on control device",
 				      dev->bdf);
+			if (dev->bridge && control_changes("acs")) {
+				check(dev->acs, "%s: No ACS capability", dev->bdf);
+				check(!dev->acs || now.acs_ctrl != dev->acs_ctrl,
+				      "%s: ACS controls did not change (0x%04x)",
+				      dev->bdf, now.acs_ctrl);
+			}
 			if (dev->bridge && control_changes("ari")) {
 				check(dev->pcie, "%s: Not a PCIe device", dev->bdf);
 				check(!dev->pcie ||
-- 
2.56.1.987.g2ec0ab4260-goog

