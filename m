Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324431;
	b=dZ1pLVT7Ieaix72SP6sEkpun7pvju6qqVPuy5Moe8l6CVdDdSosSw3jlEHV1T3ZS+o/4
	 TfCa2uJY5vsYkqQ7b/AdN4SdUlrxjuSErGUKq0Xd1KKXJgvFQ1vHZ9aM6HJva6Y8C6VtD
	 bP1DHf2Emk8UNM93ODCzzjLiIVt+ngSFwSFp6YvaOf5ISnlpYgX41iL5PJvNnTbDrfX7x
	 QekBdqB90h8fcPWMczRzhXG+E48xejzz+jHX5U9JG9LTlYDkM4zshOw1rxAxyZSsgqUh7
	 oyVwiREU1z7IsG3A3owz50jsJL+QC2GWy3yHekDPum6Qa0wIVD5fIpgahA8/hCYMrTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=MCFwVOml2zF0N+fL2Pe58gr1DXw0JVvAuObZg3f5n/g=;
	b=eLkuh9gZN5WBYwcR3DOQYnhcSBGUx7NhqBijsWqR20f0+yDg7Uvqu16AUAs30C9riz13
	 +YIKxxlBYjO4myuBEiQiZanp9SUTUK61rK6qS4CXB+X1hWHeTOb7+CsQRyZqs8KztwBqz
	 3XNep2UW6e5at5JoErBkxooCtkPfW0ryvOQeR3C1VyO5rsJk3vfwmb0ZQiEiwr+tQlULy
	 WE6x9ilQddCxyQk38K+6pQ/CgIz2Zg958rRiFOuYI8X3Z9C0HmrTbKCLxNNthLpiNLMKZ
	 /Ma2g58T66fO0y2IYi/DbnC3cBz6kYkeIHEho4GUbt0oTNPW50prEUK95Ch0GOtqOqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="jEJ/4XN9";
	arc=none smtp.remote-ip=209.85.128.69
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5A0D60A3838
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5A0D60A3838
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vdonnefort.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jEJ/4XN9
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a80bd45e1cso486885e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796324429; x=1796929229; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MCFwVOml2zF0N+fL2Pe58gr1DXw0JVvAuObZg3f5n/g=;
        b=jEJ/4XN9FOmq3ER70UyE3D9YlxXIdCr1U32JGBEiUvGzV9b5Q1Ul/u/iParkh/cbj8
         T6ccrMDNXZsMIhi/rqYoRbr3N8UZs1gJ3ROnpcf5Ri5moB1eQOxcquiB8R17HwT/mvXb
         XxW4EnNzsiN0kSc9ZPPG7RIfUhidXEd4slRxVjJ2/CAPDFrNCYb3vfWjTiX5/Y5BTs/H
         I4YDDjd/OcHVGU+loQlczFrKk4gEE8+ZceRCKvnYvE4ph9K0VNYVbrVACXULrVu747zs
         uvotOrW1xqPEODdO6stYNl1gnYAeuBXxNKRmFxyJ+s+ps8Zdd4KVUsAlPw0g0DY2cNZb
         PLvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796324429; x=1796929229;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MCFwVOml2zF0N+fL2Pe58gr1DXw0JVvAuObZg3f5n/g=;
        b=KCB5ecxAVn5F6W/7LLhO9uFup6w5CfRaQrz1tmGyOcuPglmlT0fcCcdpyjudqSkekX
         BHAJawVHPTf5FqMLv/PV4/pUWcJLNkFXqpvxNyeWbw78k/Yrg0acZxh/6gSYt1NUABhp
         zIXkAHprDAV3hOOspIHsjW8wQnyFEHK+ojCgVA608xq9ZpQwt9z0ZWbRbuMo4EuHt4V0
         iC51/0maUd71GDBxHbArTwgfpQ6x6jHYQS3fT3FLzXR/G39OZ/3aOF55CRHBZA33FFLl
         bg1jwy8rPfamLw50GHKhKlxwrdt4dbyAenTGoAUMKpcsaAMSGRQrP1rZuPC1ihimsE3+
         fAkg==
X-Forwarded-Encrypted: i=1; AL+hErH0WG7Zd3PZPLfwDTj3ta2BCZ6sPY0xY9XZk4dfX/neJkxK88qM9XEVgaGjFoM/jSJjjnRvze1cKit4Qtw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+j1oDxin4USEyR6Fzr17kA/0dXNM1zH+8vjGvLn6idIiXLC/uY
	G8lUoPjli/u278dphtQB+R1g5Pr7crigyXjG4dzeUlo9rz9FfuoAsFwQtVWaVT7HoCtjh/D+EX5
	WluIUNGLw8sKHSE1+/j0M0A==
X-Received: from wrbfp9.prod.google.com ([2002:a05:6000:2789:b0:4b7:d59f:ebcd])
 (user=vdonnefort job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:600c:530f:b0:4bb:680f:9a3 with SMTP id 5b1f17b1804b1-4bb887e220emr880601635e9.2.1796324429000;
 Thu, 03 Dec 2026 11:00:29 -0800 (PST)
Date: Thu,  3 Dec 2026 19:00:01 +0000
In-Reply-To: <20261203190007.2431041-1-vdonnefort@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203190007.2431041-1-vdonnefort@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203190007.2431041-14-vdonnefort@google.com>
Subject: [PATCH v10 13/19] tracing/remotes: Use ring_buffer_capacity() in trace_remote_has_cpu()
From: Vincent Donnefort <vdonnefort@google.com>
To: rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Vincent Donnefort <vdonnefort@google.com>
Content-Type: text/plain; charset="UTF-8"

trace_remote_has_cpu() calls ring_buffer_poll_remote() only to check if
a CPU is in the trace_buffer cpumask, needlessly polling the meta-page
and waking up readers. Use ring_buffer_capacity() instead to check CPU
membership without taking reader_lock or triggering wakeups.

Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
---
 kernel/trace/trace_remote.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/trace_remote.c b/kernel/trace/trace_remote.c
index f1ceb1733f45..c9d2e8731fdc 100644
--- a/kernel/trace/trace_remote.c
+++ b/kernel/trace/trace_remote.c
@@ -351,7 +351,7 @@ static bool trace_remote_has_cpu(struct trace_remote *remote, int cpu)
 	if (cpu == RING_BUFFER_ALL_CPUS)
 		return true;
 
-	return ring_buffer_poll_remote(remote->trace_buffer, cpu) == 0;
+	return ring_buffer_capacity(remote->trace_buffer, cpu) > 0;
 }
 
 static void __free_ring_buffer_iter(struct trace_remote_iterator *iter, int cpu)
-- 
2.56.1.915.g69d5ec7298-goog

