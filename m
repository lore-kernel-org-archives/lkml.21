Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191597;
	b=O3rgFfiL9kH7jEORUNibndIBbVMbjlg92VnGc5s85obV+t2NoTe4EU9zaumSo6os6T9p
	 9aQe5X+cuRZZLblI19TK4PKQINV6eGNoN948GN/EZFAXVpidUoWujaADVVXj7GiRwhvz5
	 Q5ICN18ZfOwhwhkeclQ0oiD8zYW9QFYh+V0Va9W60Td/LSE2SusPStHvejfCg4zlsTcj3
	 7RC16BTkLM4OVisZo5qrVqhh/xILCFOSvLQgiQ1A8EkG5d6a+yPfyJtR+7HEIwqTOPOZX
	 vgHp3BXXYtAYO2m6oRUP4lhvThE+6LuakhTnTJibQ724bWjAtB01kDSZxARuhTAI0yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191597;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:Reply-To:MIME-Version:Content-Transfer-Encoding;
	bh=8W/YI1Hcq4b3vK7Vu8zGDlZiuKzIK9PK1kMEVIkOpw8=;
	b=EHn69r2yfP4x4ngkWhNaMy6NXUbnqfqhe0kIGoF3RSbFH2HJk+usdDz9nEsuxKflwpKm
	 iNjB5xumhwhe5iTb5pjbOpm1KmtkX3MRXwH4R3sa0Ep5a0tl4X9FRekU0Sj5h8YjZMxHH
	 aumgGrK5gi/KJBJRl6Q6dLDwfBKSheGnHCcnNNbHYlH75LW6YvaYlRnHPS8z7VZ0Hrflx
	 9CswM/+4nl/ZmcsfprGbwIVQw9Y4knpb7MNYw2vFlCvpla9KBlZh0qgI2kOkutFSLvftd
	 47bWS6c95jd+ecT/LkzN3B9KU/Ht4O+O+hu1B4O0bo/y+4Y9nCd5gAX7hr2pQ7nVkIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ownmail.net;
	spf=pass smtp.mailfrom=ownmail.net;
	dkim=pass header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b="X/CVpylV";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="PibpF/UP";
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3ACB606A32E
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 06:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3ACB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ownmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ownmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ownmail.net header.i=@ownmail.net header.a=rsa-sha256 header.s=fm3 header.b=X/CVpylV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=PibpF/UP
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 30E9F140019B
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 01:06:36 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Wed, 02 Dec 2026 01:06:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ownmail.net; h=
	cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:reply-to:subject:subject:to:to; s=fm3; t=1796191596;
	 x=1796277996; bh=8W/YI1Hcq4b3vK7Vu8zGDlZiuKzIK9PK1kMEVIkOpw8=; b=
	X/CVpylV5ai5z8SAfY0fNfPO/rDUqgBZ/kWbal2NtuHoWQ3laPl6BW4ariWjiKCX
	PHtWp2oTaqECCaGhxVzZ1vTup/AKEtgAZz2rnqWxSN7Zz1jUDx6NZFjsd995YoZ/
	AiYwO6dKj+XUcICx1kPMkwHBARgcyI0X1bDh26TKyLFpV2fs+L16sLXhuslbeCgs
	7DRVd1WLQURQ8kn3wZdfSdGAz9WW+spearP0Um2UX5IzsR5cX9FwK/f3eWNlKFZY
	P6+/vWRGkz3HnKX8MwQ2a7U9nDpZKyUGs2M0kAuq5eDYIje7tkIgLJw4k3mr4fyZ
	iij2RHM5zDGaTNPXjOCl5A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796191596; x=1796277996; bh=8
	W/YI1Hcq4b3vK7Vu8zGDlZiuKzIK9PK1kMEVIkOpw8=; b=PibpF/UP0b4Wb8Npv
	B7sEU1s6DLZXeIPRBTj/p3Q8u8X4rJRNF9WQ3QvpC0B0TQZiuuX9eIWUMy4TnUbX
	DnKO/1PDVBtnZH3rK9Op+FIQ0da6PiCNRSsI6XKj3bZaltmeTakfL+qZlItX3h/c
	Q7Lr2Iw1vUaqFOzvl9ZcwskAAPRxziNHDmsuiZ/NM39vI4MPkqTcMDoE5q1/t3Ig
	hB13CjEmm9/z94zEdEi0nyKSIBhSdc6y9Yoa//EKBXE3pgOAncEnAYXgWMmYlZR2
	3QFsrE91W7Vh3SzaxZyGrHXsf3wAwRJIlPdiFu3PCJ3/eAal/IrkCUND4Si221Za
	iolXg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ownmail.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796191596; d=ownmail.net;
	mf=PG5laWxiQG93bm1haWwubmV0Pg==;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:mXvcHgPPpNCwI3xD+awJ3579XF8u7BupqWcSpqtKmfrjIck
	iRA5kpM8tyeSCpOEL1cNsXkBGal2sEmVcVuu6d9EC7OofFQ2f5yzChAFNHNFRQzT
	8tHU3IU+NUGe3eSx3/9bunfhzAxNIPw3xE4FdK+MHJ9HvNcv/09jw+SBs2cRBbYp
	f3CHPUO0XDtkOucPlX+YhexXF+7uXqzYFv9prWSbI7QLVNrg5hfJuZfLyLpp8h2B
	HH4CilJELwdLpeLzRXdnQffoSUoJigi8TugSiWojWdhWRuo3+Z0OCfPlmMUQE4bh
	QDX1vgR1uWLDW2X5Ku1r0+/24JEsihfe34MXA0Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=content-transfer-encoding,date,feedback-id,from,in-reply-to,
	message-id,mime-version,references,reply-to,subject,to;
Message-Instance: m=1; h=sha256:pC0N+jzk4W1hSeDmB8bQPlIul2Xc78CznmXxxAfX7K0=:IAvBkurk0GCZR2Jsf/WTb76JzuLQs2k4/AaJFs+AkiA=;
X-ME-Sender: <xms:bLUPazBJ9-6Vr-SnldYXRYwobLAOPI80PhR_McubuCKXmSLutvDTEw>
    <xme:bLUPawde66nfRrc-oucfeJqBKgHMZvCTKbzkMgzECKZMD8wCPm-s_nY9K0qjvJaoK
    J1mw21BHZJzyp5Xn0TBcbM6oJ5En90N6WvTqodfIK9r8DXkMg>
X-ME-Received: <xmr:bLUPa0O-RwwmTTojixWstYdMQ4LxSM3daJDy--ablK56ybEor242GL0EMqyV0rDEmQ3Ts0m7Mn4EoZvahVP7M5Ay7lxM9Io>
X-ME-Proxy-Cause: dmFkZTEuzR68cHjd8nWRaWdiMzIoJggRquWkvditDYzDSPfNMxslLV/hzwpE3ZfuQFVDT8
    jF+arWAZUhhgPqkXxN+uG2PxlQvRjEhZUhR+QFfKBLNCTGARptn1bax40+KtqUet0zUnIJ
    3s18rG/bwuuoDtufzzjZw1/LgAsOCW1eQTVp9y+RPTY0arf6MQPyX4ULMWbM7gROxBVUwz
    qmPzomf0CyUwiBRpG0/dMb32JZeqvWUNmy4RXKKcCGaMyeL5ldA0j7fCjg7CLoRNOD+GW4
    eJrVry6N5euFeMlr4jOiadavfAWf2fYmPigBN6ZtHYdC9ttVYOkJ1ZH5efIFhu65m/IGPN
    Tb+M1ae1kWsm89KH0GoLsPrES1zrgg+6zhkfcZjlOfChexzUEXHi1/fS0iOzy0PlWHMQSK
    cZUEhq3fsrK/j1+qc1YxU98K+2S9Zyf36F4s4hm2JUz0wmrwRkdEDRHktbXOMQ/C/24zG0
    3ce9lW31SDKEPJnxkXUuSXGMXUYY5ytp85DotZb/kS4niVREPnGFCgg58g3GAam89vwHSi
    AGOrJKID0RXkZU8cRpmLOy4OdI/DAiyVm5EI9r+FjOOpEgHC3lE0TESwhghCR7jgIIuLTi
    3vxHUjF2Q0HLKxb7Xmtv9SblhOEY8YT64UGgKS6uHBie4g9UbHYSJpnaCC2A
X-ME-Proxy: <xmx:bLUPa661tZcnfXZLGqtyoZKj0V2lgcAikvB6IIyrmQiy7uP-0_yH2g>
    <xmx:bLUPa4KkJdsdJYXwbcy5MAHyqXNsOhmGJ6wFjV4SJPPqVFJ7u36wuA>
    <xmx:bLUPa0fEVka3XyzDJ-P-N5X4yDjo0vvpBhVYMNy-lPWKLBhbGSzXWw>
    <xmx:bLUPa7dlvHmI-eyZQgB4w5bxZxlppM8ICA-1vfg7JurOElFKnlNSrw>
    <xmx:bLUPa6DMWuXMPGsuTCN6ZZuPz_NEjoxX9VXieDmJBSNhn3fnLyEM3A8A>
Feedback-ID: i9d664b8f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 01:06:35 -0500 (EST)
From: NeilBrown <neilb@ownmail.net>
To: linux-kernel@vger.kernel.org
Subject: [PATCH 7/8] vfs: change vfs_lookup_open() to use do_open(), not vfs_open()
Date: Wed,  2 Dec 2026 17:05:07 +1100
Message-ID: <20261202060607.2627366-8-neilb@ownmail.net>
X-Mailer: git-send-email 2.50.0.107.gf914562f5916.dirty
In-Reply-To: <20261202060607.2627366-1-neilb@ownmail.net>
References: <20261202060607.2627366-1-neilb@ownmail.net>
Reply-To: NeilBrown <neil@brown.name>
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

From: NeilBrown <neil@brown.name>

The vfs_open() call misses permission checks which should happen before
an open is attempted (atomic_open does separate permission checks).
This can be addressed by using do_open() instead of vfs_open().

Much of the code in do_open() will have no effect as the relevant
LOOKUP_ flags aren't set.  Truncation will be done (which nfsd is not
expected to use) along with some audit logs and security hooks.  The
important benefit is getting the may_open() check.

So change vfs_lookup_open() to call do_open(), having first set
op.acc_mode to the appropriate combination of MAY_READ and MAY_WRITE to
be checked by may_open().

Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: NeilBrown <neil@brown.name>
---
 fs/namei.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/namei.c b/fs/namei.c
index d7980391a40d..c685fbe7671c 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -4729,6 +4729,9 @@ static struct dentry *lookup_open(struct nameidata *nd, struct file *file,
 	goto out;
 }
 
+static int do_open(struct nameidata *nd,
+		   struct file *file, const struct open_flags *op);
+
 /**
  * vfs_lookup_open - open and possibly create a regular file
  * @parent: directory to contain file
@@ -4785,6 +4788,9 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
 		op.mode = mode;
 	}
 	op.open_flag = open_flag;
+	op.acc_mode = ACC_MODE(open_flag);;
+	if (open_flag & O_TRUNC)
+		op.acc_mode |= MAY_WRITE;
 	dentry = lookup_open(&nd, file, &op);
 
 	if (IS_ERR(dentry))
@@ -4802,7 +4808,7 @@ struct file *vfs_lookup_open(struct path *parent, struct qstr *last,
 			error = -ELOOP;
 	} else if (!(file->f_mode & FMODE_OPENED)) {
 		nd.path.dentry = dentry;
-		error = vfs_open(&nd.path, file);
+		error = do_open(&nd, file, &op);
 	}
 	dput(dentry);
 
-- 
2.50.0.107.gf914562f5916.dirty

