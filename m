Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795930710;
	b=IwoT80CjwgRUvzWaUL4jEXVaUr4MRCt+7IgXAwXVVk3XFQdfBhGiorFvR+1id2kRWtvP
	 Gvf4OHTP9weVe0oTmSFF8bufJzvdG6VkUZA/BeFaj1rncqRtpOOL4HWeuI7CLQU8Mrte7
	 coIzc0nJj1WwVvgS5/TQBsKqVRBfskN6ADeCyslxmJpYbwToREUJ1wilxTD21dre5elI+
	 PkLOH9QTByN5het4TJfOxS85Auk4Mfi8QCSr5Yxfnd18SFgIOlKI1qgowFcgicz8GnLS0
	 Zg+4UpxxPtPGDjdXEp698/rcpwYJwh+R4sXs6Q7Iyolrj5fGiikymsMzgJosdYQD8VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795930710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Z5LKTqrYh/bLzbhRVC2mr37W3RkSlNEYf8AK6UBVIRg=;
	b=qCAjnzQMOgdhStlCIF0e6MO+iHqNy+sT4NltUnKUfutPE2LN0xBam8Cq7+LA+rSXS2Rs
	 FkkTaBXz0v1oYQ6JFSCTeiDgyB3W718bRTpU930EuZy7iR6LfvvH3SMXEZexxQgdKL29W
	 a2zxw9Dyp4htPbtkOqOcIsKSAidLfk+OA8/4oFs189ztjcx4wGlad9oruLi0FoTBRENe9
	 DQNhq8jY3EK4flUP5gFnPBg/PMnVHpVC9uAMjkjxt47cm0biiDfON/kJeuS3kh5spk2Ho
	 91KQwFPPmU8UW3jQBh2TRiAFTLaWuWlCxH3d0XbrCFSk+Z4Jq1I4BFJoL+Bor8WaaWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Hr0nNEgT;
	arc=none smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA0DB606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:38:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA0DB606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Hr0nNEgT
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-677d35fd1d2so9480553d50.1
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 21:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795930709; x=1796535509; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z5LKTqrYh/bLzbhRVC2mr37W3RkSlNEYf8AK6UBVIRg=;
        b=Hr0nNEgTx50x8dL8ESoE4vJLY+psFieYCebiQxDdTLXfAlauxZ/0qErPicoKbW2KgX
         XBOkVUoVS/EdEjW1XOJ6bBxqII+RUD99G+1V9sXKiaPjG1j9q+GqhMcZvtmLQQzZQ0mf
         /RIKWuxRlmTeJEmzvUG0zBpGBtquDhPPnRXBw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795930709; x=1796535509;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z5LKTqrYh/bLzbhRVC2mr37W3RkSlNEYf8AK6UBVIRg=;
        b=mUuQnrXLSY5/8wSwYxCsknc61hjOaeMO+RnNQorbhgJbHJuuz1zvT5mwYvXrmCrVIc
         sNc+iHxcCYKNdKLIJrO+fb7020H6ggwHQcL/0uc0M/bCq3X2jhb2zxm0YDwA4HLWcQAD
         h1QZZ933v5gr5sSOkkhD+Xbdwsckzpe/nMZpRKXyosLqx3Kcd4CIYgrHgR3pjwgQmRVE
         Z4NVnFHKUT/OIh5qGn7FZa2ilVkOXUwpp86nXGZk1MHnHy82skq2HNTHdPPUM69iaJ/a
         igW1sule0G5tXp2EThE/v57LnqFsXTm74XAO5jBSwUWVGyCvBRkKtWt0lWXoP6aBNlfX
         ebwA==
X-Forwarded-Encrypted: i=1; AL+hErEctU3IBpC9rNPRTtC5cBacWHP8MO/9jyS9NAihycA/Yn3KwCeeZk4MmBKvUJqANIyQDQdzRw63FdzEEuE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4x2fkD4dJVR3iJtnHtsW4dBnHrysJYxeAbFW+Crm+MtNg8Nrb
	B4gJn5/HDLi9yRlkeRWVXj9EJbPY2TLdpF/c80+9K1SB/TFPEPwcILnqK3PKidD9fl0=
X-Gm-Gg: AZFdTZeT9KoQUKpI+NH2BCjoTspat/7vhce05xgi3dP3xyPwautekk3SHCreAOXOiXD
	9gRprMHt2P516zViwj973lmN76tSKayn6JaMOH0p9BGFMZBfxsbXxTI1d7PjVEeWTwgUewnIzX8
	kdnbkbmFhhvkh8qix5qRMsIk+v8ImQ5311l2z7HVYSUEEBq/VndY59l2gMXSLYCHwQtO7MEa1ir
	BhMCKipQAwWYE97Emm/P62s0+fYKtsW+1GiVIwRBOjXPlk9G1t+YS+rR52PrRyvnn+R59bqKpty
	L02k47ohck8fMzhBrzcx/NCtCETWGT+sefya/MD0x2qGvTKNGE4ejKgRoM+zsbWA3jao/eOJse9
	h48F8FmE6DI6UmEVRKZCEjPGg/O1TFny4dpnBsrydkR5Fw8l3IomTCAK370AlFCtsQesP6EuxSR
	hNySLDPGZxuTQgG6wVp8oC3Oug4L1c5S3p7V/oZyRywPy7Fnq72yrV3/WaMbAWL0UCDFDTLjhTd
	LvaSfXDGKvqslB7cu1j5HnK2GBro3oHfx1HE1Q3f6Sj8hJHL8lVx6U/I5z8/7c0ljw2VUiYDKyr
	+uCnx8XYDl1d/a6l4KoIEt6cLY3zP4+AVkNOdO6PHIkbYEcjQEFewORI+8rMfugNtRLwGP/Rv9V
	ury+J4GKR8vuTMc+74UN9K7oVzVFZGyVfGieYKvEPGWSr7SnIT5U9PTVXX+J/2TBXVTINP7gOXV
	Zj4q//q+98WbL7vGcfDqAlXrfVifzRYeckENqR9dhYvOdmrS18HGaQBl2beYbkP9rYxuoyKUCcR
	535JGE24OSXPd4UUAg7CQM=
X-Received: by 2002:a05:690e:1248:b0:67d:b995:a5c3 with SMTP id 956f58d0204a3-67df44b55admr11563028d50.70.1795930708932;
        Sat, 28 Nov 2026 21:38:28 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df31fa545sm13560645d50.2.2026.11.28.21.38.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:38:27 -0800 (PST)
Date: Sat, 28 Nov 2026 21:38:25 -0800
Message-ID: <0543b8377d56713b74126cb9d4916e0a19f272b5.1795930577.git.chris@chrisdown.name>
In-Reply-To: <cover.1795930577.git.chris@chrisdown.name>
References: <cover.1795930577.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/3] sched/debug: Mark a truncated group path at the start
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Serge Hallyn <serge.hallyn@ubuntu.com>,
    Ingo Molnar <mingo@redhat.com>,
    Peter Zijlstra <peterz@infradead.org>,
    Juri Lelli <juri.lelli@redhat.com>,
    Vincent Guittot <vincent.guittot@linaro.org>,
    Dietmar Eggemann <dietmar.eggemann@arm.com>,
    Steven Rostedt <rostedt@goodmis.org>,
    Ben Segall <bsegall@google.com>,
    Mel Gorman <mgorman@suse.de>,
    Valentin Schneider <vschneid@redhat.com>,
    K Prateek Nayak <kprateek.nayak@amd.com>,
    Yonghong Song <yonghong.song@linux.dev>,
    Alexei Starovoitov <ast@kernel.org>,
    Daniel Borkmann <daniel@iogearbox.net>,
    Andrii Nakryiko <andrii@kernel.org>,
    Eduard Zingerman <eddyz87@gmail.com>,
    Kumar Kartikeya Dwivedi <memxor@gmail.com>,
    driver-core@lists.linux.dev,
    cgroups@vger.kernel.org,
    bpf@vger.kernel.org,
    linux-kernel@vger.kernel.org,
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

When another reader holds sched_debug_lock,
SEQ_printf_task_group_path() builds the group path in a 128 byte buffer
on the stack, and writes "..." over the end of it in case the path
filled it. Since the previous commit, cgroup_path() keeps the end of a
path, so a long path now prints as its last 124 bytes followed by "...",
which suggests the end was cut off when it was the start.

Let's have task_group_path() put the "..." at the start when
cgroup_path() returns -E2BIG, and drop the suffix.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/sched/debug.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/kernel/sched/debug.c b/kernel/sched/debug.c
index e6a3b516c703..b5ed9eeecd49 100644
--- a/kernel/sched/debug.c
+++ b/kernel/sched/debug.c
@@ -935,15 +935,15 @@ static void task_group_path(struct task_group *tg, char *path, int plen)
 	if (autogroup_path(tg, path, plen))
 		return;
 
-	cgroup_path(tg->css.cgroup, path, plen);
+	/* An overlong path keeps its end, so mark the start as cut off. */
+	if (cgroup_path(tg->css.cgroup, path, plen) == -E2BIG)
+		memcpy(path, "...", 3);
 }
 
 /*
  * Only 1 SEQ_printf_task_group_path() caller can use the full length
  * group_path[] for cgroup path. Other simultaneous callers will have
- * to use a shorter stack buffer. A "..." suffix is appended at the end
- * of the stack buffer so that it will show up in case the output length
- * matches the given buffer size to indicate possible path name truncation.
+ * to use a shorter stack buffer.
  */
 #define SEQ_printf_task_group_path(m, tg, fmt...)			\
 {									\
@@ -953,9 +953,7 @@ static void task_group_path(struct task_group *tg, char *path, int plen)
 		spin_unlock(&sched_debug_lock);				\
 	} else {							\
 		char buf[128];						\
-		char *bufend = buf + sizeof(buf) - 3;			\
-		task_group_path(tg, buf, bufend - buf);			\
-		strcpy(bufend - 1, "...");				\
+		task_group_path(tg, buf, sizeof(buf));			\
 		SEQ_printf(m, fmt, buf);				\
 	}								\
 }
-- 
2.56.1

