Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840005;
	b=fnrj3ZvRYBX/133y0Qmzr45gjIfLpqvOtK2NvDYz4coE6QtolxtHhAl01uYhGwVA2PU5
	 K6eCDesh+ijQa+Db0hHxElj12fEpnmEHKrIViwA07dT7qq5xBfqpPoKNPN8zzZ0lDY8/R
	 kf/4Z5ZrQ4ET/s4srgwXlEti2nLDuXlPuG/oXpFBG9OaxJmzdz6RiTgrVuVeyaiD8EkZ+
	 oUz6roZOi5huS1OLDzlvJjrvYbqDXMKtQeliKCSeXq12m2Q8H/1TKIJWAqPJWMN3a+rFk
	 I9oacKcIhL8PEmKIOkG7gV11O1jSxQ7XuNH2FgFhJ7rMmifp77+i/dqgkXaihrbgsAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=m1kxCdVJcOBiQXzEkCn0Ua1f5Nx2isYqOkSgIlWqfww=;
	b=BBYtF/SY69i1VgrBHRIoBNLep4KN8UsOfZxEgKJ4Wfnglq8V6zb48TT8iqBUEirAAVWg
	 HSKEONhJQScAkS8HrAJ+ID0WQ+6+cnxcsuAeQLUh6aeN7wfwhxXdt2jR3UDZcM56Q0RWp
	 sOxM6CXxlxvK5AjuFH4X0p9LTPYo7l82RVos1J2e48wXa/IL2G/RHFleu2jTJpzQqC+hb
	 z0wQ7/s01lf2tQFQba+7llAQEb9WTjCVJWaePnTuzaMBDGHhw0E+zlkloECU7g+e0OC62
	 u52q8CcRW9viarw2xd24EVaEdLDz6UtqKVd18TERhNjmNtoKv8uoqIvi+KRwVBmAu6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=INLfxns9;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E008606A335
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 18:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E008606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=INLfxns9
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b10d24345dso9890247b3.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:13:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796840004; x=1797444804; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m1kxCdVJcOBiQXzEkCn0Ua1f5Nx2isYqOkSgIlWqfww=;
        b=INLfxns9TzN2qTUJEYyJWZjg110SgCPHAYbzDgCRwalSahb/7hXsLVh6itk5sfy8wi
         bZpUohctcLdtKgXTElRlrrVlNg81ec5rjoJFBd0TY6BEy1hW8p9W/dODwCr00qNMKovl
         qzwjWyx0nJjCr5YHxbIB+sUfbppLcQ9tTjBTs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840004; x=1797444804;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m1kxCdVJcOBiQXzEkCn0Ua1f5Nx2isYqOkSgIlWqfww=;
        b=Mz5U+k40qC+yDXgKHQu6t89iMTD5lv/pIEVwZKmpVy2rzQnmYb6IquObsmqln8uml2
         RhcIC5nTxb+0aroUAdMO9+SyI9/1gxyqBUZOvSkvehiaxsb2+iN4uKHt2ZxjFYxrIhJn
         YVTU48VxQmNG4ollc2O/ZFS4PD7hNKgZaZQ1rGKTYkoJZn1Wu3wFC2TgnTpRDQusRnzS
         4LaLUOZnBM/SvJqTQMlMI2C41xEaBD88feFzP4BGLdqhXd/CgigQcVD1omLeYFTe/inl
         GjoGIB/apU5juk48NNLlAHlVzDpLxGraBwywOj3C+2Phtg7XJvuHh+phjigY26EwgcYk
         Sgww==
X-Forwarded-Encrypted: i=1; AL+hErFVqRc8Psg4w3lrp6qAfdcQc0Ns3yAx6hNLTalkNhpgq/JjzY7SSRYtxhHenxIHvS2UuFVkFEZSdJcyZgI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8o1wC79GCvq3uh9f0+33tudRXFWZ5dwnkhh4v8M5sdVVy02VmD
	0U9TfZogzk1rnnwP4Nmteh1WbLWQRrBMxOEJebHAm3yOeFuN6Lk5bRgSRWn8x4j5DY4=
X-Gm-Gg: AZFdTZeeKyn87AHjIeIUlIvfN5AE+Hj3yIKOX7Mb3A1iI3smgYAht2c9BTbzDxm5A9T
	CxUJYw0bfL7BS6llkL7qbZwZFDjY+zLpEsaDmErwI6j0r7odd78nvH7Qc8bCfjsUs+OmgmlfzlR
	nHyqAokcLp1deLpQlFt1Ag/fiRkC0gXXhpFfDR/Wev3bqROwLovaO2oL3CXMHuNzK03zdcNMib1
	R7Lb7zFpVmR1nBWCltSVqeFy4EmK53eb3W0VQpiSX/ROJH1DI8tCVjQzH6r7zAiaKmxcYPTSMG9
	QdTwdBXaqP0rQc1dKAdM+eAqoi02ijWjce9pQeIkU6sMdYOs4jpTcy5Q8HIozq3s5usiODnOhZx
	s1yq3fAVRTFXDnKcQbIAaY3ogMRLRxSAZcA1JmONFr4tQMox+ylDBBelRDkpea9NRYKCDhr3SGQ
	+gTsl5XfbwQbMAa3PXgDAtH2J+w6WBGv6RTHgF5BLoqrUBgKk45Nbo/PTOZzTaiB9WiD3ANuQ37
	Gwv6HjqvfnSQXumECM1H0W+Z0SessenKKD+UhbNyjGKPDsZdDafK3A9WV1plSEjhQolHrI2gZnp
	MQJMs2iJcinTll6Rq6ihjKOY1MVc8krnlLKM8JpZRVpgvsYzm1BeyYMUdut5741Hdu/2AHsfY0m
	HgwvxYuDOIKny6M92byx4+r86r0VH28HL2cNMu2Ku867a67+Gnx62wIjilU8u8JwHKLivrz+/5x
	5lBSGK6d5PMPUkSYK+BFV0IaZM4LkVL9fh9NBq5p+7eW+L6bBHR2KRb974apVNoo/OjDjFByR9v
	ySlp0pu/Y53Opayo6c=
X-Received: by 2002:a05:690c:6611:b0:8b2:e86a:8f0f with SMTP id 00721157ae682-8b735a92aa4mr17748387b3.28.1796840004125;
        Wed, 09 Dec 2026 10:13:24 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b736675d8asm12972087b3.18.2026.12.09.10.13.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:13:23 -0800 (PST)
Date: Wed, 09 Dec 2026 13:13:22 -0500
Message-ID: <50f394561bf564ec44fa22312dfb9bcc3468b0fc.1796838321.git.chris@chrisdown.name>
In-Reply-To: <cover.1796838321.git.chris@chrisdown.name>
References: <cover.1796838321.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v3 1/2] docs: coding-assistants: Let Sphinx number the bug
 procedure's steps
To: Jonathan Corbet <corbet@lwn.net>,
    workflows@vger.kernel.org
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    w@1wt.eu,
    sashal@kernel.org,
    arighi@nvidia.com,
    rostedt@goodmis.org,
    tj@kernel.org,
    konstantin@linuxfoundation.org,
    ljs@kernel.org,
    laurent.pinchart@ideasonboard.com,
    kernel-team@meta.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Right now adding or removing a step means renumbering every step after
it. Let's use "#." so that Sphinx numbers the steps instead and we keep
diffs small and relevant.

Signed-off-by: Chris Down <chris@chrisdown.name>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 Documentation/process/coding-assistants.rst | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/Documentation/process/coding-assistants.rst b/Documentation/process/coding-assistants.rst
index 509dbf23a099..562ebf3114da 100644
--- a/Documentation/process/coding-assistants.rst
+++ b/Documentation/process/coding-assistants.rst
@@ -46,31 +46,31 @@ Procedure for finding and fixing bugs
 When an AI assistant is used to find and fix bugs, it **MUST** follow at least
 these steps:
 
-1. Before starting, read the whole process documentation listed above, as well
+#. Before starting, read the whole process documentation listed above, as well
    as any other document mentioned in the request. Do not rely on isolated
    parts found by keyword search.
-2. Note the commit ID and Locate a bug as instructed.
-3. For any bug found that is not trivial, verify that it looks real by
+#. Note the commit ID and Locate a bug as instructed.
+#. For any bug found that is not trivial, verify that it looks real by
    attempting to create a reproducer to demonstrate it. Lacking it may cause
    the report to be ignored, as many unverified bug reports sent to maintainers
    happen to be invalid. Stop here if it finally looks wrong.
-4. Write a fix for the bug. This part is not optional: except in a few very
+#. Write a fix for the bug. This part is not optional: except in a few very
    rare cases, an AI assistant able to find a bug is able to fix it. Note that
    fixes written in the same session as used to find the bug will generally
    lead to better and more accurate fixes as the LLM's reasoning context
    remains present.
-5. Build and verify that the fix works either using the reproducer or by
+#. Build and verify that the fix works either using the reproducer or by
    re-running a complete analysis; drop any fix that doesn't work and try
    another one. The fix must not add build warnings and must pass the
    checkpatch.pl checks (see submitting-patches.rst).
-6. Commit the working fix with a detailed message describing the problem, the
+#. Commit the working fix with a detailed message describing the problem, the
    solution and a Fixes tag. Do not add a Signed-off-by tag.
-7. Identify the maintainers and lists using scripts/get_maintainer.pl.
+#. Identify the maintainers and lists using scripts/get_maintainer.pl.
    Documentation/process/security-bugs.rst shows how to do that.
-8. Indicate what could not be done. If the fix could not be built or tested, or
+#. Indicate what could not be done. If the fix could not be built or tested, or
    if no reproducer could be produced, say so explicitly: maintainers currently
    waste too much time analyzing unverified reports and untested fixes.
-9. Read Documentation/process/threat-model.rst to determine whether the bug is
+#. Read Documentation/process/threat-model.rst to determine whether the bug is
    a vulnerability or a regular bug, and leave the result to the reporter for
    review (the assistant must never send anything itself). Regular bugs are
    submitted as described in Documentation/process/submitting-patches.rst,
-- 
2.56.1

