Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885844;
	b=wPzZS9b3FbciBb8mUToAYGIZmaWTPylLawlyIX3ODp+K/0FBvLr+pNmMVm+ReJ3SUePq
	 nfpJuj3dpt0WTdcWkjH9EvyKbLznrh3tvR9nIl4sSocRWja+kSntNcwmHFN4o5rhQ70Ok
	 546Ssghh+X/oCXVKmCsnghGxxJt8V8MPRVwNW1KNorX6XknLJmSa8AbEZBzBtprF1t45Z
	 YumrwG3v7mW/uUgyc1zVLDkv9HcBLzwt9pW4fmb8SH7UregxrQrKbjez4c70ieQNlm56a
	 p3ew+Rh2IM7ov3lwZ88O+GVzFVjEKXeiEMAEWDK090n8C+C0+HXPIH95/E9RqJtrNLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=KcAJqehj5EfKGeWhEv1B5EwI1xvVTD9gjh2VHai6Rng=;
	b=18iJL30gKpNTnTXQrDdoTFIVdJ9K9jOmnYfDrNB2yfod0igh/NrsqQPvo9PiRFz9giMk
	 VKCtyI4qKjC0sqiSVas0G2j3d++N6lcI1yBa86uC8Kvz4CfH9LS8eULhnloJN7AK6y2qx
	 O3w8Ecj+0RzG2PWa1wcv5oAFo8QXklVHOBNyBbQPiLlSXKXHJJcaGNa/WJMY7e+KCWaWh
	 2dpFWe5Fd0toQZNxYnauiUDD1v22xTjDRxJvxwBc3Ev2aLAfXy5JUasMiMlVqJWKtMy2Z
	 9aVb+Nx5UaiaEhnpLes2fgx53x96nQQBy18EFwRPuEeAgnXPq7W7qQ1X/rUJRz3/ASw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mUyTsRvd;
	arc=none smtp.remote-ip=74.125.82.70
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7716E606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7716E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mUyTsRvd
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1383723dfddso120798c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:44:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797885844; x=1798490644; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KcAJqehj5EfKGeWhEv1B5EwI1xvVTD9gjh2VHai6Rng=;
        b=mUyTsRvdtwSxh/+l8jNWWvr2kphB2QbXVEN0IU3/VLsc3wROAG1uYPXhoc0fgQXeQe
         MpumdNWDIgalnOqmwQRA5q+oPz4Q+T2jnNVyRF5w/qLodT9L9HHiV2rRnSkV+SknT3M+
         cTfuznM3hSAG4WthSici9MsoTs41RZAzFqmOgu0M2ZJDIVC+8lM/XqgH9wxIt6Y/O6/i
         dL2JkSVXh6MOAp3SlOmHrkrOyoQzRv5sT9BV/Tsn255NBZMlD8IbS20TAlbmKcLaMGRK
         oQgPoHuLPffn0LN0nDOImlG3ykgoFXHzOALKMyzemPehK3sV1RYmolk+x+zGap5TFjKr
         f8jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797885844; x=1798490644;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KcAJqehj5EfKGeWhEv1B5EwI1xvVTD9gjh2VHai6Rng=;
        b=OSFKQgw9j4qg8BfdPbWA127bcvNjXOLDiH8vGDjpyzvfXPi92ajVTj47y2NKv8J53S
         BOB1IVXgFneYKQh1UXV5x56PSzORKKthy1kK/sRZ2apWjbwuqVB0TaFxXoWZ0CUBnyRI
         LNdWp5MeFQQcG56Qod5UC8cJuS/jpo214759SvNLVGhiK2uGwjlQhOyhw9it0Mqqsrsu
         w1/+MaYQjKqC5xknOag+D9+WdrlkOHdXaX2FdJEjoEf0TUGMVJkoF7Gq1Dv6Auqrlq/5
         hfkDkF+ZtTjyQ6sSJiViQrmMb6ilg3ufFun3HODEmevlmR8ypupNkpemxbwl5h5gk5pN
         zvSQ==
X-Forwarded-Encrypted: i=1; AL+hErE6mck3x3QWP+RL3iAaUo4AKWIsdwKI5pdxf1Pj2qs6D2T6PKZS3h62QD0Yft/Lcw08R+ZEStxlzMcWnV4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhJ/En1vOEecSmBOhTWnDMtWCmrN5wUATZH9hNEYVmyY2NerYp
	VfrOuasq8qKE1PDUKqanp7HQ9I2YS8QFyxLhqqNaAWvditUGSTA/YUz+1nSjUMXVAYE+293FT3v
	a73nYcDwOGPwU/qSMo7r7lXOwVlU39g==
X-Received: from dlbbu35.prod.google.com ([2002:a05:7022:2223:b0:1c2:9905:496e])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7023:e5a:10b0:1c5:6023:771d with SMTP id a92af1059eb24-1c56042032amr3734321c88.10.1797885843385;
 Mon, 21 Dec 2026 12:44:03 -0800 (PST)
Date: Mon, 21 Dec 2026 20:43:58 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221204400.3701054-1-samagazaryan@google.com>
Subject: [PATCH 0/2] i3c: hub: Fix virtual controller descriptor UAF and NULL derefs
From: Sam Agazaryan <samagazaryan@google.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, linux-i3c@lists.infradead.org
Cc: Frank Li <Frank.Li@nxp.com>, Lakshay Piplani <lakshay.piplani@nxp.com>, 
	Bart Van Assche <bvanassche@acm.org>, linux-kernel@vger.kernel.org, 
	Sam Agazaryan <samagazaryan@google.com>
Content-Type: text/plain; charset="UTF-8"

While debugging sysfs crashes on I3C hub virtual controllers during
parent-bus rescans and hub unbind/rebind, I found the same bug in the
upstream generic I3C hub core in drivers/i3c/hub.c.

i3c_hub_master_bus_init() assigns controller->this = hub->hub_dev->desc
directly instead of calling i3c_master_set_info(), and
i3c_hub_master_bus_cleanup() clears controller->this back to NULL. That
leaves controller->bus.cur_master NULL, which causes immediate NULL
pointer dereferences when reading current_master or hotjoin in sysfs. It
also aliases controller->this to a parent-bus descriptor that parent-bus
DAA frees, which causes a use-after-free when reading bcr, dcr, pid,
dynamic_address, or hdrcap, and it exposes a NULL master->this to sysfs
readers during unregister.

Patch 1 brings i3c_hub_master_bus_init() onto the standard
i3c_master_set_info() path used by other I3C controllers, giving each
virtual controller its own descriptor isolated from parent-bus DAA churn
while leaving transfer, CCC, DAA, and IBI forwarding through
hub->hub_dev untouched. It prefers the hub's dynamic address on the
virtual bus while skipping any downstream I3C boardinfo addresses, and
drops i3c_hub_master_bus_cleanup() so the core manages master->this
through i3c_masterdev_release().

Patch 2 hardens current_master_show() and hotjoin_show() against a NULL
i3cbus->cur_master, synchronizes hotjoin_store()'s read of
i3cbus->cur_master under i3c_bus_normaluse_lock(), and requires
master->bus.cur_master to be set alongside master->this after
->bus_init().

Testing:
- Build-tested per commit on arm64 with W=1, sparse, and CONFIG_I3C_HUB=y,
  and checked with kernel-doc and checkpatch --strict.
- Runtime-tested on upstream i3c/next under UML KUnit with CONFIG_KASAN=y
  using a mock parent controller and hub driver calling i3c_hub_init()
  and i3c_master_register() with i3c_hub_master_ops. Without this
  series, reading current_master immediately panics with a NULL
  dereference in current_master_show(), and after a second
  i3c_master_do_daa() on the parent bus, reading bcr triggers a KASAN
  slab-use-after-free in bcr_show() 40 bytes inside a freed kmalloc-256
  i3c_dev_desc. With this series, all 4 test cases pass with zero KASAN
  reports, covering current_master and hotjoin reads, all device
  attribute reads after parent DAA, dedicated descriptor ownership and
  unregister, and Patch 2's cur_master NULL rejection and -ENODEV
  guards.
- The equivalent fix was also verified on hardware with an out-of-tree
  hub driver on an AST2700 BMC across parent-bus DAA rescans and
  unbind/rebind cycles under concurrent sysfs reads.

Since no concrete hub device driver using drivers/i3c/hub.c is in-tree
yet, Lakshay, could you give Patch 1 a test on your NXP hub hardware?

Sam Agazaryan (2):
  i3c: hub: Use i3c_master_set_info() in bus_init
  i3c: master: Guard against NULL cur_master in sysfs

 drivers/i3c/hub.c    | 82 ++++++++++++++++++++++++++++++++++++++------
 drivers/i3c/master.c | 25 ++++++++++----
 2 files changed, 90 insertions(+), 17 deletions(-)


base-commit: 4fdd9e7d00509d3916f005f1d465763627a60ec2
-- 
2.98.0.rc2.307.g244b56dba8-goog

