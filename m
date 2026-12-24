Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085658;
	b=WN0Vou8t5bzlVFQWMlAPHkgS3spHN5ZNdXkL/4qQxcYOOJiRzLqboxmVv+tRMT4GBDHu
	 pUlM7bql07yTOssVze5JwkIF7Y7DOoTrVsQdPNkpb137QyNb8Vz/JbFzCxpNg8UK9EJDU
	 Ip//fVYhl4eVVOmqmtRFGOqrhJFmGEr3NdiKMg6Icy181W82c+gze4K2P1e0k/58Zc2+N
	 Z2CELzZAKSrXUP+wrwutz8qfH2F9QTIzBm1E1yDNvDb//ok7m8NlzVmsBBl6aoQE4Jdjf
	 Rmic9DcLeNJLmJv+5U14h+O68BIOK/Vk3RpNQ1vRkMrvYBR0rinVnsBI4RY4abvV1hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0vgq+l3hkkJ9xLV6nLWiJmFhvpumYjkUoSSPDTRCylA=;
	b=f1/jwmvaHUcueibsQwRIPAJ8VLDvn1uCekOFxwbkNMuGmh59GW+lcAbhNBfgqtjNotiL
	 EqblTMu2MU8NnNONX0RjD/8I/mRXexsNVrqRBva/uVIu8ysaXMrsPzqHxtEA4SfIvIbON
	 WtnyzBhLB6hWPard4o1DktKP+UTJ0vRTaJyIe5YUzWHMFPugBryEwPqRe4W70RAYVLXP8
	 rJ8Sr0WLixg5+X3Me9/4ht7HNMAqhxMfvD/547kN9wvHsc6hT7Gqh6VxRVPV/QcDsIRiV
	 PGnWvUsIto410yGG+zslz6peFa3CqBw1rv2ywq2EOG+M2mbCAjx0PCnfmajK0FULSJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=MNyeAzkq;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F12606A684
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F12606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=MNyeAzkq
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38aa699ce1cso4320442eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:14:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085658; x=1798690458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0vgq+l3hkkJ9xLV6nLWiJmFhvpumYjkUoSSPDTRCylA=;
        b=MNyeAzkqMqh80M/BAY4jWWwOKPmXNZX0cI/cUKIivaa9lV415kDEWwOVApl+Y+GaBt
         NDVFJ3Xc44qvFfIgo4id9vFujmffJ3Rew8Q9ZELpkFXSiTH37QknI9v+3TXjdH8MZ1UO
         st2y75Wb3HRgzg3kurUcLUjA1Y2CUa5y5ie9Etdr9P0NaVHTlLrp9lid+DL7VO1dlWeq
         R+gGYguFW7p8nNAtoi6CxYKyjg3FTxiyt8ZBl/0wcfB6CRUwCUK8qEqSojwJyri3LmJL
         VxO3q/2rNrbXqSEJAdCQGSD3d9KF7dPiFWaDCKdyoUM/q/dd8QYA8pMp055LCaRLGdbG
         rkhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085658; x=1798690458;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0vgq+l3hkkJ9xLV6nLWiJmFhvpumYjkUoSSPDTRCylA=;
        b=bzHWbdWFEMeVdPtwwASgAiXuG9hXCVylWyMf+zTDxKaWp8k+blgltu1TQqNNlsP7aL
         wZ+MoEOafyz81rNMv1Gdfs6Te8Y4JjLSSvauha+Ml4D/1kdeB79/2adXCi/o9zj+AZFS
         d9HgfrnS43NTMrRjTsj6UVLgJ8Rw2yypuh9u6lA2ZyRiCvjCgzA/V0UFqW1ciFqn+oBH
         VL24Jyosu7JZY3/WLf3R/M3DREdQMsBgKLaHKspgmg5rIxgIyp9ylv7ZmWxbUnvC3Lv6
         Fvr+q18nkbc6xndL+jj+POHSVIcnHcd4hX1NO7uNRPOERlYv3F9foqVxZ5kHdzEmLK+b
         JeXg==
X-Forwarded-Encrypted: i=1; AL+hErEm8aOt6oyva/+Y4Wz1JOmIGF1aXvLlq/IjZpasq8rJ1NLptzZq6m4YdCGfDZZA9H+eQddUzQV6R5dB4tM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF49Ah++GUSvvLn4FQV+xiHlB90w01copD+aom7/z3GCMIKX9PR
	osN8RvM8Bgo6B/uCzUOhqJO8IXNPmOyjF7bNGutQhENzT1IjiufilLLqscSaEQgDQYE=
X-Gm-Gg: AZFdTZed1tduTcpn+EpiPIc2wHK4K0nVAw/CScxvEow/665jtOU7LcWaUu7v7skd5e+
	Ha7MjYRLQluW/VjqzusXHuqp3JH7UtHdqKuCt7Qfclr4JKNw/2ecug5bIYe29HebkngOUaT28wa
	29nuj2+fbMZX6bG3mxqXWszJrGANGxDKAQakccw3gQ9eF80RoOXgWdRPXL+WwCP0yeYRViTaTU8
	gAObstz4dl/MJqDg/6mlAXUwCG+2Yjn7RPZjpozH3JygvgB9uM7oGZ5u9RfWa/qg5Dwgn8wHgqm
	pbkRdztw0MlUOBV2FLG3CtDNdTik9vl3aawf9nhUwneqhUa2FIzZmO2jHaOifSWjvr2c4fWSelb
	DAWXBRmjUKR45o8sRfPT0kp2amSG46PFNMHGuDDDlH2ZPg/nLcpBF12NQVIPyqYdtAw3jBtguH6
	ZH+9a2hyH8BMjhZvMJ785p1deetfBRtWqV1Ei2hxR/kfRd/GrYJv1siMunqA4iUZyTupxqjdsaI
	oSopYEmP3/ZfeuowE/b83OSwl0gPl6zvks5kA5XZyx7o9M+tZmNMVWaxt9N2wObzZs5r18clxfO
	QquPyRxynp2Qtk7ZIAUdrK8aW3lPx1dBmHIkRN86z2aQu6XevP14LL9Fr6i6Bj1EBaKuijQlx8g
	AK50=
X-Received: by 2002:a05:7300:a94e:b0:386:a193:7eeb with SMTP id 5a478bee46e88-38b27904de0mr10777306eec.30.1798085657410;
        Wed, 23 Dec 2026 20:14:17 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:16 -0800 (PST)
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Justin Tee <justin.tee@broadcom.com>,
	Naresh Gottumukkala <nareshgottumukkala83@gmail.com>,
	Paul Ely <paul.ely@broadcom.com>,
	Hannes Reinecke <hare@kernel.org>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	James Smart <jsmart833426@gmail.com>,
	Randy Jennings <randyj@purestorage.com>,
	Dhaval Giani <dgiani@purestorage.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	Mohamed Khalfella <mkhalfella@purestorage.com>,
	Daniel Wagner <dwagner@suse.de>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Hannes Reinecke <hare@suse.de>
Subject: [PATCH v8 04/17] nvmet: Implement CCR logpage
Date: Wed, 23 Dec 2026 21:12:51 -0700
Message-ID: <20261224041350.4091690-5-mkhalfella@purestorage.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224041350.4091690-1-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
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

Defined by TP8028 Rapid Path Failure Recovery, CCR (Cross-Controller
Reset) log page contains an entry for each CCR request submitted to
source controller. Implement CCR logpage for nvme linux target.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
Reviewed-by: Hannes Reinecke <hare@suse.de>
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
Reviewed-by: Daniel Wagner <dwagner@suse.de>
---
 drivers/nvme/target/admin-cmd.c | 48 +++++++++++++++++++++++++++++++++
 include/linux/nvme.h            | 29 ++++++++++++++++++++
 2 files changed, 77 insertions(+)

diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
index e383fc63ece6..b18a49a962b4 100644
--- a/drivers/nvme/target/admin-cmd.c
+++ b/drivers/nvme/target/admin-cmd.c
@@ -220,6 +220,7 @@ static void nvmet_execute_get_supported_log_pages(struct nvmet_req *req)
 	logs->lids[NVME_LOG_FEATURES] = cpu_to_le32(NVME_LIDS_LSUPP);
 	logs->lids[NVME_LOG_RMI] = cpu_to_le32(NVME_LIDS_LSUPP);
 	logs->lids[NVME_LOG_RESERVATION] = cpu_to_le32(NVME_LIDS_LSUPP);
+	logs->lids[NVME_LOG_CCR] = cpu_to_le32(NVME_LIDS_LSUPP);
 
 	status = nvmet_copy_to_sgl(req, 0, logs, sizeof(*logs));
 	kfree(logs);
@@ -617,6 +618,51 @@ static void nvmet_execute_get_log_page_features(struct nvmet_req *req)
 	nvmet_req_complete(req, status);
 }
 
+static void nvmet_execute_get_log_page_ccr(struct nvmet_req *req)
+{
+	struct nvmet_ctrl *ctrl = req->sq->ctrl;
+	struct nvmet_ccr *ccr;
+	struct nvme_ccr_log *log;
+	int index = 0;
+	u16 status;
+
+	if (req->transfer_len != sizeof(*log)) {
+		status = NVME_SC_SGL_INVALID_DATA | NVME_STATUS_DNR;
+		goto out;
+	}
+
+	log = kzalloc_obj(*log);
+	if (!log) {
+		status = NVME_SC_INTERNAL;
+		goto out;
+	}
+
+	mutex_lock(&ctrl->lock);
+	list_for_each_entry(ccr, &ctrl->ccr_list, entry) {
+		u8 flags = NVME_CCR_FLAGS_VALIDATED | NVME_CCR_FLAGS_INITIATED;
+		u8 ccr_status = ccr->ctrl ? NVME_CCR_STATUS_IN_PROGRESS :
+					NVME_CCR_STATUS_SUCCESS;
+
+		log->entries[index].icid = cpu_to_le16(ccr->icid);
+		log->entries[index].ciu = ccr->ciu;
+		log->entries[index].acid = cpu_to_le16(0xffff);
+		log->entries[index].ccrs = ccr_status;
+		log->entries[index].ccrf = flags;
+		index++;
+	}
+
+	/* Cleanup completed CCRs if requested */
+	if (req->cmd->get_log_page.lsp & 0x1)
+		nvmet_ctrl_cleanup_ccrs(ctrl, false);
+	mutex_unlock(&ctrl->lock);
+
+	log->ne = cpu_to_le16(index);
+	status = nvmet_copy_to_sgl(req, 0, log, sizeof(*log));
+	kfree(log);
+out:
+	nvmet_req_complete(req, status);
+}
+
 static void nvmet_execute_get_log_page(struct nvmet_req *req)
 {
 	if (!nvmet_check_transfer_len(req, nvmet_get_log_page_len(req->cmd)))
@@ -650,6 +696,8 @@ static void nvmet_execute_get_log_page(struct nvmet_req *req)
 		return nvmet_execute_get_log_page_rmi(req);
 	case NVME_LOG_RESERVATION:
 		return nvmet_execute_get_log_page_resv(req);
+	case NVME_LOG_CCR:
+		return nvmet_execute_get_log_page_ccr(req);
 	}
 	pr_debug("unhandled lid %d on qid %d\n",
 	       req->cmd->get_log_page.lid, req->sq->qid);
diff --git a/include/linux/nvme.h b/include/linux/nvme.h
index 9f1c9fb826d7..898d7464e853 100644
--- a/include/linux/nvme.h
+++ b/include/linux/nvme.h
@@ -1442,6 +1442,7 @@ enum {
 	NVME_LOG_ANA		= 0x0c,
 	NVME_LOG_FEATURES	= 0x12,
 	NVME_LOG_RMI		= 0x16,
+	NVME_LOG_CCR		= 0x1e,
 	NVME_LOG_FDP_CONFIGS	= 0x20,
 	NVME_LOG_DISC		= 0x70,
 	NVME_LOG_RESERVATION	= 0x80,
@@ -1468,6 +1469,34 @@ enum {
 	NVME_FIS_CSCPE	= 1 << 21,
 };
 
+/* NVMe Cross-Controller Reset Status */
+enum {
+	NVME_CCR_STATUS_IN_PROGRESS,
+	NVME_CCR_STATUS_SUCCESS,
+	NVME_CCR_STATUS_FAILED,
+};
+
+/* NVMe Cross-Controller Reset Flags */
+enum {
+	NVME_CCR_FLAGS_VALIDATED	= 0x01,
+	NVME_CCR_FLAGS_INITIATED	= 0x02,
+};
+
+struct nvme_ccr_log_entry {
+	__le16			icid;
+	__u8			ciu;
+	__u8			rsvd3;
+	__le16			acid;
+	__u8			ccrs;
+	__u8			ccrf;
+};
+
+struct nvme_ccr_log {
+	__le16				ne;
+	__u8				rsvd2[6];
+	struct nvme_ccr_log_entry	entries[NVMF_CCR_PER_PAGE];
+};
+
 /* NVMe Namespace Write Protect State */
 enum {
 	NVME_NS_NO_WRITE_PROTECT = 0,
-- 
2.56.1

