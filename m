Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798860132;
	b=VyHhpnTB6ojKuQjhRCrEDBFDDn+QDAl1wEs2gv70o2ZqXFPBCRBBiqP3cHyGmcly9Q3h
	 +oAywsjVUyyAvCqG3Iph366yiPGOTWdAyMsvCK5McZ/Io6+Md9+dvkvSDRv+blzjVhI/m
	 S9KQaMBOuDRLAZwtGFdFa/ImTVZvicv6w8iYgdL6jQkaFzSfXIYAqPJl4Jq7D4ZVZXVZZ
	 NjtS/h6grNHnxMeN9ZEwK4XWyTovXPBzlSPdWQ6ZTx/ISKtTu7TtbTmkKLvMFkV8kxjHb
	 ETaVOCt0cxxcOkNerBO0nABUlJaxq/FX2E92RnqxDLWU8urELuc90cKPZ/I7ZbnTnsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798860132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H+VaAp2hL6uAs0mjD8SZ9j+rpIYpzZSZOUn6zbfYH9U=;
	b=I3W6m460hRDcykenu0lxN4iijFoxOPPbHgha6fXuhejl56Z2rRha5RYOTyTTLZmDuZA0
	 V1cZoQCd6XsVlTkVlzB55HzFZwJ750pTK7D6pclAPuRo8fP4IMLLCrCpzH65A7vkodVD6
	 enlQ+wWiKtJ9P+b6tVOodkMKEj1ftaFRHCwp+hhs7MPNdAv/b9Vl/dBnDObpPra+2NcTT
	 0EBBuxPOdJEHLqR7I4Uo057x+fYOi9I5jT3dTROVC9ptun0KKLqfRBEkENS2kQbrUWww9
	 Zjlo/dck/QPXfbY2HH4r6FoqvmPCq8XE1qEj75MUH0S0rYsC/EEkfPD9SrsMBWNU4gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=R26ANGrw;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4061606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 03:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4061606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=R26ANGrw
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38d387cb0a3so4892942eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 19:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798860131; x=1799464931; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H+VaAp2hL6uAs0mjD8SZ9j+rpIYpzZSZOUn6zbfYH9U=;
        b=R26ANGrwegrJfAMyqPgbagCU9wDPGdzL1ntN2HkQTHKuQ76bSrv6gU3v6b/b5HnlKA
         F4ECzsKEcKf5Yb7U1OJsUFUhLG+E6zrIhgpy+GSmaNILpxWZGY1DYZVcKs9JG13so6/2
         FqbmA9cUKRYN7Z848SEmGCPLGKHGGlXO9av6jSpQqGSHsvXb6/zHyWsrrjuWY4eWVdzk
         Sc7hzV8Hg7rrYXM3/Mvf3Ow4MHDkjdzWw/RkexEK3RBJecLLDFMo5KHPi6JQ9g2aixH7
         HE/ruNZqS62RItdRvpVIgV+7pA8lCocyhRG1XfmUKRGRLWS29Bs6kPhkkRd3PwfXwzgR
         nOnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798860131; x=1799464931;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H+VaAp2hL6uAs0mjD8SZ9j+rpIYpzZSZOUn6zbfYH9U=;
        b=zl4qNUGj/L/JjFqY3KvGrABzbPV039G0YiX/yjdkVybQeZK4oHlHFqmiT8oOa+FBIK
         DDx3WzUyEPhuHkpxQeWyEXlY+qxYFtIJ/4XZIJ6nQpNJycGDsVdeGbi/Yk7jMtN0dNGn
         V6KOOGUNdJDEN6sMIV6sosCFfzYwKHGOtZE22HQm1/GjDiwcxs+60qq3Shnly9e+Xfdf
         fALQqM0nrX3Hi8eOUlWGLGedPjg3kh0VcMuc+IX4s9U6S+eNc8zIQUfPubRqi2lTpD99
         Ep75V4VG5x95qdOMBhUQ9pWAQKaqqtwPA5nlXlS4XR3JKrUoI3iEwS6V2J82s0rMyGwM
         UqOw==
X-Forwarded-Encrypted: i=1; AL+hErHNjT9brjxbf2trrSrunELJhhAMIlnkGSqiuKsg3elOBaoyFD9yojkzIZNldI37eVvFrhYmfIMozlyJ1Cs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFevwm9U5QQiz3rOZDdpTpAwnDbcGLJfDfQpmQ4Eth4Btcbj8vq
	0SKxHM4GIpcjAOBEjsErYTYdFJR2RzQcIJH+Nl7rP5qu1bPrHWOMxXHsCQ9O/TOJ7jjnzGU2X5C
	rXIZQ
X-Gm-Gg: AZFdTZf+aXb3E3iVvkEjQ9SUubLpOvCnqdlL/eNh7iywtKag/jRGygbXICFPfgdBCdv
	JBuGCIVAMqyCUVpbUp4Oyo2Q13iCTmHYxS5HuwSqSAxrM1FFseLqO1H8u9hiDfKergiFGUQic+5
	o0+XHwxZwlpP3Z2gGk0BAl/byc3Zm5TrV9JfnMJinkGiOd7PaZ9iV0wr+Gpp1WBhkeQlLEnsnkK
	u0IEhZZ3VQL9jIZaEMjCJhFerawSgV8Pq1TRkRV8Mu7vh//qeI0BHpyHACsD8QbOJykXXvHG2Tj
	o9SanOegT5bN7nSPY2OyZva3WRVT6UxoQ3Py5zI7pEAQ3hyJsYISFqK6A1Y6c6aGFNgdWomDoWl
	LUh4GS1vGMrSkMWUFAr+O49I10XSHI9dsmIzrnsAPuNJ1Tk75HQszkz3Z08JZInWT9sZFiO/FB8
	mw6QwqbKekhgP0joxTTIthQ7cn8I03A5sFmeGdn6+y1I7NQOs01Hx8gmFShjzWnP8Av25Y/Nsej
	NMDROdZmiH4aVVuSE+7sYDuweQ5ZH1s6BYAf7/hkFJc2bPtRXrcbrEgN355swZenPuhJ8ibli1t
	onZ1VlfmNLagJcP+He+F1MDo+9GaF5knS5I=
X-Received: by 2002:a05:693c:41cb:20b0:38d:2bad:2267 with SMTP id 5a478bee46e88-38d2bad262bmr26950034eec.9.1798860130475;
        Fri, 01 Jan 2027 19:22:10 -0800 (PST)
Received: from ceto ([2607:fb92:581:19cd::b968])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38da5a22b2csm12259345eec.24.2027.01.01.19.22.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 19:22:09 -0800 (PST)
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: Hannes Reinecke <hare@suse.de>,
	Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>
Cc: Jens Axboe <axboe@kernel.dk>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Martin George <marting@netapp.com>,
	Mohamed Khalfella <mkhalfella@purestorage.com>,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] nvme: do not requeue authentication commands if queue is not ready
Date: Fri,  1 Jan 2027 19:21:40 -0800
Message-ID: <20270102032140.1294763-1-mkhalfella@purestorage.com>
X-Mailer: git-send-email 2.56.1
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

If a controller hits an error while it is being re-authenticated, error
recovery can deadlock:

  INFO: task kworker/u32:1:66 blocked for more than 122 seconds.
  Workqueue: nvme-reset-wq nvme_tcp_error_recovery_work [nvme_tcp]
  Call Trace:
   __flush_work+0x6e4/0x750
   __cancel_work_sync+0x93/0xc0
   cancel_work_sync+0x10/0x20
   nvme_auth_stop+0x15/0x20 [nvme_core]
   nvme_tcp_error_recovery_work+0xbe/0x140 [nvme_tcp]

nvme-tcp and nvme-rdma tear down the queues and then call
nvme_auth_stop(), which waits for the re-authentication to finish.
Authentication commands are submitted with NVME_SUBMIT_RETRY, so they do
not fail when the queues are torn down. nvme_fail_nonready_command()
keeps requeueing them while the controller is RESETTING, and it stays
RESETTING because error recovery is waiting for them. The only way out
is to delete the controller.

Fix it by failing authentication commands in nvme_fail_nonready_command()
instead of requeueing them. They are still retried, but each attempt now
counts as a retry. This is bound by nvme_max_retries, after which the
command fails, error recovery finishes, and the reconnect authenticates
the controller again. Authentication commands sent during connect are not
affected, as __nvme_check_ready() allows them while the controller is
CONNECTING.

Fixes: 48dae46676d1 ("nvme: enable retries for authentication commands")
Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
---

Changes since v1 ("nvme-auth: do not retry commands when
re-authenticating"):
 - Keep NVME_SUBMIT_RETRY when re-authenticating, so that a command is
   still retried if the controller fails it without setting DNR. Fail
   authentication commands in nvme_fail_nonready_command() instead.

v1: https://lore.kernel.org/all/20270101220859.1203119-1-mkhalfella@purestorage.com/

The re-authentication work is blocked too, waiting for the authentication
work of the admin queue:

  INFO: task kworker/u32:2:68 blocked for more than 122 seconds.
  Workqueue: nvme-wq nvme_ctrl_auth_work [nvme_core]
  Call Trace:
   __flush_work+0x6e4/0x750
   flush_work+0x28/0x30
   nvme_auth_wait+0x4b/0x90 [nvme_core]
   nvme_ctrl_auth_work+0xb5/0x3b0 [nvme_core]

The authentication work of the admin queue is waiting for its command,
from /proc/<pid>/stack:

  Workqueue: nvme-auth-wq nvme_queue_auth_work [nvme_core]
   nvme_execute_rq+0x18/0xb0 [nvme_core]
   __nvme_submit_sync_cmd+0x187/0x200 [nvme_core]
   nvme_auth_submit+0x12e/0x220 [nvme_core]
   nvme_queue_auth_work+0x2a14/0x4290 [nvme_core]

The only way out is to delete the controller. This changes its state to
DELETING, in which nvme_fail_nonready_command() fails the command instead
of requeueing it. The re-authentication then ends with an error,
nvme_auth_stop() returns, and error recovery finishes without
reconnecting.

Steps to reproduce with nvmet, run as root in bash:

1. On both the target and the host:

   HOSTNQN=nqn.2014-08.org.nvmexpress:uuid:11111111-2222-3333-4444-555555555555
   KEY=DHHC-1:01:52+ueHmxs8FXuYnSou//Uo4gSPPDx5CgqFGzeM4snyxSxRHG:

2. On the target, require authentication and select a large DH group to
   make it slow:

   modprobe -a null_blk nvmet-tcp
   mount -t configfs none /sys/kernel/config
   mount -t debugfs none /sys/kernel/debug
   mkdir /sys/kernel/config/nvmet/hosts/$HOSTNQN
   echo "$KEY" > /sys/kernel/config/nvmet/hosts/$HOSTNQN/dhchap_key
   echo ffdhe8192 > /sys/kernel/config/nvmet/hosts/$HOSTNQN/dhchap_dhgroup
   mkdir /sys/kernel/config/nvmet/subsystems/testnqn
   echo 0 > /sys/kernel/config/nvmet/subsystems/testnqn/attr_allow_any_host
   ln -s /sys/kernel/config/nvmet/hosts/$HOSTNQN /sys/kernel/config/nvmet/subsystems/testnqn/allowed_hosts/
   mkdir /sys/kernel/config/nvmet/subsystems/testnqn/namespaces/1
   echo /dev/nullb0 > /sys/kernel/config/nvmet/subsystems/testnqn/namespaces/1/device_path
   echo 1 > /sys/kernel/config/nvmet/subsystems/testnqn/namespaces/1/enable
   mkdir /sys/kernel/config/nvmet/ports/1
   echo tcp > /sys/kernel/config/nvmet/ports/1/addr_trtype
   echo ipv4 > /sys/kernel/config/nvmet/ports/1/addr_adrfam
   echo 192.168.11.22 > /sys/kernel/config/nvmet/ports/1/addr_traddr
   echo 4420 > /sys/kernel/config/nvmet/ports/1/addr_trsvcid
   ln -s /sys/kernel/config/nvmet/subsystems/testnqn /sys/kernel/config/nvmet/ports/1/subsystems/

3. On the host, connect and keep re-authenticating:

   modprobe nvme-tcp
   nvme connect -t tcp -a 192.168.11.22 -s 4420 -n testnqn \
           --hostnqn=$HOSTNQN --dhchap-secret="$KEY"
   while :; do
           echo "$KEY" > /sys/class/nvme/nvme0/dhchap_secret
           sleep 0.1
   done

4. On the target, fail the controller:

   echo fatal > /sys/kernel/debug/nvmet/testnqn/ctrl1/state

The controller stays in RESETTING. This was reproduced on a kernel with
KASAN, PROVE_LOCKING and DEBUG_KMEMLEAK enabled. They slow down the
authentication, which makes the problem easier to hit. It may take more
attempts without them, as the error has to hit during a
re-authentication.

 drivers/nvme/host/core.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index cb2773773398..9cd1956dd9c0 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -770,6 +770,15 @@ void nvme_init_request(struct request *req, struct nvme_command *cmd)
 }
 EXPORT_SYMBOL_GPL(nvme_init_request);
 
+static bool nvme_is_auth_request(struct request *rq)
+{
+	struct nvme_command *cmd = nvme_req(rq)->cmd;
+
+	return blk_rq_is_passthrough(rq) && nvme_is_fabrics(cmd) &&
+		(cmd->fabrics.fctype == nvme_fabrics_type_auth_send ||
+		 cmd->fabrics.fctype == nvme_fabrics_type_auth_receive);
+}
+
 /*
  * For something we're not in a state to send to the device the default action
  * is to busy it and retry it after the controller state is recovered.  However,
@@ -788,7 +797,8 @@ blk_status_t nvme_fail_nonready_command(struct nvme_ctrl *ctrl,
 	    state != NVME_CTRL_DELETING &&
 	    state != NVME_CTRL_DEAD &&
 	    !test_bit(NVME_CTRL_FAILFAST_EXPIRED, &ctrl->flags) &&
-	    !blk_noretry_request(rq) && !(rq->cmd_flags & REQ_NVME_MPATH))
+	    !blk_noretry_request(rq) && !(rq->cmd_flags & REQ_NVME_MPATH) &&
+	    !nvme_is_auth_request(rq))
 		return BLK_STS_RESOURCE;
 
 	if (!(rq->rq_flags & RQF_DONTPREP))

base-commit: 64e4446f19f661322bbf332b8f656e564fda1b18
-- 
2.47.3

