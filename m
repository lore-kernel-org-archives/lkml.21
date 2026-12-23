Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003599;
	b=p/5gHaX+TZ6pkWmbyPdRc1S/qdSzDoJAhg9V26FYRFNoLoHv1GNlKMCamKPML2MB0cuT
	 d0lgeZcvVJSUTcy+aH+DBeDYTVu+qr06v1VtZhtCS02/TzHGxCoAyF/vLpAL8KgNeh9mR
	 0MOkWmiiQG+I9ZpHXCkHwkpx7vlv1rEiVIGFX4+Qq3jn0pvjQ0yJ0VcJNBwEy8lq4YsXa
	 0evNgy5QhRDHpAJHznQE0lYYIo6CMr1fQS5ftG3gnQdF6B8LbkXJrqY19XUbyhAtkkNSD
	 zAmR6MfnbyOkt6YL6tXEh2T1l1NgLDBouly74M3Bk//ZnorZ5mGebBDs6hotFIMN/pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=vucUMR+Z0oVC96kgKvSuTAEg24x4yoYMtT08I93PhSY=;
	b=TPe1aCw9h/gLeqVNdw7pjAK6pN66oE+kZDa5x0wd025ACkQo+jbYTYCNFBUSSOW982ws
	 nDTipUKMBAI1PNVIIitF9nN0wlF/FmbrnUW20z8QyFoIrgDKPa4mQr4q1zueLReDPPgqk
	 xSCsO7PGR4jFhxTUPkD4uxhWp+aBSA5kVrpT46RrVHWrriLVlZwJhWs3r8n3lGud3di4z
	 d3TdzR5zlkUg57080c5c97wl41Eo+ZAli5AEbOzeMZoknAkdYHf+xWXPlLnoPvRE8rwTo
	 iL86ZdNLydbA4FnKwUv/3IXVdaQhbtmIot7Lv0ZfniFfWQlX8FlwvTQJSY4k5E0SaTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kvwn8x9b;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF2160A2608
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF2160A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kvwn8x9b
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bba327a527so2120620a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798003598; x=1798608398; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vucUMR+Z0oVC96kgKvSuTAEg24x4yoYMtT08I93PhSY=;
        b=kvwn8x9b+GcaWL9VRVvMzuH0lpOp/DLji+8aEc5ETY5QnZx+cuMbjs7TcVVbs3kChn
         xJjoeBrImU+X7SUz+EGRoUtw+EgDh/Fr4/dZ71zjKWalLwSD9fq0g4iArOoxTW0PHFGp
         0povV+h1uF9Dxg5WDZqgTchM4hee6yvB1YODXRqeGlKt6C7eTvNrJBcpU0tF59uQkSif
         NuqgVd85eYgQPxOBIU2pH30pEpnbPkBCW3u/13uF0HrVIEbSFB9G6Bbltjr4InNPccFI
         Ykzp6CSortH9Nw007HiwPQPKAXksUUhDRGROR/t0xOpbOrJrOdlOhd98BY2JUc4aOgK9
         Jjkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798003598; x=1798608398;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vucUMR+Z0oVC96kgKvSuTAEg24x4yoYMtT08I93PhSY=;
        b=DsvS67w5OiqSvtNvNNRXBXmCvkGzYsDbsXSHiYfm6W89BKs8cp8o41dDlA8dDnhJ2N
         MtKqTYHW5NpO06yqPM9fQvLjXcLNvZuKwcqPnUIUpDL/wQeVwVAgUp8Ec1XjMg6qeMRQ
         0bwr13AUBjvtGUZEiwGwAI6t0PWOTaZLLHnEJAXIXU8xbs/dbV0C+V/4Q9J9r1DaqxsW
         soLxj8b0jZ3drrAH73hEZXb0y/2QJS8hn1j7f1g1uOYaSeEFFvfohgx5Q3UDur3MD2aa
         MoFbACrromzDnhtSgrHXxjZRQQaRSBe1ZL3Nn2ZnCDnIlkJvwC550NcdpyqNsnTg8DIk
         5FHQ==
X-Forwarded-Encrypted: i=1; AL+hErF90nxesvFllcfktxQVAwGdgaP+Jf++VbBaCF/RefqRVW1oMUjuGBZBV88v1fL8JMdUS6Sm15Ql8T9s4V4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqjAgkOiw5yOyhzXXqS34Imb2FPGZ6IFRbFya9y5B2baF8dr24
	TCiI7JCamdYqDJiu5kLZu9j1fU0nurCSoEo6jaqQif3rP53DzjccgFmvxnQRw9CCpBEphTOYXSg
	mMg8eXvRtv9uoliNBSayxCm7HnEAeGe+XjQ==
X-Received: from pfbcz25.prod.google.com ([2002:aa7:9319:0:b0:8e1:650:7daf])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3ec7:b0:3bb:98f3:ddda with SMTP id 98e67ed59e1d1-3bbbb7d41b4mr3699338a91.44.1798003597963;
 Tue, 22 Dec 2026 21:26:37 -0800 (PST)
Date: Wed, 23 Dec 2026 05:26:35 +0000
In-Reply-To: <cover.1798003391.git.rathodpriyank@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1798003391.git.rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <883db091ba66c480216e9de8df01c35a39b79d5d.1798003391.git.rathodpriyank@google.com>
Subject: [PATCH v2 7/7] PCI: Skip restoring saved state of disconnected devices
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org
Cc: Mario Limonciello <mario.limonciello@amd.com>, Lukas Wunner <lukas@wunner.de>, 
	"Rafael J . Wysocki" <rafael@kernel.org>, Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When pci_restore_state() is called on an already-disconnected device,
pci_restore_pcix_state() still issues config reads via
pci_find_capability() bus accessors, and pci_restore_pcie_state() still
rewrites the upstream bridge's L1SS and LTR settings.

Return early and clear state_saved when pci_dev_is_disconnected() is
true. Keep pci_channel_io_frozen intact for callers such as
eeh_dev_restore_state().

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pci.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 73cd1e03ed04..f1f6ab76863b 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1861,6 +1861,11 @@ static void pci_restore_config_space(struct pci_dev *pdev)
  */
 void pci_restore_state(struct pci_dev *dev)
 {
+	if (pci_dev_is_disconnected(dev)) {
+		dev->state_saved = false;
+		return;
+	}
+
 	pci_restore_pcie_state(dev);
 	pci_restore_pasid_state(dev);
 	pci_restore_pri_state(dev);
-- 
2.98.0.rc2.307.g244b56dba8-goog

