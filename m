Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796162356;
	b=BQ5lxYixr5P+HWMAS+15cEqT/w7Wf9t19pK/a+SoGlQ6tshW47CkAze672NCggCS5AtT
	 T3a9QZJwwMHa6itTrGz8XZcIokZSqNYDUPtV3q7/Z98Lb4penok02KPzqzTLTE8bN+ua8
	 TO+0x9Si0EI3aH9bOMIYL28IjjY559/JaUzGiRwA5MBJ6dPz7lZtWSgADk3W5vQn/rkS4
	 /BJ9G0rqLuw5CvjloYu3vrjhThkv1rlyI9JuNEZ+jUHZwRNYbx5Ippi7phP8i1PCTAnr1
	 cgouniMF0HTZzbZJJivRzplb1nkgAdW5NNWt/uH2Md6hZkxlmnnaewLRjE2t0c5iEWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UgG7ZNMbpXSOm1GvuLnwYbhuhCMrmQdHzU4aIP4fBFw=;
	b=eG2ZlsD6b9/0QxpJdjkonvic77yZ8V4+gx+xRS8G1K2hieuHCfNtr2mhx0+Vl+WqHsoP
	 2WtRYv+kX/bMyNWLyzIK/uXgC7y/dRhHLxJIilAzvlPYag0zYjkJFDXbngzuUDAwIa7Sw
	 qqPsxXq7ViNzsEYCi4NPmUyARp4tPZv13lnVXKDjyD/WSRdfvlY06gFPsL4QnqatJw9Ja
	 DIiKWwd0VR2Od416xDVRZNiajOOIYgZ1uz2COu5geVD5RAYi2uL00X3sQEftBGUaaMUYH
	 kkogotH9UM3hgBuxrjXzvRaPLRr/ENF7C4AWgVAVgFiPVlpfEJnxW52+7EAHgI2tCrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uqhxQLcE;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A54606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uqhxQLcE
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so104020085e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:59:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796162354; x=1796767154; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UgG7ZNMbpXSOm1GvuLnwYbhuhCMrmQdHzU4aIP4fBFw=;
        b=uqhxQLcE2CG4jYpGPnT9PUaaG16MC3opH6u0h0ENov6VPOTQimLJUx2tx7JrY7Sx/q
         BDmu37EkBEheVMeC012scUSQEGGhcpxaCabWnQWJnBO+qoCuastHIMLF0UYOu1qCWBOF
         5Cqx5oszLZM4UWOMRol8qbLzaVhaPHXBDid1A7e7QUT8HHedsLY3RamfNUr8adbKY43L
         bd6g8T3QNCpvFJuHQmwTzbeJiLoOp1EDBt71cS1eVySCm8Ks0yr0aKJ7+QEzGL3Vxcjo
         OGAMKmfhwQ7qpjBVwy6q9GTs1Ska3FCAHaPWzXDUznvCiJkudiZ0KQGJdXObsdqB5nxD
         oaDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162354; x=1796767154;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UgG7ZNMbpXSOm1GvuLnwYbhuhCMrmQdHzU4aIP4fBFw=;
        b=GKvISJA/+DiB2OFUhLkDUGr15XJRRVQAaxxK0z53UiuGwx0B7TOPRvHXjPXWXDiK1q
         AMG5o3TmMWFzlTe1cMRU+WwlADZkbomGw8KAEPlUZiR9GUvO5UeICaLmCYR+w8aBHADP
         wTyWtBShol3leh9dTxB7jC1zJgdK/n5bm1txAmy4D8DYsS4M7gi4jlkYKgowpnB9TAu6
         4lZXwAIjqhiSuoLyS+zDAMvW7vEE6WshmwgRjJ7GdYG1xsORtQnS/u3qwCss+Z0SKLIs
         PfOXb3BpDLJgma5W3w2PdYYfaZAPWOTyJxRKQF9OSrK9LYzdrh5mpQMcsB8beBNcR3US
         ey4A==
X-Forwarded-Encrypted: i=1; AL+hErHeRk0ycJUs9N4rgPx85lNqUjSW2SqI1LIl9kZ0am+HQhjPadslnUKigPQA2lopF3LnpAGE7kwfHDn1LpQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9SXWB6oQKg1BoWlP/yCjd8yGBw0mFpIDp7ZAhnKvMRjgJpI49F
	dRGwXUze99Ib/zswoFC+ngOj9gre1heWNDm8Bd+tow5MG/NRJ/cbBf+n
X-Gm-Gg: AZFdTZfEf1M09ZnfApfkqNl6p45aPrR/rOJWtnzgx0MQBztfQ+pU93h7lyyZdbjBGhq
	+bhWlgmiFOyGHa2GVb5nRN9AE3qb+sq5sfIIF1x2VsMW0QMDoBsdLuLZ79S+Jk13Xo9vd3ZZQXR
	II0SyWIz7xXX1zs+ggO9QAUYwbMtLLFxU/V5M8ktwBm846cbcGH4lkZcmuzFbB2NVWQCIo3IzI8
	2miFXiaLxF3j7nMe2Dvqu1BHu2gE7SxsosnjiZ9ZVfnSFmuqvQdiJCbZzW/F1/GudolGyJf6NIQ
	+cVbn2hTtvTCXSP6+aRjOBS83LPEokJ7PDO9sVReQwYER4jN4ChE/DWSCYsGdT84+i7NZvsop3z
	iLGAYxMynGwAeGmBxiY3NPzaQ0pqLqOKWEtzzVsU9bWix1ssLyk0pLb5e9WJUJp3uIpulJtH7I1
	KbDU1vjyphyCQqKcaWJGD6B51C957vTB/rtUkj0RZF1GIEHjaUjaRJsjOb34TwCxx8GKJx5oOXJ
	4Ykft99lMCRcA5KDCtUUYAznWb7nh2I4SewAtrXuAS1Y7HWcxbT/Wwti66QFIOqRwy1nBnit0PF
	a3yE3+dBSYI6Gi1XPAMa5MpanWvxxyjd4LpnYWG8SVV1K8DPk82SE1YwqLYWLSyQn8XJLWI2Pm0
	G6lBojFdZskVUJw==
X-Received: by 2002:a05:600c:3b1a:b0:4a7:8fe8:130c with SMTP id 5b1f17b1804b1-4bb8881d4damr815613855e9.28.1796162353799;
        Tue, 01 Dec 2026 13:59:13 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbbaeb1e4csm322053645e9.13.2026.12.01.13.59.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:59:13 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] tracing: Fix trace_event_file leak on read-only instances
Date: Tue,  1 Dec 2026 21:59:12 +0000
Message-ID: <20261201215912.723997-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

event_create_dir() takes a reference on the trace_event_file that is
dropped by the release callback of the "enable" eventfs entry. A
read-only (backup) instance only registers the first
NR_RO_EVENT_ENTRIES entries, so release_ei() never reaches that
callback and every trace_event_file of the instance is leaked when it
is removed.

Move the release callback to the "format" entry, which all instances
have.

Fixes: 2c79da099aac ("tracing: Make the backup instance non-reusable")
Cc: stable@vger.kernel.org # 7.1+
Signed-off-by: David Carlier <devnexen@gmail.com>
---
Changes in v2:
- Keep the comment naming the file whose release drops the reference (Steven)
- v1: https://lore.kernel.org/linux-trace-kernel/20261126214544.1202386-1-devnexen@gmail.com/

 kernel/trace/trace_events.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 7f89160aeff3..e36232218fd5 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -3276,7 +3276,7 @@ static int event_callback(const char *name, umode_t *mode, void **data,
 	return 0;
 }
 
-/* The file is incremented on creation and freeing the enable file decrements it */
+/* The file is incremented on creation and freeing the format file decrements it */
 static void event_release(const char *name, void *data)
 {
 	struct trace_event_file *file = data;
@@ -3298,6 +3298,7 @@ event_create_dir(struct eventfs_inode *parent, struct trace_event_file *file)
 		{
 			.name		= "format",
 			.callback	= event_callback,
+			.release	= event_release,
 		},
 #ifdef CONFIG_PERF_EVENTS
 		{
@@ -3317,7 +3318,6 @@ event_create_dir(struct eventfs_inode *parent, struct trace_event_file *file)
 		{
 			.name		= "enable",
 			.callback	= event_callback,
-			.release	= event_release,
 		},
 		{
 			.name		= "filter",
@@ -3380,7 +3380,7 @@ event_create_dir(struct eventfs_inode *parent, struct trace_event_file *file)
 
 	file->ei = ei;
 
-	/* Gets decremented on freeing of the "enable" file */
+	/* Gets decremented on freeing of the "format" file */
 	event_file_get(file);
 
 	return 0;
-- 
2.55.0

