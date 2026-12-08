Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771872;
	b=JmAvMr+EqfcS77W5L2uMxJsf2uxM48AQM9C4ISPy9C4ViNG+vfCvC2uCm6arc0oO0ypX
	 083SOJtFxnjEGej/H6x3CEOa1RUnS1Z2WHxSNWQTJYf+cALAl6TA+gMJfG9ywRJo+3yFF
	 fPfapMRqmZfW0/w1MVT5zNYPBqMP8clugGRh23GD71agAFwYq//edU6mj6xlzYayuqyJ+
	 cLM8/KfxIJ7Bma20KkVOTZ/qiiYVhYngZQJMJvoh+Li90yLZLIOsuWoYC6iXH0FRRKapZ
	 S8eYa40RWK/PAayl8hHNLnh+ZKPlv0F7QfZJneiTdx1ua2jQwoYg8SPiMnsvL9M3SAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=83d5rsXl3XRZgcgD2mgd7+zlAks7KAJVQ2jSdVx+F44=;
	b=r7zF4q1lOe7gmuSOgoSVPsEdj5ABG/dRFiVjNNZiirjlwjrR3o0EE9h2rNygtjW66b2x
	 /geHQFdrtaNKHcchmtvlloaHcXwhFSM5ttFd7fgdenB3YUJ7PX+Z9s5KHC4b1ocu20i4s
	 /7U5CuIWl52l8nMC6aJuSH/o0qQ7Rz54QyweQfONo258kIwKYfn0Bj1so4b9SEevRWSS/
	 1td6W4SvDIcfkO4UozGQgrFmJliO+q846oNkHXX6WgjZVH6mPBSHxQHIWz+7lAhZzezbU
	 LOqA3adNT4oi3zuyWeiqrhG7W9I1y89rdnc9uMbJRnOf6/wxjaOFZrq1czI5y45D8vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wi3BuwYB;
	arc=none smtp.remote-ip=209.85.210.71
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E666606A690
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E666606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wi3BuwYB
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-8615687aa4eso1421553a34.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796771871; x=1797376671; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=83d5rsXl3XRZgcgD2mgd7+zlAks7KAJVQ2jSdVx+F44=;
        b=Wi3BuwYBc/+1cSKzYYXziBLqtpL3kMU9F5siNGB+ouNMdsj02FigvRC/+S9RZewT+k
         zq8zLGtzh1/JYzDphVZhwT3e7Ljb8ivDhOCgP7O1fMTP+tiAk2Z8Zgp6OFhou6WM3Di1
         b04kc4GPO3lBstD5tvR3KGbT5iBXpPVPsUOzPX9qIf3HZairabMdaV9j/d3lKZd9/E2l
         NQtScN/Gpy1S6TVbTXZp+R0Ag0GvafJDUkauoe1yUzegPT/64dcaVsqmRjFF95oaI/ck
         j/hAMPt0ot+sz7gN6IjOr7XZ4lZNuT/5riEVadIynXJIdIgBWGrRcLkjevLnOxBgBViU
         wGbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771871; x=1797376671;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=83d5rsXl3XRZgcgD2mgd7+zlAks7KAJVQ2jSdVx+F44=;
        b=K0PANbK+gV8xNgVWwO73LG9eiZhxgPzhLzKWRH+Oi74vmof9sLaLkapbeTJCUy+1N6
         woHYUSBdjxNUu1CcdLqrXfk8ylFrWMxHydz7oKdH3AqyrhMlh5LjCou9bNLdkyBdZ4mb
         D1RPRpenYPRhZlmdKwP54Jp3YKoH58VdgFdWN0gi0a5ekR1joSgun1boHN+IC61Jw1Iz
         yaE5YH5zGJuhAJRk+YADpWRC3d9mbHdjxjEyP1f/Jfa/DClAowP+YEU53tZYCilXrZRC
         BIumfvFX6z3Q1V6p4eng10LYvxOSHp2eBjgnerWt+BbvPIo0xpAfOkFhPOI4z1CjvIBz
         idtw==
X-Forwarded-Encrypted: i=1; AL+hErH838o9q3VnFJxjX4uGgNxmS9lUUAaAy13mYhhoIv1i5mDx9MJdw+JY/KIWWmk3r4h/MMCazle+tTxYYBw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8L/b+EvixO+GdIXxqDw3xP8UX2wCos7vmiUWRlBkXPb/+11fNW
	k82hjATyrQvr4fGlMZIBOD6rkxBM2PL86ijz+MaE/qudVGr9FyzwKbk7W9cKGbbPgynIwxOP+Fi
	pUQ==
X-Received: from oabsq3.prod.google.com ([2002:a05:6871:8283:b0:4ad:8f23:4d1b])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:8183:b0:71a:ee31:7b5b
 with SMTP id 006d021491bc7-71c1ae8a80fmr2897849eaf.3.1796771870791; Tue, 08
 Dec 2026 15:17:50 -0800 (PST)
Date: Tue,  8 Dec 2026 23:17:41 +0000
In-Reply-To: <20261208231741.1857255-1-elkin@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208231741.1857255-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208231741.1857255-3-elkin@google.com>
Subject: [PATCH v2 2/2] usb: chipidea: udc: factor out free_req_tds() helper
From: Elkin Cruz <elkin@google.com>
To: Xu Yang <xu.yang_2@nxp.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Xu Yang <xu.yang_2@oss.nxp.com>
Cc: Peter Chen <peter.chen@kernel.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

_hardware_enqueue(), _ep_nuke(), ep_free_request(), and ep_dequeue() all
open-code the same list_for_each_entry_safe() loop to free every td_node
in hwreq->tds via dma_pool_free() and kfree().

Factor this loop into a shared free_req_tds() helper (using
list_del_init() and clearing node->ptr consistently) and remove the now
unused local iterators.

No functional change intended.

Suggested-by: Xu Yang <xu.yang_2@oss.nxp.com>
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/usb/chipidea/udc.c | 42 +++++++++++++++-----------------------
 1 file changed, 16 insertions(+), 26 deletions(-)

diff --git a/drivers/usb/chipidea/udc.c b/drivers/usb/chipidea/udc.c
index 91caaf83eea7..5ece754fe6f4 100644
--- a/drivers/usb/chipidea/udc.c
+++ b/drivers/usb/chipidea/udc.c
@@ -669,6 +669,18 @@ static void sglist_do_debounce(struct ci_hw_req *hwreq, bool copy)
 	sg_free_table(&hwreq->sgt);
 }
 
+static void free_req_tds(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
+{
+	struct td_node *node, *tmpnode;
+
+	list_for_each_entry_safe(node, tmpnode, &hwreq->tds, td) {
+		dma_pool_free(hwep->td_pool, node->ptr, node->dma);
+		list_del_init(&node->td);
+		node->ptr = NULL;
+		kfree(node);
+	}
+}
+
 /**
  * _hardware_enqueue: configures a request at hardware level
  * @hwep:   endpoint
@@ -796,12 +808,7 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
 	return 0;
 
 err_unmap:
-	list_for_each_entry_safe(firstnode, lastnode, &hwreq->tds, td) {
-		dma_pool_free(hwep->td_pool, firstnode->ptr, firstnode->dma);
-		list_del_init(&firstnode->td);
-		firstnode->ptr = NULL;
-		kfree(firstnode);
-	}
+	free_req_tds(hwep, hwreq);
 	usb_gadget_unmap_request_by_dev(ci->dev->parent,
 					&hwreq->req, hwep->dir);
 err_debounce:
@@ -933,7 +940,6 @@ static int _ep_nuke(struct ci_hw_ep *hwep)
 __releases(hwep->lock)
 __acquires(hwep->lock)
 {
-	struct td_node *node, *tmpnode;
 	if (hwep == NULL)
 		return -EINVAL;
 
@@ -945,12 +951,7 @@ __acquires(hwep->lock)
 		struct ci_hw_req *hwreq = list_entry(hwep->qh.queue.next,
 						     struct ci_hw_req, queue);
 
-		list_for_each_entry_safe(node, tmpnode, &hwreq->tds, td) {
-			dma_pool_free(hwep->td_pool, node->ptr, node->dma);
-			list_del_init(&node->td);
-			node->ptr = NULL;
-			kfree(node);
-		}
+		free_req_tds(hwep, hwreq);
 
 		list_del_init(&hwreq->queue);
 		hwreq->req.status = -ESHUTDOWN;
@@ -1687,7 +1688,6 @@ static void ep_free_request(struct usb_ep *ep, struct usb_request *req)
 {
 	struct ci_hw_ep  *hwep  = container_of(ep,  struct ci_hw_ep, ep);
 	struct ci_hw_req *hwreq = container_of(req, struct ci_hw_req, req);
-	struct td_node *node, *tmpnode;
 	unsigned long flags;
 
 	if (ep == NULL || req == NULL) {
@@ -1699,12 +1699,7 @@ static void ep_free_request(struct usb_ep *ep, struct usb_request *req)
 
 	spin_lock_irqsave(hwep->lock, flags);
 
-	list_for_each_entry_safe(node, tmpnode, &hwreq->tds, td) {
-		dma_pool_free(hwep->td_pool, node->ptr, node->dma);
-		list_del_init(&node->td);
-		node->ptr = NULL;
-		kfree(node);
-	}
+	free_req_tds(hwep, hwreq);
 
 	kfree(hwreq);
 
@@ -1746,7 +1741,6 @@ static int ep_dequeue(struct usb_ep *ep, struct usb_request *req)
 	struct ci_hw_ep  *hwep  = container_of(ep,  struct ci_hw_ep, ep);
 	struct ci_hw_req *hwreq = container_of(req, struct ci_hw_req, req);
 	unsigned long flags;
-	struct td_node *node, *tmpnode;
 
 	if (ep == NULL || req == NULL || hwreq->req.status != -EALREADY ||
 		hwep->ep.desc == NULL || list_empty(&hwreq->queue) ||
@@ -1757,11 +1751,7 @@ static int ep_dequeue(struct usb_ep *ep, struct usb_request *req)
 	if (hwep->ci->gadget.speed != USB_SPEED_UNKNOWN)
 		hw_ep_flush(hwep->ci, hwep->num, hwep->dir);
 
-	list_for_each_entry_safe(node, tmpnode, &hwreq->tds, td) {
-		dma_pool_free(hwep->td_pool, node->ptr, node->dma);
-		list_del(&node->td);
-		kfree(node);
-	}
+	free_req_tds(hwep, hwreq);
 
 	/* pop request */
 	list_del_init(&hwreq->queue);
-- 
2.56.1.987.g2ec0ab4260-goog

