Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347329;
	b=e+q8crjhM8feKdDa488Hz8jCYLduYhhEke3JUkv/ln29nzwH//IiKSqQbIb1JDSqTW6F
	 GTWejBEylI5opcxSlRoeC05Q/GNlUvYKeCNl3mBBMSEhacqFK7fckYsQS3AYv3MkrT75G
	 BoAqaYwA2Te4C84qLWoGXGBZPIShCmfJrAb6EKIzd6rzRfJEb26rlIqJZ3BBE/CPfbE74
	 7j3VkYk8CI0XDtZe0WDP31tH+SRqpzmHzfs3+B+qnPOjWK3uuq4++/YHs3MhVv+tSLwLF
	 DBl5nDEaApimTCX16mo/h8YmApLLuH/Zkmt9VdPEe0IdZuc1xTwER1Vqjr4rQAQVbBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347329;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=PRoV8OxzI76u7e4Z1Oybmcns7yn7MbOeCfshGxePAus=;
	b=BQPGc0U7BdwPt970C8i5A7Rc34gdqFSZ1iwIVNMwBNG6RETNOg3ni9fOCcN0jKsjKCLp
	 EhMstbUfB/dI+zi3PcB5rOzaI9XIcXVLT31KjejhoyoxWv6mlMIHYk11xYhpHoA1tpyuW
	 WJzluwRtztmBWg3PGOqrqMRq9u778tjGHyuJN5q+0+7ixmuvftkRHvaGdwknlFML1eJLY
	 3BzdQyF/rD7dxL1JMCf/GycY65EaJrk5rJI8dptEwNcmlixOjLpLqKo1V7tSBKJmBHqa7
	 OegYjLR6y77ubDZ0eXRwQSqA9LkzbRu+Yllf0qq7akU0WxSzPyc2+mYF9hkFYTQSHnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Gkia1w1c;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC45C606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC45C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Gkia1w1c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797347327;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=PRoV8OxzI76u7e4Z1Oybmcns7yn7MbOeCfshGxePAus=;
	b=Gkia1w1cvTK7teJgbtoerd6VEwot9+h5sEt3nUwlDjJoBlMx39HXQilcEcKAyxTDbKNKz/
	tddxc4/TtJhdytQBVAUedxh7FiMauiNJ29VZj1oFjfuEPiuj3jyLON/rdeGNK1ex1db3a+
	jn9LK9poFAm7T8OBrWL1SQq+Sx5Yiso=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-195-FwIMm_bwOe-edP2nEgClkw-1; Tue,
 15 Dec 2026 15:08:43 +0000
X-MC-Unique: FwIMm_bwOe-edP2nEgClkw-1
X-Mimecast-MFC-AGG-ID: FwIMm_bwOe-edP2nEgClkw_1797347322
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 022B21800473;
	Tue, 15 Dec 2026 15:08:42 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 9E8701956086;
	Tue, 15 Dec 2026 15:08:39 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-trace-kernel@vger.kernel.org
Cc: Gabriele Monaco <gmonaco@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Andrea Righi <arighi@nvidia.com>,
	Nam Cao <namcao@linutronix.de>
Subject: [PATCH v5 0/2] rv: Adapt handle racing preemptions in nrp
Date: Tue, 15 Dec 2026 16:08:27 +0100
Message-ID: <20261215150829.474610-1-gmonaco@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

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

Changes since V4 [2]
* Restore irq_entry event to cover irq with cleared TIF on nested_preempt

Changes since V3 [3]
* Fix racing corner cases theorised by sashiko

[1] - https://lore.kernel.org/lkml/arqhnt6lW8qiCo19@gpd4
[2] - https://lore.kernel.org/lkml/20261211162941.288415-1-gmonaco@redhat.com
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
 kernel/trace/rv/monitors/nrp/nrp.c       |  65 +++++++++++++--
 kernel/trace/rv/monitors/nrp/nrp.h       |  58 ++++++++++++-
 kernel/trace/rv/monitors/nrp/nrp_trace.h |   4 +
 kernel/trace/rv/rv_trace.h               |   2 +-
 tools/verification/models/sched/nrp.dot  |  25 ++++--
 8 files changed, 205 insertions(+), 61 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1

