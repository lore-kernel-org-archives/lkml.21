Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229152;
	b=y1QjmXbMfHTcvMX4/SYQ68EtNpFEwvIIkwfqtpA9qtY/FE/epHX1oLXccI46ybt8FDrF
	 eYPT+FgDv/0xiFAVtwn8AqRSVbnDZX04Op4wloVsh/g8OTpKdbRdZ/Ubn9qOS96Or3e+e
	 5os7bZkEn+WmDGF5TE30VRMG2eeC2LYQHlnXMZoHo7DYdQop1GKi9IqyGnu4OjITVBK88
	 t7ZXsWgzjI4i0l4DbH/+Scvc5czfWAwcGhcuH0CI6M4lO52ONHB5fF0z7gCpKKlTYCiSR
	 Hmx2jJL440sDSAQRzGdhxe6KCUKjSyezj2BFuszAppGjjBbsh/lIxqVwgfcJhyu0jFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=mmaIM+T/xTscF/sMQCg4ZrLK3lWM9q4hskfwfcXRC+M=;
	b=5Q002W20Htfz/PtXDuR4FdhHFfvaUyNISNbmCOY2oU4FvtATg9lZD4z+pZ/LhQEUC2/K
	 Y5xb1IcU9QhDBZfiXV7PXXg0yRjOX1Q+zkvutVQw5sOoRIIF46tdzJe0g4yE44Qv8zGwK
	 Stj5B6rFsnPZHQyPHXdYkzPMGhla58hn69r2eNrTDunaW9A9qz7i/PwBDnyqYGw1EKLBV
	 bmzHv8aQuqwW8ckGHNzDHfEG8NBL6xOseA18Dr2/o3VDiQy/EllXQqb+gQMvwTIgT50fM
	 wJwa/SF23XnaQcG7dX7zkztuNjAcHRjrhVhoA8r8sz1QbTBl35zhM4gElHQH2tbjrKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xf7L+DK8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E3A8606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E3A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xf7L+DK8
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-92106d5371dso65206d6.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 08:32:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229151; cv=none;
        d=google.com; s=arc-20260327;
        b=lLjoFgxOrJQFZPX88qrPIUh9MLRFbweOQEBmsOnnlekPk9aeUu1XvEUqf2nXnDsyL0
         tiz5CmHdQbg8vFHRDsrduGp/bm8xC4WWebWERNDyxzmVb1Q51ww2/haGeT4SE6Cgb1n5
         ccXhvaqFBguybLqfuuAFCbL03dKXvM3Gq9nmaGmPU50zlfm7p0myTloVglEkNN92Rkw3
         SHyp2p1FJzfYiVJRmpgqKwps8l71BnLBcU5yezXQWN6zM+M8xoKZV7ylnyPITkpTsR0E
         vVJ5N3mXHc0aT9hBwqmUuu4YpXL0s6FFlVVxKVvi7598ISFjaLfcxk/TIcrwQXMyRKHs
         vrAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=mmaIM+T/xTscF/sMQCg4ZrLK3lWM9q4hskfwfcXRC+M=;
        fh=NkcuTF1I5xk4kdd7EFQ2hxBqP7wykeO+Vy0bTcQ6mXk=;
        b=p6jBZkyoCtYqz7kr4k3sArtGAYyFmXTq1Vt6b/QQCCCesnGIqnyERs1mIorc/Wka/w
         A94204ntO3w4npqrB6sFS1f4ASEYmz3z+HA6MpQR2IRUBlv5Er/QQMwzjKpkkkvUiAQf
         f+r+06wbzIarSm+2z/smzUtHQuC0Dyf+u4tJfKKgxf7rHMFAIRKDRb83+rQ4sx33kVDI
         TMtbD5vtJidMWO9evDvuObPyHxED/f3S92da+z4HtmSbXmIx4eQSH/x4VQ/FEbi1hkHk
         azmzzCPoiUyxs2wmnhJFKOP47XWmZIm8x3Sbo3O2wnxLN58knZxOiUhr+YUBpIN7p8WT
         9QWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229151; x=1796833951; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mmaIM+T/xTscF/sMQCg4ZrLK3lWM9q4hskfwfcXRC+M=;
        b=xf7L+DK8vQPeCt0Odz4q7hqdJELaLyGXnLOHiiPhWbgqVam60JG8nPfXGMQVcAY62n
         jbdcya/an3AMC4oQVKjNg6q/dr7TwOiX2s1Jpkp7J5ZL3c0O+qbLdX4D1becrACenm87
         I7dXHnyWMBmQXYQkGsTYdbBaEp32eWcs8y1nG7Z0SxzJP+tsmduO/0QuTggDsGz+kfvk
         V2wbxGGjmdmOYoaP39TL3WuCou7BbUYHLACTsNLzgCR+1xZMdBhTefZCNBLWF4khbu8u
         hp5eo1+jdi5ge+9iU9/NTo9yPXwVJZNYB/YQhWIZyYtnGBXHzJQ6b+db/kw3fqZkhyOF
         BW/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229151; x=1796833951;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mmaIM+T/xTscF/sMQCg4ZrLK3lWM9q4hskfwfcXRC+M=;
        b=YbAdx8Wt/b9S5i7MIPLM8ueAtjdOuKmKTYjItpPxBmhbAXlJViYXE6KTMG0xOdYKzv
         DoB0pGumfXA5RORzr25CgR4/iOS7mpuZ9wGJR1YRs73Swlkot8wbF0kRwV2E5A8buLxl
         wQRAMCV9adWkN7cQsrvU1UOcduixTVFtVsxhwU3hBG1S6hGQgi9qPFRBUOnv1MIZRH66
         urpBwHrclYo9KOd9cqZh+vm5k8fPhHa7f6eZp6Ayv/AnK3dCs3l9lv+HIUEn/IsdrB9y
         1LrRt4kREwOGMR2j8cdzvoT27E/8vYQZSK383KUQIxEcAFxc0ctyepCrVJ+Vg6x31NnH
         Eusg==
X-Forwarded-Encrypted: i=1; AL+hErED5OFcds1Len/mXR8VFfarFQaZ6Aovync+//f5p36HuUGmtpwebTJ2awBBNAN8rq+8Yuld6+x5bAOK82Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z+slo3k9Y0EBq6VkxzbUnFaW+HUS5LE793jvLrYVTG619hSxfvv
	spiI6OES77UK+AyfUngM1eIqcLUKUdPTpYO14+oEFNwvccWP3l+goZlFL50wL/0u973yggQRjpv
	cdXdX+BviBXDz66aiv1FCQ8vPlZKN9Z4=
X-Gm-Gg: AZFdTZdum0hbyBBM+L30j1XbxUXSOmQZlN4atCE6p77PYQMDAhilnOyFCfqb/UWHnzw
	YW0X5mm2uPhKbIlm9fnQFq+FbMsd3phD2CFPxJFFWgVLbbkwdkEGE0sRGIyZ5W5RKNzL/3A8GCk
	x82ty41WnBAPznd+BtWADpySgZCIRcr67fb5coFvPvCr8e2CQ+WfpVqLfUc0iBOVSkMixfaw3P4
	BdHtI1vqwb48RHEmDCX20VVkBCAZBCvwbdg4dJnr3lCfV+uQ1Xz00Q1HpdLrPUjynK0wFIe+OFx
	Dtk/ebcylhSWwG3H3VclmvlM+AX5dyBmOuEIIiRy2YQJGaK2JPSQra1gWf1w/FKyEsGL4rZC2vQ
	2lo32tSeO1bzmy1TrCSBIGajKJxniM/je5Tbr
X-Received: by 2002:a05:6214:519b:b0:921:b17f:a6e4 with SMTP id
 6a1803df08f44-921b17fabeemr178165396d6.15.1796229151328; Wed, 02 Dec 2026
 08:32:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAD858L_rFUTS_63uBFb=HytY+U1DKSVtNTttKqXWSPf0Ba4TRA@mail.gmail.com>
 <CAD858L_iB6zkTXk4czOfen3+PbGc2VjBNHio4y42L0k73vk0Uw@mail.gmail.com>
In-Reply-To: <CAD858L_iB6zkTXk4czOfen3+PbGc2VjBNHio4y42L0k73vk0Uw@mail.gmail.com>
From: matthew Boyle <mcboyle1865@gmail.com>
Date: Wed, 2 Dec 2026 11:32:19 -0500
X-Gm-Features: Aa3M54p3kabXhc9rczgKLzCs_kkJRTINzF78NXlf8KB6AUdgsAJfmIQe6pgVg1g
Message-ID: <CAD858L9Tq__bcFvEUHSTWyA=GQ8nJGq45L1F6vfwtZEEV4+4tg@mail.gmail.com>
Subject: Fwd: [PATCH] usb: xhci: dbc: advance transfer ring dequeue pointer on completion
To: Mathias Nyman <mathias.nyman@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Niklas Neronin <niklas.neronin@linux.intel.com>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Michal Pecio <michal.pecio@gmail.com>
Content-Type: multipart/mixed; boundary="00000000000080350e0661a930e7"

--00000000000080350e0661a930e7
Content-Type: text/plain; charset="UTF-8"

Good Morning,
Commit 7ee645963075 ("usb: xhci: remove legacy 'num_trbs_free'
tracking") removed ring->num_trbs_free and switched
xhci_dbc_queue_bulk_tx() to xhci_num_trbs_free(ring), which computes
free space from ring->enqueue and ring->dequeue.

However, DbC transfer rings never updated ring->dequeue on transfer
completion; previously only ring->num_trbs_free was incremented in
dbc_handle_xfer_event(). As a result, ring->dequeue remains stuck at
the start of the single-segment ring while ring->enqueue advances.
After exactly 254 TRBs (254 * 1024 B = 260,096 B on a 256-TRB segment
with one link TRB and the xhci_num_trbs_free(ring) <= num_trbs guard),
xhci_num_trbs_free() drops to 1 and every subsequent bulk transfer
fails permanently with -EBUSY ("failed to queue trbs").

Add a dbc_inc_deq() helper mirroring xhci_dbc_queue_trb()'s link-TRB
wraparound and call it in dbc_handle_xfer_event() before giving back
completed and stale stalled requests (while dbc->lock is still held,
before completion callbacks can re-queue new TRBs).

Fixes: 7ee645963075 ("usb: xhci: remove legacy 'num_trbs_free' tracking")
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222348
Cc: stable@vger.kernel.org
Signed-off-by: Matthew Boyle <mcboyle1865@gmail.com>
---
(Note: sent via Gmail web; the clean git format-patch file with
preserved tabs is also attached as
0001-usb-xhci-dbc-advance-transfer-ring-dequeue-pointer-o.patch.)

 drivers/usb/host/xhci-dbgcap.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/usb/host/xhci-dbgcap.c b/drivers/usb/host/xhci-dbgcap.c
index 48ee6a4f9..39a501002 100644
--- a/drivers/usb/host/xhci-dbgcap.c
+++ b/drivers/usb/host/xhci-dbgcap.c
@@ -812,6 +812,15 @@ dbc_handle_port_status(struct xhci_dbc *dbc,
union xhci_trb *event)
  writel(portsc & ~DBC_PORTSC_RESET_CHANGE, &dbc->regs->portsc);
 }

+static void dbc_inc_deq(struct xhci_ring *ring)
+{
+ union xhci_trb *next;
+
+ next = ++ring->dequeue;
+ if (TRB_TYPE_LINK_LE32(next->link.control))
+ ring->dequeue = ring->deq_seg->trbs;
+}
+
 static void dbc_handle_xfer_event(struct xhci_dbc *dbc, union xhci_trb *event)
 {
  struct dbc_ep *dep;
@@ -840,6 +849,7 @@ static void dbc_handle_xfer_event(struct xhci_dbc
*dbc, union xhci_trb *event)
  }
  if (r->status == -COMP_STALL_ERROR) {
  dev_warn(dbc->dev, "Give back stale stalled req\n");
+ dbc_inc_deq(ring);
  xhci_dbc_giveback(r, 0);
  }
  }
@@ -904,6 +914,7 @@ static void dbc_handle_xfer_event(struct xhci_dbc
*dbc, union xhci_trb *event)
  break;
  }

+ dbc_inc_deq(ring);
  req->actual = req->length - remain_length;
  xhci_dbc_giveback(req, status);
 }
--
2.53.0

Very respectfully,
Matthew Boyle

--00000000000080350e0661a930e7
Content-Type: application/octet-stream; 
	name="0002-usb-xhci-dbc-increase-request-queue-depth-and-write-.patch"
Content-Disposition: attachment; 
	filename="0002-usb-xhci-dbc-increase-request-queue-depth-and-write-.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mx6cf3qj1>
X-Attachment-Id: f_mx6cf3qj1

RnJvbSA2Nzc5OWMwZDBkOTg4NjhiZDcxMmFlM2FlNTE1YTFkODNkNmQ2ZTRhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBNYXR0aGV3IEJveWxlIDxtY2JveWxlMTg2NUBnbWFpbC5jb20+
CkRhdGU6IFdlZCwgMiBEZWMgMjAyNiAxNTozMjowOSArMDAwMApTdWJqZWN0OiBbUEFUQ0ggdXNi
LW5leHRdIHVzYjogeGhjaTogZGJjOiBpbmNyZWFzZSByZXF1ZXN0IHF1ZXVlIGRlcHRoIGFuZAog
d3JpdGUgYnVmZmVyIHNpemUKClRoZSB4SENJIERiQyB0dHkgZHJpdmVyIGN1cnJlbnRseSBhbGxv
Y2F0ZXMgb25seSBEQkNfUVVFVUVfU0laRSAoMTYpCjEwMjQtYnl0ZSByZXF1ZXN0cyBwZXIgZW5k
cG9pbnQgYW5kIGFuIDggS2lCIFRYIGtmaWZvCihEQkNfV1JJVEVfQlVGX1NJWkUpLiBCZWNhdXNl
IGRiY190dHlfd3JpdGUoKSBlbmZvcmNlcyBwZXItd3JpdGUKYm91bmRhcmllcyB2aWEgcG9ydC0+
dHhfYm91bmRhcnkgYW5kIERiQyBldmVudHMgYXJlIHNlcnZpY2VkIHZpYSBhCnBvbGxlZCB3b3Jr
cXVldWUgKGV2ZW50X3dvcmspLCB0aGVzZSBzbWFsbCBsaW1pdHMgY2FwIGluLWZsaWdodApwaXBl
bGluaW5nIHRvIDggS2lCIG9uIFRYIGFuZCAxNiBLaUIgb24gUlggcGVyIHBvbGwgY3ljbGUsIHNl
dmVyZWx5CnVuZGVydXRpbGl6aW5nIFN1cGVyU3BlZWQgKDUgR2JwcykgYW5kIFN1cGVyU3BlZWRQ
bHVzICgxMCBHYnBzKSBidWxrCmxpbmtzLgoKSW5jcmVhc2UgREJDX1FVRVVFX1NJWkUgZnJvbSAx
NiB0byA2NCBhbmQgREJDX1dSSVRFX0JVRl9TSVpFIGZyb20gODE5Mgp0byA2NTUzNiBzbyB0aGF0
OgotIFRYIGtmaWZvIGNhcGFjaXR5IG1hdGNoZXMgdGhlIGZ1bGwgNjQgKiAxMDI0IEIgcmVxdWVz
dCBwb29sICg2NCBLaUIpLAogIGVsaW1pbmF0aW5nIDggS2lCIHdyaXRlIHN0YWxscyBvbiBidWxr
IHRyYW5zZmVyczsKLSBSWCBhbmQgVFggaGFyZHdhcmUgcGlwZWxpbmluZyBpbmNyZWFzZXMgNHgg
KDE2IEtpQiAtPiA2NCBLaUIgaW4KICBmbGlnaHQgcGVyIGVuZHBvaW50KSB3aGlsZSBzdGF5aW5n
IHdlbGwgd2l0aGluIHRoZSAyNTUtVFJCCiAgc2luZ2xlLXNlZ21lbnQgdHJhbnNmZXIgcmluZyAo
fjI1JSB1dGlsaXphdGlvbik7Ci0gUGVyLXJlcXVlc3QgYnVmZmVyIHNpemUgc3RheXMgYXQgREJD
X01BWF9QQUNLRVQgKDEwMjQgQiksIHByZXNlcnZpbmcKICBVU0IgYnVsayBzaG9ydC1wYWNrZXQg
c2VtYW50aWNzIG9uIFJYIGFuZCB0aGUgc2luZ2xlLVRSQiBETUEgbWFwcGluZwogIGludmFyaWFu
dCAoY291bnRfdHJicygpID09IDEpLgoKTWVtb3J5IG92ZXJoZWFkIHBlciBhY3RpdmUgRGJDIHR0
eSBwb3J0IGluY3JlYXNlcyBieSB+MTUyIEtpQgooOTYgS2lCIGZvciA0OCBhZGRpdGlvbmFsIDEg
S2lCIHJlcXVlc3RzIG9uIGVhY2ggZW5kcG9pbnQgcGx1cyA1NiBLaUIKZm9yIHRoZSBsYXJnZXIg
VFgga2ZpZm8pLgoKU2lnbmVkLW9mZi1ieTogTWF0dGhldyBCb3lsZSA8bWNib3lsZTE4NjVAZ21h
aWwuY29tPgotLS0KIGRyaXZlcnMvdXNiL2hvc3QveGhjaS1kYmdjYXAuaCB8IDQgKystLQogMSBm
aWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQg
YS9kcml2ZXJzL3VzYi9ob3N0L3hoY2ktZGJnY2FwLmggYi9kcml2ZXJzL3VzYi9ob3N0L3hoY2kt
ZGJnY2FwLmgKaW5kZXggNWIxOGVmYjJjLi5hYjdhMmI2YjYgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMv
dXNiL2hvc3QveGhjaS1kYmdjYXAuaAorKysgYi9kcml2ZXJzL3VzYi9ob3N0L3hoY2ktZGJnY2Fw
LmgKQEAgLTEwOCw4ICsxMDgsOCBAQCBzdHJ1Y3QgZGJjX2VwIHsKIAl1bnNpZ25lZCBpbnQJCQlo
YWx0ZWQ6MTsKIH07CiAKLSNkZWZpbmUgREJDX1FVRVVFX1NJWkUJCQkxNgotI2RlZmluZSBEQkNf
V1JJVEVfQlVGX1NJWkUJCTgxOTIKKyNkZWZpbmUgREJDX1FVRVVFX1NJWkUJCQk2NAorI2RlZmlu
ZSBEQkNfV1JJVEVfQlVGX1NJWkUJCTY1NTM2CiAjZGVmaW5lIERCQ19QT0xMX0lOVEVSVkFMX0RF
RkFVTFQJNjQJLyogbWlsbGlzZWNvbmRzICovCiAjZGVmaW5lIERCQ19QT0xMX0lOVEVSVkFMX01B
WAkJNTAwMAkvKiBtaWxsaXNlY29uZHMgKi8KICNkZWZpbmUgREJDX1hGRVJfSU5BQ1RJVklUWV9U
SU1FT1VUCTEwCS8qIG1pbGxpc2Vjb25kcyAqLwotLSAKMi41My4wCgo=
--00000000000080350e0661a930e7
Content-Type: application/octet-stream; 
	name="0001-usb-xhci-dbc-advance-transfer-ring-dequeue-pointer-o.patch"
Content-Disposition: attachment; 
	filename="0001-usb-xhci-dbc-advance-transfer-ring-dequeue-pointer-o.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mx6cf3qg0>
X-Attachment-Id: f_mx6cf3qg0

RnJvbSA4ZjA5M2VkNTViYTgwOWIwM2U2N2I3NmNmZDBiOGU1NTM2MjdlMzQwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBNYXR0aGV3IEJveWxlIDxtY2JveWxlMTg2NUBnbWFpbC5jb20+
CkRhdGU6IFdlZCwgMiBEZWMgMjAyNiAxNTozMDo0MyArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHVz
YjogeGhjaTogZGJjOiBhZHZhbmNlIHRyYW5zZmVyIHJpbmcgZGVxdWV1ZSBwb2ludGVyIG9uCiBj
b21wbGV0aW9uCgpDb21taXQgN2VlNjQ1OTYzMDc1ICgidXNiOiB4aGNpOiByZW1vdmUgbGVnYWN5
ICdudW1fdHJic19mcmVlJwp0cmFja2luZyIpIHJlbW92ZWQgcmluZy0+bnVtX3RyYnNfZnJlZSBh
bmQgc3dpdGNoZWQKeGhjaV9kYmNfcXVldWVfYnVsa190eCgpIHRvIHhoY2lfbnVtX3RyYnNfZnJl
ZShyaW5nKSwgd2hpY2ggY29tcHV0ZXMKZnJlZSBzcGFjZSBmcm9tIHJpbmctPmVucXVldWUgYW5k
IHJpbmctPmRlcXVldWUuCgpIb3dldmVyLCBEYkMgdHJhbnNmZXIgcmluZ3MgbmV2ZXIgdXBkYXRl
ZCByaW5nLT5kZXF1ZXVlIG9uIHRyYW5zZmVyCmNvbXBsZXRpb247IHByZXZpb3VzbHkgb25seSBy
aW5nLT5udW1fdHJic19mcmVlIHdhcyBpbmNyZW1lbnRlZCBpbgpkYmNfaGFuZGxlX3hmZXJfZXZl
bnQoKS4gQXMgYSByZXN1bHQsIHJpbmctPmRlcXVldWUgcmVtYWlucyBzdHVjayBhdAp0aGUgc3Rh
cnQgb2YgdGhlIHNpbmdsZS1zZWdtZW50IHJpbmcgd2hpbGUgcmluZy0+ZW5xdWV1ZSBhZHZhbmNl
cy4KQWZ0ZXIgZXhhY3RseSAyNTQgVFJCcyAoMjU0ICogMTAyNCBCID0gMjYwLDA5NiBCIG9uIGEg
MjU2LVRSQiBzZWdtZW50CndpdGggb25lIGxpbmsgVFJCIGFuZCB0aGUgeGhjaV9udW1fdHJic19m
cmVlKHJpbmcpIDw9IG51bV90cmJzIGd1YXJkKSwKeGhjaV9udW1fdHJic19mcmVlKCkgZHJvcHMg
dG8gMSBhbmQgZXZlcnkgc3Vic2VxdWVudCBidWxrIHRyYW5zZmVyCmZhaWxzIHBlcm1hbmVudGx5
IHdpdGggLUVCVVNZICgiZmFpbGVkIHRvIHF1ZXVlIHRyYnMiKS4KCkFkZCBhIGRiY19pbmNfZGVx
KCkgaGVscGVyIG1pcnJvcmluZyB4aGNpX2RiY19xdWV1ZV90cmIoKSdzIGxpbmstVFJCCndyYXBh
cm91bmQgYW5kIGNhbGwgaXQgaW4gZGJjX2hhbmRsZV94ZmVyX2V2ZW50KCkgYmVmb3JlIGdpdmlu
ZyBiYWNrCmNvbXBsZXRlZCBhbmQgc3RhbGUgc3RhbGxlZCByZXF1ZXN0cyAod2hpbGUgZGJjLT5s
b2NrIGlzIHN0aWxsIGhlbGQsCmJlZm9yZSBjb21wbGV0aW9uIGNhbGxiYWNrcyBjYW4gcmUtcXVl
dWUgbmV3IFRSQnMpLgoKRml4ZXM6IDdlZTY0NTk2MzA3NSAoInVzYjogeGhjaTogcmVtb3ZlIGxl
Z2FjeSAnbnVtX3RyYnNfZnJlZScgdHJhY2tpbmciKQpDbG9zZXM6IGh0dHBzOi8vYnVnemlsbGEu
a2VybmVsLm9yZy9zaG93X2J1Zy5jZ2k/aWQ9MjIyMzQ4CkNjOiBzdGFibGVAdmdlci5rZXJuZWwu
b3JnClNpZ25lZC1vZmYtYnk6IE1hdHRoZXcgQm95bGUgPG1jYm95bGUxODY1QGdtYWlsLmNvbT4K
LS0tCiBkcml2ZXJzL3VzYi9ob3N0L3hoY2ktZGJnY2FwLmMgfCAxMSArKysrKysrKysrKwogMSBm
aWxlIGNoYW5nZWQsIDExIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9kcml2ZXJzL3VzYi9o
b3N0L3hoY2ktZGJnY2FwLmMgYi9kcml2ZXJzL3VzYi9ob3N0L3hoY2ktZGJnY2FwLmMKaW5kZXgg
NDhlZTZhNGY5Li4zOWE1MDEwMDIgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvdXNiL2hvc3QveGhjaS1k
YmdjYXAuYworKysgYi9kcml2ZXJzL3VzYi9ob3N0L3hoY2ktZGJnY2FwLmMKQEAgLTgxMiw2ICs4
MTIsMTUgQEAgZGJjX2hhbmRsZV9wb3J0X3N0YXR1cyhzdHJ1Y3QgeGhjaV9kYmMgKmRiYywgdW5p
b24geGhjaV90cmIgKmV2ZW50KQogCXdyaXRlbChwb3J0c2MgJiB+REJDX1BPUlRTQ19SRVNFVF9D
SEFOR0UsICZkYmMtPnJlZ3MtPnBvcnRzYyk7CiB9CiAKK3N0YXRpYyB2b2lkIGRiY19pbmNfZGVx
KHN0cnVjdCB4aGNpX3JpbmcgKnJpbmcpCit7CisJdW5pb24geGhjaV90cmIgKm5leHQ7CisKKwlu
ZXh0ID0gKytyaW5nLT5kZXF1ZXVlOworCWlmIChUUkJfVFlQRV9MSU5LX0xFMzIobmV4dC0+bGlu
ay5jb250cm9sKSkKKwkJcmluZy0+ZGVxdWV1ZSA9IHJpbmctPmRlcV9zZWctPnRyYnM7Cit9CisK
IHN0YXRpYyB2b2lkIGRiY19oYW5kbGVfeGZlcl9ldmVudChzdHJ1Y3QgeGhjaV9kYmMgKmRiYywg
dW5pb24geGhjaV90cmIgKmV2ZW50KQogewogCXN0cnVjdCBkYmNfZXAJCSpkZXA7CkBAIC04NDAs
NiArODQ5LDcgQEAgc3RhdGljIHZvaWQgZGJjX2hhbmRsZV94ZmVyX2V2ZW50KHN0cnVjdCB4aGNp
X2RiYyAqZGJjLCB1bmlvbiB4aGNpX3RyYiAqZXZlbnQpCiAJCX0KIAkJaWYgKHItPnN0YXR1cyA9
PSAtQ09NUF9TVEFMTF9FUlJPUikgewogCQkJZGV2X3dhcm4oZGJjLT5kZXYsICJHaXZlIGJhY2sg
c3RhbGUgc3RhbGxlZCByZXFcbiIpOworCQkJZGJjX2luY19kZXEocmluZyk7CiAJCQl4aGNpX2Ri
Y19naXZlYmFjayhyLCAwKTsKIAkJfQogCX0KQEAgLTkwNCw2ICs5MTQsNyBAQCBzdGF0aWMgdm9p
ZCBkYmNfaGFuZGxlX3hmZXJfZXZlbnQoc3RydWN0IHhoY2lfZGJjICpkYmMsIHVuaW9uIHhoY2lf
dHJiICpldmVudCkKIAkJYnJlYWs7CiAJfQogCisJZGJjX2luY19kZXEocmluZyk7CiAJcmVxLT5h
Y3R1YWwgPSByZXEtPmxlbmd0aCAtIHJlbWFpbl9sZW5ndGg7CiAJeGhjaV9kYmNfZ2l2ZWJhY2so
cmVxLCBzdGF0dXMpOwogfQotLSAKMi41My4wCgo=
--00000000000080350e0661a930e7--
