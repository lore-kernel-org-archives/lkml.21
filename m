Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085671;
	b=a4zejX02pBw8v5xnsxwZQ/91EzzzwrmMJ0oeSqfr/tP8PRqHyzf6J1r+sm8DTJw1Can7
	 hHVRmAypxsjoLdGFRg5NFMFnXaIdSbxTPssLAO0PJR66TW89vNEeTKXECpBd6YeZcSlXb
	 1g0UgaS950EO72PsX10Yy0tuxu9ZJuEamOuRidG6fltL97okTiE1ge//DUMBDpgu28xDf
	 MDQTpC4W1e271f3PBpXPhYeQF9podbNzx9EN6c/GIsPSYHQKXc/SJgiRlGJbw1OaCYgt2
	 qn/pi1KUbqv0qO80brO2Ns7tXLO2Y5jCzsTftrysmdgu5bTvOxM5ximi0yj9rXW4PNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7/4So2vgEb6gR1a7T03txytwby/RCnDjKofvKK7v4mA=;
	b=qMT6L/DWLiiwcZhwwKl+yG4x4l+LfrrSUo2qnYNZt6LNYnt0VfeFHgHApZpvDaXBo/1a
	 HRGAp0fvyZ74+li169a3MubpEzsDKH2hKjEEgDZ9HI/MLrPqT4pL0WtV0NfuGosOgIJzi
	 +lBBjS718UHY5KSjTRrx3DaEHHCMj4XQNyhErXjo2ahi6J+ocMRUe0MCbwDFdMiw5hvyZ
	 4zTOjIZ73FIIESlm4kI0Czxlfi/pVwYdXCb83Jn2lobuoXOni1lPPz1kex0MDzwYBis0G
	 oMJQ0DDieHaQ/AOE10fJnoZnDfqPBnNa+/EhWGcRXv7HSdiJv94TIpyJzGMSqUtW1Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=ACXpQnon;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDE6B606A69D
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDE6B606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=ACXpQnon
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38adbe81e8dso3158121eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:14:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085670; x=1798690470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7/4So2vgEb6gR1a7T03txytwby/RCnDjKofvKK7v4mA=;
        b=ACXpQnonVkPZ6yhMQGXGPYClVgRppevcD84PBqeLnrf5al7aIj6GkAduvQNU0GDrJc
         48I5EAbe7yniZ3IB7fjlvOYByhcClt/8pgG9hA+R8OGGuumvdosFuj49FiwVgKJU9crJ
         rvIvtuvXwoUsiw4bnasQf6Y6Vgf+x0f9EVpY+ogwzVHfetU/eWemB6w+ZYrK62j8Gvpa
         gWGO5WR8eUnppF/nSJHrHdzv9aB4qx9Omufr2swLO+50n01XrP2QMOxj/NjXloafLZij
         idDfSHk74j4RN91UotC68Y00yV/rkODCoz/TNBR/NzFV5edRCQUcfD1xxAAKnT7c26bk
         N+jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085670; x=1798690470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7/4So2vgEb6gR1a7T03txytwby/RCnDjKofvKK7v4mA=;
        b=kAnaJYLKJhRVtVKCLwwDn+nQDrcYJdk9qK/uqhWDbkgpkAHrlxkUk17v+J4dMSoo/I
         492BKYIRT+TvD2ed0CPK7OfoJu3N15uStlsXx/+26Ow70EHn2woiub784v3JFVpoSN7c
         TYuhIpkIdncRl6s5n5eOoOvAnVLeUqEJZnxEqkBcKB4/n0QC4AqyDrgIclaNY1feXSJd
         sIkU+6irC5dxPuqitGVI3wAz7VCB+7tGmrZj2Zg7EmiSqWkd14m5koJG6E+uIv2QdG9z
         d/m7eKjU2Mf/AASu2lLytUfnBrwv3X7cpBCyuFm92/GBMUyhAd2JH0DvKKPfFTeW4crc
         IwiQ==
X-Forwarded-Encrypted: i=1; AL+hErFYK72dZJ8FEYC0+2XJ3bfox1MDcLoMdqumUA31gAWcy5QtsWiOWMU3wkPMjyXOdiFSWaKX2XJCLNUh/mY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhWOk5aGOYExrIRYGyZgYoidAPnQYBekwOhvKQ9nXZsy0dbmsJ
	IsgerqaER397+CaZq5GVQZuPYcy3XLmo/MTShPGziJk2h1BOgiUlE9UzMjpvglNjbmg=
X-Gm-Gg: AZFdTZfHsgQzjRL0rPnoQMQDbd+0n5i0CE6A04Ib6aPiGaKLSGcGNOP+oz6C0NT5vV+
	76SrRbMAB7CgpYlXooOscpr0XXPgzvwO2j4nsiJtMHoUbdh4zAX01G10aoVBtzo+EqShLlhKJ5n
	t5ncyodBtS9c7f72d+7gHQCmrWojBgttTf4BunGtcbXP6yMAlN8v3qfmz0SOMsiCWdjZ9mqO8Xb
	/V7h+exo519aKpu0v6oWYcgs2qAE/lweJnXBzwJJCPvU5O5Z5GppYSAUQsiPMHxsau6o6HSzsBG
	YELmJwdlzlqG1vGpuxQKEfa0EaFRTr8w4JMeNyQxo4CKy9QiUJ4VzWm4qHp2aHivuJuKJGR/twI
	F9gDuacfD6wxf7H1G+0Vwk/hnw25GSDzbnu2edYeyxG/rly4nBVSIvWI3lzjWCIdV02xqiavffB
	imG/Vx+u+YuBZqJQi10Rov/DaVE69DAKrGhVcyuGk67J9/6aIruRYIzHQezxn1Dz5eIBjeqR6FI
	Uto0VKTElS8aeLYCg7vA8+wBCym8kq35t3kk6c+e05ZIenFYWv4ovSY9P7W1WDcH6g3D7posehp
	Q0rWRQIh0jkPyepfYOghMURU2Q+fgTe4ulADGk0rmly/N/rllns7HeTu27pb6WlO0yzqoe5xUS9
	o9iM=
X-Received: by 2002:a05:693c:69c1:b0:38d:233d:423b with SMTP id 5a478bee46e88-38d233d474amr10073eec.7.1798085669788;
        Wed, 23 Dec 2026 20:14:29 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:29 -0800 (PST)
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
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 16/17] nvmet: Add support for CQT to nvme target
Date: Wed, 23 Dec 2026 21:13:03 -0700
Message-ID: <20261224041350.4091690-17-mkhalfella@purestorage.com>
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

TP4129 KATO Corrections and Clarifications defined CQT (Command Quiesce
Time) which is used along with KATO (Keep Alive Timeout) to set an upper
time limit for attempting Cross-Controller Recovery. CQT is added as a
subsystem attribute that defaults to 0 to maintain the current behavior.
Changing attr_cqt disconnects the existing controllers of the subsystem
so that hosts reconnect and read the new value.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Reviewed-by: Sagi Grimberg <sagi@grimberg.me>
Reviewed-by: Daniel Wagner <dwagner@suse.de>
---
 drivers/nvme/target/admin-cmd.c |  1 +
 drivers/nvme/target/configfs.c  | 36 +++++++++++++++++++++++++++++++++
 drivers/nvme/target/core.c      |  3 +++
 drivers/nvme/target/nvmet.h     |  2 ++
 drivers/nvme/target/passthru.c  |  2 +-
 include/linux/nvme.h            |  5 ++++-
 6 files changed, 47 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/admin-cmd.c b/drivers/nvme/target/admin-cmd.c
index 1917e93d1726..6554b9886987 100644
--- a/drivers/nvme/target/admin-cmd.c
+++ b/drivers/nvme/target/admin-cmd.c
@@ -753,6 +753,7 @@ static void nvmet_execute_identify_ctrl(struct nvmet_req *req)
 	id->cntlid = cpu_to_le16(ctrl->cntlid);
 	id->ver = cpu_to_le32(ctrl->subsys->ver);
 	if (!nvmet_is_disc_subsys(ctrl->subsys)) {
+		id->cqt = cpu_to_le16(ctrl->cqt);
 		id->ciu = ctrl->ciu;
 		id->cirn = cpu_to_le64(ctrl->cirn);
 		id->ccrl = NVMF_CCR_LIMIT;
diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index c60d6c8949d2..8a601858b3ab 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -1817,6 +1817,41 @@ static ssize_t nvmet_subsys_attr_pi_enable_store(struct config_item *item,
 CONFIGFS_ATTR(nvmet_subsys_, attr_pi_enable);
 #endif
 
+static ssize_t nvmet_subsys_attr_cqt_show(struct config_item *item,
+					  char *page)
+{
+	return snprintf(page, PAGE_SIZE, "%u\n", to_subsys(item)->cqt);
+}
+
+static ssize_t nvmet_subsys_attr_cqt_store(struct config_item *item,
+					   const char *page, size_t cnt)
+{
+	struct nvmet_subsys *subsys = to_subsys(item);
+	struct nvmet_ctrl *ctrl;
+	u16 cqt;
+
+	if (nvmet_is_disc_subsys(subsys))
+		return -EINVAL;
+
+	if (sscanf(page, "%hu\n", &cqt) != 1)
+		return -EINVAL;
+
+	down_write(&nvmet_config_sem);
+	mutex_lock(&subsys->lock);
+	if (subsys->cqt == cqt)
+		goto out;
+
+	subsys->cqt = cqt;
+	/* Force reconnect */
+	list_for_each_entry(ctrl, &subsys->ctrls, subsys_entry)
+		ctrl->ops->delete_ctrl(ctrl);
+out:
+	mutex_unlock(&subsys->lock);
+	up_write(&nvmet_config_sem);
+	return cnt;
+}
+CONFIGFS_ATTR(nvmet_subsys_, attr_cqt);
+
 static ssize_t nvmet_subsys_attr_qid_max_show(struct config_item *item,
 					      char *page)
 {
@@ -1859,6 +1894,7 @@ static struct configfs_attribute *nvmet_subsys_attrs[] = {
 	&nvmet_subsys_attr_attr_vendor_id,
 	&nvmet_subsys_attr_attr_subsys_vendor_id,
 	&nvmet_subsys_attr_attr_model,
+	&nvmet_subsys_attr_attr_cqt,
 	&nvmet_subsys_attr_attr_qid_max,
 	&nvmet_subsys_attr_attr_ieee_oui,
 	&nvmet_subsys_attr_attr_firmware,
diff --git a/drivers/nvme/target/core.c b/drivers/nvme/target/core.c
index b313009182bb..ec65acb4aec8 100644
--- a/drivers/nvme/target/core.c
+++ b/drivers/nvme/target/core.c
@@ -1985,6 +1985,7 @@ struct nvmet_ctrl *nvmet_alloc_ctrl(struct nvmet_alloc_ctrl_args *args)
 	ctrl->cntlid = ret;
 
 	if (!nvmet_is_disc_subsys(ctrl->subsys)) {
+		ctrl->cqt = subsys->cqt;
 		ctrl->ciu = get_random_u8() ? : 1;
 		ctrl->cirn = get_random_u64() ? : 1;
 	}
@@ -2215,10 +2216,12 @@ struct nvmet_subsys *nvmet_subsys_alloc(const char *subsysnqn,
 
 	switch (type) {
 	case NVME_NQN_NVME:
+		subsys->cqt = NVMF_CQT_MS;
 		subsys->max_qid = NVMET_NR_QUEUES;
 		break;
 	case NVME_NQN_DISC:
 	case NVME_NQN_CURR:
+		subsys->cqt = 0;
 		subsys->max_qid = 0;
 		break;
 	default:
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index 108bf65860c8..e25d44c8f07a 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -291,6 +291,7 @@ struct nvmet_ctrl {
 	uuid_t			hostid;
 	u16			cntlid;
 	u16			max_qid;
+	u16			cqt;
 	u8			ciu;
 	u32			kato;
 	u64			cirn;
@@ -382,6 +383,7 @@ struct nvmet_subsys {
 #ifdef CONFIG_NVME_TARGET_DEBUGFS
 	struct dentry		*debugfs_dir;
 #endif
+	u16			cqt;
 	u16			max_qid;
 
 	u64			ver;
diff --git a/drivers/nvme/target/passthru.c b/drivers/nvme/target/passthru.c
index 9f5d0e728412..cfc5a4fc6ac6 100644
--- a/drivers/nvme/target/passthru.c
+++ b/drivers/nvme/target/passthru.c
@@ -106,7 +106,7 @@ static u16 nvmet_passthru_override_id_ctrl(struct nvmet_req *req)
 		goto out_free;
 
 	id->cntlid = cpu_to_le16(ctrl->cntlid);
-	id->cirn = id->ciu = id->ccrl = 0;
+	id->cirn = id->ciu = id->ccrl = id->cqt = 0;
 	id->ver = cpu_to_le32(ctrl->subsys->ver);
 
 	/*
diff --git a/include/linux/nvme.h b/include/linux/nvme.h
index d1736668c5f4..87e8a4205ac5 100644
--- a/include/linux/nvme.h
+++ b/include/linux/nvme.h
@@ -21,6 +21,7 @@
 #define NVMF_TRADDR_SIZE	256
 #define NVMF_TSAS_SIZE		256
 
+#define NVMF_CQT_MS		0
 #define NVMF_CCR_LIMIT		4
 #define NVMF_CCR_PER_PAGE	511
 
@@ -368,7 +369,9 @@ struct nvme_id_ctrl {
 	__u8			anacap;
 	__le32			anagrpmax;
 	__le32			nanagrpid;
-	__u8			rsvd352[160];
+	__u8			rsvd352[34];
+	__le16			cqt;
+	__u8			rsvd388[124];
 	__u8			sqes;
 	__u8			cqes;
 	__le16			maxcmd;
-- 
2.56.1

