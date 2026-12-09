Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797591;
	b=EHeyu5i6psGBVMXud3e27OhZaqTqpVq/Y6xpC2KlzPtqO1rsz1AP/+zfbzY6KAADNzDt
	 TCQfIgXoZXWir9p2sxbsHhmo31s0+SwtYp2iAilow12Ul9RHhecOB2SUGl7wbOp0KThaD
	 6mYPsV50F2O6zAuVSsYXwZTuB20aPxtrsKeMqAXVYwPnElPoEYfBTMMcL6k4s9yCpY/3g
	 O2wHN5lf9DXYivhqBp/4vSfXXpRZ6Do/LJWepre5mTx6jdSt8XAjpqEhJ/MeFe/wBXGZs
	 GDtfeo26Rb3heyr0iASZY2RpQY+lpzsE4l9c9p5+kwYzKtT7kmmOsBSZ6NF04sa8O5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=m1kxCdVJcOBiQXzEkCn0Ua1f5Nx2isYqOkSgIlWqfww=;
	b=qaU+/seIwd7G+JHuaxKJSBGKFxHQobhEU7ubfl+1az3w6+1G5QjB47i5FyL3sM1IbfiK
	 JZq2NGivP7Bnq90Va9Z5GN36u+eS0ktwQCOh/I6qiaOPiP6PtpYGkwfmMe60ydv2uZC5o
	 hmDxlJRi5/hJI/xEiMp2ZUJOBOyYSFbP3OJq6WOrNEkVzSXtcV3R0NQzb7iZYSqD4NiSU
	 7tFPjxeuF2/uNWIs5A1Oxws+vmjYzzXlFSbI6rY9eLVlAQXCb87430mER+3KHwvT2VdRP
	 zrZ//NLouwayhrGdAHv6nLN202JgjzsCNYocW+2S07KulvN6XjJD/NGb5heMGulZyAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tRFCk+GV;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D41606A33C
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06D41606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tRFCk+GV
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b5c0d8a835so6728657b3.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 22:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796797590; x=1797402390; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m1kxCdVJcOBiQXzEkCn0Ua1f5Nx2isYqOkSgIlWqfww=;
        b=tRFCk+GVCiVTl4Jl6xgda5DfGx/mZywBj/QLRgYphEpGIzBvXnsWiPtOhL6IjugjCp
         Xu2KeKaM62Cpavx7nsXViFiPnCrk03UaGVHinybmdGkDsX3rTaXTBsWwzCOSwjpp6vBn
         yAWWuVeaCTwqPG9TVTAho0HimDwszSM4L52fo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797590; x=1797402390;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m1kxCdVJcOBiQXzEkCn0Ua1f5Nx2isYqOkSgIlWqfww=;
        b=lyFYIb0yJQZSNnNDhcRQyjXjYYcyDC6qo4HZmfld0EtACrymA5kg0WIERLuxOo6nCp
         3ZVFssbiIKUE2ABYzw1SSpWzc5t31m22tjNnHxSF4aY+L01TQMf8M0AvCnmKk5eBYhzc
         3Y5Hoq62v/j+djxf98BukWUGyP2TpqszyNPuTblXKoJofNihsV9qkw5dJgwLpYpYM8I0
         goy6Yd6Iq9H61xZmjvq3JlAKcvSpHmQlkQy0t72Znw9fOS4JwYdCpFx5PVmAbwohrcZX
         BS3tt9eQA7EL0L/l9ASZjSGrNcEIiugGeBST/8rsvk9saEQ82PsHVVERFRyz3t4Tv3Ez
         SX0Q==
X-Forwarded-Encrypted: i=1; AL+hErHqliNGCGeFbqAfBSQdnEnF1WecphTngfaTZE6g4/uFp0LrqnGFWDoDO39y7a9tGc7uF6hCXGS+VdYv6pg=@vger.kernel.org
X-Gm-Message-State: APuU4Z93pysZMgzxPlp2s+2YpjkAr4cz2JIasgGbDCoDhP4Z4p/Df4lX
	69OX5klkWeYfhPyM3dmJNnkddEs33kUUHOc/w2jlO2c4+7hm+bxvuRB7g/vjaFfRI8U=
X-Gm-Gg: AZFdTZds81fQSRnuP+AMrPf5dCTm1WR85PkzwWligNgzVHJ9EtWXsx0sVF1WQGIMxZ4
	KNKrGRAETtk0m0OVmoONnGm1pwMqgB0NEyO2tqY/Rdeqs2Oa0Ga3BwdufHJiBznWdpJzW6tmMli
	WlA0ECCVyfSJO5ektKyz04qCNvqqmQn7NE7jAS85HdnaWySnS9TWfJcjBjl/ulx4y02xpxTrlKh
	6vOWx9Xf1wmB/vISWIUk0YJTHVrD2spLsHgN4BCfjwMKbASrQ+pmoq1oArN5byTE0GsDCk1NaUA
	pSv+SCvphNZHnZXyWA4PCg1Na+GnjVLMhd06E1RU9xiMru/AXgidURBdc+tYH7EwcJFXfYQGNYK
	6LgldZPCVYmafcq/xQ9jibMW5rgWBsWmsI2r4daZWwApouyIRSBIm+51YCfJhWxIAWjXMdKcjsx
	3i7IQg5oSPcoZjETcTM+L0I/d7ON5DeUtBVsejWojIfMmJgcRQYoNCqAZvql6F0gv1zuy4w9TFJ
	kSPNlZL9mT4zxGIgVh33TfV0lfLN7zY8bPvN9DUd+kDGKLX1oP4ZmWaRmi3pvdPu48oyiiwsjyb
	q/QV3vK4JoqFQ5vsBylN1hSvhyquYNFVmESvQB5luem4tbxUeFXPx+ZxeUS+tGH8L8crf81cXIZ
	SvelEQiRQfGuLZTRdzI6SxBb4lyUN39z7SX/Fv8x3jLSqvtTgz03g1/n0Vj0Wjzdvss9XVoXViq
	Q7sjaTDGpl3+0vVbqq+4MRUdgRFqh9K8CYRDC0R7RIH6jZKWYtQyiANezkEpPrsXkktN/y8Fzt+
	E4RkWZmhoKAIGZeeNU=
X-Received: by 2002:a05:690c:fd0:b0:8b4:da4e:ef09 with SMTP id 00721157ae682-8b7358b3899mr8890067b3.1.1796797589925;
        Tue, 08 Dec 2026 22:26:29 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73664d40esm6000767b3.7.2026.12.08.22.26.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:26:28 -0800 (PST)
Date: Wed, 09 Dec 2026 01:26:25 -0500
Message-ID: <c3f97d489b8f14c88cd9e8bf15b7f85ef9b4406c.1796791543.git.chris@chrisdown.name>
In-Reply-To: <cover.1796791543.git.chris@chrisdown.name>
References: <cover.1796791543.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/2] docs: coding-assistants: Let Sphinx number the bug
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

