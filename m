Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033666;
	b=T8n67Nxyl1eIElWGqB5AWPrXylPNZXsbk3UdB8lu2EbXrET/cgvsVKOAiURxvJHfqOgo
	 nH1YZ9v5AOWasYX8CxDLR2L53/tSlARAzRJWYobQNIiG4Gpk6EGTvawi59pxrIbEssnSx
	 Aqltr1j14MikFGQfuHK/e4mj8qmsSeSUkutHdSI4phgT3+sUjqD4VHTXv8fmOwzfnguJy
	 wRF7j+BAULT0sua8m5u+dQxd1SaBkZVX+M9obeoAGICBJiNQeij7DOHoXJ17htg7vXIfF
	 zlwKc7+C+xo7RMXGiW3FGp2D6YTsimxY2jyxjJnAuoNv8bq9qmf2GmKubLKs5amD9sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033666;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=VHwuzlq/M0RF51rfR5KqGxYDBJmyzZGKf9hkwHp+Tzc=;
	b=yv20/Nq+hbZUjaRO7D64Hk24st8SJp1738kXo+UzM5D92rdtbRSWZkK3QPzU8Uj9jM2M
	 NQzZB6Fn0quBIv76Zgc/ktsN7OmQ0rr+YYEIn6CZQR85k/LNGgO6j7Zf6+kmf5bBURd+e
	 pU+/gsrS3JMb57nlEEro7E8MswaT63oG2b7GRJ1RjEU+kP38k5GNtMPSScR4OJhZy4L59
	 Up6lhudEDRS1txJZntd1VDXXk7XCYnG9mqGnqy0/DlTmzqJabw99Dou8BMSbBhptccah0
	 C/XRceoLnyfrpHxbwZOxm5xcEVg80MrRMxqGL84ucjSLQ/fQbgKW8OUbnYjvx8UPZtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cs84kDTx;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57938606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57938606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=cs84kDTx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=VH
	wuzlq/M0RF51rfR5KqGxYDBJmyzZGKf9hkwHp+Tzc=; b=cs84kDTxwReGgn7RzI
	7+J0P8HOQbNPPGWC0S8jT+eUfnOfxorUPU6fhLTyhqW9sSFRfYu6gaRLAiXzPaU6
	hhU5+B78+C3d5i04eHLJj/wO1poEkmr8BRHsEx24eQoL+ClplGKhBj+s7HfAntIE
	RfYPBGu3vQcRM5yd/R1S/iaDA=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDXP_NeTA1reerOMA--.64535S2;
	Mon, 30 Nov 2026 18:13:51 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Hans de Goede <hansg@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org
Subject: [PATCH] virt: vboxguest: fix out-of-bounds access and invalid kfree in vbg_hgcm_call32()
Date: Mon, 30 Nov 2026 18:13:49 +0800
Message-ID: <20261130101349.1379461-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wDXP_NeTA1reerOMA--.64535S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KrW8uFW7Kry3Cw43XFy5Arb_yoW8ZFyrpr
	Wfta4Iy3yrXa4Yvr1Sqwn7ZFW0934rZF9Fgr4rG345ZF1DA3yqyF4Ykr45KFZ0va1rtr10
	vw1fWr1DCF98Gw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jp0PfUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7h9ImGsNTF-MBAAA3c

The copy-back loop in vbg_hgcm_call32() advances parm32 and parm64 in
the for-loop increment while also indexing both arrays with [i]:

  for (i = 0; i < parm_count; i++, parm32++, parm64++)
      parm32[i]... = parm64[i]...

Because each iteration advances the pointers and also adds [i], iteration
i accesses element 2*i. This goes out of bounds once 2*i >= parm_count
(for parm_count >= 2) and leaves parm64 pointing past the start of the
kzalloc() buffer when out_free passes it to kfree() for any parm_count > 0.
On user space reaching VBG_IOCTL_HGCM_CALL_32 via /dev/vboxuser (root-only
0600 by default after VBG_IOCTL_HGCM_CONNECT), this causes invalid frees
and out-of-bounds copy-back accesses.

Remove the pointer increments from the loop header so indexing uses [i]
against the original base pointers, matching the copy-in loop above.

Found by LLM-assisted static analysis. Compile-tested on x86_64 with
CONFIG_COMPAT=y and CONFIG_VBOXGUEST=m, and runtime-tested in QEMU+KASAN
via a kernel module harness exercising vbg_hgcm_call32() for
parm_count=0..4 (invalid-free and slab-out-of-bounds before the fix;
0 KASAN findings after).

Fixes: 579db9d45cb4 ("virt: Add vboxguest VMMDEV communication code")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/virt/vboxguest/vboxguest_utils.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/virt/vboxguest/vboxguest_utils.c b/drivers/virt/vboxguest/vboxguest_utils.c
index 1c02b3c0d..f9e1d1fea 100644
--- a/drivers/virt/vboxguest/vboxguest_utils.c
+++ b/drivers/virt/vboxguest/vboxguest_utils.c
@@ -717,7 +717,7 @@ int vbg_hgcm_call32(
 		goto out_free;
 
 	/* Copy back. */
-	for (i = 0; i < parm_count; i++, parm32++, parm64++) {
+	for (i = 0; i < parm_count; i++) {
 		switch (parm64[i].type) {
 		case VMMDEV_HGCM_PARM_TYPE_32BIT:
 			parm32[i].u.value32 = parm64[i].u.value32;

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

