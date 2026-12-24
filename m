Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085663;
	b=aejEPICrHLWIet2NOCLfkOPzk4G2xLSKJkX2Pgfdb3n3GivtkIRWWv90USFvH05f9cuj
	 XNOfUlp2AgZScTc5yfk0RbEEsizLuiBit0a+KR2tiuQ96Kl1CIR18icN6niQuOUVB7QeW
	 VrOdM2m3NctnUr+L/M6RWrUw6IHZnrxwW7g/Oe477jklahHEQxdiaytNOuZuaTEx9KLcB
	 flex6tS76c4v9RGJ7XEnHrZYR//4KtayO5nMDHIJJL2h+pVzwwTae2bC4fY5wIVAZV3xy
	 S9azt5eaeor1reuCfnsGPRTX0WkVJ94gOX9BizKl85DR5up7kH7AOFRKT2CH1T7dQbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J+jQZ7T+NgUwKlknq+mU0xQy2bO7dQPc7cowdOnSswM=;
	b=0CrkgFEI7PGmdmAZ9/tHg6qlDn90jku3fSGH51RDYZeztax4JpBsr3v4e65Dy64rEOd1
	 dN7eff72gpxcPq9pBBZn6/T6AvQ0unRxfWILwJycm7oc4GV2mnvX0v78K0lx3CoZLA3bw
	 wjCpKeQ0iqEAp/9EE+ycU35hU6Dm16z/PE6XKf8tCqab5YSCP2rGwrvyDjNOLo3VP44PJ
	 hnrH0DBuTpbu50knmoNzblMauVhXTf2tkciWwNq1C4TISDd0Fo3QVAZrLGUALOiViqN/e
	 Q0ECf7RlJda5OUfhN2OZ/xhzWJT01h/6T55uP6hF0nqCWh4WuQLTWze8mIE4yAKBjjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=VGxbchbH;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9587F606A338
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 04:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9587F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=VGxbchbH
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38adaf3b69aso2662492eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:14:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798085662; x=1798690462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J+jQZ7T+NgUwKlknq+mU0xQy2bO7dQPc7cowdOnSswM=;
        b=VGxbchbHNJBMqhIJFjg+dM+ta8bfRnpDG/uCoVFg+8qk2r6JUplAAjjKhkxhwtqn2U
         5grCNO0amaoacZKeqDqWs1fHIDT/jxLeMNo86qmO82pf/n+a0cuIdhKL8NOaxp/d8QYZ
         T+gKwRHSac+EUMtOhj9H1f3E/HSmKXrgw1h0bOU54CGF0VXC1smFhfcw7cZa334FYufy
         cmmo+nNznq1DTgIAWEu1PP/hGzQwK/qCutpLXtiI59V2w/K17ymzpiNfDKSrsnwwJ+ez
         WwH4TAhlAzi0Irw2qMZ/a3j5OScTSO4PbXjhBD3tVmuTmzPi36UwLjp1s4vF/TZ6lGOv
         sYtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798085662; x=1798690462;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J+jQZ7T+NgUwKlknq+mU0xQy2bO7dQPc7cowdOnSswM=;
        b=0EF+X9r4WgjMvWRv3hL5nX4kSVb4EeIQtOBOHS3qtDyWricMviBnlVhGyZkZwl4aTs
         J7sIWRjEj3/G0gnIgx09rV39HY5q7sMsgJVw88ZYDgdjovo5D1hQ20yeZs/0lR7ufP+D
         2F1Zc1gv1VqhVXaxeaWcYuLE6AYIElbfFnpqXuSfANXUBuBkajYgrDRqiucox5CmWgHs
         p91J0ySmcx4ErIQYcr3BPv7PvxOPzGXOhGXkMY8t/YKmP/3x6lpGPVAnbAAbpZzmDJ0z
         MsaFakAdiaN8zOZRmpoSzaf3qRvpeTBHCIAPcwQBmsmfRgFifiEpODIfX4Eu/g8wg0Qf
         8b6A==
X-Forwarded-Encrypted: i=1; AL+hErHbRvJXzYz17jTzWistHac2S/0eECoQjhlRa8z/cxwu0G80GqfbOBfdUctS6t9ToedDDKm086BAUC0y8Us=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCGJXiZfawhWjNJAzeQJHuD4hDySVisWzcdgr9gJbDt/J7IwqW
	AkNIijO1YTf09w6Q1immPu0/wJKFRDc0IhVuJlBHscjQD+32x878r1U2P0DYZieEnAg=
X-Gm-Gg: AZFdTZdMgm/+BWy8N/bAgf3C032UdBAEstxbb64dtAdC8jkGtbg2EuLOnwDrg7T+fLf
	NWvg87DkvvWYrbKcPUlFOaG+96lEDzLVFt+ZjOZ8q/qLUeMgSoORS6QONU8FPUdYkmzcATEdX63
	4GVZzTs41tqVRva9iW2hm9MTF6cpdd08MTNw4gH7/4mytYMggOJy51OWu9GogQ/a0Wr+POrTMp+
	Aru96Q1eu3Mrk2bYK1mbnKO+AV/f6wZ7b3ysjyQWwnWRIpAl4jnBorn8+bYLW5ctIOFj/bq7Yk+
	wmmIQO3vb+7cBl30T9eC5p1aXbiiZ9e0QInAkbIoonENIcHntE3J/NhID9wleKN+9eI8XVD9E6F
	IykaWxXkAsgEYdn9hc21Uj9Fl8b2e/jMjS+S/DHu+DLQHDHaArnj/dgiSFpTeRcF7bpzuIRs4ZB
	GRrfNJhkeveqdGX93Xopb77+fXM4B9j0gYWwb+9m3MhX6MnO6+vCbj+nUbMJgV4Mh9onz53nNoD
	cgXscDQhwfGnWiBdE6qjW7VaSHEYhjfOzcagYYJsjlo6d7iabLkjkhCO+JQ9rPZWnDdolXdw5g1
	FjjJkzXNnSoDoEJfPi1IbZ05PGuto0w4XyUYXTghnjh2bFY/XitXDMTSPGo428WLIPdm334HH7A
	PNW2d3gWCZLgnNZ5g+d4SVyd9
X-Received: by 2002:a05:7301:4195:b0:38a:3cd6:10ee with SMTP id 5a478bee46e88-38b148103e0mr11533999eec.4.1798085661541;
        Wed, 23 Dec 2026 20:14:21 -0800 (PST)
Received: from dev-mkhalfella.dev.purestorage.com ([2620:125:9007:640:ffff::b3f5])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm9549819eec.1.2026.12.23.20.14.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:14:20 -0800 (PST)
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
Subject: [PATCH v8 07/17] nvme: Introduce FENCING and FENCED controller states
Date: Wed, 23 Dec 2026 21:12:54 -0700
Message-ID: <20261224041350.4091690-8-mkhalfella@purestorage.com>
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

Introduce two new controller states, FENCING and FENCED, and the state
machine transitions needed to support them. Transports will move a LIVE
controller into these states when an error is encountered; this patch
only adds the states themselves.

FENCING is entered from LIVE. While in FENCING the queues remain alive
but new requests are not allowed to be sent, and the controller cannot
be reset, since a reset cancels inflight IOs that must be held until
either CCR succeeds or time-based recovery completes. A new request
issued to a controller in FENCING or FENCED is not sent. A multipath
request, or one that must not be retried, fails with a host path error,
so a multipath request is retried on another path. Any other request is
requeued until the controller is LIVE again, the fast I/O fail timer
expires or the controller is deleted.

FENCED is a short-lived state entered from FENCING once fencing is
over. It is the only state from which RESETTING is reachable, so a
manual reset cannot take effect while the controller is in FENCING.

Deletion is allowed from both states. Callers of nvme_delete_ctrl()
assume deleting a live controller cannot fail, and they cannot wait for
the fence either. RDMA device removal and the TCP/RDMA module exit
paths hold the transport's controller list mutex, which ->free_ctrl
needs when the fence drops the last reference on another controller.
Instead the transport's ->stop_ctrl flushes the fencing works, so the
delete path waits the fence out without holding any lock.

A controller deleted while fencing does not keep the fence's hold on
its inflight requests. Once the state leaves FENCING they complete as
in any other delete and may be retried on another path before the
fence would have ended. This is a known limitation, to be addressed
separately.

Start the fast I/O fail timer when the controller enters FENCING rather
than when it reaches CONNECTING, and let it expire in FENCING, FENCED
and RESETTING as well. The time spent fencing then counts towards
fast_io_fail_tmo, just as the teardown did when the controller went
straight to RESETTING.

Update nvme_available_path() to treat a controller in FENCING/FENCED
as an available path, both states are non-terminal, add the state
names to the sysfs state attribute and document them in
Documentation/ABI/stable/sysfs-nvme.

Signed-off-by: Mohamed Khalfella <mkhalfella@purestorage.com>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
---
 Documentation/ABI/stable/sysfs-nvme |  5 ++--
 drivers/nvme/host/core.c            | 41 +++++++++++++++++++++++++----
 drivers/nvme/host/multipath.c       |  2 ++
 drivers/nvme/host/nvme.h            |  4 +++
 drivers/nvme/host/sysfs.c           |  2 ++
 5 files changed, 47 insertions(+), 7 deletions(-)

diff --git a/Documentation/ABI/stable/sysfs-nvme b/Documentation/ABI/stable/sysfs-nvme
index 00073fe2f522..176000b6397d 100644
--- a/Documentation/ABI/stable/sysfs-nvme
+++ b/Documentation/ABI/stable/sysfs-nvme
@@ -156,8 +156,9 @@ KernelVersion:	4.11
 Contact:	Sagi Grimberg <sagi@grimberg.me>
 Description:
 		Shows the current state of the controller. Possible values:
-		"new", "live", "resetting", "connecting", "deleting",
-		"deleting (no IO)", "dead".
+		"new", "live", "fencing", "fenced", "resetting", "connecting",
+		"deleting", "deleting (no IO)", "dead". "fencing" and "fenced"
+		were added in 7.5.
 
 What:		/sys/class/nvme/nvmeX/numa_node
 Date:		November 2018
diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 01f11d2ff142..b613a8e1689d 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -190,8 +190,15 @@ static void nvme_failfast_work(struct work_struct *work)
 	struct nvme_ctrl *ctrl = container_of(to_delayed_work(work),
 			struct nvme_ctrl, failfast_work);
 
-	if (nvme_ctrl_state(ctrl) != NVME_CTRL_CONNECTING)
+	switch (nvme_ctrl_state(ctrl)) {
+	case NVME_CTRL_FENCING:
+	case NVME_CTRL_FENCED:
+	case NVME_CTRL_RESETTING:
+	case NVME_CTRL_CONNECTING:
+		break;
+	default:
 		return;
+	}
 
 	set_bit(NVME_CTRL_FAILFAST_EXPIRED, &ctrl->flags);
 	dev_info(ctrl->device, "failfast expired\n");
@@ -596,10 +603,29 @@ bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
 			break;
 		}
 		break;
+	case NVME_CTRL_FENCING:
+		switch (old_state) {
+		case NVME_CTRL_LIVE:
+			changed = true;
+			fallthrough;
+		default:
+			break;
+		}
+		break;
+	case NVME_CTRL_FENCED:
+		switch (old_state) {
+		case NVME_CTRL_FENCING:
+			changed = true;
+			fallthrough;
+		default:
+			break;
+		}
+		break;
 	case NVME_CTRL_RESETTING:
 		switch (old_state) {
 		case NVME_CTRL_NEW:
 		case NVME_CTRL_LIVE:
+		case NVME_CTRL_FENCED:
 			changed = true;
 			atomic_long_inc(&ctrl->nr_reset);
 			fallthrough;
@@ -622,6 +648,8 @@ bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
 		case NVME_CTRL_LIVE:
 		case NVME_CTRL_RESETTING:
 		case NVME_CTRL_CONNECTING:
+		case NVME_CTRL_FENCING:
+		case NVME_CTRL_FENCED:
 			changed = true;
 			fallthrough;
 		default:
@@ -664,8 +692,9 @@ bool nvme_change_ctrl_state(struct nvme_ctrl *ctrl,
 		if (old_state == NVME_CTRL_CONNECTING)
 			nvme_stop_failfast_work(ctrl);
 		nvme_kick_requeue_lists(ctrl);
-	} else if (new_state == NVME_CTRL_CONNECTING &&
-		old_state == NVME_CTRL_RESETTING) {
+	} else if (new_state == NVME_CTRL_FENCING ||
+		   (new_state == NVME_CTRL_CONNECTING &&
+		    old_state == NVME_CTRL_RESETTING)) {
 		nvme_start_failfast_work(ctrl);
 	}
 	return changed;
@@ -828,10 +857,12 @@ bool __nvme_check_ready(struct nvme_ctrl *ctrl, struct request *rq,
 			     req->cmd->fabrics.fctype == nvme_fabrics_type_auth_receive))
 				return true;
 			break;
-		default:
-			break;
+		case NVME_CTRL_FENCING:
+		case NVME_CTRL_FENCED:
 		case NVME_CTRL_DEAD:
 			return false;
+		default:
+			break;
 		}
 	}
 
diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
index ae8059366b57..a987e2413acb 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -538,6 +538,8 @@ static bool nvme_available_path(struct nvme_ns_head *head)
 				continue;
 			return true;
 		case NVME_CTRL_RESETTING:
+		case NVME_CTRL_FENCING:
+		case NVME_CTRL_FENCED:
 			return true;
 		case NVME_CTRL_CONNECTING:
 			if (!fail_on_ctrl_loss)
diff --git a/drivers/nvme/host/nvme.h b/drivers/nvme/host/nvme.h
index 96d1762af41d..e1619d41da28 100644
--- a/drivers/nvme/host/nvme.h
+++ b/drivers/nvme/host/nvme.h
@@ -320,6 +320,8 @@ static inline u16 nvme_req_qid(struct request *req)
 enum nvme_ctrl_state {
 	NVME_CTRL_NEW,
 	NVME_CTRL_LIVE,
+	NVME_CTRL_FENCING,
+	NVME_CTRL_FENCED,
 	NVME_CTRL_RESETTING,
 	NVME_CTRL_CONNECTING,
 	NVME_CTRL_DELETING,
@@ -909,6 +911,8 @@ static inline bool nvme_state_terminal(struct nvme_ctrl *ctrl)
 	switch (nvme_ctrl_state(ctrl)) {
 	case NVME_CTRL_NEW:
 	case NVME_CTRL_LIVE:
+	case NVME_CTRL_FENCING:
+	case NVME_CTRL_FENCED:
 	case NVME_CTRL_RESETTING:
 	case NVME_CTRL_CONNECTING:
 		return false;
diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index bf2ed0b82baf..74c9933c5830 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -545,6 +545,8 @@ static ssize_t nvme_sysfs_show_state(struct device *dev,
 	static const char *const state_name[] = {
 		[NVME_CTRL_NEW]		= "new",
 		[NVME_CTRL_LIVE]	= "live",
+		[NVME_CTRL_FENCING]	= "fencing",
+		[NVME_CTRL_FENCED]	= "fenced",
 		[NVME_CTRL_RESETTING]	= "resetting",
 		[NVME_CTRL_CONNECTING]	= "connecting",
 		[NVME_CTRL_DELETING]	= "deleting",
-- 
2.56.1

