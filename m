Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006602;
	b=ckE6nTO5teujY3/V04IzY2KE5oiz4Kij7Af2DExiMKlAvyN2c8bfjCkuAVgwME41PYSt
	 nx9TfDgAnm03b5OikQSI2gZC83haqHbc+gwVSJ6VKxEUhoPEmSkowMahBTHP4GDW2/NsR
	 UKPqyaYquOm6MK7UqLe8ZL0dgZgeh3LRviBiBONlmKPUXzpJ9Lcf53snMGDBZvP0S0zwX
	 fjlXUAKDBrt9R/KBabFcYNWShobiXhAsAV0I/zIPER0QtY5ueNRBDQ1cvCK+JDMk8CMa8
	 3ZGqedbpNSzSJK0dTLAJyW+GQlyptPcgmm9uVWenrZivnl3uqCduk0v7L9A5RO4QxHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006602;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=n8PnITR8A5jT5qQd2A0BRv23i9UYVFFfF9YUxu+25ZY=;
	b=TtnKZV2m0WkJ4hEGLF6vF39T5Pt0LouZAKfuA0BfG+mbCABEQatXDvF60Kca+olsOgLi
	 +lyljU00oI6CPaQqzUkVY0uiOrHtlbJnB1iQBDlrubdNS+6AIHClcm8YqCOechTc7o4li
	 dPJj7Chr1Y46xVm0tdXDP4ED2ET4jZKa9dQj8KTZrqGeF9X5uvv3BT5BCqVEBDL35mwqb
	 QYkTH59jkMJ3vnG1zr9K8wQ89WzVXmE/qj6Q2LbXCVsEUhjVKBaYhqDBh2gpd6vLyuaLr
	 qF0CoIoUoCI1Pc/TIOeos9/Bzfjej0WLCYV96NUL3uWPkpbKZMuVn0Ml+MxkhQxcJsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UOCA+OSR;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC1CC606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC1CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UOCA+OSR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797006601;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=n8PnITR8A5jT5qQd2A0BRv23i9UYVFFfF9YUxu+25ZY=;
	b=UOCA+OSRpMqdxzBhp4uJFy+SAEkivMkIEvTLpPiZKGcpk7YH6iRh21RHS0R2JP9/LQ9sXL
	HgFy0N0BIjR7hLKEaP9Txfue45mAt2eClS0jWXf6TA1ny7YNk8e861003B+ZecwUPr3hod
	4xt7FHIcZn6l3J5om1BRIrWenx2wsP0=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-596-fU9wNj-6NA2f6aavriaNUQ-1; Fri,
 11 Dec 2026 16:29:57 +0000
X-MC-Unique: fU9wNj-6NA2f6aavriaNUQ-1
X-Mimecast-MFC-AGG-ID: fU9wNj-6NA2f6aavriaNUQ_1797006596
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 6EE291800354;
	Fri, 11 Dec 2026 16:29:55 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 229F430002D6;
	Fri, 11 Dec 2026 16:29:52 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-trace-kernel@vger.kernel.org,
	Gabriele Monaco <gmonaco@redhat.com>
Cc: K Prateek Nayak <kprateek.nayak@amd.com>,
	Andrea Righi <arighi@nvidia.com>,
	Nam Cao <namcao@linutronix.de>
Subject: [PATCH v4 1/2] rv: Skip HA auto cleanup for monitors without a timer
Date: Fri, 11 Dec 2026 17:29:40 +0100
Message-ID: <20261211162941.288415-2-gmonaco@redhat.com>
In-Reply-To: <20261211162941.288415-1-gmonaco@redhat.com>
References: <20261211162941.288415-1-gmonaco@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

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

