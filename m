Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327935;
	b=eHHO07/N0Cdy6BZ4A+3a+YrSPPT8rgUzo/baEfZ9SUiOE+l2b7HNVy/39FF97vSAq5LB
	 fy5pm2G1v4UN8imG6yq9Kywyo+PO+T9HohjPk3zwzT8m5Q6DE6jJKpAD1DXGDo08YARr3
	 GRKE6VJcK//eoIBmhoWoxvptJDQQma1hsqU9Ddf+BK3J7+PI/cvlwt2z0I41FTiYb07Mx
	 jQze6FGMXB2ZMxI4mui8In2liroN2gY0oy7HoT2d11p4pDd4o8x+nGgzeKEQYg1GJA4qJ
	 XUL4f+4R/CGA5MxluCLowdZYBAvi/pAaTK8qYjfCuD3DAYJd5NL57M9RDrxzTHVBTDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gnmwHE2ZWBwIb85EQs0PZU5YJw4CgGJMIxN6hRbWkqk=;
	b=KAaqqcozn5jSN5guJLK8cxNbk8kEXh2c3YaGHWT1KWSW4GEtbmPJjQHqBNQCnkcamBCK
	 M06bf8mY7gM3FDhIyA7AAt7nMAC0+S05FpAzEajmRaVZ3OQZsX/MjOXiK2Ok31ZoLoMIR
	 iQ5ysOomJ6g3RwIRgVFfwGFH2Y4hm2pFW5u6Ql6LdlGFtC0YdhnEpRfHKtFqRtFCKAP89
	 tWHsc+wBLKsji/8shY8a1RbO7pyOg1Q/FEfZB+HQPwSviYFCT+KkV3VxDE0SqJlVQtZ8J
	 Bf4NGhsK81NatQ1ejCyYGLm9lHtH6+eaAdEnCg6UyokfwhQqUBFyPLnpPC6605BQzlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XoGthnHJ;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 335D1606A335
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 335D1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XoGthnHJ
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b59dfe466bso289246c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796327934; x=1796932734; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gnmwHE2ZWBwIb85EQs0PZU5YJw4CgGJMIxN6hRbWkqk=;
        b=XoGthnHJ2T3pThZuqR5EUpxKPXKDLVQ3+voWZF51JdC8xFJWUMzfR+61t3L+ETu+M4
         ek9QZJToRH1ZYYiQ6S7hmS8LYT94Ja561w+qjbt6mvEvCwCNfWLuCNzIPMw/hySfs/hf
         FShvgb69J0OtB/fzPwqUxyOw57wFv7TKycv1iNeQShI/N/lxtRuauejoRo2izfyb0W0X
         9bxHUTdpBw2eCNSdWFd0R6bQgcVDh5hcFN8QlqUPzvBsS47QLHECb9M7Bfymiey0zXD7
         FPPu3EJJUK+ptEwJ2HfgjstLfGMYv93gjxwJE0YZoqP8YVRiAt+sJ5poLDGNJRD9IxQt
         I93w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327934; x=1796932734;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gnmwHE2ZWBwIb85EQs0PZU5YJw4CgGJMIxN6hRbWkqk=;
        b=21wyXYM+TKmKu2Y+/dk+mrbryeg8+hBrMnYIw8HRIfjaxY2T2vYq/5b3aDM6iOUECQ
         irMK5O7KElHBTHFrvdO226jBJaDJV5Yn8Su1lmlqpZ0wkV04fAVGnGb9gKFxH75LzEU/
         iY0yjeWW02uNBXSEWrb1wCq7OPK2lgOROc/sOrf7ZW9E+MPkbUFA6+N83DHvSlW6dueu
         fN54R8VTELYX5aZxHxWq+xqyAkK3Kc4mLofRZFPaySBiqi8mtM+YG7upAg/dK6WC+/5X
         kj2rF9aOOMm3cz8zJaNPWj9i0IIaG4etyPqe8cH0COTAdC8aIh/LQWfpv0lyae6eb3M9
         Wp5A==
X-Forwarded-Encrypted: i=1; AL+hErE6dsbtRTjgIcSLDQE64xl4GLEajwmyXxiiKuSw/yxW0Qxe9JVVvvJYfqpIDyhcXcAiqG2qh+hKfKrQMvk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zDUO0RkReKz5chJnomyHCvqVFVa4Dzm2EzRUKNqxGWm8s5ULD
	dwq5Tp8N3e5E37EH6ATabxJXPVFEi1a5oQBv1h0WjtNvZI88xGuCsZrv
X-Gm-Gg: AZFdTZdXA/14s4yU/oFKrH7iINjE4TEMpao+UZ05v3qk+e8U87OvkmugsEI4wHZMoKO
	svBcI4SMLdJF2qbAyZ7v7ErDYR652idl9k305a/V/wYXf8M+TkJcOY/zYQM8a7b5NG9ZSYJez50
	0MjY74IesN8btdh12IY4wXRpaVf3m+0WgqPNwj+etdbDkUhMD8mooYAsIb2bABndnioorWH+yyZ
	qFTDwprYkjcu9uj4xyU1WL4TWCFf8nB4u49TeHMBNtuERCQ8Y+fZ3PT9Ch0kPp0pQr8shNxiwem
	uSDUFBWVk7f6bqcAv23/JmJoMqtwY2toOz0v1rUG5aRWU9m+Mf8q916XnfUUz4rdAEiRDXeh0w7
	eayLtwtjoZZyCo9Agbuqmf0pKtjSMcVAZ7wjhxTOkrPC24n6Xo9rmnUxPQp8Kpe25gdAuQZpOin
	A1s64iqugzfkExQFMiTMR3+sdhM6v8UdsXTYBTVyC31pZAoFTP5UNxxUvYwKhRrjL4TPXmE3AKs
	Ft5X6i22P3udK7fxPpvzuBFR3C4Y8G1SqBUvMpN3klJat0U+SbcY1vC76k8KrLQPgaf0WFAXdn0
	bCSc8CN9SQ1aWWz+ERQs9eaXsYhoBTWAdDo6+sjBxPP57MFswDJxHbp2FANHYAuZxw==
X-Received: by 2002:a05:701b:2815:b0:1b5:22d1:1eb5 with SMTP id a92af1059eb24-1b55693615emr44330967c88.37.1796327934157;
        Thu, 03 Dec 2026 11:58:54 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm327613c88.9.2026.12.03.11.58.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:53 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Waiman Long <longman@redhat.com>,
	Ridong Chen <ridong.chen@linux.dev>,
	Tejun Heo <tj@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] selftests/cgroup: Test partition switches after a sibling releases CPUs
Date: Thu,  3 Dec 2026 19:58:43 +0000
Message-ID: <20261203195843.187930-3-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203195843.187930-1-hang.zhengyang1010@gmail.com>
References: <20261203195843.187930-1-hang.zhengyang1010@gmail.com>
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

Add two cases each to TEST_MATRIX and REMOTE_TEST_MATRIX. A sibling
releases its exclusive CPUs 3-4, then a partition with cpuset.cpus 2-5
is switched from root to isolated or back. It should take CPUs 3-4 from
its parent, which leaves CPU 1 to the member cpusets next to it.

Without the previous patch, the parent keeps CPUs 3-4 and the new cases
fail.

Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 tools/testing/selftests/cgroup/test_cpuset_prs.sh | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_cpuset_prs.sh b/tools/testing/selftests/cgroup/test_cpuset_prs.sh
index 1397ec428c46..fb3d1440d1e8 100755
--- a/tools/testing/selftests/cgroup/test_cpuset_prs.sh
+++ b/tools/testing/selftests/cgroup/test_cpuset_prs.sh
@@ -440,6 +440,11 @@ TEST_MATRIX=(
 	" CX2-3:P1    .     .     C3  T:O2=0:O3=0:X  .     .      X3   0 XA1:|XB1:3 A1:P-1"
 	" CX2-3:P1   X3     .     C3  T:O2=0:O3=0:X  .     .      X3   0 XA1:|XA2:|XB1:3 A1:P-1"
 
+	# Switching a partition between root and isolated after a sibling
+	# released its exclusive CPUs takes those CPUs from the parent.
+	" C1-4:X3-4   .     .   C2-5:P1    X      .      .      P2   0 A1:1|B1:2-5 B1:P2 2-5"
+	" C1-4:X3-4   .     .   C2-5:P2    X      .      .      P1   0 A1:1|B1:2-5 B1:P1 ."
+
 	# A child cannot recover until its exclusive CPUs are available again.
 	" CX1-4:P1 CX3-4:P1 .     .     X1-2     .      .      .     0 A1:1-2|A2:1-2|XA2: A1:P1|A2:P-1"
 	" CX1-4:P1 CX3-4:P1 .     .  X1-2:X1-4   .      .      .     0 A1:1-2|A2:3-4|XA2:3-4 A1:P1|A2:P1"
@@ -712,6 +717,15 @@ REMOTE_TEST_MATRIX=(
 	"  CX2-3:T  .   C2-3:X2:P1  .       .       .  \
 	      .      .     X2-3    .       .       .     p1:1,4-7|c11:2-3 \
 							 p1:P0|c11:P1"
+	# Switching a remote partition between root and isolated after a
+	# sibling released its exclusive CPUs takes those CPUs from the top
+	# cpuset.
+	"  CX1-5     .    X3-4   C2-5:P1   .       .  \
+	      .      .     X       P2      .       .     p1:1|c11:1|c12:2-5 \
+							 p1:P0|c11:P0|c12:P2 2-5"
+	"  CX1-5     .    X3-4   C2-5:P2   .       .  \
+	      .      .     X       P1      .       .     p1:1|c11:1|c12:2-5 \
+							 p1:P0|c11:P0|c12:P1 ."
 )
 
 #
-- 
2.53.0

