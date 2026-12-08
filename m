Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749970;
	b=T2E1c7hbtVjOXi7QG31UrFH37geQ0q0bDeLkQkFO5+WGce0poeHT7GFBtpfrgJo11uPi
	 W8fzvtZVLOS4r0L/v65sgLxQDEXj1M8/aAupvzxpHIoARCrhN8eVw1fd4ifaev5RKSr0y
	 kpkzAhAeC/nyONGGETlZQdHFW6qT5pw1Z+pdn/99wUByTV+aC9Miw+q9WpBoSliTrYl4d
	 bKfg5V63IHRxSil3dQ18qjZJ9cmhaZrJNYLGW4h+VoB3ndtkQhPXDRtHN9krJauk48zMi
	 SUZrZR1LR+smw97Kh0TtzvmyLh/OsIrrl8lQcTbVctpcSs5mDik7GnUcRtFN6jqDd0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=acKqOWrBXr7vOOLssyt11vxPCX6ygr0sNdUlRZVKm7w=;
	b=cBFDVzjVMmDquI+xyAgVAGxjq+vEZfddU6oFcJM4GWSJhSvmKkiaiCPM6V5cJ3X1KL6d
	 V5YejWKWhTQOym5JkIpr7DeLUhCGK1IwWJLpLgAj2mSn0yxV/ZZ8HJssxMJ80SaVVTDG/
	 I6nqLU/8aO9ijB6fsWX8U0VN7WBDzHuxO0A94s07hIOzDuxG458k+d9Bbhxf9Xq1oa6k2
	 7qZxMUlsxn9ZyHsNcFt8u3GkNWBjFktyrrNAKwHv/u4qybFhHsENrNRf3rvrSPdwRh4Cp
	 CWhpiKvGQaX4GeQCW2AOE+ijkEKFgMkkyZKynQ/iPaRCfvMDu+Cm1s6vpgUNkeyUfVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b="jIV/7R57";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6DE606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 17:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E6DE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=jIV/7R57
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a2761c69fbso7363c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 09:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796749968; x=1797354768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=acKqOWrBXr7vOOLssyt11vxPCX6ygr0sNdUlRZVKm7w=;
        b=jIV/7R57XcIUEyjmyAhey6XT97kBCOOTjo0GYq49vDBMf7SPPMN3Z4mJkqHUfV0mjz
         pXr+jFrkaIbr77PUYr1vGlSScSHhvomi7FlfNlDL5of3MHWBL/b2kCJ+SxsVDv+frbY/
         wEZvdPp6lFaxrkn1OvoxSuCCvktvgoNH4VvgA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749968; x=1797354768;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=acKqOWrBXr7vOOLssyt11vxPCX6ygr0sNdUlRZVKm7w=;
        b=Ucf5D/0LBrJwuV7m2coArxjjis+nmbUwtPfl2hdViGr118b8v/v44KJDsLj/R78l3T
         SsyS450Shl9/283BeApR/7hFEnugwqo5AUVeWrF9qMxgk5UETQY3sjf+h4y7sP27TTpP
         lz7yeOXhuWjm8LpTCM6hVrMhjT7l/wSD1fRalVN0a+ATY/ONkPr93S0lF5+l1bO/tKMn
         jd+sMl9IOWPdp2/MbL1LbsCim0mxzfcHPS7A+NFfEzYCau625Bd5tmUxA44EDHub6BVP
         jCJHrfz+KuT3O5CzmRaVcZzWRFzhmLX+cTI6pd98vvPZAMvDO3NGQd8oTENsixC8MnZI
         Jx1Q==
X-Forwarded-Encrypted: i=1; AL+hErHV/2PwXLsPcSAyVQijmMvi13rrGw3xKz+kxI6mscdDNRBzPm9ZjKRUiDl/mTnKi46foIysbL14adsKQOc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJ6Pv2xZNG3jUfVVp7W3hTw9Zws48tD5RQrqOyFbA4JGGw4wce
	8eumUwJjshRAfRtrlorhNfamc611++EWVQW3YpqY4yCZwKh8FkD4WPvVTJR0FSy2bog8HtnAUhN
	8mIbnZln+VA==
X-Gm-Gg: AZFdTZewoLFagHmeTHQfZ/Rw2llpOwG9w1ELlkC8RFixEZ2TSwUc0Dx1cRpkSd8ycJi
	X+n+IZyhcNHzWfGZTGlVBlMptc6A0yNFdS4Cy3tTx0tD8C1ezlSHJ9YyFZqgjxsVzcMeVgyQCC+
	HTZj0EmIFbP8JqsX9OHiiDuqkebPDEtKolzMQ3Xp2UyDUkSREIIT7mIp0nFvduX1kfzk6e/mXzv
	YlPM874cf3gPSGymc3Mp1pt2mHYyrbNMpnssiX7yk3/8iA6ngQWhhPsQjnZ4FvDYk4bKwwkrHFQ
	KofmhXlt8bHGpP72bKEjzj4RVXH3BIOLJt5S8owYRcoNOmJpQvmqmjI1SfFuHgClDoGFwBoVnbc
	zN6IL2TZEEmQqqfbRhrs3VsDLTepug2NRHy7ZiG97QK8FT0WMsRijoEiATjSHIygNGc+5vx1Fm5
	yinUBjqoWKBXv24ACbrgt74DCEfOS8GHOmmgpnB7umsl5/eZdWB+pMtzv9HG2ZzWb4HIM48gxre
	1KMXCGgfEtt0ULb9ELlxy7u4V3wSEcj8b0iCMAk3WgNuKQmNz0chp3aJhOqA4vWqkucpxxA4FvP
	YkaeQrr2uMR/ahLdzNUwdlCMaSpa4IDqLMKg65Z/fVExnDJNTWCpIyKqwMYmLHTWbJMujBU43UU
	egmvsJuDkfk4tT/osV8wYY4mu9wdQ7lf1twvpqklgQmKGf4bGlsGZCfIzIFmcR4/x
X-Received: by 2002:a05:7300:fe49:b0:387:4975:eb1a with SMTP id 5a478bee46e88-389bc542b1fmr106863eec.29.1796749968091;
        Tue, 08 Dec 2026 09:12:48 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm50711694eec.29.2026.12.08.09.12.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:12:47 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Valentina Manea <valentina.manea.m@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: Hongren Zheng <i@zenithal.me>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] usbip: reject a negative actual_length in RET_SUBMIT
Date: Tue,  8 Dec 2026 22:42:42 +0530
Message-Id: <20261208171242.443879-1-piyus@iiitd.ac.in>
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

usbip_pack_ret_submit() copies actual_length from the server's
RET_SUBMIT into the URB.  usbip_recv_xbuff() rejects a value larger
than transfer_buffer_length, but a negative one takes the "no need to
recv xbuff" return, so vhci_recv_ret_submit() gives the URB back with
status 0 and that length.  With a server that answers cdc-wdm's
GET_ENCAPSULATED_RESPONSE with actual_length -16:

  BUG: KASAN: out-of-bounds in wdm_in_callback+0x302/0x560
  Read of size 18446744073709551600 at addr ffff88802709e800
   wdm_in_callback (drivers/usb/class/cdc-wdm.c:227)
   __usb_hcd_giveback_urb (drivers/usb/core/hcd.c:1657)
   usb_hcd_giveback_urb (drivers/usb/core/hcd.c:1741)
   vhci_recv_ret_submit (drivers/usb/usbip/vhci_rx.c:108)
   vhci_rx_loop (drivers/usb/usbip/vhci_rx.c:266)

usbfs uses the length as well.  With usbfs_snoop set, snoop_urb_data()
dumps past the buffer.  usbfs splits a 16448-byte bulk URB on vhci_hcd
into a 16384- and a 64-byte buffer, and USBDEVFS_REAPURB then copies
16384 bytes from the 64-byte one to user space.

Reject a negative actual_length like a too large one: the URB then
completes with -EPROTO and no data, and the connection is shut down.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 05a1f28e879e ("Staging: USB/IP: add common functions needed")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN on d70570cf8003 (usbip_common.c and vhci_rx.c are the
same in origin/master and next-20261204), with a usbip server in user
space attached to vhci_hcd over a socketpair.  Before: 16 of 16 negative
lengths given back to cdc-wdm or usbfs; after: 0 of 16, each URB fails
with -EPROTO and actual_length 0.  Positive lengths and too large ones
behave the same on both kernels.  Reproducer available on request.

 drivers/usb/usbip/usbip_common.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/usbip/usbip_common.c b/drivers/usb/usbip/usbip_common.c
index 100f8920624b..24597b374e04 100644
--- a/drivers/usb/usbip/usbip_common.c
+++ b/drivers/usb/usbip/usbip_common.c
@@ -847,6 +847,8 @@ int usbip_recv_xbuff(struct usbip_device *ud, struct urb *urb)
 			return 0;
 
 		size = urb->actual_length;
+		if (size < 0)
+			goto error;
 	}
 
 	/* no need to recv xbuff */
-- 
2.34.1

