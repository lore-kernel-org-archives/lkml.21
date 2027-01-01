Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798827811;
	b=Buoyyqs2DSAUR6UqxEYgqRoEYTibhvm8RKNtV+gkOEArwqdKSw4AtjsCF8ipEG2hK2Hs
	 e1aKdNk2p6jvXOoNr3B+oTVyEGe6jeWAiOv0O+cNLXQ3aad+EWQQBAhInNijU16/NK0sg
	 IYco6S9CIIeyZcU4OeFWzWtWX5+u71B5bpbXQj41TKkaae88T1b2O6KIWBcicRdFAnkI6
	 1XiOFpAA+i67IMCIAktFkQtLy9DawrxWsdhVZYJsteQT0q4PYuZoM3JaJK1JE4uxN7jik
	 vQNYMnlN0G0x7N9B/qu9nVRjDwbQ883GnZu6a6DRgg6JumNfvJEyMMneD/Xd9LUf55A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aPhZwg0c/JiF3P1Q5aQXduCfgRh+ld5lVP9eVVOwTDE=;
	b=Pxdq6THg8fXNH/Bwt8dwTpSa2KTqbGtqLHfzSOPYoeyYWexcqcV2WL0mPF03azW6BHYM
	 FrrNt6Q50X3Ow4dmJA4sLuA9n4kpXhZkkiYl2r47KpdCz/7wFcMIRRvl/vO5bNy8p79Ra
	 zwKKEqFzeKvEz2W+Cm9TMYunvX1ZXmTUW/ZizIT9ZM5Q1XM2k23zJao9jfHYIDRv6voc5
	 BidM11nyeEd2jZppViW5JkFFlyvoZVOPXT5ANymDOSqYL7OFAjJSGuI+9zMLKl/ZyH89c
	 lV61KKFH9SJx3TTUCK/dzX4YbQPexzWz6KQ/tZxuYKKjPRXBylhe/Z3Kfa99NgV6RyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGfNXLi+;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B629A606A685
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 18:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B629A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGfNXLi+
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso6747eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 10:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798827810; x=1799432610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aPhZwg0c/JiF3P1Q5aQXduCfgRh+ld5lVP9eVVOwTDE=;
        b=GGfNXLi+kqoTxvDiNK07unxSWw/B17ikoUpaE5zHJR91Eap1eEh5dTY+CkC4sRoJfd
         WL1gZYuJ5jHdo2r22Ama7cyiXnl+gWkfw/Mzo6IAPcfRJCgrmliEKYny6rLyEQ1Ia2kb
         1xSFpdoX8zNQqeS4iu3E9e+etkFx/L32a5oNW62L1l8J4z4DJcnWAKEts7G3kTg6K2QP
         8DxphOB/wPwDyPmFOyBeLm1sB9otw3h/XNOdiIHRzxGFe0+9N3IlGstdqcquaPHj+Lja
         QiWhWz/9AiQWj7iq+gcHe4yPy3mI64KHaxwscMomo0ZaKyxpwbvH4R4T+HnxcsevKnhz
         3n8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798827810; x=1799432610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aPhZwg0c/JiF3P1Q5aQXduCfgRh+ld5lVP9eVVOwTDE=;
        b=a/ughAnsdSxsoSxauUi6iu/F0iT3RryNhCfIbBkPfh3aUAkoOWpH8KRofGcUzeCeaC
         SGiY7Ljv61BCL0zf+x832yn35lctRzOlJfk6RiAbDyhbaA7EUR2ql66jT5FK0RzFIHe2
         LkYSsQUoNjk5EiNx+osHQP8BPnFDhwjL9A7neehJRUGzWqbMlEoZYpjqosRVl0bAub/r
         MnhjevFSjZouN+hFUHP/8E2Jk2loOVX5VwXHHRroSg/aArC8mYepUu1EH8qio82XDYe3
         JhTLqpric9wpfyaGA211GX0fhUrVHM1PgHrVPBfwUpRrtgKibsPA30yaH7psBh5fJtda
         UyKw==
X-Forwarded-Encrypted: i=1; AL+hErG6YdD/33r2yWWiM8byZmeLI/fnrMdeX5Ul7VPt2hSATfHo5nwM73NX0pfPw8kcndPia9yOC1aZoGsDdpA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGw68LSHqKE5PSQq1fnmF2qIeMxSf3LzU7ZRYoffZ4HRWi18nbI
	efTbFjH6/aCY6iNwwfJuwHxtkf51Tj3y6JLiXSmTCF5MgD7Z/gAaaCyV
X-Gm-Gg: AZFdTZci2KEz5WKCOSCMpGER1QO4gN0aTbncu/DLjeC7VRN8bA+KbvSmRqdqJmDffST
	p4TpNE2ZEN6k/wNhxkiLsbRMNAIOt/+weMQq8F1ps8rjlCNtrkxfncReGqcnTVj/HiCIAgzI1qQ
	7Qay/FwKZuUfCBmxt+2aNdVvjqEJkSZInQPiiOB+rALflRaDPso73zW8VJVhj/c5chH2UQEJNmp
	0p0o9aHm8eIBi5YH+JA0pdZb8UiQ6HRcBjrNLxwpGRmqOwXxSBfk37W0f6yrWUOB2hkpyTyn7qU
	8FaJNuGA45sdFkrc/mzoq5q4rKzELrSPda5Ic2Tye0pQfpKDknVH5lBHiXDZoy6+g9iSmq2vBSB
	cAONR/hbMIQzZHm7slk8WZ1cfIVJlLJAZyjKLmPrms+itYP9zS4UWRKIH1nKWSeDOL9dHd1/ZL9
	TjCVqneNV3So2hHCWBbpF69tC/mwPedkWUNQU4RB4j2dwXWsdyb4ux8yn9avD0KcVBmEC2/cCRW
	GxYlP1elBDLnCfhEmMxc/AHzugHP1UUnwM6UzGcHR5MiVBNY9vmFjJpRIms0hKGRskO4Bkybde+
	ephnok9tWjL56qeYJDsScBvEi9nrMQjKARjZ1+juZLbYaaky0TQ62Dlkrawee5nzSaHaWFvmEbz
	Fd+eMTGCKnTLGy+UxrwJBmuSnyuXsQnJLhwx2nrhICFfEVV5p4GGa8o8uAsYgR/mWmPNHKR7/hJ
	8L+mxrh7Tn7czooA6B54SDtJOQNFjoFLQfuQng5HVyjhTdcWfPRXrgSGHasobTz9UOyslXmhzBO
	N8bHq/H9jddn0+odfSwa+3DrRufXCJuc9+nOu0bzPc=
X-Received: by 2002:a05:7300:50a:b0:38a:65f0:2bc with SMTP id 5a478bee46e88-38b27918350mr49479862eec.30.1798827809647;
        Fri, 01 Jan 2027 10:23:29 -0800 (PST)
Received: from JB-DELL ([70.9.97.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm81895974eec.27.2027.01.01.10.23.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:23:29 -0800 (PST)
From: Ievgen Bondarenko <sactransport2000@gmail.com>
To: Kees Cook <kees@kernel.org>,
	Marco Elver <elver@google.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Will Deacon <will@kernel.org>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Eric Dumazet <edumazet@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-hardening@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] lkdtm: Add tests for corrupted hlists
Date: Fri,  1 Jan 2027 10:22:45 -0800
Message-ID: <20270101182245.1976-4-sactransport2000@gmail.com>
X-Mailer: git-send-email 2.51.2.windows.1
In-Reply-To: <20270101182245.1976-1-sactransport2000@gmail.com>
References: <20270101182245.1976-1-sactransport2000@gmail.com>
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

From: Ievgen Bondarenko <hi@ibondarenko.com>

Add CORRUPT_HLIST_ADD and CORRUPT_HLIST_DEL, which do for hlists what
CORRUPT_LIST_ADD and CORRUPT_LIST_DEL do for struct list_head.

Signed-off-by: Ievgen Bondarenko <hi@ibondarenko.com>
---
 drivers/misc/lkdtm/bugs.c               | 56 +++++++++++++++++++++++++
 tools/testing/selftests/lkdtm/tests.txt |  2 +
 2 files changed, 58 insertions(+)

diff --git a/drivers/misc/lkdtm/bugs.c b/drivers/misc/lkdtm/bugs.c
index 7c799fef8..fd257c6c1 100644
--- a/drivers/misc/lkdtm/bugs.c
+++ b/drivers/misc/lkdtm/bugs.c
@@ -650,6 +650,60 @@ static void lkdtm_CORRUPT_LIST_DEL(void)
 	}
 }
 
+static void lkdtm_CORRUPT_HLIST_ADD(void)
+{
+	HLIST_HEAD(test_head);
+	struct hlist_node good, bad;
+	void *target[2] = { };
+	void *redirection = &target;
+
+	pr_info("attempting good hlist addition\n");
+	hlist_add_head(&good, &test_head);
+
+	pr_info("attempting corrupted hlist addition\n");
+	/*
+	 * hlist_add_head() writes the address of bad.next to
+	 * test_head.first->pprev, here target[1].
+	 */
+	test_head.first = redirection;
+	hlist_add_head(&bad, &test_head);
+
+	if (target[0] == NULL && target[1] == NULL)
+		pr_err("Overwrite did not happen, but no BUG?!\n");
+	else {
+		pr_err("hlist_add_head() corruption not detected!\n");
+		pr_expected_config(CONFIG_LIST_HARDENED);
+	}
+}
+
+static void lkdtm_CORRUPT_HLIST_DEL(void)
+{
+	HLIST_HEAD(test_head);
+	struct hlist_node first, second;
+	void *target[2] = { };
+	void *redirection = &target;
+
+	hlist_add_head(&second, &test_head);
+	hlist_add_head(&first, &test_head);
+
+	pr_info("attempting good hlist removal\n");
+	hlist_del(&first);
+
+	pr_info("attempting corrupted hlist removal\n");
+	hlist_add_head(&first, &test_head);
+
+	/* hlist_del() writes the address of "second" to *first.pprev. */
+	first.pprev = redirection;
+	hlist_del(&first);
+
+	if (target[0] == NULL && target[1] == NULL)
+		pr_err("Overwrite did not happen, but no BUG?!\n");
+	else {
+		pr_err("hlist_del() corruption not detected!\n");
+		pr_expected_config(CONFIG_LIST_HARDENED);
+	}
+}
+
 /* Test that VMAP_STACK is actually allocating with a leading guard page */
 static void lkdtm_STACK_GUARD_PAGE_LEADING(void)
 {
@@ -904,6 +958,8 @@ static struct crashtype crashtypes[] = {
 	CRASHTYPE(PTR_BOUNDS),
 	CRASHTYPE(CORRUPT_LIST_ADD),
 	CRASHTYPE(CORRUPT_LIST_DEL),
+	CRASHTYPE(CORRUPT_HLIST_ADD),
+	CRASHTYPE(CORRUPT_HLIST_DEL),
 	CRASHTYPE(STACK_GUARD_PAGE_LEADING),
 	CRASHTYPE(STACK_GUARD_PAGE_TRAILING),
 	CRASHTYPE(UNSET_SMEP),
diff --git a/tools/testing/selftests/lkdtm/tests.txt b/tools/testing/selftests/lkdtm/tests.txt
index bec57a029..f86eb4346 100644
--- a/tools/testing/selftests/lkdtm/tests.txt
+++ b/tools/testing/selftests/lkdtm/tests.txt
@@ -15,6 +15,8 @@ FAM_BOUNDS call trace:|UBSAN: array-index-out-of-bounds
 PTR_BOUNDS call trace:|UBSAN: array-index-out-of-bounds
 CORRUPT_LIST_ADD list_add corruption
 CORRUPT_LIST_DEL list_del corruption
+CORRUPT_HLIST_ADD hlist_add corruption
+CORRUPT_HLIST_DEL hlist_del corruption
 STACK_GUARD_PAGE_LEADING
 STACK_GUARD_PAGE_TRAILING
 REPORT_STACK_CANARY repeat:2 ok: stack canaries differ
-- 
2.43.0

