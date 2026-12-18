Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628626;
	b=LpZZbQpvC7zhlH+4Wny5ZcS6gZoJqPfHIzhfxZgR09aGpU3bGcAbqIiht5tmrsMUrY09
	 8zfT3EUTAkSC+Bqyao7Ll3OolgZ9ZexVJu2HN8TwmcdvTpW6SJ5lJq/WJNPftW1k6e06W
	 QsNvqBYH5nEDtvKMigwL2T78SdefxlwwNoLP6weavo60T7wOinpu7Ovtfx67sfoFiMBXJ
	 L9rvyCH2nbqFhOIbqNa3y5P1FtMqNkNHGOUzcXGF5zsMb6rja68tjrmAKeU/W5/Hn4/q2
	 S1ceEl6El4tUo1FlF14mEX6OnrhklQUo8it7QVZShsjBse2p/zDqSHb9H6dx9esNlHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Up0B2de5AR6Qt4O+kS+KxGoT56OLc+lqbe0Z+LYxOG0=;
	b=cdqlO+5dMeIgZCNpOB3vNGWECPRku0Nj6c5w1F76xvF2oWkvkpdVkvF9B8c+hbYpVKY5
	 vm6D8x8Xp24EDc8jyprLwCtj9I58ymmfzaWErqXLbIHCFdBXztuoH3mFDs2hrclr9MvW6
	 Sf2QOAxPWmLMSMjZ+Dk3NneKrFkg1fEAjBHhnZXkMaNnAnqcQfPpFDk5hC6xBsIAkeoEQ
	 9HsqaN8sUhsthx6mVZo2pwul5h8BRxGwluhiphIb8lBQlqC6noWxYOMVR34g7mbP4ZT/b
	 1r8AB2Kq75IdeZBnWGTpZ+WFv2SthULorrxumsQK3qFRXHaViBghiqceACjpgkpMHpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RSCY+41F;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81B9D606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81B9D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RSCY+41F
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso833639f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:17:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797628625; x=1798233425; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Up0B2de5AR6Qt4O+kS+KxGoT56OLc+lqbe0Z+LYxOG0=;
        b=RSCY+41F4iBM9JFYe7ng4omEoJy6wGzCb73HvL+uufpwbFCxURNHC9HPbC1D9u/gZ4
         Q6ZTrBExeDQIg/7moHTiaAozhI7JH7wU08uVmpfLGVnzvugr3FXloGSFNMvYQg+cmzOT
         wkCHRu1z4CcEIR1FBOJVXdKSFKjhpuls0DWbG+adsIhvaDPI29G9GKQ7bGmYT2mf7XUY
         z6sg2q6rQB6D0UR4yA0LvxDgy62xhrj0m5/3MAStJRnk0fB3yOx1J0/mDrk/5Z8vHjQl
         J4q+91imZwM6xGyZ5si9v5Ld35tb6TD/SS9mj0xd1KE3zEQhTs8uRP0kRAJnFYkP3l1r
         9jlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628625; x=1798233425;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Up0B2de5AR6Qt4O+kS+KxGoT56OLc+lqbe0Z+LYxOG0=;
        b=TZ6O2EGr/6fSOzQBs9y/a7FwqTT8T9nj3XKBhzDcH++oXfIe4QNcvQAR/oEWpp37xL
         qdAWWZN3OoNilbvPRaoyEAUiSjkAomn9vRq6kZjWg+3Hx96NgSPHiJ/xD/J3yWzE54oS
         Wr/B/DuI5klaEhLBbQCpizIqkyeIoHHkWiCk2erRwknmHOC6Z0Py4NlmWnt8zrmpgZ40
         ljvt/j8FaZ1BBoQWxtwT5Z67rgzgWmvAQI2pEjKk6bEMFBFk7RDsZvFAkC0BDogCypFY
         NqvMZk8KBs1x7k7xQLnBFhFclHd/852UUQ3NMoNWXnF+N6XNGJeNjCpT5DvDsfQqXkJA
         wJOQ==
X-Forwarded-Encrypted: i=1; AL+hErEoKVPrd2wa62Enfjr3JYDXIgrQbOj8AIZ1lvFu12UqmjX8jubWjyDqhU+JVorJ9Jpu846ec3RLiQ3hUtQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFU3BSNy3IMLirHUKGcWtZChEOWAD4nXPBVSVkqFC6xqpyjmTQb
	mG9gU36Tw7QQTm+efZmOPy8PmVd4OOx6yee3I4EgQaN54RTHhkLg9Caq
X-Gm-Gg: AZFdTZeB2tnP8wyWpNTF1D3S79lPrP7vzxFUXJdZQxHEJlPVtwz9ynRE02Jh8Zvq8U5
	PEjknnf/ULvxxb1yWLl/D9v/YJTbIZ6af7AsJfd3UGwgz/wuMkj9njHKdIgno/kaMersqhLJKyR
	mf2xIxSDonKonTkz5MPvqFi+NOBNJK+zUm89pSXUE5K8vqpGmTT3OUOM8i7ik1j5ZPZVBcLPYyo
	ot7AKxyP/ZPfzNOEqQOKHVcfFzOwonvozZvkIFnuC0gVt4/HB/r7/56otNHtM0gZpMNumJOCxZZ
	uy0xvw5xrFauXvy2SpHIwNehFpS6G7SirOjhzHZlPnemn6dwgkH99Q5SW+quI1LLizRLlpB7h/T
	b/5z6/9z7Wr/PdtmHM6r+qQ/SdhiRz7rtzRr3os5TYwRU/dgDLVgEf/KbvqC4dRHSjrtsFzqRHU
	SdPHLTUAoMCsTMi0P5ZEenB6c6zwvz/hEkzDbV1aBgUA3iGfZqf1cEQ00MGCK2nLsaTxe2QrzSf
	1cS3/hpdijaq9YcpxgyMRN7aLxEMqk4NwBu1NyJPQwYn4yj6Cyn7bjbLC4VqF++DT/4aeAnqBWD
	AXnBh3UJ+tKRhsmMbMCnM+4qclBYTe79iRoHTDSlzTV4cy7AWpYyp/OcOUD+fMN8KUrjJH+pN8H
	vS5tXEPzd9tfGGp3ZmxRkzikGggKVCWZpZDg=
X-Received: by 2002:a05:6000:2410:b0:4ec:e9fe:712f with SMTP id ffacd0b85a97d-4ee50cdcfccmr1995255f8f.11.1797628624651;
        Fri, 18 Dec 2026 13:17:04 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89efe9sm20742401f8f.20.2026.12.18.13.17.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:17:04 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] tracing: kdb: Do not truncate trace_flags in ftrace_dump_buf()
Date: Fri, 18 Dec 2026 21:17:01 +0000
Message-ID: <20261218211701.130275-1-devnexen@gmail.com>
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

ftrace_dump_buf() saves tr->trace_flags in an unsigned int and writes
it back after the dump, clearing every option above bit 31 now that
trace_flags is 64 bits wide.

Make the local a u64.

Fixes: bbec8e28cac5 ("tracing: Allow tracer to add more than 32 options")
Cc: stable@vger.kernel.org # 6.19+
Signed-off-by: David Carlier <devnexen@gmail.com>
---

Notes:
    v2: only change the type of old_userobj, keep the save and restore as
        they were (Steven).
    v1: https://lore.kernel.org/linux-trace-kernel/20261218054058.11514-1-devnexen@gmail.com/

 kernel/trace/trace_kdb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/trace_kdb.c b/kernel/trace/trace_kdb.c
index b30795f34079..0a872da9bbbf 100644
--- a/kernel/trace/trace_kdb.c
+++ b/kernel/trace/trace_kdb.c
@@ -23,7 +23,7 @@ static struct ring_buffer_iter *buffer_iter[CONFIG_NR_CPUS];
 static void ftrace_dump_buf(int skip_entries, long cpu_file)
 {
 	struct trace_array *tr;
-	unsigned int old_userobj;
+	u64 old_userobj;
 	int cnt = 0, cpu;
 
 	tr = iter.tr;
-- 
2.55.0

