Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410164;
	b=mJu+q38UQ8iTE2xLmToXwXAd5NQVMOHtMXypwEQAcUa3O/yNVh0du/pAzrXHRlJwC7lD
	 53iA/kRIxFsksRxhKs1sXo0hHMCPSQqrj1mrQfGEE/uW1gi0zjx7+6fGM3ZxBuZAhrIYf
	 Wau+4iwSOM97VqDasXKR+lAnyh/x0kxXv3KY+m6sUaIgFmO3abfmXe2yoJVHCTdrn3CL5
	 pedZ2qhx1C36fb7ltlS0I2uRED6hHnR6MKta3xNcYamhteTKLuaCkOThFNcvk/7jJxHAM
	 wq5ce9CqBNx09QCkROenKFW9TnQmXjq2lVNNfMF6LApHLxZh1UucZA0Dktoj8t5h2Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zlOrfbz9rhbuNPXZDmQKQoceJdCJ6p0PrlFjJX4Xdq0=;
	b=cDTUjPBz/lrtLQYPtgroNTA2PDGr/d/B0mH8QP6lbE3rK45CXfoL1y8e8mWGItLF/wRx
	 0hJSNN/uECXjn480gJPCKsCmMfk4U7fOCYJR3iT5G66MYAMhJ9bVtrBvepDhRwjt+1Y+r
	 WvMpORWPwwC/XW+1nSyGFtrX80sA+N8LX7m4xJYTBrFe5YkUL+wKqqWI7A6YNSGUlhE2M
	 Y0BKjadyv5HrEVF9kvQDFEgUM/0Nvb4xqAppxPtIpoGmoKZHOto5fqd3IGXGHPncNms6L
	 nh7WxaUTKz9OvSVMctPj1qcafRdc10K5X/UQbCEYKgvD5nEJR4fRbtcBd4sqim6ALCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FGb2eqys;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F38606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13F38606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FGb2eqys
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5d60183f9so1475353c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410163; x=1797014963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zlOrfbz9rhbuNPXZDmQKQoceJdCJ6p0PrlFjJX4Xdq0=;
        b=FGb2eqysZk2S4nqCw9SS2vuBvdHIJJQmJB+RuVVnkq7L44I2VD/VZ9ZYspBdw7Cd66
         85k6nE6jUMYrOfbu/5WV/WL66vGXcS6RS7V1qEYihyKRDRvhRhNuzutf/ULdM2a2Iqou
         nnZAkaZTFHUFL8mjo1y74lVWTKzBzdb16pXDa0ZhAEAqXxbKBe1GmbKuUp/s49w0R16T
         9/9laW+ICiIotQnLEqK05xap+8jUCXnmwjXdJSe5S2ivofFe68ujmiPG9B5wFaRpY3FM
         sL+EPlnO/AJkJPV6X4OMDa6JbQp0HaiVs0ocFh9qJmvZF6xCMKjm/rJBynAlz9wG/zjf
         uqew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410163; x=1797014963;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zlOrfbz9rhbuNPXZDmQKQoceJdCJ6p0PrlFjJX4Xdq0=;
        b=yag/whGDI42wlLWlY/N8KQ2o5tsuAbEHa7+DKmup31EtFzJAvfZe0FJzn6A3k2HiI2
         pxL4S+zOH7fmG5CHwyvN8iIr07EgmsmGT2en2Vc2lqiWlQs5asa5AJQbqQytcV/M4Rlc
         vzoxMenp5tlRaX6svAy0rY3KiZnhmzKn1gxyzA8GCBe54b29DWzo21YyG3dhKq1ZDqE3
         htse5gTnG82mmscyxz2mC1Va+S8exazk8cNXkORf1960dNg6Q6Ka+mo5Uw5Sv9JbQcJI
         67PHUogOKvo5ubhLMZhl03h0uKXmjwdPTV1A3UYxhStV1U/beDhpGk1Iz2fhpeCsTVsa
         aq+g==
X-Forwarded-Encrypted: i=1; AL+hErHFmFUmqSLA3kq+pyY9LT0DlhB3HsMph9L9ESFKcRHjGS26GT+3rD5NCeEbox8g++tN7/Lw9y4YL6/6mR0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+LeqUnlH5oM2/FW0ze0rms7h12I2uGQVZWakx7+17D8MwXXqH
	Wqm99kvW7jXB4dJOTod89UrcOxNu2DNSt6nE/EI49ntasHXSmQCxMCLX
X-Gm-Gg: AZFdTZdlWvlBkHygyAM8eG4sfjm69lV4JYmc4r9RTcbvXFnfNKskDEUtiHqJumKei3i
	/hWrEH857RFPe8t+mOCiCU7cmPJgTZ1KLUUEPN7GKuEvBgigPdJ5bHofvm+mepF76aDIFtCLX2Z
	iDPAMDOHU51ceAiJttqh6vbEP/51feDKCZecNDUlqr4AOGZGdOUqpswuTGWxDqFVxECFjA8x04L
	G0GvmnNqEugRNAsZbTLFDmF7aLDfSvBHwRxgVSkOBFE1rHXPvkkCFMrnNMktkKqV0L5H7V2a+T9
	M8AxRJ8wKRQXcYKm5gC07YJiBF45ZbdjA97gVGrPp0AvlhB1MF+f2ru9BwGy1+mn2EO8ToYoXIa
	khzio6t0JLcFV9IFwXgsTpasQpOUl6C0tw8Tul2RTv2E/mybzlJKKi9Ru6zzfldCq1bL7UpI97a
	uYTO5/j/O/SAur6WKMkGFQsofK6pHNXobIzA+aByX1gDApzo+2jsYw950z+4NdRdv8l+li/Jp83
	G+CK0ZwVas2IJ/kc3rqBsSD1hEHtt37tl+9xjyoYVLORHrsWaZupjVZrAKn7+zuVXAKrVIdHenx
	JMZzVuz40uOUWioH9odPtHp7AZmRIELxZciomRJZQ49YvVY7TajT8ZxaucGimKZ4sWquYOQsT8a
	kuABcEuTiabfC
X-Received: by 2002:a05:7023:e58:10b0:1b5:31e4:9970 with SMTP id a92af1059eb24-1b5d70fb6c5mr2396354c88.8.1796410163112;
        Fri, 04 Dec 2026 10:49:23 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646217esm8075277c88.11.2026.12.04.10.49.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:49:22 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Sathya Prakash <sathya.prakash@broadcom.com>,
	Sreekanth Reddy <sreekanth.reddy@broadcom.com>,
	Suganath Prabu Subramani <suganath-prabu.subramani@broadcom.com>,
	Ranjan Kumar <ranjan.kumar@broadcom.com>
Cc: "Martin K . Petersen" <martin.petersen@oracle.com>,
	"James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	Bhaktipriya Shridhar <bhaktipriya96@gmail.com>,
	MPT-FusionLinux.pdl@broadcom.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] scsi: mptfusion: Handle firmware events one at a time again
Date: Fri,  4 Dec 2026 10:49:15 -0800
Message-Id: <20261204184915.1686726-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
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

mptsas handles firmware events, such as device hot plug and expander
status changes, as work items on ioc->fw_event_q. The SAS topology code
relies on these handlers running one at a time. For example,
mptsas_hotplug_work() looks up an expander's port_info with
mptsas_find_portinfo_by_handle() without sas_topology_mutex, although
the comment above that function says the mutex must be held, and then
passes it to mptsas_expander_refresh(). mptsas_expander_delete(), run
for an expander "not responding" event, unlinks and frees the same
port_info, also without the mutex.

The queue used to be single threaded. Commit b2990536f447 ("scsi: mpt:
Remove deprecated create_singlethread_workqueue") made it an unordered
workqueue, reasoning that only a single work item is queued on it. But
mptsas queues a separate work item for every firmware event. Since that
change, two events can be handled at the same time, and a hot plug event
can use a port_info that an expander removal event has just freed.

Use an ordered workqueue again, so firmware events are handled one at a
time as the topology code expects. An ordered workqueue is unbound, so
WQ_PERCPU is dropped.

The unlocked lookup was found by a static check that turns the locking
rule in a function's comment into a Clang context-analysis requirement
on its callers.

Fixes: b2990536f447 ("scsi: mpt: Remove deprecated create_singlethread_workqueue")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by a compiler-based check, part of research at UCSB SecLab.
    The locking rule stated in the kernel-doc comment of the called function
    was turned into a Clang context-analysis requirement (__must_hold) on that
    function, and Clang 23 with CONFIG_WARN_CONTEXT_ANALYSIS then checked every
    caller. An LLM was used only to turn the comment into a machine-readable
    rule; the report itself comes from the compiler. The patch and changelog
    were drafted with Claude Opus 5.5. I reviewed the patch and take
    responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64, clang 23,
    allmodconfig). Not runtime-tested; I do not have this hardware, and I
    have not observed the race myself.

 drivers/message/fusion/mptbase.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/message/fusion/mptbase.c b/drivers/message/fusion/mptbase.c
index 3a431ffd3e2e..f6814c465175 100644
--- a/drivers/message/fusion/mptbase.c
+++ b/drivers/message/fusion/mptbase.c
@@ -1985,9 +1985,8 @@ mpt_attach(struct pci_dev *pdev, const struct pci_device_id *id)
 
 	INIT_LIST_HEAD(&ioc->fw_event_list);
 	spin_lock_init(&ioc->fw_event_lock);
-	ioc->fw_event_q = alloc_workqueue("mpt/%d",
-					  WQ_MEM_RECLAIM | WQ_PERCPU, 0,
-					  ioc->id);
+	ioc->fw_event_q = alloc_ordered_workqueue("mpt/%d", WQ_MEM_RECLAIM,
+						  ioc->id);
 	if (!ioc->fw_event_q) {
 		printk(MYIOC_s_ERR_FMT "Insufficient memory to add adapter!\n",
 		    ioc->name);
-- 
2.25.1

