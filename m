Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997454;
	b=eFmtVU7HZG66fKt4Pvt6tI5MFhEJ9A2DHlOQU0uwbhPaNIGU/Lyg2jWYe4pKMHGMtOyN
	 E4erYfnHZ4YRsqR6qbiD1deq55BaTC6JPM9O/Acmwl/KpW4KeNnX8/baSgQBf6HC7ZE8W
	 bPeviLHTav1VVxmVzvMJBX9/fvZ5vbymWF1OqDpdiMY+i6w3FrBK63XQGWqoyZ++yWmnr
	 ciFrSTM4P1iLK4TjRfsz2q0fsppgDjmqLy+iFXN7kUe8Nmwt8mZCeE/kD5opBIO5ZYkBE
	 Oxt3rtYANPKQzMp2o47K1Q+Q5fYds3nD/xTLCQAr2keNdTb+O+PcZ69fhvvYcFUrTsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=orBkuf8hFfmPlAV1o7wR9kHQvWHRxbeZJLAG+g71DQY=;
	b=yTs6h30Mbv1ex74QhYOZc4ptJiHRWFZhPR6MbLwV/RhoQ2EhHrrlMbFnwrj0abElbzqA
	 MvNbBkLa2WPOOyvZwZTHBnmrkiw7CFBICzIYArxW8be414U2gUm7e42+FjxqFrbDjmUnj
	 mmNkwQ3V5MYlock1I1xaZZN/tfzPR+sxkeEfH4aiYkaX7FQwX2OkwE1xnJD708YIC1G77
	 PSAo4yaLZqUX1LgvNj5M6qM5klFjjb3tL57e2wudiytxVm2bRtOaiTkSArt0BjeXcQnjF
	 2emf35hjgltSHJCg+OaJEFUIXHi+mfpsf8CvWfEsl8r6C7uxrscKf3qRixUtWF49Mwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXdmYIno;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71038606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71038606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXdmYIno
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38692f62b22so842487eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:57:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997452; x=1797602252; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=orBkuf8hFfmPlAV1o7wR9kHQvWHRxbeZJLAG+g71DQY=;
        b=FXdmYInoQNDqxn+JXy26ClNbLd5Rx5MCk48gXq5eRKsbKaC176dg1J1bn7xz5V76Q5
         s63e8hsC03Y8WELQK8ugE1ytI+A0o7rIAvBArf7Y8nnuinvvUKRIFNXKUS9xQFgbjvKT
         J4Z8xd2gaJ0OdgpiiqPHjXEPgPKquV5Foibi0fSBwVnDwuK/guOF3VMdoKy3g/yJ7ofb
         ETHQTuF6Oc883byFxqILz05rGXiTpVmnUdFxWOkaaiDaiNGHs7rCrlXA+cQhiRQdWJi/
         fe5e9jVAeRD7jB7P5c1wQaJb/6wz3y1BKUQeLMJDzfVizWnwT2NSfwhNq+ZmE6dHSLkl
         rJHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997452; x=1797602252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=orBkuf8hFfmPlAV1o7wR9kHQvWHRxbeZJLAG+g71DQY=;
        b=SOILg/NWoybO/o+pTxEwf00hkPL+qe8sioyzyNiLDGX7AB6OcXG5+eWD4nJ4B2WnEO
         dfHAiGQ/XZjWsx67x3z/rNIgdzBuqnhEm9mg81E2BBzdZ9yvH3WmBHOpZEFa/r39MkRp
         PXumEo0nMBc0HKrbJe6uYIOaf5suZa5TFCyC+3OuKp+PYChwQLngWNYwaN9N4+I9n1qx
         88gSkSOk1RoWiVN0NgmAQwn5vL/mQCXxhpfYaIPj7tRxp8HQhzh0tGBrxmjIvGnsDspW
         AlFzB0QRT4EI4tC9L9dk2fPt2U8UZQiH5bSOcLz6BVApLcZTIVN0NAOMi+VEBgILLiAb
         DagQ==
X-Forwarded-Encrypted: i=1; AL+hErHiyG2XzFzmhrBTYMO+NlvKVgluDFKhR4hG3uTdU5hIrCnJB8/bx12txSFD67yt9L1R24kgLIWM4JucMew=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZehhsKmtEQ7/IhZ9gtvBM9YbXPkTEcTIMj/yMepshEkeDI3n3
	C7v4B0C8nwBiempErxDZOWr9sxjDHzRGlss5CXzEUDqUVTj+1Aepe7Bg
X-Gm-Gg: AZFdTZeh9PqHXXZiCKr/C49kuyMC3+5r/fPRt/YiraWEn0Odm0MrcGBZnxBhLywtEIm
	j7YfRhpjJRqg43i7KktTjJYv9v25X268TDfodShzNA8zDZhvjPZ04LYViAS9DZ455fDy8jlmGR1
	onzHxIpoNcBfilwlDRHkxwNyEtp5cCmcg6wec/iaSdgwAtARnbDwnR6wH46tUQM+ccMAZg4b518
	xL6nfifd5YDO/GV8ovMkENDAYhLeayjRU8ZOojyHazqQrvrDLcqgykzurdPBa6JQyW4sod8soa8
	JoaFv7P+6wYMbSY3HF8OfFfJPDuCsn0eteoajAgkTjF+czposN+GldEjNjz9zQLt1HIVJfAct8b
	VBcV62pDHoLbMakka34/kkkuGmk8aZY8tBckxVP6DJaJ7PTe5Ci7EJ5kn5wkW6M+PaecGXDpS8S
	OvfnrIiRPFco7LLEZ5umeTADIaCm03UYHJ6fehrBEK2MT221Sty5MS4encT89OCPIm7PcbQA6i9
	WTJOsbjHhzPhUYTStcAStfN8wfi3SCEX8qjBj+4iJDdFKd+1PmOQ7dUExkoMlYDv+aUqpck0Wq5
	m67higrFN0RmXXO0NY5tzJunQVLo9NK71EEHCFUk/s4FHFwS0x5wMEfFvYXoE8ILSc9ehFqyidg
	VuSm/FXjBBQZ+4Ws/ORmFQPAh09yo3BGeog3Dh9CU1iq1
X-Received: by 2002:a05:7300:a283:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-389e361c2bfmr3432057eec.14.1796997452458;
        Fri, 11 Dec 2026 05:57:32 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.57.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:32 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: dave@stgolabs.net,
	paulmck@kernel.org,
	josh@joshtriplett.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	joelagnelf@nvidia.com,
	boqun@kernel.org,
	urezki@gmail.com
Cc: rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	qiang.zhang@linux.dev,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	dwmw2@infradead.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v2 08/17] rcutorture: Emit the version with the statistics prefix
Date: Fri, 11 Dec 2026 21:56:21 +0800
Message-ID: <20261211135630.1294602-9-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211135630.1294602-1-kunwu.chan@gmail.com>
References: <20261211135630.1294602-1-kunwu.chan@gmail.com>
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

The console progress parser matches the suite prefix and ver on the
same line. Emit both with one printk so that a split continuation
cannot separate them.

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/rcutorture.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 67fc770abc102..397220ed70643 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -3342,16 +3342,15 @@ rcu_torture_stats_print(void)
 			break;
 	} // Same for "j", for the readers in NMI.
 
-	pr_alert("%s%s ", torture_type, TORTURE_FLAG);
 	rtcp = rcu_access_pointer(rcu_torture_current);
-	pr_cont("rtc: %p %s: %lu tfle: %d rta: %d rtaf: %d rtf: %d ",
-		rtcp,
-		rtcp && !rcu_stall_is_suppressed_at_boot() ? "ver" : "VER",
-		rcu_torture_current_version,
-		list_empty(&rcu_torture_freelist),
-		atomic_read(&n_rcu_torture_alloc),
-		atomic_read(&n_rcu_torture_alloc_fail),
-		atomic_read(&n_rcu_torture_free));
+	pr_alert("%s%s rtc: %p %s: %lu tfle: %d rta: %d rtaf: %d rtf: %d ",
+		 torture_type, TORTURE_FLAG, rtcp,
+		 rtcp && !rcu_stall_is_suppressed_at_boot() ? "ver" : "VER",
+		 rcu_torture_current_version,
+		 list_empty(&rcu_torture_freelist),
+		 atomic_read(&n_rcu_torture_alloc),
+		 atomic_read(&n_rcu_torture_alloc_fail),
+		 atomic_read(&n_rcu_torture_free));
 	pr_cont("rtmbe: %d rtmbkf: %d/%d rtbe: %ld rtbke: %ld ",
 		atomic_read(&n_rcu_torture_mberror),
 		atomic_read(&n_rcu_torture_mbchk_fail), atomic_read(&n_rcu_torture_mbchk_tries),
-- 
2.43.0

