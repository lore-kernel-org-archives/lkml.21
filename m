Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758592;
	b=Y9bc9MyTrOI+uloTYuDt9HXRgSQdZvBWMDBP5dOsYa3WuRjUo5zShz2Mo0xKyBSFhPR/
	 UOhD200ktH7fH2As5qaNNwKJPMUKczjpoWLLfZEI/REJYwgN6GEcPTswjNbQRC9xayGav
	 LejZp2oqV0C9eu3DNnXRdNZuqPg55PqxH/XebQtfxAx2TEN7+CWGnEs3GwZNq0+dvzdIP
	 K3yTcmr2Ar0Fu0W2r+3nf+cJ86SXO2tVASkLtzp23duliG0Oscsz23k1moZ63SuTPDQkC
	 2l4YYW/pBoKgEXPdlUKQB0o9M5/8VXeXZXQEJSpXGK1NSbJbYoiPx/Qsi46T+Wu6+Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vBN8iuddt+4ZhqdDPgoY3OQ1uvfS4G9KU9qCaUPKLcM=;
	b=1XMV541mODhXvTqJlfHVnwwwES7XR/3JZDpaxXu6JFgzJQ/C7pqRXQnqc8h6+wgIWmrh
	 bSTYbfeqYTeMXGqrINAMp0X7hsob3DGIqAWfpkd6ENBqJPIiDuqciDhQsPPIgwutRCmCx
	 trqSI6YhijvBfmPUrjQ10zoIFCX3z2avziUcsr49YtuwVhOfmh+V5GQiaE0pNqttpRgb8
	 4/me2FzeQX9XF9g3TtdyZ/qZlOBXbytvX95psAUHARJQl1I3JoKvbU2xcHhu2APLTsWkY
	 HYraFvpgP9KHYoZf17l4IK6Qw8zNfESLwPATdYr4cPq5DndnglyfEA5ff0nS0VXnP3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c4rintPo;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E65D7606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 19:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E65D7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c4rintPo
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d60183f9so161802c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 11:36:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796758591; x=1797363391; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vBN8iuddt+4ZhqdDPgoY3OQ1uvfS4G9KU9qCaUPKLcM=;
        b=c4rintPo+Ag7KxNOEyMdVxSQ1gfyoDvdsOP0/S0Q4a6lUMMynjyZrWERgHyHeXUj3g
         XlPsXp6MwlL/uRWE7pAmaVHOYUm7233/xfYtoWA0/JF5rbAbwNojYXy77+xtATGwt3wZ
         xQ1gpqlRQWWIRg88yfHS1j72xTP9ilvyJ/fZGZQYubHWj+pGvQCIzXUUSjYW0cl6ile5
         fDQ2YejUMszknOZQfXlX/jwbY4bi4LpGKKqUTxnVUHACbvVzUZKhP+gWckGyF0RMaxf3
         29I5LnQd3JFz8pQjznqJtYq5zO6Xpw4l3zA8M+CVGzSDt48qivR9a+IHjDg2I8ftXyp0
         ftkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758591; x=1797363391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vBN8iuddt+4ZhqdDPgoY3OQ1uvfS4G9KU9qCaUPKLcM=;
        b=1jmqDvjR+pVLUfZy9Ip7Ki6WfjD7wENor86+67Cfl1F/qzjH25EmNNrDXEXkkGiMC5
         lhHXEhjo0TT8hiUK7LKUng6CJPSf9Sq36IVhnKPXrU1OXS28Ikmy0MyQ0qvCAqKK5/dF
         lFaiz3G3ExdNlg1TlPGZW8phic3iH1ZatwsGf2g5bYTIcBbtWLLN3916YvoizH9Nr/3J
         n28AR9ywJ1+bzMRWKSA00RyyhHFmaiCwJOJb90asqnEHFJXj5ALlyGMp/T+6VWXENHnl
         1DiXJ1V69Eo+xkw+53M2ENnTdJSrL38+MosRDVFVjD9l9Q24K13f9bn+iedku2Qyq/dT
         iKlw==
X-Forwarded-Encrypted: i=1; AL+hErEHZ0oBBtqE3ODqj6L28Mdr+i1CKUlJ9TOG98lTbDGVzbYcQMzPdhsK4gwg6pH4qjmeC7iez2SvBHAcp2U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4P1lqUIRfcEX2RqqCgudeGlwQY+jvEAh4EScbs7LACNJVfXeM
	2KriyDkcHQvGYLWAQ8hU8X9bIK9BXPTeW001QP24dUllUehK4OH/gGhH
X-Gm-Gg: AZFdTZevQ4Lep19E7LwymVHb5kQxvXHgrtzqWq++Q/ykRdvVz7Q0fh1PiW14Es5dufa
	jMK+Z+4v5S08iNFNeDdnR5BI69L902qrz1urx9VvSVnzUiLMp3PULxk1QYpz0Dn6PMh0gj+wQd/
	xjEUbu1/fIf3kWDs0OolgtDaGitj5NSmpnKkg15zFibUXPhQ1pwVy4sB2YVvzCgpVtZkYdnjWGQ
	nCFa51D8nWIRlKeecJPlQJqFygmGhfptz4Ewxkol7sTWKJMjKI0keJn/RKoG5Yf+CIL3v5HkAmb
	UJWZZ1NBXn63hjhSlTOfMaZDE8HIOhqfanpc5x4BSE7rUMS4+dkyl0gdGwSGrjmgb1/A3KjAoNl
	sEjy4PE80lMfmPWC4TK7CV1EiV3ZqUubnPmZUlhABSg29Au8dT7m1q8J2KByYmf2Pfl7ZsT5F5G
	CtvqJQSxa3SgcibCCMV1WsvFTv45hCUTpuY4TTn6RWQIKVUkuoS0wb1PEfwSxBXLc62GvdOvkuS
	r78n8XmTS/CGqIjxqnpnxLsjXMdxLl2SzcAddeFSd9pU58RC4RSNQNb6p7PSzqPd+mWtB8PUz20
	cUjjuwmaE7HXja5rKnE=
X-Received: by 2002:a05:7022:b15b:10b0:1b5:514:6a23 with SMTP id a92af1059eb24-1b5fe87ae66mr148845c88.13.1796758590948;
        Tue, 08 Dec 2026 11:36:30 -0800 (PST)
Received: from evangelion-g ([2a09:bac1:36e0:58c0::2a8:1d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6ad149sm493953c88.14.2026.12.08.11.36.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:36:30 -0800 (PST)
From: Ayush Yaduvanshi <ayush37735@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Michal Pecio <michal.pecio@gmail.com>,
	Thomas Winischhofer <thomas@winischhofer.net>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+3bc656a9271e7c8a5c6b@syzkaller.appspotmail.com,
	Ayush Yaduvanshi <ayush37735@gmail.com>
Subject: [PATCH v4 1/2] USB: sisusbvga: stop initialization after first failed request
Date: Wed,  9 Dec 2026 01:05:48 +0530
Message-ID: <20261208193549.463204-2-ayush37735@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208193549.463204-1-ayush37735@gmail.com>
References: <20261208165550.446651-1-ayush37735@gmail.com>
 <20261208193549.463204-1-ayush37735@gmail.com>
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

Stop sisusb_do_init_gfxdevice() immediately after the first failed USB
bridge packet or PCI configuration access. Continuing initialization after
a failed request causes additional synchronous transfers and retries
against an unresponsive device.

Reported-by: syzbot+3bc656a9271e7c8a5c6b@syzkaller.appspotmail.com
Link: https://syzkaller.appspot.com/bug?extid=3bc656a9271e7c8a5c6b
Tested-by: syzbot+3bc656a9271e7c8a5c6b@syzkaller.appspotmail.com
Signed-off-by: Ayush Yaduvanshi <ayush37735@gmail.com>
---
 drivers/usb/misc/sisusbvga/sisusbvga.c | 104 ++++++++++++++++++-------
 1 file changed, 76 insertions(+), 28 deletions(-)

diff --git a/drivers/usb/misc/sisusbvga/sisusbvga.c b/drivers/usb/misc/sisusbvga/sisusbvga.c
index 3e75a7c24828..9e9443b52c27 100644
--- a/drivers/usb/misc/sisusbvga/sisusbvga.c
+++ b/drivers/usb/misc/sisusbvga/sisusbvga.c
@@ -2075,66 +2075,114 @@ static int sisusb_do_init_gfxdevice(struct sisusb_usb_data *sisusb)
 	packet.address = 0x00000324;
 	packet.data    = 0x00000004;
 	ret = sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	if (ret)
+		return ret;
 
 	packet.header  = 0x001f;
 	packet.address = 0x00000364;
 	packet.data    = 0x00000004;
-	ret |= sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	ret = sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	if (ret)
+		return ret;
 
 	packet.header  = 0x001f;
 	packet.address = 0x00000384;
 	packet.data    = 0x00000004;
-	ret |= sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	ret = sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	if (ret)
+		return ret;
 
 	packet.header  = 0x001f;
 	packet.address = 0x00000100;
 	packet.data    = 0x00000700;
-	ret |= sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	ret = sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	if (ret)
+		return ret;
 
 	packet.header  = 0x000f;
 	packet.address = 0x00000004;
-	ret |= sisusb_send_bridge_packet(sisusb, 6, &packet, 0);
+	ret = sisusb_send_bridge_packet(sisusb, 6, &packet, 0);
+	if (ret)
+		return ret;
+
 	packet.data |= 0x17;
-	ret |= sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	ret = sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
+	if (ret)
+		return ret;
 
 	/* Init BAR 0 (VRAM) */
-	ret |= sisusb_read_pci_config(sisusb, 0x10, &tmp32);
-	ret |= sisusb_write_pci_config(sisusb, 0x10, 0xfffffff0);
-	ret |= sisusb_read_pci_config(sisusb, 0x10, &tmp32);
+	ret = sisusb_read_pci_config(sisusb, 0x10, &tmp32);
+	if (ret)
+		return ret;
+
+	ret = sisusb_write_pci_config(sisusb, 0x10, 0xfffffff0);
+	if (ret)
+		return ret;
+
+	ret = sisusb_read_pci_config(sisusb, 0x10, &tmp32);
+	if (ret)
+		return ret;
+
 	tmp32 &= 0x0f;
 	tmp32 |= SISUSB_PCI_MEMBASE;
-	ret |= sisusb_write_pci_config(sisusb, 0x10, tmp32);
+	ret = sisusb_write_pci_config(sisusb, 0x10, tmp32);
+	if (ret)
+		return ret;
 
 	/* Init BAR 1 (MMIO) */
-	ret |= sisusb_read_pci_config(sisusb, 0x14, &tmp32);
-	ret |= sisusb_write_pci_config(sisusb, 0x14, 0xfffffff0);
-	ret |= sisusb_read_pci_config(sisusb, 0x14, &tmp32);
+	ret = sisusb_read_pci_config(sisusb, 0x14, &tmp32);
+	if (ret)
+		return ret;
+
+	ret = sisusb_write_pci_config(sisusb, 0x14, 0xfffffff0);
+	if (ret)
+		return ret;
+
+	ret = sisusb_read_pci_config(sisusb, 0x14, &tmp32);
+	if (ret)
+		return ret;
+
 	tmp32 &= 0x0f;
 	tmp32 |= SISUSB_PCI_MMIOBASE;
-	ret |= sisusb_write_pci_config(sisusb, 0x14, tmp32);
+	ret = sisusb_write_pci_config(sisusb, 0x14, tmp32);
+	if (ret)
+		return ret;
 
 	/* Init BAR 2 (i/o ports) */
-	ret |= sisusb_read_pci_config(sisusb, 0x18, &tmp32);
-	ret |= sisusb_write_pci_config(sisusb, 0x18, 0xfffffff0);
-	ret |= sisusb_read_pci_config(sisusb, 0x18, &tmp32);
+	ret = sisusb_read_pci_config(sisusb, 0x18, &tmp32);
+	if (ret)
+		return ret;
+
+	ret = sisusb_write_pci_config(sisusb, 0x18, 0xfffffff0);
+	if (ret)
+		return ret;
+
+	ret = sisusb_read_pci_config(sisusb, 0x18, &tmp32);
+	if (ret)
+		return ret;
+
 	tmp32 &= 0x0f;
 	tmp32 |= SISUSB_PCI_IOPORTBASE;
-	ret |= sisusb_write_pci_config(sisusb, 0x18, tmp32);
+	ret = sisusb_write_pci_config(sisusb, 0x18, tmp32);
+	if (ret)
+		return ret;
 
 	/* Enable memory and i/o access */
-	ret |= sisusb_read_pci_config(sisusb, 0x04, &tmp32);
+	ret = sisusb_read_pci_config(sisusb, 0x04, &tmp32);
+	if (ret)
+		return ret;
+
 	tmp32 |= 0x3;
-	ret |= sisusb_write_pci_config(sisusb, 0x04, tmp32);
-
-	if (ret == 0) {
-		/* Some further magic */
-		packet.header  = 0x001f;
-		packet.address = 0x00000050;
-		packet.data    = 0x000000ff;
-		ret |= sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
-	}
+	ret = sisusb_write_pci_config(sisusb, 0x04, tmp32);
+	if (ret)
+		return ret;
 
-	return ret;
+	/* Some further magic */
+	packet.header  = 0x001f;
+	packet.address = 0x00000050;
+	packet.data    = 0x000000ff;
+
+	return sisusb_send_bridge_packet(sisusb, 10, &packet, 0);
 }
 
 /* Initialize the graphics device (return 0 on success)
-- 
2.53.0

