Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895204;
	b=HT0G1Y1+6g3+tzDKD8hWqbN82tuz8ZFvztfMsVrmjtyiRptZH9iBIy9d9iHbOldFxbpO
	 CkvYvX4Bi2VXlTX3Q9gpRz7lNKuBKpwsgpJaVk91v22WMI0UHBjwqg93epKeocz3bdifW
	 ZDpjM1vDfU5w1eMaJa584oZ5uctCLxKEfOEFlFVJHOqpLjr/gE83Yxxm/R7Vs5ncjlaJ2
	 XJ+ZQBsF6ML1MHoksA3ptbxlRIr/B3eXjXx7x2Uoyekjkouc2LBfa5e1uDtDygVRPpaa7
	 Sdym0BYCKpKr7+nxdgwwPjPSRfkst99vIpghttyK+fdoDkvjpaUSGQCltADuOTz15oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895204;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=n8PnITR8A5jT5qQd2A0BRv23i9UYVFFfF9YUxu+25ZY=;
	b=uY/WP9waZun0dwVdjfHYPpKWQMhp/TRqYZliFk43D4RFHerLuMBo4MXpZp2aWXJhUqxB
	 Ps8rqpnwWYXKxlGs09AuQN7qzxO7PvMPzubuhygKQ32YS6D1S7VkD37AhdCJcBo/n/mU6
	 RBgt416U3aUVO1/90CBxL+SSiN1g5ortGSDZL1MplOVsIqAXHAVaAC0eJRDs28Nhf+ZWJ
	 4dTJt0mYHD1MzZc0AuWuoJmof3zwUeQRncqqh6L9EIUy3wxMhnKZQpEuDlk4ZGZGDAHhi
	 VFEDsrbZrCqWZjda/u044iWpJ9mH+TxnN1XvOcscvmMm9z5TxNS26Njv2IDaLgESaFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Kzi87bBJ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36842606A33E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36842606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Kzi87bBJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796895204;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=n8PnITR8A5jT5qQd2A0BRv23i9UYVFFfF9YUxu+25ZY=;
	b=Kzi87bBJBAHfQSifX99Jufg8vGyaFD1Alw8JF4SMXPI+OVl0B99U4rllTMaYhkPAwv3oHv
	V6mfyRNGpqxfduBuqIFFJvdY/J5lda/g/KMGghaLLMe8YF8gFy55RKDSdr10dla57J/qju
	s3yIrUFNntfY5biadSq9qDzL7QEB5qE=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-230-pj9l7N7dM4Oasa202naZZA-1; Thu,
 10 Dec 2026 09:33:18 +0000
X-MC-Unique: pj9l7N7dM4Oasa202naZZA-1
X-Mimecast-MFC-AGG-ID: pj9l7N7dM4Oasa202naZZA_1796895197
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DE12C18F5F3A;
	Thu, 10 Dec 2026 09:33:16 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 96429C08;
	Thu, 10 Dec 2026 09:33:14 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-trace-kernel@vger.kernel.org,
	Gabriele Monaco <gmonaco@redhat.com>
Cc: K Prateek Nayak <kprateek.nayak@amd.com>,
	Andrea Righi <arighi@nvidia.com>,
	Nam Cao <namcao@linutronix.de>
Subject: [PATCH v3 1/2] rv: Skip HA auto cleanup for monitors without a timer
Date: Thu, 10 Dec 2026 10:32:42 +0100
Message-ID: <20261210093243.82378-2-gmonaco@redhat.com>
In-Reply-To: <20261210093243.82378-1-gmonaco@redhat.com>
References: <20261210093243.82378-1-gmonaco@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

Some HA monitors do not use timers. Per-task monitors arm a cleanup
handler on task-exit to disable timers, but this isn't necessary if
timers are not in use for the monitor.

Ignore the cleanup handler for monitors that do not use timers.

Signed-off-by: Gabriele Monaco <gmonaco@redhat.com>
---
 include/rv/ha_monitor.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/rv/ha_monitor.h b/include/rv/ha_monitor.h
index 6e1c7fe5449a..2f66e63b2a59 100644
--- a/include/rv/ha_monitor.h
+++ b/include/rv/ha_monitor.h
@@ -39,6 +39,11 @@ static bool ha_monitor_handle_constraint(struct da_monitor *da_mon,
 #define da_monitor_reset_hook ha_monitor_reset_env
 #define da_monitor_sync_hook() synchronize_rcu()
 
+/* No need for cleanup. */
+#if !defined(HA_TIMER_TYPE) || HA_TIMER_TYPE == HA_TIMER_NONE
+#define HA_SKIP_AUTO_CLEANUP
+#endif
+
 #if !defined(HA_SKIP_AUTO_CLEANUP) && RV_MON_TYPE == RV_MON_PER_TASK
 /*
  * Automatic cleanup handlers for per-task HA monitors, only skip if you know
-- 
2.56.1

