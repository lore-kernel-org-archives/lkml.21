Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797098337;
	b=buzCJ2zI+OL4XQLQu3jMiZcqAirwNfRD08XedEhui2vzgjVyxbGvOrtmxG5qtf42v78c
	 vepCj65siu/jND1mjo8ZeSa2eTSypr2HY0g6xT6cRBMcab49+Vv8W9rrdW0vFpz8I5YBo
	 GpvJR4zFrGwXN0evihjRlBZYk8+k24WMNz3aPAcBXi+HG0jPe8+C4VopvQYYN9lSitHdc
	 +2uYo72QKHLiCEt8ABtoFWVGudOO4Ge6HaW9pwZIGB5Oxs6jvP1aEmvjt9CzODRIGnLXe
	 J4n6RRr8BNoQGT3NuPbsVikVx/WOz2bLrynfX2bgWoxktAvohGtR3cd38bkS3cfeWIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797098337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VVMRIOhFJ+hV3Iif/c5MhVZmRzHY2nWm2Dko+EJ71QU=;
	b=bDt/9443buV1VoOF/DQ7gGmAro4BbGG5yu0w2oOecRHgF+c2dpBMy4gJ1p4qKpchCD11
	 QkuJFWNPIw5oYVFwZ5jey6FkxDZhafLLAqEdaxTtM+qcYkhLPbJ14uuhacWhqEanAzF+e
	 4vu8rwX50fEP4vuOklrgY4ku2k8W7AV9mnVDG0pcZIcSFIgaNn5sCOYgmaMZtHdTHjZNu
	 ZMQqI9e7Ko6C0+N4gbknp4yahd1/2gNe0mRbkpbfppv+Q3SarR4PKg9uWSmoVK2zWHNLG
	 m3TnUCnFXPe6+BJiwNMsSOcyKLid8+BnN6OkCkNSHasbMwPixUGfXzerdQNqKMVCt/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=N4Y+M2V6;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99C1B606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99C1B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=N4Y+M2V6
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-92125687442so19380166d6.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:58:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797098335; x=1797703135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VVMRIOhFJ+hV3Iif/c5MhVZmRzHY2nWm2Dko+EJ71QU=;
        b=N4Y+M2V6akFC3GRzzvroko/0g2hiM1jTSi/vJPWPGtD1fH2MvTJeVT86TxPZbIH9BZ
         8Zl/cgzOxz8efljz7m7du2MtwNBOylaJiEcCjc3n/hBNo7aELRyQGqcge7AqRrS3csxM
         2mOnJdJYyOYjL9hEFGI4542mwx447ETh8MCxzdPJW7Vbh2row1bYkcldtp3bWAeLC473
         eHgjgYD7o1gR4LAiPSkWowInIDKXkUbw0vbz+lTUKSREig2Q5vON7a34xslYmYcP4RsU
         UeMk6UCSWn+44walWf4Ic+kEcyVWoLXosQtK9pR6t15utU+ZCEUkY1ETVIGhPSLuQ2ds
         Zlwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797098335; x=1797703135;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VVMRIOhFJ+hV3Iif/c5MhVZmRzHY2nWm2Dko+EJ71QU=;
        b=LTrJAqUMfRa+cHaoB6qPW2x2sHqTj9eQomGX0wdPJAgG8yX00A8AhLhofz0Jc1Ehqj
         /sZnPhys8imxml0LZkOyPJzJBOZFVwhf3MamJjPpbTD+5VcK13MkBy5ftM2H6TAuBrFD
         7QyLA/p+O5xZfsfee3k4y9OiVIAd7HMsPrYwRNFovdOYkFyndVW8CmW3uN9cVKalnoqM
         t4P0w0w2OSo+k7HnDVfSMTXePblPoa4zuPobPK0F7CHPiHs/+QSv6TafACiWqDDGtZK9
         Dv1guRaF4C2kNwWXAfA4oBFOTtRyWUguiEkGvjTinGozZfqOOZn9mN3cCDu5OmE6qVov
         4PuQ==
X-Forwarded-Encrypted: i=1; AL+hErELgetpPp4uYA5nWaFjIeP8/vmNVwepmQ79iOaYAZ0ptnWja0HDFJx5Xw8KErvVMjnxhjBqBqmAu8aKUhU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8m1A/T+10bz6Lf5lkzPbtT1YniBgZCaBENgkkfHi8y8Ud+8RB/
	Wemhm6UBkTLBzqjMrrAJVuk5qAbmwAr7xwj/jd4topY0u20uBFsuSPk3MEAl0lbCD9o=
X-Gm-Gg: AZFdTZeWvp/zqAE5eOC/rm3HNbwXRrr1PwGFalB/HKldlNetLrenWnNjRJAdwlPeWJ5
	lhj20UxAnE1bvqU9CmLAo8xprvLqTpezWB9nUR1BYZhppb7/fmpcMwwWYDEZuA+P0VLCQIEeCAp
	iMA9mXWaqjDrSEXQ8OEMf0iTEQ+AN7PYsSz0rDlk8GyUweXHD0vtk8vcD+gduYpxtoorAN2fT33
	wOYz4psDxmzpLqUwdQ3wDA0ebRVCR8sknUDxPRUJE1yLYadWrbBmsuzvP0gCvE86wVl6xLBxOSw
	bmLScdMlYHnfvTAvW1sEsSr24i8Oe3fE0tXdH9/yL2CLzoyOpQL6kFx4qQV5H0pI1YUuO/2EaJP
	b03U8zI5/HoN/LLmY5JOqpr/uIVsOcVY5OgFFlgdR+EOs1qzgESzaKhuduX9vVmDmgsx5Aw5nUO
	XfbzP9Jz6APig/SBvQFv0FTdM1JGbMyupms1zSa/FZibGYuqk5+9nSzcO1YOHtwbxK7Jq4Ba1Zu
	/lbJaJbFJDmIfsfH4geu8X9GJ4tjZeQZtrG2ynyWRz3YgN0VIDVh1mjAm/s1EybOoQuBQMEyPJO
	xM8U9StjUbI8mZXYVlGJRJKM0PpnQLtfcFDz2+AQGnryZsqtakZBnDKSYQ0SAqnbbSFdVFajPcF
	MTw==
X-Received: by 2002:ac8:5dca:0:b0:55d:1944:a2b9 with SMTP id d75a77b69052e-55eab5c43d1mr26473891cf.51.1797098334000;
        Sat, 12 Dec 2026 09:58:54 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:296d:bead:b9ad:301b])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a5638d6sm42446631cf.5.2026.12.12.09.58.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 09:58:53 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Hannes Reinecke <hare@suse.de>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Cc: Keith Busch <kbusch@kernel.org>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] nvmet-auth: keep PSK inputs until AUTH_Success2
Date: Sat, 12 Dec 2026 12:58:52 -0500
Message-ID: <20261212175852.36779-1-bugs@stellman-greene.com>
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

nvmet_execute_auth_receive() frees C1, C2 and the session key after
AUTH_Success1. When a host requests secure channel concatenation with
bidirectional authentication, nvmet_auth_insert_psk() fails with -EINVAL
because it no longer has the data it needs to generate the TLS PSK.

If the queue's SC_C requests concatenation, keep C1, C2 and the session
key until AUTH_Success2. Restart the expiry timer so
nvmet_auth_expired_work() frees them if AUTH_Success2 never arrives.
Don't free them if nvmet_execute_auth_send() rejects a command while
waiting for AUTH_Success2.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: fa2e0f8bbc68 ("nvmet-tcp: support secure channel concatenation")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: Use the queue's sc_c instead of ctrl->concat to decide retention.
v2: Keep the inputs when nvmet_execute_auth_send() rejects a command.
v2: Rearm auth_expired_work after AUTH_Success1.
v1: https://lore.kernel.org/all/20261211184452.74067-1-bugs@stellman-greene.com/

Tested on nvme-7.5 in arm64 QEMU with KASAN and a host patched for
bidirectional concat: no -EINVAL, also with a test-only rejected Send
and a forced expiry during AUTH_Success1. No TLS connection completed.

A reproducer is available on request.

 drivers/nvme/target/fabrics-cmd-auth.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/fabrics-cmd-auth.c b/drivers/nvme/target/fabrics-cmd-auth.c
index 8b60065cbc2d..c9a8db109607 100644
--- a/drivers/nvme/target/fabrics-cmd-auth.c
+++ b/drivers/nvme/target/fabrics-cmd-auth.c
@@ -29,6 +29,7 @@ static void nvmet_auth_expired_work(struct work_struct *work)
 		 __func__, sq->ctrl->cntlid, sq->qid, sq->dhchap_tid);
 	sq->dhchap_step = NVME_AUTH_DHCHAP_MESSAGE_NEGOTIATE;
 	sq->dhchap_tid = -1;
+	nvmet_auth_sq_free(sq);
 out_unlock:
 	mutex_unlock(&sq->auth_lock);
 }
@@ -414,6 +415,8 @@ void nvmet_execute_auth_send(struct nvmet_req *req)
 		pr_debug("%s: ctrl %d qid %d nvme status %x error loc %d\n",
 			 __func__, ctrl->cntlid, req->sq->qid,
 			 status, req->error_loc);
+	if (status && req->sq->dhchap_step == NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2)
+		goto complete;
 	if (req->sq->dhchap_step != NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2 &&
 	    req->sq->dhchap_step != NVME_AUTH_DHCHAP_MESSAGE_FAILURE2) {
 		unsigned long auth_expire = min_t(u64, MAX_JIFFY_OFFSET,
@@ -633,7 +636,17 @@ void nvmet_execute_auth_receive(struct nvmet_req *req)
 	status = nvmet_copy_to_sgl(req, 0, d, al);
 	kfree(d);
 done:
-	if (req->sq->dhchap_step == NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2)
+	if (req->sq->dhchap_step == NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2 &&
+	    req->sq->sc_c != NVME_AUTH_SECP_NOSC && req->sq->dhchap_s2) {
+		if (!status) {
+			unsigned long auth_expire = min_t(u64, MAX_JIFFY_OFFSET,
+				(u64)(ctrl->kato ? ctrl->kato : 120) * HZ);
+
+			req->sq->auth_expiry_active = true;
+			mod_delayed_work(system_percpu_wq,
+					 &req->sq->auth_expired_work, auth_expire);
+		}
+	} else if (req->sq->dhchap_step == NVME_AUTH_DHCHAP_MESSAGE_SUCCESS2)
 		nvmet_auth_sq_free(req->sq);
 	else if (req->sq->dhchap_step == NVME_AUTH_DHCHAP_MESSAGE_FAILURE1) {
 		nvmet_auth_sq_free(req->sq);
-- 
2.53.0

