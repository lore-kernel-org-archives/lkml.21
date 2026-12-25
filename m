Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.21.217.86
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798202263;
	b=GVNM3X+DCbIwXDqgePMFeUoakT5ooM4yKUBJXNNIDPoRfswyM7HzDhb8wmYESCm462Z9
	 QMMFOVZ1VNlwNaaJmGFPX0MDdApF0of38XzhHH9r/cvjfkmQ4sARG0GYNcdoK5FxtCqDM
	 FGo2pY6i/YSoA6Qrydgxd3W+wL7trHx+HI17sLh7hDIRZWnqoxL+NgfiyKSD23DsH+3kI
	 VQA77qABdA9g6e7nVhYeeZNeBM54pebU7EAk8jGaRY2XVa1ys2xdOxtNHqrBhOBW3aB3q
	 hxKJm+SJXe9DR86H0o03kjTRkRmLGoifaKzYEOvth/PVYGQjP9OrNY0baOqI8E0k82w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798202263;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:Sender;
	bh=0TgMw9ZV89UBGztFoYcG3fGr8hLsIw1xNBNFh/V/10Y=;
	b=5oEfMHPLNAe1j0zFw1t1fQhPK53qRKPsEr+VF3ixl8I2EtkpxF5jcbgttochnbYA0gQL
	 MbzRpo4oVBIlDsjqRm3DEhGpdGu8l6OlVdoGrE/miE6fYmDQDeT3AX18BXJIV7PkFo1mX
	 TK4uehEt/e6lrbpnT1VSR3/MU+o/Kk0yO57ojfTYmqfgpCJ9Xnf7JQHX2zYGP6TeMmRDC
	 5fZHgQMqfKopsnG1Hd5KWYlYCecBOZjF7UOQpn9HbdEx4s64jijZ+OqfuuqCKbUTAEmeB
	 FXNTSIIn0GQrmySzojUwgusLq7VJ8pJ+5RYJ1F8Kd8FAiM9jX27cIBzmAfUV5e0eMVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hosting.lv;
	spf=fail smtp.mailfrom=mail.hosting.lv;
	dkim=pass header.d=hosting.lv header.i=@hosting.lv header.a=rsa-sha256 header.s=mail header.b="waFG/gfG";
	arc=none smtp.remote-ip=213.21.217.86
Received: from smtp.hosting.lv (smtp.hosting.lv [213.21.217.86])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723A7606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 12:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 723A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hosting.lv
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=mail.hosting.lv
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hosting.lv header.i=@hosting.lv header.a=rsa-sha256 header.s=mail header.b=waFG/gfG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=hosting.lv;
	 s=mail; h=Sender:Content-Transfer-Encoding:MIME-Version:Message-ID:Date:
	Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=0TgMw9ZV89UBGztFoYcG3fGr8hLsIw1xNBNFh/V/10Y=; b=waFG/gfGmmDdDrc2yn3Q8JoL8n
	VJwtGeki9PqBCuC44ru/oOIi1EyniXVm5IgiVlxuL1gDqZJtRadzSfrhm9Vx9Bb6ddaNIpzdYVDT0
	8OC7bjoWJXI1mZA+MdiYTnkkleTiAZDAhlIcBnk3USJBSq98RIKIlYiTTJ91Pm/xdykg=;
Received: from arkadi by mail.hosting.lv with local id 1xh4Y1-000N6M-Tl; Fri, 25 Dec 2026 14:37:25 +0200
From: Arkadi Shishlov <arkadi@hosting.lv>
To: lyude.paul@maintainer.cc,
	dakr@kernel.org
Cc: dri-devel@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	filip@gawin.net,
	Arkadi Shishlov <arkadi.shishlov@gmail.com>
Subject: [PATCH] drm/nouveau/fence: repeat the semaphore acquire on NV34
Date: Fri, 25 Dec 2026 14:37:26 +0200
Message-ID: <20261225123726.1005476-1-arkadi@hosting.lv>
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
Sender: User Arkadi <arkadi@mail.hosting.lv>

From: Arkadi Shishlov <arkadi.shishlov@gmail.com>

On an AGP GeForce FX 5200 (NV34, 10de:0322) the GPU hangs within the first
few page flips when a Mesa client is the first user of the card after boot.
Both the client channel and the kernel channel end up waiting on the fence
semaphore, and "failed to idle channel" is logged.

Reading the semaphore while this happens shows that the kernel channel gets
past its SEMAPHORE_ACQUIRE and performs its RELEASE of 2 while the
semaphore is still 0.  The client's RELEASE of 1 lands afterwards, so the
value moves backwards and neither later ACQUIRE can ever be satisfied.

Emitting the ACQUIRE twice on NV34 avoids the hang.  Writing the RELEASE
twice does not, nor does adding an unrelated method in front of the
ACQUIRE, a non-zero acquire timeout, or a satisfied ACQUIRE at channel
creation.  Why the hardware behaves this way is not known.

Tested on 6.18.71 and on drm-misc-fixes (7.4-rc1, 1c6eef694f83): 3000
page-flipped frames at 1024x512 and at 1024x768 after a fresh boot, where
an unpatched kernel stops at frame 2.
The hang and the fix are the same with AGP disabled and the push buffers
in VRAM.

The issue was diagnosed and fixed with Claude.

Cc: stable@vger.kernel.org
Signed-off-by: Arkadi Shishlov <arkadi.shishlov@gmail.com>
---
The hang was seen on two GeForce FX 5200 (NV34) cards, which behaved
identically; the fix was tested on one of them. No other chip was tested,
hence the check for NV34.
The plan is to test a GeForce FX 5900XT next, if the card turns out to
work, and to crowd-source testing on other chips.

The patch also changes the code path for other chips, as RELEASE now has
its own method header. This is harmless: the methods and values sent are
the same.

Possibly related, not verified to be the same problem (NV34 AGP,
"failed to idle channel", reported on 3.10/3.11):
  https://gitlab.freedesktop.org/mesa/mesa/-/work_items/1056

--- a/drivers/gpu/drm/nouveau/nv17_fence.c	2026-12-25 05:38:33.392966143 +0000
+++ b/drivers/gpu/drm/nouveau/nv17_fence.c	2026-12-25 05:38:33.420965959 +0000
@@ -32,6 +32,34 @@
 
 #include <nvhw/class/cl176e.h>
 
+/*
+ * NV34 can let a channel past a semaphore ACQUIRE before the awaited value
+ * has been written.  The late write then moves the semaphore backwards and
+ * both channels deadlock.  Repeating the ACQUIRE avoids this; the underlying
+ * hardware behaviour is not understood.
+ */
+static int
+nv17_fence_acquire_release(struct nouveau_channel *chan, u32 handle, u32 value)
+{
+	struct nvif_push *push = &chan->chan.push;
+	int ret;
+
+	ret = PUSH_WAIT(push, 8);
+	if (ret)
+		return ret;
+
+	PUSH_MTHD(push, NV176E, SET_CONTEXT_DMA_SEMAPHORE, handle,
+				SEMAPHORE_OFFSET, 0,
+				SEMAPHORE_ACQUIRE, value);
+
+	if (chan->cli->drm->client.device.info.chipset == 0x34)
+		PUSH_MTHD(push, NV176E, SEMAPHORE_ACQUIRE, value);
+
+	PUSH_MTHD(push, NV176E, SEMAPHORE_RELEASE, value + 1);
+	PUSH_KICK(push);
+	return 0;
+}
+
 int
 nv17_fence_sync(struct nouveau_fence *fence,
 		struct nouveau_channel *prev, struct nouveau_channel *chan)
@@ -39,8 +67,6 @@
 	struct nouveau_cli *cli = prev->cli;
 	struct nv10_fence_priv *priv = cli->drm->fence;
 	struct nv10_fence_chan *fctx = chan->fence;
-	struct nvif_push *ppush = &prev->chan.push;
-	struct nvif_push *npush = &chan->chan.push;
 	u32 value;
 	int ret;
 
@@ -52,22 +78,10 @@
 	priv->sequence += 2;
 	spin_unlock(&priv->lock);
 
-	ret = PUSH_WAIT(ppush, 5);
-	if (!ret) {
-		PUSH_MTHD(ppush, NV176E, SET_CONTEXT_DMA_SEMAPHORE, fctx->sema.handle,
-					 SEMAPHORE_OFFSET, 0,
-					 SEMAPHORE_ACQUIRE, value + 0,
-					 SEMAPHORE_RELEASE, value + 1);
-		PUSH_KICK(ppush);
-	}
-
-	if (!ret && !(ret = PUSH_WAIT(npush, 5))) {
-		PUSH_MTHD(npush, NV176E, SET_CONTEXT_DMA_SEMAPHORE, fctx->sema.handle,
-					 SEMAPHORE_OFFSET, 0,
-					 SEMAPHORE_ACQUIRE, value + 1,
-					 SEMAPHORE_RELEASE, value + 2);
-		PUSH_KICK(npush);
-	}
+	ret = nv17_fence_acquire_release(prev, fctx->sema.handle, value);
+	if (!ret)
+		ret = nv17_fence_acquire_release(chan, fctx->sema.handle,
+						 value + 1);
 
 	mutex_unlock(&cli->mutex);
 	return 0;
