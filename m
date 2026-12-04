Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410221;
	b=nM1LE4jypHZ1Mv60cWWaFWyVxpZr5V7beZJOf6wrVr8sdOediwAWW884XBcaI5G/HKkq
	 4mgQLUSoF69U+nqMi5z0Tg4Vco24VDeC+Qg5wZOcl7yRc3QbQl0CjKPnT2XTSfgbJtgkP
	 fwOhsrW6aZ3Wzwzm+5DQfeo4neghJoe/T5GNCtAZRE3aOGcXL0m06YlQD/LdsBgJwZIrH
	 qjqsdDXbAB/YqGNSJD0qgsBoMsKkFQqotkUhlJIeWdxI2sbi7jzK1JTshqdpJ/C5B55OB
	 JPxi5LOHIYTwz/TIjOky8AgpYSRNfNgR8h87sNAjXYkeN/32dweDTCfrRqzECAWvL+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sAQXs2JQrS47cSww86dtKsAvLzW4EGx+plSbMGsrAlY=;
	b=VEQ49aitC8C8gfyCLyiAwWe9fKzTk0VDFkkbvjSPgEjy6w8pjUtzwcTVGyorwayZKCgG
	 JTsVCz4P3jTyEXDD544Atdvc2qbTdeB8r0i+3lkos0dOiBnpsyxaGi2fq3z2FYvrkFk2i
	 TC5qMmS53t1VjKtlMulpjxqCij3AU+EtGP+8MNYjv9tT39WQMDtSyfSb7T4npADpOu3wC
	 x6ZZrAadrEg8dpgqg1uzEszZZ3hQ5CRs0jNfu/6BxCTDbzoVwtBoNv4nBZ34+uu7Xu1G5
	 soz9O9O1Hmp4+MH+RevdKwIVcrHZYHKvrZlOUYZctGd7rlcxua3yF3Qlyz2bj0FarLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F3nf6qEn;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27ABE606A333
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:50:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27ABE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F3nf6qEn
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-170135e43c7so2609015c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:50:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410220; x=1797015020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sAQXs2JQrS47cSww86dtKsAvLzW4EGx+plSbMGsrAlY=;
        b=F3nf6qEnI0dNiCJnnbz2H0Ob450pTnwh1GW9Wv2gM/Yr1qA/WZT90I3sWya5jji7Oy
         LgG4MMLW/C9Ymc6xhko62iuyowYJVCyjbhaj56/64awS3wKDF+SR7KMr2wwFCDG44fOW
         w1hHKgVG3yy42BpIcYdJvJXyPjiZjjFdRpfTKd0CQwph0dyhWxuqgj62/Y8D/SK2p//L
         JNQ2FARFPFzvRWtfA6cuuOfa78G4Mr2WUb/bAaNdpCDMq7vbWG826p6rIFx09vRd0QRF
         UY5Yfv6wu4y7RWf8DZR2aXxzCOdytx2Bl6QcwPobeqaxOcf1qB7FC+RUp9YtBCtHTPxF
         JgsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410220; x=1797015020;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sAQXs2JQrS47cSww86dtKsAvLzW4EGx+plSbMGsrAlY=;
        b=Lt45QaumBOwkMoJux6PCs+oQf0QI56MKgX8meFBWPKI8vtCks5XEnfA7x9OZgUr03x
         bSjRcoYho2C8ckujUKUaTPlFAFDjVLJhhSKvBerTN4z39oQWthNgE3f0XE+fhZuWLkem
         wdDt2vDzKReGzWCgmToY+2bJmrb9qLvWJAt+Ja7BiGS4dfVkXJ4q2fzYFMafhNSCzj1o
         9qD7r/cGNZTM1A6vYowsKW9P33XwIggMFGeqvkmRcqzayl9obQybiLt32p7s307yjRqG
         9soxx6pVNYX/R5Fi8q/vjujEGYHNz8pTIoIHJeFsG7UjeleJ9zxCUoVTDlpAbcSuF3OJ
         wKiQ==
X-Forwarded-Encrypted: i=1; AL+hErE41FVYnagUkwqb61Emml95723W9Q9KHEksd84GtSpTmynMXWH7v86mpuBOGmpRL72rUqaUsZ/x4X4NLws=@vger.kernel.org
X-Gm-Message-State: APuU4Z/G6PkkDzsym2gVIhfPU35JLVxdnXnAFdQDC10O5qaCFkYwFZb2
	y/X23Xeb22BzUFqGm3lNRlduuiyDNnxMOMdDiZaiq/vjOFru2rEGYVJ6
X-Gm-Gg: AZFdTZfACPCRVWISKUA02zpuGLSA15Alln2qi5kE2HV+3MJsg4/bSyK7z2/e151t/jo
	I/Q6ui3yTSY2r78D4mF/nq5+AyHwilXafah0LwQnl2guvz9DvO8vGMh2OR06HF5OCStjjb/9yZJ
	B9HZh/VCS0dX+Ovdl0M0BCwY7VgsZDi+INH6+5JaX6yLlqXUjyQe2rAI9+09PdXt+bUJtNWUzeN
	kgM/OwraasOr5S3jTrs0G2yfBMFThJ68QPfVasf1h6OKUya41i6LNWhMYlywGW+/tYwbO3fwJVe
	hAnb4kfXRf4sLSnXrv/AMOh60Syt61WkeFioVY35OjfVMTb67iATOTm0WTnAtBL09s1FhR+DgYV
	s7bKvYqQFm42RmXR1ALmop7g00FYzrEumFbquopae0bPWAhyAF22lkc7Jci9+zrmuntnYOL5fv6
	7D4dx3RT6TPKW224u8hGfSn0arPEXEbMKEliTSnYJMQEKoX0t6l2oz78U18MrO+OtCo85LVCNse
	4QleNaNCzr9smkqXqTTlmV1fN8V3E4e0qN8Sd7FYLquGJMB2XwOweRGN57yHn403Rn1Us7PDWRw
	kKsruzzTFiiL4ZHaUCWRFmz2QkHM4SenYQoMszT8j6H4tnQ/gKPPFkpvbK6SfewwMH/T
X-Received: by 2002:a05:701b:424e:20b0:1b2:6cba:7f48 with SMTP id a92af1059eb24-1b5d710d5c2mr3082777c88.31.1796410220172;
        Fri, 04 Dec 2026 10:50:20 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm9944981c88.8.2026.12.04.10.50.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:50:19 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-bluetooth@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] Bluetooth: btusb: Use a PM reference during QCA memory dumps
Date: Fri,  4 Dec 2026 10:50:16 -0800
Message-Id: <20261204185017.1687516-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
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

handle_dump_pkt_qca() calls usb_disable_autosuspend() when a QCA memory
dump starts and usb_enable_autosuspend() when it ends. Both change the
autosuspend policy that user space sets through power/control, and
their kernel-doc says that the caller must hold the udev device lock.
handle_dump_pkt_qca() runs in the receive path, from URB completion,
where that lock cannot be taken. The enable at the end is also
unconditional: after a dump, autosuspend is on even if the user set
power/control to "on" or loaded btusb with enable_autosuspend=0.

Keep the device awake with a runtime PM reference on the interface
instead, as the reset path does with BTUSB_RESET: take it with
usb_autopm_get_interface_no_resume() when the dump starts and drop it
with usb_autopm_put_interface_no_suspend() when it ends. Both may be
called in atomic context. A new BTUSB_DUMP_AWAKE flag makes sure that
the reference is taken only once, and btusb_disconnect() drops it if a
dump never completed, since the USB core does not reset the usage count
of an unbound interface.

The missing lock was found by a static check that turns the locking rule
in a function's comment into a Clang context-analysis requirement on its
callers.

Fixes: 20981ce2d5a5 ("Bluetooth: btusb: Add WCN6855 devcoredump support")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by a compiler-based check, part of research at UCSB SecLab.
    The locking rule stated in the kernel-doc comment of the called function
    was turned into a Clang context-analysis requirement (__must_hold) on that
    function, and Clang 23 with CONFIG_WARN_CONTEXT_ANALYSIS then checked every
    caller. An LLM was used only to turn the comment into a machine-readable
    rule; the report itself comes from the compiler. The patch and changelog
    were drafted with Claude Opus 5.5. I reviewed the patch and take
    responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64, clang 23,
    allmodconfig). Not runtime-tested; I do not have this hardware, and I
    have not observed the race myself.

 drivers/bluetooth/btusb_main.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 95398e2ca098..468415530e3e 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -1016,6 +1016,7 @@ struct btqca_data {
 #define BTUSB_HW_SSR_ACTIVE	17
 #define BTUSB_WAKEUP_BROKEN	18
 #define BTUSB_RESET		19
+#define BTUSB_DUMP_AWAKE	20
 
 #define BTUSB_PROTO_LEGACY	0x00
 #define BTUSB_PROTO_H4		0x01
@@ -3412,7 +3413,6 @@ static int handle_dump_pkt_qca(struct hci_dev *hdev, struct sk_buff *skb)
 	struct btusb_data *btdata = hci_get_drvdata(hdev);
 	struct btqca_data *btqca_data = hci_get_priv(hdev);
 	struct qca_dump_info *qca_dump_ptr = &btqca_data->qca_dump;
-	struct usb_device *udev = btdata->udev;
 
 	pkt_type = hci_skb_pkt_type(skb);
 	skip = sizeof(struct hci_event_hdr);
@@ -3444,7 +3444,12 @@ static int handle_dump_pkt_qca(struct hci_dev *hdev, struct sk_buff *skb)
 
 		skb_pull(skb, offsetof(struct qca_dump_hdr, data0));
 
-		usb_disable_autosuspend(udev);
+		/* Keep the device awake until the dump is done. This runs in
+		 * URB completion context, so hold a PM reference rather than
+		 * change the autosuspend policy, which needs the device lock.
+		 */
+		if (!test_and_set_bit(BTUSB_DUMP_AWAKE, &btdata->flags))
+			usb_autopm_get_interface_no_resume(btdata->intf);
 		bt_dev_info(hdev, "%s memdump size(%u)\n",
 			    (pkt_type == HCI_ACLDATA_PKT) ? "ACL" : "event",
 			    dump_size);
@@ -3482,8 +3487,8 @@ static int handle_dump_pkt_qca(struct hci_dev *hdev, struct sk_buff *skb)
 	return ret;
 
 out:
-	if (qca_dump_ptr->ram_dump_size)
-		usb_enable_autosuspend(udev);
+	if (test_and_clear_bit(BTUSB_DUMP_AWAKE, &btdata->flags))
+		usb_autopm_put_interface_no_suspend(btdata->intf);
 	qca_dump_ptr->ram_dump_size = 0;
 	qca_dump_ptr->ram_dump_seqno = 0;
 	clear_bit(BTUSB_HW_SSR_ACTIVE, &btdata->flags);
@@ -4893,6 +4898,10 @@ static void btusb_disconnect(struct usb_interface *intf)
 	if (test_and_clear_bit(BTUSB_RESET, &data->flags))
 		usb_autopm_put_interface_no_suspend(data->intf);
 
+	/* Drop the reference of a firmware dump that did not complete */
+	if (test_and_clear_bit(BTUSB_DUMP_AWAKE, &data->flags))
+		usb_autopm_put_interface_no_suspend(data->intf);
+
 	if (intf == data->intf) {
 		if (data->isoc)
 			usb_driver_release_interface(&btusb_driver, data->isoc);
-- 
2.25.1

