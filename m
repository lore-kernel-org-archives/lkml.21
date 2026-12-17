Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527070;
	b=obLRpO0x/4XdRQxYoVcvBa41cYP9ErAWOKGHaJ73YQKM/tOgmLI3AHWaK3QvZfhP8Gww
	 gHbJDxPGV7nTCnwgZDJQ/KkPSjvkTPPH8Y3ncnrlanphqdhQ7rkph25V1zZSXa+Iei285
	 9u4g3s3o7s8kpJhVlUD3mDmZNuDWOv/xZzsQQhlrbM76MBtwlHlPROZD76DO1+dMaD9iX
	 D2UPC/LZ8NUfrJXatPE6Hc6zICQ7dl6XZfDd9+ZpTZXmPV2YUbIsSYUgOYIi7WTGxfviI
	 lN/PFl0fnRnV2TlOaJ8GfBtvRdzYmnnulqJ/tkRqH3cYP/r62qSva9fdPNC8nwcInMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=9RHwxCjuALD48+tF2vqID2zFWNydq1hpPiQcGO8FmW0=;
	b=pJnRJRegK6uE0dyo11cRUaI5XSaAfTH03MENnRafQ8lQwWiH8VzKJZg1oQjgU83PJNyR
	 s7uaPeKl+t4lTXVQLtlfEAjeVNlXgc2mLrvzT42ZAngHMP6m8WFgKnENSpuqqXlgUccXW
	 y6FZ77oZJofWNCtzQCA5rDfGUoQJSMoPtqD9ahUwsEmnx5wA+hjnUm9TT0v+kwDxYktqN
	 mnAk3dxSBrRnGXnEcJfpBFIgN5/LroQIQ47HNcExb8uCltv/KzLtNa6mMoSspje9Nm4VR
	 akyMoUQlH55I3JNG2G5Ip34QNUHYkwmefDj9Qy3ynxv/0fhipQZ0gipj7rDq5QOUSGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dQ4kjtcB;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A0E606A332
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A0E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dQ4kjtcB
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f5574bcc63so6368865ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:04:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797527069; x=1798131869; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9RHwxCjuALD48+tF2vqID2zFWNydq1hpPiQcGO8FmW0=;
        b=dQ4kjtcBBF2F9Vvov9D9Wnuxsq9Ofn3hCIv8AqqzKq6qw2qmnbTRcI0HykbmT8Ds/y
         xqkR3VgdhR8omDoKeSY7+6FaewtjpVM/utB7FylXDY+eWo1U4fHkXa7r/8Cn1CeH8Uaj
         6L5+MlFLFzNgE49nxhgUy1oPZeIEU5Kx9tRrlgx0raH89+kijehhcfGNMEV6RQJhC2QU
         nrmShDekppFnp/kT/C2v9pnJFUv3ecngARg4lNxtAQS/NqmjU5RwlkZSOLcEXbvtNyaB
         Np/UFBQyczP8ggNdkSVkRVX+fGoU+zvk2cOZ8MR1gBH7hmQr/aDmp0vYQWileu1/Ji6Z
         Jzrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527069; x=1798131869;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9RHwxCjuALD48+tF2vqID2zFWNydq1hpPiQcGO8FmW0=;
        b=niMREanXGWboDSlVaXbc3KvvuhiBdBmQdPpI2ANr/gJNXIwDiv6PYYwEuV9B00+F48
         BHsakkIzp1VItClsIUjovbtp63L6tOm64G+eAhSso0Jy0+f4EVjVl4CHSu9Z0bKcPxcl
         qlu2C2pJEOj7dTXXbvQJSAxDI973nUyg22mNlX6DltnWo0WxxZlVo0QS6KPQU4ufaFeB
         9XljeYDeN9SMJ6SgMwOXnC+qzI+M65+a+VM46uFPtSPy3EmH3O1e4E9gBHYv8UxtUsTm
         fp3/v8ThZVr4phok0Kv1qnQYtQj9jfuwbqlrBep+Wq5m4H0XznywBrh2KB/XYxUqAwQA
         CaUA==
X-Forwarded-Encrypted: i=1; AL+hErHNRXelybFGHm72u41Fyq0oravXZ5RagGA2hV9CXRxyVPE/6CvLWd3JuAMSHo1oj+3dPbU9qr+vjmN10Qw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3JqwVQqD0yBcs9diloKpYG4gEyUv2ULIRX8iwtthmOpbOCjzU
	UxWxmPgAmZq85KRQq43E/mrrG+looseor0ukF9xFEjExGHfJ8O2oOGFAu3NmqAwPkEgVpe+LZCH
	XTeqtS3LQZ4TzFecGNmZR42SUSMOq/m7NNg==
X-Received: from plpn10.prod.google.com ([2002:a17:902:968a:b0:2f0:4463:7c88])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:41c8:b0:2e4:adb3:c776 with SMTP id d9443c01a7336-2f548a2ed5fmr26155245ad.24.1797527068731;
 Thu, 17 Dec 2026 09:04:28 -0800 (PST)
Date: Thu, 17 Dec 2026 17:04:28 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217170427.754875-2-rathodpriyank@google.com>
Subject: [PATCH] PCI/IOV: Add error handlers to pci-pf-stub
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

pci-pf-stub binds to PFs that only need to enable VFs, but it has no
pci_error_handlers.  On an uncorrectable error below the PF's port,
report_error_detected() votes PCI_ERS_RESULT_NO_AER_DRIVER for the PF,
so pcie_do_recovery() fails recovery for every device below that port,
including VFs whose drivers do support error recovery.

- Call pci_save_state() in pci_pf_stub_probe() so pci_restore_state() in
  .slot_reset() restores a clean baseline captured when pci-pf-stub
  claims the PF rather than stale config space (such as
  PCI_COMMAND_MASTER) left behind by a previously bound driver.
- Return PCI_ERS_RESULT_CAN_RECOVER for non-fatal errors, since the PF
  has no MMIO activity of its own, NEED_RESET for frozen, and DISCONNECT
  for permanent failure.
- In .slot_reset(), restore config space and SR-IOV state with
  pci_restore_state().  The PF precedes its VFs on the bus, so VF Enable
  is restored before the VF drivers' .slot_reset() runs.
- Provide a no-op .resume() callback so PowerPC EEH eeh_report_resume()
  does not return early and skip the PCI_ERS_RESULT_RECOVERED uevent and
  eeh_ops->notify_resume() (which unfreezes SR-IOV VFs on pSeries).

VFs on a virtual bus (VF bus number different from the PF's) are not
visited by pcie_do_recovery() today, because pci_walk_bus() only
descends through bridges.  Recovering those VFs depends on a separate
err.c change; this patch only makes the PF itself recoverable.

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---

I originally hit and reproduced this on real hardware with a
multi-function SR-IOV endpoint behind a DPC-capable port where one PF
was bound to pci-pf-stub alongside other functions and VFs whose
drivers implement error handlers.  Without this patch,
report_error_detected() votes PCI_ERS_RESULT_NO_AER_DRIVER for the
stub PF and aborts DPC recovery for every device below the port.  With
this patch, DPC recovery succeeds and restores the PF and its VFs
cleanly.

I also verified this exact patch on QEMU q35 (x86_64) with an Intel
82576 igb PF behind a pcie-root-port unbound from igb (Command=0x0507
-> 0x0103), bound to pci-pf-stub via driver_override, and two igbvf
VFs enabled and brought up.  Before this patch, both non-fatal
(CmpltTO) and fatal (MalfTLP) AER injections fail with "can't recover
(no error_detected callback)" and "AER: device recovery failed",
leaving PF Command/SR-IOV Control cleared to 0x0000 and VFs
inaccessible (0xffff) after fatal reset.  With this patch, both
recover cleanly ("AER: device recovery successful") with PF
Command=0x0103 (no stale Bus Master Enable from igb), SR-IOV
Control=0x0019 (VFE and VF MSE restored), both VFs re-enabled and
toggled cleanly, and zero kernel warnings.

 drivers/pci/pci-pf-stub.c | 41 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/drivers/pci/pci-pf-stub.c b/drivers/pci/pci-pf-stub.c
index da4db4928907..a60ae8169178 100644
--- a/drivers/pci/pci-pf-stub.c
+++ b/drivers/pci/pci-pf-stub.c
@@ -27,15 +27,56 @@ MODULE_DEVICE_TABLE(pci, pci_pf_stub_whitelist);
 static int pci_pf_stub_probe(struct pci_dev *dev,
 			     const struct pci_device_id *id)
 {
+	int ret;
+
+	ret = pci_save_state(dev);
+	if (ret)
+		return ret;
+
 	pci_info(dev, "claimed by pci-pf-stub\n");
 	return 0;
 }
 
+static pci_ers_result_t pci_pf_stub_error_detected(struct pci_dev *dev,
+						   pci_channel_state_t state)
+{
+	switch (state) {
+	case pci_channel_io_normal:
+		return PCI_ERS_RESULT_CAN_RECOVER;
+	case pci_channel_io_frozen:
+		return PCI_ERS_RESULT_NEED_RESET;
+	default:
+		return PCI_ERS_RESULT_DISCONNECT;
+	}
+}
+
+static pci_ers_result_t pci_pf_stub_slot_reset(struct pci_dev *dev)
+{
+	if (!pci_device_is_present(dev))
+		return PCI_ERS_RESULT_DISCONNECT;
+
+	/* Restores config space and SR-IOV state, including VF Enable */
+	pci_restore_state(dev);
+
+	return PCI_ERS_RESULT_RECOVERED;
+}
+
+static void pci_pf_stub_resume(struct pci_dev *dev)
+{
+}
+
+static const struct pci_error_handlers pci_pf_stub_err_handler = {
+	.error_detected	= pci_pf_stub_error_detected,
+	.slot_reset	= pci_pf_stub_slot_reset,
+	.resume		= pci_pf_stub_resume,
+};
+
 static struct pci_driver pf_stub_driver = {
 	.name			= "pci-pf-stub",
 	.id_table		= pci_pf_stub_whitelist,
 	.probe			= pci_pf_stub_probe,
 	.sriov_configure	= pci_sriov_configure_simple,
+	.err_handler		= &pci_pf_stub_err_handler,
 };
 module_pci_driver(pf_stub_driver);
 

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
