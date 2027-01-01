Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798836105;
	b=RQO9/LVD8ct7sFwxJ4w8yE7gyCOvhrSx16UHBq4K3v818tYIFjcyHNFx27rBIU7wApNM
	 Il2fkB6b+6yjLXtnkeBP3OGLieccrQawv2ybmZ05Kid1Lg/kpQslnc/+P01D65gTehSjm
	 KS7OVPts6+EOkQV6204XEus9LPryi5d6l8gm040rG74qRcCSjOqDQHFnBQjBjbBKHp8nP
	 QY5FV7ItlrJz2VEjL9dSYWl3zoF/BIeIZPWXcQZN2JCBru9/pdfdMBY/asL34xGUs2Xzx
	 hg0IHOJNcGFOIufBTHAbwa4DhDvPbN+wjJkKI6lAoW2nytuD/XUZvdAcpJ5qyEEH2Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/ueDcm7QkrHf5CkDvH7232or2zSuOmKdNVDFKZZJsOA=;
	b=W50NGNSbRmiXjB62Viyzn7HFfYCWT4fxJ8Ws7cQfKRq2aivQ0WhH0jUMNWe27AuefuSW
	 wXFH74Ozmp04dNCizFZcQxYvpZNJ/OgtMa8TynVjou78D57b5ffXEvAnHgPYxQTgGJFUb
	 9Qc2L1oDvU5yCrosuiRch+cC2hocEQ+yJZJYhpBbjV0CrCX2R2KsHKjd19DYhaEjyXy6p
	 irbucMbONzaZ1c36E0XAIQ5SUYHWMA9ugDWKorutrUL4y9Cq18Q9WjBK6q9Lpbnf6JUEI
	 jtPyenBGqSOB775QMRZzXmaZmQzMZxavFbQZUU8WCg3DUYxfcTpfRDTbeWR6vs2lAvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=hLLHdZZC;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5911606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 20:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5911606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=hLLHdZZC
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-56225046fb7so50957871cf.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 12:41:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798836103; x=1799440903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ueDcm7QkrHf5CkDvH7232or2zSuOmKdNVDFKZZJsOA=;
        b=hLLHdZZCMJBIzAUoy36d+jJqdgBfjkrmO+dks5KL9c6Cs2qjMumWEvTaSBkntuiphp
         RyEQMIhjp/NuCcbYGQJI4znz/Uh8LlkXxOTRNQ8MHHa61/xwK1UbtBjBUcmAq9wV2drx
         8b/i4CV5693CXIi8rAwNpgPljBXm1+11yVcz8RoO42CEkdTq8gjydYopKDa31/68Cc8k
         8GP3lIj/yWoPGJPDtK4QF63rZaXUAU5K9h6eCatxD4SYK/1jvGazCFXEsRmMlpMtJ4zO
         YVMbJf34vEjab5fbqC/56VVF31O/J5AD81oNDaoZn4eGdFGzaHZYqPzJAJ1aIM/mmAkv
         Zgvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798836103; x=1799440903;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ueDcm7QkrHf5CkDvH7232or2zSuOmKdNVDFKZZJsOA=;
        b=yd0LJEISyyxOoiFuxM/dvCZckljk8INLkMV3xoqxDxgWeo6RebbJPblZbvpnc6QnBQ
         McMcbstNJel2zliHUZRgl1BQozHYFEP3Z+s1QRfXXSfaEQk0doIiz/B+mh7eGXoIEccE
         s5IZmsp0TB4nhlpQ235Yfayu1PtKErIKqlQRda0mAeDfCaSBmojLw/Wy7aeLs2ZEb217
         CJ6Y/ujepKrWfA+gNQKAgHwYvTJSq+Q/ENUgDOYhPm+V3VRq00uKSRjBxrX4WPlQqSwg
         LTf05nUhVb1GaH7EeMmwAk9w5VDEyn0l86J0dM3KtXxbVs62HmbvNDdEguqu+fujkxrr
         iatg==
X-Forwarded-Encrypted: i=1; AL+hErF/kw9FkIbJcuySIcx/wc5hnxs1LFBnwnoSFnIWO6ntq8b3h9r2fPZfzo2PzetoSpxYz8OGMIsueRSY53s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgYAB7JgV84iyiphLastg1wBaQKBb0neBoelj/UZkoawRntb60
	a6vbEXeAkTFjM+haj3qR86jcT51ninfQmLmbV8SHnSCuZ9QJBLFRCs3IQIe0ND9drsHAXjopkpV
	S24xA
X-Gm-Gg: AZFdTZf+jMVbckPyKNg+iPcvcgbIeRNMV/gfMHqrz7y1RrroWG3CtLCRPPrFH1tDBdZ
	xJrOC11f+XfT/CpS8SFJ+wLTNxT27/diC07PdU39KVcaT+HOIB8jDQifJbcembiSl81TM6IQLua
	5eXoa4oPNQ7wtTN5wXs/vzOcFiod3JpSDpBwmfD2RdVjKitUXpG6vPTjcR9F8HgHS9yo8Y2udEu
	3/3ueTVo/O23u4c5jM4/fOOiY1ltxiIKxHV9zMckSAt0oZcBGWef3whJw0byPa/4FBNg46mR5Jl
	jVwTeux3wJkEJ7DQYmuwi6VuSn82mbB6Ti47BcYR4eFZll+Kyi62wiVxxZDvaSmGWO3nDRSSl1/
	f1EyOvJBtbYcCAmgHqg/479viPoz81qphxbRcztZiGzY6um3jlTmU/llIFFDpvjCK5OBdoH4jUw
	ERBSJNasflv+CqpfeoB+CsUaOPzo4k1bkovidoF+bQv6JBFIhZr7SW9FRQY2cBjowb8EMFfs0u4
	Buv2262XNyN6oi8MEK4pCPYIMBj8wKJjLyROrMXgY6VINadGb0+rLNcM8n5ErYNhq41dB2edifh
	g/rHH6Cj545Idm/94nAfMwZF6e+yJsvABJmIzH28oNKv3XMDe1JGu3fB/TqcRAXQZQlaFvuaj1L
	Gz2mXDKjS/2hqEDGUlLPj
X-Received: by 2002:ac8:5f0b:0:b0:560:2cd4:cd23 with SMTP id d75a77b69052e-5608f471515mr548933631cf.30.1798836103525;
        Fri, 01 Jan 2027 12:41:43 -0800 (PST)
Received: from localhost.localdomain ([2605:d580:1408:89ec:f9e4:54ba:f382:9dff])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247ca269d3sm327503416d6.19.2027.01.01.12.41.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 12:41:43 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: gadget: f_eem: limit pending echo responses
Date: Fri,  1 Jan 2027 15:41:42 -0500
Message-ID: <20270101204142.16902-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

eem_unwrap() queues an IN request for every EEM echo command, so a host
that sends echoes without reading bulk IN makes the allocations pile up.
Limit pending echo responses to eight. Echo commands received while eight
are pending get no response.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with Claude Opus 5.5 and OpenAI GPT-6 (Codex), and
this changelog with OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I
reviewed both of them.

Fixes: 4249d6fbc10f ("usb: gadget: eem: fix echo command packet response issue")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline f69035c81d74 in arm64 QEMU with KASAN and dummy_hcd:
16 unread echo transfers added 12,089 skb heads before, 93 with the fix.
A reproducer is available on request.

 drivers/usb/gadget/function/f_eem.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/usb/gadget/function/f_eem.c b/drivers/usb/gadget/function/f_eem.c
index aec8c89fb122d..c3a0744a067c8 100644
--- a/drivers/usb/gadget/function/f_eem.c
+++ b/drivers/usb/gadget/function/f_eem.c
@@ -7,6 +7,7 @@
  * Copyright (C) 2009 EF Johnson Technologies
  */
 
+#include <linux/atomic.h>
 #include <linux/cleanup.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
@@ -26,14 +27,19 @@
  * Ethernet link.
  */
 
+/* Maximum echo responses awaiting bulk IN completion. */
+#define EEM_MAX_ECHO_PENDING	8
+
 struct f_eem {
 	struct gether			port;
 	u8				ctrl_id;
+	atomic_t			echo_pending;
 };
 
 struct in_context {
 	struct sk_buff	*skb;
 	struct usb_ep	*ep;
+	struct f_eem	*eem;
 };
 
 static inline struct f_eem *func_to_eem(struct usb_function *f)
@@ -320,6 +326,7 @@ static void eem_cmd_complete(struct usb_ep *ep, struct usb_request *req)
 {
 	struct in_context *ctx = req->context;
 
+	atomic_dec(&ctx->eem->echo_pending);
 	dev_kfree_skb_any(ctx->skb);
 	kfree(req->buf);
 	usb_ep_free_request(ctx->ep, req);
@@ -389,6 +396,7 @@ static int eem_unwrap(struct gether *port,
 			struct sk_buff_head *list)
 {
 	struct usb_composite_dev	*cdev = port->func.config->cdev;
+	struct f_eem			*eem = func_to_eem(&port->func);
 	int				status = 0;
 
 	do {
@@ -434,6 +442,14 @@ static int eem_unwrap(struct gether *port,
 					goto error;
 				}
 
+				/*
+				 * Each echo costs an IN request that can remain
+				 * queued while the host is not reading bulk IN.
+				 */
+				if (atomic_read(&eem->echo_pending) >=
+				    EEM_MAX_ECHO_PENDING)
+					goto next;
+
 				skb2 = skb_clone(skb, GFP_ATOMIC);
 				if (unlikely(!skb2)) {
 					DBG(cdev, "EEM echo response error\n");
@@ -466,14 +482,17 @@ static int eem_unwrap(struct gether *port,
 				}
 				ctx->skb = skb2;
 				ctx->ep = ep;
+				ctx->eem = eem;
 
 				skb_copy_bits(skb2, 0, req->buf, skb2->len);
 				req->length = skb2->len;
 				req->complete = eem_cmd_complete;
 				req->zero = 1;
 				req->context = ctx;
+				atomic_inc(&eem->echo_pending);
 				if (usb_ep_queue(port->in_ep, req, GFP_ATOMIC)) {
 					DBG(cdev, "echo response queue fail\n");
+					atomic_dec(&eem->echo_pending);
 					kfree(ctx);
 					kfree(req->buf);
 					usb_ep_free_request(ep, req);

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.53.0

