Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452574;
	b=wOHWTPbDZb6UAKRjddf6owO4yL88fJVNcGwzlznWgSemQejBCExhro95JUxotfEEXHmc
	 tm2XAJbZpgi9XzkjHjN4ZQqilyYG7pPXH+DX8NG7knuZzcXjfu4EOFXyfz4z4m0zRrS8i
	 ULU7jOvlPp8DibVgtS2DhhzuhVkfx7jcYeoZdkAPx3PeVV9mBcr1Pr5GtOFb8mfum+1oz
	 W1IFtQyMPIPbm9ZCllaoMSs1U3RLmccOhtM243vcAEBva5i9tr3T/BvrfmRtu98slKExw
	 gQtrR4umQdRwsuQjQ4xeIc9JfWlr1g4B4Tu4Oer02+iW2ex2m09ryPwm0OqY+z/12Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Us4baydyF/DVadZAhchOXXpVgG+9cxeH+LBJntgvJyI=;
	b=GXhuEg1vWQtldmtPq35ehmx91jmWwhne12ofx4b1+/wleoxTH5w0whxduOQxLHwubM30
	 1R5gZM1m3NGy9RYx3u0fjtqjITvtX7FWxwql6I34UhlIujFzKyinKsHxOux3vcTCl1TC3
	 mZNmlEPv/TYIxH6x2kLTU/3fslU2Wz88HRBDDJNr6VQoTc+Gq++U6lNIe8pRVV0ur5R7c
	 7FpxQVWs6sGXHGgRB9b8cx501L0+aJT/dK+0k1wVDbkir1D3TKIapyA8LHvf1W2edRQlA
	 uQ5AfkpTN14TsrcDzHZirI+wzN0kqysI4G8sgAYhHBy+6MVzrmZr4zDwNWx8FbJIymA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f2nJSH/x";
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBAA0606A696
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBAA0606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f2nJSH/x
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f5298ef30cso83475ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797452570; x=1798057370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Us4baydyF/DVadZAhchOXXpVgG+9cxeH+LBJntgvJyI=;
        b=f2nJSH/xnIakstmrHCiJuu0HD2OJTakxUEihj/3x99XMbtzGy1Jr+5t9YRXnYpDdRe
         leuRgLC9qY3ay5ue8j7KCE2Emxproe63XcwA9eB/xnLzOEsFytlg+u1l0WKTG2maZTUw
         AM7oHmVEm2k2Wny7JBLTYAaYOFX9nydBkaYR/gISnX6qW28w9S8t0LKnj5+JaSnQ1pHj
         q2XmVzwfmtueZ+OcPBAL3HCVXl44+C98zlhLw4sGx9ZjtwTleRDMepCAoy/sW5BhNsiG
         SZuCLy4wV/4RmfmCnnqJVJKwdfAz0vGZFuIIV9afzagZvJvwH5HGQotdk0lpuUxnbg6g
         YdtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452570; x=1798057370;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Us4baydyF/DVadZAhchOXXpVgG+9cxeH+LBJntgvJyI=;
        b=C1vkxBQFzIOL1xQfqNspStkx/uPcwjUAGczsXu8XJGQlbR60mIe29Cs8rN5nim/yzq
         TEXLBkgc16/PFuelQojB9bDaC31OkGdw/FAfKxjWDCJ3vtyoPGOCLBX7uGj6NtwdwY2v
         LIa8teSaPkDu6n68tOr2MxRFiiR/G2hDWQJMDRBANqFV0DSVqpiGq+Qkbn/mQMJEKoXk
         rSonNIeV4Fyyqj+PHOzuoer9zmq2G7mxmwTqElOeYQlUU7RZk/kCunuo/cLMQLtjCAP3
         zwTsLv1wOR2Soe+2rkZEEjpI18BQt23tWS4nsZf/hZGQ60TkJdlo50fiKpbqwXsf1xmq
         aHLA==
X-Forwarded-Encrypted: i=1; AL+hErEKNt4KqPuINpq1UMevW1Nch4iBODDwBSQgItrB+kpGovqA4i/2KoNtLvcEvEGhbGzhdwAAPioIZ+8mI+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFf6KMVByResgkqAjo+Qn0cBS004TM8aGcEzeoaZjPMSgrknHm
	72CMgP5hYu1bs8avlPi6KayrSl9pbZiJVIUdeSI4woSAik6RAOkIfg0PrXxQ
X-Gm-Gg: AZFdTZexdjZ5rlK9yxIyne2kWFqgfGsbfX8CB7hr+uSaY6GWgXDPrktsgYL0dDkp9Y3
	U2sJrc2cB4muyw5F8pyYa5CqbfLTKPCH78FyRN1qYLWb0oA6mVeRa0AcTNXpmXmq7jCME4Brr9b
	NjuIYhu54K8wbk1ECURFyu6IsUm/rmpgNyEXF09NYdlE6EBsGofmACGZCgAdpM+XtwbDEnYLSVI
	t3PHDgyMRinqMt2ioGJ0XC2ORL+B/guJxyk9JrW4JJggJAY0OdAk/K+WO9EQ3aZD81D42C1wOw0
	kB/thiYyvYls+R8+UFMPKVu9mBMnConZf4HFNEmJV2nnfR8h1KgPUCiyP3xYbje6K+YgRUvQ8Kd
	TjZOomSkOCLSLQuNWVRn2sncPMAcD5p1Km+tyiWgsCIWGiR9xD//6xQNkiQ3kM2DGKbCNaFRMvU
	g4M1dTvugoefIOwACDEhmUpUu1aCI12ag+GelsO85Ekft2mKfTGWUpZZ0DWB+wUfXGSlA/gJb0V
	Gao6g+GaeG3IL92cXfx91bwYkAWzEb/Otbhbts9wrpkdSkwDudRhkemsgerdP3Ct5UWAzdpxZR3
	8CBNe+EZlIkScJsJlo00C6CKPb3Dn2pcNcWY9EZ5QbV+f5GzkLK3zxlYVS7FD1ApzYEMkih+1c4
	w5SFCWIRIr5COlfutKtxZaKn/eQJU0EYbT2np
X-Received: by 2002:a17:903:2a85:b0:2f5:3ada:3bab with SMTP id d9443c01a7336-2f53ada3bcamr12532575ad.40.1797452570000;
        Wed, 16 Dec 2026 12:22:50 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f436:49d7:b03e:eb57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm57391085ad.7.2026.12.16.12.22.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 12:22:49 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: pmcraid: Do not put the host when resume fails
Date: Thu, 17 Dec 2026 04:22:43 +0800
Message-ID: <rc-900-20261201-vc-423-c141c2d95bd9@gmail.com>
X-Mailer: git-send-email 2.50.1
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

pmcraid_resume() takes no reference on the Scsi_Host, yet when the
interrupt handlers cannot be registered again or the IOA does not come
back to operational state, its error path calls scsi_host_put() on the
host that pmcraid_probe() registered. The PM core only logs the error
and the device stays bound, so a later pmcraid_remove() (unbind, rmmod
or PCI hot-unplug) frees the host, together with the pmcraid_instance
in its hostdata, while they are still in use, and puts the host once
more. This needs an adapter that fails to come back on resume, thaw or
restore.

Remove the scsi_host_put() from pmcraid_resume(); the reference belongs
to the bound device and pmcraid_remove() drops it. The interrupt
registration failure now jumps straight to the exit, as
pmcraid_register_interrupt_handler() already unwinds itself. That
pmcraid_remove() then frees interrupts that are no longer requested is
a separate, pre-existing issue.

Fixes: 89a368104150 ("[SCSI] pmcraid: PMC-Sierra MaxRAID driver to support 6Gb/s SAS RAID controller")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_PCI=y CONFIG_SCSI=y CONFIG_NET=y CONFIG_PM_SLEEP=y CONFIG_SCSI_PMCRAID=m (object only, no new warnings).
Not runtime-tested.
Trigger: the adapter does not return to operational state (or its interrupts cannot be registered again) on resume, thaw or restore after a root-initiated suspend or hibernation, which the device controls; the use-after-free then needs root (unbind, rmmod) or a PCI hot-unplug to run pmcraid_remove().
Found by our LLM-integrated static analysis tool under development.

 drivers/scsi/pmcraid.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/scsi/pmcraid.c b/drivers/scsi/pmcraid.c
index 34f10df..9a1325d 100644
--- a/drivers/scsi/pmcraid.c
+++ b/drivers/scsi/pmcraid.c
@@ -4813,7 +4813,6 @@ static int __maybe_unused pmcraid_resume(struct device *dev)
 {
 	struct pci_dev *pdev = to_pci_dev(dev);
 	struct pmcraid_instance *pinstance = pci_get_drvdata(pdev);
-	struct Scsi_Host *host = pinstance->host;
 	int rc = 0;
 
 	if (sizeof(dma_addr_t) == 4 ||
@@ -4836,7 +4835,7 @@ static int __maybe_unused pmcraid_resume(struct device *dev)
 		dev_err(&pdev->dev,
 			"resume: couldn't register interrupt handlers\n");
 		rc = -ENODEV;
-		goto release_host;
+		goto disable_device;
 	}
 
 	pmcraid_init_tasklets(pinstance);
@@ -4863,9 +4862,6 @@ static int __maybe_unused pmcraid_resume(struct device *dev)
 	pmcraid_kill_tasklets(pinstance);
 	pmcraid_unregister_interrupt_handler(pinstance);
 
-release_host:
-	scsi_host_put(host);
-
 disable_device:
 
 	return rc;

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
