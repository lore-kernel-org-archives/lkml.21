Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798678463;
	b=zM3/3rcRh3UvdDF83iJ0BmXF3cxqvBpVh/Z5GlBTCIp91VVW1HLsW9yj2WyMd8X3dmBc
	 Pu+CTGk/gHSO/wocffZJeJKwQHw8kR7f6E0izaSjCQndFdydd/+jOaMbjlwO0A+NTgeCx
	 30GwTPiOEPTevIadfqiZYdlloSyYdHfEb81R2fW5x03+TxWe65XnNz+I0TV8374ti1LF3
	 8ws4G/u9+sdxXXnMAGIsID1dIXiKoxpohVCX6/Y8QHVA4Jv9M+Ccef2WUkH+Fg3evLElT
	 83R3agunIJkLB7GR/P/SQcAiAKhAuUroi7RY/DO/ql5UVdg2If/XQa3yIaPZD3C+Inw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798678463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=F/iJI8Nxew0Mu3V6O2iD0TS7wxZUa2lL5mtz0XSau04=;
	b=eL938hr1QRR3lfs79NKDBhJJgU2rTGDXwJdaYx+FHgrOUGNGyHzHUZVJZgtKVtr9C5GN
	 ANNBMrQPNM1lyAxTKbbAEh1SY4W0AS7kaExpGF2D9sPMJhLQ3afDCk2y/8/u/jH/y7hDc
	 pt/gWp38tBKGV29GO93jedOpgf1NASgw0uRaSBxwHcEymm7Xd7o9ALvyXPZ6E+74yH7g9
	 wOJD3xx6AQx6OqEavA7EcDSJgw/2ChkWzelF+d71uXc6uVH9wW3D+AGvYHIxqhAvfr7Qx
	 Udu42uPXxT3jo+s7ec+YV7213PQz6BRAamYxxMmv5TyA+gjWuql9ZD1sQSVKLjhyzsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t836Jg3F;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60B4F60A2618
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60B4F60A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t836Jg3F
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-515e9ea9af1so4659012fac.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 16:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678462; x=1799283262; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/iJI8Nxew0Mu3V6O2iD0TS7wxZUa2lL5mtz0XSau04=;
        b=t836Jg3Fw82cYTBALXUSpkELHQWmzPgYCtC/jhH7D5gjZ2jol+/CTM0QgnXtsz34nl
         uTgUVA4L6LhmM6Mcu+GnshuQ+02G3VJ8JDwMSOBQaGyxCYYnuj5MwMnTwkAYyF7KMwL/
         ZBwOe5DUWjrB1xUNqd78YVelxw+p3eTfQpZL4C06Iz6pE/TVsumHNvYYTiHyvl+9piJ+
         npaQMYb0VMES+5mSBppvsJi77Z69DCTv9c54JCzBGdF6Vak3XkYAKdeIITv9ByiOHIjc
         U9dq5i5uGYBvWPix84QvJaaKG1kwtKdyU/4lMG7YVDMO8Q3jRNv/Lb+/w09StzPlOXiQ
         Wbfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678462; x=1799283262;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/iJI8Nxew0Mu3V6O2iD0TS7wxZUa2lL5mtz0XSau04=;
        b=d669urR/I+PQH29f1gPqS9X6Yki+MYqPS7KhFEi+TUnntfOsh1oVwiTbnMaal6objY
         6W6iholsLL0JrQcvCVmnUiXnQKWr4DvQi6g8owqQH8aiNh2w/7dqa0gp3HXUWgzmrZ/W
         g8EEAXIxMBcyVm7udiTQCJ+Pn9Rb+Md9E1eKKaALU3uDuYIt3p34wUlM+PXXQh16X4/x
         2XFDShcYk64jW7sC5L68z5uYHo2fXvmuZ5VL/lbXPDSF5639vbcux4Gqi5o96FJYDL5Q
         3ZStiMfd3UjEA8Tzw1z8c1v0iK6w7akC8gUaT90qpUuabaL6NKFvP8VI8FV/xKsd+1qT
         XZcA==
X-Forwarded-Encrypted: i=1; AL+hErG/dtf0Z1h7YOrJAsgY/+BCc6fyhLIyHJit4ANYDqyPAB7UMLfElYlfMv8UkZibaUc2OfMYnCYXhRj+WBE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJZuVjhgteSEXWiIxADfdynbidnlfVE1EwVf+uhrK7HeTcev2a
	YURF6OuF/EyuUuj+EJPpTIA3z6am/lagRiJAy6Fu1O1qpyY6x9ONmnw/
X-Gm-Gg: AZFdTZdp3xmC1hFExMUJlkh3r/5xHI+Qunqy6//thrytHjZeLbDCACkygqrXQUbgoJK
	IH2A6Sz6rRyLS3RxlWGynZtH4cQsLRnf3uC/KqUiGezR2ogVdjT/hQkEm3M337szVItoP9W0Mpo
	GaXzdYK4tyW/r3CVcSIuA4Oe+d/icJt5f7/naXH5XaZjZL5Ef+ou3qVmohsEorDTVUrkldEW3rQ
	sL4U0WEjwwJEMJlshLVFpNIHaEbbuZewua1ooUTL/Lp0cBjWTRfC9Xh1LSCdPGob+bBw71jVMFn
	Kd0Tzk/Ywmu3LBtllXytP/1JlJA49xRmlBMhHSKi6F2S7R0DYrt/zmuQetg/TeH0gDrRsSFiNGZ
	XS7u9+QVrCEvwBFg2r/MAQWq6ldSONm3YYoKOKNfocfV7Yd0ugrx8HlnG9xmFiWXRCBwb32s/gu
	wSURUOXx+sfAjrakLT1lspUGDHdHsVQa5H8X2TAeGjDYizd+L4epH5qhlJ+NDJzfK8WAIbRJmsF
	+JjWX4oWnC7uXjh0jAifmT7YHFbwrmaZOwQkJBQwV5RY2RmGvG6XEvIrdXppwb3RFUuwxcbQEPc
	GFm6b3aN3O6Y/c09dNDOFGIcB64cCR217tOmncNAt/vyqpn3I1nfC6f6DRMmSkHQ4P0Ct1uWNed
	zDEtRqdipNTja/rwIadBRTfMv+zJx9xnslGih5bA8trZUv346w2kPSnOdiUOcUxqAGipuIW1zrA
	18I1XXCi52Y+GgE/sz7Rsm8w4JDLbOjdy1Z7HNiH1gRmoLgBoTZtYFkl9jPDKFHaVOmvXZnW7sx
	oljnFJfvTUCD5o1tQWF9qjI
X-Received: by 2002:a05:6808:5094:b0:57f:b073:2402 with SMTP id 5614622812f47-5899d0ab36emr23821235b6e.39.1798678462433;
        Wed, 30 Dec 2026 16:54:22 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:44 -0700
Subject: [PATCH v7 17/25] notifier: Add an SRCU call for events that cannot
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
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-17-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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
 kernel/notifier.c        | 40 +++++++++++++++++++++++++++++++++++-----
 2 files changed, 37 insertions(+), 5 deletions(-)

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
index 55fbd2be7407..c3cc844a3f9f 100644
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
@@ -654,6 +663,27 @@ int srcu_notifier_call_chain(struct srcu_notifier_head *nh,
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
+ * Callbacks run in process context under the chain's SRCU read lock and
+ * may block.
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

