Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882763;
	b=UZVz3zK3IGGsgxW43IpscsguovqcbRZ+rosNV3+Yz+mRBSi15gkyIozMtjgQD3V1oQsE
	 ax4A/M9i6nTxjyRmuvCUJbWmRD9KG58sJ00sjSNtezHRurXOJZSzRKqawy6jVXgMxS1II
	 iFhuttmttbJbOQlWDMREJ/Dramk+VH7hsqOjQDmCI6a7Me4EitlFFKKgKotBupmatesdD
	 cm2uYxsPjX3Dq0EkwAIP5aZKdYxTPL4/7/wlXJr6NoyOpcrKaE8sCyG4qqJa+3SpXgw5q
	 SwHYpRY8XH+cGmc+dwAr9Xo2m4gjX3Gx/lls7WGJlVOvxwDzuqqp834f5/fwlG3kaSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5zoeZLE+UV6bNGiVa8CpWuEwBsVBspcMQawfBi2CxuA=;
	b=iX49cVYUf53/KQDam8v+Eel6epc71gma7OCKix1e6Z58YNVK9dVmy/RZvIiw6OO6Dg98
	 Tl2R7AadU4yvkJNtFjFvF8M0nuMg+TZ06oMnhKxul1cBCIlNeMXpj29ufMp8bnC5szw/F
	 RXn3OML3OXBLurPy3hR1FGsqFSLTSq6f2Se2mv92G4FIq+yluczW8lbXWvHFr2GnKPrjV
	 LNzwnzNvx3QqERz+U7fOm/rwqnzCroE2zIJV6Ruvrw68PujbY9cq9TQYhFvJiGEK1pRNA
	 eyTmtj258vQS+W02MiadZsJbRHl8MldDCOVRAL/PaUBHoSRPNAEFC/xIFrLjX174GUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bH4GlBP4;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F957606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F957606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bH4GlBP4
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bb812cb6deso6163a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797882763; x=1798487563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5zoeZLE+UV6bNGiVa8CpWuEwBsVBspcMQawfBi2CxuA=;
        b=bH4GlBP4W3Tyg4myj1zwxFri8vcMDzqLj7E5LbjxPe0tSLhKSdHoQBiPLVswotJfjL
         zPVY0rbx1YK0b1Evvlu6ej0Bi6xogyHBrPiXty+j7G26FQmHTscnEb9nCj2mWL7xgh8m
         8cloXHX8Z7eGhznGZkIA9Q/FJ2fpdsu+OSuB+hINTkHMqHPPq7F+/MuJhdxExuLbc53u
         vkTQlKgVnfW+yH+0XUj7XIjQw+MVUpDbFAlqaKUbNDc7mNI95ypgGU7TeZG9m9eu5h+U
         oSR8CObE6jyeH/+8UEjAtkYim5xbhZ5BDQoPxmQ3XOUKx+04MoV92GZczisOcHDOmhIM
         Wi+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882763; x=1798487563;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5zoeZLE+UV6bNGiVa8CpWuEwBsVBspcMQawfBi2CxuA=;
        b=yL7JhOQVzjob3al6kF9V+uMD0i+QU75ks3C90w/pV4vyp3XAoBxBTfOks35ik2MlMo
         o5Cj5WxLxaESM1Ent64fVIJLCA8xEUT3URyCwMvnkEuFtSNwcoPYtyyuIybFMgTR+FUe
         129iMeE6NfgqR6KAkd29+YGrCgGCGFeT7FDpVH+ZAxSGBkH1ApMJLXZdAyJRWCCh6zDS
         1/5zFEFbR3+iawxXie7/DsiSqiEMOXMGxQoRQI3oRUigSPBCIuUKh1H5g7s34zkStqoA
         2w85WEmZ0V+vRi5g2Kb2p8iEENOS6+hMZt6Y2O6EEglGobfX92uQ8ZPEmY+Pe8ca0zcY
         D7Cw==
X-Forwarded-Encrypted: i=1; AL+hErG/HrPEOqCL/oq87sGXLStKO12TbNH5Uv9LeiSakYPKSf+MvziLXS6nhALinvWZhVMYAhSgZa13neT92b8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDAhzBE+pYiSbPRWs4L2E6Hz46pz+zoO2mn03SUmElVlMF0nFB
	Klb3aMx47W0Z9wKQH9KfRRQ8MfN7eyV5lv0SuYbefszjQWIQKC7d7vBa
X-Gm-Gg: AZFdTZdhBAsavekObiizxDG036VzmXeZ0opaQ2Tmo3pVrG60eAQTTQrvxyyPTKBn807
	uNPOf1EUNUgcvnpR9fqr6xB7yflFkdfw/PotmADCC54lEG/OADupfR4TNCZ20lk/LJvAJtNsTXr
	/NinZ3aDNGH8pRXqJ016mqxB1gv3lUusA92DGojZuwt5gefTwtGqc+ehk9zNj37fO0OuOSqhAzu
	4+a0skICCvvc85mtxOhKEAw2Y911nnRtEYxF5votfLH3mzs0luNpa8Q4ccOCFx5Lr50CRfNoRXR
	z4xWc0xlcRHa0dRoqS4v3gaKysNJyGdATRT8RJjek6XvnpFPg0ObOAc9oy234MZdWmvodpNWMBX
	2jsB4Sy0zEs/UllVq+12Nl1F6SLgtbCO5B4LABL6abKXBMZb2zZktWrnpZz4yGwlgNS0WBPg647
	EsSbav1aEi3fN13NF8z8B/ebYugle1CH+Aai+X/0bgwTq0J6QCfI/iMnhXaADRpnjLoi4wrdzAy
	yLOC93eAblvhxHKsXbxzr2cYvmu00W29l0dm7Wg0U05oF/LvfQ88/LAdjJwdQIsWJ1Ku3kvs1VM
	S79fmnUMLi3+HsH9s9i3T7ah8zoLs/3WDFdUlt0KdnpUH91AHFUDkP1UrKrwFx8oL/XiKPj6R/M
	7
X-Received: by 2002:a17:90a:e7c5:b0:3b4:a923:a4e1 with SMTP id 98e67ed59e1d1-3b9b41d9a83mr5437453a91.54.1797882762512;
        Mon, 21 Dec 2026 11:52:42 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm5318741a91.4.2026.12.21.11.52.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:52:42 -0800 (PST)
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
Subject: [RFC 06/10] pseries/papr-hvpipe: Fix hvpipe_status race between read() and IRQ handler
Date: Tue, 22 Dec 2026 01:21:16 +0530
Message-Id: <bdc541796c635abcc0769ad6f2e675993fbf6a38.1797881986.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797881986.git.ritesh.list@gmail.com>
References: <cover.1797881986.git.ritesh.list@gmail.com>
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

