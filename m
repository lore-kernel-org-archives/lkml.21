Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798662377;
	b=ow31v3fEygABkCW6nmOCIVGh9Yh2eQcuYBqvoN2yJv2TOOLd3pRYNe2XmipNYKxMHEWn
	 8k+he1/L9rHWpGO/H2T84zuzm3XvRjVjaAk7LU/4Lfgp+wiWdElMfheeB1NkaykwNE7ja
	 e+Jx3sp062Vn2gn0CozUx4N7/06x9iAdZT3N5HYChTs0IWXLr1vmm9Pm3GunS+sdwKsNr
	 SaI2OEhHjscpjOD4SVLeWuBUfm5mKt8hcd7cRtgip1fh8RZHPN9J7r379ibmufaRkEfXF
	 yeOHBbQU5/lQ8c25irilD8YgbT+yolTQkleFKzAIlDh1QUnP/kUprv8Zecsyz6axVJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798662377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4oFmfnU8ZtqFMgVbM0Plplqm8KkpGOshLCM+NbhnkCk=;
	b=YQdj3D04jgM/IY7Cps+YB8C3Gy7oLABtE6gD3qcfMvudO6RB7bkTeImQSwZdhhe/5MrI
	 pWr1zXmQFO7qwlfEhY9ikHw84jMVUSX13YKXebMKkEl36KPRekYWAUlGOi8Zum/qaB8v7
	 ODNMrXSxdb9b8+hJ0ukiluVZKZ5UfWZSska+91ncPRIU14zwo0fIhavU6GMtdNao3LqjB
	 7KW05lfWzBTwPcx/3nTEPP6hMrpYBa5HG7T8MoRPwvoISlM6UW+fBUaRuPO2ur6dzLufq
	 kGQBmIHIqFVTgbLmXTFvdQltR/+ycMsaJqWZVr14jXYECu1FLD+s/xBMl3vgcjGJSQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=edera.dev;
	spf=pass smtp.mailfrom=edera.dev;
	dkim=pass header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=JEonx8cU;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28381606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 20:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28381606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=edera.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=edera.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=edera.dev header.i=@edera.dev header.a=rsa-sha256 header.s=google header.b=JEonx8cU
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55fc7e8596fso80636391cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=edera.dev; s=google; t=1798662376; x=1799267176; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4oFmfnU8ZtqFMgVbM0Plplqm8KkpGOshLCM+NbhnkCk=;
        b=JEonx8cUkKiStTmTy//KR4H8IoBvV8a6E0lIObCw2/YpzWsO0jNrBX6RhQISYDmNhv
         cLAw72PdSHxPmvup+bMbWFiXkc79Xa3Aj7Ym16Pkz85HvYy74SOjnxjiz/0ygoWV8lb3
         0nC0F3htFj4CmLu3XnwwcEvDifymPkfhp/cddqqnnsU6O+XGfXgeMtUCG8hTNNvfKusT
         1i8M2Qn+C5YyROB5HtiMAMvHZoqUJlKSJUxTlzDM8kAFOYDeiho2XeSH+L2eW8+/L6qs
         X1uuvkzTcXkUCc2sKH2E1LdBWjm3Bn+POKi4EzFReztcMcZjEF9BgbKWM4oTvYXGtLN2
         4AYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798662376; x=1799267176;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4oFmfnU8ZtqFMgVbM0Plplqm8KkpGOshLCM+NbhnkCk=;
        b=SMMci1mUiH5wg7/M/Mae/9V8dhTKTmih3gXFxE0+enXL/7jOvyBw7sF1wxSRudUaag
         6ZmGQj5bVZr6PYbb9suGdFZYi9crl2wEPvL43VQPhAEapf8s4p1qgMbaHXpoOwSGQOPb
         JvVdCE1PGk2KxDIuyi+xUvGqzYoVYjGxNbQ19LnPXxP6pTlJcHxxNDeEr89v2pCvpnwU
         epe9A5vbo26nGSx6N55APXTWQ7FM+vNOlctZZvJy2kPhEWTkBvUCijyTYLgnNDuq2EPS
         YgqPW1/zuoocsd1YcisAxKrQetMTsmvk2sbud++xX2m0eBQq6tEnEllq+iFQ+0TxpV0u
         R6Dw==
X-Forwarded-Encrypted: i=1; AL+hErFBAY75I3TtZ6TFThffiTFZ/J07Bpf/cDNtJghUqo2CNOdPqR4tPKP492tArLLjDFdNsKfeumd0LUdkJpI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG344jJiZ6uppasYAnRGzUwRh2QqFNCyiHXk4IRodyflHi6AMNQ
	lcCFrwm78cgSDpNLtG9fbyXtFPkv6vvAN0ubMFAI7Xp0yDIrcxolJ0kkG7Us7GtfWl8=
X-Gm-Gg: AZFdTZfMXzNdOeW5K16/KbfRwRqzZgaM1LPe6QXlvpGV5b2n8Y8D+AR2itJsQK+9DHo
	iTM4uiYGdYa8xt84ooD7LTtKwZaaQIH/4pEqwasX25oPZsvmGSnAmnDu/qpag8OklqXTg5v+vYC
	YKFsi7qPVShj+x278yOz/4Amk1F4XDT+OYcWDWqSg9ZjWAel3NYdpTbIXq1qta+TcsEM0pK8Tw0
	ZaYv3QW7oOh1YKexZSE31mxa75oL7gd6bP/X0RduG1oH0t4OT2YTixoo1x+nyWZ5bMjIWrugSTE
	WQh+HvWpKvXFIzEWqpTHKJV6IJkN5c0Ef5z3VdIOvt3oqxnl3BcE67DaYRACPBH2xRkLx3dxvJ2
	ROXh3w7D2fdYSI+oBTL8daUQc+icyc8a18eCijoSg/n5llC6bm5mvFzgmpNYa+uBwLE7fcfWSYC
	hA2967g86jLIjFAfQTEZIiKA2WCSXbxbmL3w3PID6NbNWuN2O+KQmyyjCMLq44EVH7l4Ep2Gu4f
	pvh9LLWORoPcjvUu2lbxKzY5SLpIQsaA6yGaHOTHKBZ01hfh7YS8jbJziRJVIpOHRmTuM5g6AC0
	XH7plMYjdQ742Cy1L9TpvNE9PM2MpOF8LgcK+kQ/29AWxu94AjU7lkx+AuYHH5hjBs4wDj6gsN5
	LRZjwVNPQmykG
X-Received: by 2002:a05:622a:13c9:b0:562:54bc:3a71 with SMTP id d75a77b69052e-56254bc3ec7mr45849161cf.44.1798662375660;
        Wed, 30 Dec 2026 12:26:15 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4040:2e8e:1200:1186:5e5a:69b5:2d93])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef4244asm290157606d6.41.2026.12.30.12.26.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 30 Dec 2026 12:26:15 -0800 (PST)
From: Kavitha Daula <kavi@edera.dev>
To: Eric Van Hensbergen <ericvh@kernel.org>,
	Latchesar Ionkov <lucho@ionkov.net>,
	Dominique Martinet <asmadeus@codewreck.org>
Cc: Christian Schoenebeck <linux_oss@crudebyte.com>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	v9fs@lists.linux.dev,
	xen-devel@lists.xenproject.org,
	linux-kernel@vger.kernel.org,
	Kavitha Daula <kavi@edera.dev>,
	stable@vger.kernel.org
Subject: [PATCH] 9p/xen: grant each ring page by its own frame
Date: Wed, 30 Dec 2026 15:23:54 -0500
Message-ID: <20261230202354.48797-1-kavi@edera.dev>
X-Mailer: git-send-email 2.50.1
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

xen_9pfs_front_alloc_dataring() looks up the frame of the first data page
and grants the frames that follow it for the other pages. The pages come
from alloc_pages_exact(), so they are contiguous in the guest's physical
address space, but in a PV guest the machine frames behind them can be
anywhere. The backend then maps the wrong frames, or fails to map them.

A PV guest can get into this state by ballooning down and up again. With
xen-9pfsd as the backend, mounting a share then hangs, and the daemon
logs:

  xen-9pfsd: 1.0 specified illegal request length 0

Look up the frame of each page instead. This doesn't change anything for
guests other than PV, where the frames are always contiguous.

This patch and its changelog were prepared and tested with Claude Code.

Fixes: 71ebd71921e4 ("xen/9pfs: connect to the backend")
Cc: stable@vger.kernel.org
Signed-off-by: Kavitha Daula <kavi@edera.dev>
---

Notes:
    Tested on f69035c81d74 with a PV domU under Edera's Xen 4.22 tree (in
    QEMU) and xen-9pfsd in dom0. After ballooning the domU from 512 MiB to
    160 MiB and back, the mount hangs without this patch. With it, the mount
    works and a 3 MB file reads back correctly. A domU that was not
    ballooned works with and without the patch. Only compiled on Arm.

 net/9p/trans_xen.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/9p/trans_xen.c b/net/9p/trans_xen.c
index 690d94123..4dfb60401 100644
--- a/net/9p/trans_xen.c
+++ b/net/9p/trans_xen.c
@@ -374,7 +374,8 @@ static int xen_9pfs_front_alloc_dataring(struct xenbus_device *dev,
 	}
 	for (; i < (1 << order); i++) {
 		ret = gnttab_grant_foreign_access(
-				dev->otherend_id, virt_to_gfn(bytes) + i, 0);
+				dev->otherend_id,
+				virt_to_gfn(bytes + i * XEN_PAGE_SIZE), 0);
 		if (ret < 0)
 			goto out;
 		ring->intf->ref[i] = ret;

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.50.1 (Apple Git-155)

