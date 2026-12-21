Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868140;
	b=AXS9yY7tcJwckLd04K6p9NwM5FexaIE59JiJS56TWCcbcaqThgDT8Pp3gX0HESjRBtTf
	 pVVE9uJp8dz5TYCY178eFDN5v83t+A1I7z47fcEHdWNxlssqn2iPMuIaTbLEStw7VASk0
	 JvvT+rJO8MPjyjO61mvwi4fed7VLd3nCRSH5Nz5v5l+bJMIw8xXJp7uHJTs4RVgUs5LRy
	 e9AB8uH9TdYQc4ba+648neM6JrRsEDmMFMAIzBYDJGtJj0Tm9dh2I/lYywVo/UE2LchBg
	 BcSBge1TdXZYsMM3bsDODPXlIPdZSrfQfCU1mW82AvmfQAV3y7dglIlV+aPcmn7v3qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=yw9lNye66ccorHghi2B9OiRj16wYSkpVwPypcLX6ixo=;
	b=nGGhEvLA8zU70d4YAwiAsAfDaN+ayLAPkHqLJS/xGpn8lCbi4wTM7kmwh5Uh6/FwxkuJ
	 /lT3lJ/pqTCVwoCrCw5iR03ePZl4xYrd20bvWfJ/ka6weoPl7RrcT0zEmZK4g3reMJb4V
	 AAg2zpTU3MB9cC+bK8k+sAI21S2Ku0/0XJZPYSBYXwxvISnAt7VQBKqHKBDiojDW44+JG
	 uVNQmNm5WkNEf+9DqkQdfhG90SaW8gv+kREuT/q4dDJ5gv439Lb2G42zvDJntx5xvRiZF
	 dmO+8whD1WMZRLc3IPDUSQH1mPD1dJ5wn7HbBisWvZMrXwlGx+RAxHxGCON7cJ1FTTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--glider.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="YiF1d/nG";
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E65606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E65606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--glider.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YiF1d/nG
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c5585d1fee1so314447166b.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:48:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797868138; x=1798472938; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yw9lNye66ccorHghi2B9OiRj16wYSkpVwPypcLX6ixo=;
        b=YiF1d/nGq4h10x6qCLMFJIU3NvnVOQ18zIfB65jrq5mLaDvMJ1sy7IN/Sc1OEIFINU
         XscSkAGGF77lSnvtc5q0rA/FYfuNEN9Qg0BG57myYsm1C7R4L/JjDRZ4ZQWQMRli4q4O
         kWMFYYSq1WPX6Ztt0lNcuY0ek7ws/d4iB1qbeQKZODoZ7IaPsHjy29wdlIIwTdHEVFbF
         pxJtvJ3OWH3XxIVX9M2sYA/y8QBQbfihaCNQoOu+HqD7BWkqCEcrrUioo1fWmLOqiYG8
         tD9ic3sYKLaFLr9skrcS+jDZ6zoH8cW6w33dwGdl7IdZwPx+Hyj4ICs2Jj4+j/68L5T0
         L4Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868138; x=1798472938;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yw9lNye66ccorHghi2B9OiRj16wYSkpVwPypcLX6ixo=;
        b=yRWw2iEihrQ40G5a2s7CDo8+76xG8yTgjOkYF3gBd4GeVWEjW8780I/Ov1qESKM1cU
         BzPUnMTBUpiy2AA4n5XTpDKC/jIpoaKIkZret/E6t40rp/1DJksc3vKJmL78Ub4NipH1
         XA/Qv0FIeqfTBDDkGaj4tqfaU8g1551N8yRBn9BvOKTUVmpb+ZPHaB6XPIdh1ceoTZcD
         3vBpEN43xOkQsUYmlVv40pYLlGOXdyACZSLpDUXLaUh9sGWBDWw8XUamb6dg0GT1xCbc
         NVfrHt4PDm1s1HsVK7M5Xk+1FG/IpZTiBhlpc9zfdPFxJU8vhCt7ZkrLuI57w27Lgo4F
         fwnA==
X-Forwarded-Encrypted: i=1; AL+hErGMNyiZ2PTEE6phvTUUFaa9c9ephHKLEBdWq0LSwh4wV1qPiIQdejEScvQyzXH2/HADSibFX9vvvDr1qYo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEjqB+iOvTgPhgFFGc2twbSrWEcePFwYWXcy3f9YRrJm0aVtEv
	WC5yUWG7MqKd4zCjhUZdUSryGHY6PJSG1eWlmoVCVTGz93iL+BKGJB1orz4bfZPGxHIhWdacdGO
	nBGCUrQ==
X-Received: from ejcfp45.prod.google.com ([2002:a17:906:9e2d:b0:c55:79ef:db87])
 (user=glider job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:c106:b0:c50:4a70:b7f5
 with SMTP id a640c23a62f3a-c599c693c50mr468726766b.17.1797868138328; Mon, 21
 Dec 2026 07:48:58 -0800 (PST)
Date: Mon, 21 Dec 2026 15:48:55 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221154855.331776-1-glider@google.com>
Subject: [PATCH] objtool: Don't add undefined symbols to symbol_tree
From: Alexander Potapenko <glider@google.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra <peterz@infradead.org>
Cc: Petr Mladek <pmladek@suse.com>, linux-kernel@vger.kernel.org, 
	Alexander Potapenko <glider@google.com>
Content-Type: text/plain; charset="UTF-8"

Since commit 81cf39be3559 ("objtool: Add empty symbols to the symbol
tree again"), zero-length SHN_UNDEF symbols remain in section 0's
symbol_tree at offset 0. Commit 16f366c5a688 ("objtool: Don't alias
undefined symbols") added !is_undef_sym(iter) inside __sym_for_each(),
but elf_add_symbol() still inserts and walks all prior SHN_UNDEF nodes
on every addition, causing O(N^2) runtime.

Skip the alias scan and symbol_tree/symbol_list insertion when
is_undef_sym(sym) is true, drop the redundant !is_undef_sym(iter) check,
and initialize sym->list. Section 0 symbols have no section offsets and
stay registered in elf->symbols and the symbol hashes.

With 40,000 SHN_UNDEF symbols, objtool --hacks=jump_label --link drops
from 11.9s to 0.01s with identical output.

Fixes: 81cf39be3559 ("objtool: Add empty symbols to the symbol tree again")
Signed-off-byL Alexander Potapenko <glider@google.com>
---
Reproducer and additional context:
https://github.com/ramosian-glider/safe-c-linux/issues/8

 tools/objtool/elf.c | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/tools/objtool/elf.c b/tools/objtool/elf.c
index a791f4ea6ec1..2a422e2788cb 100644
--- a/tools/objtool/elf.c
+++ b/tools/objtool/elf.c
@@ -513,6 +513,7 @@ static int elf_add_symbol(struct elf *elf, struct symbol *sym)
 	struct symbol *iter;
 
 	INIT_LIST_HEAD(&sym->pv_target);
+	INIT_LIST_HEAD(&sym->list);
 	sym->alias = sym;
 
 	sym->type = GELF_ST_TYPE(sym->sym.st_info);
@@ -524,19 +525,21 @@ static int elf_add_symbol(struct elf *elf, struct symbol *sym)
 	sym->offset = sym->sym.st_value;
 	sym->len = sym->sym.st_size;
 
-	__sym_for_each(iter, &sym->sec->symbol_tree, sym->offset, sym->offset) {
-		if (!is_undef_sym(iter) && iter->offset == sym->offset &&
-		    iter->type == sym->type && iter->len == sym->len)
-			iter->alias = sym;
-	}
+	if (!is_undef_sym(sym)) {
+		__sym_for_each(iter, &sym->sec->symbol_tree, sym->offset, sym->offset) {
+			if (iter->offset == sym->offset &&
+			    iter->type == sym->type && iter->len == sym->len)
+				iter->alias = sym;
+		}
 
-	__sym_insert(sym, &sym->sec->symbol_tree);
-	pnode = rb_prev(&sym->node);
-	if (pnode)
-		entry = &rb_entry(pnode, struct symbol, node)->list;
-	else
-		entry = &sym->sec->symbol_list;
-	list_add(&sym->list, entry);
+		__sym_insert(sym, &sym->sec->symbol_tree);
+		pnode = rb_prev(&sym->node);
+		if (pnode)
+			entry = &rb_entry(pnode, struct symbol, node)->list;
+		else
+			entry = &sym->sec->symbol_list;
+		list_add(&sym->list, entry);
+	}
 
 	sym->demangled_name = demangle_name(sym);
 	if (!sym->demangled_name)

base-commit: b99a5337da3c847db216476d645b69acd714c3ba
-- 
2.98.0.rc2.307.g244b56dba8-goog

