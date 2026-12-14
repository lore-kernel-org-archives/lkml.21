Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260830;
	b=V/3J5OX02qx5wTGVYFgcA2upXizl+WIFqLLFVaCebwfUZW97QBl2KLjYJQU73Zxy3I0n
	 IhE7alkpxgRZoYwKO71RxxVsLb1MgNzIdssp1DRDlatrco5qHaCpyYp4PyHim9aNrb2jk
	 Ui8yPYjWSTH5jSPmPYZIiz2qPGd8casui7AN4JijQdvxP5t7BITYWCnmZpmj5ocGLJcRr
	 rIetgvKKUz6/k5K+eEVwqgazyqS9fxETZ4t+bSSbowrzF+G3IQ7mvjW/j8ZhQOoeQcOmV
	 +9I7omTLr2O8VvDcSBQfp51GN8q+0DXVQDZM3FqgjcBhioc5hgq0rl5hXG2DcV8E5lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260830;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=IDdkBZs5qU3XdmnvsCJlItUJY/J8tMZh6h3AMoiaD50=;
	b=Fz356xTIoME05wwYXN1V43A8sbi6AO6GDwhJJXTe+lkJg0l3kfqvzpCqU8rkCYf51lMQ
	 oBrKxLLp2ML3gmGJUTy1CmCjBURe/o03QD9b+9g8N9mciJ6yGpb3PGMaGzyicHX4wuLhO
	 0IJZDS7nbppEFd0JA/Evhbf9sbtTkyrpks1iV17ZCOIx/rU08zyCwQolI2KNeUdH59Zwa
	 2JRdZ2wyG5n+zyN8Ke6L5lHW9XtNyqO6l1I5kZcgHYloqc7JxrYdPCWbJDMs6D2LSbaj/
	 MfRiI7ccnkl/L+AA1X1Y+ULILB2bDOYpeVSgOTcTxe+Qjbn9138jm8EEvgfvnbIB28w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=g4ZdKOpd;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jDTADImT;
	arc=none smtp.remote-ip=103.168.172.137
Received: from flow-a2-smtp.messagingengine.com (flow-a2-smtp.messagingengine.com [103.168.172.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7161606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7161606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=g4ZdKOpd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jDTADImT
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id A835C13802A3
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:07:08 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 10:07:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797260828; x=1797264428; bh=ID
	dkBZs5qU3XdmnvsCJlItUJY/J8tMZh6h3AMoiaD50=; b=g4ZdKOpdXp1khEeCVA
	lKxNs0SnmN/Odtn3WvOMDuIMzJt+L2jaaT0Nyeb9D5R7c9k9uhsuxj85nLg7DI3Q
	/fg6tUAq1YdBHvqiNGGm66eOasEsgWPd6dMEsPXFgmfBUJSU/w7AytJCYjhgjxKI
	i7HTKxiPfOU8R2n8DCyzXooI4p2nGn/YgtUgr6XX8kd9zKgD5irCmFDrxSWHWuLs
	8tik3Ch4dZsXGEcsKzPXDfo8wgQ97+yKapP9RX1f3k+E3a1k5V1OHDFDgMInDIj7
	LMUfQ9lYoSgndiUSBchqFYA5a6b9TFpni9A7UoScgYGNMQVPzCEaUZilwBVnn8mv
	aybg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797260828; x=1797264428; bh=IDdkBZs5qU3XdmnvsCJlItUJY/J8
	tMZh6h3AMoiaD50=; b=jDTADImTPw7ZYidcVZxC7jitwBhTEuyfU3dW/JHdBycF
	s8j11q9I2DAtsU8sOHergcjqXgf9KCwIiQFUC3wZGeft5MLbwJpstosy9qKrJUF0
	J4rYACKtgeI0gxo3d9i2OH9CCGRBf9Y/3lp5D2myMGRPta6Uit9uL2sI8BAQvdHq
	ws7lXA3do4gyz+LCY90E3+U7bdC3arcI2FDTzyvnysSZevB7jJWMXTviNaayWATx
	G+vfw9XC2L2Okce0C4ZUFDXg5YBjM1MoSFtodSuFzttizGnIg4WLtZ6ww7zSRaXc
	J6JJ01eNvEbXHEdRAtS/zjHVDxsb2FW3g9I9HjBBtg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797260828; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Fo0OYx6Qj5KVVRbNUZJS/BV2Unpk8bVmF1sgAk4sTm52h1b
	Pe7jcyJQMUsfRlptcSNyZUQ91LYwZ/BFQuv7RyPQEmJNuet0CAItlxmg8AJAeiXH
	1lZ3sY0IxBJQDFdRWedTop9qtGU/eqh5eNfJnpvnSngf++5ZdodQq0Yv82d4kRpN
	+GvDXOE0/F/xWqop3cxzHxhLtCmIRPd1LenNOJtBpEjyxWoavXp8XmjrAJAGjshY
	wSzATyltkInpkqGJ7kd3809yExTgMgXk00wTAVLSxydEBlDPlgAI6nr6lN9CKfxN
	K5PIoFp/sFJndD80XKnKWmzi2SfXjAvkBx5kpPw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:B5SavLke84ACQGGk8e4kOxfDNaS9bSb7YQGkrQX9xdQ=:fQRwgiMGR76oPomnQMBWxcCGlKm4h7qXbwDoYfKK1s8=;
X-ME-Sender: <xms:HAYga-M-3jVnaO8cH0FbfplYtYJ0aEuElbozgyBV0e6cegbL1SiCgg>
    <xme:HAYga3yM80oYY2RN9j0OoB80T3CAWZsP6eqZ7DuAWJp8EChMufZ07y0gZWfKTPTUi
    r8MnCLvt3p6rdcWZeXTSslYADBEDiPwGJKxh4HMK_J3brUbZAwIOaHH>
X-ME-Proxy-Cause: dmFkZTFtaa72V7ki+t/vgeNnb0FuDEmRQAUYIT8CzXlYKdCnOfVxKNwW7/XCg/qDLb0MFe
    HeQMnIm+WktU6kRMz7pLLzc4SmKO3AFpwaOu1GhoQgmfpqaX/sVRm/tMrgCc1O0eo5ITxg
    w0y92H8WeeSDUhadC3re1H5nPhxR5xl7wzRtNbi9oi+bsdSHSZepJF/4GPdu8JMyz45j00
    GbHE2NPExzloso/nOUW03ZDMn8k/z0KIaqmEtokvMqwxa2dNv0iuWChc2rjk7aok6fjim+
    8XL1kt1wEhVGOZbwiqC4vQ4qHmdYH1+mpBWjG59akglLrEUc6FMJqOiLyZ2GasDlOO+EeT
    b1QE1tCxi54TcptA7Tp4VxQ9oVVccQ09On4FV6H/qM2FvIvf5soaorkCcGDbToHdqby/lZ
    NslNyxbXzUNBtwhD1KnNlMV81rNu7DWgaeNc6iCBGcQYHiXVWs34WCkHonCidCfgSztJRm
    MmM7hANynuFH3AwOXXOE0uXQTRNIksYR6s2EjroMqBCeBp9FmIZUzYUbiSo1Ho6eiAuFF2
    z/yOAn2i8Ct/t+XVdYTul3To8HqVeKHkiL4pWr5/EMCPZNa8+qC7VEtj/ZYIboLZAaZ3BI
    tgaiAHxd3FSc52wGuyT3WUgvwfwTFtLZ54Y9wUPUC2YIiNFWWitLHWQEgCiQ
X-ME-Proxy: <xmx:HAYga1v62fmNUt-G41-kyj2oCEmsMPPq_wbK0PjbR_gY6iOhP24wJw>
    <xmx:HAYga5Z50X1sEc5e_N3RS7JLiqq1O9SiuHvQ7TZO6N8Xg32vOwbS-g>
    <xmx:HAYga3z_vf1yEXGpH-W4x5fxUZpBcFvL4myeNNTC_eIKZ0DtSaQWOA>
    <xmx:HAYgaxg0jco7UUgi6VI2HAZd0dSrKS1QvEKpEWV8qoHxupv0vkHAyQ>
    <xmx:HAYga5fGpYETLdLkg67ZTl9v_LiQK7SAJzAPoar8gf9ljN7emaY3omAn>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 3DE9DB6006F; Mon, 14 Dec 2026 10:07:08 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AE52JQJOoZFN
Date: Mon, 14 Dec 2026 10:06:48 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Carlos Maiolino" <cem@kernel.org>
Cc: "Darrick J. Wong" <djwong@kernel.org>, "Christoph Hellwig" <hch@lst.de>,
 "Dave Chinner" <dgc@kernel.org>, linux-xfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261214-b4-xfs-syncfs-flush-v2-0-d7d5dbbddaae@bacik.io>
Subject: [PATCH v2 0/2] xfs: flush device caches in syncfs to avoid data loss
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

v1: https://lore.kernel.org/all/20261211-b4-xfs-syncfs-flush-v1-1-39928fd6a012@bacik.io/

v1->v2:
- Don't flush again if the log force already did, as Christoph suggested.
  That's the new patch 1.

Hello,

syncfs() on xfs leaves it to the log force to flush the device caches, but
that does nothing if there's nothing to log.  A power failure can then lose
what syncfs() has just written.  Patch 2 fixes that, and patch 1 keeps us
from flushing twice.

These are the flushes that one syncfs() does on an emulated NVMe disk:

                        for-next    v1    v2
    something to log           1     2     1
    nothing to log             0     1     1

If the log force only waited for an iclog that somebody else wrote, we
still flush again.  If it was already on its way to the disk we have to,
since for-next loses the data there as well.

This doesn't flush the data and RT devices in parallel yet, we can do that
on top.

generic/816, which I sent to fstests, fails on for-next and passes with
this, and there are no new failures in the auto group.

This is against for-next.  Thanks,

Josef

---
Josef Bacik (2):
      xfs: report if a log force flushed the device caches
      xfs: flush device caches in syncfs to avoid data loss

 fs/xfs/xfs_log.c   | 11 +++++++++--
 fs/xfs/xfs_log.h   | 10 +++++++++-
 fs/xfs/xfs_super.c | 32 +++++++++++++++++++++++++++++++-
 3 files changed, 49 insertions(+), 4 deletions(-)
---
base-commit: ab1a77ab136c24fdbc81291530963d2be5d482d9
change-id: 20261214-b4-xfs-syncfs-flush-a8cafebf373b
