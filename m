Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972802;
	b=rGzVk1ehYWxceZvQI9hP6wCTivyqXFZesYgMSUvHTm47tb5vtjuWSesKXW69degMD/2R
	 oZdOPwVf+pK78EXGiBf8U64FYTA8bcooIkoHBuQv84oYzU0ApYInrw5RFpz/rY/Hf9FsL
	 zfXuvTuv+SaG7nWZ5RmL2hjRfzRFp7BSSnGeCxj0VakEWnNd4TCo9GU5IAgG3VJrBrKk4
	 yaG1LQ9HVScK+S/HlxemwOPAsyUYImfLG3DGCVoCjiN/jLjRP73B5jwwmy2lFQd5/qgnF
	 jjhEwf9K/+kAzalYG36P3v6I0SeU4zKaSV0fmiIfdvHfUkqgSKIwkClKYOyj6CbDuTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t4a6wGnvoXMPfqua5Oc+lj+bYZ5LD2yr+3DoyLcciK0=;
	b=YZYtAVNf8zJOxpuRpwQ8hiRCBIQUkPWRslZIyLTe+WpvTlotUTfzJC26GTZ2SCwgf/mH
	 AVHW1PXF8P+GocEx3l2Xt5n9X6a2r/qX5p/oV9zSHqufstsCEycFeUDHXBGGjiHvc+j/w
	 iBTyMXv+sJ5mdpSv6JWolLKiCsNgJO5Emdp6X1kWZFMXGRMDSEKPBwg1/HCZVWWEWt+i3
	 aYJWLEQCvukEA//xfFthQGCvounVizoe2VTRllY/Hd0IXfQnF908v1SsFs8TJivQmYZv3
	 R/pZB0K2nNt665iC+KK8XEJTx9XK8bjAsToh3TykiS59J1kp4Mh5CNUZAGee9P+4c5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XuvHPc3o;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7168606A697
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:53:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7168606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XuvHPc3o
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3282db206d3so2454229eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797972801; x=1798577601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t4a6wGnvoXMPfqua5Oc+lj+bYZ5LD2yr+3DoyLcciK0=;
        b=XuvHPc3oyEXyPxXX+37UkSxbw7uPPF1+2LHwO/j1bc3FqkVAat51CUdyvs/1uo1uaC
         lJY/MnyHTRWX9usbWA7gB/b6kupoZG1/P5bL7ZrQbZk65xpHbPjANNvY6FCKD5ynAR2U
         yZRz/5WBU+VIWw6PJ/AvmpPfBNyjAXNfQr69hnMbYeMJ19Rn/77eTFMLXgYRjEzLO/nZ
         dEPuW+ukc1ENimrl1hJQqxheZ2xKoVLBPuQQiSDkZa5PttTDsUX2HCXmRYgvh+1HYVbY
         g8+ZzRADtevxQRJY4r3CBbJ6LKPH0DnasT/pw6W/J2Zmi4GiBk3SsKa+vwDMTEnh/rPe
         fiKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972801; x=1798577601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t4a6wGnvoXMPfqua5Oc+lj+bYZ5LD2yr+3DoyLcciK0=;
        b=tF2lT3ha5UGzr+t0AeD/GBvbI5HKkvNf3iXcd6VRZz+xws6TJrDPUfKBZ8v8/PgLOb
         XKWNIV5Ukj19mtO7YMBNP9/GxMTJj7v2AlxYLFctTfll0r85VntLroM5pKBOcbcp7wHd
         SwGEfrvJdu4q2MneXCJr9QBQi0XeHF72GzSbbT73W5kDtV6Gtm+zcjsCvzKthchpIMI5
         Qha5a3HhHdB65bROmlM22ll+NDOECSV45xyWhhrlIbG9GtG2P39aLxemLS/ISAhMEXdQ
         zN7JoiJIPG1f99KhaRgbECbCWyOJljSP5rygSOfz+mWRsQSeg/mQaE4B+ncbzUmNOLfd
         Sz2g==
X-Forwarded-Encrypted: i=1; AL+hErG+ozD3Ph83xD9d/i31o+eMGHb7aNEcP9DSovxVkYH8S9FUG2VDz8RzIdpbDMWoqKFIDcgKUmezPoabuw8=@vger.kernel.org
X-Gm-Message-State: AB4q+uErxucpuTkZNMYwSpnSwurrYc6BavpjVkxIZlbopPwYJfbIRc0z
	1RGhEkfT7/CBoayRtq/xNVhFBg4Pal207DjILd/MlNQUkvNKGyIutwxNY07D7kJT3TU=
X-Gm-Gg: AZFdTZf3Vli78kvkfwEFC5Osz4L/90IDdc0aAnmYnUU53lkbeqMQ/iAzjc7lAmZ7Dap
	sqBgj6jrfp7smWMpB7YDfGtz+aZD3s/G93t7zK8VHonxyHrMkvwa54X8WlBNhfk39StnAAGQvep
	klMKz/RIibZwhWzdKxD4w9T6N3i2A0S1TvK8V4S0LbDHrOZ3W5ZTzZTSsFBvwE/58jQe42EGXpK
	dBxF5A5nKuLrAnaZDFK3+VH1PqI/CpTR+ss/q9DTyMyNmxb/d+k0laZoPfD+uwbFpjIbQB+9wgm
	cIxNgcsRGuOMCNyO63srZOLNUI2BwgZSK9uQTbhVO/DDhXivFZFlqSm7CyMBb8RDFmbWV08CKaR
	4FmAEDJK11z318jVqGCaaNw+pMk5di5t8LFkZcNRXXhcLC0Oj7yNi2GWu+q/EPg2QRtpXmkqJ38
	Xy9NTBL7t7/dlGO7MSN1dDBeMJDOUJ3NrMfSxxVO2u/yBDRIjgUb3XJ9b/PrtWvtJb+9S1EwGHa
	1tJG3Nh6T9/8NkwZNEKXA0af8zK9gWPWtI2A3MpMXe8qd5lqzLk4994nDf1UUazKAnbNlKwumtg
	7E8yV30c+sca7eDpfqqnQaVTTv/L2YrujMTiFN2zV6LhtHnuj/ZYQz2kkC1bO1audNXqjgfIRXu
	05jcM1jSogZ0vmdkhokvuzg2OLR6sNEZEtwYJjTNAfqHEnojtzMueKjy7aMuGJVf41zs8xdOyiK
	tpB8YQ6UfT48dv81CwV8s=
X-Received: by 2002:a05:7300:434b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38b2790a7efmr4259897eec.12.1797972801147;
        Tue, 22 Dec 2026 12:53:21 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm36153896eec.1.2026.12.22.12.53.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:53:20 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: brauner@kernel.org,
	oleg@redhat.com
Cc: kees@kernel.org,
	peterz@infradead.org,
	mjguzik@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 08/13] exec: take ->wait_lock to switch the thread group leader
Date: Tue, 22 Dec 2026 13:44:49 -0700
Message-ID: <20261222205311.269442-9-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222205311.269442-1-axboe@kernel.dk>
References: <20261222205311.269442-1-axboe@kernel.dk>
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

If a thread that isn't the leader execs, it takes the place of the
leader on the list of children, and the old leader is marked dead. Take
->wait_lock of the parent and of the tracers for that.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 fs/exec.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/exec.c b/fs/exec.c
index 7b93382730ed..48c448afcbb7 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -930,6 +930,7 @@ static int de_thread(struct task_struct *tsk)
 	struct signal_struct *sig = tsk->signal;
 	struct sighand_struct *oldsighand = tsk->sighand;
 	spinlock_t *lock = &oldsighand->siglock;
+	struct wait_locks wl = { };
 
 	if (thread_group_empty(tsk))
 		goto no_thread_group;
@@ -1002,6 +1003,8 @@ static int de_thread(struct task_struct *tsk)
 		tsk->start_boottime = leader->start_boottime;
 
 		BUG_ON(!same_thread_group(leader, tsk));
+		wait_lock_task(&wl, leader);
+		wait_lock_task(&wl, tsk);
 		/*
 		 * An exec() starts a new thread group with the
 		 * TGID of the previous thread group. Rehash the
@@ -1035,6 +1038,7 @@ static int de_thread(struct task_struct *tsk)
 		 */
 		if (unlikely(leader->ptrace))
 			__wake_up_parent(leader, leader->parent);
+		wait_unlock(&wl);
 		write_unlock_irq(&tasklist_lock);
 		cgroup_threadgroup_change_end(tsk);
 
-- 
2.55.0

