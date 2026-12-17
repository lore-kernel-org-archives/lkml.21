Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527490;
	b=13O71Sv6NwAcw83sAsI8e8slEAaCh8Kcswy/2cQ9dI5qngI+TP5jEQ0ovWEd+TnJFwZg
	 jryk+m7kFZtMrnbTjk7c3DO7rMoWpcjIYyxGEM3MARrROSxv6LJD/Z99wpirEd+x+ciNG
	 o6v4C/bjN6c0/BvobHlwSw9cgDzR5hSfqVff+5+eT0yLRA4RaaKzuj4Qa5+QOAP7C0UpD
	 TZU3Brt4tDQ2bBbKfkJZG6plUgoAbiXsoeD8jbt/9bGN4fGvauON/wlpK+A4zxDL5BWRT
	 WOh+l5Ej5bkOZrSExa4H3cX9nuJs5wPRyG/WRRo+cEa6oznV7DlSIHTF1mTJHw+vQhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DbDYviLLu9G7istOaHg+fk6iWxYjAwtGtLU9KlB1Yos=;
	b=lV3jcvnCkvKogXBMyMdPPG/+YEAQLNjykKqeNQ0fidjjQ2fwunleVQob/KjbQat8UWFS
	 j/zzf8ZAGz9LZ6Iez5MbK85zhIf9Ger1cBzfa2V6ARMtQQuX2awqTCk5G0ldYWXXyfZ4G
	 YRHBeS0sby/OPW64CsxMTxVL2Sh2wDH7r6gZ5iqsHQdm5lR7w0awkOpz9+dT5Iuhe1LP0
	 HeRYuz1FX0x+A9F+mXFXnDlwhiM8CXQrzZQfNikilFBSR1eiMOUKI2cAq1xVIeQlKuBYB
	 elpLBRtKcv0mVgSQBZO/6Aq0BkwX4OnUYxdu8RmfiMwUMZepKd0vdWREdK6mbz/VDEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H8AfYdQZ;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D5F606A337
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:11:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81D5F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H8AfYdQZ
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ec860521d9so662680f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:11:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527489; x=1798132289; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DbDYviLLu9G7istOaHg+fk6iWxYjAwtGtLU9KlB1Yos=;
        b=H8AfYdQZpXV8HWntz1SRG8IFDifb6zzhO5hoLaXPvEGT3oYdDpU2mnnmOsbcJs0DVm
         YcMhVCLeFCW/kc0LvtApYi8CS79YeYEP6fA1Em5XSa7L2wW3IWM+3XHzAalCQ3Tig5vK
         EXrSGrwKtth7eCdHnMZBf9sTpXoDKfOoeuKyRnC+H4T+zFXKGNOCw0/wpfE3dcnMt0Zy
         nf4F4N5TUD3hixAP3guN0wVuRoJIkOfjjNIkkGrBUhHGLN6wgIOzKcbUzz8J4wRzykyJ
         dY5ivqen2eprevtBBM+/KysBIq9i0i6UAuFJtB+QVWnI3lF7VNY56Qpj+B3vRkLvhp2T
         hYww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527489; x=1798132289;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DbDYviLLu9G7istOaHg+fk6iWxYjAwtGtLU9KlB1Yos=;
        b=ji/8OipKtJ01BTh9773tGXreQMsC3kkImQPhBPuq+WO45DVPHWJZJkYnA50gC1wLsM
         4fAc43xF0hzNjD+45NW3MNuIjPyaaLBSNQFRAjC6GGpAs4f0kABtrodjouDddo1+FmsW
         gSEiTZaXYjhgX9dHu7ATvjNGzAFNh9IWw3Xlbnu3sI5N40nby5mKzvJdgvZ2N8KQadXw
         V82Q/oRn+x/dqr9TLmpQ0aaeyA5i5b5z7Qul3r5L5jzFW6TcrKoxh/FD2ACBfzebocCM
         ArT2Nq1u8pVD0oPuqclBNuUso3c8h8qUMpnECtFW6Ue49lVKI4Qx31VUpA1oLICQBpSh
         RprQ==
X-Forwarded-Encrypted: i=1; AL+hErE10PKZJx/kmrW8KeWav5VSnI8iF6+vpLwgm9yiNVJtpZ1rXKBziFPzVQHXp19Sz9zi1bHeA1rM5DgzovE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1cqGEApxaKiaDUWgb9JJpxuKFTzA/O7X2rs2JL0tfb06ceano
	Yb4ns1myoWwjjIzBymJPtCOvB5P78Z2fEQPePiMNbaBCDDwKhzz1ZPYIZlj99w==
X-Gm-Gg: AZFdTZflRPR+gHJy28wpDnvcX5cSr1SMD+ZwyzZuEOy911y8HqdRKv9dJbYBE/ZGIsx
	+YNmcu6WllOTMuR40wR08uBklBgYoIwFAHLAqN4Fnf9Fsq86weXbfBvqWj/ELbgGUFP3laHFahN
	CWzcJzGlnabpx9cctlMkl7+aK3OnOdGcWOG/cO04Pk6/LNO8i4uIU53uuWsI/MVkV4VIhmFlPc/
	u3Ckc2qIg+Au9PGLQw5Q3sym5k1/3UvezdqzRDM3YsCxcapXtL8+VUgBSkarFsxs536CSzyQUOv
	Ix0zMb0phXzsehxuNhNdVgTPAGBaF9o38wS+NXob4C9z4eQbGJ1Cxa/49yZ8TQ4x/ZgdGFkZuyY
	O7UG9mHgd8VKBD2+UuzgL/7BKP6QsRJUd/BT3BizpRl+o2MMv2r8QZnXEdt74QhQFAiILiEy8sA
	+HjUUgqjhDrJXhdp/b/WTAq8kUMkp9vEMyphv8q8CN+KcottPdjT8BO0VK6fnNMYfcGS1FLlKH4
	yL1LQ3bJFD7ut/aL7h/2wpWaE/cplgRlBsUa71ek6g/AneYWTnEAsu+M6Yeq55OUJpcvTTU2wYQ
	/3gssmwWGoQ3SAFRqYk1PJsWE6qunT41/jrdTHNKeXN5mr2B291ZFkNTsQ21QuL6ODTfpquBTvk
	=
X-Received: by 2002:a05:600c:8b6d:b0:4bc:1e19:74d2 with SMTP id 5b1f17b1804b1-4bd9e0eaa05mr39921705e9.35.1797527488790;
        Thu, 17 Dec 2026 09:11:28 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8c775a68sm231792125e9.9.2026.12.17.09.11.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:11:28 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:10:53 +0100
Subject: [PATCH v3 03/27] selftests/landlock: Check the thread result in
 audit.thread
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
Message-Id: <20261217-selftests-refactor-v3-3-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

thread_audit_test() reports failures through its return value, but
audit.thread joins the thread with a NULL result pointer, so these
failures go unnoticed.

Check the returned value, as the other thread-based audit tests do.

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/audit_test.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/landlock/audit_test.c b/tools/testing/selftests/landlock/audit_test.c
index 502a0825d877..81cb31aa32ad 100644
--- a/tools/testing/selftests/landlock/audit_test.c
+++ b/tools/testing/selftests/landlock/audit_test.c
@@ -227,6 +227,7 @@ TEST_F(audit, thread)
 	__u64 allocated_dom = 2;
 	__u64 deallocated_dom = 3;
 	pthread_t thread;
+	void *thread_ret;
 	int pipe_child[2], pipe_parent[2];
 	char buffer;
 	struct thread_data child_data;
@@ -270,7 +271,8 @@ TEST_F(audit, thread)
 	/* Signals the thread to exit, which will generate a domain deallocation. */
 	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
 	EXPECT_EQ(0, close(pipe_parent[1]));
-	ASSERT_EQ(0, pthread_join(thread, NULL));
+	ASSERT_EQ(0, pthread_join(thread, &thread_ret));
+	EXPECT_EQ(NULL, thread_ret);
 
 	EXPECT_EQ(0, matches_log_domain_deallocated(
 			     self->audit_fd, 1, denial_dom, &deallocated_dom));

-- 
2.56.1

