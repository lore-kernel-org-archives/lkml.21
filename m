Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797077430;
	b=TXPq9sci5jfQyMssq0d1jP9z+oh1xSbOSR0kI0/bR9YHYm9XVreCHti3RCL0N68byqMl
	 6jEFpEUHNSkuQFCuGYSMsNOWICxXwPSxruoS/UW+5bZggmF1wSsk0Z98mVsmblReqVT6e
	 mAMksw67LZtTC6Qy27DEkbK1XtPtYNXkKOA17ASEx4BHlN1H7TjWNEIetn0cq/duxz8kU
	 lSAH1tqclbCmxfE9l+t1BxE2o64kPI1h3oQm0ifsHxUkDo5iki+9OMIwcRacyu7Yu6uc/
	 0sppJXB6gb5pv0nsTySJbJsrbuYDENyPEE95uo3y6y7iy7kTAwN9hxUIB19/etx4DNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797077430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=712AtSkS9yWfCFHgfWM9xFEv3k2zp+Ntdi1xnQMqV3Q=;
	b=bqKuJcbEk53ajcIrOG9pf8C/Ld/Iss7t/sHQGl3iuiIDC78i7kBNoF2sqxK5ERyilmxT
	 BndKDn5UW5hkD7WZnr6l90EgSjL2abEaBrU3x4mMFWeWv4MU627nis4Zgdnkj1W4BHgGK
	 Chf0APtDNnvOzzDP/Otvv/Rpe5t7rzPdFD3QonmUoDSo08F9mpXUHKWtvA47pAdeXOSak
	 CXpXDqdxC+e3cMNsyfVJpZbFAnDRD2Df/FhRarpyP7fKDCYlmZWKgD5GIIqfMJ8ZBkJhu
	 eXisCdSFhcaT4HdAao9NjsUo2WDxw4R7Cn8pHNXMY4S+KkmsltTsNUFpkQss3Q1Cxrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQUN5kYP;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D05DE606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D05DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQUN5kYP
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0326b7c07so1609085ad.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:10:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797077429; x=1797682229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=712AtSkS9yWfCFHgfWM9xFEv3k2zp+Ntdi1xnQMqV3Q=;
        b=hQUN5kYPfahluzoQkFe8wDtcUcjXuFB1ZssYvl+0TLouY/2wBm6eay6jEZ3GXQccLM
         DuclTEt8zD5+2usvXK599dzvChC6ul4ENO4At9D0jzctZG6ekBUDIneEFvjjk3RBra/K
         1109uvNqYa3la55DAx3VSZxVw88TZSRTPadW/A0g7D8k+hktWyih6xkxHSsDWo18HRP0
         dKqIrisQ+8zNB8xO1nA3Kl6n0QZjsZ3+8Gd/wCHVLtjTmxVa0qN/89gKHdEdO2Yh1zOV
         zuEeJsHKoETAJk8C/VEQQQLBqCt5KumJyGe1gfi+W5y2XtwLBzQA/iDcxqJNVJr/rLpY
         LHug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797077429; x=1797682229;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=712AtSkS9yWfCFHgfWM9xFEv3k2zp+Ntdi1xnQMqV3Q=;
        b=ip+74iO7A7vjRsGpDxCITv193shczal7fKoc2EuVVfQNoB5T7GyiNHxeZY6dXJnfDO
         SfdtKMbrqfkqBo25Exac/Zm2UgKMe4IyQKsfpLwwvzviXyTSv+gddqWEw6u9VHupX6LK
         NZBC7bukxRLtj0aVEOV2kYZJ+ilBhSJTCc0bQ8IDJHuxCa/Kl6fHQA28v04F/xYiM3hP
         qgqHdKIRxqSa5IceMHyHBe3jHxMWq1e1UBQQ4P7ln+KvvxvhfqZIbRzc5in5jwUIggoY
         E/eAyEv461WxpYq9jWFPFgEXR8q11j1bx4O1EHqgZccgTAR712P7kZsS6MFYr+NU/mu2
         V0hQ==
X-Forwarded-Encrypted: i=1; AL+hErEBdI35DcNKiEmXF+KQXtmeXm1xuj6/IH5wKNEo4VTXtTrNmOgzMYWcLT0lSbXg/ZQraaJ+J4aRDvfoblU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeMy79GnuCwIv/TSHbC8Uc8biFwDGWcXTFLztnT+dWl8hGVrSH
	Zg5fpPdIORN0B+ckRcw1ms50nkMdoacJs0w01GQfXJ81WJsJN/scAnGU
X-Gm-Gg: AZFdTZetbXlziH1LvCO5rRUjg7FjzP5ZQ/pdU8ghZZABhj0RlPnidwFJGCqt4XRlnc1
	bLso0DWgVliZUZVbwxX2dIqMt3OUgwTs8gsOXIc4kc5W6cNk8TqedY71g5cnczQDyb6dqE9NaBY
	M3xPwtkB/OkIhCOuKfG0oUJGfR1cmq8YS04uHeFDiolj4AV+i9qZ07SVf897w44fN6IPLwhufeO
	4AGagi0e3V1KwlQi+QWE4cDPW5g0yH4jQ0gfJvjcSkewWw+z5DrLOx1PlLOwcXjqdV+j6vfHOPg
	cD6ZU1Rs/4T+Nbk7CqMT+H5Rwe9uMCpE+PltGrARz5yIlIA51W3y2h9CrniVSI3KXVLO1l71HGQ
	8AD6sWyBnwIMx+Xwc+l1ybdIN/fjIxaWZOuUhaGtynEM+TOI/6oF/6IBONZ+8+NlwXe2qO8EHfy
	7Nfg+3h/BeVQ85rgJlQMyzCjKT0PGzoTeryqxFCQaKOUoUwn8iK4sB7VVdfPS9BTmz+GHTlgmF2
	0tHov7WZNwpKapHor5+EGF/qNVI9Lwe8dTHkClyLm/tNv7RVqHKjxlvitjLFCNmXAWTiHfuF+8e
	85TaQlwvhjk0WBHtT3NJX5NtG/kxfpDh4raJM+BOaHh19zyNuxoNvnfj+FA48IijKXFWhCVOUm3
	OqXtUiR1OBGD/XOD1/yKNElsUhpgHvu7Gep98
X-Received: by 2002:a17:902:f601:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f49a81ae9fmr30823585ad.1.1797077429020;
        Sat, 12 Dec 2026 04:10:29 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3078d61sm1989755ad.26.2026.12.12.04.10.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:10:28 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	John Garry <john.garry@linux.dev>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvme: log ignored AWUPF once per controller
Date: Sat, 12 Dec 2026 20:10:03 +0800
Message-ID: <20261212121003.325290-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Commit ac30cd304347 ("nvme: stop using AWUPF") stopped using the
controller AWUPF, and said it would "log an info message per NS" to
help users. The message uses dev_info_once(), so it is printed once
per boot, for whichever controller is probed first.

On a host with several AWUPF-only controllers, only one of them shows
up in the log. Under QEMU, with two such controllers, the message
named nvme1. nvme0 had the same 4 KiB atomic write limit and left no
trace.

Print the message once per controller instead. A new bit in
ctrl->flags records that it was printed, so more namespaces, rescans
and controller resets do not repeat it. Once per namespace would
repeat for every namespace on every rescan, and AWUPF is a controller
field.

Tested under QEMU 10.2.1 and virtme-ng on arm64, with three
controllers: two report only AWUPF (one of them has two namespaces),
one reports NAWUPF.

  Before: one message, for nvme1.
  After:  one message each for nvme0 and nvme1, none for nvme2.
          A reset and a rescan of nvme0 print nothing new.

Not tested on real drives.

Claude Code (Claude Opus 5.5, an AI coding assistant) found the
mismatch between the commit message and the code, and wrote this
change, this changelog and the QEMU test. I reviewed the change, ran
the test and checked the results.

Fixes: ac30cd304347 ("nvme: stop using AWUPF")
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
Applies to nvme-7.5.

Daniel Gomez's "Support for Multiple Atomicity Mode" series [1] edits
the lines just above this change. Whichever of the two goes in second
fails a plain git am, but applies with git am -3. Both orders give the
same tree.

[1] https://lore.kernel.org/r/20261203-nvme-mam-v1-0-edad0281b1f7@samsung.com

 drivers/nvme/host/core.c | 7 ++++---
 drivers/nvme/host/nvme.h | 1 +
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 1b6ca9fadbca..53a29f3db5b5 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -2077,9 +2077,10 @@ static u32 nvme_configure_atomic_write(struct nvme_ns *ns,
 		if (id->nabspf)
 			boundary = (le16_to_cpu(id->nabspf) + 1) * bs;
 	} else {
-		if (ns->ctrl->awupf)
-			dev_info_once(ns->ctrl->device,
-				"AWUPF ignored, only NAWUPF accepted\n");
+		if (ns->ctrl->awupf &&
+		    !test_and_set_bit(NVME_CTRL_AWUPF_IGNORED, &ns->ctrl->flags))
+			dev_info(ns->ctrl->device,
+				 "AWUPF ignored, only NAWUPF accepted\n");
 		atomic_bs = bs;
 	}
 
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 3d24cd414714..131553226afe 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -345,6 +345,7 @@ enum nvme_ctrl_flags {
 	NVME_CTRL_SKIP_ID_CNS_CS	= 4,
 	NVME_CTRL_DIRTY_CAPABILITY	= 5,
 	NVME_CTRL_FROZEN		= 6,
+	NVME_CTRL_AWUPF_IGNORED		= 7,
 };
 
 /* event bits in nvme_ctrl::events */

base-commit: 23d20e47c809c0cdacee1f7950edb6f2cbc1591b
-- 
2.53.0

