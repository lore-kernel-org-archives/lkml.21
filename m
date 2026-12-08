Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741867;
	b=TXQfGf4pYKACWtIiJvVLJUSOg+Ch6lIJurKDrOkMMjPKZLl8KEFYmZ07GWglFeyiVNOP
	 uAdXyzBqneQLAgr5OYcyJf46ZT+FKEfADhti8In27YmEKmMjevHbGfSC3zxYTcVZhk7zO
	 KWHk1bdvfqT+KxBRdK5Q4u8zrwQFksgxV+L6MrR46PfKk818RRTj9x4fgh1olxuwv3HdL
	 qvNIYUrsxDrILd/VjeY2Evn63Mx5Se6oFadsOpD0eixVk4IUGYHFpKHpLbeoninD2Htii
	 c16LuHjZEle123e6VRE1HAWXFFJYNkdbcj6nD6qs3Xie251bqcGcxVKgaB+ZOG/MhjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=dZmnfinyQUFKUNkPFREiU600gtd5czXifo3jX1lTBLw=;
	b=RloI4d8Nd1NvSDpbXUJXOm4J+S7B2Z5bh3IEd/tZLeLTVo3FD3tb2HBKFDIntwwab4DN
	 Orp+D6rZYVASgtEckoZIXELIp7C1IMfQJ7fs+4oMrYykGoiDW5HdtxM6Z+xpbS2XZwkPv
	 HyAW1suPs9eNxSQFTRLGCykv91qHrviTBZXAu81wqmHN1T8MlXbLWZRvviFpADz18Vp0B
	 yk7h4Lomd+IMX/QM3OREZnTm3Wy31yFyCHe2r8WjS7vkGrMemuQoNtJsClJM++UreDGKR
	 +QGzPyUszHL6F++t/4cArj24+SG5Xv76NI2Q4RXrJdoBQQv3wyOc/9azMw6Gg2zmNTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JCV1aMp6;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16FE8606A687
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 14:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16FE8606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JCV1aMp6
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c557d82fab2so65117166b.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 06:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796741865; x=1797346665; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dZmnfinyQUFKUNkPFREiU600gtd5czXifo3jX1lTBLw=;
        b=JCV1aMp6zvz2ddG1Ug9gqkfEuRRYXT70gtzU/T0yEiS1PQ79qRrAx9lOkAIioDmwKo
         nCYIqy7IWLKECQ78gvug+y/9bRjKuBH4drjsw0Pca10F4+mxbefLQg4ofpn/gAPzQO6Q
         z17pe8b9BbsPk4lMqtV/FiQciF73epsmfx3qkETkeMX9PvoHmeGXWnNo1t/iXa1+aABx
         7Ep/Ysb0ckWsY9G3JY87StOXeK84PszzFt6/vU+OK0XF45NP4okULcdPyQykafTYN1x6
         bu6IDwIkTdZV3R3e8ZhS+34LLowjCvkstlOozXqk9xn067PkJZYKbGjnZNu44PUYhhdS
         fIig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796741865; x=1797346665;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dZmnfinyQUFKUNkPFREiU600gtd5czXifo3jX1lTBLw=;
        b=alN+w829mypIHehTeE4C1LZtRcXWnClOPbZgr/UlKtelnCaOkNXBqZlb7nJQNb+RXl
         S62AUCnJXRd60BNwLKQsRs9UzWyC3K5QArzYRAW6chikG7Z/WAO3duhikdoR0dQ49end
         1/NVRcwxiUG/juf23yyB09A27904NOH9cFuZ00cSef63WsT8zTr8yM0MVHQhjQ4pB1ca
         q85D7yhB9hPG5MNY2k9DrUGv1R0sHe/NX8W7ryYkBlG0c64s/tiJcuYX7jYbCefa+dg0
         KV6fREK9qTav0s56mLAGg8tTTR20o9i0hQnk6BAb4rf1gkEtBCl8reZJZfkWr4nAgfSp
         xt0w==
X-Forwarded-Encrypted: i=1; AL+hErGyRHkcCgfNSWsw1YaE+EaXUkmEIxHqJweOGlsMB3IcyvmJgc80RzsdU70o1Vssyc3X64u55vEnZy0th84=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GyqJKASNYhYvE+rbHPSJNG1EDBo560Aaz+abnQgcrCGPFW5v7
	fD5F8LFmkXQo+aKw/z+siXft4I/UXCBEMZgbsgIWTgbHRwG8FsTX5kaG2nYNYcs9tiNznQ8cPo4
	82g==
X-Received: from ejuu26.prod.google.com ([2002:a17:907:c6da:b0:c3f:c35a:7704])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:d54a:b0:c51:45a:1a5a
 with SMTP id a640c23a62f3a-c5576228ab1mr230878966b.0.1796741864998; Tue, 08
 Dec 2026 06:57:44 -0800 (PST)
Date: Tue, 08 Dec 2026 15:56:47 +0100
In-Reply-To: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261208-mte-better-tco-v1-1-58c53f87610a@google.com>
Subject: [PATCH 1/8] arm64: Clear PSTATE.TCO when enabling user MTE
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>
Cc: Vincenzo Frascino <vincenzo.frascino@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>, Peter Collingbourne <peter@pcc.me.uk>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On kernel entry from EL0 with HW KASAN inactive and user MTE disabled or
in async mode, mte_disable_tco_entry() leaves PSTATE.TCO set to avoid an
expensive write, as it assumes that EL1 tag checks are not needed.

However, if the thread is in the process of enabling sync or asymm MTE,
set_mte_ctrl() updates SCTLR_EL1.TCF0 without clearing PSTATE.TCO! As a
result, kernel uaccesses miss tag faults until the next context switch
or another syscall i.e. the only potential missed tag accesses after the
prctl() is a signal frame write.

Clear TCO in set_mte_ctrl() immediately after setting the task's SCTLR.

Cc: Peter Collingbourne <peter@pcc.me.uk>
Fixes: 38ddf7dafaea ("arm64: mte: avoid clearing PSTATE.TCO on entry unless=
 necessary")
Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>
---
 arch/arm64/kernel/mte.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kernel/mte.c b/arch/arm64/kernel/mte.c
index 850bcee21e77..a089676e6280 100644
--- a/arch/arm64/kernel/mte.c
+++ b/arch/arm64/kernel/mte.c
@@ -414,6 +414,7 @@ long set_mte_ctrl(struct task_struct *task, unsigned lo=
ng arg)
 		mte_update_sctlr_user(task);
 		mte_update_gcr_excl(task);
 		update_sctlr_el1(task->thread.sctlr_user);
+		mte_disable_tco_entry(task);
 		preempt_enable();
 	}
=20

--=20
2.56.1.987.g2ec0ab4260-goog

