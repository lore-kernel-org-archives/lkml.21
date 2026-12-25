Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798242113;
	b=UDHqJPpXrgKa0oVfIqZKhfiU8hilZheSFLiACvb59O/lVrpD7hLfiJEBeXshGJokRHwk
	 sNyz2mm5lX8n6om5Wn1GT2N1d5audI7/PLipellyB5oYcojhLRTAgpNX74dQrGSXCWVU3
	 Jy3HQI9ecs9RcYZpxM/1CyO7sFjEqnasgmYiMaUViVaBBxEkMO3oWtxfrE87L8i0aBVBP
	 a/L+o4qvdt7i9t4jMMtkxotQi8Fe1hNQxpmbFnJ/vlbhd7g79rHaNK6gkEbImBshqgIM+
	 23Xh6NXjkLuVq36yxIc4rhM7iTdKkVzH+IxcFjoircI2Se435ee+3NI210yMQ1rrrBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798242113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sfVnLY4M3fxpZgoRtRKv2dyVrvV1VO2s45IIprFeOro=;
	b=zt7SKqV88lC5kqveDz6FKft176igGT/7Wgri6JGbS/5GzOIPTin/751vjdniM48GCyaC
	 42b5GEnFhE4hft7cCouggdoFCHgpZ9jedDS7gLgbHLRDt6KK32jqow2o+1PlvnOKJckSG
	 10fyy60+jq5eb4OsnsY7H8kshemO7LfWF856RtUrok9C3H6DLBxS8UbHbB5QKOY4ZsnC6
	 dh5ca+hFf/yKgc4ISUZ1u+BBTpEEwjec160J/vnrMDbp/hz/6MYdfOyqatWd+8Jxzm+5R
	 4jdL+ifoJ5PTvJT69A8YQ1gB0h6N2o/VYll1rDYrYVJqPq3x5X1HpSYnYRKTt+kF6rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=G7ErLgfd;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403D5606A321
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:41:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 403D5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=G7ErLgfd
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c649bfeb0so390431985a.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:41:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798242112; x=1798846912; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sfVnLY4M3fxpZgoRtRKv2dyVrvV1VO2s45IIprFeOro=;
        b=G7ErLgfd2TIM0kPZCS8+lG77qQmWW5NM9ZNk6MTr6OohZRbcSgi/oE8enkngSzpUms
         RLthIa2p7gLYvKlcNcD51j/S+C72MhkboJwEn+oh6yTL96avcdeIktodWhX/RzynMR8g
         Y/ABQCg9R40Z3F1x375FmPBfGaL9hMdC6WdVuFFnLh+Mg1ploMwr0Mps0XRvEVGtTfPa
         DM6LM3L9LQluS573SRXkzg4fQSYxgu9nZoEOzLzaQOICefpJ5uc9AddPHNpQjYkf5cK8
         KAIwm/04urjX+seIo1r/5fSlwwIINMxJ4niFZjk57DbWdlvnXDxSQgVLivfhCtWAVfHF
         l3yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798242112; x=1798846912;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sfVnLY4M3fxpZgoRtRKv2dyVrvV1VO2s45IIprFeOro=;
        b=r9EjDHFWPllD246oMNSVsuZtkLRTxlZScYo3KjCTE+E2oR+qpMQTtOGXU0PAtfYLPS
         OzZFiqULxurEg/oSRJ+xelTVqEvyj20OaVSHQ/Roco/neogY4Z5MyYazm2Uv3mNCnsaD
         zIJO4vZGVTIDh988CFOlchKI+SG6/boEy5KXewbbTkjBy7PqyKZaes+KghSrt9hclxWJ
         JYOUdzhr+/O9pi0MvOXEflzMlezTTpBQ7XbRRzLQR7u6QWB6iyZFxvcoWJEkYGPzlFbg
         fSXSsmP5LvBK81hvO35O/tzMbJEUQHpl/uazCqGMGMkWlWWip9bYV/j0B3ht1IDq/U5n
         /DYQ==
X-Forwarded-Encrypted: i=1; AL+hErHa2jnIqyunGdg9RkQTis5OZZyAqxRmjVo3762wIIFJG1yKaQU3P9pjbPtt/YEkX/l0cJbv7IshUPKuv9M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAV7TG5Eh4ux8mxtxDYFAmiurQh+VWPyuZ+JwZ3qXiEVvjPkqt
	1k8JTjSZ16g3wHxUNIdH9IiwqnUZVVyD8VKwBV8pkL1xdakcrelhXGr0MkDG+++TY+4=
X-Gm-Gg: AZFdTZcvIORp7qKQnaHnZ2IBWy0TZrlYFV7zjIGEbwXQRvZUPmy7UhBFOUoNzrSzpt6
	bprVATRk+09sunLEvgtyn0wtTMNjMw0TOaUXDFMl+jXCJoigRLSgBOpG9obkEmo7ASnce2F17kM
	uvl/n2nKBFerbdwnvW+tnQKTCgsBIOtw7R+voksBbtdPqS+FIp8W26UcI/wkFgkDw1pqn7kPKye
	HUyNm1WLeG8yro47gdB8qgN+Rk07boB8ihkZAtnIQ9MiGTpZZc53+7AlBDFBa+ihaB9jj5B0IEp
	X3Tvl/57iawU/cLW8xItAV/LZb57F+aztz6w0wM3pA/FFfDMP9NU3sszxpMDKbM2HTqID1YjjX0
	S/k5r1eqqMIKGOeImDaFhbnPviFkZ8t2cgYytyhOl0hsSV3qD1f52oh8r+VR/821QlzR3dLx42q
	EoCrX7RfZwRTxZOyDnZv03em3qit/763f9V0GOuTMK3ddlVIPn/CvZmRbLBMIFiJ57f4afakpxw
	OqF59on1VGm3CIOwcm/V617eOkH+eLmsYv7XwH7gg31JJyKZp0Vi8FdpBZxrY8seXJsyD+hcOC0
	Veo5EHc6+DK7XxBVmweyo/HTDCKkPTvRilmAIHGlESFBanDWKzKxgLYeFCwPMUzESCSxQ4eUW/I
	/oqjlDKZsPJxEPe4FdDT2+NI=
X-Received: by 2002:a05:620a:294e:b0:955:4f2a:8ca3 with SMTP id af79cd13be357-9562d655cddmr2431473385a.79.1798242112173;
        Fri, 25 Dec 2026 15:41:52 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:6ccf:d817:a75d:c8ae])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42b27csm1595326585a.20.2026.12.25.15.41.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 15:41:51 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] nvmet: support offsets in fixed-size controller log pages
Date: Fri, 25 Dec 2026 18:41:48 -0500
Message-ID: <20261225234150.77636-2-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225234150.77636-1-bugs@stellman-greene.com>
References: <20261225234150.77636-1-bugs@stellman-greene.com>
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

The fixed-size controller log page handlers read from the beginning of
the log regardless of the offset supplied by the host, even when the
offset is past the end of the log. Validate the offset and return the
requested portion of the log. This also allows short reads of the SMART
and RMI logs to succeed.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: a07b4970f464 ("nvmet: add a generic NVMe target")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested with all three patches on nvme-7.5-staging 51eeae9c13d6 in arm64
QEMU/KASAN: offset and short SMART/RMI reads failed before, passed after.
From source reading, the Reservation log still needs a full-size read
and uses up an entry on each successful read, so it can't be read in
chunks.
A reproducer is available on request.
---
 drivers/nvme/target/admin-cmd.c | 75 ++++++++++++++++++++++-----------
 drivers/nvme/target/nvmet.h     |  2 +
 drivers/nvme/target/pr.c        |  8 +++-
 3 files changed, 59 insertions(+), 26 deletions(-)

diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
index e0be6eb0fa04..3285c4828018 100644
--- a/drivers/nvme/target/admin-cmd.c
+++ b/drivers/nvme/target/admin-cmd.c
@@ -167,9 +167,52 @@ u64 nvmet_get_log_page_offset(struct nvme_command *cmd)
 	return le64_to_cpu(cmd->get_log_page.lpo);
 }
 
+u16 nvmet_check_log_page_offset(struct nvmet_req *req, size_t len)
+{
+	u64 lpo = nvmet_get_log_page_offset(req->cmd);
+
+	if (lpo <= len && !(lpo & 3))
+		return NVME_SC_SUCCESS;
+
+	req->error_loc = offsetof(struct nvme_get_log_page_command, lpo);
+	return NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
+}
+
+static u16 nvmet_copy_log_segment(struct nvmet_req *req, const void *buf,
+				  size_t pos, size_t len)
+{
+	u64 lpo = nvmet_get_log_page_offset(req->cmd);
+	u64 start = max_t(u64, pos, lpo);
+	size_t off, count;
+
+	if (start - pos >= len || start - lpo >= req->transfer_len)
+		return NVME_SC_SUCCESS;
+
+	off = start - lpo;
+	count = min(len - (start - pos), req->transfer_len - off);
+	return nvmet_copy_to_sgl(req, off, (const u8 *)buf + start - pos, count);
+}
+
+u16 nvmet_copy_log_to_sgl(struct nvmet_req *req, const void *buf, size_t len)
+{
+	u16 status = nvmet_check_log_page_offset(req, len);
+
+	if (status)
+		return status;
+	status = nvmet_zero_sgl(req, 0, req->transfer_len);
+	if (status)
+		return status;
+	return nvmet_copy_log_segment(req, buf, 0, len);
+}
+
 static void nvmet_execute_get_log_page_noop(struct nvmet_req *req)
 {
-	nvmet_req_complete(req, nvmet_zero_sgl(req, 0, req->transfer_len));
+	u16 status = nvmet_check_log_page_offset(req,
+			sizeof(struct nvme_fw_slot_info_log));
+
+	if (!status)
+		status = nvmet_zero_sgl(req, 0, req->transfer_len);
+	nvmet_req_complete(req, status);
 }
 
 static void nvmet_execute_get_log_page_error(struct nvmet_req *req)
@@ -240,9 +283,7 @@ static void nvmet_execute_get_supported_log_pages(struct nvmet_req *req)
 	logs->lids[NVME_LOG_RMI] = cpu_to_le32(NVME_LIDS_LSUPP);
 	logs->lids[NVME_LOG_RESERVATION] = cpu_to_le32(NVME_LIDS_LSUPP);
 
-	status = nvmet_zero_sgl(req, 0, req->transfer_len);
-	if (!status)
-		status = nvmet_copy_to_sgl(req, 0, logs, sizeof(*logs));
+	status = nvmet_copy_log_to_sgl(req, logs, sizeof(*logs));
 	kfree(logs);
 out:
 	nvmet_req_complete(req, status);
@@ -324,11 +365,6 @@ static void nvmet_execute_get_log_page_rmi(struct nvmet_req *req)
 		goto out;
 	}
 
-	if (req->transfer_len < sizeof(*log)) {
-		status = NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR;
-		goto out;
-	}
-
 	log = kzalloc_obj(*log);
 	if (!log) {
 		status = NVME_SC_INTERNAL;
@@ -342,9 +378,7 @@ static void nvmet_execute_get_log_page_rmi(struct nvmet_req *req)
 	else
 		log->numa = cpu_to_le16(1);
 
-	status = nvmet_zero_sgl(req, 0, req->transfer_len);
-	if (!status)
-		status = nvmet_copy_to_sgl(req, 0, log, sizeof(*log));
+	status = nvmet_copy_log_to_sgl(req, log, sizeof(*log));
 	kfree(log);
 out:
 	nvmet_req_complete(req, status);
@@ -356,9 +390,6 @@ static void nvmet_execute_get_log_page_smart(struct nvmet_req *req)
 	u16 status = NVME_SC_INTERNAL;
 	unsigned long flags;
 
-	if (req->transfer_len != sizeof(*log))
-		goto out;
-
 	log = kzalloc_obj(*log);
 	if (!log)
 		goto out;
@@ -375,7 +406,7 @@ static void nvmet_execute_get_log_page_smart(struct nvmet_req *req)
 			&log->num_err_log_entries);
 	spin_unlock_irqrestore(&req->sq->ctrl->error_lock, flags);
 
-	status = nvmet_copy_to_sgl(req, 0, log, sizeof(*log));
+	status = nvmet_copy_log_to_sgl(req, log, sizeof(*log));
 out_free_log:
 	kfree(log);
 out:
@@ -459,9 +490,7 @@ static void nvmet_execute_get_log_cmd_effects_ns(struct nvmet_req *req)
 		goto free;
 	}
 
-	status = nvmet_zero_sgl(req, 0, req->transfer_len);
-	if (!status)
-		status = nvmet_copy_to_sgl(req, 0, log, sizeof(*log));
+	status = nvmet_copy_log_to_sgl(req, log, sizeof(*log));
 free:
 	kfree(log);
 out:
@@ -552,9 +581,7 @@ static void nvmet_execute_get_log_page_endgrp(struct nvmet_req *req)
 	put_unaligned_le64(host_writes, &log->hwc[0]);
 	put_unaligned_le64(data_units_written, &log->duw[0]);
 copy:
-	status = nvmet_zero_sgl(req, 0, req->transfer_len);
-	if (!status)
-		status = nvmet_copy_to_sgl(req, 0, log, sizeof(*log));
+	status = nvmet_copy_log_to_sgl(req, log, sizeof(*log));
 	kfree(log);
 out:
 	nvmet_req_complete(req, status);
@@ -637,9 +664,7 @@ static void nvmet_execute_get_log_page_features(struct nvmet_req *req)
 	features->fis[NVME_FEAT_RESV_MASK] =
 		cpu_to_le32(NVME_FIS_FSUPP | NVME_FIS_NSCPE);
 
-	status = nvmet_zero_sgl(req, 0, req->transfer_len);
-	if (!status)
-		status = nvmet_copy_to_sgl(req, 0, features, sizeof(*features));
+	status = nvmet_copy_log_to_sgl(req, features, sizeof(*features));
 	kfree(features);
 out:
 	nvmet_req_complete(req, status);
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index 58fccd379939..df0eff4618a7 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -708,6 +708,8 @@ u16 nvmet_zero_sgl(struct nvmet_req *req, off_t off, size_t len);
 
 u32 nvmet_get_log_page_len(struct nvme_command *cmd);
 u64 nvmet_get_log_page_offset(struct nvme_command *cmd);
+u16 nvmet_check_log_page_offset(struct nvmet_req *req, size_t len);
+u16 nvmet_copy_log_to_sgl(struct nvmet_req *req, const void *buf, size_t len);
 
 extern struct list_head *nvmet_ports;
 void nvmet_port_disc_changed(struct nvmet_port *port,
diff --git a/drivers/nvme/target/pr.c b/drivers/nvme/target/pr.c
index fb0b9dc77037..20f9174e62de 100644
--- a/drivers/nvme/target/pr.c
+++ b/drivers/nvme/target/pr.c
@@ -102,6 +102,12 @@ void nvmet_execute_get_log_page_resv(struct nvmet_req *req)
 	if (!nvmet_check_data_len_lte(req, sizeof(log)))
 		return;
 
+	status = nvmet_check_log_page_offset(req, sizeof(log));
+	if (status) {
+		nvmet_req_complete(req, status);
+		return;
+	}
+
 	status = nvmet_zero_sgl(req, 0, req->transfer_len);
 	if (status) {
 		nvmet_req_complete(req, status);
@@ -137,7 +143,7 @@ void nvmet_execute_get_log_page_resv(struct nvmet_req *req)
 	log.nr_pages = kfifo_len(&log_mgr->log_queue);
 
 out:
-	status = nvmet_copy_to_sgl(req, 0, &log, sizeof(log));
+	status = nvmet_copy_log_to_sgl(req, &log, sizeof(log));
 	mutex_unlock(&log_mgr->lock);
 	nvmet_req_complete(req, status);
 }
-- 
2.53.0

