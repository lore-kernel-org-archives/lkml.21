Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435822;
	b=BJKXNgkYEByKB22t17J9NG2zRSmVjwrCpMG6WMUObhLUz9NDp0W7lfH6V0MykMfNRnYP
	 QFE8AGdg4c3V7GD3ulv8XH6P834qHzBCGdxjks4AlSLNNYqaUwvPNKmHvVMS+Tjy5ReDc
	 NwMICzHAq0lrpz+EvU+s/1uZSFpc9sZj4LRkCL4eErfMK6UTIBfhw/oYOHYLqPIwXGPRR
	 2uKrBnYC5sCu2WegHWvTDItoQm7L208r7rupIyWEUBuYdSh3J2bH/C4V5d6KO/9xkC5sN
	 NrNLm+MK11M4P3nqRHKYCNzOJI3adyWKbjOJ4UdAF9xbrRa/VhLBOXzbJ8tHmaTi4cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aN9PBLIxRex5cRz0gb79MLqrbRJKBMXY0BESOtbAdmw=;
	b=na+hS58A72MnKMQ8Jwd2xwRsolBxhslelNS9md4RksQsOJxIRk5GiowuswKSu/YAZcP8
	 NB7sQ3GGt8h8CxXUHwDn5zxcyYbDpm6OfNgl8/JqmjMfAFNs3nMbsjTGVO0Oyls18k0qP
	 j1fLu+aWbbIJxYk5QXPyrno/6YsN6QAluz9kcbaY91k9gUcIyK+GbwfX6Wc4hLkVwXclT
	 Ds/WltxmbEFPuG7ee2/jPEBT5pwDfeH3MKHhIfoymWl4+EhWG+bApoEBHktZK8quvvoBp
	 8P2MpU+kbqUBjAfKsrJ7e95rgP/cllmBUYw+WdHQZ26PxNMb6xOW6EbMmtycSZyMOVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lWy8vwq7;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 519E6606A32F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 519E6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lWy8vwq7
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-924234c90b7so19193186d6.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:43:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797435821; x=1798040621; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aN9PBLIxRex5cRz0gb79MLqrbRJKBMXY0BESOtbAdmw=;
        b=lWy8vwq7Yd1sbF9dyI81rjuFWbrEeRJBP7FCeVw6bdA4V/XRDnkHC8OGx7I3a5cZJA
         spXLbdsZSKyDKAjHJ/AC5hmz2//mRy8dtQXNpdViIZGFz9J8OP3g+HbRfpSoB+/tcIiP
         geA0j5n8dHnPOq6XwWGKo3b1VUsD+w3Bjynzn3CTwUw/QQP5BHFJ3VgE0evotD+2B+Kj
         pnXgztieuBgqQrhBFBFusTGi0S84LULpbZl+ysbqeB1CuIYU3czv4mZtqnmoSfrGPj3i
         JZpJT+BM8FobibF4LuTjP0OJXS+aGm/KCcxRK8HIGqyoZ4G6trCQuiJwf/PiU+G4X1Ou
         QWtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435821; x=1798040621;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aN9PBLIxRex5cRz0gb79MLqrbRJKBMXY0BESOtbAdmw=;
        b=HcExzE44hTHNct4EWMySvA8lcyRkiTQscsHduGfVTqW6wyhmKuwW5rrGpfFB3IkAp2
         xJtVqPOF5i4RG6KQzjS+j4yIn+W+uw6jAuXr00MUtzrVpX+bfqDz5s1hjRrj/i7ZNBV7
         1WPf1+O/uDToD+CSUu85ocWEv5L0onH06DNUFFzKmw7W+NNcbtRkbaoVaw3h9SwEfLk4
         Zo1uOz6xXUMuyzK46Y+W4AIP8KPhEsIfFHzN52LMUrdi51XsjcSdunom2BwMvtsgq1Be
         /rShV7BfObIb+Rj0O4wq39ZX5ia0aIjlRSZhf0Fo5RDYmEEgQxCJwiNbWTQChDDCQlPu
         rTLg==
X-Forwarded-Encrypted: i=1; AL+hErEqQ4AaPMaSRZZesNrS0zNBLyuref4E96adnOhdH6Wul4VKgk2fBXBMt33hr3SJN41MMfcqhS8S+Qr2r6s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFcOk19ApWNVL1L9Ip+LuLpguYzbFxusK0PnY0FFh1abn1rrIIZ
	Z6VqB087eJe2pu6gZzjJ7RUG8rk0X1JhXrCB8Kbf3gM20Pf+DJSPc0HhiV4dDmRnq7A=
X-Gm-Gg: AZFdTZc+QUjm1ti5nFURW5tmNv9xr8YW00rL/bWc41XJ8MZa/Fb+ArTiPpHKhj8wpvA
	Dcv35gxKs3PQER3riPs9pY5j8al3zHJ5KDroNQ8IOi2Z8ev3P9P7eu0g+oRkUgTC0TGrCn0xuME
	3WkphvqwMv5ggYvJYrsnQOgI8OD42kt04X89SUjFMlnu75PVS68Gq5bgIcxjvaPceb8dUPvpqX2
	GAiNQdnEUOiToaBMA4kGqzmOWA+JaAVa46rk9J1bnRpqCpLzLwYQJw7f7zQyZ3lVB982d7q7LU4
	9xpjPOSuff2DqPZ4VnQavFrSNBRIhcqJndwxKV0WHzQ7D83Ff/JeLOuuS0lSsOAagif7Q/C03gH
	P64RpkAjKKZIM5qDWUUq3uXYaGM1rUZSJdsTklR+6htT9LwbI5jSw6uKc/1OwyARMWHfEMQdfGM
	wwdsmDbSjSLr1xciAvJZ0jlSF4hF2pv5ImGkPijFR073IeM5yYH1/UWFv1+PqyQD9BQLB6JwW7g
	2IhWvSMva4+Ft07ow1z8GCeZoI92T3+3c7HRiJA9xslAnqHJMq4sO9ImTIeUa33qXXZGni7Ghk3
	I7kztqcvMIMOnrunPzqeu5oxQwlQWcxQFpAgvd388nHakWjUM8DwRNj3cRqZPDZvZ8iPU+XAV7O
	8KLjY5ZiX93yPq6uFRxIIZCDmPXwvMjb8fswoe52P+TA=
X-Received: by 2002:a05:6214:5681:b0:924:18b9:c903 with SMTP id 6a1803df08f44-924358bac7bmr54431416d6.52.1797435820895;
        Wed, 16 Dec 2026 07:43:40 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:5c5f:7c42:4d6:82a7])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa368sm21376356d6.17.2026.12.16.07.43.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:43:40 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet: reject nonzero controller log offsets
Date: Wed, 16 Dec 2026 10:43:39 -0500
Message-ID: <20261216154339.96508-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

nvmet_execute_get_log_page() accepts nonzero LPO values, but the log
page handlers read from offset zero. In testing, a Supported Log Pages
request at LPO 16 returned duplicate data, and a SMART request at LPO
4096 succeeded.

Reject nonzero LPO before calling the log page handlers and stop
advertising log page offset support.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: a07b4970f464 ("nvmet: add a generic NVMe target")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on nvme-7.5 c39d0347ad6e in arm64 QEMU with KASAN over NVMe/TCP
loopback.

A reproducer is available on request.

 drivers/nvme/target/admin-cmd.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
index f12d83098644..febf1b7407e9 100644
--- a/drivers/nvme/target/admin-cmd.c
+++ b/drivers/nvme/target/admin-cmd.c
@@ -620,6 +620,11 @@ static void nvmet_execute_get_log_page(struct nvmet_req *req)
 {
 	if (!nvmet_check_transfer_len(req, nvmet_get_log_page_len(req->cmd)))
 		return;
+	if (nvmet_get_log_page_offset(req->cmd)) {
+		req->error_loc = offsetof(struct nvme_get_log_page_command, lpo);
+		nvmet_req_complete(req, NVME_SC_INVALID_FIELD | NVME_STATUS_DNR);
+		return;
+	}
 
 	switch (req->cmd->get_log_page.lid) {
 	case NVME_LOG_SUPPORTED:
@@ -725,7 +730,7 @@ static void nvmet_execute_identify_ctrl(struct nvmet_req *req)
 
 	/* first slot is read-only, only one slot supported */
 	id->frmw = (1 << 0) | (1 << 1);
-	id->lpa = (1 << 0) | (1 << 1) | (1 << 2);
+	id->lpa = (1 << 0) | (1 << 1);
 	id->elpe = NVMET_ERROR_LOG_SLOTS - 1;
 	id->npss = 0;
 
-- 
2.53.0

