Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798828857;
	b=v83OwblkHxnhGqrnWQ9zkjIGy8iY1J1xVkQX/hKKs/0fp+NihH+2ikY5TlF2BX08K+R5
	 C3a0ryJKCqBYRW+QRHId5CE10gQNpK+rdoQpqhdFdPf0bfzJpZX04eym2C9/uh9iAgOe6
	 Uh2Axm+OOMD+HO3bnwvCWK9JGeNupIN0YaDMH5t/A3P2jOKCo1oLjXEnv7ScBSrAfmUPE
	 ywM8zF6+VRqmvP1k5VPtjY12rphN7QvMXMRY/rL9Kel1I/zqz90pB1GBUJsjbdFow7+Nz
	 sw/49M5khUbeIYTEeQO1KGKlTl6E4Kf4SY2SOL8nRYLVCw9fkKPYhiXZdO8/cBc6FOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798828857;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ts+GRgOp2U2eOprKyc0DbVSYM+0xyu3tii6Cdww+yLY=;
	b=PzCMdLHaGLdMBAmUGt6Z0Ygol4OjQJ/Ived096Fr+1j1xLJSwfC23iHdiNJIr3OAy1tl
	 354d6+Tun4nrGw3FweN3SvMPHomu1N1KFj8mch/WUwO2w3bwGwtbZ2cF57ImduiHgFEMc
	 lDrGxBGlcBJouz1NsWNbuPBjJskLQsQnnzJStDI/Nx5L5uPZ58L0gZGCgT4Esv9FgtPKz
	 tFwDd24Sp0P1M0HpBwIewQ7+v/w8QM1Nb3UBtJ742DiGYQvRoWsEjZranaZSFtfv9T9jq
	 6QqlhsVZZ9kB++WUi3uH5og6Xoj5HXzROe5ERownaa5C0ZfPzKPFzuluV+XcnlygrYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=igak81as;
	arc=none smtp.remote-ip=95.215.58.172
Received: from out-172.mta1.migadu.com (out-172.mta1.migadu.com [95.215.58.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B4E606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 18:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87B4E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=igak81as
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=b9CksEzHq1kiPxl6r3upR5zz3B/ak+31hVoDuMF3Yng=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798828854; v=1; x=1799433654;
 b=igak81asJ1Nkgrdd7pn0kZ7az4jx3pzwrvnps/fuKCkKMDtL+OKt7GATU68a67i8zJKzQgpp
 KBs1WFaGL43QHAGMNmJ8B1wfzyXR7ZsvK6mLM1i0c9wqslZsjVM8bRAhdfGwFLrPPBH+HVyz7j2
 Woc6ekH7svKeAuGPSWlzj608=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5537b56147eb3f88;
	Fri, 01 Jan 2027 18:40:53 +0000
X-Mizu-Trace-ID: 5537b56147eb3f88
X-Migadu-Flow: FLOW_OUT
From: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
To: hare@kernel.org,
	hch@lst.de,
	kbusch@kernel.org,
	kch@nvidia.com,
	sagi@grimberg.me
Cc: sreeraj.kurup@linux.dev,
	linux-kernel@vger.kernel.org,
	linux-nvme@lists.infradead.org
Subject: [PATCH] nvmet: pci-epf: Check I/O SQE and CQE sizes
Date: Fri,  1 Jan 2027 18:40:04 +0000
Message-ID: <20270101184004.2177-1-sreeraj.kurup@linux.dev>
X-Mailer: git-send-email 2.55.0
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

The driver uses fixed-size buffers to store NVMe commands and
completions.

Currently, it only checks whether the I/O SQE and CQE sizes are
smaller than the expected structure sizes. This allows larger
sizes, which can cause memory access outside the allocated
structures during queue entry transfers.

Check that the I/O SQE and CQE sizes exactly match the sizes of
struct nvme_command and struct nvme_completion.

This prevents out-of-bounds writes when transferring SQEs and
out-of-bounds reads when copying CQEs to the host.

Fixes: 0faa0fe6f90e ("nvmet: New NVMe PCI endpoint function target driver")
Signed-off-by: Sreeraj S Kurup <sreeraj.kurup@linux.dev>
---
 drivers/nvme/target/pci-epf.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/pci-epf.c b/drivers/nvme/target/pci-epf.c
index 1b763effc133..a111ac63ce8a 100644
--- a/drivers/nvme/target/pci-epf.c
+++ b/drivers/nvme/target/pci-epf.c
@@ -1864,14 +1864,14 @@ static int nvmet_pci_epf_enable_ctrl(struct nvmet_pci_epf_ctrl *ctrl)
 	ctrl->mps_mask = ctrl->mps - 1;
 
 	ctrl->io_sqes = 1UL << nvmet_cc_iosqes(ctrl->cc);
-	if (ctrl->io_sqes < sizeof(struct nvme_command)) {
+	if (ctrl->io_sqes != sizeof(struct nvme_command)) {
 		dev_err(ctrl->dev, "Unsupported I/O SQES %zu (need %zu)\n",
 			ctrl->io_sqes, sizeof(struct nvme_command));
 		goto err;
 	}
 
 	ctrl->io_cqes = 1UL << nvmet_cc_iocqes(ctrl->cc);
-	if (ctrl->io_cqes < sizeof(struct nvme_completion)) {
+	if (ctrl->io_cqes != sizeof(struct nvme_completion)) {
 		dev_err(ctrl->dev, "Unsupported I/O CQES %zu (need %zu)\n",
 			ctrl->io_cqes, sizeof(struct nvme_completion));
 		goto err;
-- 
2.55.0

