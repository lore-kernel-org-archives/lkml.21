Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943685;
	b=2ZzE4wCyReashVthS6982lLmDvjtwsi1QOJykgEjg0dnbtpScYl1o/Aq7NGcePWz7GUc
	 ANRVWvEgn/bn+GYtlnyeCOxuBfWFx91cOgfwXK2EFfM1/96qW7EiUIB63jaEseN2/aRUu
	 +1KwOmNOCG64vaTns6FqQVAaSymzauOnxkZbTVv7OgRPnxL1kqD4dc+jOSNCLbVzA4m4g
	 PhvYD+OlCjVcxuw/6vGPODSDAW90UtcTaF4at4ATnONyByeGcqxBOcOyTRVn2ppdXgYpy
	 PFTPlhsnOyRRkubtqyJdGBj/vXjio716kD+TA2a6OG768vXwmCx28gcthUcG2WQNsYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TTYtvIo/5bf8/3ap/Qw7gHJLECTA2bVJCCCVPnb9vpo=;
	b=DiSGbnNYlwAeDmtbetMXZBan0WRA7aR0h4/Ta0DHW1wd5Hi9Hbfj4sqSkBDyuVkHdCAz
	 L6s9KW34BrAIE3WaTq1pKHGynxBXUk8JdVowBKP95UvALN/lhoaQi5Uk8OscqeGJxRfi0
	 WJ2f0F0cuGSNCmM6FIzt/v3phScrp/voJkb5Wik74GqSM/X0XH7h49xyBCf9m9C3w/gNu
	 iMOs4NCIc1zz7tR0mjX8TZmiWVMByz2bZ0uG9OpE/+9kg9owtT8le+JrNHy1ssQyrA4MT
	 d9d0btsI3kXHIV5kYIqQhqdwb/Vp7bex+wvaTyNrjhtO5hdiU32D5jzRaUabIYgy1HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YtO6owPd;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96148606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:48:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96148606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YtO6owPd
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f71743cfafso4808255ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 04:48:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797943684; x=1798548484; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TTYtvIo/5bf8/3ap/Qw7gHJLECTA2bVJCCCVPnb9vpo=;
        b=YtO6owPdKBI0FZdCDy3M9CtqboKl/kxFtZGaYKfg5kPcWYclhqqURI+qVBINRT9cTN
         1KgUiFajvHm6PDbEb/7UxZrOq0K2k8qyLxGlVK82+3O77d/35DPxpr1bqesQODUlY/F9
         x3gAZSq0HDsa6kF3gU/crPF2PKSN+L8j2XnIjcFQfFNHtIf2/goHtpmSJPnMOb3Rt8nS
         5zhVwVyl3qL4Ixa1kI1yhJffM5PNLX2RCSFKs1hjybZHuIvVHncO432gQnwGH0qqhSYy
         JOT6DO5PeSneuGegXTkqh1QghNM1P2Hh/7+iEAnbaOpEjbRiztXdH8bBqOICYdzp7pWt
         jsVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797943684; x=1798548484;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TTYtvIo/5bf8/3ap/Qw7gHJLECTA2bVJCCCVPnb9vpo=;
        b=FbY7ZR7nYnoKkbsjf2d7PNlj8aqC0tIBHxKv+aJevYxIQvHqeVFchzFChMQReUq/7E
         KgzQbmqNFQgW0CqN2IkQHe7HGUQhDXiKkpR08dffKtIMIRohPzsWrZ7Iu6Mrh6I/W1Um
         Cu9thSg3gOudOCRcO4O3H8adagmWuDKvJsc3cARayyhFU5vwUZH4JsolFI1UL7yGndVA
         4Xb70fJPGoXC9SjzmgBLxGu0UCJPKZiUVjEIXFPje32T0uyGT5OTVkBQ5NEMpG9Yi5Z3
         wPql51pXxKbIfVCHaLjmqavAiqjGE13PEoYDlVdDvs3w7w3jkJonvnblt/iqK40kYf1M
         jJ6w==
X-Forwarded-Encrypted: i=1; AL+hErHsTST9IxMVmiZGJeCFqON7l4oSRVzv4xcArqFuXFtdvh35MOIOh40+J2+YBAoXfI2H/AQTOUi7MWGWguU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvSTO6Za4Woz9kqP8Q9zfAAsLQix1LwITtr7EeRzqgp1vSfMPG
	6k23b7vPVNKmlCnYa0W3sXOtm98RkrQDMujIpUIQYLwpKmHt4cqXZzV7
X-Gm-Gg: AZFdTZdJApsFHbn5sm1aoTG58n4mMpJdwzFwHl6TrVpgOYOPgGnNK9JwtMIdlE5F6Vs
	5S5hPi9zBeST0dcjeOoASMZHQnasq0rAxmMPRm7rczD7bNOIhSiWfcnmTJYaY37CaSrjuuG6Jym
	O8h0cOCCzAIydoAA6SYY1Bbh9SfOyzh74tOe96s9FNqx1v5F66WofmuL0hkFC6n+VR5PJZZu024
	z24uE98WZvRLpJ/dFIFKG4BBXyUF7jvotkLaTeG1fXXMPcXQPr9/u3orgStH+5kd2QqHQqMRd/W
	sHtmARxopd1ImYOHYvcn7npGqS8GYKjXHE3ePHwQh+JR1tiSX5NNQUaq/t5BVXQZluAac8Dverz
	h57YLBFSJ3hu5uZjedRmB3hePmU60Kdcp/+yyESzBwVpPwQ+0OCgGNi4R9fLzekV+tSu85hhsdo
	4dIPM2cQFc/OYXwbpy+0voK05APPWHkQ8Zl9Wabxyzezc2gwBo+BlUEVcSmpPs7k9l7jhdg+D2a
	I6O+amlXG4XGZEkR9JFs+aeIzrLdFe9Pa4uLS6eYJMRQ7VtYQTI/xpqJyLn5bAtX2pB88Qn+Lve
	WxpZSKF3Vt1YBsz3R0GNqkT5+2cN0kzAlB9RiRJSymoVbBvhQWLEp+Y94LsXNwy0remDAe9qh2t
	z9Lrr0is=
X-Received: by 2002:a17:903:3c0c:b0:2ed:3057:4f79 with SMTP id d9443c01a7336-2f77228e46fmr17214745ad.20.1797943683777;
        Tue, 22 Dec 2026 04:48:03 -0800 (PST)
Received: from localhost.localdomain ([14.139.187.130])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm37908615ad.35.2026.12.22.04.48.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 04:48:03 -0800 (PST)
From: Sabari L R M <camponotus76@gmail.com>
To: linux-nvme@lists.infradead.org
Cc: kbusch@kernel.org,
	axboe@kernel.dk,
	hch@lst.de,
	sagi@grimberg.me,
	nareshgottumukkala83@gmail.com,
	paul.ely@broadcom.com,
	linux-kernel@vger.kernel.org,
	Sabari L R M <camponotus76@gmail.com>
Subject: [PATCH] nvme-fc: fix kernel-doc member descriptions
Date: Tue, 22 Dec 2026 18:17:39 +0530
Message-ID: <20261222124739.55661-1-camponotus76@gmail.com>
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

Some descriptions in nvme-fc-driver.h do not match the structures
they document:

 - dev_loss_tmo is a member of nvme_fc_remote_port, not
   nvme_fc_local_port.
 - map_queues is a member of nvme_fc_port_template, not
   nvmet_fc_target_template.
 - poll_queue no longer exists.

Move or remove them to fix the kernel-doc warnings. No functional
change.

The mismatches were found with scripts/kernel-doc, and the fix was
prepared with the help of an AI assistant (Claude).

Signed-off-by: Sabari L R M <camponotus76@gmail.com>
---
 include/linux/nvme-fc-driver.h | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/include/linux/nvme-fc-driver.h b/include/linux/nvme-fc-driver.h
index 9f6acadfe..8a826fdb2 100644
--- a/include/linux/nvme-fc-driver.h
+++ b/include/linux/nvme-fc-driver.h
@@ -266,9 +266,6 @@ enum nvme_fc_obj_state {
  *             The length of the buffer corresponds to the local_priv_sz
  *             value specified in the nvme_fc_port_template supplied by
  *             the LLDD.
- * @dev_loss_tmo: maximum delay for reconnects to an association on
- *             this device. To modify, lldd must call
- *             nvme_fc_set_remoteport_devloss().
  *
  * Fields with dynamic values. Values may change base on link state. LLDD
  * may reference fields directly to change them. Initialized by the
@@ -311,6 +308,9 @@ struct nvme_fc_local_port {
  *             The length of the buffer corresponds to the remote_priv_sz
  *             value specified in the nvme_fc_port_template supplied by
  *             the LLDD.
+ * @dev_loss_tmo: maximum delay for reconnects to an association on
+ *             this device. To modify, lldd must call
+ *             nvme_fc_set_remoteport_devloss().
  *
  * Fields with dynamic values. Values may change base on link or login
  * state. LLDD may reference fields directly to change them. Initialized by
@@ -378,9 +378,6 @@ struct nvme_fc_remote_port {
  *       hw queue should be torn down.
  *       Entrypoint is Optional.
  *
- * @poll_queue:  Called to poll for the completion of an io on a blk queue.
- *       Entrypoint is Optional.
- *
  * @ls_req:  Called to issue a FC-NVME FC-4 LS service request.
  *       The nvme_fc_ls_req structure will fully describe the buffers for
  *       the request payload and where to place the response payload. The
@@ -427,6 +424,10 @@ struct nvme_fc_remote_port {
  *       Entrypoint is mandatory if the LLDD calls the nvme_fc_rcv_ls_req()
  *       entrypoint.
  *
+ * @map_queues: This function lets the driver expose the queue mapping
+ *	 to the block layer.
+ *       Entrypoint is Optional.
+ *
  * @max_hw_queues:  indicates the maximum number of hw queues the LLDD
  *       supports for cpu affinitization.
  *       Value is Mandatory. Must be at least 1.
@@ -791,10 +792,6 @@ struct nvmet_fc_target_port {
  *       LS received.
  *       Entrypoint is Mandatory.
  *
- * @map_queues: This functions lets the driver expose the queue mapping
- *	 to the block layer.
- *       Entrypoint is Optional.
- *
  * @fcp_op:  Called to perform a data transfer or transmit a response.
  *       The nvmefc_tgt_fcp_req structure is the same LLDD-supplied
  *       exchange structure specified in the nvmet_fc_rcv_fcp_req() call
-- 
2.53.0

