Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595265;
	b=ZsU0I6PZFK6KMR5wfOTtz5RMP3w4vzI2fY8ooggI1/nCoUACpyOUgqB/O/Y9ZvNl8SPK
	 cwq5X+0GoSz6tRRu6NYsd3ytg28XER7EELRKKzfPl99MMiHH2ah+UzSMlUyGbrMx2g6iY
	 hZ7PdsFpRciW1vZm5//9Sxsp/jSd33+P1kGZwLrGdTQJjLD0AhdxEK2bwCTBvob7sI6q7
	 JBUrgfB5uuYdsLiDEVGvBhEgzjLRkAaK9kq2zPZGoVMqQZBmIDjWTi9PXpm1sL7+Wy76e
	 L/bqioAvwQmtq14aNC63RqXnq5FN7IfGg3AJ4EgCxY1E8HIXCh6iHnKf2ylLexJuNjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wao1lDLNbUFd8H98o11hNOXj6BtvvuLII7zQ8aDHCoA=;
	b=BIldk42/ZiLpI9ApuQIbmdm5XCTBL3/CKydvh/L6ZvZE4Dapd0Ozhsjzm6NyKx8RKlV0
	 4ZGjyKd81rxQNManOKqCHX/zgmD8vk4JKFYeD3e3P08xadOklK/zK4IbpNK+HTlSUsbdQ
	 q0qTRJbJlIgI+jDJBBXIJEpyZFQEbagQvESdlETocHhGjnsP3kdBkNBoM6lAuFxMU8OX+
	 EMwR1W82UScwf1zjp/2Ir8VJzwDCoptHkbenxoOiP4dM48ZPRF9FXH3pdCPFZZlsv3imH
	 OL6n9wyl31fxNPbGRNFfiT6W8tWB5VuMctBXLmGuhqWqS43ZCHmGECjoSn9k2+9wGDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=armoriq.io;
	spf=pass smtp.mailfrom=armoriq.io;
	dkim=pass header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="e4qxDVP/";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76039606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76039606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=armoriq.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=armoriq.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=e4qxDVP/
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so2394001eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=armoriq-io.20260707.gappssmtp.com; s=20260707; t=1797595265; x=1798200065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wao1lDLNbUFd8H98o11hNOXj6BtvvuLII7zQ8aDHCoA=;
        b=e4qxDVP/9Aoebma8qEqC2KYLjLIdtIqWDhz8ewrEDAm62BpFuhaMzsv2d/MDTCvsFO
         y8DEMceLi1AauEIbBlwabw+5i/ncCefzq053qw/XNivNpjmwMsWovE4VlP087aPucpxL
         Y3DJbER3w06GaEFFr2usBfeYJ6oMFClZua6EYr/Ca3zEVIb9osreqMqfmf6lFvSzyRB9
         BgrLBouiT+ObBqMGuKqFUFTKZhTwzeAB9kiCvgT0nAbN/+tfgsjOedtEjZI5V6X5uGTM
         Zn5KZxodHgeEIu2AhJKGOEAirsEM+97XyaCSceHsSZFgIz3EB47ZmzMO07c5vNXqnETU
         1NKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595265; x=1798200065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wao1lDLNbUFd8H98o11hNOXj6BtvvuLII7zQ8aDHCoA=;
        b=mBNgjlwTwjtg6lxX/TbZAsDhmThOSD8tcApw/32eMwJ48vdQz8/uFz0yMpKcDMJGyq
         1JL23xtnCRuHAzdmXVlsnfkzE3mYX0tYj1sNdbSVnU62SRpXCnakQoB3ynKg3ET6sOGw
         bfFRYzCTIEziakmHxBWxN1ubzncvYXjYXRwsc5rQJ6ibTYDpXTS/7L/1ahqgrKiG5JgL
         ZrlGT2krMjZ3IJwhGj4moFGDvk+vdToGr6I1iR1QEr7EoDeZh+CzK/fRKJrzgeDGASz9
         l4pWImsAFXYlJqPv/AC/yC8CdiHMFZ68qY3nedklO++CuW9jhI2CloUX4BEq62nST9Us
         4Kcw==
X-Forwarded-Encrypted: i=1; AL+hErGiRezQTFiOrxDSNt4AQ+j7xbaxNQQpDYHr5D7BJ4Nk7zRBMjKiz08LM4M2ra5/EM65W4jIBDLcYs9zh9c=@vger.kernel.org
X-Gm-Message-State: AB4q+uH02U/pBusFH8W+G1sdQUsFrpJZ8rLmxrsqKCarvoRYaju2PW11
	+jIyxZpM4oleM6xcgKOEL+0eE1iOlMAF3ooWNXuvDQNZIMTBH5jE2bDDW8tId6bJoka2
X-Gm-Gg: AZFdTZcjfWfNisnjDwP/CveNMNiijf1HmKI/e7xcl/b6IvuasNXyCpeRLZLNVxnlHAp
	YDmshxtFM94Rw4dYtyBLXAiuSgR16lUalCDRVYcd+C1oG7TFx4Jvw5zOnbYjAUerHCw4DinPNF1
	VD+zZQjuNmZ85vEM1Aq6BjO4WuVIVStX08aj+O+QN9Nzy/DVeSLBO+kxetlDQVGPAuZIDNX6CP8
	fh3IWX2BePD4ckhPiS02p10ylsaopzWQNZzTukvmhBZeH3cgE2ZuorpQVFlr3nqAd/yacqxaUon
	exjyOrJS/wUza9Ui/+C7kto1CFD8iV2G29GyLK2UmNARHQ0yDONZgVJgr4cldLKpCrRhQRVNxxa
	yVPBfKAKNV3AKPw9xG758V1VK4/W0SUaftJ3ruFL+/+JcU3dm7eIyenVJeSynWtPFoJ+m/R+5W5
	mIJPuwGIW6WiA695vhdXI69UVMiFC1Y10idqs6/zWiOUxa4CnlTo8CT3yBpLlGkhsfSUMCW+g8S
	i897sYRD47C0gjZfgxUcCZh2ru1y/nk+EzA7sQw4YlrtZk953A9znDt8MKWQKAubFY0Oce2Ebpo
	cbELqI2lqJSq7zqR5XoCkZPFK0QQizj+ixKsx4d7lRQTup4596iogtjeawEiT9jc4+9GUjuy7C2
	eNikNW1P+xfYfUiFr0Ixtsn7W7tG49xZf3Le77SPrSMB3PGMGaQL62DGD7e7xAP80knM1DQ6mrs
	8m93Gu9HJOcGn/X0K4get/y6xme81Vzb6I+kVrrQG+zFogYwEAv4QNLseo
X-Received: by 2002:a05:7300:80d0:b0:36a:1709:458 with SMTP id 5a478bee46e88-38a7262b5bbmr6787353eec.27.1797595264358;
        Fri, 18 Dec 2026 04:01:04 -0800 (PST)
Received: from localhost.localdomain ([2409:40f4:404a:aad2:c1ea:adf2:e4c7:32ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm26496707eec.2.2026.12.18.04.00.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:01:04 -0800 (PST)
From: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>
To: bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org
Cc: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>,
	"Liam R. Howlett" <liam@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Ben Segall <bsegall@google.com>,
	David Hildenbrand <david@kernel.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Juri Lelli <juri.lelli@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Kees Cook <kees@kernel.org>,
	Ketan Bhardwaj <ketan@armoriq.io>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [RFC PATCH v5 5/6] kernel: add KAP checks for unshare and setns
Date: Fri, 18 Dec 2026 17:29:46 +0530
Message-ID: <20261218115947.11385-6-harisudhan@armoriq.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115947.11385-1-harisudhan@armoriq.io>
References: <20261218115947.11385-1-harisudhan@armoriq.io>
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

Check unshare and setns against the bound task's authority. Neither
has an LSM hook, so they call KAP directly. Every namespace type is
checked, and setns checks the type of the namespace it is given.

Unbound tasks are not checked.

Assisted-by: Claude
Co-developed-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: HARIHARA SUDHAN. R <harisudhan@armoriq.io>
---
 kernel/fork.c    | 4 ++++
 kernel/nsproxy.c | 5 +++++
 2 files changed, 9 insertions(+)

diff --git a/kernel/fork.c b/kernel/fork.c
index eb198c8df..4216a2de3 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -52,6 +52,7 @@
 #include <linux/cpu.h>
 #include <linux/cgroup.h>
 #include <linux/security.h>
+#include <linux/kap.h>
 #include <linux/hugetlb.h>
 #include <linux/seccomp.h>
 #include <linux/swap.h>
@@ -3276,6 +3277,9 @@ int ksys_unshare(unsigned long unshare_flags)
 			 current->fs != current->real_fs);
 
 	err = check_unshare_flags(unshare_flags);
+	if (err)
+		goto bad_unshare_out;
+	err = kap_check_namespace_flags(unshare_flags, "unshare");
 	if (err)
 		goto bad_unshare_out;
 	/*
diff --git a/kernel/nsproxy.c b/kernel/nsproxy.c
index 3fb1595a4..d41d7f5e9 100644
--- a/kernel/nsproxy.c
+++ b/kernel/nsproxy.c
@@ -25,6 +25,7 @@
 #include <linux/proc_ns.h>
 #include <linux/file.h>
 #include <linux/syscalls.h>
+#include <linux/kap.h>
 #include <linux/cgroup.h>
 #include <linux/perf_event.h>
 #include <linux/nstree.h>
@@ -589,6 +590,10 @@ SYSCALL_DEFINE2(setns, int, fd, int, flags)
 	if (err)
 		goto out;
 
+	err = kap_check_namespace_flags(flags, "setns");
+	if (err)
+		goto out;
+
 	err = prepare_nsset(flags, &nsset);
 	if (err)
 		goto out;
-- 
2.43.0

