Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797487776;
	b=KT377lRMTszW5qeGm5OwimwqJoNwWJtAQI+KgXq7fYxCS8blFL1dVT4IF9RASLppCi8Q
	 pWOJshCN1fBIP22Ue4c2qaVwSDX5+epFfxNvqbVpzkycCILmaR1UKVZ0yw/VtmLn2hW7C
	 VT+JIiYSk0X60Luzfw2RXxc2LcwzIUcznmR2EXlutmZ03NuxM/s6Mb5XVfMrSJawcZmEC
	 9SoACKmQxJ5JVshmmvrVIF8LFtRHUsYvuV9Vr5GEF6tbi56324OJMIu+MRqswlET/CfWQ
	 S8hZYfuKe9Sp8SsVSdKobGCrhTQwOYpKA3amkHGPfifFrbNasf7PewR/lkvF9DjbEPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=e/KPdKTWD7gvaXxQ3Qu7KRvR48ZwJnapUNxKUdyoVCI=;
	b=Fz96L6gsF0kCk5pRBkYpPasbNB4NsD7l/paCYMl5AATs1Hwm0a2KsUEjijySCT1hXJQe
	 JJqmVCsX3gYd6fYDfRrr/EmdAW+PmzAEOwyfFYremobpmLCgQhuDERgyestk5rURCEcXT
	 LAAUk3cE400Mf3sZEm/LIjF0ffvIGvFVmcNVNt6V8SbfViLrvP0zqXZ9K/OSFD4ko2b6A
	 8NAIwLudYu/o/aS9YZzioLg/G6mHxcB89qXdtfziTKJzbmeDv4j+lmhzmVw9lnqZQmVm8
	 wu94BcTPIlZo56DCMqliAVkac3d6jVJJXKy92vFa5y4D9F/KAB4e4euH6Iu+saH0trQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y3luuM5u;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE412606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE412606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y3luuM5u
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-8654beabcaaso106445a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 22:09:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797487775; x=1798092575; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=e/KPdKTWD7gvaXxQ3Qu7KRvR48ZwJnapUNxKUdyoVCI=;
        b=y3luuM5uHXHIfqK1hJcpu10manK2/9z9XXPUus8TTWVYSyDowj9l3qFF6FedgMlOdw
         lwIphHjjx83fHYeoNhKXr/MZ6hiplMTw/HgQ9YCNJfiTl1dKpRqzks0951hd+AZ8aGhQ
         /tnXJ0dv18RWEMcj8FnVjaKBMyheqIVQVWjKsIXq218TaPBNVRl21HDsYO7bqKD01A2d
         gkqPJ5tJ0YtPiHp7azZgXA16as28DyOhGGm/OF59jCnfS0t0NoYqmgy1Mvaa9vEIRcz9
         NwYOaavVWPogve+yEuFOUxbIcZg8qBwT+/aR07w7+F2VBKfhNFDWna2zmNWf8eb9wdOr
         VZkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487775; x=1798092575;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=e/KPdKTWD7gvaXxQ3Qu7KRvR48ZwJnapUNxKUdyoVCI=;
        b=NANUhXcyIBu8zl5AKIwfNJ1TC4jUuhirgFljBIVrx2T/FIRFfTTf3Jz6UnmWz5xMNs
         6srTJd301OxFOCCSWpEzp8Wn3i8n2aKN6pxyknbcxhwwAyPIs2rupcqc3PpCg4ehTtZe
         WGT3AFuL4AAGdRIDADCYZY9sOjtYsElqil2IMFIbF32kmxpFSABAbE5QqSQh5nwdxq05
         Cku0zvuEM7UuPD+QJtztfdov+ILg0D3fVkJ758tiUNcQMV0RaGE0Ci+jY1NhqCqZuzIE
         VrpLiJnafQfyoG9g13vbBvWs9aAoC/qhiSWM80AGylrLec66OVmOl2nSQySqVtJX9V7T
         K2Vw==
X-Forwarded-Encrypted: i=1; AL+hErEGEgeXUk5EcFU3lduM01TOWG6Kew/Msub7+SmHcj6qEHERPgoVUrZWSwn58/rMyeYMslO2T/ywz0SJ1nU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5RDxc+AEmsUVMbqaNMwsd6yscEuEKi2dDalaBzFhRJK6YPdUX
	lfUGIi7p4Rd1uwXTldPmjGaPeI4OWEiK+a7CkjFx/F62rFr3W73TjMHj
X-Gm-Gg: AZFdTZcL7GO4bIDrt8XHihSebDhXJAfj5G5i6OVFIoUw817F4QV1fDYwap13gGp+pY2
	O5fDWv9UIlDYbdn6Fy9ijO6o/n71bEsnj0GlvBmGHZ/jXTYPMzfD7YoyV9UDuhapBY6ZMxT0ZkF
	fju2kMq0N6EyLUih2aLAPa1Epjp72evbVbOD4KkUxld2+WB2NO/rdOq/RKF5qj3zlbT5NfHWDBk
	jhgPjLIfwZDJRzXplxvWsEypFxeEjAWlgk3kyzlk+bUKFmV1aXbmOKxeaquXdxbOkf+adY7w1mO
	KhdGBSFBpXspztqOGoIcARWGFN0jnG92INEvxc9UYT6rxEtba83Ya3X0FYf+IwPbk+1UzHA8rmK
	CPHcf4JRSM6B0uEaGM1M/TwthQxAnMv46DgoALZKxH0XIQBVNjlLj62RLvhbw3oAEOPZk83NPh4
	lqVXUwA1r3qmy0w0irbsrtSmih7xUFWgox264EP7wnV3LmZEoyXPsSwg+VlswnRBTLM4lN9HcAE
	yQDHFh7j3rRzHFYqelc255m3NDNKrc16mZfLLHgIE88XYeONTOqPGwQ55vLa8LPxXkbX2jJaFZQ
	1SZDnRntkEFfMwDprZpGn0v1LFD/IHVSLOeA78J36bIVig==
X-Received: by 2002:a05:6820:2015:b0:70d:d3a7:24bd with SMTP id 006d021491bc7-725d7d63ab3mr556821eaf.49.1797487774938;
        Wed, 16 Dec 2026 22:09:34 -0800 (PST)
Received: from [192.168.18.110] ([2600:8804:5716:d800::236f])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71e01122e7bsm6303123eaf.7.2026.12.16.22.09.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:09:33 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Thu, 17 Dec 2026 00:09:27 -0600
Subject: [PATCH] PCI/PME: Handle PMEs without an interrupt on runtime
 resume
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQqDMAwG4KuE/9mArVi2XmXswaVxCzgrqYyBe
 PfBvgN8B5q6aUOmA64fa1ZXZAodQV7T+lS2gkyIfUwhhsSy6OTste68vZXLIHUpLPPl+uhl1DE
 N6Aib62zf/3u7n+cPK1K18mcAAAA=
X-Change-ID: 20261216-clear-root-pme-d3cold-cf89b0c5e563
To: Bjorn Helgaas <bhelgaas@google.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Lukas Wunner <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>, 
 Lyude Paul <lyude.paul@maintainer.cc>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>, 
 John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org, 
 linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 nouveau@lists.freedesktop.org, stable@vger.kernel.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797487772; l=4530;
 i=ryanbrue.dev@gmail.com; s=20261217; h=from:subject:message-id;
 bh=apNJZ/vosM1qlkVsZzhbml6uvrRGRv9xgfaCuur4KSg=;
 b=NlLXCdaTlD0MAdmXKct7KF14yVzfxL1hVYLWQh4hvC2p6/HXQvQUyRjMJSaiukgKtshHGvwuH
 cTJqB2sLlF/A69OT8Qlc7YNyLD18o4XCVK8lnLK3blHvSVKebMA4Kro
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=lHwLMCz2WUWpOw8xFJojfw46M6Y4vlnANWryXC4RZFw=

On some Lenovo Legion and LOQ laptops, powering up the Nvidia GPU's Root
Port from D3cold sets its PME Status, with the port itself as the
requester. No interrupt is raised, so nothing clears it. The next runtime
suspend then triggers a wakeup right away, and the GPU never stays in
D3cold again.

Check for this on runtime resume, and let the existing work item handle it.
Since this can happen on every resume, make the message about spurious PMEs
a debug message.

Link: https://github.com/NVIDIA/open-gpu-kernel-modules/issues/905
Cc: stable@vger.kernel.org
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
This replaces the broken-GPE quirk I sent as v4 [1]. The GPE isn't really
broken: it fires because the GPU's Root Port still has PME Status set from
when it was powered up. Handling that fixes the problem without a list of
laptop models.

I don't know why powering up the port sets PME Status.

Tested on a Legion 16APH8 (RTX 4060 Mobile, Nvidia's open driver), on
v7.4-rc7:
- The GPU stays in D3cold after being woken, including after
  suspend/resume (s2idle).
- Skipping the new callback on the same kernel brings the problem back, and
  enabling it again stops it.

The other models from v4 haven't been tested with this patch yet. It needs
native PME, which I've only confirmed on the 16APH8.

Two limitations:
- Nothing stops the port from suspending again before the work item runs.
  In practice the autosuspend delay prevents it, and otherwise the next
  resume tries again.
- The work item clears pme_poll for the port, even though there was no
  interrupt. pci_acpi_wake_dev() already does the same.

The investigation and patch were done with the help of an LLM, and the
patch was reviewed locally with Sashiko until only low items were
remaining.

I would appreciate testing from anyone with a Legion laptop experiencing
this issue as well. Send me Tested-bys if working, otherwise let me know.

[1] https://patch.msgid.link/20261110-broken-gpe-legion-v4-1-c672bb1c4d91@gmail.com
---
 drivers/pci/pcie/pme.c | 34 +++++++++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/pcie/pme.c b/drivers/pci/pcie/pme.c
index 4996cc4789f3..b6a26b692b52 100644
--- a/drivers/pci/pcie/pme.c
+++ b/drivers/pci/pcie/pme.c
@@ -204,7 +204,7 @@ static void pcie_pme_handle_request(struct pci_dev *port, u16 req_id)
 
  out:
 	if (!found)
-		pci_info(port, "Spurious native interrupt!\n");
+		pci_dbg(port, "Spurious PME!\n");
 }
 
 /**
@@ -439,6 +439,31 @@ static int pcie_pme_resume(struct pcie_device *srv)
 	return 0;
 }
 
+/**
+ * pcie_pme_runtime_resume - Runtime resume PCIe PME service device.
+ * @srv: PCIe service device to resume.
+ *
+ * Some root ports report a PME from themselves when powered up from D3cold,
+ * without raising an interrupt.  Handle it, or it wakes the port again on the
+ * next runtime suspend.
+ */
+static int pcie_pme_runtime_resume(struct pcie_device *srv)
+{
+	struct pcie_pme_service_data *data = get_service_data(srv);
+	u32 rtsta;
+
+	/* The service is being removed. */
+	if (!data)
+		return 0;
+
+	pcie_capability_read_dword(srv->port, PCI_EXP_RTSTA, &rtsta);
+	if (!PCI_POSSIBLE_ERROR(rtsta) && (rtsta & PCI_EXP_RTSTA_PME) &&
+	    FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta) == pci_dev_id(srv->port))
+		schedule_work(&data->work);
+
+	return 0;
+}
+
 /**
  * pcie_pme_remove - Prepare PCIe PME service device for removal.
  * @srv: PCIe service device to remove.
@@ -447,10 +472,16 @@ static void pcie_pme_remove(struct pcie_device *srv)
 {
 	struct pcie_pme_service_data *data = get_service_data(srv);
 
+	/* Keep pcie_pme_runtime_resume() from running until data is cleared. */
+	pm_runtime_get_sync(&srv->port->dev);
+
 	pcie_pme_disable_interrupt(srv->port, data);
 	free_irq(srv->irq, srv);
 	cancel_work_sync(&data->work);
+	set_service_data(srv, NULL);
 	kfree(data);
+
+	pm_runtime_put(&srv->port->dev);
 }
 
 static struct pcie_port_service_driver pcie_pme_driver = {
@@ -461,6 +492,7 @@ static struct pcie_port_service_driver pcie_pme_driver = {
 	.probe		= pcie_pme_probe,
 	.suspend	= pcie_pme_suspend,
 	.resume		= pcie_pme_resume,
+	.runtime_resume	= pcie_pme_runtime_resume,
 	.remove		= pcie_pme_remove,
 };
 

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261216-clear-root-pme-d3cold-cf89b0c5e563

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>

