Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642664;
	b=Xt+tt7wQAVmfyzpGbin4TuCPDiEQIriRxGfHRzWxDmconcCexoMGvUFNw/uVTL48dgVa
	 PPbLcL97pofqp1HatydoUauck5QvDSJzajLxOXhBgJs1zQAahXfLJNWXLY0jwTLE5HTMQ
	 3VJpgS0Onj0ASsokVnVtx7Bm3dd+APqQmIaE64p3TrG56lHZznRqgqlp2Cqr5PCi80eWm
	 fXCohbIER0SoqqwU4HdrgU2G5z/QDcwg26KfBfYmp/7h+FR2jyFxSyyWl/ZwtF4tCnswa
	 jeHB+jWb+LYHvGpTc05foxj2IUx0U1wmW4fHxsxmP7ThvvhThdlEa7qHAnxrOKCDNfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=11y2DP4x4ZfiCQ5a59FwUTo02IgPBqUmcScSxokwbgo=;
	b=ESn434bpoy7tVGIha4VRWhlXNk4EiyZl4m5FfgA58r4EcGsPH9NrdJVObi7zgZif8n7P
	 1lAHrkL69ysZLkP6t4x8mMHFLtKcD30+UDDXlNO16v+FaB/a6rK6J2Af5u5+j7AigfGl2
	 cxCVZ9fZOixNjFScGXA0BeDEIhqAFEPdqCQLrwA6oeUfKp8187tgJ8uEwfOT+EWGZOKVU
	 3rV2F8Akta5pIady/4tCC7A63Tcx5dQ3/oXhJPAgwr/estGM6FUcKZrFRPJjlSPr4I0Fh
	 JMgEMDqwwH0Z9lcG1OyP58ZEXW4UB/boDgTpmaEOQn7F94mtPNZdaxzz0s2Pfmp22LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L7NTTLET;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6585606A681
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 01:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6585606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L7NTTLET
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so21990025e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797642662; x=1798247462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=11y2DP4x4ZfiCQ5a59FwUTo02IgPBqUmcScSxokwbgo=;
        b=L7NTTLETHBxqIi/pFcWt5kV3R9d34V+sTwuNfV+kuaq8Rw0y3KTZQoWiSDLQmVpKsF
         /NwIfN+mRtJhhnViiPuVlR837Df9MPZ3FFqH1NhOUtP+se+9kZ1vEmz7Sj4UTmkvv+hk
         9g3IiWJQRBlNonHhzqu0hKfFOFXhbxXH8/stlbQfC8Vzf99J7x9v8T4b6dOCDHfRH8oC
         NDQCfk3Aq9z12Hi5Y0LxTEGqVxyLlAaQfk+UXs1/ruClhs1/yszfKgRiNMNXJGh8Ak4i
         WJ6wA3RhLPNCchL+0/0UgodEov6a5Rcm5v4h5v6hQV68YEVLUI+/05tuV0+Fg1lRNO7J
         /kag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797642662; x=1798247462;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=11y2DP4x4ZfiCQ5a59FwUTo02IgPBqUmcScSxokwbgo=;
        b=lWiEvg8VzJSpMjXdvLcHOPPX4MfPAE0gvGCbr2IO+5OUQDewS5+sKAy7RKi0Z7HM/3
         81KFGPf+2EBjDt09NlHHeQ6YGnHItpCjVdrqF7dB9H87y3PmnpRVjVU/dB7Hh7jc6Buh
         Yn6gn7eNqyVKJ9g5URhTx6zQ3yoY726m+W9Zlc6+KCvzSRwPCZsipk191tWD7cprKaKE
         iWNsnSNAxg7CaslMdASfZejr4YRRKi3TSCEQbrSzJRyppMykceLvZCcbGjlyRc1idZ3q
         3o5KKS4pa8lmsywo89TY5JNhlAoDCQNbCr4F+t+89UCR+gGE1lgrVCucOo9UsnvMStCP
         bWww==
X-Forwarded-Encrypted: i=1; AL+hErHPPPerBVKDDxQqkSjONKQfAm2topmSwqqyaZmJkO+Ra1GwYNA4cvL8va2MeVjjhtbaKRhqqbRGJ0jc3h4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMXyaqiedMjBLMGzwB9MeyqftCpdB3KLGMP70TFl2bpDUodxee
	18BgZmnkXNic8jIz651S1laMETj1qL6+jqRFT52FXnUfaVJylTUPIsNb
X-Gm-Gg: AZFdTZehypD8kBW0397WXRNSM5axJawBA1ft3zzjh/HAPUgJbER5S5kwTZN8xY1oYpy
	9IOAn8zHtifJz4zJswVjsfthrUqpMCqSXJZNYDdKBEisrMbaco/nc80Lvv/xkXXKKxQ7xJV52CS
	hCI5JrD+IOtBzzmbvRRgeDwzJU2dCtGmn+6im1FD0YGwjBYdFy+GzhCJ3VMt3+frtDsNPhAOlef
	xC9I5d3R6mC0i6wkVraonJnQjcuI8J6C0LA/othKc38ftGu3SExebd2ep79ZBT6eNabljtPFGyp
	IDwjrS4zpHCHBHJiomq/hpN/Dw6M7AY6JFFB/LCdU39YL1Vz86mZ2hoignGQacJxeOwvb154rSy
	duHLevPm0oWT+HL76Ma9ABb5Ev1iOWdGeFiB6F4tqXgEAjMss0/qZ522QpobO7vmT7ZTH64mWhg
	gWkIRFEABhZXpQr7S05ytTCjBHWJMNG4yEWAUgrAlskI1jERnSx/TQwNn1SHs1VpIDOo2KYbZlX
	Qlc8O2mRq2JlnjPQKJLWrNkny5qFRzFmjtoOGCFm1Ku+RmZNKkLfF7ZoX+JaSmnh4hisIvW+Kay
	JAAl6nfpV2/rp6Q6qIBKsHYCJGQ3wmZ/va4EJhp8xiI2CbO7MnyRf7InqBsjUgwlb+gr2HNtUaI
	Bna4NRx4yQv5H5WL20kxFSG1te5DTqmSuN8OLB6HtMq7vclxn4AngHDwhUL4TFu+QwQXc4vqr3w
	YxkxWkDzg=
X-Received: by 2002:a05:600c:698d:b0:4bd:93a4:5101 with SMTP id 5b1f17b1804b1-4bdb2565f7bmr785235e9.28.1797642662095;
        Fri, 18 Dec 2026 17:11:02 -0800 (PST)
Received: from fre3dom.speedport.ip (p200300e37f167ad328c929402e3bbe82.dip0.t-ipconnect.de. [2003:e3:7f16:7ad3:28c9:2940:2e3b:be82])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm328363f8f.9.2026.12.18.17.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:11:01 -0800 (PST)
From: Javid Rzayev <javid.rzyv@gmail.com>
To: karol.wachowski@linux.intel.com,
	andrzej.kacprowski@linux.intel.com,
	dawid.osuchowski@linux.intel.com
Cc: ogabbay@kernel.org,
	jacek.lawrynowicz@linux.intel.com,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Javid Rzayev <javid.rzyv@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] accel/ivpu: Add PCI shutdown callback
Date: Sat, 19 Dec 2026 02:10:55 +0100
Message-ID: <20261219011055.6522-1-javid.rzyv@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The driver has no shutdown callback so
when system shuts down or reboots NPU
stays running and PCI core even wakes it first.
So when NPU attached in to VM, after virsh
shutdown or a clean poweroff inside the VM,
the host's FLR on the NPU freezes the whole host.

Add a new PCI shutdown with the same
stopping steps like ivpu_dev_fini, without freeing
memory. First aborting current jobs, disabling PM
recovery, disabling PM, preparing for reset,
and doing shutdown.

Fixes: 35b137630f08 ("accel/ivpu: Introduce a new DRM driver for Intel VPU")
Cc: stable@vger.kernel.org
Signed-off-by: Javid Rzayev <javid.rzyv@gmail.com>
---
During the testing tool which I created for monitoring
in kubernetes NPU usage in my local Hardware Arrow Lake
NPU 8086:ad1d, host kernel 7.4-rc7 I noticed when KVM guest
shuts down or poweroff it hangs host itself which only
I can restore with hard reset. I tried to check logs
including dmesg but it was not give much info and only way
I found to catch when it happening was video recording.
I did almost 15-20 tests but here exactly last tests with all logs
where with the same kernel without this patch (base bc1673beace7),
the host hangs; with the patch, alive 6 out of 6
(4 with poweroff, 2 with virsh shutdown).

Before writing this I checked how other drivers do shutdown.
habanalabs and qaic call their full remove, i915 and xe have a
separate lighter shutdown. I followed i915/xe and used only the
stopping steps from ivpu_dev_fini, without freeing memory.
If you prefer to call ivpu_remove instead, I can send v2.

How to reproduce: the NPU passed to a KVM guest, then in
the guest npuload (a small program that opens /dev/accel/accel0
and creates buffers in a loop) followed by poweroff right away.

 drivers/accel/ivpu/ivpu_drv.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/accel/ivpu/ivpu_drv.c b/drivers/accel/ivpu/ivpu_drv.c
index 2c761a6aa6ca..571855922ff6 100644
--- a/drivers/accel/ivpu/ivpu_drv.c
+++ b/drivers/accel/ivpu/ivpu_drv.c
@@ -954,11 +954,23 @@ static const struct pci_error_handlers ivpu_drv_pci_err = {
 	.reset_done = ivpu_pm_reset_done_cb,
 };
 
+static void ivpu_pci_shutdown(struct pci_dev *pdev)
+{
+	struct ivpu_device *vdev = pci_get_drvdata(pdev);
+
+	ivpu_jobs_abort_all(vdev);
+	ivpu_pm_disable_recovery(vdev);
+	ivpu_pm_disable(vdev);
+	ivpu_prepare_for_reset(vdev);
+	ivpu_shutdown(vdev);
+}
+
 static struct pci_driver ivpu_pci_driver = {
 	.name = KBUILD_MODNAME,
 	.id_table = ivpu_pci_ids,
 	.probe = ivpu_probe,
 	.remove = ivpu_remove,
+	.shutdown = ivpu_pci_shutdown,
 	.driver = {
 		.pm = &ivpu_drv_pci_pm,
 	},

base-commit: bc1673beace7c40712458c6811c2a44363e57333
-- 
2.47.3

