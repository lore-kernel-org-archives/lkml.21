Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085656;
	b=XDLB/O55tlMA0YzxEKo9EZ/V4k2zJkkOBrsGvXongRnfzKnYd+I+pFffIgA9a3UrF+B4
	 Dl4qbw+WBVSjgjyulE2oflorUOvUeGTcMwXSQpdbWyjOr0BM+JkSJCgQFOviORplGa5sK
	 7eY1uvUDen4FTt7Kru8UbkMUktYAKsSDC/ZXY5KOSD/7oXqulijuJKP4+4vJrUro9QWCa
	 rqmkuZOxFsCPTXg+gjsusOgIMBeK9y43H4xF9jqb2ZAvb3ICYYgrolA8jXVHAj4PlFZLO
	 GLH/PKuYt6M/dRhKuHpJwRiYIC7d0DDqyshXM0bvAU0Y9H8mJymmKbUAxII6Ap5791g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wD1vC8CwzUuOHwRX85rSqqt8BuHVsZk43p9WOQAO4Ok=;
	b=N3SpuubViSpyeuG3+e6GsusHUgx/OUO24sOHH3IMpaZh8GZmU2R0LZGV44QtXnAO9CLy
	 Sp/W0Icd7kXFi0X1xCPbeOaa3I16IiWI1BjWOgAobYM9tZOEkaocZZvh5EHj/YyS0kYz/
	 eTHf4+UMGaof2MQQFMFb5rse8aS3iPauCPB+qCoNOlWQtVPIQrUaUMlk5vfFPG0N1Y+nZ
	 iszzcn2sXjgj9FfUro6D8Sfx2vEXRlpEFEoEsuk1UTpPtMzsPog5u8oq1cGLDJZoLD+8B
	 EBhfFNfhbAcBArkN+Z8jccZGFZ/2VA+bWYxr8BAJd3pJTDuaSQORcVc2jHtO+X4ImPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=VHSPyIHF;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A100F606A334
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A100F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=VHSPyIHF
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab58f2d41so5780676eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085655; x=1798690455; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wD1vC8CwzUuOHwRX85rSqqt8BuHVsZk43p9WOQAO4Ok=;
        b=VHSPyIHF5JROE+xgUYiD1zwhGGtyk4dKReJkmOHwFwuWmJCiTgjUGcqBW5t7J4SFhM
         1a9q7ctV7mxPs8zdd6Na8JMGARRHL3UMCCBwn1QZdokdDYHnd6+cvm9vdPZNvWmVKBJ1
         OE/heJ0LW3Ow//5dIMwLAt13ZTN3FZ7XWtAMf5bOnaQYBezUz+LavQ3M46AxwtXTNwX6
         iCJzBvcLrxBxgqw09gHIXParwsGUcJFt5b6++fHkYvpwuF5H0alAVbQ/zMVuiCSvTfOR
         cC9hjDKnQYsztJq7rUJv46knQMeQrmafrRB+sMNnioFddK7ks2ELewdEocMCSH0e6zV2
         PO9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085655; x=1798690455;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wD1vC8CwzUuOHwRX85rSqqt8BuHVsZk43p9WOQAO4Ok=;
        b=nHqceTVTYV6DaXBIqcxgXaGeqLa+LF1HYSnbdtak9OjEUh+dkCXJBCLJMzjICG0Dd7
         hgj1UHKvGCUXpUPRHKQx+OC5Wrak2PO6/hv0Ne59Kx+NI7NefXyVBCU+x3lZhGanv5Ur
         VJP7l7bhQqG9blH2oGVig5oeWKfhPRd4/xdKNOhcfu2GnA9DfQol5ud20Rttl6AOtHkF
         ujdW5rDQ1izoBsWliaccpDnRW4gBKmKxt288Sw1Bmz4/K4wj11L/+kxNt5GgWz9xYjm0
         cPny2ghtFeteKxVJjelCgCoEYWRPrULC/DoNcQIHlJlDQAL0bzLi1QAjVziHuUsp6bD0
         I2tQ==
X-Forwarded-Encrypted: i=1; AL+hErGytJsU8YKSkRBiw27qgZUs6oDl5BH/AI083bAx+w2TJ6Qu/YGuNYNRhqWIfIxcYahTZLjruAxstRVvAAQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3gl3duxUy9zAzGWxxQk7ptjNTDpBa0lVmDMDLSqoSFILAmPKP
	x9Laij2MxFutQ7FfeEkUJp5K2WyCrNsqvmeEskG1W5Rce87nEvudvgdzfcpcG+Q1V3s=
X-Gm-Gg: AZFdTZeTe3AynXlMwM9rP8AiFCqZGDY1Zc+DXzobWe26yQMmWbIJF5IPVeHgjveeN5W
	bL4MERx42EzJwGf4BzExaYnbIt4lKeda5TNGHXkiQ1Ud1oND/WmQonOAMKvJSPDsnX/AxY00w3J
	FiPrgWxG8wqWPYqfuXC3l3OZQD4KYmhdTyoxsoKKGVxBNQ6Re0wYHXyytywIDYOyomjdkiDGOJN
	MphjeNSDHwhWtQZJ7+o7EwQomwtTRAUyuErfAysTw4IjtmMd35AqkJCJb2SKZIG4byWcJPHuhux
	sKOpzZE21aQNxlD+VEl5yfvpgMX7dI5fpNGvoxSXZ0aDAoJKERs8iCZQcXFmyT3ovrMYzTrdOAW
	9ZGy/o9nuRKhov3zV3cuFrwDKDYjG+zwkSmdDAtf/uHzlfijnDghGlgunGkgYzu1mdoOHaelpLf
	qvGuWI8EeKxMdfp8yh6dQw0Kqoy5UisFJEj+V/uCljweveZekTQrpUVZya1JHkd1QEx8VDCR6w9
	o+7flIufc6WDreaKJ1IHrjFhuVLWt/WxTbR6gicgspQrdCPBFAjYFfCu2FRRi6x71c1/5U7Odo0
	HFt4Ro1tcXB/oo2OganJh9TRtycMPDmOXSMcjcNY4pBFgOhl9qTNBaR3+cyniOM5qwT6Yvg0u9U
	3vTsx
X-Received: by 2002:a05:7300:541:b0:38a:b962:e631 with SMTP id 5a478bee46e88-38b2796e5c4mr10131776eec.28.1798085654439;
        Wed, 23 Dec 2026 20:14:14 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:14 -0800 (PST)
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
Subject: [PATCH v8 01/17] nvmet: Rapid Path Failure Recovery set controller identify fields
Date: Wed, 23 Dec 2026 21:12:48 -0700
Message-ID: <20261224041350.4091690-2-mkhalfella@purestorage.com>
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

TP8028 Rapid Path Failure Recovery defined new fields in controller
identify response. The newly defined fields are:

- CIU (Controller Instance Uniquifier): is an 8bit non-zero value that
  is assigned a random value when controller is first created. The value
  will be incremented when RDY bit in CSTS register is asserted.
- CIRN (Controller Instance Random Number): is 64bit random value that
  gets generated when controller is created. CIRN is regenerated every
  time RDY bit in CSTS register is asserted.
- CCRL (Cross-Controller Reset Limit): is an 8bit value that defines the
  maximum number of in-progress controller reset operations. CCRL is
  hardcoded to 4 because TP8028 recommended a value no less than 4.

These fields are set for non-discovery subsystems only.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
Reviewed-by: Hannes Reinecke <hare@suse.de>
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
Reviewed-by: Daniel Wagner <dwagner@suse.de>
---
 drivers/nvme/target/admin-cmd.c |  5 +++++
 drivers/nvme/target/core.c      |  9 +++++++++
 drivers/nvme/target/nvmet.h     |  2 ++
 drivers/nvme/target/passthru.c  |  1 +
 include/linux/nvme.h            | 10 ++++++++--
 5 files changed, 25 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
index f12d83098644..5710ae53eb83 100644
--- a/drivers/nvme/target/admin-cmd.c
+++ b/drivers/nvme/target/admin-cmd.c
@@ -702,6 +702,11 @@ static void nvmet_execute_identify_ctrl(struct nvmet_req *req)
 	id->mdts = nvmet_ctrl_mdts(req);
 	id->cntlid = cpu_to_le16(ctrl->cntlid);
 	id->ver = cpu_to_le32(ctrl->subsys->ver);
+	if (!nvmet_is_disc_subsys(ctrl->subsys)) {
+		id->ciu = ctrl->ciu;
+		id->cirn = cpu_to_le64(ctrl->cirn);
+		id->ccrl = NVMF_CCR_LIMIT;
+	}
 
 	/* XXX: figure out what to do about RTD3R/RTD3 */
 	id->oaes = cpu_to_le32(NVMET_AEN_CFG_OPTIONAL);
diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
index adbdc6f51a40..3365735508d9 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -1620,6 +1620,10 @@ static void nvmet_start_ctrl(struct nvmet_ctrl *ctrl)
 		return;
 	}
 
+	if (!nvmet_is_disc_subsys(ctrl->subsys)) {
+		ctrl->ciu = ((u8)(ctrl->ciu + 1)) ? : 1;
+		ctrl->cirn = get_random_u64() ? : 1;
+	}
 	ctrl->csts = NVME_CSTS_RDY;
 
 	/*
@@ -1920,6 +1924,11 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
 	}
 	ctrl->cntlid = ret;
 
+	if (!nvmet_is_disc_subsys(ctrl->subsys)) {
+		ctrl->ciu = get_random_u8() ? : 1;
+		ctrl->cirn = get_random_u64() ? : 1;
+	}
+
 	ret = nvmet_ctrl_init_pr(ctrl);
 	if (ret)
 		goto init_pr_fail;
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index 9a7350cb1451..be99f2efc5e1 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -290,7 +290,9 @@ struct nvmet_ctrl {
 	uuid_t			hostid;
 	u16			cntlid;
 	u16			max_qid;
+	u8			ciu;
 	u32			kato;
+	u64			cirn;
 	bool			tbkas;
 
 	struct nvmet_port	*port;
diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthru.c
index f1a95e295583..9f5d0e728412 100644
--- a/drivers/nvme/target/passthru.c
+++ b/drivers/nvme/target/passthru.c
@@ -106,6 +106,7 @@ static u16 nvmet_passthru_override_id_ctrl(struct nvmet_req *req)
 		goto out_free;
 
 	id->cntlid = cpu_to_le16(ctrl->cntlid);
+	id->cirn = id->ciu = id->ccrl = 0;
 	id->ver = cpu_to_le32(ctrl->subsys->ver);
 
 	/*
diff --git a/include/linux/nvme.h b/include/linux/nvme.h
index 5ce0ff0479ae..e609978a2862 100644
--- a/include/linux/nvme.h
+++ b/include/linux/nvme.h
@@ -21,6 +21,8 @@
 #define NVMF_TRADDR_SIZE	256
 #define NVMF_TSAS_SIZE		256
 
+#define NVMF_CCR_LIMIT		4
+
 #define NVME_DISC_SUBSYS_NAME	"nqn.2014-08.org.nvmexpress.discovery"
 
 #define NVME_NSID_ALL		0xffffffff
@@ -328,7 +330,10 @@ struct nvme_id_ctrl {
 	__le16			crdt1;
 	__le16			crdt2;
 	__le16			crdt3;
-	__u8			rsvd134[122];
+	__u8			rsvd134[1];
+	__u8			ciu;
+	__le64			cirn;
+	__u8			rsvd144[112];
 	__le16			oacs;
 	__u8			acl;
 	__u8			aerl;
@@ -389,7 +394,8 @@ struct nvme_id_ctrl {
 	__u8			msdbd;
 	__u8			rsvd1804[2];
 	__u8			dctype;
-	__u8			rsvd1807[241];
+	__u8			ccrl;
+	__u8			rsvd1808[240];
 	struct nvme_id_power_state	psd[32];
 	__u8			vs[1024];
 };
-- 
2.56.1

