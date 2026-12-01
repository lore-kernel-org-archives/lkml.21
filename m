Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147993;
	b=hTw1TtBE6bTKx8IrcztWdCdTluutUGeSEJiRHpJi0Ghf35I1hWnL8wAi6mnjTzRU7btJ
	 oaiEVPjeJFOi5hslp7f5tvOP6G1uF8gUiZOyV15MGe001nGBkypo0NjrALTD4YgGZysij
	 hWJKl6Beplj9ChGlk5ismJnTseIWEJH866pIi2/gdZX4Wf84Wd2Qlfh6U/sf24HJ80nEb
	 dqGIPy24Z+DgfZBNoA80cGsp3LYB7aRQFj4Qpu4sb780YzskcyW34iCUjrZWWUmycwJh5
	 b6MOnA31I28oypjC4dvJLOcyImlkIrmiaB8VNWOivOrUSMUhxrqVmW/BXRNjNWPqrqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fL+yf8C/POnPHBe/R2UlUnIHn2Lattjj8H8sEUNOyuM=;
	b=EZzdejz6LFXWg0LRhvGcY9DKvgOZR2N1C1E5nlnpWBIlrzXfjirMcBFy2+LScsOpRKrq
	 LVHVan2fSpoXpUTkGs0qAKMUf8uJpyZEC/EHi81lPNaArk2JgWo+Kf0vkqRxby8g5bpQp
	 8sItTdFJZxN9iXODpFgj0Ph6znWWb10tzwUZtAlNHNN9qD1rewSbFm2/Og8KrcJ+RIgg+
	 k8Jtf5FGR61qvIn06g/QOvhLXrQ8Gayd3zlZvWycxdO95/+3PbTiIt6vjTaeZvYlKEwTy
	 m9RefC3tsMgm11uBo8A+EZHQtxJ6E4lCDTVmsrXai2FppTvl7tcxEidRtmc+FxyQWPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wh35UulE;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 941C6606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:59:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 941C6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wh35UulE
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7d88baba78dso3621905137.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796147991; x=1796752791; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fL+yf8C/POnPHBe/R2UlUnIHn2Lattjj8H8sEUNOyuM=;
        b=wh35UulEXIVUSztpntOexb6xuYaO7aM5WpjMmQYwS7gE9iDo/77csRNbGaIt6J6RPW
         lOd8o+zlPEiXqBYTohrUedHhHr6hvvYseSyWQYki7DG3AKMzqRe+GQY02mBv9NQ/j9cB
         BJFAcO2C09AC6mE4ZQy1J2gI1/Xrw1BOUJ/NPjdgSpeCNzL7wJa37WR+nmCCy+uL+Ze4
         P1mHcOn8n8UPV09pRooXWfDyXp+BmgB+jsdxFKWWe/ZgwpaTejUPVKRaCoW8eLif6eWn
         6vXOLlj6cat6KafS30WLSzCbwGvOw1Q6cJ1RAPF5CJ68DgA4og7sXV5GxcO774OSaHJv
         waPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147991; x=1796752791;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fL+yf8C/POnPHBe/R2UlUnIHn2Lattjj8H8sEUNOyuM=;
        b=AwfyCzkhDQaTL37hXtmbyWNDwhcO/+RvQg6u39BhPis/QFz2M+rpyGvtLoqXd6Ojbx
         LZRcAfIkQqL9pT/QbyFGpikRj8J0rHNYWpKS11oh0mcEq1X8J9/slG0789aNmXK2A3X0
         11h0iiRnWWqZjPystSd0n39yRQPIyBtG2dOAcnqI6u5XIsRrjGjRIagOG5fRqM0s2787
         kdZBTKqgYrtI2Z970Ek3n8xzUutxwUWEwfp49NDr5d/en3oqzXAC4NuHB5J8/gnIcgI/
         AxmX2LwyQsxDE25DurVIiQM71iyAYiJxWCDgybCWWXlPqERWI6HG58e8vTRDnpt0BgNc
         08BQ==
X-Forwarded-Encrypted: i=1; AL+hErEmx+j6XgdobypkyVF6kaPYnwx2Pj9Csem2GSM4faxEmYb5u016nTT2B8IsYcJQWeaOW0+lLZEOK+ojrJM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8geYWdUQUL70aP9k8tJ+9QdeYpb+J/yZF3dxm1bPU8icnE8tfD
	E1BFh9wjKEFaha7lPvBSAPbgCV3GsA//9WwJtJB97DQFBxbZPCjIPTJd
X-Gm-Gg: AZFdTZdTxuQhT33V2VcqKpmXem6i+2QP6THHvzLquUniYJEjlvb03RdD3cpPCsdoIf6
	UDyGX45/U2ura5B4dG4k3npz/QO7GkKvUxvgU3xs/tRtIz+x9M19BQ31VowPx+ZDWTgFCDUN1Pd
	LEImnnTdIU6S3rUfsgaD3XVMiejRgX5+sW2j8VxRsKwSoRM5aE7S/koAF9WuG7X1gj4eNiRBqHu
	9z13TFBLdGS0s6Iy9Nso2oj+eRF+rpM8+kKbMnDoHe6HMSMGl7LyW+IfW5bwy9KQJ3i5tjHyT3v
	uDqtN+lGHrJk/Bo+dXNZRPigMS4+dd3TTqHOWbEDUUCchWNfKfiZPrNAng7sl/8iwVX0GrtYPk8
	15Pt6fhygKDMsi6bXeOKnnPNU3/QYRF3isv9s3tLbf2/hrmguH55SaHj3riHRIs0RP15GbpXQ6S
	esljNXfGY/YoBB0FlpgtuYj3/T+UoHIVngOe6T/KKg0bGwqXWcN83L9MSW1hftRb+lC0DXo1Ra+
	wPIJ5cNyIxm7vtci7z3ygY5E4Qro3K3i5atwdVBFYP/+qwDFJLbTtex6dRV7citM4N792+llKUl
	m2TEWjrFamLABY5hoEhd5j3QrsMVFyqkaJabM7ktbBMF/h+NDezchTLPVnXYP+67Rw==
X-Received: by 2002:a05:6102:448b:b0:7d2:cb94:b177 with SMTP id ada2fe7eead31-7d73957a1ffmr23904239137.17.1796147991389;
        Tue, 01 Dec 2026 09:59:51 -0800 (PST)
Received: from [192.168.1.11] ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99ef5ab0a98sm4265758241.0.2026.12.01.09.59.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:59:51 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Mathias Nyman <mathias.nyman@intel.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 Munique Feitoza <muniquefeitoz4@gmail.com>
Subject:
 [PATCH] xhci: pci: Reset AMD 500-series (0x43ec) xHCI controller on resume
Date: Tue, 01 Dec 2026 14:59:47 -0300
Message-ID: <179614798712.33165.6390246372882963885@gmail.com>
X-Mailer: git-send-email 2.56.1
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On an AMD A520 chipset USB 3.1 xHCI controller (1022:43ec, subsystem
1b21:1142), resuming from s2idle fails Controller Restore State (CMD_CRS)
with USBSTS 0x411 (STS_SRE | STS_HALT), forcing a controller
reinitialization:

  xhci_hcd 0000:02:00.0: xHC error in resume, USBSTS 0x411, Reinit

Add XHCI_RESET_ON_RESUME for PCI_DEVICE_ID_AMD_500_SERIES_XHCI (0x43ec)
so xhci_resume() performs a clean host controller reset directly instead
of failing CMD_CRS first.

Signed-off-by: Munique Feitoza <muniquefeitoz4@gmail.com>
---
 drivers/usb/host/xhci-pci.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/usb/host/xhci-pci.c b/drivers/usb/host/xhci-pci.c
index e278db940a5834..bde0ef21c055ab 100644
--- a/drivers/usb/host/xhci-pci.c
+++ b/drivers/usb/host/xhci-pci.c
@@ -88,6 +88,7 @@
 #define PCI_DEVICE_ID_AMD_PROMONTORYA_3			0x43ba
 #define PCI_DEVICE_ID_AMD_PROMONTORYA_2			0x43bb
 #define PCI_DEVICE_ID_AMD_PROMONTORYA_1			0x43bc
+#define PCI_DEVICE_ID_AMD_500_SERIES_XHCI		0x43ec
 
 #define PCI_DEVICE_ID_ATI_NAVI10_7316_XHCI		0x7316
 
@@ -335,6 +336,10 @@ static void xhci_pci_quirks(struct device *dev, struct xhci_hcd *xhci)
 	if (pdev->vendor == PCI_VENDOR_ID_AMD && pdev->device == 0x43f7)
 		xhci->quirks |= XHCI_DEFAULT_PM_RUNTIME_ALLOW;
 
+	if (pdev->vendor == PCI_VENDOR_ID_AMD &&
+	    pdev->device == PCI_DEVICE_ID_AMD_500_SERIES_XHCI)
+		xhci->quirks |= XHCI_RESET_ON_RESUME;
+
 	if ((pdev->vendor == PCI_VENDOR_ID_AMD) &&
 		((pdev->device == PCI_DEVICE_ID_AMD_PROMONTORYA_4) ||
 		(pdev->device == PCI_DEVICE_ID_AMD_PROMONTORYA_3) ||
-- 
2.56.1

