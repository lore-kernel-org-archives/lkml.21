Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752465;
	b=vbIsPDtsnLPjiaBCPoaOzOc8wS0jaPTJh/O3hGTk1p8JH/yYeS1I6NinOi8hcZvsP9yq
	 p7ZnH/3haC5v2ZjOGYy3bq1us1LVGsJmumASMtb6/s8YHHiCzzOKzmQl2Pw/Zfsfmof8m
	 XIxCONLU3FEhcYxhVut5PHSkfefSqFKd3/Oo0z9KfefDAMd59OA1W2tORJcjfxMPApDEg
	 N/V5h4ORo7O6w5QhvrTc7T5jbAa+jnVn6c3IBIRMPN1KC9Q49SV0w1ry50sTuP5jGSc6p
	 coC6EFTpZBTagmCBTqJ60GAlADwLbxRYDFhnjWxc/UyUf5sUTebYOuI6WUaNkLT++ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RO1GZtB82zOnFY3YLhT26ZGZB0/mc5JyXzmjnSQc77c=;
	b=I1L0q+FYrYPx7INDgkIeMlphaBZsiQ4xFflCrLdjaW3eJClEJi59xAqlCKEs1fHoej2A
	 L3ktN4Q+lMb0VHFP7fs6/DU5uO4uP0CxCXdtRfVzNrtpwPACg+mXqx8NxKIZ95ngbdj2P
	 Z6X7rsvdcHrGd+qR+jzvDzStpW68hCBidL+iu7jBImJyT3iWV8XPeBe8PNDEpk5k2jm27
	 AZIW4EvX23ggYAkwc+iulAoz+TH+a8aAuL50/LjcbNgOsOshsB6JF2puBPWQnQFKtqRby
	 S1N3dUsFhMSfGXnpTM2DHIv9TkhzD3vCBWyX+f7Mpu5vCb8MikCd0SM6TUEKPNwq39A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=F6iOwEBJ;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F534606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:54:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F534606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=F6iOwEBJ
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-385c497bf94so5445119eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:54:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796752463; x=1797357263; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RO1GZtB82zOnFY3YLhT26ZGZB0/mc5JyXzmjnSQc77c=;
        b=F6iOwEBJ9jQ4RrBlhLHmscEoWp8AtuGgPRMDJkb7Sw74GT7rHxEUKadwaaiy0zK7J8
         Er1DEDQEqRCjJ8gm3jKc0f9d6+AvtKOOBx4jXrMQD6gVGHAQ1Fq+Z6CXMJITKXC62heh
         e/hneGEZFp3SOYF7FQmCL3muuqFuXbQryHxL0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752463; x=1797357263;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RO1GZtB82zOnFY3YLhT26ZGZB0/mc5JyXzmjnSQc77c=;
        b=l/wvqmevkLeYgLSdyMLhL3yvTqVLdsuWXsm3oQ1y4/jJDAQWK57OjZU1qOGnZWkJ7X
         CcaosiRHOlX2aeejfmHILdSjeuY8wwGiQ5xXPMvPxh8xWoeI/pHMlsZBn6KorUDHqTxg
         ureNjxXzx3h9tZGhx9wq8sxRV7m+I+QWO9ToPuq5UrBlTTSnMrHvbrV78NvZyBHDE/3X
         ceEOkjH+qersCMk/uXvBSfF8fbJCM1ueUVfvZWprpE6v5F1UTAk9oJJ/hdS4C55qj7NJ
         BuwwePA6GJiHRD0dTcUCf2WuMg3pUfcG/5AaaLSs6yMqWtLEqKA5AKUDHSB/kDNS/Rqv
         W2YQ==
X-Forwarded-Encrypted: i=1; AL+hErHOu3dUf7xaAz98+toJDv0OBD/gSNZuRNubuWaDfY9b+ZRCiVF/xyw4f1O4W/CTtIKHn6V/y82AFXNsdZ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAuJ5F08wngDanDR7OubGaw23AKKleWW6AmNMZSdNSpz0UvVh4
	gkFPjKdx84lRH68Z+es9jxDikNPYUzMHEHhdtW3xD0XY774VpXrJABXzqMM7H7VHrpU=
X-Gm-Gg: AZFdTZdfNK3+B22uUwRoEtE24ja3SHawkUNwqXBgxz7J2gNiZM3aCBpvT18FnIiHnsz
	jKL3QTF/nK2G7l9lhYpwmwRTixYjLlqlUXpeWBHMATt4D8yZfFG43gLlR+KGA2UQmhKWTcxycU3
	howOf+cvB0jYNbTiKi5OL8K84Sqvq9uTUQxAr2j3zomZEY7JzYt9JzlTLGL+UQbp3WGmzCMOD7W
	8j4c12quaI31J+tUKlzjZOQUD8smvKwMlpp64STlAHM2Sq7qvMtLoUjP4lB3bQhIVB66DT29FDQ
	nIcV8aXaBIPrM/YL1YQMIMaUaGXe1VOpgCdskvjVRu39mS37H28g3la0mqNMwHuStRU6E2o40HV
	XsAr4lt27nZ/sx/HnhLq2JzNSj/OXMX82M1JeSNVW5JJaYmLjfEHg2lfSq5y29tybzaHfAl/5c8
	k0AOwDrPYcDJTabmUAfE4puIOgmR3aAgZ9R4BrywwxfEphLR7MZkASlDIQJLXcpoKPp4iFnO8n3
	F8YXb3mbbSYPEtIL+t+JergaSO8DZEMSpyLdpgLNR3QpzUQ7L3sDomVbjebOiwoom/UzxRLt9R3
	bxdfjgZ7KoQ4pOWPQ6JZaqe0IVIoUwJcnNc9DS/VZogaK56RG9zUbP1sZlcWU81XK+vwt/fTFDo
	zxB02xJzKjIOyBNZhn70FfALLpLqF792nicrhqxFNnchmuR5fvgM0MhzYFuHhuW4o/TD1+Wbw/6
	mid+mRehINtw==
X-Received: by 2002:a05:693c:2212:10b0:389:b0dd:7f8e with SMTP id 5a478bee46e88-389bc5657e1mr200415eec.32.1796752463307;
        Tue, 08 Dec 2026 09:54:23 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm56938238eec.8.2026.12.08.09.54.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:54:22 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Valentina Manea <valentina.manea.m@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: Hongren Zheng <i@zenithal.me>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH v2] usbip: check actual_length in RET_SUBMIT against the buffer length
Date: Tue,  8 Dec 2026 23:24:17 +0530
Message-Id: <20261208175417.488200-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

usbip_pack_ret_submit() copies the server's actual_length into the URB
for both directions.  usbip_recv_xbuff() checks it only for an IN URB
with a positive length: an OUT URB returns before any check, and a
negative length takes the "no need to recv xbuff" return.  Either way
vhci_recv_ret_submit() gives the URB back with status 0 and that
length.  With a server that answers cdc-wdm's GET_ENCAPSULATED_RESPONSE
with actual_length -16:

  BUG: KASAN: out-of-bounds in wdm_in_callback+0x302/0x560
  Read of size 18446744073709551600 at addr ffff88802709e800
   wdm_in_callback (drivers/usb/class/cdc-wdm.c:227)
   __usb_hcd_giveback_urb (drivers/usb/core/hcd.c:1657)
   usb_hcd_giveback_urb (drivers/usb/core/hcd.c:1741)
   vhci_recv_ret_submit (drivers/usb/usbip/vhci_rx.c:108)
   vhci_rx_loop (drivers/usb/usbip/vhci_rx.c:266)

usbfs copies 16 KB of kernel heap to user space with such a length on a
split bulk IN URB.  By the code, cdc-wdm's memmove writes past its
buffer until it faults, and sisusb moves its write pointer back by a
negative OUT length and sends what lies before its buffer.  Any usbip
server a client has attached a device from can do this, or anyone who
can tamper with the connection.

Check actual_length against transfer_buffer_length for every URB the
server answers, before the direction test, and clear it on the iso error
path as well: the URB completes with -EPROTO and no data, and the
connection is shut down.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 05a1f28e879e ("Staging: USB/IP: add common functions needed")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
v2: check actual_length against the buffer length for OUT URBs too,
before the direction test, and clear it on the iso error path (Sashiko
review).  New subject.
v1: https://lore.kernel.org/r/20261208171242.443879-1-piyus@iiitd.ac.in/
Tested with KASAN on d70570cf8003 with a usbip server on a socketpair: a
bulk OUT URB answered with actual_length -16 or 2048 (1024-byte buffer)
completed with status 0 and that length on v1, with -EPROTO and 0 on v2;
v1's IN cases, and normal and short lengths, behave as before.

 drivers/usb/usbip/usbip_common.c | 4 ++++
 drivers/usb/usbip/vhci_rx.c      | 1 +
 2 files changed, 5 insertions(+)

diff --git a/drivers/usb/usbip/usbip_common.c b/drivers/usb/usbip/usbip_common.c
index 100f8920624b..5797cc68d3c8 100644
--- a/drivers/usb/usbip/usbip_common.c
+++ b/drivers/usb/usbip/usbip_common.c
@@ -842,6 +842,10 @@ int usbip_recv_xbuff(struct usbip_device *ud, struct urb *urb)
 
 		size = urb->transfer_buffer_length;
 	} else {
+		/* actual_length comes from the server, for either direction */
+		if (urb->actual_length > urb->transfer_buffer_length)
+			goto error;
+
 		/* the direction of urb must be IN. */
 		if (usb_pipeout(urb->pipe))
 			return 0;
diff --git a/drivers/usb/usbip/vhci_rx.c b/drivers/usb/usbip/vhci_rx.c
index 741107a96466..b7d5ac5b0402 100644
--- a/drivers/usb/usbip/vhci_rx.c
+++ b/drivers/usb/usbip/vhci_rx.c
@@ -86,6 +86,7 @@ static void vhci_recv_ret_submit(struct vhci_device *vdev,
 	/* recv iso_packet_descriptor */
 	if (usbip_recv_iso(ud, urb) < 0) {
 		urb->status = -EPROTO;
+		urb->actual_length = 0;
 		goto error;
 	}
 
-- 
2.34.1

