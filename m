Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.203.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444853;
	b=1uRw5WZSZ+LckGwADF0G6Vd8unAxM9G2hCbo2FGZvv762cSmmRxPY2knnD5L8ejuL0mi
	 sgz3VBWjaQfFadpJMraQ0jD9kooeHF9eDPzJkGQsz4AGbaNdEFiRZRyvy/c8RZxwYpOoT
	 rn6yYnlb1VCN1cYXtL/JVqH8l9zsT0+UEbSQ2YGPRmzxMVSGT9ecYunE+5ZXsS4unQoVv
	 asZK/rPFNRvqUbqIyD1E3hFvXMLaCd6BfEpdpt8csNa3NORwQjb6G31llaigsOTTH5JD/
	 6Ri+Y8RIsW1LtpKUf2Ufn8DQgtzNNars7jydv+pXk9dpACKIvtgFXRM9ry4cGL/Mc8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444853;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:Sender;
	bh=HwBKxEg8imUwb1B+XeypVvGhl9/rn+ERQUmIAxFlWnI=;
	b=sO2+Lhi3409QN+UIA8CQrwtK7HgH1jo3x6UsJG1bkWZHQ/B9EhtPIc72MjmpQHDWfdYe
	 hv0QcmapmeMw9MyLO6wuc34MlW6d6t5R9QC5RHr/Wsc3ciZ0LdyDcKKZuFgrOXDkxagJK
	 uttATnULqdm9735AdtmNwT/ptpK9Co00710PzNU8qv1FOj/1Ql/3anhzZW7WCoMH31VOx
	 +u1livqCHw6i7uKptk3SPYIcd8cmNS7v1lQ/a46qm4ab5CZvVTcSHnJHclRLzzL2FwWzT
	 uxtyDQG7o5QQy3yjNcxFvucsIeSiPrpMjwIw+A5MBNKVyPV9k3/VXJWJ8DA9VoXOv4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codethink.co.uk;
	spf=pass smtp.mailfrom=codethink.co.uk;
	dkim=pass header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap4-20230908 header.b=alyUNKPA;
	arc=none smtp.remote-ip=188.40.203.114
Received: from imap4.hz.codethink.co.uk (imap4.hz.codethink.co.uk [188.40.203.114])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A368E606A33E;
	Wed, 16 Dec 2026 18:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A368E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codethink.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=codethink.co.uk header.i=@codethink.co.uk header.a=rsa-sha256 header.s=imap4-20230908 header.b=alyUNKPA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=codethink.co.uk; s=imap4-20230908; h=Sender:Cc:To:Message-Id:
	Content-Transfer-Encoding:MIME-Version:Subject:Date:From:Reply-To:In-Reply-To
	:References; bh=HwBKxEg8imUwb1B+XeypVvGhl9/rn+ERQUmIAxFlWnI=; b=alyUNKPAqH2vV
	7TC6OJIiL8hLmP2xdjdvNh9KFibWLH20uolQQQLmBFvhMxiHT6RoJD1WknGl4LFHy1lWdeSKo+zTB
	RrplG07m9KFcZ33V3h6pOwTTuQFRbcvUHjNbiMQBDoRZUuCycCMGETu+g20mw73zs6Eer3FkSwV/b
	+rbfz+9Vqt3VAEN1dZ3Qq3rfV/3+0Kh5Q//uZLYJX+dOVdYLihtwOyhmhYEIa04cHsfSlr1W1dFVW
	nYSKYJyv6QD+XvHREhyVPh3PqDZ2gXCwiXvsdJC5dqn/GY7HQETsbiM6zuXAENy9vI8a9JxRYZ/Xl
	75iYamILgFi2445AQCFrA==;
Received: from host-82-48-39-119.retail.telecomitalia.it ([82.48.39.119] helo=localhost)
	by imap4.hz.codethink.co.uk with esmtpsa  (Exim 4.94.2 #2 (Debian))
	id 1xdtVq-00GK6b-N5; Wed, 16 Dec 2026 18:14:02 +0000
From: Matteo Martelli <matteo.martelli@codethink.co.uk>
Date: Wed, 16 Dec 2026 19:13:41 +0100
Subject: [PATCH] docs: sched: Update deadline and rt-group with new default
 bandwidth
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-docs-fair-servers-v1-1-5f4a312ebb9f@codethink.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqEMAxA0atI1hOwRQp6FZlFW1ONC5VkRoTi3
 a26fIv/MygJk0JXZRDaWXldCsyngjj5ZSTkoRhsbZ2xxuGwRsXkWbCUO4licKltat+GYB2UbhN
 KfDzP/vta/2Gm+LtHcJ4XWmloeHUAAAA=
X-Change-ID: 20261216-docs-fair-servers-b6f940a9bb26
To: Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Yuri Andriaccio <yurand2000@gmail.com>
Cc: Juri Lelli <juri.lelli@redhat.com>, linux-doc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Matteo Martelli <matteo.martelli@codethink.co.uk>
X-Mailer: b4 0.15.2
Sender: matteo.martelli@codethink.co.uk

Adapt deadline scheduling and real-time group scheduling documentation
to changes introduced by commit c2e390197ad1 ("sched/rt: Update default
bandwidth for real-time tasks to ONE") [1].
Also mention the role of fair_servers and their default configuration.

Link: https://lore.kernel.org/all/20260430213835.62217-22-yurand2000@gmail.com/ [1]
Signed-off-by: Matteo Martelli <matteo.martelli@codethink.co.uk>
---
I've found out while submitting this patch that some of this is already
covered in the HCBS series, under a patch from Yuri that reworks all the
related docs [2]. However this patch can already be useful to clarify
the current behaviour and default values while the HCBS work is reviewed
and completed. Yuri, I can pick up some of the text from your patch if
needed, or feel free to resubmit your patch by covering only what's
currently in mainline.

[2]: https://lore.kernel.org/all/20261109163616.195264-27-yurand2000@gmail.com/
---
 Documentation/scheduler/sched-deadline.rst |  6 ++++--
 Documentation/scheduler/sched-rt-group.rst | 22 ++++++++++++++--------
 2 files changed, 18 insertions(+), 10 deletions(-)

diff --git a/Documentation/scheduler/sched-deadline.rst b/Documentation/scheduler/sched-deadline.rst
index 9019b66f6a5b..e01e964d2dbe 100644
--- a/Documentation/scheduler/sched-deadline.rst
+++ b/Documentation/scheduler/sched-deadline.rst
@@ -648,8 +648,10 @@ Deadline Task Scheduling
 4.3 Default behavior
 ---------------------
 
- The default value for SCHED_DEADLINE bandwidth is to have rt_runtime equal to
- 950000. With rt_period equal to 1000000, by default, it means that -deadline
+ The default value for SCHED_DEADLINE bandwidth is to have both rt_runtime and
+ rt_period equal to 1000000 (1s). Also, note that the RT-throttling mechanism is
+ implemented via fair_servers that by default reserve 5% of CPU to run fair
+ tasks (see Documentation/scheduler/sched-rt-group.rst). Therefore -deadline
  tasks can use at most 95%, multiplied by the number of CPUs that compose the
  root_domain, for each root_domain.
  This means that non -deadline tasks will receive at least 5% of the CPU time,
diff --git a/Documentation/scheduler/sched-rt-group.rst b/Documentation/scheduler/sched-rt-group.rst
index ab464335d320..f31880736842 100644
--- a/Documentation/scheduler/sched-rt-group.rst
+++ b/Documentation/scheduler/sched-rt-group.rst
@@ -102,19 +102,25 @@ The system wide settings are configured under the /proc virtual file system:
   * sched_rt_period_us takes values from 1 to INT_MAX.
   * sched_rt_runtime_us takes values from -1 to sched_rt_period_us.
   * A run time of -1 specifies runtime == period, ie. no limit.
-  * sched_rt_runtime_us/sched_rt_period_us > 0.05 inorder to preserve
-    bandwidth for fair dl_server. For accurate value check average of
-    runtime/period in /sys/kernel/debug/sched/fair_server/cpuX/
 
 
 2.2 Default behaviour
 ---------------------
 
-The default values for sched_rt_period_us (1000000 or 1s) and
-sched_rt_runtime_us (950000 or 0.95s).  This gives 0.05s to be used by
-SCHED_OTHER (non-RT tasks). These defaults were chosen so that a run-away
-real-time tasks will not lock up the machine but leave a little time to recover
-it.  By setting runtime to -1 you'd get the old behaviour back.
+The default values for both sched_rt_period_us and sched_rt_runtime_us is
+1000000 (1s). Also note that the RT-throttling mechanism is implemented via
+deadline servers that allow scheduling of fair (SCHED_OTHER non-real-time) tasks
+even when the CPU is entirely taken by real-time (SCHED_FIFO/SCHED_RR) tasks.
+This because deadline servers have the highest priority, therefore they can
+preempt real-time tasks and prevent starvation of fair tasks. These deadline
+servers are called fair_servers. They are enabled by default, one fair_server
+running per each CPU, with period of 1s and runtime of 50ms, meaning that fair
+tasks can use at least 5% of CPU bandwidth. These defaults were chosen so that a
+run-away real-time tasks will not lock up the machine but leave a little time to
+recover it. You can disable the RT-throttling by setting sched_rt_runtime to -1.
+Runtime and period of fair_servers can be checked and changed in
+/sys/kernel/debug/sched/fair_server/cpuX/. See also
+Documentation/scheduler/sched-deadline.rst for more details.
 
 By default all bandwidth is assigned to the root group and new groups get the
 period from /proc/sys/kernel/sched_rt_period_us and a run time of 0. If you

---
base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
change-id: 20261216-docs-fair-servers-b6f940a9bb26

Best regards,
--  
Matteo Martelli <matteo.martelli@codethink.co.uk>

