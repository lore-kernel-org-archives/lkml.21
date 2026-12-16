Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383576;
	b=5k7Wmui8LiYB/aBSmQ2J39wH7CH8+thNiM/zUilUa9adtbTuHGsXgdNDGcPvskZIOOIV
	 4/g99mSDp0HQq7YOX/azQIsCIz2hs/dAxMMaE1CVgy+hfFAyiGqqjdAhgw4Y3eHRgEwFI
	 5KTUfsn7QHcG+YUHzUbuTrLyUWQsfseyo8zovR7I2YZFBD7jY46CjFcrI1BlEP2A6ewY7
	 MjfrO0DKeWanYwES0+ZariporvLzLhVX8Hojr6PgFWny3mnE7JbEVA7T33Hly8LScAuBj
	 bT+Zv7kOdmOSVPwcHKaQd7MpriMbN366EVsCT9tPuPwBawaui3MEYNkHxOknL1tlMBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=3GyLW84ZNcRjZeMYyNrpjUp4MYU5KZ770wdsQwb5X/0=;
	b=CNnBvUJLNKK6lyUs/+HLrCoP4jwK3RsIIM6OF8IlrdnlRRnfO3ogyiIvYrf2+a3XQ2Z2
	 ZBLURKAHgT6e28AWCBm1GplcYdaT06WpbeYtqDPyIH/vOUIZIOnrYo2URbDJgi7hjdABV
	 TggPDBX830dx2XtXVtr3knRoVmQKGHlpA8VBF3VrbaHoIWw8Vm5XOG9iVw7wV4sZG3lA9
	 +RuZL53ma0BqMrSeeJaO+aHwJtdeTyKwuwx+Radv4QKdFbBm4fze2kqTuehf7PGPrjAc0
	 X6RV895ag0hu8FYFakvwCFFzqV+f8hQrm08T4Sx26ikxB6KJ91hJGE0zoXOuaTTgOaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4bOwb6Y;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE711606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE711606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T4bOwb6Y
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-86473d9d91eso699313a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383575; x=1797988375; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3GyLW84ZNcRjZeMYyNrpjUp4MYU5KZ770wdsQwb5X/0=;
        b=T4bOwb6YJU2nDHtIls0+NFOdtga6jcBpj8q1pu/nUrinZfuZ0kLDPXuNJuQnD5engj
         4fFVmcG36Ii1uBDpgcT9nIQ2knu9W0b70m6tOB39X0XYp1+5XYjXLAqzCmuRFfkZGobQ
         dmExf0+sQ9P7WHEgytfpOcU/8ACG9z6rKhcmPlOfoj2+79IXiEpw+9U4PIZX2c4jAPzB
         iy9wa7hRCADwKc+fHUiCz8Xwj0ABF86ZG8Oem7qM9R++bBxyxadtTaQURvP105tuSM+H
         YZlEWWN86lK0w6ou8eSY5pdbLSQJH85yy3MK/HtZgbOlr1aXQ+EfOOj3KNnAlmxImDWX
         tjeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383575; x=1797988375;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3GyLW84ZNcRjZeMYyNrpjUp4MYU5KZ770wdsQwb5X/0=;
        b=sCy9iD3kIHAOZhX2J4NBGULR0CfE8EBCHVn8j7eDQz1IfnZzxPMdkfSnxKz1W3s6Py
         nV686zrTUJCerkcXgUKqe3ILsgBJpTDDb9r8PMBw640eI0y/Sh88gB1gnJzS+maveO/z
         Oi8cEuplm7KuRoFEQnUyjAztfukFA2NMNYSphfetHwONraIGPfd22A4PqJ6mqhtZurxC
         cLAWTEMBSjZ3QNl405F0+OOM9LsaeBaqz5MM47lI7o9vif5PIGQRQQPg/FHQ89Vfl7X4
         oW+jcZLNdmLV9kchGhRi9SQVYwYvGZ5n58xhba2jTZTlVe02y48XkVF3WJ0ZSz7ge1w5
         /VuA==
X-Forwarded-Encrypted: i=1; AL+hErE2MlxllP6nYxQgFKNGlKU45z5LDk0uTlyL+5vmsHvsdw/LGxyXwZvlay/Jnmia4G6RC7ixrezBTsFwdHI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZkmr1cVEDWvCqBThL8+ceFGCtp41Ulmdiijbtvflpt3nIrN5r
	s2TNU3S4Nay5eXmZw/Srkuh2C+2hBbf6N0+77BYsL7oUAbH6I0JBnEiY
X-Gm-Gg: AZFdTZdGBvVSahH4wKdKmV0eMpVSgYlu7LXmw7aAiHf01fgTW3+t1VHY4+2pFL9gxke
	LeI8Fycvnw3RVf03EbWMRopV4B4kX5A/+t4Ps45OVKvQ5GQfzZxikqB+hTnsDmcK+rlgBWJ8xex
	UZ52fehBJzRJ5g3CZSd/zjpEbbEmYEJ4tiAD3lp1ifJcTCbcGyY4PLndm28Swfm0xsBp5gm9pXD
	FMua+xoBgKwgIHTGRUssh3OdFyK1mdR7eNAayjPhYv91jPtZfuZpYnG00jqLiL91YbmrvIDWonl
	iUkCFmVNDP1tG4eJ27AMSCZFUb7kiJDPIe0QJM3GTSye4DaR9n9Ou33ClDu//WYh1odFt0sjrtQ
	jq9ZKiQiL+xhmcxcl3htbhR9gtf8d5CrdcqHVCFwiugTf33BXJj+HHLvIBZkl6F0uQljEueku0B
	NCbaqpfrgmeLTqZN8oCzqpINlYJ47zCFTYcc5EzNefXOY8tS3SCFsJIUP4dwEkAn9Afg4L7QSJ/
	Fl073n7GsthTNXQeIs2F9H+N9xpZhlMgESfUbS6k02E2bcYoRzoBzGx6CEMLxV8HZcDTDxxr5qJ
	D1e95nebcxrTajWwW5OW0DhsNE+LpInmXgCEVRGeeTq7p4few6uIWwqF9A5A0pdsKK80FIzKoqB
	7VaRDD98W5c5UVxOjGErw8YxRJLnJFMiGGkinaH2SUiCwGcEvH3lXh0d9KtaeGzcdz0TsBjjN0S
	zi/2WWm6oNAB9xYUeDdXLuGo9hOTIqCdJjZN+n9Je/4diMByUwibIw8oyAkpGEJfuXFpcKwLnOU
	a5BiJ8Q8vwGBUBvQxzawmjN
X-Received: by 2002:a4a:ee10:0:b0:71b:1d8c:af83 with SMTP id 006d021491bc7-71fd93fe469mr591946eaf.0.1797383574730;
        Tue, 15 Dec 2026 17:12:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:26 -0700
Subject: [PATCH v4 15/20] notifier: Add an SRCU call for events that cannot
 be vetoed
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-15-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

If a clock notifier returns an error on completion, the SRCU walk
stops before later subscribers can release locks or restore their
hardware. Only the preparation phase of a clock change can be vetoed.

Add srcu_notifier_call_chain_all() for events where the caller must
ignore callback return values. Share the existing notifier traversal
so both forms use the same locking, callback checks and tracepoints.
Keep the stopping rule for all existing interfaces.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 include/linux/notifier.h |  2 ++
 kernel/notifier.c        | 38 +++++++++++++++++++++++++++++++++-----
 2 files changed, 35 insertions(+), 5 deletions(-)

diff --git a/include/linux/notifier.h b/include/linux/notifier.h
index 4eeae9741a6e..638bdba01bcb 100644
--- a/include/linux/notifier.h
+++ b/include/linux/notifier.h
@@ -181,6 +181,8 @@ extern int raw_notifier_call_chain(struct raw_notifier_head *nh,
 		unsigned long val, void *v);
 extern int srcu_notifier_call_chain(struct srcu_notifier_head *nh,
 		unsigned long val, void *v);
+void srcu_notifier_call_chain_all(struct srcu_notifier_head *nh,
+				  unsigned long val, void *v);
 
 extern int blocking_notifier_call_chain_robust(struct blocking_notifier_head *nh,
 		unsigned long val_up, unsigned long val_down, void *v);
diff --git a/kernel/notifier.c b/kernel/notifier.c
index 55fbd2be7407..f9a908116e2c 100644
--- a/kernel/notifier.c
+++ b/kernel/notifier.c
@@ -52,7 +52,7 @@ static int notifier_chain_unregister(struct notifier_block **nl,
 }
 
 /**
- * notifier_call_chain - Informs the registered notifiers about an event.
+ * __notifier_call_chain - Informs the registered notifiers about an event.
  *	@nl:		Pointer to head of the blocking notifier chain
  *	@val:		Value passed unmodified to notifier function
  *	@v:		Pointer passed unmodified to notifier function
@@ -60,12 +60,13 @@ static int notifier_chain_unregister(struct notifier_block **nl,
  *			value of this parameter is -1.
  *	@nr_calls:	Records the number of notifications sent. Don't care
  *			value of this field is NULL.
+ *	@stop_on_veto:	Stop the walk when a notifier sets NOTIFY_STOP_MASK.
  *	Return:		notifier_call_chain returns the value returned by the
  *			last notifier function called.
  */
-static int notifier_call_chain(struct notifier_block **nl,
-			       unsigned long val, void *v,
-			       int nr_to_call, int *nr_calls)
+static int __notifier_call_chain(struct notifier_block **nl,
+				 unsigned long val, void *v,
+				 int nr_to_call, int *nr_calls, bool stop_on_veto)
 {
 	int ret = NOTIFY_DONE;
 	struct notifier_block *nb, *next_nb;
@@ -88,13 +89,21 @@ static int notifier_call_chain(struct notifier_block **nl,
 		if (nr_calls)
 			(*nr_calls)++;
 
-		if (ret & NOTIFY_STOP_MASK)
+		if (stop_on_veto && (ret & NOTIFY_STOP_MASK))
 			break;
 		nb = next_nb;
 		nr_to_call--;
 	}
 	return ret;
 }
+NOKPROBE_SYMBOL(__notifier_call_chain);
+
+static int notifier_call_chain(struct notifier_block **nl,
+			       unsigned long val, void *v,
+			       int nr_to_call, int *nr_calls)
+{
+	return __notifier_call_chain(nl, val, v, nr_to_call, nr_calls, true);
+}
 NOKPROBE_SYMBOL(notifier_call_chain);
 
 /**
@@ -654,6 +663,25 @@ int srcu_notifier_call_chain(struct srcu_notifier_head *nh,
 }
 EXPORT_SYMBOL_GPL(srcu_notifier_call_chain);
 
+/**
+ * srcu_notifier_call_chain_all - Deliver an event to the entire SRCU chain
+ * @nh: notifier chain
+ * @val: event passed to each callback
+ * @v: data passed to each callback
+ *
+ * Use for completion events that cannot be vetoed. Ignore all return
+ * values, including NOTIFY_STOP_MASK, so every callback can clean up.
+ */
+void srcu_notifier_call_chain_all(struct srcu_notifier_head *nh,
+				  unsigned long val, void *v)
+{
+	int idx;
+
+	idx = srcu_read_lock(&nh->srcu);
+	__notifier_call_chain(&nh->head, val, v, -1, NULL, false);
+	srcu_read_unlock(&nh->srcu, idx);
+}
+
 /**
  *	srcu_init_notifier_head - Initialize an SRCU notifier head
  *	@nh: Pointer to head of the srcu notifier chain

-- 
2.53.0

