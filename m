Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430585;
	b=p6xP76Y01aeMSd1ee+bPs4NMKRlUk5rFqUZL6LQpV5s5fRujHBx7MKMfBxdjTE1ntqUz
	 A6qjeILaeWiAoTRGyA40oVUQOnD91gL8B8Wn4m3g6SzjmMIKX7N3HcyU3frkStOq1N1+x
	 jhujdXyKgC0RRqaSdNy2ihS2emXodpD6qNj166LTdfuQb0gjLwcanlOJ/Mfe/SeeHl2qm
	 wAXPnVL+riJFUdQWnrWPogULVYU2w38RkWB2FlIpCcPwbxqQA8Kx3vMbyVPvUoqAoj+yK
	 G6sQiTFh4mkZ5cAbK4C7xFDJly8EiJtZJWo/45cSJzEffPkL9/INPRy2vaZluGHigjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430585;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=wYB3zRkyfIsjydnI8jy0b7OwL3DuYKBrml4PpXFwMrc=;
	b=GqtN4bQvblcU+1idkGSJleK3iQtAcApuTBQxw1xph/XD09FONUaKj7lEH/x3c1u7F0ae
	 O1mk4WAUF/97IZDfQ6q2eCOeaurVs6oBdYIfMaKLYO0tMr3a5vhoST3lD+B6W2kPRPi6Y
	 Y3d/0DZr1pCc3gJbpTIlcGsgz2B8JIRwRbg1FMbl1YihnlrlD6OZInbO4d8ZrHNsZfN5j
	 lhewh2he8p0cHzs2rdl6q9hu3+JUCOcE1Rb4vIoGuAV8KFOzjz2WDBbOa2hQBJV0FxFKo
	 Xl+Ui26rfK/DxoU2xbJ3HXDkKNyANz7v30miqYeWnXQreD/UHL7lJs3rkt7YyL61Dfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UddDWAGW;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2738606A327
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2738606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=UddDWAGW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797430583;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=wYB3zRkyfIsjydnI8jy0b7OwL3DuYKBrml4PpXFwMrc=;
	b=UddDWAGWOBk1Khr/TpGtI4NokNgInt+stIJ1jscEw10A06QWzxBTpOGfCekia+VnTIS3TV
	VmNAFeL458nykFQi1RXhwPFkv7rcwKDRWIlM5/kxZUsnJ8S6F4XCVGKoTdogudj5nMoBCj
	xna4qrSw3mg47a+b7Wn3bdeC8nFLs4U=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-533-BxngnTFtPem_kaS2zA9wpg-1; Wed,
 16 Dec 2026 14:16:17 +0000
X-MC-Unique: BxngnTFtPem_kaS2zA9wpg-1
X-Mimecast-MFC-AGG-ID: BxngnTFtPem_kaS2zA9wpg_1797430576
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E5D9B180047B;
	Wed, 16 Dec 2026 14:16:15 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id A4FD41956088;
	Wed, 16 Dec 2026 14:16:13 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-trace-kernel@vger.kernel.org
Cc: Gabriele Monaco <gmonaco@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Andrea Righi <arighi@nvidia.com>,
	Nam Cao <namcao@linutronix.de>
Subject: [PATCH v6 0/2] rv: Adapt handle racing preemptions in nrp
Date: Wed, 16 Dec 2026 15:16:07 +0100
Message-ID: <20261216141609.334529-1-gmonaco@redhat.com>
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

Changes since V5 [2]
* Dropped guard on rescheduling as not strictly needed and potentially
  wrong in very rare conditions
* Dropped irq_entry again since the new edge was weakening the model

Changes since V4 [3]
* Restore irq_entry event to cover irq with cleared TIF on nested_preempt

Changes since V3 [4]
* Fix racing corner cases theorised by sashiko

[1] - https://lore.kernel.org/lkml/arqhnt6lW8qiCo19@gpd4
[2] - https://lore.kernel.org/lkml/20261215150829.474610-1-gmonaco@redhat.com
[3] - https://lore.kernel.org/lkml/20261211162941.288415-1-gmonaco@redhat.com
[3] - https://lore.kernel.org/lkml/20261210093243.82378-1-gmonaco@redhat.com

To: Steven Rostedt <rostedt@goodmis.org>
To: linux-trace-kernel@vger.kernel.org
Cc: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Andrea Righi <arighi@nvidia.com>
Cc: Nam Cao <namcao@linutronix.de>

Gabriele Monaco (2):
  rv: Skip HA auto cleanup for monitors without a timer
  rv: Adapt handle racing preemptions in nrp

 Documentation/trace/rv/monitor_sched.rst | 101 ++++++++++++++---------
 include/rv/ha_monitor.h                  |   5 ++
 kernel/trace/rv/monitors/nrp/Kconfig     |   6 +-
 kernel/trace/rv/monitors/nrp/nrp.c       |  59 +++++++++++--
 kernel/trace/rv/monitors/nrp/nrp.h       |  56 +++++++++++--
 kernel/trace/rv/monitors/nrp/nrp_trace.h |   4 +
 kernel/trace/rv/rv_trace.h               |   2 +-
 tools/verification/models/sched/nrp.dot  |  23 ++++--
 8 files changed, 193 insertions(+), 63 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1

