Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798333443;
	b=Y+Cql6W6kBP2b49TNNNpNmrAtf3sm7qWN0OPLOVtjgfcUj6LCPAAGTn56h9N996xaR2Y
	 jiEEhoYezoJSK3+g21v6FK3yGekhiolgHJr6DwaUZSUbnU4QIEgRBE4qoOUZSSg1jCXIk
	 L0xKS7ypLnIiBOv1Pbku4I7xaRfm5iimx0nA5o0lef/ZNCDgwP3L+iqNQsceSdYCr2cmW
	 CxVsp51flT1Az1KAMhoOfNIwU9qHmZgm79HMZXwI+/9CsNouNERA7UHIjIa09xgRYcpVi
	 uC25AZwXUPnV7LAaQ7u59AtYLkHfsqr8nHHwJP27av0vjTlFZhi1lJnnEC6ShVLydgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798333443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nI1mkiwTC2qOKP6mfbatW/Nuw8vTTeQUDiDaJb36gF4=;
	b=5ihS5B+kMZ4RBZVUvaUeU9zT7BbsCo30wTRl7vKf+wKwHDD2u54Y8b9ZL8Gyh5eBTOyz
	 yJnAIA6P1WWbLXg1bhEl4C2BDRTsKBIgoLHkAgHyO2Mvf1a5i2oT4t3VaK+ezhGZf0fCK
	 rQnWJZ5BI8dgWYwXJt0GCqRHs82e4QSgsETWbJDqMrE1TitjwjJrc+rQNBiM7ZHFoxW5P
	 Tacp/1C0brmndxvY3ROzy7cFONp1/v3A3gnpFFkCv+ZiHTCN0OdbcvQbvm7QEXbstl8P2
	 r+H/FbKE14/7NQj4wethDX1sLsA7eLGbqVBx1spW4HzbZzH3fj7hMopjMX2OmU+3YRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Y/j0i9Q5";
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31EFD606A337
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 01:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31EFD606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y/j0i9Q5
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1aefd1bf74aso4144566c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 17:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798333442; x=1798938242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nI1mkiwTC2qOKP6mfbatW/Nuw8vTTeQUDiDaJb36gF4=;
        b=Y/j0i9Q51CoFT6FVgqXr+hTGT/3U+LPVQoL5foY1b5B3cvdN0nTAvA6+a1hh+0Z4Wt
         ZVzy3KWMkS5O/51ZQhGdqoFRkR0/5IUcCiQ9FeY8/83qclysbJF/8mLP4R9GFlElBmDP
         oRDGr3/PjMZT3kWo5grVy8C58KLoh5KXG51GWyLPey2DHnAC1V2Az72kKWFkrGRvVGgj
         2AiCyBXRwppXNVcYuu8z527AFyqsVCkkhL9T1E6GHyYcpPO2QLLyNCDAYyHonm4UgBLI
         h3ihQWAromWo5hKPDSwx3E/5uO9Se5D8OOegT7trvoBAbgQJfqUwdeLZ+QirU5l7eLSd
         l03w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798333442; x=1798938242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nI1mkiwTC2qOKP6mfbatW/Nuw8vTTeQUDiDaJb36gF4=;
        b=JnKPfBFk1kBsut5Q4VfpJ1EtnQdKbCbVlnDbcKlg79ucJ6wELodQJF3sUSREraVO2H
         mHtM5wwTAehgh5blQ1uTK6l4zZ5bWINuvv4wv6FXRKJtYEoHmPbhrbWuYoh4yVdwD+E7
         56YObV4ww8w8Nr+Cnym05teEK2+YiuwjGKju9/NO7XZXlQ8oZDEOgJqwccewPWaShjav
         TV+jTSr55FHfaMcR2O7JmOLJRL8gvjryjoO036BE1sLDCZnkvKIP+OV3sy/8/hz0+MSo
         0miOvL0Mauz7Oy9zi9U+db5mlN+J/avLLg5y0WC9rIX4zbEefBD4Vtw7DVgnMvM8khZO
         AQbg==
X-Forwarded-Encrypted: i=1; AL+hErHmSssNc/SzevSns+21yk39Nz7AUSeZaWcafcFfGDuCD7/ZsmSmNw7mTzE67c4CtzxUebgU3LmiHvZzKMk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoZ3ozBv+E2vgFrQTjmudK8RNaXJAwfNxIGJuXmF+dzOybSlEd
	6uyp1/0C+D0wEGvpuqSH5mBwchZ+y80vGQYaW8EXEHFZ5IuHpsECu+TBFVzSY+OZ0yw=
X-Gm-Gg: AZFdTZcgKurVy1knhVEQ6sjj8VLc5Sd17hw84J+GerC2ngA5Sama201O5M71p8aY17t
	nKFPV6qxKfhndB52jBdMFz8DSHFDwapDucpTXLtL8ufmNblfsXgSA8srii40AeR9pwdf/+dQyLr
	oqqz38pYDLIcUhW55qUYYPgt3wMh9zKbbPPVrBcR21KIwJPZSry5c6b/oYBuXyqr+fYlDk5txAi
	C6vcxsVEz7lsYghM6k0FAN/B93LDF60610TCNnjjBQZXgDHREtIP0o4YuWT3SdB/apT4BKi/Vyo
	jiemw10SnMgWx7RLveOUQ0PIFDRDOrSDeGM9YSV+jevNf8J4WXXdsPyhIWK5CDYAsEf2TlLxDmi
	UCphTei7nCNbCME100SXsgCyEw90mXON0bBHXn0VXUPG2xx32A8b70KAaIvB04Bl97z/NKVZltv
	ILWxL7LL5asrg4D2hzphbw/mPTfPpsTqCCzcVXgFARHO2WNRQEU97X6bQG6IG1Pih1GtAMn3Mr2
	7g24niG08N5tN6dP1qS9Mg8WEUEELMW1j3j0o/p8O1CxLst3rXDL1ndISprM/xBkROfi1NjTKRA
	C/Txu95htn0T08Wqt4JFFygxUueqxZcAdGifDazn0fDJmqWuFQ+MmMdrn7wCt9dUIBpY0ePFfXm
	Dq8Xei3DKyhltOBzb1tDR4IwR+d5g3Q/PVMJV
X-Received: by 2002:a05:7022:296:10b0:1b7:ab79:3321 with SMTP id a92af1059eb24-1c8b6996b99mr16722011c88.9.1798333442329;
        Sat, 26 Dec 2026 17:04:02 -0800 (PST)
Received: from MacBookAir.net ([2603:8000:bb00:6468:295c:251:151c:e556])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm77334295c88.8.2026.12.26.17.04.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 17:04:02 -0800 (PST)
From: Mahdi Alizadeh <alizademhdi@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>,
	Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>
Cc: Justin Suess <utilityemal77@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Josh Don <joshdon@google.com>,
	Barret Rhoden <brho@google.com>,
	Hao Luo <haoluo@google.com>,
	Tao Cui <cui.tao@linux.dev>,
	sched-ext@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] tools/sched_ext: scx_flatcg: Document the sync wakeup stall
Date: Sat, 26 Dec 2026 17:03:56 -0800
Message-ID: <20261227010357.231-2-alizademhdi@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261227010357.231-1-alizademhdi@gmail.com>
References: <20261227010357.231-1-alizademhdi@gmail.com>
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

On an SCX_WAKE_SYNC wakeup, scx_bpf_select_cpu_dfl() can return the
waker's CPU with @is_idle set while the waker is still running there,
and fcg_select_cpu() then inserts the wakee into that CPU's local DSQ.
Two tasks that wake each other through a pipe can keep the local DSQ
occupied, so the CPU doesn't call ops.dispatch(), and a task in
FALLBACK_DSQ or a cgroup's DSQ that may only run on that CPU waits. On
Linux 7.3, a thread pinned to such a CPU and sleeping 1 ms in a loop was
up to 0.57 s late.

flatcg is an example scheduler and is meant to show sync wakeups, so
keep the behavior, as for scx_simple and scx_sdt, and describe the
limitation next to the local insert.

Signed-off-by: Mahdi Alizadeh <alizademhdi@gmail.com>
---
 tools/sched_ext/scx_flatcg.bpf.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tools/sched_ext/scx_flatcg.bpf.c b/tools/sched_ext/scx_flatcg.bpf.c
index 1d168d4..9849306 100644
--- a/tools/sched_ext/scx_flatcg.bpf.c
+++ b/tools/sched_ext/scx_flatcg.bpf.c
@@ -327,6 +327,13 @@ s32 BPF_STRUCT_OPS(fcg_select_cpu, struct task_struct *p, s32 prev_cpu, u64 wake
 	 * If select_cpu_dfl() is recommending local enqueue, the target CPU is
 	 * idle. Follow it and charge the cgroup later in fcg_stopping() after
 	 * the fact.
+	 *
+	 * On an SCX_WAKE_SYNC wakeup, the target can also be the waker's CPU
+	 * while the waker is still running there. Two tasks waking each other
+	 * can then keep that CPU's local DSQ occupied, so that the CPU doesn't
+	 * call ops.dispatch(), and a task in FALLBACK_DSQ or a cgroup's DSQ
+	 * that may only run on that CPU can wait for a long time. A real
+	 * scheduler that does sync wakeups needs to keep track of such tasks.
 	 */
 	if (is_idle) {
 		set_bypassed_at(p, taskc);
