Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110721;
	b=DMaYmscZHxzBOHAtY7SA7h4iioth3yvdcktGZY9CzsHrJ39VMDLfN7YVSIZCOoTl1tAd
	 tniCaSdd7+swhVRZUzws4uZlwxCG+LipvZOlu2Zv6EFPdmAZ3fqmnELXGCJrEzCAIbEpD
	 Gdn0ayvymKNLhVUkOLGxsbbmS1dmycNV3eXwzrjI8SE8Lg36cmUQJ2wPR95LySKAbyywl
	 x8W5iA/bCQTHA1CTHstcRRWOo89CK9spVDB9gXwRG20hXhN6C3aUkpx7oQeQSa2S10GR0
	 Wloqhmpj4FeZI66B4Wu7eUNDoa3GhS/x32OmRMHTs0DdnpPznecYhYohLtrphpsTw6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110721;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ip4YglpAcUMtW1ipGdOrBT8o8fvpuKs1iKp0SiGAySg=;
	b=uj12LM6PH43uTrnYCtecsXAbvPDIXo3XoAqDDZd+U7tgskZBidpk9hrZ/2Cn0qPa++Jo
	 4EFqxo8/7CthTQ4niW3IeZRTqV5ZtPirCNIfJ53iCB6au1pXi8SqOPsk+ZIUcncdWxLnx
	 3EmyUY6BLM3cPUyy9muU/9nfzy+Gw4xHDUIF5Hv/bmVG71OJ//BXP3f7t5KoFy23nNml9
	 1H1KYBgfpSNAk+Mv8ET7RH4QghYSiayafmQhCWVKwyI5O5qTuLb5H6aoXCM3zMJhmVGbU
	 5AXluuiUwGGSlVa7BRe2OXOCFJqC/Wan6ZBtwZZrI/B1KZtEiSwz+Iu4qyNHmXtHHUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Nj/zQwYb";
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE671606A327
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE671606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nj/zQwYb
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb72b6e1b2so1011115e9.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 13:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797110719; x=1797715519; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ip4YglpAcUMtW1ipGdOrBT8o8fvpuKs1iKp0SiGAySg=;
        b=Nj/zQwYbwEwcLW9czM3I24wwfvtBqtVwdJ8csGvXbCB2ofPXK3Xl05f9I+V/nXHdLx
         0GUQoE1iHzjlkBhLViyk12OCdBgBGTA+dRIHxRzhURZEbGiu7d5S6YOUilPyXJ+Vz78K
         g/UanpOQFXKS0ErfBcVc9699x03S4H3LgVJaS9ZuJ0QWQDOgLCBNY57tjwjj0vsE/4N5
         BxqKxx4mo2IYXsGAf0T6sGYKoJbw0mclzN0gfS4RFjRurF2dm/rmmm56bfVsZGl7sdNy
         +aYsOLCGsdvwBDez95RWTcrWXF4mhmwi2DL+4c8ktcgo7BJfXTL480xAxmRjrh7hkJOl
         UEGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797110719; x=1797715519;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ip4YglpAcUMtW1ipGdOrBT8o8fvpuKs1iKp0SiGAySg=;
        b=T8HdxYxent8+BOaWJTY5XUQrwuDR5MFynW/dffsE/xKcXa5NAjPON8xAX+b00bIW4y
         gul43Rowg8tW9daa+kJMrMRhvyJLMXjp2bap0yR/zEzHt5Xa957SRLtjJsN2erP2o+G8
         w2mwByxjN/ms0iyFI2nyGoJ8arEIII85sUVvORTzaEGCAU9/sRxpJuPri57U3ChD0bHe
         o2ntMiWtObUDjyRhjGjvLyg43+67wrdF+sBx/gL/m4ZshnDcs36iXJXCPFJQgzSkKrkV
         F0u1Ppy4RYOUqEyQsEFplES/nD3KGk241LeXKRe/Oq2jdHgCWLsy+mRdzHT1YEilZix4
         RoRw==
X-Forwarded-Encrypted: i=1; AL+hErFoMIJlQ0Iohlv7ZGltnKoW0QBGFRXnN4Tk07yUSRaXShqb1ed6PWqmfpp2RjDDhlwsSEq6V/7D6QEb0Lo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+vOW6mePwGv5NXQngLTyLNpNTXm8vAclz3mJLzIZAfNiBBcIut
	CIP9JAn7rnruIO/vAI/0v20Bt7JrM1yqNm2wkdF1OBg6v9CMut/xPimh
X-Gm-Gg: AZFdTZfp5NRLJwt8rhf1zguqcBWwC21yz2TpNer9nR7q0KenSuycpNhge5eezf0ym/D
	C3JrSpbp7rvCXTPBkYLp3tQDQkIHgTgIhDAhaZE3M4cWDVcfcYXlrcKsDkwa78H7EXoQK5s3tI/
	9SDkEupwdM/KNdL/auOyKruzfwzR/7INvb56zHn9gHNKgksJUYHWPs7bg4h83NW31bZFAEL6X7y
	17ibs9pmhHo9f534uT3Qn4ADQ7yQQ5lRu0mJfEBuDDkdFoH3BoRkCUrc3eCHwWK8kBCYgWnElu8
	/7RbaVmpdG93VkeELQf5UocIDXhppRwZeotKxnM3jW68YGAZmAEztO84p70+TcHjjhGByFhNKBE
	imh4vpleH4hm3VV6mg4WTpz8GmApGbeAmgm5wyDpzwVQ+LrvOJ4hpy6Qom+OubPrx7KeB+wiPlM
	4+hxbpuMH4+rVl5b4ZmxSDFbW/XYGC70uT0Qu6Wdw2zqKqSsUmyhydvFzrazFLWqKYovf7OrK/A
	Lu4sm/aqZTHwLnXXRQCKAvEKZPSa6DPsKqmli9fEBvAXVb3xjB4eoDd1N+D4dblUtJa/yOUY7Hz
	JnWoJdthFQ9wVWOWpiBwKL8augGr29IdJCrrMc4mMjMaI4bcjw5brfn+byb5eYLM2+MWQ69+k0C
	dpEM=
X-Received: by 2002:a05:600d:8641:20b0:4bc:3a46:f6f2 with SMTP id 5b1f17b1804b1-4bc3a46fa13mr8736825e9.1.1797110719302;
        Sat, 12 Dec 2026 13:25:19 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:a5ee:2a7b:8661:5c57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e6194598efsm733224f8f.7.2026.12.12.13.25.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 13:25:18 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 2/2] nfc: nfcmrvl: test NCI_RUNNING in priv->flags
Date: Sun, 13 Dec 2026 00:25:14 +0300
Message-ID: <20261212212514.38464-3-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261212212514.38464-1-ahmetbilalyazicioglu@gmail.com>
References: <20261212212514.38464-1-ahmetbilalyazicioglu@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nfcmrvl_bulk_complete() and nfcmrvl_resume() test NFCMRVL_NCI_RUNNING
in drv_data->flags. NFCMRVL_NCI_RUNNING is a priv->flags bit, set and
cleared by nfcmrvl_nci_open() and nfcmrvl_nci_close(). In
drv_data->flags, bit 1 is NFCMRVL_USB_BULK_RUNNING, so both checks
really test whether the bulk URBs are running.

The two bits differ when nfcmrvl_submit_bulk_urb() fails in
nfcmrvl_resume(): BULK_RUNNING is cleared, but the NCI device stays
open. On the next resume, the check jumps to done and skips
nfcmrvl_play_deferred(), so TX URBs deferred during suspend stay on the
anchor until the device is closed.

Test the bit in drv_data->priv->flags, as btusb does with HCI_RUNNING
in hdev->flags. nfcmrvl_bulk_complete() now dereferences
drv_data->priv on every completion. This is safe after the previous
patch, which sets drv_data->priv before any bulk URB is submitted.
Probe sets drv_data->priv before usb_set_intfdata(), so
nfcmrvl_resume() always sees it set.

Found by Sashiko while reviewing an earlier nfcmrvl patch. Compile
tested only, with W=1 and sparse.

Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/nfc/nfcmrvl/usb.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index 42e878df0c1d..f847c9943fd9 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -61,7 +61,7 @@ static void nfcmrvl_bulk_complete(struct urb *urb)
 	dev_dbg(&drv_data->udev->dev, "urb %p status %d count %d\n",
 		urb, urb->status, urb->actual_length);
 
-	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->flags))
+	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->priv->flags))
 		return;
 
 	if (!urb->status) {
@@ -408,7 +408,7 @@ static int nfcmrvl_resume(struct usb_interface *intf)
 	if (--drv_data->suspend_count)
 		return 0;
 
-	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->flags))
+	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->priv->flags))
 		goto done;
 
 	if (test_bit(NFCMRVL_USB_BULK_RUNNING, &drv_data->flags)) {
-- 
2.56.0

