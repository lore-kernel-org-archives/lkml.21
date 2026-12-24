Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085660;
	b=UVZEh/anV5LqbaeYfzWvMEq1P2NzD4XJqspqwsTBh3v0i2ErMTJEkYo/icuTe15Iv/Ag
	 LFYHOvgge1H1yyAt8f50wbXR+9ZbuATaZo2UUmst15SOuG953TGHcreVW1h18DcSMReTO
	 H0y1/XbiJGj6gV6z5+LyXfO6MicDMeOBHpSakwUn0FgnK4+HLWpcWa8EeV4ijjWbsJ5ac
	 ZyzzGQm8UeECb6dKiUGPeMU47g74ftJQziouk7OsQGfdhA2njgiUh5dBOhAZQyj97wsxW
	 c/9LfJOfLina/MOHEDDx2NMgwGYq4a3XZWTkcjghXzOtZ88JPpfy8oFuJbNNrfv1YKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kyrfoNxYqx7Fi5QwkZ6bBvEY/PpkIpm/qHi2aErC3y4=;
	b=OdaE0mO5Ctc/WikpJI4e5VS5F2caPkvwPs87nSAiK7WJCrjVcsr0A6ra0n8ae40bKbSZ
	 gM2w+B2D1WPqCRx6/9JMG6ALH8TjzSdl35EAeyns4MwoDzU5sDeBOONeH1AwmtnH1FBQs
	 yrI7Waav8XwKJFkj9h/aJzRiYhVn024qZqynFU0rfWqHotEk9xW6u9cJadjLHMtByj0AG
	 ZtfUC53+tRPd/ebpgY0R5E4PNh/ML7jLLQioCEWN22179XwSZVDpfA7Y6Hv777fNQaXuw
	 QiuzFQdIjvW8UtDOrCnn9BtFO6eXGHmNoxTAWaKkusqWWSDJaFz3VSM2te0o74pkbDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=VwKzfnE5;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D7A606A69C
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:14:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93D7A606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=VwKzfnE5
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b7839816d1so1316999c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085659; x=1798690459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kyrfoNxYqx7Fi5QwkZ6bBvEY/PpkIpm/qHi2aErC3y4=;
        b=VwKzfnE5m/pOaoePrPs/bTsWTz9vRp7vuTKYMq0G5hGCoA0+aXRPGcQz+UFvuv4can
         fwRsOGqV0wa32E51/0quSPWbJH+eZItxK5UoPeLhWXO5i3lmWrkOyd51T8BuoPQZMNyp
         4IE+KqsXO0ZjS7pySfz66ZG88M5YqafvlFFDzL0wNNULl9RRDDZFgAOgeQfPDGGNbdn4
         vWIT7mBZ6oCOXryDBETdouYX9zMCy14HYJC+eSNZ/RGLkxLp9/U9XJ11807uwZrW/v2W
         Eb01L9LcTEcBP4kQu2empbCZN6emp8BEgNToMwbb1K7Pd7ckoZO8lHpJLirESRDBgwIy
         q4/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085659; x=1798690459;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kyrfoNxYqx7Fi5QwkZ6bBvEY/PpkIpm/qHi2aErC3y4=;
        b=J96djqrYpi9MY3hdtO1Q0lP9UVGJM4cLfhJgpeGOky9D8buc+L8LCpDxqU25bNBZ2Z
         JKtNDzz6ZWuYDrgE4eKrKDiZxeK3jn27cleWwtjnREZnbTjkTY4YfBeEwn3brVMqCXXr
         J7nF1Rap63RCshEoa2i7I5W8MCqu5qL/rPCMLgCvY81ZR7kczH5fYiw5cY5MQNfNGpiV
         v//q6FxTm4MPku1bFSjkmrrNrFy1CtceeWawvzDhaMV9/0Xrphg4ZUrq8y7tbulMhboo
         BkjksrXbt+7EnBxwKLLro/TcWL/amEwG49PT3kf1GVvIRehuamcQ0hXBfcPQKJW/4+IB
         KnIw==
X-Forwarded-Encrypted: i=1; AL+hErFDNtJHIqzEMAEIKZ6zj+PwK4c27J68BWJYxp0IsLsc7S09qOtvLhl9ZvhpBObLFs5pwQDI8QjhO3lKvrQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9YhDCJuIc/RhPynCHpOaVfmIQgZQseIle/2G/Kzgiwxgz+Ezd
	kCLqqhb28IbMklDBynJsRRL02fFDSqC0NJYmuHCgVwVLW1fM+b2ie36FgnNUgQkJOMA=
X-Gm-Gg: AZFdTZe2KQJ8K2wsCqnsvpRfGf2/LdwwUs/hU1joiPW1ADE1nSk6rmWa5iUTdQVzVOR
	pMcmY/0LnwwR+DQvjl33gXdPGrNAe+bLAtQ4XXLJVW+MHAJBzaxvcB0BMAffXoA5I5ct61SYG7T
	Dv8RJDs2cKdfDFeKrBY9noWcz/rYLSJ7TtjLvyFNvVDGjt0u+wqJRNNwqTTPl5vh2pQNOFUvaja
	vbK3YnLiI+zggNlXioOaPM46YQQ15rwtfdkJ39ORrta8w0Vy7TXEcsSsqDw2TNsYPKo2kgFVDF5
	6I8cbjrtbc7m9izFlqEdQ9gHISk4hpvyVu+9nqq4NNvycrJibR8EuJemZXiErg0ADdRr/jSiqML
	k2tjflTk6xGWvWEia5a4c9vC/D7ghxqIjflCvGZ/IUP29SbqUuYP8u0mt/4MWthfR+xRRIYsgIk
	ojBp8Dz25Cn1c3iR2hgZglf8eSD+qSJUn4XqjASVjRjCypEBQ/LBcd/dLAShRKByGHPk1uib5d1
	GgQk0w8cYiguW2FKtVxL716BwNg/aGbxZ4D6JzOYYOK8ZbVedKbJZOGj8Sr4gXKvCUpj+NedKRK
	Rp98ab0SCsBtTLO6BK69Tfpq9jHj+PlKpBgJAchU4FKbK/e27+GiThu9d1s3/MwltCGwfcShROU
	ME7PUDFQlxAwSfBzeZFjwLbq7
X-Received: by 2002:a05:693c:2281:b0:376:5b99:a816 with SMTP id 5a478bee46e88-38b181ec751mr10772422eec.3.1798085658389;
        Wed, 23 Dec 2026 20:14:18 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:17 -0800 (PST)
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
Subject: [PATCH v8 05/17] nvmet: Send an AEN on CCR completion
Date: Wed, 23 Dec 2026 21:12:52 -0700
Message-ID: <20261224041350.4091690-6-mkhalfella@purestorage.com>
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

When an impacted controller that is the target of pending CCRs is torn
down, send an AEN to each source controller that issued a CCR against
it. The notification points to the CCR log page that the source
controller can read to check which CCR operation completed.

Split nvmet_add_async_event() into a locked helper so the AEN can be
queued while ctrl->lock is already held.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
Reviewed-by: Hannes Reinecke <hare@suse.de>
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
Reviewed-by: Daniel Wagner <dwagner@suse.de>
Reviewed-by: Randy Jennings <randyj@purestorage.com>
---
 drivers/nvme/target/admin-cmd.c |  1 +
 drivers/nvme/target/core.c      | 27 ++++++++++++++++++++++++---
 drivers/nvme/target/nvmet.h     |  3 ++-
 include/linux/nvme.h            |  3 +++
 4 files changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
index b18a49a962b4..1917e93d1726 100644
--- a/drivers/nvme/target/admin-cmd.c
+++ b/drivers/nvme/target/admin-cmd.c
@@ -654,6 +654,7 @@ static void nvmet_execute_get_log_page_ccr(struct nvmet_req *req)
 	/* Cleanup completed CCRs if requested */
 	if (req->cmd->get_log_page.lsp & 0x1)
 		nvmet_ctrl_cleanup_ccrs(ctrl, false);
+	nvmet_clear_aen_bit(req, NVME_AEN_BIT_CCR_COMPLETE);
 	mutex_unlock(&ctrl->lock);
 
 	log->ne = cpu_to_le16(index);
diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
index dff94e625597..b313009182bb 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -208,11 +208,13 @@ static void nvmet_async_event_work(struct work_struct *work)
 	nvmet_async_events_process(ctrl);
 }
 
-void nvmet_add_async_event(struct nvmet_ctrl *ctrl, u8 event_type,
+static void nvmet_add_async_event_locked(struct nvmet_ctrl *ctrl, u8 event_type,
 		u8 event_info, u8 log_page)
 {
 	struct nvmet_async_event *aen;
 
+	lockdep_assert_held(&ctrl->lock);
+
 	aen = kmalloc_obj(*aen);
 	if (!aen)
 		return;
@@ -221,13 +223,19 @@ void nvmet_add_async_event(struct nvmet_ctrl *ctrl, u8 event_type,
 	aen->event_info = event_info;
 	aen->log_page = log_page;
 
-	mutex_lock(&ctrl->lock);
 	list_add_tail(&aen->entry, &ctrl->async_events);
-	mutex_unlock(&ctrl->lock);
 
 	queue_work(nvmet_aen_wq, &ctrl->async_event_work);
 }
 
+void nvmet_add_async_event(struct nvmet_ctrl *ctrl, u8 event_type,
+		u8 event_info, u8 log_page)
+{
+	mutex_lock(&ctrl->lock);
+	nvmet_add_async_event_locked(ctrl, event_type, event_info, log_page);
+	mutex_unlock(&ctrl->lock);
+}
+
 static void nvmet_add_to_changed_ns_log(struct nvmet_ctrl *ctrl, __le32 nsid)
 {
 	u32 i;
@@ -2034,6 +2042,18 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
 }
 EXPORT_SYMBOL_GPL(nvmet_alloc_ctrl);
 
+static void nvmet_ctrl_notify_ccr(struct nvmet_ctrl *ctrl)
+{
+	lockdep_assert_held(&ctrl->lock);
+
+	if (nvmet_aen_bit_disabled(ctrl, NVME_AEN_BIT_CCR_COMPLETE))
+		return;
+
+	nvmet_add_async_event_locked(ctrl, NVME_AER_NOTICE,
+				     NVME_AER_NOTICE_CCR_COMPLETED,
+				     NVME_LOG_CCR);
+}
+
 static void nvmet_ctrl_complete_pending_ccr(struct nvmet_ctrl *ctrl)
 {
 	struct nvmet_subsys *subsys = ctrl->subsys;
@@ -2057,6 +2077,7 @@ static void nvmet_ctrl_complete_pending_ccr(struct nvmet_ctrl *ctrl)
 		list_for_each_entry(ccr, &sctrl->ccr_list, entry) {
 			if (ccr->ctrl == ctrl) {
 				ccr->ctrl = NULL;
+				nvmet_ctrl_notify_ccr(sctrl);
 				break;
 			}
 		}
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index 46e88811e0d5..108bf65860c8 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -45,7 +45,8 @@
  * Supported optional AENs:
  */
 #define NVMET_AEN_CFG_OPTIONAL \
-	(NVME_AEN_CFG_NS_ATTR | NVME_AEN_CFG_ANA_CHANGE)
+	(NVME_AEN_CFG_NS_ATTR | NVME_AEN_CFG_ANA_CHANGE | \
+	 NVME_AEN_CFG_CCR_COMPLETE)
 #define NVMET_DISC_AEN_CFG_OPTIONAL \
 	(NVME_AEN_CFG_DISC_CHANGE)
 
diff --git a/include/linux/nvme.h b/include/linux/nvme.h
index 898d7464e853..d1736668c5f4 100644
--- a/include/linux/nvme.h
+++ b/include/linux/nvme.h
@@ -873,12 +873,14 @@ enum {
 	NVME_AER_NOTICE_FW_ACT_STARTING = 0x01,
 	NVME_AER_NOTICE_ANA		= 0x03,
 	NVME_AER_NOTICE_DISC_CHANGED	= 0xf0,
+	NVME_AER_NOTICE_CCR_COMPLETED	= 0xf4,
 };
 
 enum {
 	NVME_AEN_BIT_NS_ATTR		= 8,
 	NVME_AEN_BIT_FW_ACT		= 9,
 	NVME_AEN_BIT_ANA_CHANGE		= 11,
+	NVME_AEN_BIT_CCR_COMPLETE	= 20,
 	NVME_AEN_BIT_DISC_CHANGE	= 31,
 };
 
@@ -886,6 +888,7 @@ enum {
 	NVME_AEN_CFG_NS_ATTR		= 1 << NVME_AEN_BIT_NS_ATTR,
 	NVME_AEN_CFG_FW_ACT		= 1 << NVME_AEN_BIT_FW_ACT,
 	NVME_AEN_CFG_ANA_CHANGE		= 1 << NVME_AEN_BIT_ANA_CHANGE,
+	NVME_AEN_CFG_CCR_COMPLETE	= 1 << NVME_AEN_BIT_CCR_COMPLETE,
 	NVME_AEN_CFG_DISC_CHANGE	= 1 << NVME_AEN_BIT_DISC_CHANGE,
 };
 
-- 
2.56.1

