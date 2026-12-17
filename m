Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485029;
	b=BZ6f947Vl3GjAuhPGsxpY2GpWtmorgTD4NFEzP7nj7lnTwMnTSSOI2QQAop9aGmVq+ZT
	 xSdaKwtrAj8M3nN1+lGAiG1CbA07C+Gf1QnT60hb6sDfVyvC+CsmuMTFurF+xeeos1tn9
	 FKdLf4maZqqBqXSskBTM2WMhBL+Qm5uT8kfdQYWML+opk3MnsCbIknrh5BLWxUDDYa2X9
	 Ro94sNqH1Q08aqnrYrmz1MF77sINKcMP96LZtj7kCd0cIed0xKeYeVHGSBnxs8vYEaWjI
	 IFK8yTy1TmhqmZ+yGrDrZN/vuK72lNE562GSwAAt0tI5rvUyEyLUBARXmJOKaBYmfHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/X2N1nYNdeVJP/t37RAlTuTSxKWLB1pKSi+NBo4vbLE=;
	b=34mmLQ2bLlJX8u/L1CDXh6uY8MsLY5KFJCHjJZdTJwQS88rZeSn62rDMxvnYlPqcuxat
	 OCUG352IRRYPWQGovCbZBpNlUFeLhUOnqk1LHbDOfvg0wJ5QKJwrwK7cVYIlobMheVaZu
	 p02tJVQMFO/VWipgrsQVXMrG/XTVWTarrHTV23p5/pVMbm9kXpM4EL8+Ocp4oON/pl9pZ
	 /2AAKDRyH3xeM2dGtLQvYNJ7K1Vh8utXWsLhxhqmSNFfRAPVV+1PK8KaR0VgjMp0ymVYG
	 uSgAf29oBt8afGG/9EWJ4ifmk5ffLK5yTjvoJygqDkpZxLlZ/DcnTn5j/dEuatBt+6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JdsuQaMs;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 187E8606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 187E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JdsuQaMs
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so271683b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:23:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797485028; x=1798089828; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/X2N1nYNdeVJP/t37RAlTuTSxKWLB1pKSi+NBo4vbLE=;
        b=JdsuQaMssE/Ll/zhU584BVrgqOanpxhjoT35MxFd71gFkZeg8tWHOmEnEuoSmqZCgF
         AC43irjfUiAHnVCqRiqnTHRXTyesipkwKl9Ul1OeWZzUaNJWLGMCB0QRRwXB2lIj+jwR
         VrPat4SyeJvuR4RfHSBdng5H2ekVmIJcickY9hkC4t9KMkE6HhlB5cx79euFYirUTquW
         Ay6+NgdAoMNtko/N/z7zWn9AwIb6uKm4cPNEwbT3+IqgE5upXxfliB1xBh6zDJGEPbsU
         Iep5LJ1ehsEsRLevE4Wgw/Fokpk9NSVocrO6fnCwWjezrOB5Z/q5Dj8l/TfPdEZ9VjnJ
         z/Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797485028; x=1798089828;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/X2N1nYNdeVJP/t37RAlTuTSxKWLB1pKSi+NBo4vbLE=;
        b=uQLrnY6ijSCv5OqpzJkwWcmfknE/vpRvISvIqyWTD7SXLbfjDzdRNEqhyTKGc1cQuZ
         4oBHUMroVhc/GWTgBn4fiQXlu0lpcQ1ZYmHGCDRc7W/Fi+h1V60JlyrGmI360OQCCKn1
         jglhY+7GrGYbIEh04zBjBP/MbMm63sKMK8/3jJNZyGnEhB83/GegV2A3BLjIcvLvYAHu
         CGWDVYQOOBxx4W3WQ5WyLBr1OJxrkDT6W4mWfpgX62/ps9ufNe3wIqUo30O7BnfFzceq
         720m+/S1QU3LkRdkZsFXBQn5HyK95vDWzmDUjh6n3LZQ8dk04Bb/TerIVNb+uEod3+5T
         arcA==
X-Forwarded-Encrypted: i=1; AL+hErEybjCZiKHK0r7cl+NU0b5RPL08g0TL4pP6HngMIbt/rk+rbBN4F6/aEx+MdQZ2z8TG3B62N//a0OHUqeA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHK+yz+VKT0Zv7KCmt9mOU0wjr3BLXQ5w8dFpjAdIssoifuYgUD
	4mIAfp91lxhyeeuYvElFLrvGSjw6FPgrCavhH7/RgsVMfJrLlnU9L7NXEhzPEjhYm9hOvBwTJAN
	nw/wX9ZvHjKb5ihvsn/PbKrc4zQrMpyS47w==
X-Received: from pgcjt8-n2.prod.google.com ([2002:a05:6a02:8b08:20b0:ce3:ef5d:af29])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90a:1596:b0:3b9:76ef:21e4 with SMTP id 98e67ed59e1d1-3b976ef22eamr39941a91.11.1797485028225;
 Wed, 16 Dec 2026 21:23:48 -0800 (PST)
Date: Thu, 17 Dec 2026 05:23:48 +0000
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
Message-ID: <20261217052347.3310313-2-rathodpriyank@google.com>
Subject: [PATCH] PCI/DPC: Leave port in DPC if link does not go down
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: Keith Busch <kbusch@kernel.org>, Lukas Wunner <lukas@wunner.de>, 
	Mahesh J Salgaonkar <mahesh@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Content-Type: text/plain; charset="UTF-8"

PCIe r7.0 sec 6.2.11 requires software to leave a Downstream Port in
DPC until the Data Link Layer Link Active bit reads 0b; otherwise, the
result is undefined.

dpc_reset_link() only logs a message if the link is still active after
1000 msec and then clears DPC Trigger Status anyway, releasing the port
from DPC in violation of the spec.

- Fail recovery with PCI_ERS_RESULT_DISCONNECT and leave DPC Trigger
  Status set if the link does not go down, as is already done if the
  Root Port stays busy and in dpc_handle_surprise_removal().
- Log the timeout at KERN_ERR since recovery fails.

Ports that don't support Data Link Layer Link Active reporting are
unaffected, since pcie_wait_for_link() always succeeds for them.

As with any failed reset in pcie_do_recovery(), recovery aborts via
report_perm_failure_detected(), notifying drivers with
pci_channel_io_perm_failure and emitting PCI_ERS_RESULT_DISCONNECT
uevents without calling slot_reset() or resume().  The kernel does not
clear DPC Trigger Status later on, so the Port remains in DPC until
reboot or until DPC Trigger Status is cleared manually, e.g. by writing
1b to it with setpci once Data Link Layer Link Active reads 0b.

Fixes: 26e515713342 ("PCI: Add Downstream Port Containment driver")
Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---

I haven't seen the DLLLA timeout itself on real hardware, so this is a
spec-compliance fix.  On an arm64 system with a Switch Downstream Port,
normal DPC recovery is unchanged.  With the Port made inaccessible just
as dpc_handler() ran, on a kernel without the all-ones fix below, this
turns the false "device recovery successful" into a DISCONNECT after the
1s wait.

It applies independently of "PCI/DPC: Don't act on all-ones register
reads when handling DPC events":
https://lore.kernel.org/linux-pci/20261217052303.3309095-2-rathodpriyank@google.com/

 drivers/pci/pcie/dpc.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/pcie/dpc.c b/drivers/pci/pcie/dpc.c
index e030811a43c7..e98693817d77 100644
--- a/drivers/pci/pcie/dpc.c
+++ b/drivers/pci/pcie/dpc.c
@@ -152,8 +152,12 @@ pci_ers_result_t dpc_reset_link(struct pci_dev *pdev)
 	 * Wait until the Link is inactive, then clear DPC Trigger Status
 	 * to allow the Port to leave DPC.
 	 */
-	if (!pcie_wait_for_link(pdev, false))
-		pci_info(pdev, "Data Link Layer Link Active not cleared in 1000 msec\n");
+	if (!pcie_wait_for_link(pdev, false)) {
+		pci_err(pdev, "Data Link Layer Link Active not cleared in 1000 msec\n");
+		clear_bit(PCI_DPC_RECOVERED, &pdev->priv_flags);
+		ret = PCI_ERS_RESULT_DISCONNECT;
+		goto out;
+	}
 
 	if (pdev->dpc_rp_extensions && dpc_wait_rp_inactive(pdev)) {
 		clear_bit(PCI_DPC_RECOVERED, &pdev->priv_flags);

base-commit: 403f34154288a368cfbf97fc654ecfdb1894b60e
