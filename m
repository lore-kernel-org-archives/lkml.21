Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343064;
	b=DL97X80aJd4la7H4H1wKOsAOXIMLxIxLHfB0MwJMaqbGjFy/4/xYchtUHUEjErnHWGPS
	 x+KlAIb2FnDaui91bKqpLW34TiN6/rdWqSNNyP94EsL1QPKB6rGy4x6CaB9DR0Q225Sww
	 7P33MjAKiuMJBaRn0IQluMvb8pJw/ZYcIHq6A3Fcc15SoLKoGFaNFnjyEQgFGPTGypFcC
	 y6ZWokv1V6mePh3dRxNwIT0D70SeTpjqvzRImFDGDsiuxOj6stQ197JE3/ua0fMjBmr52
	 BAg+IBtz+dcLP1jJVJU/4ZexgMdfuX7WdSUbOtQ4IRHjxDrSAZOUxt/szadPlYZVq3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343064;
	h=DMARC-Filter:From:DKIM-Signature:DKIM-Signature:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key;
	bh=i2ZyJSIKnsFUvoVvrc5lsPZbXivIGRf+TehlJSOFXyU=;
	b=MWUWoueYnMdks2E1lI2qIsz07NcwYxhMIddSNHbfr9bTP6s783WswgHK8r7tuvJ79bLH
	 EB8F/DEmy+fWGW6Ms1jEVJ3ycIJIbz9Qa3LhGkfPUYfUBswfx/8ohOXhJx5n2W35lTiqp
	 ZdlOmdPh4+p77MR0rdU6cxgm2k1fjmUq5MM70tAIJfkJhgM7wK+PD9OkXlJ6oTlOn6tzM
	 +9cE3le09surPf4SOn8ilgB1KRVoqP1kJZcDi2lbixxMdPQbCuaG0MAyjX3iexUC0Gv/i
	 EIG0/lAZzm6qFdbC2aGBX2Al7w5Ngn+SR7AoQu6QMHJzU/Varomd8DMOzb3L8Q+F46Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="Ny/ISx+g";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=XHBo3aAz;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85B9606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E85B9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Ny/ISx+g;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=XHBo3aAz
From: =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797343062;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=i2ZyJSIKnsFUvoVvrc5lsPZbXivIGRf+TehlJSOFXyU=;
	b=Ny/ISx+gudVfxeh+xkrVUuFh0onHBqUS5PfBda0yWlyCb5quhUbohHayaRNwh5X6/eROcd
	4n7vhDXUN1mtIYpoLLHwjq7jKNHTvyX7ZCav0T0ZcUwKNjQuHyJWEbjw7SxoZyiYgGlJWp
	qaQQTeOvsl4GkxIuJ5VV3g/x3Yz1Vjk/D+h0paoqDsOPT92hZlUVs3FHBh1BaSWwb0r68q
	zQsQm1c9Cw9jYPIQiRxGIKqxncXfvpc4HXPBNoJazliZ0yxw7i7NAE0777Ue6WeNO2kuxI
	D6gpmHSI9FLsKawpBxGi9pt6lg1HSfviSZJ0b4vcoHWKknQynF83DKVVG3hfSA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797343062;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=i2ZyJSIKnsFUvoVvrc5lsPZbXivIGRf+TehlJSOFXyU=;
	b=XHBo3aAzjOIuYsnWdp9Mg+UizNBtrg2Ya96WjCPmU2e7VjbCLouhPLaHlv2gFbwWW1pesi
	VQZxRwta4I+cHYBA==
Date: Tue, 15 Dec 2026 14:57:28 +0100
Subject: [PATCH 1/3] scripts/gdb: timerlist: Adapt to timer::state removal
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
Message-Id: <20261215-gdb-timerlist-fixes-v1-1-4e7bec781b78@linutronix.de>
References: <20261215-gdb-timerlist-fixes-v1-0-4e7bec781b78@linutronix.de>
In-Reply-To: <20261215-gdb-timerlist-fixes-v1-0-4e7bec781b78@linutronix.de>
To: Jan Kiszka <jan.kiszka@siemens.com>, 
 Kieran Bingham <kbingham@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 "Peter Zijlstra (Intel)" <peterz@infradead.org>
Cc: linux-kernel@vger.kernel.org, 
 =?utf-8?q?Thomas_Wei=C3=9Fschuh_=28Schneider_Electric=29?= <thomas.weissschuh@linutronix.de>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797343060; l=1051;
 i=thomas.weissschuh@linutronix.de; s=20240209; h=from:subject:message-id;
 bh=/3ZAGFTlqKNqwEh6W96ec3aScV8ofdpNUFyyQ6Q1c8s=;
 b=+2Kp7+AueFQbkfGEmDDevLg7MwShjGIdtGXT8djlCOGs8xhLVKpUu1kw7ABv5fV08YuSLurtr
 er1sGVm8wMuBzzwFIgs6rnwcPbOwP4eLSet+XLHQ6XrFR28YOQi6uc/
X-Developer-Key: i=thomas.weissschuh@linutronix.de; a=ed25519;
 pk=pfvxvpFUDJV2h2nY0FidLUml22uGLSjByFbM6aqQQws=

The 'state' member was replaced with the 'is_queued' member.

Adapt the gdb timerlist to it.

Keep the existing string formatting, as does the in-kernel timerlist.

Fixes: 22f011be7aaa ("hrtimer: Convert state and properties to boolean")
Signed-off-by: Thomas Weißschuh (Schneider Electric) <thomas.weissschuh@linutronix.de>
---
 scripts/gdb/linux/timerlist.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/gdb/linux/timerlist.py b/scripts/gdb/linux/timerlist.py
index 744b032e4d38..46dcd8644766 100644
--- a/scripts/gdb/linux/timerlist.py
+++ b/scripts/gdb/linux/timerlist.py
@@ -36,7 +36,7 @@ def print_timer(rb_node, idx):
     now = ktime_get()
 
     text = " #{}: <{}>, {}, ".format(idx, timer, function)
-    text += "S:{:02x}\n".format(int(timer['state']))
+    text += "S:{:02x}\n".format(int(timer['is_queued']))
     text += " # expires at {}-{} nsecs [in {} to {} nsecs]\n".format(
             softexpires, expires, softexpires - now, expires - now)
     return text

-- 
2.56.1

