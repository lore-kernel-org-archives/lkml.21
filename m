Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720660;
	b=iRIZyNjMr7zQ4QhaHbFTXs1k/TbTV/hOoiWRY0mrAjnlQD1atpf4P/WinUXFcq2jnozv
	 xUogX4i/OSGZSgChdONk/9gjLAumIdRTirJa2OJae6J95O5F9UviruOSscZJxoKOumj04
	 vFpxpk+W74ofQ0/4ddYn4eY4N8uqUrDpgUgcpfVVvrZee/XAa0AyTgK9DE8xXol6laxpu
	 n/W2rrk2hAcQ4ehqvUBwkdaqvZVGkBH4NE4SzRrbpXNCQCJkwBs/s7tElcGuaDMNxMQNf
	 35BXU9R1qlGX5IzRu88VVYwm6xoBhvaduezEsFnYw5OKRBhiakOcGQb6iN8cnEWLQQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720660;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Pre-Result:X-Rspamd-Server:
	 X-Spamd-Result:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id:X-Rspamd-Pre-Result:X-Rspamd-Action;
	bh=sPqNJX9TLh0dDF5MAEm8MVyVcwWpc+Iewdql9d1Iv9s=;
	b=APCqGeHBIUi0NSq0IUMjzwFRhx/ea9Osit7foOkSa4qeDbv5wBYiLZjkvhbm4xUncA0t
	 0w6t2CPymqcs5VdOrjRkQnA2kXSPbzxa/swfC8hIbAK3EN9o5lFXT/z4TfNZZJPRiUPj+
	 rieUupJS2y6nezT5ILFv41PEtXWs2ZHp2/yCy0gYYI6jeD6vmaGjvxwgfCpQXTW4qG0P4
	 IZ1BLdaC6CqM2wpkHEFY0o41tlH3X4w0hPrebV3AmpGT/OeXwCE9DiODRhXCp3aMJEzDl
	 8AxgTy9UV1oNtJk5DNdxjxldBgjxM1sq7eBpYltxrqWFehHC6bij/eVYj0l7axINRiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7AB606A693
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 09:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D7AB606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 758A9202F8;
	Tue,  8 Dec 2026 09:04:18 +0000 (UTC)
Authentication-Results: smtp-out2.suse.de;
	none
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 144171339F;
	Tue,  8 Dec 2026 09:04:18 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id eFQmOBHIF2u8SQAAD6G6ig
	(envelope-from <jgross@suse.com>); Tue, 08 Dec 2026 09:04:18 +0000
From: Juergen Gross <jgross@suse.com>
To: linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Cc: m.v.b@runbox.com,
	Juergen Gross <jgross@suse.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>
Subject: [PATCH 2/2] mm: Don't over-/underflow lazy mmu mode counters
Date: Tue,  8 Dec 2026 10:03:42 +0100
Message-ID: <20261208090342.2546852-3-jgross@suse.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208090342.2546852-1-jgross@suse.com>
References: <20261208090342.2546852-1-jgross@suse.com>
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
X-Rspamd-Pre-Result: action=no action;
	module=replies;
	Message is reply to one we originated
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-4.00 / 50.00];
	REPLY(-4.00)[]
X-Spam-Flag: NO
X-Spam-Score: -4.00
X-Spam-Level: 
X-Rspamd-Queue-Id: 758A9202F8
X-Rspamd-Pre-Result: action=no action;
	module=replies;
	Message is reply to one we originated
X-Rspamd-Action: no action

Avoid an over- or underflow of a lazy mmu mode counter (enable_count
or pause_count).

Signed-off-by: Juergen Gross <jgross@suse.com>
---
 include/linux/pgtable.h | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index 66d369870a74..a18ba5b961a7 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -266,9 +266,9 @@ static inline void lazy_mmu_mode_enable(void)
 	if (in_interrupt() || state->pause_count > 0)
 		return;
 
-	VM_WARN_ON_ONCE(state->enable_count == U8_MAX);
-
-	if (state->enable_count++ == 0)
+	if (state->enable_count == U8_MAX)
+		VM_WARN_ON(1);
+	else if (state->enable_count++ == 0)
 		arch_enter_lazy_mmu_mode();
 }
 
@@ -294,7 +294,7 @@ static inline void lazy_mmu_mode_disable(void)
 
 	VM_WARN_ON_ONCE(state->enable_count == 0);
 
-	if (--state->enable_count == 0)
+	if (state->enable_count && --state->enable_count == 0)
 		arch_leave_lazy_mmu_mode();
 	else /* Exiting a nested section */
 		arch_flush_lazy_mmu_mode();
@@ -317,9 +317,9 @@ static inline void __task_lazy_mmu_mode_pause(struct task_struct *tsk)
 {
 	struct lazy_mmu_state *state = &tsk->lazy_mmu_state;
 
-	VM_WARN_ON_ONCE(state->pause_count == U8_MAX);
-
-	if (state->pause_count++ == 0 && state->enable_count > 0)
+	if (state->pause_count == U8_MAX)
+		VM_WARN_ON(1);
+	else if (state->pause_count++ == 0 && state->enable_count > 0)
 		arch_leave_lazy_mmu_mode();
 }
 
@@ -362,7 +362,8 @@ static inline void __task_lazy_mmu_mode_resume(struct task_struct *tsk)
 
 	VM_WARN_ON_ONCE(state->pause_count == 0);
 
-	if (--state->pause_count == 0 && state->enable_count > 0)
+	if (state->pause_count &&
+	    --state->pause_count == 0 && state->enable_count > 0)
 		arch_enter_lazy_mmu_mode();
 }
 
-- 
2.56.0

