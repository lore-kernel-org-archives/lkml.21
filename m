Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745350;
	b=KjhPYtDDhdlMKQZjZ08Ap8JaJW1ntB0/rr2IzJcLmuN6rtnaKiF2ieqgjNSj762XoZ/8
	 WXEhgf1Tu7aYN1jyL8ed2ks9WNCLqKJiE5fW3sJQxcWn2Uw9QxsGtMsEY6FhqjgFTk+Op
	 KPYmVjlQJLV0pFxaLhgq28zibxtOlY5JDbbdvSjvqDfTFz8wuqP7gEUXeNtgohwADWxB+
	 S4KhVzVvOjIttNli6YuKE6pDI3qnCe2cd3ioiui1Bp4Lz3jTfqC7F2RDt7I+jh9S+4dv1
	 miihhGZwTMxSk70935R4TOqtPhoR5cSahj8zisczvS2nXD4t5FNxQcR9u9ZmhJilIcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745350;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=n8PnITR8A5jT5qQd2A0BRv23i9UYVFFfF9YUxu+25ZY=;
	b=pf7LVDufLtsaoDpnreC6LNpNCffUQsvMep+b4KFtkqkaOnCzvvi3CEkWn8ueToy9hlo2
	 gbtW8eGXXN3Q4MCKCYDQQsnKM3xTmWDOWjgkDfk2vB1znolozxpyA2UN+qDzpll9t+ZPf
	 kVZ1uvP2NBHw5a3+cMp+dcjjm6cP6fQ0RdWca9l2hgzyWmKYn4nzs728Lu+wggwPhe2D0
	 6RG7nsjZ/YqSjFe5YEysb3o+vNUEWdXxtqEteutz1FdzBR0coyHBzUHpKUKzee10Yk/E/
	 eRvxR5Xm68NcEG2TSU3nQNTwgE+n08mTfl0ReD5sNljnMNOqVHLVimVJ7y93BBSzCSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="K/95aiWM";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C18606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6C18606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=K/95aiWM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796745350;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=n8PnITR8A5jT5qQd2A0BRv23i9UYVFFfF9YUxu+25ZY=;
	b=K/95aiWM/BjWZwLbOM1KkZuOnZjCj0aVVlXep6ytz0ksr61eflTF58yIvA1mpBtkl59bJ9
	f1m5cQ/MtyiVSQns07s/SemabeBoC3bh9DScLj7heAT1u1WZRnXFAxreT1X5kgYVzLoRKM
	NLEDM0yDiN5xZvfTihW7yip1MkEqMVk=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-516-FCQXOJu2M8uorikOuFaesQ-1; Tue,
 8 Dec 2026 15:55:43 +0000
X-MC-Unique: FCQXOJu2M8uorikOuFaesQ-1
X-Mimecast-MFC-AGG-ID: FCQXOJu2M8uorikOuFaesQ_1796745341
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id ACCBA193A7F2;
	Tue,  8 Dec 2026 15:55:41 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.local (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 68B0C195604F;
	Tue,  8 Dec 2026 15:55:39 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-trace-kernel@vger.kernel.org,
	Gabriele Monaco <gmonaco@redhat.com>
Cc: K Prateek Nayak <kprateek.nayak@amd.com>,
	Andrea Righi <arighi@nvidia.com>,
	Nam Cao <namcao@linutronix.de>
Subject: [PATCH v2 1/2] rv: Skip HA auto cleanup for monitors without a timer
Date: Tue,  8 Dec 2026 16:55:06 +0100
Message-ID: <20261208155507.242272-2-gmonaco@redhat.com>
In-Reply-To: <20261208155507.242272-1-gmonaco@redhat.com>
References: <20261208155507.242272-1-gmonaco@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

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

