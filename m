Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829506;
	b=QLoCZ7SrN7IQ6u4b7nMA/t99FiFVe7C/eG/iE7YWmp5b3/ytddhzUmHxYXpV2HEcAHX/
	 jjorp+ZvnRmQPmQcP+DgaCcHZ9qC0Nqa8rTSyWYsl7exKcMbKC2TDyle1lca7mf8cBYog
	 nET0+KVohIjVEjzSyVqJdgL+eb/cq3t0ihlCXg9vKqzA1W2owNsk1W/SGW3a+EWAPblPE
	 EHZqLkQhwKlwXW4VTG+vmuK59MqbX4W//+BYITqvvBTFtU/S9+OiErmySKX4EqtsJAAXH
	 K5kMymWWV0krq871DEgP/9YEFPQ0zbSwLCYMWxISikIFpou/dnkHaTEaLdZxfhtywmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829506;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Scanned-By;
	bh=aP/TVSiWCrOOL2uptjqX3C/S4XGgGq/iNNEiRiGe97E=;
	b=wrFb3KE0mAiyTbLT2heUnx8jlOwTYH4/Ugem6sEcSHfqTsn9phpGU1XSrKKUhzIGRhnb
	 X/YY7H5WjK634ErglSiF9vgYcl5MOtcH98k6myiV/UDr461cpM1Al6fDyjRQ23dMTifcr
	 8gqgTfJ04HvyRerVoJfKV/bzz5XVfuS9YKlvD4oCSXwRmRAdUnNXSxxwb+860ABSNmPR6
	 lxCqKSfB8JJ0/huD/SVY79oIv2NixEOXU8aLXPinE5wyE7lYYPURqi5HPzy53jdgSwSsB
	 Nz6vmFPNjhc2Ns6HbPCBq3uGyx4mwMUWtpqUa5Z5Ky/pLjxI0lXG4IMPYS7ohWLnykg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X4qenb4y;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02FF2606A33C
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02FF2606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=X4qenb4y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796829504;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=aP/TVSiWCrOOL2uptjqX3C/S4XGgGq/iNNEiRiGe97E=;
	b=X4qenb4ycIIcO0BZz1TwYIwBFl4+t7kVuD7Nw2XjSGOchYOVgqtBErwdSOydXAxKRn83Zy
	eHxgePIS9iW5z0nlRlH/PBh9vI4VxsI1k75i6vBUnTPQg3zxHzCo1LGTFx84X2dsPCgb6+
	8JYamta29GgtHB7c2PX0923fNG/hnms=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-479-tDU0MH8TMEmDuNOJeoOyUQ-1; Wed,
 9 Dec 2026 15:18:14 +0000
X-MC-Unique: tDU0MH8TMEmDuNOJeoOyUQ-1
X-Mimecast-MFC-AGG-ID: tDU0MH8TMEmDuNOJeoOyUQ_1796829483
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 73D261808951;
	Wed,  9 Dec 2026 15:18:03 +0000 (UTC)
Received: from onestero-thinkpadp1gen7.tpbc.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with SMTP id 65622195606E;
	Wed,  9 Dec 2026 15:18:01 +0000 (UTC)
Received: by onestero-thinkpadp1gen7.tpbc.csb (nbSMTP-1.00) for uid 13628
	oleg@redhat.com; Wed,  9 Dec 2026 16:18:03 +0100 (CET)
Date: Wed, 9 Dec 2026 16:18:00 +0100
From: Oleg Nesterov <oleg@redhat.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Nickolai Zeldovich <nickolai@csail.mit.edu>,
	"Paul E. McKenney" <paulmck@kernel.org>, Tejun Heo <tj@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>, linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org, rcu@vger.kernel.org
Subject: [PATCH 3/3] Revert "signal: fix lockup in complete_signal() racing
 with mt exec"
Message-ID: <axlxKBRCN3uvuhxj@redhat.com>
References: <axlw_LXTGRZynZLK@redhat.com>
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
In-Reply-To: <axlw_LXTGRZynZLK@redhat.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

This reverts commit bcf94025ade670a86ed9876d61fb0864a1aaa9fc.

list_next_entry_circular() replaced next_thread() in complete_signal()
to make a simple fix for -stable, but it looks confusing and doesn't
match the ->curr_target update in __exit_signal().

Now that next_thread() uses list_next_entry_circular_rcu(), we can
drop this hack; complete_signal() can use next_thread() again.

Signed-off-by: Oleg Nesterov <oleg@redhat.com>
---
 kernel/signal.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/kernel/signal.c b/kernel/signal.c
index ac05dd4a50ca..dd770e68faee 100644
--- a/kernel/signal.c
+++ b/kernel/signal.c
@@ -991,8 +991,7 @@ static void complete_signal(int sig, struct task_struct *p, enum pid_type type)
 		 */
 		t = signal->curr_target;
 		while (!wants_signal(sig, t)) {
-			t = list_next_entry_circular(t, &signal->thread_head,
-							thread_node);
+			t = next_thread(t);
 			if (t == signal->curr_target)
 				/*
 				 * No thread needs to be woken.
-- 
2.55.0


