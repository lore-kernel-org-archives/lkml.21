Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882397;
	b=L6/dkJGWPgrjnEkH1y3yTTAw7HC/bWwuM8hScqCdGXDDXvf582JPsh8I1Iy3S5vPlSiI
	 OqgeEnuWVwd1AGHrDsTSTk5dJbSfMdyzhJaRU2p3ppCEozmJbqeTJ8m0uHLg9KZfTR0AP
	 oG96A7oHuyDAZDgKOkB0vYTB6TTcrbubQZvJr+IvtPDZQ1j3OXMchWuFzXbcylrV/tuhK
	 f2XnrXExmEJy3OffXD33jyJ4fGWdRJMOSm3/E45xzZLPtffT0AoG1ukxSLaC6QA+rtbZ/
	 Oz1GcoJzWrdnUu+PmvAn7P3FlPiuBOTAMvuQdvSo1pzUTueBq8T5r3TcZw8u5KgpnSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x6sj1Ho/b6dSQvdSHVxanQxv6S2i+6PdrE3rz4hUs7k=;
	b=aS1TjPp4E8fkofMCK2L5qB+0peNdQprhndovE2+ec4jYgdc0Gtr3u1AiOyT8WiGi5SJM
	 cYLLvrXC+6Jtyqt50JOSCYUPc6NLSHvpLd3kpkuufaPfwhiANrb8B41DTjHzwPtAmgDbS
	 x34+hXCbQKwLs2wDPjbCIiQHkebqyBgH3xyIatbk8D8EM8513NJm8vcZOTSGGRYhfRoU2
	 v6VPfLb5IKoMSNbUMUcwMJ4NPeEKra7YAy8acakx41U/diiXXmIuzb2resBAC+wMFU0WO
	 9TesyIodhf2YBfgdDm/Hgh2aUkl8hI7Ww94V2Zh8mj6WcZpMgNLBL47BZOPdjKKY68A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+fY4xSO;
	arc=none smtp.remote-ip=74.125.227.202
Received: from mail-pi2-f10.google.com (mail-pi2-f10.google.com [74.125.227.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC441606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:59:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC441606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C+fY4xSO
Received: by mail-pi2-f10.google.com with SMTP id 41be03b00d2f7-ce116651417so773891a12.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 21:59:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796882396; x=1797487196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x6sj1Ho/b6dSQvdSHVxanQxv6S2i+6PdrE3rz4hUs7k=;
        b=C+fY4xSOxYSVewBmb55dWjFgvlVciOgNQei32o6OakV//01DC4RDo3Gq+AuDmhwpj+
         KoR1PBAvv0Eqga2KwTrVUHA5OGw0Kpln2u+89H2yLy4qtiGTOpALkahoINHFZGt/Hyht
         PQ4VNqYmZCZ9UaYpmdfCzT8L9iRuN2HCcsOEmMStF+ysJKfBhZvzSJCNwBIMTfXzzC0+
         Uq+g3WrSCW34Xca5S4791VQ6qGpZAVrgxnDCmSqFJI6/4tonLqInuUIbf+rmbzrpIzoW
         2IRCEYvcnP/cH0AIoK4xWqrugouOUar/5y38T2SvTnqtgHEP+ccrXxhe+Uz9JoNsdoC8
         tg8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882396; x=1797487196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x6sj1Ho/b6dSQvdSHVxanQxv6S2i+6PdrE3rz4hUs7k=;
        b=momDik67umKDchzbgNBDm5HX5g/QOq/HWUm9aVp9STWOTbqXpdJzsbfuuhTXj2n40k
         l89ICehZlQxD0rr1iWgN0psADGHyUYoK9vIo3hSs2+VOFFb/UNMvtJVncos2v+DOFs4g
         bSW8Du9IAEIvMqyQtmboxmMV1KmsVLjr3OdBVHtGYw21MggIQpevnn3LmOtXjdCSDyuJ
         1cSoL/TEmGXVvTRNlZFK5IQuUAoP2dcNXhClbCaBQdEG+EMHDwdN5zbVHCcrX80J/GXA
         Twa10FP0jQWAaIDqXNTOYUwLX8eTwm/7gProGerg0IlcN3UlB5iCBZEJc/x6uSNjH4Cz
         Q5HA==
X-Forwarded-Encrypted: i=1; AL+hErF/OKlWEPQIIjzSgufgvN14B+NU7U+o/nrsS7MvH9wweMpxcjwSzIgrjtLG3i/fzkubEbz+gx5o6uV34Z8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGofKInq6gs5ExGZxyTu58PqYyqZzwtX0uL3bIyKXNqJaBm/grp
	I62BBLUnIAa6oeyxDgn1ezKcWb9z6aWCbcC2XnHI1V+0IPLxhulob9xx
X-Gm-Gg: AZFdTZd0cIy+AeAaY0wVxch77XsggR/3ivDG5GpHNaIpAxb3Kp+sAIXSTcvDZWTMx29
	S+g+P5Htn5SmSVQuEfCOjNZfpwcaMysBQlDPNKJs3m7lnnlLkjR3Kp1q83ZcL8FexJ+db7k0ILM
	7t3iRaaV96B4OiIRlQshR7OVwChM+WgO8u2tdIX0UOQ9Cp4CmTJOjd+v00ZDLBg0EZLa8fBApO/
	/RBQh0zkHzbCct/9dfcVkI8RxusmDSVvg8813fYaG+uXPJo3rFrGlzW9sjTe6uIOyuloEgBcz+5
	9vN5TZ8Xi+9eH0mnLgckbUmZNTjTdl0BSPA7leA5tMwpVhop0J6JBf3B6ke25IAdOoqTbK1YBsb
	apH+Y0q5eF38BwZY6H/XVTlzvXa/Xc04n7E9uPrav+35C+3b87WvOyXnsJuuojTq1Qk2PLxaugB
	1jgB3jlHiCEVtuArDiPDz1HgVvYUA8617HhKZGiXI8OmZh24oGy42EudjrW9QfPgd5DuIfwuKrn
	PCdXydJPxmbLvSTRnFG/LKza38PwFE3kpk1R/Fua81kokplpOFEVuz6ZOXLk6FKeT0YzfdUm6j+
	UkODKkNiLz9LmJy7tp8pUzp4AxevzBfbHJ9oG6CM7Rkoho/2stloONlx
X-Received: by 2002:a05:6a00:1d15:b0:8bd:281a:5cb0 with SMTP id d2e1a72fcca58-8e4fb5c23dbmr5399018b3a.6.1796882396099;
        Wed, 09 Dec 2026 21:59:56 -0800 (PST)
Received: from lima-ubuntu.hz.ali.com ([47.246.98.222])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc865aeesm3034743b3a.47.2026.12.09.21.59.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:59:55 -0800 (PST)
From: Qing Wang <wangqing7171@gmail.com>
To: peterz@infradead.org
Cc: acme@kernel.org,
	adrian.hunter@intel.com,
	alexander.shishkin@linux.intel.com,
	irogers@google.com,
	james.clark@linaro.org,
	jolsa@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	mark.rutland@arm.com,
	mingo@redhat.com,
	namhyung@kernel.org,
	wangqing7171@gmail.com
Subject: [PATCH v2] perf/core: Preserve parent lost counts in inherited group reads
Date: Thu, 10 Dec 2026 13:59:44 +0800
Message-Id: <20261210055944.3521579-1-wangqing7171@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209110404.GD2668564@noisy.programming.kicks-ass.net>
References: <20261209110404.GD2668564@noisy.programming.kicks-ass.net>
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

perf_read_group() first reads the parent group's lost counts, then
reads the inherited child group's lost counts to the same slots in
the read buffer, overwriting the parent group's values.

__perf_output_begin() only increments the parent lost_samples count,
and all the child lost_samples count should be 0. So fix it by the
easier code '+='.

Selftest result, by ARM64 qemu(task-clock event):

Version     before-fork forked  child-exit
Base        495         0       495
`+=`        496         496     496

Fixes: 119a784c8127 ("perf/core: Add a new read format to get a number of lost samples")
Suggestions-by: Peter Zijlstra <peterz@infradead.org>
Signed-off-by: Qing Wang <wangqing7171@gmail.com>
---
v2: Use '+=' to preserve the parent lost counts in inherited group reads.

 kernel/events/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index e870f12c3ad8..ef35cdb7548d 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -6173,14 +6173,14 @@ static int __perf_read_group_add(struct perf_event *leader,
 	if (read_format & PERF_FORMAT_ID)
 		values[n++] = primary_event_id(leader);
 	if (read_format & PERF_FORMAT_LOST)
-		values[n++] = atomic64_read(&leader->lost_samples);
+		values[n++] += atomic64_read(&leader->lost_samples);
 
 	for_each_sibling_event(sub, leader) {
 		values[n++] += perf_event_count(sub, false);
 		if (read_format & PERF_FORMAT_ID)
 			values[n++] = primary_event_id(sub);
 		if (read_format & PERF_FORMAT_LOST)
-			values[n++] = atomic64_read(&sub->lost_samples);
+			values[n++] += atomic64_read(&sub->lost_samples);
 	}
 
 unlock:
-- 
2.34.1

