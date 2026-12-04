Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350330;
	b=2qpvfXlpFpYd0jaX8aHPekyHeSSeH6SysoMwoz40G8UQJ6g5eDhqOSKQkz8tkjYZQZ3e
	 cmbOb7i48hE/e819BvQw7C0M57sWkk87Wyhfp1Vsn3KrJZSbcyvAG33yhKkQ5pCbNttbl
	 TEjyb+RJSoDCeW7ZHnyKjD5JyScDS/SfnDohzvZEEzO8Mg/aUDBhymEXg7BkcX1Z4TGht
	 S6y1kIgBKYOPhz1RgRsBMq6tg36+GS8A8duAohTPD6WbEN2iO1o9/ViMBs2KZSsFqKMmk
	 q+KnhnM0dSKlX0tns0+TnQUrUbhKSwAzPBqPMCLcC/9+r/ptev3/bKT+IIz1MybyKng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350330;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=AFKQwnE01dfzdZ/SKMww+hrPcNLUNV2e0NTFUaIfslE=;
	b=kfjWZJtv62VaeJC46c7/MBEPyNjrfT5nbbYBh+wWO3ExSE8Kh1ofoHqmeqItK7P3KGxE
	 6Gqnc2e9y6/EIHw+2joIQTpYHfHh39erCq8ygsuxEFfl+9GiZU5HJAVqX/rHG9qeCv08g
	 Wb3eMsIFs9wZ46PPho5uol2MgFrzBo3GSkPdtUVo9oCEV5XpYeCrLhYFobdGr9y3PO8cR
	 6FjIrBjgCSYxYcy7ZK0/Z9ThKQY/FFQxmha+Eq4gZmhZDUJgEgkcdOA/ujP/O0tiz0ntX
	 g/ViJ64QpBKrwH0ZripBeGShD1hK1FPuEb0octxKRHM3oic88cXu1oAcRpAoN0pv+lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ldiu6Rvo;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74732606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:12:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74732606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ldiu6Rvo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=AF
	KQwnE01dfzdZ/SKMww+hrPcNLUNV2e0NTFUaIfslE=; b=ldiu6Rvo4mPT84fZhy
	3xC+rBuQt1kXwLDH7xfvKTkmccMnLJR+eTOzsOdnaylWS1/8WnofmWAHn33DNKMa
	b+gbj6EF3PIa9dsb3qQ4nw51YUkYfAVCA1qGYX/6AUVple6iqCHg73qwHaRTymSC
	vVR6b9z+QhNzUvADLXEI1BXtc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wDnzxFOIRJr1nHbLQ--.44818S2;
	Fri, 04 Dec 2026 10:11:27 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>
Subject: [PATCH] nvme: handle the compat submit-I/O command without copying tail padding
Date: Fri,  4 Dec 2026 10:11:24 +0800
Message-ID: <179635028452.74470.12081064276340771080@163.com>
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
X-CM-TRANSID:_____wDnzxFOIRJr1nHbLQ--.44818S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGw18uw1fXFykuw47CF1kuFg_yoW5Wr4xpa
	1UWw4DCrs3GF47Z34Uta1DAF95Gwn2g347tFW0yayFvFyYvFWxuFs5Kas0qr98GF1kWF4x
	ZFWjvryaqr4rJaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pMSoGrUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7Q+6g2sSIU+QWAAA3E

On ABIs with less trailing padding in the compat submit-I/O request,
the encoded command number differs from the native one. The old compat
translation handled that command separately. Commit 89b3d6e60550
("nvme: simplify the compat ioctl handling") folded the paths together
but guarded the compat case with the bare COMPAT_FOR_U64_ALIGNMENT
name, so dispatch misses the request on those ABIs.

Use the configured symbol and copy only through the last shared field,
appmask. The commands use the same field offsets; accepting the compat
command should not require access to native tail padding.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 89b3d6e60550 ("nvme: simplify the compat ioctl handling")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built ioctl.o on x86-64 with GCC 11.4 and W=1 (CONFIG_BLK_DEV_NVME=m,
CONFIG_COMPAT_FOR_U64_ALIGNMENT=y). No runtime or hardware test was
performed.

 drivers/nvme/host/ioctl.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/nvme/host/ioctl.c b/drivers/nvme/host/ioctl.c
index a87c9ca9d06cea703701e40682428dce40a33e71..35d7e0a9b1c96ce7a1689f1b24231a39356a5936 100644
--- a/drivers/nvme/host/ioctl.c
+++ b/drivers/nvme/host/ioctl.c
@@ -242,7 +242,7 @@ static int nvme_submit_io(struct nvme_ns *ns, struct nvme_user_io __user *uio,
 	unsigned length, meta_len;
 	void __user *metadata;
 
-	if (copy_from_user(&io, uio, sizeof(io)))
+	if (copy_from_user(&io, uio, offsetofend(struct nvme_user_io, appmask)))
 		return -EFAULT;
 	if (io.flags)
 		return -EINVAL;
@@ -595,7 +595,7 @@ static int nvme_ctrl_ioctl(struct nvme_ctrl *ctrl, unsigned int cmd,
 	}
 }
 
-#ifdef COMPAT_FOR_U64_ALIGNMENT
+#ifdef CONFIG_COMPAT_FOR_U64_ALIGNMENT
 struct nvme_user_io32 {
 	__u8	opcode;
 	__u8	flags;
@@ -611,7 +611,7 @@ struct nvme_user_io32 {
 	__u16	appmask;
 } __attribute__((__packed__));
 #define NVME_IOCTL_SUBMIT_IO32	_IOW('N', 0x42, struct nvme_user_io32)
-#endif /* COMPAT_FOR_U64_ALIGNMENT */
+#endif /* CONFIG_COMPAT_FOR_U64_ALIGNMENT */
 
 static int nvme_ns_ioctl(struct nvme_ns *ns, unsigned int cmd,
 		void __user *argp, unsigned int flags, bool open_for_write)
@@ -627,7 +627,7 @@ static int nvme_ns_ioctl(struct nvme_ns *ns, unsigned int cmd,
 	 * Just accept the compat version as all fields that are used are the
 	 * same size and at the same offset.
 	 */
-#ifdef COMPAT_FOR_U64_ALIGNMENT
+#ifdef CONFIG_COMPAT_FOR_U64_ALIGNMENT
 	case NVME_IOCTL_SUBMIT_IO32:
 #endif
 	case NVME_IOCTL_SUBMIT_IO:

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

