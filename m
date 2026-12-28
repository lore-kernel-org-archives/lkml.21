Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798444838;
	b=y4hxnR7M9Naq1FqFUaf5ins2tBE6tp+Sb7SMUANMb0nzRwN0xTwKew6nJIP3VxnVl75B
	 ktHAl2YtLBHhS0/8mRyWqYF1BWpWugQxPFcvkwiTS8U/yssC/ZFcR2yRiwqJkj15G5DES
	 IV3vj8AAYESs9IPEvxtuyBmRlvZZARXIEDt2gcATXKiKH1BnEEGoL2Lfb8XxJmlVAgSRT
	 C/9+EQZM0e186XeshMK0NeT4jxgdgVqRnjD1nDMBN26wsjNxvMTgHSQoW+reW3ayfG7TY
	 f3Zn281U+d+2Xi1sNTUg6Z90AD7ppVE0ZseFPiXS8S6xX61yoovb7kygKVx4KzdUblA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798444838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iJbqt4sMRf8Gj14NYAmorRW8ORwxkHLXS4OzSEMH1Ag=;
	b=sJdk+ToxjtLl6j/i5o92wNEDFnku7jqWkOFXa1VEwBIaugwIXvVxOI3JcQP5vkVjr+HO
	 qHamZcu/1xSYfmfZaLKAKz9Bx11u79L9s92iOXgBOvGNgWbhp4Sba+ZQ3cjsXbCFcxTYq
	 FZ4kqFB1os+dGg86a4SQPS96t6Vto7TKZQgaIn6OBI5Z6LzWVihwMYvw/riu/Pk3g1ErH
	 RKckYmPNDZpj1KUvyevZraz5+eMK59MuEH7IZ6cW2uX83RQzRqyS7UCNtQ3vDvW5ihRBk
	 zPZyJt2qDuxaEwHjPwrwQgUr7QtjSQLSD1DDgklTZGBjbYzihp1jJTyAS/lK1/armCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GwetNYxP;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39839606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39839606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GwetNYxP
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b589050416so3128301c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 00:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798444837; x=1799049637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iJbqt4sMRf8Gj14NYAmorRW8ORwxkHLXS4OzSEMH1Ag=;
        b=GwetNYxPSCEw8zkFfenbqretO0xcJaWWMrr8ZSogCeMyoCNqUcAqW34FU7/Gt3aUu7
         PeRbLzbfiSxHabliq+odEsGF3JCU5e18ekKlt/u0WlKk7O9e4ZCSxlxycy+u3lnKoKfs
         TP9j2BAkL2m98bQrJLi159BZMmnocTRCvEI7V5gLo3wb+Bkjy5XUgvT4G70lXGjhtzX+
         52siZyiTobJxkk6MQl98CYVFIvbIAbcjfmJFs+LMkpd/KPU4FI/P5sq3LzMv8hBS8WD6
         N6iKcarVsqrRZDLv9hCxqYnEaT0KsobqfCdnrTqnOvyUIl5nhQiy2ITnVbHtz8zmNpGF
         zjCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798444837; x=1799049637;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iJbqt4sMRf8Gj14NYAmorRW8ORwxkHLXS4OzSEMH1Ag=;
        b=OiiP/6d6No0L8TPrw9hpWMiE6A1zYQvlkpR7JO/h1kxL+/qUuZlGF+LPSSxu5NF0Vl
         gjssZjtqDYgTdWFwE3Jcqa7G6GEwEY9vgTBetgGqJ9Hu+os3Qejnt1m5gSVXaOjdc3wc
         jx0YDbMYhaIM9hAUoy/QxwDq+ky3KkS+RO2UGuiYnAmPpBtfGY4ygnWClxUDCbHeqyYY
         cl41G7FqAb3H6WVNFl79ddRyTk///S+kPlctYuddUNYMWxIW7yNZIjz1hfCt7J26PhMo
         +9r9SGWn1oEdO76f5G9d70wDRQ+kQitI4kTUFsOhczLlfNcrtKxdtVpS0I2eWy6SZRy6
         1NUA==
X-Forwarded-Encrypted: i=1; AL+hErH3H33dGfisVBUkQ5qzjukCQrBqj3oDVIVquKMpU6vwegwTjlXAjuG5Vx0KwIcct3Hbc+lxLPeVa4rL97s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWmDuhO2/PexwRRlq8rmCanyNQ0EylbBSPjIzf3mYxt1UrUCaE
	gU8iKbzly+pRVuDENLzGB0Q8ubd268jGJ80/76B0edmGKYZDAol/0M5V
X-Gm-Gg: AZFdTZfhhJbaNm6WtSO7cjLsI5Cc0IVSZKI/M/oKfq5Bg/TCDaz9rpZBNX2uyKA+GR8
	M/DQ4Or+sCc2K7p6Xd8Qr2zn1Ud6u00efBMhQxkgF+hG5l9+Xxop5bBD91YFNnUwuVsWBchZIT4
	R7CXarBIQi/GsUOGwfLRlLDI3klRuoI8ywUSKnI1wiQ+w6iP0PScam+vENnIhZ5Dn+Jbdc1Sq0t
	JPf89YGr5+wal8++nZe1UUK6j8q3QpbJCrM7r4Wc3T9xDboOcvRd4s0ZT9yeP4zTi89nUbMX1iE
	/uKZqweFJtMFDqRG6z68a7/6Hzt3n5DoLfBzAP5AIA/t6BSMPMRf9N8gPqNvhE7ulpEtYjer67T
	Fp04z7bf2OhrYl2iqhMsoEg/792LTZ1/LsABmk/aRio4n0E6H7vJU6iye83VG7RcNJnNv0QlLW8
	w78IQGwxUJdml0KRTXA+JiIRv+Cr1thyDpcYkru0S3qHlG7IK1nO6r3c2v4PBAccTknlIFX1zzR
	h2N02mflknzN2ZnjL6NduLam3MulPrNCkgLfzHWBKRMQruihIZeP9cnUIxlX3D8enwsJP7Amc/o
	hGwHs7z2dngKxtBtsYg2rcH5dv26zWTp1NRMhE+2/vZjDA==
X-Received: by 2002:a05:701b:4506:20b0:1b7:8093:dd17 with SMTP id a92af1059eb24-1c9b210df1cmr17096423c88.1.1798444836978;
        Mon, 28 Dec 2026 00:00:36 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm80810824c88.7.2026.12.28.00.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:00:36 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Tom Zanussi <tom.zanussi@linux.intel.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tracing: Free trigger reference on enable failure in register_trigger()
Date: Mon, 28 Dec 2026 15:00:31 +0700
Message-Id: <20261228080031.3664881-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Both register_trigger() and event_enable_register_trigger() invoke
data->cmd_ops->init(data) (which increments data->ref) before calling
trace_event_trigger_enable_disable(file, 1). If
trace_event_trigger_enable_disable() fails, they remove data from
file->triggers and return without calling data->cmd_ops->free(data).

In event_enable_trigger_parse(), the caller already holds a reference
via event_trigger_init(trigger_data) (ref = 1), so init(data) bumps ref
to 2; on failure, out_free only drops ref from 2 to 1 via
event_trigger_free(trigger_data), leaking trigger_data.

Call data->cmd_ops->free(data) in the error path of both
register_trigger() and event_enable_register_trigger() when
trace_event_trigger_enable_disable() fails.

Fixes: 85f2b08268c0 ("tracing: Add basic event trigger framework")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 kernel/trace/trace_events_trigger.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/trace/trace_events_trigger.c b/kernel/trace/trace_events_trigger.c
index 34943c648fa8..b82875167954 100644
--- a/kernel/trace/trace_events_trigger.c
+++ b/kernel/trace/trace_events_trigger.c
@@ -726,6 +726,8 @@ static int register_trigger(char *glob,
 	if (ret < 0) {
 		list_del_rcu(&data->list);
 		update_cond_flag(file);
+		if (data->cmd_ops->free)
+			data->cmd_ops->free(data);
 	}
 	return ret;
 }
@@ -1899,6 +1901,8 @@ int event_enable_register_trigger(char *glob,
 	if (ret < 0) {
 		list_del_rcu(&data->list);
 		update_cond_flag(file);
+		if (data->cmd_ops->free)
+			data->cmd_ops->free(data);
 	}
 	return ret;
 }
-- 
2.25.1

