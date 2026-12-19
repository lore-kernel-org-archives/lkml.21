Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797661290;
	b=yYA2ABmBmHFf4gqsMhKus6UDg0lVIdOvh7ZreNGajPlVhEp8Wx83yNnQARBOCX26ZqzS
	 u5NitGyHuvcOTSfib/ilXds2qGJuCmInPsQx3uq0f1WeMf0YJcRW3p6xHjifeQ1j5uk6i
	 dtnL2irBFRzr+RiDDOtPojUDoAr2S6l+FahwYGog6HlHASZ6fbftLF62YKpgPSTaDu7Gw
	 teejXmMISPOSB/ckGIrPmQioy7JPslGOj01gz+y00xhI8zMzeBT/+OtFfbvA2H9snQ79A
	 lNTwPcWjnfopQ9V8Fbw0CN7gmNNisIRmFRlDxO0YfiOaFxpe4ctuW6k1oNf1Q1bnprg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=nrjzmQ7DDHOam+I7aJ/oyikdsupTrHiY8Fbw+2HKl7M=;
	b=hAKFONW4EjQgY+Gu1AHWXqrHrASr53LAY0qiVZQHlxi1MzNjDtvYAXENXkXdPHy025pI
	 qSnism4fICNk/IY9exOHg3eA02SQRXGpz9Ce7OtT6wXCnzKvrXfHAVgWxt24JE+qIikn0
	 WLZMF9qAiyBUt4nJpZI+cwMOYb6FtNF2MSPa9UF2D0YumnVd0Pj5QlssYA8JoYBgHFTG6
	 bTIuQfel6pJybohSEpn8aMnm3w6JXoNNdCZx/XXNzGJstxW9otL1v7RUmnUy591dUqXX7
	 V2gcelsQ8yo7D/26oYCvHL0+wEo9hUTfchCJQkD2aDwgbXAuErMvYQlXRqW/V1gcTkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eFSlUgYM;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C9E606A697
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96C9E606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eFSlUgYM
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso2384352a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797661289; x=1798266089; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nrjzmQ7DDHOam+I7aJ/oyikdsupTrHiY8Fbw+2HKl7M=;
        b=eFSlUgYMKhmdF4FmdQ8ewA/vc+EcSrEKzBUrqozVlEULDGBfky8P3H1YWcS6mFv8uc
         Qv168L8ggOSgOrLdhfRcrHN+vS9SiFDHpwiCls7gZi+lHu+49X9UTDbWHIYTG9cspmF5
         1xNOMGbQ3nnjb4R2PUPxwK/j4Nx7QXD+e0IGWb/QzHID3FbCWpO3vQzfZ9fRwr0WjzTe
         IKE/HLPEe7omjzs4mDRrXvPwRSh2ThJ72NrPMqQAkhjsxY71NVIiIaIRq0ZZdm1Kz6a4
         2DeGGU07QZQTFJGdNll9hKYCV5NZ2JBX/ABciP+Gr6FKY+yUac68HN2ik8TMjjNh/mCf
         N+Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661289; x=1798266089;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nrjzmQ7DDHOam+I7aJ/oyikdsupTrHiY8Fbw+2HKl7M=;
        b=g0WJk/ZUj2UtAabPllxOjAwqjbe/mu3S3Xy9/+wacpulQ2BF7nx1Ga01inTeDfpYxT
         qq0M5Y6Bei18ZGR3tRG2m4+ywK9uPnru/to9tmlPUp9yfckKPf18bDWyQNH2vddJtZBb
         C/7vsdT5aJLfrmMagmL1kBLZdyxMNHfAiRR60LkCxx8wWjWCnS6fxh+rH7TDGHOUkQ47
         +h2AbCqGMMc3aNE3SWcT/iXcJio8IqP/bn7KWsPSUUfm9JJPaIAd0KyjP5zJl4W9sHLk
         YHRJcnWCagQBkWQG1B7bahcSp6KCAT/K/RFW0ACJ9oPLZVywOFBVoBI1TuEz464RXQmL
         Q1fg==
X-Forwarded-Encrypted: i=1; AL+hErHpogm292IOj0pkM1DLK5kIAImm8fyUEEfI7aD+DFwm7o4l8X6Kor7kGo7+83QbN/3ePUMNUaZhdOGBcUE=@vger.kernel.org
X-Gm-Message-State: AB4q+uElyLNlppDIjgAUFcHTMU+0+okKSQK/rbTYJilIqAs+xPpD4k8W
	FSNSn+NKHYWHtmiyeGDgFTbZBr/2MiEM2klwPbOTLXthYpnBlddMDpDxh7oIUNS/eyriFIx6nO+
	RIMO4NUhikOICu7lUhw==
X-Received: from pjqz5.prod.google.com ([2002:a17:90a:b105:b0:3b8:1f3f:8e02])
 (user=rdbabiera job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4d86:b0:3a0:7261:d58e with SMTP id 98e67ed59e1d1-3b9b68ffec9mr662898a91.22.1797661288774;
 Fri, 18 Dec 2026 22:21:28 -0800 (PST)
Date: Sat, 19 Dec 2026 06:21:19 +0000
In-Reply-To: <20261219062115.3928958-9-rdbabiera@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261219062115.3928958-9-rdbabiera@google.com>
X-Developer-Key: i=rdbabiera@google.com; a=openpgp; fpr=0B74D21BCA57BD40083A73A0DB00FC8CD80B20A1
X-Developer-Signature: v=1; a=openpgp-sha256; l=1684; i=rdbabiera@google.com;
 h=from:subject; bh=Fe1jALnSYsj9J1GgsQr6wMpgTcXi5eigUsxMRCFtkxA=;
 b=owGbwMvMwCV2m+FPzw1uhYWMp9WSGLLVlGJifgrZLDlZVVHYt1KETcTu8Ae7i8EBjKwC/p+WS
 25581e+o5SFQYyLQVZMkYW75JL0qfC9DhxWxQtg5rAygQxh4OIUgIlM9GFkeFN3M+Vryb4+TUmT
 IKEn0p3/dQ73Pn5We+zdGtcj/yf6H2VkeO4VLHvN3cPj3SUmsaL9oVdf7N/QxLRv8kdD6aob232 esQMA
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219062115.3928958-12-rdbabiera@google.com>
Subject: [PATCH 3/7] usb: dwc3: host: Forward the xhci reset hooks to the glue
From: RD Babiera <rdbabiera@google.com>
To: gregkh@linuxfoundation.org, Thinh.Nguyen@synopsys.com, 
	mathias.nyman@intel.com, vkoul@kernel.org, peter.griffin@linaro.org
Cc: andre.draszik@linaro.org, tudor.ambarus@linaro.org, 
	neil.armstrong@linaro.org, mani@kernel.org, badhri@google.com, 
	linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, RD Babiera <rdbabiera@google.com>
Content-Type: text/plain; charset="UTF-8"

From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

In host mode, xhci resets the controller through USBCMD.HCRST instead
of DCTL.CSFTRST. Forward the xhci-plat reset hooks to the glue soft
reset ops, so the glue sees the same sequence in both modes.

The glue ops run under xhci->lock here. If they take dwc->lock, it
nests inside xhci->lock.

Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Signed-off-by: RD Babiera <rdbabiera@google.com>
---
 drivers/usb/dwc3/host.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
index 8c38b1119198..4c8aad3c8304 100644
--- a/drivers/usb/dwc3/host.c
+++ b/drivers/usb/dwc3/host.c
@@ -86,9 +86,32 @@ static int dwc3_xhci_resume_quirk(struct usb_hcd *hcd)
 	return 0;
 }
 
+static struct dwc3 *dwc3_xhci_plat_to_dwc(struct usb_hcd *hcd)
+{
+	return dev_get_drvdata(hcd->self.controller->parent);
+}
+
+static void dwc3_xhci_plat_reset_prepare(struct usb_hcd *hcd)
+{
+	dwc3_soft_reset_prepare(dwc3_xhci_plat_to_dwc(hcd));
+}
+
+static void dwc3_xhci_plat_reset_asserted(struct usb_hcd *hcd)
+{
+	dwc3_soft_reset_asserted(dwc3_xhci_plat_to_dwc(hcd));
+}
+
+static void dwc3_xhci_plat_reset_done(struct usb_hcd *hcd)
+{
+	dwc3_soft_reset_done(dwc3_xhci_plat_to_dwc(hcd));
+}
+
 static const struct xhci_plat_priv dwc3_xhci_plat_quirk = {
 	.resume_quirk = dwc3_xhci_resume_quirk,
 	.plat_start = dwc3_xhci_plat_start,
+	.reset_prepare = dwc3_xhci_plat_reset_prepare,
+	.reset_asserted = dwc3_xhci_plat_reset_asserted,
+	.reset_done = dwc3_xhci_plat_reset_done,
 };
 
 static void dwc3_host_fill_xhci_irq_res(struct dwc3 *dwc,
-- 
2.98.0.rc1.299.g237ac43ce3-goog

