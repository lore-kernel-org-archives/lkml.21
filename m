Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430586;
	b=ruuw2Tg8EVEde98TFVkmMrV53MhcTn7n2Y3f6pH0UF10PhaiIzhNiMBvnX/Iyl3FmCwO
	 TkJMSkxiXtMW/mntPXt+8wZ9I+Y78MM8cDaycztAUEFrujvBTU4my4xBwzyxRie78NGna
	 vZrzmnEiY/Yj5XBOEenCTkN+9euPQ0W6YHVVPnED6MMJaqi6sq9+dzOaGIQA2SHUrgiM4
	 7fg/eCYi/Zmmt9/jdbS+O0R4xV2GRp/IX8vC+KEEQAYEuRtp8V50blvfAs6cYzGhTE7xG
	 Dg63EXIpedEevG35vr0ekfk+8NrnacQxqqrz2a38Mg6tRj0qpeEoY2aa9eTpcgeuAeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430586;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=n8PnITR8A5jT5qQd2A0BRv23i9UYVFFfF9YUxu+25ZY=;
	b=Pf2uLpPNYcLGksshGGMdUxcXTsRg59KBn4ansqVqmw4NDC1mM+UDoCjdI7rOKR9SNjX/
	 diLjyddFWgT6KOsRb8iqHGoGQ+/jlZmD9ZczCDwr9imgHf3ATDW5KpIHzGtEOBSC2DG8M
	 dWbAh0r9gbj2wOgsd8RrjHT++dqoex7+Konn97KY8xQOmPvY8/S7G7w7n4SHRZdEuuEmo
	 HGDbsu1eGcKtjteOGEAehxJC9RyFqL79jls9kOmXVpuvg3Sv1VamRi71ly2JbFdFsLX6p
	 +SVyX2yCE+Fh39cLQyDu3T8nNBSKBoUUOtuRKZ7cduZ7C/9LOI5NewNOsnEJfxGpLVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Mwq1fWoF;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B58606A32F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1B58606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Mwq1fWoF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797430584;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=n8PnITR8A5jT5qQd2A0BRv23i9UYVFFfF9YUxu+25ZY=;
	b=Mwq1fWoFcOCEF/EdtqSZkPu/7MHYFtyTsz17dAAKyseELi96jjU4CxGYzLaSk/NcyXDNqF
	gE8HS9soATzoEAS4JD3e2EY0S1QfedIAzQ7sfxWGRWlh35+CM3GDNG0407HMiL0QtYKQ5q
	mtPF4gEA5T0SYDtUSyYaXHNdAe8IMMI=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-658-b1eG2Np2Pu-Ldu-4OK3Rlg-1; Wed,
 16 Dec 2026 14:16:20 +0000
X-MC-Unique: b1eG2Np2Pu-Ldu-4OK3Rlg-1
X-Mimecast-MFC-AGG-ID: b1eG2Np2Pu-Ldu-4OK3Rlg_1797430579
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1F08119560A6;
	Wed, 16 Dec 2026 14:16:19 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id CFFE01956088;
	Wed, 16 Dec 2026 14:16:16 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-trace-kernel@vger.kernel.org,
	Gabriele Monaco <gmonaco@redhat.com>
Cc: K Prateek Nayak <kprateek.nayak@amd.com>,
	Andrea Righi <arighi@nvidia.com>,
	Nam Cao <namcao@linutronix.de>
Subject: [PATCH v6 1/2] rv: Skip HA auto cleanup for monitors without a timer
Date: Wed, 16 Dec 2026 15:16:08 +0100
Message-ID: <20261216141609.334529-2-gmonaco@redhat.com>
In-Reply-To: <20261216141609.334529-1-gmonaco@redhat.com>
References: <20261216141609.334529-1-gmonaco@redhat.com>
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

