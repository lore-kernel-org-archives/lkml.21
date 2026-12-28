Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798433276;
	b=mq+HeXgoAuGDRN64lJbyUQuTx0+xGdnAj09pAMxidJYC9EL/qwkCffIfRWtS0dY9YNvB
	 t/fYP3h/nTNlMQzCIcADS49vvPZZI8eBsemRt89eLlK65z7xnDouVEuRCiHSF0URqljaZ
	 9IGoHcdACK3f98JkVBYEVubvxLXwVTmdIFJ6myGzVTgFK+ESuU+EYKt3gLhr+W83zpmWn
	 3u7R+1QXVFhMttwTrwgqfymNNiRvzzfcsQTBOl0ddVqGDqgkbyS55mg4w4EM3LMlDmwYA
	 D3CtRskolH4e3ptaCpEoQI0qlQXIDYefvz/xMQ5POlwsDSvlMeHhxrI/cwsenp7zBCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798433276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=USflg3bbLPoy+1l3T5g/LItOgbtCGa+cuYZxYzT/z8k=;
	b=u6A2nyIHTRkpfVhpyq+2Hnc0F2lF6WbPukSxYFjbZi6vSnm8kMAN33trHRG48OAO3e1n
	 M/jbX1Nd4fLFOx3ZgIb2XUP+KfDqsJnQFp/a8Pq0IIeUtBU7k1hlrxX0LHEoVPMHDmS+K
	 r8tECW8R+pIhUVZJThAC4h/k5dNkTdA1F4P8FCN6Jovo6vC6pq2eofUzRlDBuD9ImUrwI
	 Z5LYodvaOm0YiiU3ayLUFkk4lolb72GobvO3ik8R+a0i3XWOOPEEqB6yA82g0rPSC+fLw
	 iGt3BoKYmK9SvHBUX7MyBJYljLI6uOkr5pegkL3aS9ln0EO5Z231Ggad9pTObrtSSQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wpv0JILj;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B25F606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B25F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wpv0JILj
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8f2ca837d99so283297b3a.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 20:47:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798433275; x=1799038075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=USflg3bbLPoy+1l3T5g/LItOgbtCGa+cuYZxYzT/z8k=;
        b=wpv0JILjHyD3uFeTkiwnWqX5q4cyoMgZ3DH1Jx8ngloQk7QlDfNp2iE2CWhrHc1kZk
         Ia3JJJIl88n4J1gR1gMrWar1YqaNYfbPFy5DVFQydXNQBUtY/VHwif9RwCmilw3WBMbM
         EvjoD4V6JH2LGBzRK1RBXiQEKr6hiVmBBVoWTokSQ7hVL2hVyzQGFIjG+9Kzsw7z3kwS
         TrrLObdVJgKswehWr3UXoPIm6M7dSYPgaA0Z/z2Jtq6PItjuZOmij3z2TXeetFoaugTe
         Rbb5TuRCoUsFCKq3JZ3x3hYrTdvyRYuxuxLELH9uU94KhBGtfTkOe9/ZWAlobzQWP+cs
         ZK3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798433275; x=1799038075;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=USflg3bbLPoy+1l3T5g/LItOgbtCGa+cuYZxYzT/z8k=;
        b=xERwn3dkiy09QIJS7+2uCuSdX1tptBglP2sj4MQGdOETrMfNfsanLjaS9XZNKSm2Ly
         i3SD/sFUwbyZXrlYM666YChIcfdciZFB26G0Cg1brwVqFFt2f/N5kYgLBq36Ens3Vnpv
         KeB3Fo9voVwyPUo26SCSb8dBHbn5GfxpudIGngahGN6zKozuJ0yhG8RLclp60QwqMYvM
         N8hjGWzVt6B4jLYvtXkdLs9+MU0tRBqt1EvFBrul/s4sa3uK5AnKQLABIeJKSuc9BA7H
         TniI1ix6aJdS8+3vGkGGiH9vz4aC+CM64L44QdMYC+EMI8Pv6nkA+l/Kx0Bb4HHfQz+O
         NnUw==
X-Forwarded-Encrypted: i=1; AL+hErECN86VzvfYM4QHkPes67p4TJ/WYxBwbaoMHxVcBbaO8mIrUR82yToYAmt6dyqI/Es7DSnyul7ntETZBew=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBJ9R1mcc5z7pBbrhksHUW/YTai+FnkratvyPxg0VWuvE4BVnJ
	uKJ7jjjA/4TqT/v1DZzzzqxsiWdVPu8sxDEMJXlGq2/LkG87Wmy/BOcM
X-Gm-Gg: AZFdTZdb1P0fsIhv3Mg4J8vw73jZOcYA0vgQx7fp0DmqVIaYI5mym1K+NHQeQi67Gju
	6tNjYqBXo3sLsLo1Az2lNix9RsVHhhSwazENYc1vWaxx+JMaMgvWvJRIP+I33nS02XpZT4si9IO
	0fuBKfjqQ3xu3zmF8ZTwQqzTVoFIIXynmeqUUGvOQR9XLACUh8D83s1NOkR8PBlKwW5MFtAvtM3
	19oTt4UXulMVa6DDaqD2TV88+CAUD7GdvlFot9TywpMTTK/wMJ+q1BbZgQeSTahN1CqKSnNQlDh
	0SKz+SItCADPh79Jm6LmfENy5tq7NdnF5UVz/q7faDjXEdBIAFkc6EitQpRgu+Ho1/G7MMLdKJ5
	bw6atFMCrLKP8OsvuPUstjwuSstpIgWghJNGhT4Sroxi9RyThV70JVy6HFMHVNQ6Y8nfaXqs0Nl
	1Ry5LLNH4EB/Xd/ii6oFnp4iC3T9v/my+IC8AAt6KZHZoGxrcVH3DD2FS8gljSBmrqy2t15drV6
	WAyRQEc3UebzsaI51AFea3V9LAP+Fvx9NznTLQ+NlCdJU3Rk3QYxtY+w7q+Mnx5xjKSfXTmfGQa
	jQvi28N4xdXaymQPdMoRM2WTdm+p2bCO7i1oR9fS6TZ+rJcJR2QFr3WvoFFw1A0=
X-Received: by 2002:a17:90b:4a46:b0:3ad:ce34:f63c with SMTP id 98e67ed59e1d1-3bbbb48d143mr15928175a91.30.1798433274509;
        Sun, 27 Dec 2026 20:47:54 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb8aesm45672180a91.3.2026.12.27.20.47.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 20:47:54 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: Nicolas Saenz Julienne <nsaenz@kernel.org>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: xhci: zero immediate data buffer before copying payload
Date: Mon, 28 Dec 2026 12:47:47 +0800
Message-ID: <20261228044747.2494494-1-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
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

For small OUT transfers of up to 8 bytes, the xHCI driver can place the
payload directly in the TRB's 64-bit buffer pointer field using
Immediate Data Transfer (IDT).  In xhci_queue_ctrl_tx(), a local
variable holds that 8-byte value:

	u64 addr;

	if (xhci_urb_suitable_for_idt(urb)) {
		memcpy(&addr, urb->transfer_buffer,
		       urb->transfer_buffer_length);
		le64_to_cpus(&addr);
		field |= TRB_IDT;
	}

When transfer_buffer_length is between 1 and 7 bytes, memcpy() fills
only the leading bytes of addr and leaves the remaining upper bytes
uninitialized.  Passing lower_32_bits(addr) and upper_32_bits(addr) to
queue_trb() triggers KMSAN uninit-value reports.  This also leaks up to
7 bytes of kernel stack memory into the DMA ring and TRB tracepoints.

xhci_queue_bulk_tx() has a similar issue when copying into send_addr,
which is initialized from urb->transfer_dma.  Since xhci_map_urb_for_dma()
skips DMA mapping for IDT URBs, a reused URB can carry a stale DMA
address into the unused upper bytes of send_addr and the queued TRB.

Zero addr in xhci_queue_ctrl_tx() and send_addr in xhci_queue_bulk_tx()
before copying the IDT payload so unused upper bytes are always zero.

Fixes: 13b82b746310 ("xhci: Fix immediate data transfer if buffer is already DMA mapped")
Fixes: 33e39350ebd2 ("usb: xhci: add Immediate Data Transfer support")
Cc: stable@vger.kernel.org
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
This patch fixes "KMSAN: uninit-value in xhci_queue_ctrl_tx", which was
found by our modified syzkaller.  The kernel config, kernel console
output, and reproducer are available on Google Drive:
https://drive.google.com/drive/folders/1MVr1AjBZA4N1jBIcqfB95YlB8UGr1NuA?usp=sharing

 drivers/usb/host/xhci-ring.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
index 7ccd89a4b995..2b7f245e9d45 100644
--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -3764,6 +3764,7 @@ int xhci_queue_bulk_tx(struct xhci_hcd *xhci, gfp_t mem_flags,
 			td->end_trb = ring->enqueue;
 			td->end_seg = ring->enq_seg;
 			if (xhci_urb_suitable_for_idt(urb)) {
+				send_addr = 0;
 				memcpy(&send_addr, urb->transfer_buffer,
 				       trb_buff_len);
 				le64_to_cpus(&send_addr);
@@ -3924,6 +3925,7 @@ int xhci_queue_ctrl_tx(struct xhci_hcd *xhci, gfp_t mem_flags,
 		u64 addr;
 
 		if (xhci_urb_suitable_for_idt(urb)) {
+			addr = 0;
 			memcpy(&addr, urb->transfer_buffer,
 			       urb->transfer_buffer_length);
 			le64_to_cpus(&addr);

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.43.0

