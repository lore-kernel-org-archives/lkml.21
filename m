Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677542;
	b=QIwpVAU6WdvZnQMwth8AzGrngoVkAhs347n3h5/1bgXqDhHpKR7o/gAUsiGhisODD1YD
	 IYKXRmh/VJUmurXg0Td3GEPRzdjVmI/VpVEHYFYK5JLJw8tMPQY/WDML8a3laB1rLVEMf
	 wj38Xw9BEbZDghlupADNKcOmEXuU88o3dTop4/vrEf1XArUHt6P70Yhb+q2fLa1n5wmj+
	 WrBQsLTIFagGPzJTDzRoJ3BGvSsTJD8zXHZ5Lr2y9iw4HFKd0k2mpw+VMqDvmspGo90ym
	 CTAnn5MISH84B17Bd7PmPm8VnS18+zJInAd6+MCU0h3cKehJUEiz/4TpsW9fG89QE5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CBHgVM20BfkaPCQasJvxwIHa/yBgne5DdUrARICXR3c=;
	b=nb2ijp8QjUhOGfH1+1FB/oKH4xKTXCHDeD0kAzr5t6u1afGcUvr/0hIDzs33o5iT/I8q
	 e5mUSYCnlazw+pj3Z3cGrqklzcrwWlPxljvmK0+cieA9mHA5pgneGGfbwz9IkoPsHnb+X
	 DACuR+Zs5TZQTxjnR9oNzG8/v+5YZF/WfLG7n3oQdYBRNgnsHPy/XGI04YuYT4VW20wQu
	 yFTm7b9P6x5e1iPBPML4JiFMmOqHqe6f4j/cMQ/ewHC3Y9XRrCW0wKfhV2bUK42yBIXwu
	 +pnD/9nL6QjroUpJ1AxaJeOtQeUeIeEIRw+hypptQ/GWSAqZ7ClCaYy/mzJlIC6Zzyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fz2k13/f";
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41E58606A31C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41E58606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fz2k13/f
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-9213f004a14so54704106d6.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:05:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677541; x=1797282341; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CBHgVM20BfkaPCQasJvxwIHa/yBgne5DdUrARICXR3c=;
        b=fz2k13/fAKqwWX76CQFailStPiSunT446pRCdD9MLSDKsH6Fbrm7XOqvU89YdS6D4E
         aYGmZpr46P6QEIRXKLk1MG1MW3aFkWAXi1TGoNoZ5rGIjFP3e1Yme+XxBxtpXzk+pQXo
         ziOE/M+poKBq403+haG7JP+LsEsJ+s9LTkJ5aIZwN92RYF+Xb+OW0RSE5TqV6CJmN7Jl
         ryUfb8Y/I+KPaEQITFhl0ysof5tnYnXm+DKqtcBCxZ7xemaTZ5rkZHqFAAm1no4wB+ja
         l1gEu6Ym7ts7x+Z0zWSZ7NCG4coh3LB+xwQPeeNKnjMlErLuCJQNmd/SVDV3CxLu76lW
         OXgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677541; x=1797282341;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CBHgVM20BfkaPCQasJvxwIHa/yBgne5DdUrARICXR3c=;
        b=yssV1/NdWMCoYdlYwNq8wt07+PAKrfPRIuTSDBJVFMGoKblnyAdMVl8CEDDmDYBjqS
         6Cy5ZxEdLnZKPLvqUwJu6aL4pgj0n9w6vUjO+LgE9WleJO3GUXPmPbl+W1onoi1Yr7AU
         J+U2uJx/dfBuC/MK2gBIklsW+MSlRjZH54f3xb6AOW4tLi0j3M0ZkFdjSUBysD/IwvJ8
         b/2OHje/RBKigFynwe0haQkHjAzbUi1XqDFcEet0n9U9AkN9JR55H+HhLrk9mYFUxXax
         ZgRY2o5RxHAlZjLcQFApQ50Yp67flRVGPokt2qsCMmuqn6TyGBdeikdo2ERKM2i62Xzf
         mcIA==
X-Forwarded-Encrypted: i=1; AL+hErGLOCt5/Kb585BA+SmUxkrV0yVbKsoOBjSxG8vGiRXNedtpwUHPYFLR5aw0aW1KFS1quB9JnDj0yEwCOoc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+xIZyocBilHAVb2nta6yZQRqEtQ5Ojj3n7BoK9VsUpo60Ptp2
	7RfQVP80h22sct5Cp8TDgZ8lBzjQyHoso0cw0iCZ0Mzr+sn8YKWZCuSn
X-Gm-Gg: AZFdTZfMunpeuQa3C2UfwLE+Ldm6nl9f6YKdNvh/QAaEcMV3ZJ+a/tpWCm60pOFGz0X
	eyFcasF9d5SmLZAFyhdbgT33jumgwoTvafOOvV2eAaWr6z0LdIemSY0fhguZnhDEXj/o9QvwJg/
	KqG9ALhElkI1658slnJds8EDI0QZqvw2OPG1GqrJ9G/kvywI8O94KMqCbth0GLZsm5EweVbOTb3
	baO4tHZFLFAAXKw4FaGRpZH/JLqJYfxL+ocydaruI0G9xZ0oKTOwdyoSuXx/quEkIHSxUqacKfr
	3+f4R++0ttr7Yt2QxXrVCwMOmx4MzglaIV5OE4jH2NzyoPAQYPffhjhpHa1LVUEKAfeeE4qLSG9
	GNGiY78HRRjoSdm3On4VIL2E6S0vbrWTr3U3WOTPk0e1nVR0otJgNTfRC2LuijSm2cV/c71UNGp
	ANL6DL0mJobM5Eo9lxm1F83wVNGTDc5TeeHB71dGme4PK24g+gcDGpQ7xtWd+6tQl/PP7MKy8Fe
	oj8PL5/l8LK8b2YlMCRn2pByAu3wZ/cQZq823ekxnDkrbelstQz6xftM2rUim5fwmUmzBsBxGyt
	JFZznovKhppMPnbs8qzsaFuXd/b/374mhF9rLEqcR/B8oHJYnyzhrUbphjye+84nPCfgQdc6B6Z
	j8Z2Im6OenkKs66+dTaHv9ErOGkDu9EQbS7bhrw==
X-Received: by 2002:a0c:f08d:0:b0:921:efac:ba70 with SMTP id 6a1803df08f44-921efacd8a7mr122434796d6.25.1796677541047;
        Mon, 07 Dec 2026 13:05:41 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([72.29.204.230])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e2de8sm99716846d6.3.2026.12.07.13.05.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 13:05:40 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	x86@kernel.org,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH v2 1/3] llist: add __llist_add_ordered()
Date: Mon,  7 Dec 2026 13:05:32 -0800
Message-Id: <20261207210534.47295-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <20261207195038.15302-1-evanfengff@gmail.com>
References: <20261207195038.15302-1-evanfengff@gmail.com>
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

__llist_add() adds an entry with two plain stores, which the compiler
may reorder.  That is fine as long as nothing else looks at the list
meanwhile, but not when an interrupt or NMI handler on the same CPU
walks it: the handler could reach the new entry before its next pointer
is set.

Add __llist_add_ordered(), which sets the next pointer of the new entry
and only then makes the head point to it, with WRITE_ONCE() and a
barrier() in between.

rethook_hook() will use it for current->rethooks, which the stack
unwinders walk from interrupt and NMI context.

Suggested-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
 include/linux/llist.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/include/linux/llist.h b/include/linux/llist.h
index 413249764f7b..129f38ee6acf 100644
--- a/include/linux/llist.h
+++ b/include/linux/llist.h
@@ -270,6 +270,14 @@ static inline bool __llist_add(struct llist_node *new, struct llist_head *head)
 	return __llist_add_batch(new, new, head);
 }
 
+static inline void __llist_add_ordered(struct llist_node *new,
+				       struct llist_head *head)
+{
+	WRITE_ONCE(new->next, head->first);
+	barrier();
+	WRITE_ONCE(head->first, new);
+}
+
 /**
  * llist_del_all - delete all entries from lock-less list
  * @head:	the head of lock-less list to delete all entries
-- 
2.39.3 (Apple Git-146)

