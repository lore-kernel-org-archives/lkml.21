Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798841379;
	b=cTO/vcNfuwZZk+pDpmLt9vW8KdzSnWAQLv/v+94olzina++4FlGH8U/iVU29/HkTMCeV
	 Ly1EtBuhrpngtmG3Sxl1Sl1TLK4UiQys2brv24Uo/nzAaL2/Inczbr7SvxzDgGlTGDQWm
	 5dcFNxd8R8+5am6w+NclyDywnmli8C65A3GzAX87ZqMTkEGed5Kl3qGptelU+Xl8YY+fg
	 TG4DZrSfUwgC343JVQ97euS+lAQ5zb241/5+7a/Wt9/5No9fVga6wwqTYqPvHswmK3git
	 FysP/x3ocWAXS5T0C+bNyTmjvxH8pKx8qn1a3v3f7tjYbgVmhQQ9ypPPBLn7yQJRkyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798841379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y13rdCnnC6tFPzn2BZR2jMNpQF9i2wuu+/dt/IPiN3M=;
	b=UEXfrNiYEy8stVVAPdijsQTMWPvLW9tDp2reNwPSdCQN6d7smKR0It1C5V1vRL621o3r
	 FSiOh9IcN5iyUtsLrLFMewtc3COiX7FYGJBbvCfL/a0FX/Yg9whPRHIzLrvIIVKQkc0je
	 I/psqFqUDd0O/R5kJw+GrZCyOsGnkBnCb4tJuzHRnEqRJUkV0b/mDI4q/1b5UVniP1028
	 wcuFHtXJ9e3maCTxI5JtKyLUcKwfMPdNGF44/Wv6rab6cTy/QHLjSSJfIxog8hqriV4zk
	 43SC5Dws+fw5czx3SVoENdWzx7ih8RWmEIJcnO++jwAz4yEElzzeXzPS9/uqxIhp1Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=FxkU9tnc;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38271606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 22:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38271606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=FxkU9tnc
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38d03109f4cso442585eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 14:09:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798841377; x=1799446177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y13rdCnnC6tFPzn2BZR2jMNpQF9i2wuu+/dt/IPiN3M=;
        b=FxkU9tncSy3LHxPuyAQh5fmHbEqAR3Pm8N0UKTMeyPAn8tTPBth669xaHwCmeA642Q
         9Tv3sYohcfmnPTQGUAyebVU+DMUqFxqDWE8Jm+mRrsauLTMZEPVsM+v01Rh4hkq+ROyU
         GhrHrF8SGW23OpTmrKdUsSyk6v3yBsqZqfTkpYDc3VioeheGixCyr1/rHCmGtqmjwucU
         8Mc6HvSp6FsYnWU28fRy42CPCTE3dGCBGRgUQeNFQhbaOZUeqoOkzg2Cp5hSZZQlLPR2
         doweFe2GT+4QO342lRg88Gr1OZEf67NdqogXywqjowRaO0skB/jPOlqNLy7522QK5wBV
         O/5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798841377; x=1799446177;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y13rdCnnC6tFPzn2BZR2jMNpQF9i2wuu+/dt/IPiN3M=;
        b=LL5ZZj0EI7120ym/MXrAQT59/nyQfEHpLiPgE++8WxJJ4BMyDcJiafw8aC3gXz5o1B
         9w/WAMGKeFJeB66s+e/psvDXpMMIoEHjef0eWnybpyhdCGW7IPkafrQk59giaDCtXpyz
         aG47SAZXfPl7kZYjeYYQxG8toZvAysMrSIznoqBLHo1/TyiK2NVOPlT7G4wm2ggmsb8c
         yJA5XK1WDAz37ZaAGHltGHyLUYOGvlyUrWDcxJQ6YiQG/CcwXi9x3CSU0pIfF2Ew1NXg
         XAiCjBXoHHpmq623Wfd/zgsdxZFTyMB0lw+ikP2tchNN/OPSwVFNQLzhk/ku6l4Niq3d
         BRTw==
X-Forwarded-Encrypted: i=1; AL+hErHwxh6LSgQHCdh7OIm+u9vMjdPDEpLl5L5yINXbQjvK2w10WZN5BvdWOWwkfvl80Fga3pF1xGeGYJbK1eM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPwmzUlHRgQf5cQeS7mZKNL7ZfeTF6h8hwicLpllMHE7Zn4bpH
	r2JoG+GmSCg8Acw35HnqdPuGd1NzzCxnB8ExvSmJerPBOypXdaod+ur+zuWZpW0qcx4=
X-Gm-Gg: AZFdTZc8QKrSd2xZGJwGT31X4Et93gNKogDwFmNWLsaPANqvHkB0zPrGUOgmrnateJp
	aUxyBmcRZq+i3l+7c02T5zV9iZT8pbnvf9H7nh4g1XD8cW3NKN7ftbFd+Fll+GLCcs7M7uOCNmy
	PZCLgrdyNhJrwG4FEjS6p0yqQAFqXF9HU+UJcgWosvFC9oTbQ7MOI0AmCzLwt/d+qjLZNeOMpLn
	6fj7bLJRAT7JP7zLC1Dj46H3qBejPH2xPQBxai3VHCoiBSYPeezxpF77Y8NWjxqVMIImuV3gfue
	FA0ChcRfGFMGiyeOfEsQN6b+tsn+BdoKH9lThKroMymYN2TqDmX4JwaKdfEUF8pBmIS06vvlDw2
	XRPEcujQprrgZPQvbgWDKRLQO4vSJGnwGkqWz57k+Vpi5cMz5WefPqKwmR6tGSG4h3PLKJvrAXp
	pl9SUXtyGi8QaVOGTANZHp393mlNxzv+JJNiXBoAng6cBt1lJNSVVT1yzO29Qy1h6WWtlbpMx3h
	+B7tK+FNRY/P9Bi9q4VS370Pfi+O1Dgmq2K0hT4vn0VBI8B+8ylvIfxuTf04rFnPzw7JyBLbFEP
	6HzC/w+Lz5leyIbfckEeZHMpFhiDmWrPkIo=
X-Received: by 2002:a05:7301:5f07:b0:387:4ea2:b362 with SMTP id 5a478bee46e88-38b2783ca19mr47445717eec.30.1798841376845;
        Fri, 01 Jan 2027 14:09:36 -0800 (PST)
Received: from ceto ([2607:fb92:581:19cd::b968])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm106276837eec.16.2027.01.01.14.09.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:09:36 -0800 (PST)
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
Subject: [PATCH] nvme-auth: do not retry commands when re-authenticating
Date: Fri,  1 Jan 2027 14:08:59 -0800
Message-ID: <20270101220859.1203119-1-mkhalfella@purestorage.com>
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

Fix it by setting NVME_SUBMIT_RETRY only if the controller is CONNECTING.
This keeps the retries during connect, which the flag was added for.
Error recovery does not wait for the authentication in nvme_auth_stop()
in this case. When a live controller is being re-authenticated the
command now fails, error recovery finishes, and the reconnect
authenticates the controller again.

Fixes: 48dae46676d1 ("nvme: enable retries for authentication commands")
Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
---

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

With this change a re-authentication command is no longer retried if the
controller fails it without setting DNR. The re-authentication fails, a
warning is logged and the controller stays LIVE. This is fine because the
request that triggered the re-authentication, by failing with
NVME_SC_AUTH_REQUIRED, is itself retried. If it fails with the same
status it triggers re-authentication again. This is bound by
nvme_max_retries, after which the request is completed with an error.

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

 drivers/nvme/host/auth.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/auth.c b/drivers/nvme/host/auth.c
index 418c327c3471..feaf94ab96c3 100644
--- a/drivers/nvme/host/auth.c
+++ b/drivers/nvme/host/auth.c
@@ -59,10 +59,13 @@ static int nvme_auth_submit(struct nvme_ctrl *ctrl, int qid,
 			    void *data, size_t data_len, bool auth_send)
 {
 	struct nvme_command cmd = {};
-	nvme_submit_flags_t flags = NVME_SUBMIT_RETRY;
+	nvme_submit_flags_t flags = 0;
 	struct request_queue *q = ctrl->fabrics_q;
 	int ret;
 
+	if (nvme_ctrl_state(ctrl) == NVME_CTRL_CONNECTING)
+		flags |= NVME_SUBMIT_RETRY;
+
 	if (qid != 0) {
 		flags |= NVME_SUBMIT_NOWAIT | NVME_SUBMIT_RESERVED;
 		q = ctrl->connect_q;

base-commit: 64e4446f19f661322bbf332b8f656e564fda1b18
-- 
2.47.3

