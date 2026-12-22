Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935105;
	b=dPsgPeTVbdJshOXSa5fJ02XzBuZdgtqheH4wn2UbohMOGVE2KDNrGw7bShqDDjOqPRRL
	 j5Z//jaHlJqDNvNV9r4isc+ulPHcZLp7zQwXzOx4LnCwwMvgUIMPF/Zcy3JKIUM8dtCTu
	 1si9q+0c8kY5TwEaV+kkz5RkigQV8SH0m6mXULU1CZkX+3VD7Hlu1Md30eXWh2bnIL0Yl
	 wAiZYvaf4n3xNKPdBVY77rg/MgcFw1lxMH4RFNIq3cjH8EtWyhK8ekBO4LZAwx9vjc8p7
	 KQIGd/fZaFUzvyvrJYKv3bagSI/7VYY00X+YZEvMePazucysbnfE9ql6LMUZevnlDcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5zoeZLE+UV6bNGiVa8CpWuEwBsVBspcMQawfBi2CxuA=;
	b=egZVdJUQU04+drxqsiQdW+y2LQRCq/czMF3TcSOMQmEqWUSChBYn+eaDrUCoepmO9UUa
	 n8kOoX+wsHFrBFAdPwnn/GrIuAjOCbFCqe1ouaWCOl7fDS+Ltop4eWa2qvrDccgaiSOgE
	 R59xj5y8fjGN0HKj34RH4n8AVrshkcfo6CTx0uHJSxiuoQmrsn4t9hb1TYrz+TtZh0vMu
	 1zReskqhBoHoQ8gPKsGKdjrj9TQLTKR8UcsetuJDMAgwbxdiIXgFWk9KYasyEs7i+6VR1
	 oPjef7Zl7dlQtgLpiWKNBFivCRDCZvWYoDSpbaaIyxNm1zw3rVd0WzLBMvIpeeA+h/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nlF0wNYJ;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 452E8606A33C
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 452E8606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nlF0wNYJ
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bb73499772so360333a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:25:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935104; x=1798539904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5zoeZLE+UV6bNGiVa8CpWuEwBsVBspcMQawfBi2CxuA=;
        b=nlF0wNYJftT0z+y/LaqaX3sFLbguVb0MhYzVWv9bj4WJDkYjwcedcwTOEoTneU1UkX
         rTcKJKFI/KR7VtQ5PfereTlPE08Y/N6MiVv2cYLjr/1ZmOvfNEIpHQpioCHsT6P6T7IK
         uM9spPOMk+UqO1mq1k8YR1R3yxliOJCIA3/tehNwFA5QPwkQgow7Pg96VamxU/3QvgU9
         DM8MWC0nt7+lNwz7t2wy+V7nAO/dHVBFr/wJA9lkRZuG8jtah9U1iNOCgJBXFr0ixMS8
         Jshei7TnL/72oPKFtAE42MIJ3TK8mVY5tbborp0I0B+/3n9n2BhqSMZK/TVLtu+BDoR5
         jolA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935104; x=1798539904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5zoeZLE+UV6bNGiVa8CpWuEwBsVBspcMQawfBi2CxuA=;
        b=nvIROufWQ7CtDyyx8w2LUbB6vAbloyAKbwtOWkgnfecA1/aPn7NhHKsEmdmPfzMCEB
         oN7sdGDaaaQzJNXXHBizArThAp7KMWCn6gc6h7R9RJx4v6I5sVjzlUs4LatNo3nACWYg
         BX66l9EmEjLPtGLhb2rSS8bH2W+1wVBjPtdwjD8rQaN1paL5D96whvEzQunrbidUc4uX
         O0iG8fl0IPZ02pvTxzxiFQLSRDCGcHfhQ+EsXYMRFZ//icuPuY4fEi/CnfSpHIATzvAC
         e/KxV4zTnvDZPs4dBC8O+gDTb5r6brvhSVUuYKM0OY0cTJWSGkDcNsU78ybsAUaAI+TK
         AARg==
X-Forwarded-Encrypted: i=1; AL+hErGnb/cW0/eSme1MiKLr0abXfBdutIjn0QQNcMn6S6i4OVAFhGaKkfZwbZBkrjrYiWjN3ficWmohRc0p6bw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHUy6mfdrAsv+MwBwtt9/+IM73QnzX4drnGq/CToIvrN0fK8g4
	/3PfXDzczHsNPMC04OJtHoHICF6DGUSnwdzG0q/TxNuBTkKOKOfLinVq
X-Gm-Gg: AZFdTZfQfKl6BqOyugRLmKtFs4IqcYO5O4RkUmrsxk6JUZlRFVHm7K4oeX38pUEB/hs
	MVIJrRfG2GvCPdj/HFG4R4PmUuTtx0x1IiD9UjmtLP6ciyHz0aiH83yy4lU7y3nfQGhie9B/wnz
	MaJQJPD4ofH6CRlK12Ez66FmUQHMi62lfP0kSzm1M4t3NPqrc7cMznC69Wqp0ckpftdQAfFHCia
	ZULqa6nx/WtJBwt/AbJev6fm4/G9Fi2DGk5kZY/vdmdVshLmaYqkKj5QE8hYPZ13dtzOdmS4amF
	QnXPbo+rtBbz67yCjVi7LwXeFKGim2FksopdM26+8NOyIQeH7jLaTSsnOwnNqjpGvN26wNd8boW
	sHWCWgl1608jf2DB/QJ69A39fN4fdlC9hdHFmcBNvE8dGi+OZSv5BE9CvFcXldW9gtRgv+2EqVw
	MO7soHgE2JyqVGKH8UnA77ugLj5j9aF68kWqQtlBFMdYc85i6Bi3z0vGXN0xK8CxqBnjB7Dsh1D
	kdkGI2BszJt840A/lwzGU7U1Xe5PSuFBc2fWm3V2RaBINSAkltW/xkPwe04aGhRGnA0BjvedIZ/
	XhmgqJZeNS7wKSyOAET53HFqKd4Gmwx6lW/8oifuU+XJCjCKEth/fAfJSreLK4s0DwY5GDSxGia
	q
X-Received: by 2002:a17:90b:3c83:b0:3bb:ac94:3435 with SMTP id 98e67ed59e1d1-3bbbb4404d1mr1514738a91.15.1797935104421;
        Tue, 22 Dec 2026 02:25:04 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:25:04 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Marco Elver <elver@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [RFC v2 06/15] pseries/papr-hvpipe: Fix hvpipe_status race between read() and IRQ handler
Date: Tue, 22 Dec 2026 15:53:53 +0530
Message-Id: <9f14415bebfc72d1670bbf7ad3342325c296c6a1.1797933993.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797933993.git.ritesh.list@gmail.com>
References: <cover.1797933993.git.ritesh.list@gmail.com>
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

The hypervisor holds one payload at a time. It does not send a new event
until that payload is received. When an event comes in, the IRQ handler
sets HVPIPE_MSG_AVAILABLE in the hvpipe_status of the source, with
hvpipe_src_list_lock held. This flag is the only way for the driver to
know that a payload is waiting.

So read() should consume that event under the same lock and it should
do so before it receives the payload, because the event for the next
payload can come in as soon as the pipe is empty.

But read() clears the event only after it has received the payload. By
then the event for the next payload may already have come in, so read()
may end up clearing that one as well i.e.:
(status below means src_info->hvpipe_status)

	read()					IRQ handler
	------					-----------
	hvpipe_rtas_recv_msg()  /* payload 1 */
						/* event for payload 2 */
						status |= HVPIPE_MSG_AVAILABLE
	status &= ~HVPIPE_MSG_AVAILABLE

read() also clears the event without taking the lock. So the two
updates below can run at the same time on two CPUs and one can
overwrite the other i.e.:

	read()					IRQ handler
	------					-----------
	status &= ~HVPIPE_MSG_AVAILABLE		status |= HVPIPE_LOST_CONNECTION

In the first case payload 2 stays in the pipe and nobody knows about
it. As no new event comes in until it is received, the pipe is stuck
for all the sources. In the second case the user space is never told
that the source has gone away.

Fix this by clearing the event under the lock, before the payload is
received.

Fixes: cebdb522fd3e ("powerpc/pseries: Receive payload with ibm,receive-hvpipe-msg RTAS")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/pseries/papr-hvpipe.c | 92 +++++++++++---------
 1 file changed, 52 insertions(+), 40 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/papr-hvpipe.c b/arch/powerpc/platforms/pseries/papr-hvpipe.c
index 08bc6ef655fc..dc3dad5205b0 100644
--- a/arch/powerpc/platforms/pseries/papr-hvpipe.c
+++ b/arch/powerpc/platforms/pseries/papr-hvpipe.c
@@ -171,6 +171,31 @@ static struct hvpipe_source_info *hvpipe_find_source(u32 srcID)
 	return NULL;
 }
 
+/* Read and clear the event under the lock, before the payload is received */
+static u32 hvpipe_claim_event(struct hvpipe_source_info *src_info)
+{
+	u32 event = 0;
+
+	spin_lock_irq(&hvpipe_src_list_lock);
+	if (src_info->hvpipe_status & HVPIPE_MSG_AVAILABLE)
+		event = HVPIPE_MSG_AVAILABLE;
+	else if (src_info->hvpipe_status & HVPIPE_LOST_CONNECTION)
+		event = HVPIPE_LOST_CONNECTION;
+	src_info->hvpipe_status &= ~event;
+	spin_unlock_irq(&hvpipe_src_list_lock);
+
+	return event;
+}
+
+/* Give back an event which read() could not deliver */
+static void hvpipe_unclaim_event(struct hvpipe_source_info *src_info, u32 event)
+{
+	spin_lock_irq(&hvpipe_src_list_lock);
+	src_info->hvpipe_status |= event;
+	wake_up(&src_info->recv_wqh);
+	spin_unlock_irq(&hvpipe_src_list_lock);
+}
+
 /*
  * This work function collects receive buffer with recv HVPIPE
  * RTAS call. Called from read()
@@ -347,16 +372,6 @@ static ssize_t papr_hvpipe_handle_read(struct file *file,
 		(size < HVPIPE_HDR_LEN))
 		return -EINVAL;
 
-	/*
-	 * Payload is not available to receive or source pipe
-	 * is not closed.
-	 */
-	if (!src_info->hvpipe_status)
-		return 0;
-
-	hdr.version = 0;
-	hdr.flags = 0;
-
 	/*
 	 * In case if the hvpipe has payload and also the
 	 * hypervisor closed the pipe to the source, retrieve
@@ -364,40 +379,35 @@ static ssize_t papr_hvpipe_handle_read(struct file *file,
 	 * then notify the userspace about the hvpipe close in
 	 * next read().
 	 */
-	if (src_info->hvpipe_status & HVPIPE_MSG_AVAILABLE)
-		hdr.flags = HVPIPE_MSG_AVAILABLE;
-	else if (src_info->hvpipe_status & HVPIPE_LOST_CONNECTION)
-		hdr.flags = HVPIPE_LOST_CONNECTION;
-	else
-		/*
-		 * Should not be here without one of the above
-		 * flags set
-		 */
-		return -EIO;
+	hdr.flags = hvpipe_claim_event(src_info);
 
-	ret = copy_to_user(buf, &hdr, HVPIPE_HDR_LEN);
-	if (ret)
+	/*
+	 * Payload is not available to receive or source pipe
+	 * is not closed.
+	 */
+	if (!hdr.flags)
+		return 0;
+
+	if (copy_to_user(buf, &hdr, HVPIPE_HDR_LEN)) {
+		hvpipe_unclaim_event(src_info, hdr.flags);
 		return -EFAULT;
+	}
 
 	/*
 	 * Message event has payload, so get the payload with
-	 * recv HVPIPE RTAS.
+	 * recv HVPIPE RTAS. For a lost connection there is only
+	 * the header to return.
 	 */
 	if (hdr.flags & HVPIPE_MSG_AVAILABLE) {
 		ret = hvpipe_rtas_recv_msg(buf + HVPIPE_HDR_LEN,
 				size - HVPIPE_HDR_LEN);
 		/*
-		 * Always clear MSG_AVAILABLE once the RTAS call has drained
-		 * the message, regardless of whether copy_to_user succeeded.
-		 */
-		if (ret >= 0 || ret == -EFAULT)
-			src_info->hvpipe_status &= ~HVPIPE_MSG_AVAILABLE;
-	} else if (hdr.flags & HVPIPE_LOST_CONNECTION) {
-		/*
-		 * Hypervisor is closing the pipe for the specific
-		 * source. So notify user space.
+		 * The payload is still with the hypervisor if the RTAS call
+		 * has failed. -EFAULT means that it has been received, but
+		 * could not be copied to the user space.
 		 */
-		src_info->hvpipe_status &= ~HVPIPE_LOST_CONNECTION;
+		if (ret < 0 && ret != -EFAULT)
+			hvpipe_unclaim_event(src_info, HVPIPE_MSG_AVAILABLE);
 	}
 
 	if (ret >= 0)
@@ -450,15 +460,17 @@ static int papr_hvpipe_handle_release(struct inode *inode,
 {
 	struct hvpipe_source_info *src_info;
 	unsigned long flags;
+	bool msg_pending;
 
 	/*
-	 * Hold the lock, remove source from src_list, reset the
-	 * hvpipe status and release the lock to prevent any race
-	 * with message event IRQ.
+	 * Hold the lock, remove source from src_list and check the
+	 * hvpipe status, to prevent any race with message event IRQ.
+	 * The IRQ handler can't find the source after this.
 	 */
 	spin_lock_irqsave(&hvpipe_src_list_lock, flags);
 	src_info = file->private_data;
 	list_del(&src_info->list);
+	msg_pending = src_info->hvpipe_status & HVPIPE_MSG_AVAILABLE;
 	file->private_data = NULL;
 	spin_unlock_irqrestore(&hvpipe_src_list_lock, flags);
 	/*
@@ -466,10 +478,8 @@ static int papr_hvpipe_handle_release(struct inode *inode,
 	 * payload, issue recv HVPIPE RTAS so that pipe will not
 	 * be blocked.
 	 */
-	if (src_info->hvpipe_status & HVPIPE_MSG_AVAILABLE) {
-		src_info->hvpipe_status = 0;
+	if (msg_pending)
 		hvpipe_rtas_recv_msg(NULL, 0);
-	}
 
 	kfree(src_info);
 	return 0;
@@ -487,6 +497,7 @@ static int papr_hvpipe_dev_create_handle(u32 srcID)
 	struct hvpipe_source_info *src_info;
 	int fd;
 	unsigned long flags;
+	bool msg_pending;
 
 	src_info = kzalloc_obj(*src_info, GFP_KERNEL_ACCOUNT);
 	if (!src_info)
@@ -516,6 +527,7 @@ static int papr_hvpipe_dev_create_handle(u32 srcID)
 	if (fd < 0) {
 		spin_lock_irqsave(&hvpipe_src_list_lock, flags);
 		list_del(&src_info->list);
+		msg_pending = src_info->hvpipe_status & HVPIPE_MSG_AVAILABLE;
 		spin_unlock_irqrestore(&hvpipe_src_list_lock, flags);
 		/*
 		 * if we fail to add FD, that means no userspace program is
@@ -524,7 +536,7 @@ static int papr_hvpipe_dev_create_handle(u32 srcID)
 		 * global list, then let's consume it here, to unblock the
 		 * hvpipe
 		 */
-		if (src_info->hvpipe_status & HVPIPE_MSG_AVAILABLE)
+		if (msg_pending)
 			hvpipe_rtas_recv_msg(NULL, 0);
 		kfree(src_info);
 		return fd;
-- 
2.39.5

