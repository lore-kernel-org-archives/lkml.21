Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098339;
	b=SUjcOn97kG1o03CCQHa4ZiY2HPZVY/tFIpV9pTihHbfzf55vWPui5A2sDD8dm8V37twK
	 fjiYRzVeocdw/Oh/p9Aqsjin0R4FiaptGACibBNIRdD45QBYiw1EyDwQeXGVIecKmnJ1L
	 pJLk+ocKq0ttDcmxixl/yIkODhIgsRBBUTWcAB1YEWfNsNM1/u25grpwlhL0yeYINi2BM
	 u4kyhBnVUexEH76mdzqqvE7ek5S8HuBbseXV713RK833g11KckneIryBRH2A8BAt09XC5
	 SI7stHNEISxKfx258AETIZlZgfhSE9EJKcJ45LWDWUsWpxfeq2Hztu5kw04NuWmhO8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CowCFx6lxJtqX8sXNJ2jtNS4HkIjJcPPofwT0o0qHCE=;
	b=kvqqGsu/UwO941cqjzB8LLw0/IEwoaYLiIUA7SOeChhxmBkIkOmWjzwujdvfZPTT5De/
	 iC2NKBckJ5XbWCtlorVqSYItOZmqonSG3nxUxpMlJtvgZFD/VrrDVib6i2Gk18h9AoIWI
	 38ArfyGh6YSCtqhMZV7TJ/YD5qL3Ha+Clq+A7MfcwRFnmZViSMht6nL5j6ocs9mJgWOfe
	 KIqDCE3pdP8o62g9vexxGumjNUq6nWxkosLqruwpwH8n5DE10pSedJ+p7TJL3FqjFK3Ff
	 L9iKSUxXaclc7cpTaDKNU2j0l1bVW7Zg8VRUlrTb6f+bX1YalrOoo+3sGUIUph4Cqiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tO0UsIaO;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5746606A681
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5746606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tO0UsIaO
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55d2d380f6aso19451491cf.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797098338; x=1797703138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CowCFx6lxJtqX8sXNJ2jtNS4HkIjJcPPofwT0o0qHCE=;
        b=tO0UsIaOXOMQJHUXBex30I7kolYk7zVq5u0lHSK0nhk/dr7BLfK/R/PiMGoFl/f3qi
         5oBvrhoQCvnbQ++8mmJ4RSWxZe4P8Cq03r/ShxPx1ZIPzVHUfyPZEqeF2nzA5phJspob
         f2DZi+ZTmkpQx7nKT45xcnEe9mhx7HTa8VZClwdlf620iSaZisnFoPK1bSx9+GJyd4CV
         aQrerIHxubOAIWQkiEPA8DKxIKz00AKYVge5L6jRzBJv55QMBk3/7qieAJmaUI+aEJ+c
         VQoAkY5vceEhBP4Oj0sO+XfalN8sSkw6abr+gILAAtDZvjN92DYxCgYUAcJInUfVRKGg
         58IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797098338; x=1797703138;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CowCFx6lxJtqX8sXNJ2jtNS4HkIjJcPPofwT0o0qHCE=;
        b=0PV1qbzfY+ZucQRHotqZRAwUAwQXFitUqwQVu0eakVT0e3EwYd7xmpDAu4W0S49n+m
         HSIzAkvkCuoDlJW12q9ct6de4o+g7ZwX0C1HYCKWxbuBY6Wla9EphlMKtCdpmq0atv8o
         VGm/3XE1rqD9jW5sglRlRo7K8b3YA/I258zgMVTBPr1Zc660ZIvONQB+fHbAjt09R5RK
         0oQSgM6Yp5wbYEOyBjoFapYNdaSdpC4XJNddeVkT5AXshYIS5z7l3Wtq3A8zUgCKlruV
         EmDrmVMQJ04IFiitFjowBtoCtfz2WX6aDCSqDT2QtKIE8hpu6bkiVqIcTAaZ+j0yJHEj
         4cEg==
X-Forwarded-Encrypted: i=1; AL+hErGZ+K+4nbil6/1SKMzymsUdFx+QtDZHX9aSMFNXJyap1JrVNZaRaRXMLv1V+ZkdwO2oyECLEVZNjDUfPgg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/n4g3ZURzvCURmKhOwCs1ZtQ9iM6IlvoJYi2UT6OVavi8QRv18
	+38QlBuDfTz88t6FDqi1oLNpS8oR9Rf0rtB/mhyMQAN4eIoeWXPGOXDFLP2YoGgsidg=
X-Gm-Gg: AZFdTZejvLEFu6wifLWR3xrpUkph5t5r9d5x4maCUKKmZQXCHkdOccBq9yIrpgrq6/f
	IdTqfy5/2YhtxmF7v5IIRu+p6pqZaPxCPTeJW/SA8fPuMgaHShjfOYekacwOUAsocFwBkBhfV04
	+RfJu6VmMHcx/NAPDbR7olQtfSKeP4morVUOkQCSTsSh/oLUBBZEy/Sp3d0VQWg5Y7pebuCq7Ml
	HpyOPyKl1aULaEl4r8A664qtsz6/e4nkDDv3Ifn4w5vXKQ6nr/A9YqwX8MSfXxzOJzcf816+DrI
	U/RaBFP60xRUZ9dVc7loMPcJPPC6xrxejCRH1/qE6jcE1BNAPeuGq3sdwpcL4I19pEjdT5sHNDK
	KcPpSydTmB+soKdoI/QOJ99rZgTbD9grY5JA5S0QbjZdohesk6bWc1SKLI1SnHQne01u933RbUl
	WoMj8M+F8+5XFvnC9A8rAq/tO4sw9JJNRoU12BmTN74GntGz048b65uOL1YgzW7SMoI7VM7T3VK
	XPmrQiB6gOlUi/p9HywX7JzdHdZ5EOLV77XLOfwOjUKk/nER5D8QGKt1MIPq2OxT7hdm6AmtrAF
	Hs7ZZQKCPAsY14IMiO6Wj1Ml5hk6n7zZbvZu8AxD4T5PDPXM7pGtv/3On2x2TzqFLuILJqs0omj
	iiUOWjeVCcmWvNj5eFfavC/A=
X-Received: by 2002:ac8:5751:0:b0:54d:8cea:50bb with SMTP id d75a77b69052e-55ea9dd21fbmr33064381cf.66.1797098337869;
        Sat, 12 Dec 2026 09:58:57 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:296d:bead:b9ad:301b])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a791b72sm42155321cf.24.2026.12.12.09.58.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 09:58:57 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Hannes Reinecke <hare@suse.de>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nvmet-auth: generate a DH key pair for each transaction
Date: Sat, 12 Dec 2026 12:58:56 -0500
Message-ID: <20261212175856.36822-1-bugs@stellman-greene.com>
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

nvmet_setup_dhgroup() generates a DH key pair when the controller is set
up, so nvmet_auth_challenge() uses the same DH value for every
authentication transaction on that controller. Generate a new key pair
in nvmet_auth_challenge() for each Challenge and free it after
nvmet_auth_ctrl_sesskey() derives the session key. This moves the cost
of generating the key pair from controller setup to each Challenge.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on nvme-7.5 23d20e47c809 (arm64 QEMU, KASAN, ffdhe2048): one DH
value in a connect and two reauthentications before, three after.

A reproducer is available on request.
 drivers/nvme/target/auth.c             | 134 +++++++++++++------------
 drivers/nvme/target/fabrics-cmd-auth.c |  21 ++--
 drivers/nvme/target/nvmet.h            |   8 +-
 3 files changed, 87 insertions(+), 76 deletions(-)

diff --git a/drivers/nvme/target/auth.c b/drivers/nvme/target/auth.c
index 3cbe90a432ef..c48d4ffa6c63 100644
--- a/drivers/nvme/target/auth.c
+++ b/drivers/nvme/target/auth.c
@@ -57,22 +57,14 @@ int nvmet_auth_set_key(struct nvmet_host *host, const char *secret,
 int nvmet_setup_dhgroup(struct nvmet_ctrl *ctrl, u8 dhgroup_id)
 {
 	const char *dhgroup_kpp;
-	int ret = 0;
+	struct crypto_kpp *dh_tfm;
 
 	pr_debug("%s: ctrl %d selecting dhgroup %d\n",
 		 __func__, ctrl->cntlid, dhgroup_id);
 
-	if (ctrl->dh_tfm) {
-		if (ctrl->dh_gid == dhgroup_id) {
-			pr_debug("%s: ctrl %d reuse existing DH group %d\n",
-				 __func__, ctrl->cntlid, dhgroup_id);
-			return 0;
-		}
-		crypto_free_kpp(ctrl->dh_tfm);
-		ctrl->dh_tfm = NULL;
-		ctrl->dh_gid = 0;
-	}
-
+	if (ctrl->dh_gid == dhgroup_id)
+		return 0;
+	ctrl->dh_gid = NVME_AUTH_DHGROUP_NULL;
 	if (dhgroup_id == NVME_AUTH_DHGROUP_NULL)
 		return 0;
 
@@ -82,45 +74,12 @@ int nvmet_setup_dhgroup(struct nvmet_ctrl *ctrl, u8 dhgroup_id)
 			 __func__, ctrl->cntlid, dhgroup_id);
 		return -EINVAL;
 	}
-	ctrl->dh_tfm = crypto_alloc_kpp(dhgroup_kpp, 0, 0);
-	if (IS_ERR(ctrl->dh_tfm)) {
-		pr_debug("%s: ctrl %d failed to setup DH group %d, err %ld\n",
-			 __func__, ctrl->cntlid, dhgroup_id,
-			 PTR_ERR(ctrl->dh_tfm));
-		ret = PTR_ERR(ctrl->dh_tfm);
-		ctrl->dh_tfm = NULL;
-		ctrl->dh_gid = 0;
-	} else {
-		ctrl->dh_gid = dhgroup_id;
-		pr_debug("%s: ctrl %d setup DH group %d\n",
-			 __func__, ctrl->cntlid, ctrl->dh_gid);
-		ret = nvme_auth_gen_privkey(ctrl->dh_tfm, ctrl->dh_gid);
-		if (ret < 0) {
-			pr_debug("%s: ctrl %d failed to generate private key, err %d\n",
-				 __func__, ctrl->cntlid, ret);
-			kfree_sensitive(ctrl->dh_key);
-			ctrl->dh_key = NULL;
-			return ret;
-		}
-		ctrl->dh_keysize = crypto_kpp_maxsize(ctrl->dh_tfm);
-		kfree_sensitive(ctrl->dh_key);
-		ctrl->dh_key = kzalloc(ctrl->dh_keysize, GFP_KERNEL);
-		if (!ctrl->dh_key) {
-			pr_warn("ctrl %d failed to allocate public key\n",
-				ctrl->cntlid);
-			return -ENOMEM;
-		}
-		ret = nvme_auth_gen_pubkey(ctrl->dh_tfm, ctrl->dh_key,
-					   ctrl->dh_keysize);
-		if (ret < 0) {
-			pr_warn("ctrl %d failed to generate public key\n",
-				ctrl->cntlid);
-			kfree(ctrl->dh_key);
-			ctrl->dh_key = NULL;
-		}
-	}
-
-	return ret;
+	dh_tfm = crypto_alloc_kpp(dhgroup_kpp, 0, 0);
+	if (IS_ERR(dh_tfm))
+		return PTR_ERR(dh_tfm);
+	crypto_free_kpp(dh_tfm);
+	ctrl->dh_gid = dhgroup_id;
+	return 0;
 }
 
 u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq, bool reset)
@@ -207,6 +166,56 @@ u8 nvmet_setup_auth(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq, bool reset)
 	return ret;
 }
 
+static void nvmet_auth_sq_free_dhkey(struct nvmet_sq *sq)
+{
+	if (sq->dhchap_tfm) {
+		crypto_free_kpp(sq->dhchap_tfm);
+		sq->dhchap_tfm = NULL;
+	}
+	kfree_sensitive(sq->dhchap_pubkey);
+	sq->dhchap_pubkey = NULL;
+	sq->dhchap_pubkey_len = 0;
+}
+
+int nvmet_auth_sq_gen_dhkey(struct nvmet_req *req)
+{
+	struct nvmet_sq *sq = req->sq;
+	struct nvmet_ctrl *ctrl = sq->ctrl;
+	const char *dhgroup_kpp;
+	int ret;
+
+	nvmet_auth_sq_free_dhkey(sq);
+	if (ctrl->dh_gid == NVME_AUTH_DHGROUP_NULL)
+		return 0;
+
+	dhgroup_kpp = nvme_auth_dhgroup_kpp(ctrl->dh_gid);
+	if (!dhgroup_kpp)
+		return -EINVAL;
+	sq->dhchap_tfm = crypto_alloc_kpp(dhgroup_kpp, 0, 0);
+	if (IS_ERR(sq->dhchap_tfm)) {
+		ret = PTR_ERR(sq->dhchap_tfm);
+		sq->dhchap_tfm = NULL;
+		return ret;
+	}
+	ret = nvme_auth_gen_privkey(sq->dhchap_tfm, ctrl->dh_gid);
+	if (ret < 0)
+		goto out_free;
+	sq->dhchap_pubkey_len = crypto_kpp_maxsize(sq->dhchap_tfm);
+	sq->dhchap_pubkey = kzalloc(sq->dhchap_pubkey_len, GFP_KERNEL);
+	if (!sq->dhchap_pubkey) {
+		ret = -ENOMEM;
+		goto out_free;
+	}
+	ret = nvme_auth_gen_pubkey(sq->dhchap_tfm, sq->dhchap_pubkey,
+				   sq->dhchap_pubkey_len);
+	if (ret < 0)
+		goto out_free;
+	return 0;
+out_free:
+	nvmet_auth_sq_free_dhkey(sq);
+	return ret;
+}
+
 void nvmet_auth_sq_free(struct nvmet_sq *sq)
 {
 	sq->auth_expiry_active = false;
@@ -218,6 +227,7 @@ void nvmet_auth_sq_free(struct nvmet_sq *sq)
 	kfree(sq->dhchap_skey);
 	sq->dhchap_skey = NULL;
 	sq->dhchap_skey_len = 0;
+	nvmet_auth_sq_free_dhkey(sq);
 }
 
 void nvmet_auth_sq_destroy(struct nvmet_sq *sq)
@@ -229,14 +239,7 @@ void nvmet_auth_sq_destroy(struct nvmet_sq *sq)
 void nvmet_destroy_auth(struct nvmet_ctrl *ctrl)
 {
 	ctrl->shash_id = 0;
-
-	if (ctrl->dh_tfm) {
-		crypto_free_kpp(ctrl->dh_tfm);
-		ctrl->dh_tfm = NULL;
-		ctrl->dh_gid = 0;
-	}
-	kfree_sensitive(ctrl->dh_key);
-	ctrl->dh_key = NULL;
+	ctrl->dh_gid = 0;
 
 	if (ctrl->host_key) {
 		nvme_auth_free_key(ctrl->host_key);
@@ -412,16 +415,16 @@ int nvmet_auth_ctrl_exponential(struct nvmet_req *req,
 	struct nvmet_ctrl *ctrl = req->sq->ctrl;
 	int ret = 0;
 
-	if (!ctrl->dh_key) {
+	if (!req->sq->dhchap_pubkey) {
 		pr_warn("ctrl %d no DH public key!\n", ctrl->cntlid);
 		return -ENOKEY;
 	}
-	if (buf_size != ctrl->dh_keysize) {
+	if (buf_size != req->sq->dhchap_pubkey_len) {
 		pr_warn("ctrl %d DH public key size mismatch, need %zu is %d\n",
-			ctrl->cntlid, ctrl->dh_keysize, buf_size);
+			ctrl->cntlid, req->sq->dhchap_pubkey_len, buf_size);
 		ret = -EINVAL;
 	} else {
-		memcpy(buf, ctrl->dh_key, buf_size);
+		memcpy(buf, req->sq->dhchap_pubkey, buf_size);
 #ifdef CONFIG_NVME_TARGET_AUTH_DEBUG
 		pr_debug("%s: ctrl %d public key %*ph\n", __func__,
 			 ctrl->cntlid, (int)buf_size, buf);
@@ -437,15 +440,18 @@ int nvmet_auth_ctrl_sesskey(struct nvmet_req *req,
 	struct nvmet_ctrl *ctrl = req->sq->ctrl;
 	int ret;
 
+	if (!req->sq->dhchap_tfm)
+		return -ENOKEY;
 	req->sq->dhchap_skey_len = nvme_auth_hmac_hash_len(ctrl->shash_id);
 	req->sq->dhchap_skey = kzalloc(req->sq->dhchap_skey_len, GFP_KERNEL);
 	if (!req->sq->dhchap_skey)
 		return -ENOMEM;
-	ret = nvme_auth_gen_session_key(ctrl->dh_tfm,
+	ret = nvme_auth_gen_session_key(req->sq->dhchap_tfm,
 					pkey, pkey_size,
 					req->sq->dhchap_skey,
 					req->sq->dhchap_skey_len,
 					ctrl->shash_id);
+	nvmet_auth_sq_free_dhkey(req->sq);
 	if (ret)
 		pr_debug("failed to compute session key, err %d\n", ret);
 #ifdef CONFIG_NVME_TARGET_AUTH_DEBUG
diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
index 8b60065cbc2d..acbfcd082b44 100644
--- a/drivers/nvme/target/fabrics-cmd-auth.c
+++ b/drivers/nvme/target/fabrics-cmd-auth.c
@@ -158,12 +158,12 @@ static u8 nvmet_auth_reply(struct nvmet_req *req, void *d, u32 tl)
 		 data->hl, data->cvalid, dhvlen);
 
 	if (dhvlen) {
-		if (!ctrl->dh_tfm)
+		if (!req->sq->dhchap_tfm)
 			return NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD;
 		if (nvmet_auth_ctrl_sesskey(req, data->rval + 2 * data->hl,
 					    dhvlen) < 0)
 			return NVME_AUTH_DHCHAP_FAILURE_DHGROUP_UNUSABLE;
-	} else if (ctrl->dh_tfm) {
+	} else if (req->sq->dhchap_tfm) {
 		return NVME_AUTH_DHCHAP_FAILURE_INCORRECT_PAYLOAD;
 	}
 
@@ -438,12 +438,15 @@ static int nvmet_auth_challenge(struct nvmet_req *req, void *d, u32 al)
 {
 	struct nvmf_auth_dhchap_challenge_data *data = d;
 	struct nvmet_ctrl *ctrl = req->sq->ctrl;
-	int ret = 0;
+	int ret;
 	int hash_len = nvme_auth_hmac_hash_len(ctrl->shash_id);
 	size_t data_size = sizeof(*data) + hash_len;
 
-	if (ctrl->dh_tfm)
-		data_size += ctrl->dh_keysize;
+	ret = nvmet_auth_sq_gen_dhkey(req);
+	if (ret)
+		return ret;
+	if (req->sq->dhchap_tfm)
+		data_size += req->sq->dhchap_pubkey_len;
 	if (al < data_size) {
 		pr_debug("%s: buffer too small (al %u need %zu)\n", __func__,
 			 al, data_size);
@@ -462,15 +465,15 @@ static int nvmet_auth_challenge(struct nvmet_req *req, void *d, u32 al)
 		return -ENOMEM;
 	get_random_bytes(req->sq->dhchap_c1, data->hl);
 	memcpy(data->cval, req->sq->dhchap_c1, data->hl);
-	if (ctrl->dh_tfm) {
+	if (req->sq->dhchap_tfm) {
 		data->dhgid = ctrl->dh_gid;
-		data->dhvlen = cpu_to_le16(ctrl->dh_keysize);
+		data->dhvlen = cpu_to_le16(req->sq->dhchap_pubkey_len);
 		ret = nvmet_auth_ctrl_exponential(req, data->cval + data->hl,
-						  ctrl->dh_keysize);
+						  req->sq->dhchap_pubkey_len);
 	}
 	pr_debug("%s: ctrl %d qid %d seq %d transaction %d hl %d dhvlen %zu\n",
 		 __func__, ctrl->cntlid, req->sq->qid, req->sq->dhchap_s1,
-		 req->sq->dhchap_tid, data->hl, ctrl->dh_keysize);
+		 req->sq->dhchap_tid, data->hl, req->sq->dhchap_pubkey_len);
 	return ret;
 }
 
diff --git a/drivers/nvme/target/nvmet.h b/drivers/nvme/target/nvmet.h
index 2c2460ef5e2b..7800d9a2d3f1 100644
--- a/drivers/nvme/target/nvmet.h
+++ b/drivers/nvme/target/nvmet.h
@@ -176,6 +176,9 @@ struct nvmet_sq {
 	u32			dhchap_s2;
 	u8			*dhchap_skey;
 	int			dhchap_skey_len;
+	struct crypto_kpp	*dhchap_tfm;
+	u8			*dhchap_pubkey;
+	size_t			dhchap_pubkey_len;
 #endif
 #ifdef CONFIG_NVME_TARGET_TCP_TLS
 	struct key		*tls_key;
@@ -312,10 +315,7 @@ struct nvmet_ctrl {
 	struct nvme_dhchap_key	*host_key;
 	struct nvme_dhchap_key	*ctrl_key;
 	u8			shash_id;
-	struct crypto_kpp	*dh_tfm;
 	u8			dh_gid;
-	u8			*dh_key;
-	size_t			dh_keysize;
 #endif
 #ifdef CONFIG_NVME_TARGET_TCP_TLS
 	struct key		*tls_key;
@@ -1014,6 +1014,8 @@ static inline bool nvmet_has_auth(struct nvmet_ctrl *ctrl, struct nvmet_sq *sq)
 {
 	return ctrl->host_key != NULL && !nvmet_queue_tls_keyid(sq);
 }
+
+int nvmet_auth_sq_gen_dhkey(struct nvmet_req *req);
 int nvmet_auth_ctrl_exponential(struct nvmet_req *req,
 				u8 *buf, int buf_size);
 int nvmet_auth_ctrl_sesskey(struct nvmet_req *req,
-- 
2.53.0

