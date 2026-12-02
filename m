Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184738;
	b=R+ADC6yamOJALiRLhOPaZFEdPIJ5MSxGA0zwt463O8KAX8w1v9TllXW4HxjP3xeT4WyL
	 VBzglqUdTYJjNANBN5v8OaIZaJaMTOc2M5iypNe1Yd3SAdxsLI1vBcIp8C8i+LoJYGpgt
	 /tJXLEavdAOrwUcJOZBTE0FDCjHw1HoKvQgYV8hzCjc4K8B3U4jpokZbbOmoC8ToOLUD2
	 hrSM3AZ8TME6iJlSnAKUL+ENZGaYo0TXCIi8DlWYxPXz/sAXAtHdpIGqtO3UYhmrPnBIF
	 Aj6lMNfsEGlL+1SbHo3av08FygoLS1byRd+tEj/eFQmJH8mcuOuuMKl0FSLPnJEy25A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q0GFK8rfIXU+o1PHKrJs4lLxyXSU0gluSM+vM82gl00=;
	b=s8v/61ZNtstdnHRWNHfJpGPFmIxZR9fg2fRtnKJ5mzuP2LJzupGrpcRWavSJTHP8NyJS
	 yHIZxM68+DpnqPc7Nf4x4vCgitr/bMWwNphQri/7DJCw06KGoeoNzhipuom90/4R87lmv
	 MPel9kLzXtuwHgAzB8VuW/fMxyhDHpj8GGlBu8CI0vcyJLciLO8BgrcZ9fjN+8mWM8Vmn
	 biflNmWNuxHf3U0Kq0hMwRh8JJxBB74XoAhriw2ApvygxP94F0+Yio59dkumGZqK8c6Nb
	 rihv1GmwU5f7tLhFj0DupNdGX/U8doVU32PA9Hocpvx6X/6klGCB/tuI2O5141RB8tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trailofbits.com;
	spf=pass smtp.mailfrom=trailofbits.com;
	dkim=pass header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=XEUR4gIU;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8942606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 04:12:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8942606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=XEUR4gIU
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-170135e43c7so6146797c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 20:12:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796184737; x=1796789537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q0GFK8rfIXU+o1PHKrJs4lLxyXSU0gluSM+vM82gl00=;
        b=XEUR4gIUmvlX/hL7gTZwqb2z4+Cxk0Ose/50lV4f7C4Jp5CnCzewsQHSCRWElbg7wb
         GbWE7b73iUadBYXvmPkqyED8LoiV8VE8gl2ZXVGWBQkU+haF0OSEkR4Ya3loBWGRb6Jd
         XQa7xBz981s34k7sk3zHAT358mR0RN4X4JYRQxfwrUEGkX09wO0ySR/jBZzy0KNK3Sry
         HU5Wb+vgulVpJpFDy6T9A/OizdYMdeY/ELSXDOfabYwy0/j2JThymyQLWDH7GA1NOQT+
         mjYG+oL2TnVbGQqcB4yjXu9ajka5vtFRHi5QMDJ3ELAIrsN58XNvZ3huULE1VmS/5x+y
         1LYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184737; x=1796789537;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q0GFK8rfIXU+o1PHKrJs4lLxyXSU0gluSM+vM82gl00=;
        b=qeOmQuz4dYm3LbrvVZOn8vJTwsAcCqIok4EgV3SmuxZpqkYS+Fq2YIxP53Jvh+TJA2
         XZJMcd98PkU8QJWOJ22nHkBTBV+eW1mvvZek+J9ms+9iZda8qmmncJqG9dVmv6attOTw
         5QNQrFyvFVQjp1TvPwH0O3776cPnwCHL9uvQDgzFc3RR7BOI2r6zujdHmdUqYyy3BzDn
         MdWcutDTSHKQSwElSuVglyReG0Mz19D75GodWB+RaOrj32dpwHyjZcAODYrDXKCHvomP
         GUuN9OW/ymk5jtnkz/4uWw7xhwLDwLd/Wj5ItVYNSXY5oFsaFM/XtSeuo3Z1otDs+H83
         7iYg==
X-Forwarded-Encrypted: i=1; AL+hErH7+3k9fiqDsZtqR3FVxef0SX37sXR0QgaA9xOB/87jUc3nFQqig80LUUD9pfQAUJpynzbXeNxVLCzlxNs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ozsAxynRom43SyDaed6Lcn4qTMqSRFUOYalZZ72Tr6XbENUnH
	Z8/ERcB7Ei8IHrdLa/HYJVm2d7zQvtpmmYsXQ7lpE7fgLh9ykNPpZVkTwo8Ay377RaYkQq7I9Ws
	O9NSN
X-Gm-Gg: AZFdTZdCRxuiclpudD9YwGOMQwFV8UG6hsfu+uhgoyxWJS5JCkL1RfYE+5RGd4iO9z6
	FIL9HbHko3iX+SHbDEPsrMzEJNBgFhovSTiNEEW0RtPh5QXKNw3gc7bY7vY7FjLoxDGBN4vu7SM
	i+KXXgjGXhgTvXE60W2iOM+xQ/cHv6cqjtiGOdDs95eq6EsfXLfDjUNa+pK8x39Znp+W7xKMqk6
	1chv5P7ibjIVTqugr/fC45aDFVo4KKBW6+rkqUpnOsxilb3y+O+9BmzModEO3wOU7EMEj6uogNK
	mfUiKcz1cR0JgEut334VfmF3JmMTZ03B4eoIjwWh7lvtEjZTcOtAi04UvesAGyTuTOjOJoJz7W0
	XZGxXMQhVMNznBi4gqJXI4HJCjtZJfh7TBt8CzRqbwPsYmPYepH8pCr7soce0y01j69zKKVdoVe
	l8GOrdRBW4sALUAK+ReEiS4v084GATuKmRQ7+TM2xMezn+h/ebmU8S3WxGoAUSAg6XNvW4SEJUy
	2ThaJMoydqGtHEvsJXQ+cx+g2g9TKRknQKQWO5A0pA6oOxB7kkR/Skv+Qga6wxEpEZYEAr8Repb
	xHSL5Z+CPoSE7grgnY+iuynGla5oj1P6mq2Y2oJepU35wCzt3/gT5O8XWEtZn0z7s09KMLIK1D4
	mxNFp37qqeCqns8OXp3w7zOTc5c3JMzb22VE/TWWQUUoQlA==
X-Received: by 2002:a05:7022:3b8e:b0:1b5:32d7:7d73 with SMTP id a92af1059eb24-1b5568f3283mr46615718c88.30.1796184736851;
        Tue, 01 Dec 2026 20:12:16 -0800 (PST)
Received: from localhost.localdomain ([2603:8003:6d40:6669:64d9:8f5c:3d5:8f62])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm110752962c88.5.2026.12.01.20.12.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 20:12:16 -0800 (PST)
From: Artem Dinaburg <artem@trailofbits.com>
To: gregkh@linuxfoundation.org,
	stern@rowland.harvard.edu,
	mathias.nyman@intel.com
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] usb: core: reject SG URBs longer than their scatterlist
Date: Tue,  1 Dec 2026 23:12:14 -0500
Message-ID: <20261202041214.97186-1-artem@trailofbits.com>
X-Mailer: git-send-email 2.55.0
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

A bulk or interrupt URB that uses a scatterlist can request more bytes
than the scatterlist covers. usb_sg_init() copies its caller's length
into transfer_buffer_length without comparing it to the scatterlist,
and usb_submit_urb() does not check it either. xhci-hcd queues TRBs
until the requested length is reached; after the final entry it
continues from the last DMA address and length, so the controller
transfers data outside the mapping. A USB device can cause this
mismatch.

Reject such URBs in usb_submit_urb() so that every HCD is covered. The
existing scatter-gather check is skipped when the bus has no SG
constraint, as is the case for xHCI, so sum the entry lengths for every
SG URB and keep the maxpacket check conditional.

Found and fixed with AI assistance.

Suggested-by: Alan Stern <stern@rowland.harvard.edu>
Fixes: 86065c2719a5 ("xhci: don't rely on precalculated value of needed trbs in the enqueue loop")
Cc: stable@vger.kernel.org
Signed-off-by: Artem Dinaburg <artem@trailofbits.com>
---
v2: Move the check from xhci-hcd into usb_submit_urb(), as suggested
by Alan Stern.
v1: https://lore.kernel.org/r/20261201202438.32470.9674.04-xhci-sg-length-patch@trailofbits.com

Tested on mainline 19cc08c1a6a6 in QEMU (q35, KASAN): an emulated
storage device that makes the driver submit an SG URB longer than its
scatterlist now gets -EINVAL from usb_submit_urb(). 1 GiB direct I/O
over usb-storage and UAS on xHCI, usb-storage on EHCI, and xHCI with an
Intel vIOMMU showed no regressions. Built with W=1 on mainline and
usb-next.

 drivers/usb/core/urb.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/core/urb.c b/drivers/usb/core/urb.c
index ae0d61b5081f..2a3b317f2de8 100644
--- a/drivers/usb/core/urb.c
+++ b/drivers/usb/core/urb.c
@@ -493,13 +493,24 @@ int usb_submit_urb(struct urb *urb, gfp_t mem_flags)
 			urb->iso_frame_desc[n].status = -EXDEV;
 			urb->iso_frame_desc[n].actual_length = 0;
 		}
-	} else if (urb->num_sgs && !urb->dev->bus->no_sg_constraint) {
+	} else if (urb->num_sgs) {
 		struct scatterlist *sg;
+		u64 sg_len = 0;
 		int i;
 
-		for_each_sg(urb->sg, sg, urb->num_sgs - 1, i)
+		for_each_sg(urb->sg, sg, urb->num_sgs, i) {
+			sg_len += sg->length;
+
+			/* Some HCDs need whole packets in every entry but the last */
+			if (urb->dev->bus->no_sg_constraint || i == urb->num_sgs - 1)
+				continue;
 			if (sg->length % max)
 				return -EINVAL;
+		}
+
+		/* Don't let the HCD transfer past the end of the scatterlist */
+		if (urb->transfer_buffer_length > sg_len)
+			return -EINVAL;
 	}
 
 	/* the I/O buffer must be mapped/unmapped, except when length=0 */
-- 
2.55.0

