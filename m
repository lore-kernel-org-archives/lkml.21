Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738884;
	b=E1n8A+UrxwcQL3WY25uJywVdnCTOghYgNa0smdWphjOWb6uftoZ+v5BOj4iUNGydOSKa
	 lTirtz4y5S7Q4wqVSNIypWNctp7oqCcuX5qNJwsEYU/dr5waUaeQOtILgpSLZgQI287iV
	 mc1HEViO79kDFB1CcbASAiR9zmdb4P3qTzDz5bl7xH+LvsAVRwkxBn74+Tyxjt1UhOxG2
	 9Gdg6UMiFg4PpU9Ko4BsPtCk8+r8rmKAVlGRKKBTnFZvOvwZzs7rKMpFwLhBhM51LQorh
	 qdMYiTAXhDaOJ1yarzbkHNqKkKIHis4dS4cA35w/A90YGJXKzhPN+zOLpdH/VR5s7iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738884;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=z5W7Nk3BZvEaZ78gcr52JW25gX04TzAs+Piittx3PvU=;
	b=fB3Sh4FBjlmOAcSLJdJ1Ri0/sc6kCYKQJmwq/Ufa/HTs/GqNGjMRKTJ1ru+2L/+aNYgL
	 Febmup8AWYxTgWBA8fCkBM2lssbuJgm2MWzvOGgW0Ri/QIuVrJ1SpJJCT00nMcSecmzXD
	 kBc5u+f+yoERI6UZn30GeFEadQTQSxHUABXQfMZ0voMxbycGAzPP89SMVPt9guL8xvTKs
	 pK/enkarcwOyAmUk1Uar9ZndusKURMQjstLEG2ESzUyOqnDdH16/fzMImlBexsQcL/b55
	 uS7G5KQN2O2fBQFsGntgMWK+CAlfC6JaPxgP8grL9ZKkRdcg4MAG+IFoVdGArRn8Vog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=FOeWwWrJ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=TpwrXReX;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F70E60A6F66;
	Tue,  8 Dec 2026 14:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F70E60A6F66
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=FOeWwWrJ;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=TpwrXReX
Date: Tue, 08 Dec 2026 14:07:54 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796738876;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=z5W7Nk3BZvEaZ78gcr52JW25gX04TzAs+Piittx3PvU=;
	b=FOeWwWrJXu5Ep2I2BmslaSc/OzBMCckmtmxE/Pq4qg67mOJgpp+ltwJPMfdilTEIH0aqXW
	G7To8/pgWBRjtkVvpj5o18f9uLx/Y8eCpttwGEVjQn8WqTH2AveiD4EuFibICFj3ptr69R
	mVEEKmQ2DmiRwNioFplYE1FpezJwwCy071rvIDxrB3S/0N/wnQAz7HXbNIp0vMAKfMkST+
	HrR9Z5r1oU67UtAZfT2qf41WqAgzLWYDQdUHw7KCDcVOFCl2WxbJZkoKNcbmu+ADOoKfr/
	EDlWzlNAFMCZAJy7y5b4510echdAhH2tjnxrcf52Wv2Yr0BdtrnTr9+A5y8Y7w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796738876;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=z5W7Nk3BZvEaZ78gcr52JW25gX04TzAs+Piittx3PvU=;
	b=TpwrXReX3QRKhXwa6Z5vTZMn/OxtdYan0bgmcOTodH7hLENuScvLVwUBs9Ff2KS84Fvgko
	nYQn/gsjo8rAkXBg==
From: "tip-bot2 for Srikar Dronamraju" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: sched/core] sched/fair: Exclude delayed-dequeued tasks from
 sum_nr_running
Cc: Srikar Dronamraju <srikar@linux.ibm.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261120014946.1355234-6-srikar@linux.ibm.com>
References: <20261120014946.1355234-6-srikar@linux.ibm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179673887446.2286038.16609300549571289468.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the sched/core branch of tip:

Commit-ID:     02846e7c35c5fa7700da2a55f517d477f4a0d1d4
Gitweb:        https://git.kernel.org/tip/02846e7c35c5fa7700da2a55f517d477f4a=
0d1d4
Author:        Srikar Dronamraju <srikar@linux.ibm.com>
AuthorDate:    Fri, 20 Nov 2026 07:19:48 +05:30
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Tue, 08 Dec 2026 14:53:32 +01:00

sched/fair: Exclude delayed-dequeued tasks from sum_nr_running

Delayed dequeue keeps a sleeping task on the CFS runqueue until its
accumulated lag is repaid. While such tasks remain accounted in
rq->nr_running, they are no longer runnable and are not eligible to
consume CPU time.

update_sg_lb_stats() currently uses rq->nr_running when computing
sum_nr_running. As a result, delayed-dequeued tasks contribute to group
load statistics even though they are effectively sleeping. This can
inflate the apparent load of a group and influence load balancing
decisions.

Other metrics collected by update_sg_lb_stats(), such as group_runnable
and h_nr_runnable, already focus on runnable work. Counting delayed
entities in sum_nr_running makes it inconsistent with the rest of the
load-balancing statistics.

Exclude cfs_h_nr_delayed() tasks from sum_nr_running so that load
balancing decisions are based on runnable tasks rather than entities
waiting to complete delayed dequeue accounting.

Signed-off-by: Srikar Dronamraju <srikar@linux.ibm.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Link: https://patch.msgid.link/20261120014946.1355234-6-srikar@linux.ibm.com
---
 kernel/sched/fair.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 9eb21d2..9fd0611 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -12277,7 +12277,7 @@ static inline void update_sg_lb_stats(struct lb_env *=
env,
 		sgs->group_runnable +=3D cpu_runnable(rq);
 		sgs->sum_h_nr_running +=3D rq->cfs.h_nr_runnable;
=20
-		nr_running =3D rq->nr_running;
+		nr_running =3D rq->nr_running - cfs_h_nr_delayed(rq);
 		sgs->sum_nr_running +=3D nr_running;
=20
 		if (cpu_overutilized(i))
