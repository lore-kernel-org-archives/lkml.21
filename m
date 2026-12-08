Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796704908;
	b=bXy7GMzX+nnASgXM9bbyApAyZhY5WK/8nr7T1C6m/gchkKBzTMdThJLeZL1pS+QZzEJH
	 UpybdNH+vtKlG9yoJ9fjQDtaalpUNITDMkwWPODaMzRMHJVSwhZPaa12GZ6SgYW0ZU7QI
	 c/EKYzhXPMX1RSfxhFue8Lzh7li4adnflXmdTYfrS1Pwx5nhGMrK0rbe4UKU8Tnwe0oH1
	 XzZrzpAvQX+FZj+mrIZtYeO5d320TpiAEaaAxoc6kjLln5FYEIXzWUwCGp2xKW22mHE1B
	 BlS3OKE5nKOTXadhUq5hRmrr/RyM7ebuJR6kDaP5cfbIRWIhyZNFKQD1xzAjRxz1trA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796704908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=a5xk8SswT6HTUYStuUCDegnMMv75GcRVy7YOfID1/2c=;
	b=WUto5MajCznd1oVKNV+iBbpVyZfNYvYxsdQSrDvZm0Y2WCSAnMlMRbXOV5AJ4u6ynEJ5
	 28Uk8POOzT4qetrWtekA0/7kRArAgRkeI4t15BLQgHO6SmJOakeDqH5LeFEazYpj5NURU
	 GdKcnujLOaLPkSco/2kXwrHEHN/e/2iQMuG7AK/h+LwreCB6MR+NNYpSkOUGSlUqjG9xo
	 WDXSBP3K9dqKNM8WbAZ9BIiRW2tbCbdijsufZn1WIMFFHVWVXYekS4F5RxPv4n6ya97C6
	 BGYZeMLbVLaS6EHK+/k0aljRIz01XLdGLuPZzgIUKzTC8/SsVUexvMe0CKOLyUaJIWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=aFCxcQ4Q;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74BD2606A684
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74BD2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=aFCxcQ4Q
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4c685c751so33266527b3.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 20:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796704907; x=1797309707; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=a5xk8SswT6HTUYStuUCDegnMMv75GcRVy7YOfID1/2c=;
        b=aFCxcQ4QpY+Pia6N29gLW2rY9g+9yQif6AFk8N/2yjo+8UyjmG/8DYRcWRe7wuVrq9
         zVEVsSn5B/s2w8jCSGC8ZWfNQQ/Q08q9pbQdtCUesF3EC1mlcfgAy2fzm8rHPZb5jTFY
         mKvpG17vCiBqSH6W7TzsaxxP8GTY2e+2+UIvw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796704907; x=1797309707;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a5xk8SswT6HTUYStuUCDegnMMv75GcRVy7YOfID1/2c=;
        b=o9qWBCW7iwwK4OgIhcE8TMNL400MSYT/yTjpKrYNnEsKVaIfxbcgRPltwutIwb8Eu4
         eUUnsiQr8MH8BlUOw7guaSO7yBEc1a3rPdFVF7nQcIoFJEWRzUxLC4xSxF05iCj7gVRg
         hT6SMayoQhUknFwN47S+h6RpnwnQ/1hmF5+wcwLlueEYuiJ37K6GMQIcFb/n5QIjc7kA
         JzkGG1zrJtu3VeawzZDhe242PRYPgrwHWeNRFIzQQBAZPS3JlfEmZ30J9JuHYfOjs+Kb
         EfOClxCWW9aLtw3Z/sFcOTlz7xxAQVHrWKlJX1CFPVNgxJEqy8VPF7wHn9jeFWDoIqm2
         oiaw==
X-Forwarded-Encrypted: i=1; AL+hErFqJr/0D4LTdtCtw9aBDtHqvBAZb4Maaz1b4taEsgaSB7bDA7RrZ1AKZKSFv+EBGX/kI2w8uKnmiBi+bgY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkuk69EEazPNsHOpQ8z1QOmIMonpOyxpHlympLCGqPCFXtBhZ3
	nq3T0Z8QrgrZwhzKCQd0a5xbTW6z2pMBR0dsjuC2d7lcMGJ+v+RrRC2qT8OM+ln8mNo=
X-Gm-Gg: AZFdTZdWEVTkQgxJQUFtscgEPs2BqsxgfuHDy3ojq4i+pFhnqMLZfmsmto58QkncER0
	oKszgwQgcXrEvTyLRwFZElRIEiGR7VVg/V2NFOlQTT0Ft/1hUitfWTYB/EOosTlfT/0SUH88l73
	18hblWiSb9GjJ84B3WmjtaS++jkRJtnJfWfG7G53uA9HV2zIPUOiTMOfyX6wnz7JoqecubyhjO1
	Js0GphtfllRjkLGd0XuAC+0N0PIIFNbdoJ8lqkR2j/nJ0OQdy6HS2vHjiniqsDhDduouVhos4+t
	Eytc2hoofLptWMLYUHIHVHKwO2EHIhWMfznsVBhF+UibYDCEGFvQwdrn6mm4OXkiVXp9zcvpHlF
	Yk+nfMzlgla14QynzWk5fzbvhvck+r366lhsOoPLqqxCdq6EFWypz4AW+n3MeMrlSm50RGzVL5u
	rl1Eul7NZYJG+ZKzCqmYjV9Crw4fs1GKyr9a5e2Csr8kcAdkhRfyZ9xx0ETGRv/QR3DwZ5vqlRo
	XNaHLUeq0Yx012vr+UhLUMSCikRSNSI3Fplj25sl69KiTkE5JRVJT2pYg4q1hTiAn49qge912dZ
	cqWOwRJ490nH7+9o5fw5wUgKd9ideDhcTaI1oeM6rf6AtJ4NQC/1Gu7BdMDElnQvmjBK+qJBIt4
	zauq+/VLf1obyVlhwfF45fno0hfmyjDUV105kEo7uxpsZ1mf7hwx9CTTHXbKUVc1VtDHnLycRBk
	MZZaX7iMgTYlBVnNxOCEBcB8eGHWZbkaBfNhucMYcIIkDcU3i2wT5ap5MZkw1JLhOL3WPgms86Z
	xuXCRPvdfu1xFqTupGeYLQ=
X-Received: by 2002:a05:690c:d20:b0:8b5:5bd5:e772 with SMTP id 00721157ae682-8b660627274mr46997157b3.35.1796704907334;
        Mon, 07 Dec 2026 20:41:47 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660dc3662sm56309697b3.34.2026.12.07.20.41.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:41:46 -0800 (PST)
Date: Mon, 07 Dec 2026 20:41:43 -0800
Message-ID: <a5f77ca8ab6cb3623cc95e18f4164b0b98c9d0d3.1796704776.git.chris@chrisdown.name>
In-Reply-To: <cover.1796704776.git.chris@chrisdown.name>
References: <cover.1796704776.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 1/2] docs: coding-assistants: Let Sphinx number the bug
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

Right now ading or removing a step means renumbering every step after
it. Let's use "#." so that Sphinx numbers the steps instead and we keep
diffs small and relevant.

Signed-off-by: Chris Down <chris@chrisdown.name>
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

