Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972803;
	b=BLWZNq+XuNAVOeA0jI5xwXc83FIuG3UthIWP6EhBNLMbwGIsYscwIaVgSj/3QKeNIQzc
	 5alpM/57FK2unkZLdLuwh0Rhy5Q/tXPBXpkU4yzLi8VPMym1v+TMenIdAE7CKraIu5Iyv
	 WXelHAqn+pGQTMDU72XyXR9lWGzkkzTBTzUwTqAbnDAOJD7rSLm3W44Ae+ZEgFoRMEq/J
	 3ES5BCcvNVlhksvfnnmhEo0jJX9V7cRoYilDRJQ19zqrgFEDvGzsbt4HParp2K3CSRwFE
	 Q2pab748OHxzMAoQDnq3YhZ3RmHl6TBTlW7rGUOZbr/OJf6E8bgSViC53QuUR207VPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w2U6XbbLZildsu4PjTGwEhttdPJ6fejmHdNkFQGiJHQ=;
	b=Ve4mzIjHNlmgl5K0i31C+9LrDQl+CKsEXamqmf4y/a2MMfqC0qpz9jUsp0Xp+TgkKWI4
	 gqvk8KwAMskGlVrON2IMRxKsUpmWl17DBBW4aJBIFzVxhPeTi1zVCSEb0FfYi57PtBcUp
	 586xJPn0U8tLYFe9evWItFEuvz74z4a+347HwFPunr/eTGwSmVpfv/JWW6McTiCsvtWVA
	 XVHy8zBX7OfOhrL5wNVAAHlVjyGSq5h55Ylvx9V2kIiCqeNDWEW/8PyIBkwFGqA4zkEgS
	 9DU5Joyhom2gX2eTw7x+cuaQFcjZWbFx8j0KgRKlAWPbV04u8xh2x+04kEhx9auklbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eO1vqLpr;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5775260A263C
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5775260A263C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eO1vqLpr
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38d03109f4cso408741eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:53:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797972802; x=1798577602; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w2U6XbbLZildsu4PjTGwEhttdPJ6fejmHdNkFQGiJHQ=;
        b=eO1vqLprPhT6hNaGodqOgVzN8iKYnutO9A0wrEQx2intCgaXQmcivXyb3lugVsq0HH
         G2WUHg730A65rui61BtKPb4j4RlfEsl1Obo7Bz5ssiWhOn1tjhXSpaAPDPIwwqSgWxT+
         L7Q1Oq9BNwistQcdiYGa1D5xKytiEYtcyE3lX7w6/Ut/hZvx5402stRE/eq7Fx6jG5aR
         Qf43c3ge8eNnHgrKuu+phUqizT3+cEdstDrXTmnpPxwLRUJZ7CyJUNA/Q81cDS6IIhRw
         yPm+cTcGeImzH9DCS6ITFcf+GXVA5JfSPQZyje0Stjuy88g7A29U9mKaBKm32KW2YYbt
         JsuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972802; x=1798577602;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w2U6XbbLZildsu4PjTGwEhttdPJ6fejmHdNkFQGiJHQ=;
        b=EAJymE03CAplPzJDVRvmsAlxMlGFRMwmM12Qhf9/B8SpAwWwn2QsuUo0pAyZO7QMOg
         7J9B7rDCCW3JhGggeFvIGmld8Fo/AHgrkI02uFQaPfb0Eqjqd+CGQZmFDnCv+60cxyJ8
         2Tfa/HicOvhVJLTueqMwO/JefrLsGaUOgFmBX9eM+0oX5+UFAmj+6Wa5EaKMxD4eMMoz
         Mht1Y4RmNSpQsUAplvNIwnoCmLSZEEq/lTBLkaJDKSvFY8m+Bkc73tAgq7pIKXGdhdju
         PugxT8IiPnWTHXA6WYABndixE/Q6vqTlC/TF03glYky3w4v9vbLrTcRTs90pw9rx09FY
         A9og==
X-Forwarded-Encrypted: i=1; AL+hErHI1zuRhCMxirDcQlMFgPAfsg6kv7fxyR8dCcDTHWss2Z1txudQa8D3X2G5NebQsGuZ4iefoi0dilf06uI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqS2tsCx4TAg8phDoAQJ5p/jOsdHTrtTaEJ54h9TqQ2S3q8n3P
	TDRHsmpiy3ZeX92h3TLP/XvZAJ10bjAIzDtNICK+oOWoqkjkUejlbS4a1nhm5bemkzc=
X-Gm-Gg: AZFdTZfwvHVTijtBA2SEzpKLETkq8GC/F5iW/i6Fv0B9WykrvcdeEiZ2e94ObbTCEwa
	aYPw/lUPRCumpP9fYsCfnUxFVQWOli7pOjjggcnTWJX1heF7i8pEQcqW/PXpR85SWc5wxEypY+E
	ImnAPukj0ytpXfYppmrhVwMLmR+X56oY3Biv6358/EAnMOqRlpiYZS+x4A+OtZ+Cy7DGjO1vCgT
	Nv5BrqSyQHEWMWg8Kjryd9uSLjTF7779nXAAC5XdGbvzZhiyDrt8mj+wa3/xL/QjHnKs5ZK9WR3
	nr9OO1gtrWwef+XuHpH0CEFUk23U0Z8g6iQ95q8yL25nc7S94kmGX7p/1Sg+6VOkF/j6uzJlkeL
	DELYhtDgRASfz4cdx/VsAOn7Fv1gdd/Uk5WEHOabWr846MaWKQauVeWyJIqIsWGjTGeVun4GHuR
	VeEM8d2gClKc+xkWmP2j3fFcVdMZQ7EgjkFXbMC6aGm3MNMwMf6l11q82bXIXacwa3LfKuOBvbR
	N0P7xolrwNUu8xE3FnNCVaRKVIhNycyOE91VukJRQdzMoBk40zx/2RiZ+rp/1pOaSuNqh65gwFK
	buZdrCi8kxMCuo60HMuyFuRjr1NobhZuBll/xXQCkUuMzqHZ0qtkLOJTMWOt5F/n4dkVf7spUN2
	wmZ/JaIVrVEOsWgJhA4arY9BCC+D3sex8WhAdLR2zX5t3i4jb1GFO7QG3kUBAsZ2jgrHLPJjIc0
	zbsbqI3TvcurgS7Nrq05/rBQjyRURR1CA1a91hTI/D
X-Received: by 2002:a05:7300:5403:b0:38a:d4f1:80a1 with SMTP id 5a478bee46e88-38b148088c5mr4582561eec.3.1797972802355;
        Tue, 22 Dec 2026 12:53:22 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea477sm36153896eec.1.2026.12.22.12.53.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:53:21 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: brauner@kernel.org,
	oleg@redhat.com
Cc: kees@kernel.org,
	peterz@infradead.org,
	mjguzik@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 09/13] exec: take ->wait_lock to switch ->sighand
Date: Tue, 22 Dec 2026 13:44:50 -0700
Message-ID: <20261222205311.269442-10-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222205311.269442-1-axboe@kernel.dk>
References: <20261222205311.269442-1-axboe@kernel.dk>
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

A waiter takes the siglock of a child or a tracee to report that it has
stopped or continued. Take ->wait_lock of the parent and tracer when
->sighand is switched.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 fs/exec.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/exec.c b/fs/exec.c
index 48c448afcbb7..d771d48fee9a 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -1074,6 +1074,7 @@ static int de_thread(struct task_struct *tsk)
 static int unshare_sighand(struct task_struct *me)
 {
 	struct sighand_struct *oldsighand = me->sighand;
+	struct wait_locks wl = { };
 
 	if (refcount_read(&oldsighand->count) != 1) {
 		struct sighand_struct *newsighand;
@@ -1088,11 +1089,14 @@ static int unshare_sighand(struct task_struct *me)
 		refcount_set(&newsighand->count, 1);
 
 		write_lock_irq(&tasklist_lock);
+		/* a waiter takes the siglock of a child or a tracee */
+		wait_lock_task(&wl, me);
 		spin_lock(&oldsighand->siglock);
 		memcpy(newsighand->action, oldsighand->action,
 		       sizeof(newsighand->action));
 		rcu_assign_pointer(me->sighand, newsighand);
 		spin_unlock(&oldsighand->siglock);
+		wait_unlock(&wl);
 		write_unlock_irq(&tasklist_lock);
 
 		__cleanup_sighand(oldsighand);
-- 
2.55.0

