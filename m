Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343064;
	b=FIZODuGM/2DUy712F6J4p07HGYtZdj8ApAGIf53uZbi96zX5beczNYhVPbJno1sVvXTn
	 OTI1qNBaa7McRoTaoCxc13kF56hl9JzX8Zh1uD5kOncMuvcaoIt6fPfvees0u7e1FPi6i
	 ojHRQ+CTrC540qdA/dMaJ5a2ow7pIV/uO8E1PaTwADPPYzfpNSQFMyC9rmJc37023vTpz
	 bxOfbajKgvCaiR+jGH3RuWugDISXeYgY5Su0/tNsI30u/BqiQw1do4O1uLJDynBBfxFBv
	 712NqYUzIZaRbiVWUvWvOlQ832+suKw4//km98qmud+9iV7O8mi/d9r4tc/l1zflAag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343064;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Developer-Signature:
	 X-Developer-Key;
	bh=BltzPFEVYdRh/doaifCjXu43eDjcPuFkdVe4/mG/0uM=;
	b=svS7KG5uMXESJ/r7DacEC9OMPTHCHwg+fWjoGieAswqPPJkSbHQkzFTgkjLtcO0LR70U
	 46ekQSXTp+Y3mWQwTXwtctENxXbN3kt+zaOnRmiHa4yslp+0qDG4laqpZ9SYMwzerXL4A
	 RN7TveQh/Ece1h2ultIW+vCeub17P77cd9iL/pRRP7N6oIEAsYEipls7gKCexmOxxWRFO
	 fQam/oE7HNyzmF4QqhaOQnDBXcifMoQVW2XyKcrbDY8BkZ4QdXUI+grkpl5jie3J7Apf7
	 a4j+nPNNUSavFnuoS5rCCdQFYIvRM2R232qnQSrxXBxn/Xj8G3SB1NXx42FMSiF8XAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HhQAc8ZY;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="IE/NHgtp";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6314606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6314606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=HhQAc8ZY;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=IE/NHgtp
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797343062;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=BltzPFEVYdRh/doaifCjXu43eDjcPuFkdVe4/mG/0uM=;
	b=HhQAc8ZYJAGa3f/sVd2XtjoTg77g77g15gdzIKa2ZepZ48GRzNTL8O/0CuzZ8V5BBzw6i4
	GTjWBl90mvvSxD8UQA+o+HqnzlAPTU1DMm+qf6alKxSIg+DTa1X+H0YJMlg7vtBm+TJqt1
	4fi/biWOZWCoBocIT8ROR8B6/a72HHx9Rvd7mgLWZJbIDWFC/JHOP1zm0WRuSq+ZmnIzuk
	0V/9vDwmmjD7V6cjKK1uHU8xmQkVa3wOONyQTxpmv+zkb3R1bx/PDlp8OAZK5ZwFJrzCcP
	mWi8OJ+AgfK3Rn8Ul6smvJFtSCWadlBUgID6T6BmqDeWQPWwk21/R4769p1usg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797343062;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=BltzPFEVYdRh/doaifCjXu43eDjcPuFkdVe4/mG/0uM=;
	b=IE/NHgtpgv8+cG1jAOB8h0lJLorCv9AdEn+tGzub5BNYkswd/O86SSVzz5fhNXQzohTO1G
	36aLPWf4dRigcKDQ==
Subject: [PATCH 0/3] scripts/gdb: Fixes for lx-timerlist
Date: Tue, 15 Dec 2026 14:57:27 +0100
Message-Id: <20261215-gdb-timerlist-fixes-v1-0-4e7bec781b78@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBCF4auEWTtg0hrBq4iLNJ3EEY2SiVIIu
 XtTu/x4/K+CUGYSuKgKmX4s/E4d+qDA312KhDx3gzkaq40+YZwnLPyi/GQpGHghQe/dYE0IYzg
 76OUn03/o4fW2W77Tg3zZrqC1FcWmyBh3AAAA
X-Change-ID: 20261215-gdb-timerlist-fixes-cca362ff4f7a
To: Jan Kiszka <jan.kiszka@siemens.com>, 
 Kieran Bingham <kbingham@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 "Peter Zijlstra (Intel)" <peterz@infradead.org>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797343060; l=840;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=vg/cil+2DQEfDQXFfenrI+Bffn4ESMgXIabDNS2C6zM=;
 b=Ao/DSJV8uNBpqeOvd1eF8rkSjVPxLdSncaG+8wtXFmXbLJAG2R2c61gFMchwgQzqMpsMYhacF
 ArIcvk1kYozCUtpY/2n4ea6DEpG39fi9HDFgcduwHqL+0MmZF+NdnDc
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

Recent changes to the hrtimer subsystem broken the GDB lx-timerlist
command.

As the GDB scripts do not have their own tree,
this should go through tip.

Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
Thomas Weißschuh (Schneider Electric) (3):
      scripts/gdb: timerlist: Adapt to timer::state removal
      scripts/gdb: rbtree: Split out the rb_node type conversions
      scripts/gdb: rbtree: Handle rb_node_linked

 scripts/gdb/linux/rbtree.py    | 18 +++++++++++++-----
 scripts/gdb/linux/timerlist.py |  2 +-
 2 files changed, 14 insertions(+), 6 deletions(-)
---
base-commit: c1b96ba87e3caaa701d6dba254e58db7cc3c99be
change-id: 20261215-gdb-timerlist-fixes-cca362ff4f7a

Best regards,
--  
Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>

