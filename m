Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006599;
	b=tTex0AJJdgYt0l5q43VJAVSu6hJ2aZxqraBA7feYXfEmNSDc8/Ybusy2lIHMgh52aYWK
	 D2Skw1mMsnlciIQuIhFC2WpfTbwnext9Oh0+A/zWY/X+9rTwXTLcYy3f4Zy6BVd/x4qys
	 EqyNfC0gG8h+eQtyUfn560g3OGq8VpbSU488bh3gdrrVFo5uTQwXaqyX52WlO6qgJnU2r
	 BBJS4zDUksd1RiIOTUMeCLK3uVRMVRQTba43ejXCIk90DNTIBueXjcI45/gvbRqYxT7IF
	 UCAHxhg0yiBkA/2AC5yJmPZMQS5JuZo2tzA+NiOdRBgo9JYTmvfAfUBSfFUV5pCC6fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006599;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=9ZzNUs4chuCO0jCNaRl2YYOW08LmMZ6JjWGsGcn2xrc=;
	b=0t/ailD4/WhpJPcKSsmUYy3xdaLQHPzg4ZnjDV3jzIZw2IOALfxtV3Lv0IuiW4fTh5Mm
	 5vjNVx3yzeqizvO7okQ9znvyXEY754bzC/wDecIXllYZY39z69C6qfix6P8uO/UyrHfd8
	 1aG2KT9YiHVCKT8mufOQ29ndZO3M4f4PhzOhTQEiHOiW/2xJl+S7q84U48PV9sNBIblcX
	 aXRQn9ENrXLeKWbXVqxH1dqWFOzbVEXN3sMMHn5WuyqgCq8Tue1CrrJYnqZilDzCkWntK
	 2bxl+Ckd4tfsKcmCjjZO6LB7o8/0sKzZ/uuJnBR6eR/F32dm2qju1koYC60K+TyJifQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YYGnuFZg;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4BC3606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4BC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YYGnuFZg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797006598;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=9ZzNUs4chuCO0jCNaRl2YYOW08LmMZ6JjWGsGcn2xrc=;
	b=YYGnuFZgTdZwfcshUH1QC0oyIs0Po4PG86PXHe3O3IKQxlAr9dfR0Egs8Rp7WEhDOj1vsA
	cVwkxYvRqFTku2vqsPbl7ytfpHiOIxVz3eJOvRk1dAw3IxlPu5lATx/6acMXoHRTj9PMBp
	lmULoayR6KJuYATq9a0hzus07YMLxP4=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-352-gA402Nv5MdO4HVNfdUHH1Q-1; Fri,
 11 Dec 2026 16:29:54 +0000
X-MC-Unique: gA402Nv5MdO4HVNfdUHH1Q-1
X-Mimecast-MFC-AGG-ID: gA402Nv5MdO4HVNfdUHH1Q_1797006592
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D1017195608E;
	Fri, 11 Dec 2026 16:29:51 +0000 (UTC)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 833CD30002DE;
	Fri, 11 Dec 2026 16:29:49 +0000 (UTC)
From: Gabriele Monaco <gmonaco@redhat.com>
To: linux-kernel@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-trace-kernel@vger.kernel.org
Cc: Gabriele Monaco <gmonaco@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Andrea Righi <arighi@nvidia.com>,
	Nam Cao <namcao@linutronix.de>
Subject: [PATCH v4 0/2] rv: Adapt handle racing preemptions in nrp
Date: Fri, 11 Dec 2026 17:29:39 +0100
Message-ID: <20261211162941.288415-1-gmonaco@redhat.com>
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

 Documentation/trace/rv/monitor_sched.rst | 101 ++++++++++++++---------
 include/rv/ha_monitor.h                  |   5 ++
 kernel/trace/rv/monitors/nrp/Kconfig     |   6 +-
 kernel/trace/rv/monitors/nrp/nrp.c       |  61 ++++++++++++--
 kernel/trace/rv/monitors/nrp/nrp.h       |  54 ++++++++++--
 kernel/trace/rv/monitors/nrp/nrp_trace.h |   4 +
 kernel/trace/rv/rv_trace.h               |   2 +-
 tools/verification/models/sched/nrp.dot  |  25 ++++--
 8 files changed, 195 insertions(+), 63 deletions(-)


base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
-- 
2.56.1

