Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564994;
	b=sx97Vsz1ICKYpEshH+GX4NA/GyZEjgwgmYNrdR3jJCP2DxnFcJS9O77g7vN0P0zN4V1Z
	 AE07InTJku7lKvnfWpHt136RduH2uJAh1e28/unPubgFhsauu/h9GVuJ5M2a50SXFlAEC
	 zMtHv6+ish/rRIByRHYaI+naA070pD1axc/OXudSXUAvBhW28PxjCma2unBv4H3wXj/Ge
	 QfqFhON7hHarcj66Etjod4m4FQoa8wvstW8Wefkh+CZ1qokSYUyyRluySNwUO8aBgmgfo
	 6CIi05CDIniTd9PppFwzga+Bj5KQWv5cbLGHyw5RGOCVeW1jvFWt5v0/FlD7eJXq+TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ojMij6hTkseNTZ9n/oiczrPuVXxzi+qllZxC8QYFf3k=;
	b=FCSXtq06GYzw5ctF5QagJTeB/+jl28icTOkmPvOKN1nDvWxSifmhHbe5bnQZjIS2V3l4
	 GK2WtZfo1ISD3ND7GPKx6Cw3BVnyLxNUUh4Gu5mCDiCW9a4v5+2STtZx4eUFe0ICptXzi
	 bmP+VN1jHJv839vOy8i3ElZtjH1zFcV8lAqKd2AO+JE0qh40smddBu4BNZ7M522BebELd
	 ECSPDlXVyfK1ozSv9B+OmpPEecsxuCuVTPPGE1zQEemSDfB8xxpW0UX+ao3IEM8V/rIRc
	 ekaO+xkidqWa6CxOgtirs1XfQhgoIHWV5hOzXUGS/PE9vOtrRoBAImDx+9zPW4i5yrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fons35T0;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32267606A6A8
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:36:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32267606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fons35T0
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9511fb4efso1783278a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797564993; x=1798169793; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ojMij6hTkseNTZ9n/oiczrPuVXxzi+qllZxC8QYFf3k=;
        b=fons35T0zTkdF+qZbqfxVd0y9K4fs5alxb2q+iOn2eBPfHUGSb6M5ngSSqYuEOP+Xj
         y+ZqsnE2K3+X5/W6wNoME3QO6nC90jegtVw2p8bxKeOqWQxfq9ONi2pnrju1ZNLpeKHR
         FNZcXCTTpja/TdOYxVtUVXsm2XRRC2gNLXc3Vt1PiH0/yGSgn9JCcrUNKsERZsx1Tgns
         PjH0uuLs7nH0bEenx4FF7cWPYOp2PJI5DrVFU88/lE9IsyzF1arTewPPAC3w328cx5XS
         sms53ADjZRuuImBE0XG3/1ojcAB03apsMZxfWqQ3rWl4CWkTZz8epfl5oSzlA3n11ruY
         omkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564993; x=1798169793;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ojMij6hTkseNTZ9n/oiczrPuVXxzi+qllZxC8QYFf3k=;
        b=FtobggO/fwHLRy4iCl/n+Isufma4WzVx39D2I1mx9PaDEoGFLeQhQFPAw3DM6ickKO
         GkQI4SDdiCpOtp+JMlV+FrTk0FbGp1oCjq5/faauPOfM6nWlJ4KmHWbg+y3n5+Ea2h54
         E6ilQodQAArX6kUs21tKuP5SL5tI1msPZXKDq/YYBlEE8OcMgQjQ9sNEA9JG79R401PL
         q+2lW35L/zJIvLgREMpDkaSIdQqDofFqUiTy2p4GkoKy+lpghgj3dKRdoaeGySp5qgUZ
         mxb1OeHnUM7WMoXEsf35y6qViyjt3Uw0k6nxPmBaWu05avohbEYXXRYFGXP+l5Nqc0EG
         1L9A==
X-Forwarded-Encrypted: i=1; AL+hErFSkRpkfAAkVz/ctQr+yUFBPzJJSUaq4xt3DIa1Dc4at7b55MznGxDxmXJrgL8u0EFyhIZAxHf3yIu2SQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc7nrQIlbIVGVW+JDJgULGE/iyI1r1JFj7mxkJmY48vrGPrxej
	/JQ958GoLaddVDFJ1kFu/4TAyCw5tJh2Qu6f5a3IQEJvCv1eLusThFST723ROSmA46BYVy8lG7G
	ASjPhvHTfCV1nJyVno0LN8c6ABMw8fcEeqg==
X-Received: from pjbmg6.prod.google.com ([2002:a17:90b:3706:b0:3b9:70f1:b1e1])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4c89:b0:3b5:728d:2d18 with SMTP id 98e67ed59e1d1-3b96f55add6mr3192303a91.2.1797564993235;
 Thu, 17 Dec 2026 19:36:33 -0800 (PST)
Date: Fri, 18 Dec 2026 03:36:28 +0000
In-Reply-To: <20261218033629.3472820-1-rathodpriyank@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218033629.3472820-1-rathodpriyank@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218033629.3472820-4-rathodpriyank@google.com>
Subject: [PATCH 3/4] PCI/AER: Tell unsupported from failed resets in aer_root_reset()
From: Priyank Rathod <rathodpriyank@google.com>
To: Bjorn Helgaas <bhelgaas@google.com>
Cc: "=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Mahesh J Salgaonkar <mahesh@linux.ibm.com>, "Oliver O'Halloran" <oohall@gmail.com>, linux-pci@vger.kernel.org, 
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

aer_root_reset() returns PCI_ERS_RESULT_DISCONNECT whenever the reset
returns an error, both when no reset was attempted and when a reset was
performed but failed.  Error recovery needs to tell the two apart in
order to decide whether the affected devices are still accessible.

- For an RCEC or RCiEP, probe for FLR support first.  If it is not
  supported, return PCI_ERS_RESULT_NONE.  Otherwise issue
  pcie_reset_flr(dev, PCI_RESET_DO_RESET): pcie_flr() returns -ENOTTY
  if the device's config space is inaccessible or if pci_dev_wait()
  fails after issuing FLR, in which case log FLR failure and return
  PCI_ERS_RESULT_DISCONNECT.  Any other non-zero error comes from
  pci_dev_reset_iommu_prepare() before FLR is issued, leaving the device
  accessible, so log that prepare failed and return PCI_ERS_RESULT_NONE.
- For a Port, return PCI_ERS_RESULT_NONE if pci_bus_error_reset() found
  no slot or bus reset method (-ENOTTY) and PCI_ERS_RESULT_DISCONNECT for
  any other error.

pcie_do_recovery() treats every result other than
PCI_ERS_RESULT_RECOVERED as a failed reset, so this does not change
behavior on its own.

Signed-off-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/pcie/aer.c | 34 +++++++++++++++++++++++++++++-----
 1 file changed, 29 insertions(+), 5 deletions(-)

diff --git a/drivers/pci/pcie/aer.c b/drivers/pci/pcie/aer.c
index 1973b6eba6b3..da557adf5890 100644
--- a/drivers/pci/pcie/aer.c
+++ b/drivers/pci/pcie/aer.c
@@ -1912,6 +1912,7 @@ static pci_ers_result_t aer_root_reset(struct pci_dev *dev)
 	struct pci_dev *root;
 	int aer;
 	struct pci_host_bridge *host = pci_find_host_bridge(dev->bus);
+	bool reset_failed = false;
 	u32 reg32;
 	int rc;
 
@@ -1936,13 +1937,29 @@ static pci_ers_result_t aer_root_reset(struct pci_dev *dev)
 		aer_disable_irq(root);
 
 	if (type == PCI_EXP_TYPE_RC_EC || type == PCI_EXP_TYPE_RC_END) {
-		rc = pcie_reset_flr(dev, PCI_RESET_DO_RESET);
-		if (!rc)
-			pci_info(dev, "has been reset\n");
-		else
+		rc = pcie_reset_flr(dev, PCI_RESET_PROBE);
+		if (rc) {
 			pci_info(dev, "not reset (no FLR support: %d)\n", rc);
+		} else {
+			rc = pcie_reset_flr(dev, PCI_RESET_DO_RESET);
+			/*
+			 * pcie_flr() returns -ENOTTY if config space is
+			 * inaccessible or pci_dev_wait() fails after FLR is
+			 * issued; any other error comes from
+			 * pci_dev_reset_iommu_prepare() before FLR is issued.
+			 */
+			reset_failed = rc == -ENOTTY;
+			if (reset_failed)
+				pci_info(dev, "FLR failed (%d)\n", rc);
+			else if (rc)
+				pci_info(dev, "not reset (FLR prepare failed: %d)\n",
+					 rc);
+			else
+				pci_info(dev, "has been reset\n");
+		}
 	} else {
 		rc = pci_bus_error_reset(dev);
+		reset_failed = rc && rc != -ENOTTY;
 		pci_info(dev, "%s Port link has been reset (%d)\n",
 			pci_is_root_bus(dev->bus) ? "Root" : "Downstream", rc);
 	}
@@ -1955,7 +1972,14 @@ static pci_ers_result_t aer_root_reset(struct pci_dev *dev)
 		aer_enable_irq(root);
 	}
 
-	return rc ? PCI_ERS_RESULT_DISCONNECT : PCI_ERS_RESULT_RECOVERED;
+	if (!rc)
+		return PCI_ERS_RESULT_RECOVERED;
+
+	/*
+	 * Only report devices as disconnected if they are inaccessible or a
+	 * reset was performed and failed, not if no reset was attempted.
+	 */
+	return reset_failed ? PCI_ERS_RESULT_DISCONNECT : PCI_ERS_RESULT_NONE;
 }
 
 static struct pcie_port_service_driver aerdriver = {
