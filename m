Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057351;
	b=CtjhbXN0LcSo4YNbzqf7WwEjmTHRxxoZaZI1Hpl1jAcy773LZaFzuiQ0KuQ1v+1XsN4Y
	 yI4hYDQe+KEW8Xk8mlbZeczSsfzoCEYUS5gXtWBoIkJ3Up62RxRb91lDVev90coWFyf2z
	 5UpItdDa12z9mB5zgZC8haY5Xlp5EM3ghmfPSqoi1Rq/IQ1AOSV4fVmw+Uz5eJ/bvPhx4
	 r4yq6Ynt2Oz3w69aGjGB1/YO6tgXt1B/J4nRWxVLfhwwFtwzp0Sz5ijGuZIHF8B3YVsie
	 OwJjbo678WavfMOvWkjDwh2fW9ww9FB0TGum7o36CmoJmZl4df2VYssl2ZnFzBGssCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057351;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=RNMXWNmxNuz5T2Ew69NhYfU762eYXtWv+VyA/Iv9al0=;
	b=aMNviPoY7xSoQLCIwK53oNxpwE8bCfvCQ1eJ1ept/9XyEPE/0iRwyd3+ZBZ5elj1cSSM
	 j4UrpewAZqhvOdMnDY/GLqMsgQaS9ubD2AiBsz1uulzBbZMezA7BiHOHskEPyu7whJPtE
	 2kIk3650VoWTe5mC6d47o2y0OMFiOJ+KLo3gYn5Adbu5rzVy3pjEmxbNoSgGmMn+TWQtT
	 z9qYnYDFphPFsfPr4RRjD66/WFjAS6VMVQZukEwO6mgTqBnPrTXXoMPhJzK/9EIRIsYUf
	 hyO5UoFTSBZ3SuF8Kia+8WL85niCFm240+n962vEvKLNmibSPt1yq2MfzT1hjLLKarg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LSdCTfBe;
	arc=none smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0D92606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0D92606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LSdCTfBe
Received: by mail-oo2-f8.google.com with SMTP id 006d021491bc7-71733a926edso1114456eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057350; x=1796662150; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RNMXWNmxNuz5T2Ew69NhYfU762eYXtWv+VyA/Iv9al0=;
        b=LSdCTfBeZHtMKaQ+LJXpRfkg0/33pLjNboFwhjbZ+RJKVt4O3Yo51z+z5EN4RtDkHl
         BWJFnY3iScRvsSW2siH35pVutD59Bnrbl2rHRsZFP/3tpZzLLTryrTtR3UxzvIwQE/AQ
         IySFWP5Db8cKbEibcXDqVD9BR9zopH3/Lfuk4SgEJ871Vm7k3Y63jW87LKWpEXSeEa8e
         al9wEzZfOYCD3nrYViN0p3x4Cu+P4r0hqaNb7cP5odSTed8vigmgMYxxxKiIO/aJJ7gr
         NXKJ6siHtYTzuQnWTlf5NuhKVH19ZxcB9/BMeMsCdgid/w525+kBAcC7BS6YWRatmJOn
         YHhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057350; x=1796662150;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RNMXWNmxNuz5T2Ew69NhYfU762eYXtWv+VyA/Iv9al0=;
        b=kJSnhlT1Q3drcWNxlQq4++crfydpB1Ty6DMt03m4vhO+CQGB2GMv8EeaaDd6Pjhq90
         Ge79Wm7JBWv5USy7SuEpiZXrYtVnQs0cg0BuGgkQfA4BXb+9xcu157/J9dtmxN9nXGhT
         52asOSfqgJVrJYXVTMezNoQ7BDzG67lH4a90+k398w2oNXsYMM5BF4cJyDSbyNJhz6Ey
         52vOmVwijQ7DulSCo5ZZ6koN4t5CnK4zs0q6ewHxw6ffLPbNg4B7YQf1o7LNtjBzIM7n
         RFJ2ReHrRWme24E6W8i1OYHxYjAPWjB0Xu8e7DTvhCNoKSbUTiiKIYpWJZgODAtY0+0D
         kt9Q==
X-Forwarded-Encrypted: i=1; AL+hErFNmhnicEgGGTCW7APu2RmCXgzsupneOIDBgFkKABEuUwYuCqYqbpIOfZTGgBnk1YPtBaUNoc2lkauv1HQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ENztpAaxE4R6zc6d/fonomZ1g+GIuKbc4qoFgqqmdJE0EMYKe
	vRgkPJcaUKTpOrQ3y5z3HFfhnaIMYJlZD+eTyT7ozfLev0Ym1e6xNWuG
X-Gm-Gg: AZFdTZfPyXOo1G5vQ/EJZnIUTNj6iqt4gLA2AvmvlwQK2nf9FxP6kf5evjR1kKJs3q8
	lFu7hxG7ydTPEWwtnd/a7FQwKiBTuooWEuD7mKvF/P70SI/AkXJh9lvcfyOWMHLPkfpdgx6ljdi
	kJ+xKn72Vp2drntCcxHjJagTdJD4HmEJMFklNTLcJT79AGg9Ho1H3kgMMuItcINj+8D6lrrbxCa
	j5PnhXMQ/xOAEEDDgm7P7OlS2T6OjwYQczGfWfN7TTJqpfo30d/zF95V91yM40Z2GjVqXdFSfFe
	eoUZBExDZHj6ssN3ep8U2KHY1uRXFbxXX8zDBsBrPqUViLMK+YJOhp5xyZ6u5Pdgrf09GH4WfnQ
	f4VNwzuz8VACK8axsk+KBBIW2fmUNVt6WHnUuC7VPKGS69SxQbkIfovKsOAAMy2j5DolRPkgjw0
	v+nyxJ5OvUAsPgDUJMbhWZKnSFdilD1WHzDEtgmTq6uPIXyyGWjNLwTbtER+Dbuqaloz9XCtjMr
	sCScne5XboSu9ZWhCpdmIvH0YduP3gdWReBXSHecC9B1fu5YGBMFFqpgqQiEl9temo/SAiOK5nT
	DOsYvgAMLF6QS53a6bVyZ4fABQ5yOm2i+Yd+pQ2/3IskyU+43wIDsE0WaqRV5oQk6SGOL5LnwxL
	IF4HUBewukRaaitH3jiqbICMeKdTTFRaui0BO+jO+
X-Received: by 2002:a05:6820:61a:b0:71b:7bd3:8a77 with SMTP id 006d021491bc7-71b7bd39bc9mr14764508eaf.6.1796057349576;
        Mon, 30 Nov 2026 08:49:09 -0800 (PST)
Received: from [10.10.18.223] (wsip-64-207-253-118.tu.ok.cox.net. [64.207.253.118])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631682200esm23292927a34.2.2026.11.30.08.49.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:49:09 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Mon, 30 Nov 2026 10:48:56 -0600
Subject: [PATCH RESEND] usb: mtu3: keep interrupts disabled in gadget
 completion callbacks
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-usb-mtu3-callbacks-irqs-off-v1-1-b3180defb60c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43NsQ6CMBRA0V9p3swzthBqmBxkddDRMLSlhRcL1
 RaIhvDvJnyB803OXSHZSDZBxVaIdqFEYYSK8YyB6dXYWaQWKgbiKErOhcA5aRymOUejvNfKPBN
 SfCcMzqHk2mktbFs4AxmDV7SOPrv+gFt9r68XaDIGPaUpxO8+Xfhe//IXjhyFlHmudSlPpjh3g
 yJ/MGGAZtu2H4eh7yTOAAAA
X-Change-ID: 20261122-usb-mtu3-callbacks-irqs-off-71bfbb2ed4fc
To: Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Ryan Brue <ryanbrue.dev@gmail.com>
Cc: linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796057348; l=3647;
 i=ryanbrue.dev@gmail.com; s=20260906; h=from:subject:message-id;
 bh=kdZZNPa/7PvZYol4puGrZtk6KiDRyUW9WxXWIjMOf3I=;
 b=hOL8IS14cFqk8bripNJCmIl6ECyB0EJDV1AU7nGi8tkQpo+t3DJCSFghxSE6GTBu0JjyScEWP
 L+oCb5MDS46ClzlPUBb0s0XWFn8Fc0gNcJ5SowEL/VLqsh5i2mngzZd
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=KsUvVaP//v/2q+ZBuacc7cLbsyEYn+AD71Sn28oZWKo=

Commit 625dd9076e35 ("usb: mtu3: don't run gadget completion callbacks
with interrupts disabled") made the threaded mtu3_irq() take mtu->lock
with spin_lock_bh(). mtu3_req_complete() drops the lock with a plain
spin_unlock() around usb_gadget_giveback_request(), so the gadget
function's completion callback now runs with interrupts enabled.

That breaks the gadget API, struct usb_request's @complete "will always
be called with interrupts disabled". u_serial's console relies on it:
gs_console_complete_out() takes cons->lock with spin_lock(), and
gs_console_write() takes the same lock with spin_lock_irqsave() from
printk, which can then interrupt the callback on the same CPU while it
holds the lock.

Keep spin_lock_irqsave() in mtu3_irq() and disable bottom halves around
it instead, as dwc3 does in commit 84918a89d6ef ("usb: dwc3: gadget: Let
the interrupt handler disable bottom halves."). netif_rx() then finds
softirqs disabled and leaves them alone, the completion callbacks run
with interrupts disabled again, and the softirq netif_rx() raises runs
at local_bh_enable(), once the lock is dropped and interrupts are on.

Tested on an MT8173 tablet with PROVE_LOCKING, copying a 21 MB file over
USB ethernet three times per arm: with spin_lock_bh(), all 8,333 completion
callbacks ran with interrupts enabled; with this change, none of about
16,000 did, with no lockdep report and every copy intact.

Fixes: 625dd9076e35 ("usb: mtu3: don't run gadget completion callbacks with interrupts disabled")
Cc: stable@kernel.org
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
Greg, this is a resend of the patch I posted on 2026-11-22 [1], unchanged
apart from the base, which is now v7.4-rc5.

It fixes 625dd9076e35 ("usb: mtu3: don't run gadget completion callbacks
with interrupts disabled"), which is in v7.4-rc5 and tagged for stable.
That commit is v1 of my mtu3 callbacks fix, the one I asked you on
2026-11-03 not to apply: with spin_lock_bh() the gadget completion
callbacks run with interrupts enabled, which the gadget API rules out.
v2 [2] got no reply, so this is v2's change as a fix on top of
625dd9076e35; the resulting mtu3_irq() is the same as v2's.

Could it go in for 7.4, so that stable picks up both together?

My bad for the original error in v1.

[1] https://lore.kernel.org/all/20261122-usb-mtu3-callbacks-irqs-off-v1-1-27733bb678c4@gmail.com/
[2] https://lore.kernel.org/all/20261104-usb-mtu3-gadget-completion-callback-fix-v2-1-2769533a39cb@gmail.com/
---
 drivers/usb/mtu3/mtu3_core.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/mtu3/mtu3_core.c b/drivers/usb/mtu3/mtu3_core.c
index fc274646fcde..f6677f58dd1f 100644
--- a/drivers/usb/mtu3/mtu3_core.c
+++ b/drivers/usb/mtu3/mtu3_core.c
@@ -790,9 +790,11 @@ static irqreturn_t mtu3_u2_common_isr(struct mtu3 *mtu)
 static irqreturn_t mtu3_irq(int irq, void *data)
 {
 	struct mtu3 *mtu = (struct mtu3 *)data;
+	unsigned long flags;
 	u32 level1;
 
-	spin_lock_bh(&mtu->lock);
+	local_bh_disable();
+	spin_lock_irqsave(&mtu->lock, flags);
 
 	/* U3D_LV1ISR is RU */
 	level1 = mtu3_readl(mtu->mac_base, U3D_LV1ISR);
@@ -813,7 +815,8 @@ static irqreturn_t mtu3_irq(int irq, void *data)
 	if (level1 & QMU_INTR)
 		mtu3_qmu_isr(mtu);
 
-	spin_unlock_bh(&mtu->lock);
+	spin_unlock_irqrestore(&mtu->lock, flags);
+	local_bh_enable();
 
 	return IRQ_HANDLED;
 }

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261122-usb-mtu3-callbacks-irqs-off-71bfbb2ed4fc

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>

