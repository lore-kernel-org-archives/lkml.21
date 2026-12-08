Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745345;
	b=DCThGNRIHnO+p91Vd6n4xo5gCQFoDCeT0KzYm25smufaSQ8DFCoFvMO2Rk1kcEDsWAMt
	 uBfXnZImLCzruG326suTbQDCb5hgPQ2euGpVYSOH1kmu/JjwiGuI6RYf0CnljdcH2koE+
	 U9wmzpXkJrYRads9DM6AthJmfwHDS6iqKSXHa0leCIZ9h1bNDr03Tb1HtoGh6WuVJ5nRV
	 JEm6PWfBqX9ze0YiF8f0uh1N9nuKelBo2MzZQOqr/CceMHERAzocoe5wIUGK11WG7jsL+
	 D6m9oLpL5QFHd4ZvDLzFHzGkUqaUQJH2a2l4fB/jNE/aw6aRHy0Uz4ZPsG66ddT6Zag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745345;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=d01U1hx5JGaQfREQKAUu0tIVOdqVD4FXXwIEg7KpPEY=;
	b=Gbkp3Yr8jQFzpCSRdQQQcQyuZL8NinEweswmFP9CWw+FMR9nWU4JZsdAVelii//H5igW
	 U2Yk8bxlhySOv9IgpoohahObadMA+MC9GKub9EOoH4wuJzbukwPQoIGdyfXRU0IHch+r/
	 /ZZwUOal9VQq6t3EvKuChgPiy/vkJDes4OuNxVCsM3h3LwFzra0SHyyhHlOQ+W8f9rLG6
	 F89bIdv0LQV3gabwELk/a1SylXmGe1Myy50iDFcjHKxJZsqScZJBeS3reK74mvJg8aZ8p
	 HMtOKedjdNTh0dXeNcoMkEYPw1j0c1rRoMyT8usT4DiXrbYncPKboeROUH8oQDSi7MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=POzWv0dO;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C49A606A685
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 15:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C49A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=POzWv0dO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796745344;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=d01U1hx5JGaQfREQKAUu0tIVOdqVD4FXXwIEg7KpPEY=;
	b=POzWv0dOuIh8oQA21k7hBJR+PsdKQoc0yVDhXMgxGxP/u3ik1SpjQ0DhVAh5cxml6vdTF9
	TvvfGnv6mKBCYLX6akRHvs4TYe4nuzYfvhpavhlHZ22tYz/G8dj3RBLtThL34Khna7zzON
	S7u8N9DUxIidK4SExYq53MjyppRvj/s=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-248-56YM6GApMp6hTeSPY59uDQ-1; Tue,
 8 Dec 2026 15:55:40 +0000
X-MC-Unique: 56YM6GApMp6hTeSPY59uDQ-1
X-Mimecast-MFC-AGG-ID: 56YM6GApMp6hTeSPY59uDQ_1796745338
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 5D5E1192FDD0;
	Tue,  8 Dec 2026 15:55:38 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.local (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id E0EEB195608B;
	Tue,  8 Dec 2026 15:55:35 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-trace-kernel@vger.kernel.org
Cc: Gabriele Monaco <gmonaco@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Andrea Righi <arighi@nvidia.com>,
	Nam Cao <namcao@linutronix.de>
Subject: [PATCH v2 0/2] rv: Adapt handle racing preemptions in nrp
Date: Tue,  8 Dec 2026 16:55:05 +0100
Message-ID: <20261208155507.242272-1-gmonaco@redhat.com>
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

As Prateek pointed out and Andrea validated, the schedule_entry event
may be seen before the set_need_resched event that caused the
preemption. This rare race can occur because the schedule_entry is
emitted before taking the rq lock and is now emitted after the flag is
visible. [1]
The nrp model expects a strict order and catches this as a violation.

Add a branch to handle this inverted order. Essentially allowing a
preemption provided the set_need_resched is visible before being done
scheduling (switch out or sched_exit if there was no switch).

The nrp model is now transformed to a HA to validate the TIF is set
during preemption. This triggers a useless timer cleanup callback.

The first patch in this series skips the cleanup callback when not
necessary.
The second patch is the main change described above.

[1] - https://lore.kernel.org/lkml/arqhnt6lW8qiCo19@gpd4

To: Steven Rostedt <rostedt@goodmis.org>
To: linux-trace-kernel@vger.kernel.org
Cc: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Andrea Righi <arighi@nvidia.com>
Cc: Nam Cao <namcao@linutronix.de>

Gabriele Monaco (2):
  rv: Skip HA auto cleanup for monitors without a timer
  rv: Adapt handle racing preemptions in nrp

 Documentation/trace/rv/monitor_sched.rst | 49 ++++++++++++++++++---
 include/rv/ha_monitor.h                  |  5 +++
 kernel/trace/rv/monitors/nrp/Kconfig     |  6 +--
 kernel/trace/rv/monitors/nrp/nrp.c       | 55 ++++++++++++++++++++++--
 kernel/trace/rv/monitors/nrp/nrp.h       | 48 ++++++++++++++++++++-
 kernel/trace/rv/monitors/nrp/nrp_trace.h |  4 ++
 kernel/trace/rv/rv_trace.h               |  2 +-
 tools/verification/models/sched/nrp.dot  | 20 ++++++---
 8 files changed, 168 insertions(+), 21 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1

