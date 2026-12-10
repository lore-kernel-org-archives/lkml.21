Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904302;
	b=nTZw+NWP7I8l1Q3LZ9BVzY3byFmb04v3IRFgJCDRvX/c+c8NcfpuRZJ58RjXFhjadW1m
	 Tic6BSRqCoi9iDkTvbCgpWcRgNL9jAzkeD2eNb9ir5Gb3xVIEN5LpO1YlC6hFEEjOxe22
	 x/vIfVSrtC5RcMveyZlvVhc2e3cUCLXjjeDLx9wNWDOQ0FEFSmIAgXsUf6wphU7Ey32kF
	 bCNJPVJAmeovVJRirtODhvegcpB6qLO+SaScRi8D9QL+5+jntcAYRP7Sv7Oldwh5Ic23b
	 SeGbM7dnfVG9k+ju/WjlT2KH6yMxCUYab08OPApG1781TtPV+Lz8ImDBFcRY9cBmYpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904302;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=m7PMuLLbPGjTuaSkMn0kHcrpon5cOnr7k3YKExnwCaM=;
	b=OPzJtX77Mzd2qGTY/JxNpvj+AGBEOtvW+NlfsUrd9q1gPpe0zyS//dsn61OsgIiFyYxb
	 MWPBpaj5fAY7ezKaYE4LIAwrbXs7DfyLcCw2lfgR5rT61PH4t0L08LiDiGcoEFOu8/dvR
	 MxY7MyAWONets1UdF7yybUvYNKhFVtEeK7aPYLi4w0lTndWcC0fnYvLO3vhI/P7XaAeeq
	 zoHmdjsOzpcF3cd3lVIHC7yk2pz0QkbFvHNF7eoyZaxE3m5KzlAp3EwDjlOTBiPpSbt5h
	 BekmEcD/z51n/Md9tEy4EOmUw3dMLCsIgeevk2r75uP1/aNcY5EzvlLTPTYIrdiLy8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=cqZkJ5VV;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A05F606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A05F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=cqZkJ5VV
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jlWbv2PCfz5B0sp;
	Thu, 10 Dec 2026 20:04:59 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796904299;
	bh=TVsV0SIC6+yPUcYj5yjIn7i2evQCOGVI1U2WDdf8YGI=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=cqZkJ5VVixXKAOkDIC5aXtXQp1S9+hyZ7HZWGAHdVJtCfy4KWnMgskoNDyTTpVq8W
	 ZCYPyzEWbXLWyYUJki6+A8jw9oMjJqcgS+Kb57EkxpNz1C0OwLkaMK1qeK3hmRJtwD
	 pj3nSOfuuyW9eQsIJGMiPMjDuyLMcUOjhwN0rXVjdEL6MkMDr8ehNnQodOA5SH0o4a
	 aO35ZrrLcrHtuNKTNrGeDhWUR6EAoVxUV6yypUIcx28gntsFVrXpbotiH1ufYaN1CQ
	 YnTVsZUbDRotnMx0YnowWZ/nc277YYRLUy/vGPZjb9IfJm60WYfDPwwhgYZaIP0kWn
	 yoVvn5V6VLbnA==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl2.zte.com.cn with SMTP id 6BAC4pIH084479;
	Thu, 10 Dec 2026 20:04:51 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 10 Dec 2026 20:04:53 +0800 (CST)
X-Zmail-TransId: 2af96b1a9565897-3e679
X-Mailer: Zmail v1.0
Message-ID: <20261210200453902y8qtWwzwhuGZMgJhLgjdl@zte.com.cn>
In-Reply-To: <2026121020045001645aP2E9TMDXIRBK7EzwvE@zte.com.cn>
References: 2026121020045001645aP2E9TMDXIRBK7EzwvE@zte.com.cn
Date: Thu, 10 Dec 2026 20:04:53 +0800 (CST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <kbusch@kernel.org>, <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        <linux-nvme@lists.infradead.org>
Cc: <linux-kernel@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIHYyIDIvMl0gbnZtZXQ6IGJvdW5kIHRoZSByZXNlcnZhdGlvbiByZXBvcnQgdG8gdGhlIGhvc3QgdHJhbnNmZXIgbGVuZ3Ro?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6BAC4pIH084479
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Thu, 10 Dec 2026 20:04:59 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1A956B.000/4jlWbv2PCfz5B0sp

From: Shao Mingyin <shao.mingyin@zte.com.cn>

nvmet_execute_pr_report() takes the number of dwords from the command
(cdw10) and allocates that many bytes without comparing it to the
length of the buffer the host provided:

	data = kzalloc(num_bytes, GFP_KERNEL);

A host can ask for 0xFFFFFFFC bytes with a 64-byte buffer.  The
allocation either fails after the page allocator warns about the
allocation size and the command completes with NVME_SC_INTERNAL, or it
succeeds and nvmet_copy_to_sgl() fails with
NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR.  Either way the command
fails only after the allocation is attempted.

Use nvmet_check_data_len_lte() so the computed report size must not
exceed the host transfer length.  The helper returns SGL_INVALID_DATA
for SGL commands and INVALID_FIELD for PRP commands, with error_loc at
dptr.  A host buffer larger than the report remains valid: 781066
("nvmet: zero the reservation report tail beyond NUMD") handles that
case and zeroes the tail, so only a report larger than the buffer must
be rejected.

Fixes: 5a47c2080a73 ("nvmet: support reservation feature")
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---

Tested on 7.4.0-rc5-next-20261204 (QEMU/TCG guest on ubuntu01,
10.57.165.8, gcc 10.5.0) with a 4 KiB file-backed namespace exported
over nvmet-loop with resv_enable=1.

The guest sends a Reservation Report (I/O opcode 0x0e) with a 64-byte
buffer and NUMD 0x3ffffffe (4 GiB - 4 bytes), with a 4096-byte buffer
and NUMD 15 (64-byte report), and with a 64-byte buffer and NUMD 15:

  unpatched                            patched
  4GiB NUMD: status=0x6;               4GiB NUMD: status=0x600f
  WARNING at ___kmalloc_large_node
  4096B buffer: 0x0, tail zero         4096B buffer: 0x0, tail zero
  64B buffer: 0x0                      64B buffer: 0x0

The 4096-byte case exercises the tail zeroing added by 781066
("nvmet: zero the reservation report tail beyond NUMD"); this series
keeps that behavior.  A NUMD whose 32-bit byte count wraps may still
match the transfer length; when it does, the wrapped size is allocated
and copied, so the allocation bound still holds.

 drivers/nvme/target/pr.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/nvme/target/pr.c b/drivers/nvme/target/pr.c
index 0dd9d7e3ba7c..fb0b9dc77037 100644
--- a/drivers/nvme/target/pr.c
+++ b/drivers/nvme/target/pr.c
@@ -864,6 +864,9 @@ static void nvmet_execute_pr_report(struct nvmet_req *req)
 		goto out;
 	}
 
+	if (!nvmet_check_data_len_lte(req, num_bytes))
+		return;
+
 	data = kzalloc(num_bytes, GFP_KERNEL);
 	if (!data) {
 		status = NVME_SC_INTERNAL;
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.27.0
