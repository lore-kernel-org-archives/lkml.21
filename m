Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047219;
	b=YAQ+/idsy/D4tsb0Mg1XuU6l71ldZZAARUqLi7eVNqlrQbJvjf7hSVFhmxtyl6VQgQml
	 OCUYu7ksTed2KxUKUdG8CAbkmFcCHE1J97I44+0pVKLG+wcYOOMBwsFx86JhLTINC79ml
	 UARMwXuQNj0zm/MSrDe1+Dx4/q2tw1+Cr4olV2BctT9nPkbQRzsW9LZl04/CHM0V08fZN
	 GR/+0ozcyIBQrvQO+AmSStTNCtC4MVh71qjJcabd2M4QXt4cA8T8QXmKDYpsniZ664YIX
	 E7vNUvoXLzyP0txaBt+Dq/0mgJfF5nPQoSXRFkAl1+JD+JrsHUVYRvYjru/QY32dF1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047219;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=+76jrg9x9u4rv2TWHICr0KH0iYMjts0Xy55bL7NtJvo=;
	b=JfhHY4D7t/dqIxbAhB8zJAutJK1g1iLmt1VIF/Me5beNkjZ8FH1FbxZghC+eKgj043fg
	 ClwVkcxOUZYMqxvr86OrUatT23fOtdxL9gdfuhLfdSzEubT9zFipIt7uahmsaxU/QGJkN
	 1Sk6USJ6P8xOCT/4+cGjImIEyKYRVMNqLw80Widjo+NeraSbdfobvPTgAT+uk6870m/Jo
	 s/mbvLJtCGvkv9411SEM16GvH6SJkeKtHoBIt+GnipZDgyedTGg4RXmP4Y6PzaK1ifZWv
	 xS2wpmqgia5o982+miemOr+TUBIPqqWhpFdJ7Yu/80BQQIHLAtMIqeYI3roO4EDDgPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZaGUA9i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A194B606A332
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZaGUA9i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 264A61F0092B;
	Mon, 30 Nov 2026 14:00:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796047219;
	bh=+76jrg9x9u4rv2TWHICr0KH0iYMjts0Xy55bL7NtJvo=;
	h=Date:From:To:Cc:Subject:References;
	b=MZaGUA9iBLp3Xc7iMUKM/s9hA+wnoTNyRqhK55pMuBp+CbijhnrRNacXgiK+pvzqg
	 qjb8fo2xuwOAeF7YQ90M36TVIZh7/FrKQ7oG1WDgWqddAGoNNHpBETEMCmjLzelBas
	 +jjzMWOiwSuCMOoqH0mq+fBEQJsDwYAdj/4LmA5p+cmIsqosD4Bs7T/XpMhthIp+/y
	 Gygz73q3A+VqaieOLQtyD+oZS3Z7MMpcDkR57yDIn3FBSKTJF5XNRRB7WLUJb+Cux9
	 2vxL/t52+jUql2i5He1sJNKxT92aV/mr7SDM/aIn2lyzWUZ4ndLdF7LotcxhxqM3NM
	 p9hzE3JPDgXTg==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xY1vW-00000009Ibz-1z1J;
	Mon, 30 Nov 2026 09:00:18 -0500
Message-ID: <20261130140018.280590236@kernel.org>
User-Agent: quilt/0.69
Date: Mon, 30 Nov 2026 08:59:52 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Beau Belgrave <beaub@linux.microsoft.com>,
 Jeff Barnes <jeffbarnes@linux.microsoft.com>
Subject: [for-next][PATCH 3/5] tracing/user_events: Serialize duplicate enabler lookup with event
 removal
References: <20261130135949.755499997@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8

From: Jeff Barnes <jeffbarnes@linux.microsoft.com>

user_event_enabler_exists() performs a plain traversal of the per-mm
enabler list. Registration invokes it while holding the event group's
reg_mutex, which serializes registration and unregister operations from
that group.

However, deferred fault cleanup can remove an enabler asynchronously
while holding event_mutex without holding the group reg_mutex. The plain
list traversal can therefore race with list_del_rcu() despite the
registration mutex being held.

Take event_mutex around user_event_enabler_exists() so the traversal is
serialized with all enabler removal paths. Pass the group into
current_user_event_enabler_exists() and assert that its reg_mutex is
already held.

This preserves the established lock order of group->reg_mutex followed
by event_mutex.

Link: https://patch.msgid.link/20261006164720.3940272-2-jeffbarnes@linux.microsoft.com
Reviewed-by: Beau Belgrave <beaub@linux.microsoft.com>
Signed-off-by: Jeff Barnes <jeffbarnes@linux.microsoft.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace_events_user.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace_events_user.c b/kernel/trace/trace_events_user.c
index 9cf786a422c5..28e07fb1386b 100644
--- a/kernel/trace/trace_events_user.c
+++ b/kernel/trace/trace_events_user.c
@@ -896,16 +896,21 @@ void user_event_mm_dup(struct task_struct *t, struct user_event_mm *old_mm)
 	user_event_mm_destroy(mm);
 }
 
-static bool current_user_event_enabler_exists(unsigned long uaddr,
-					      unsigned char bit)
+static bool
+current_user_event_enabler_exists(struct user_event_group *group,
+				  unsigned long uaddr, unsigned char bit)
 {
 	struct user_event_mm *user_mm = current_user_event_mm();
 	bool exists;
 
+	lockdep_assert_held(&group->reg_mutex);
+
 	if (!user_mm)
 		return false;
 
+	mutex_lock(&event_mutex);
 	exists = user_event_enabler_exists(user_mm, uaddr, bit);
+	mutex_unlock(&event_mutex);
 
 	user_event_mm_put(user_mm);
 
@@ -2523,7 +2528,8 @@ static long user_events_ioctl_reg(struct user_event_file_info *info,
 	 * for user processes that is far easier to debug if this is explicitly
 	 * an error upon registering.
 	 */
-	if (current_user_event_enabler_exists((unsigned long)reg.enable_addr,
+	if (current_user_event_enabler_exists(info->group,
+					      (unsigned long)reg.enable_addr,
 					      reg.enable_bit))
 		return -EADDRINUSE;
 
-- 
2.53.0
