Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183580;
	b=kjhXKYGehfCjzYguOp1Ovn0ffCO0A2orPGbz9GU3WVv24RZws4P7aS3ZWl5HfqSfDMF0
	 5JF4lqlK2YLGJqm9sM7ZO0LII2EX1uj9E7AAn/tRTCsRZIq1hoTSoPmyLKw/1ijYGitHY
	 WLq3hIpEoqnOCl2rxRyCyF65sYpnafXJBCVDka3NymyN6srQtP0e6TUBbaUM6hUzX+8Fr
	 1qS0iwXsTiEw2ADRF5DaV5tcGiMkJ7wlrctRh1o9QYmUV9UVWn7ISxlXMIYplJSsSnqK1
	 kwzB02O/98yn1vJO/sKzxLCKqeh0colSRz59A69buJEiGgsmJlCs9TiXDO62AzQdV2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183580;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DX2pIQ4Xu0/yBG/rGcVSWzs7LCYDadt99RQHbP0i6H8=;
	b=YIdBNqQQFdUpRpCljKuGQEUYjphb9EzorIlSbKzYZ1HRj+6ALR8vwriiTrDOIXMLGAx6
	 4L3Ip63+wQa90B3+bWlWqwXQWEwjks1btY2RMbvnorq7y2BT9mv2ZLmqdxZbO1gg37O6b
	 D3oGdBhjpsvRHn9VojTfDtbfJkEKTUcEFrkSftjw7UHFWsIgtHpiny3R71HHwCinROBwG
	 kzT8Cy3t+pvJGGOLMc41h1Qe/oef7W04csEsSMdzIwHgGpYTvafTTRvOAebrHge5asUu5
	 RPZjDGKWv5sfAVKpiuQNean73NltCztdI3DuyK1pZ15lk6Xt3VkJPhugqFH7W0nteIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VlHSzclX;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6CC606A324
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:26:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C6CC606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VlHSzclX
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38d01d7e090so2633778eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:26:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798183579; x=1798788379; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DX2pIQ4Xu0/yBG/rGcVSWzs7LCYDadt99RQHbP0i6H8=;
        b=VlHSzclXKXaiSz83R5yMG9Cnl3j/ORwteNd3kZD/fqjIVDCVp7+5US+8iE0mXk7f7Z
         XvxCwEPJiU4e0YAiuKycOU6mEriK5+TRMT61sH7AyarJ9xyO4N5yzLI9olT5Czzc4Itn
         0JpyDFIvh+xI2P1Om1sKFOXJ9R+LJajBlgeCWUbdvhrA6zjhSa5FKUcsevvLbMkmApI/
         MpCA9aWp7HcNKIETJYrmMT/IeU6/afrxAkVZCt+5Ln6LTbjlKUJ3IJgLoBofkiDTvzf1
         /Td+z1FS4/+qbzXbhxOujIaxt/Tt60fExHhTLZCWU/SKAxGH04b5o25xRe9zRf/61TsF
         cIkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798183579; x=1798788379;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DX2pIQ4Xu0/yBG/rGcVSWzs7LCYDadt99RQHbP0i6H8=;
        b=Mk050ZHOcDvletZsKywDJaBxIeBQIZNckuRvGPQo6MwC9xPgV4F/iZi6OvZxcbS64F
         BDOI0yChIAVmTdVyL1CrCdU/fJwSrFxTu6hnAGGnbOyVE074tnuOyd/VF71AW7oHdAkf
         /8Hh4tTfcchDirgQmudQzDTJf8333GugZL5DRoMcgU0+wGGyze0BdTOnIsi3gA8REY2g
         PrkS8ZqbNTwU0OJese313pCh0QT1sOm8Riq1FxzcSVD0qEQCkBQAce+kpLucG7FwlClV
         0Rx5/2+E6jdmu4h4u/nNbELZ8vTZ41XzF7tJNnwVaRU8YD0CC+kd4cCEVoMEK3iyPJLK
         Ka0Q==
X-Forwarded-Encrypted: i=1; AL+hErHtAzxE7ACZb1AKiAxIEd05kEkOd/IwbgHPjjPrvoyWkyQ+t/Uon9vU8SRWJcGVqkSKBpCdSjG5GT/7498=@vger.kernel.org
X-Gm-Message-State: AB4q+uFR7qTqCby74r5A2klFvLIlLfmjkCRK0QEj6nmwv6PEB/bGwOwb
	LoLlguWCksiHnhQMYOOLHD/ChnV5QWgM2jm2a1F6Fk+XqN3Fpsu2kLCN
X-Gm-Gg: AZFdTZcrwf7YHQz5rCCX6BwVVLTXf5r3hSbGpOlc1KcnE0tlJZr0gQYrlitNSUmACpw
	7s7/LRomf8UUiAcU6AS3hfxvy6B3EnHlQj6eAqN83GotVoJwABQDq2ajVQaJ55+iiFj1yDZBC0H
	z3VyFCwKkWSjsjk2QIqTEJrog1NpQo8I8oprWxVJEVMCzxWmL9y78p0b8v0OP+IkeLtKUHsgRr8
	oQDEEj3LjRpHjXkHwwwC5HDrSeScC/ruhbN/McTfLyqRwzdrXBRUZ1s1QmDGHaFr4/wI5l6Btgk
	V5aAhLD55gPfbX9gNffyr1U8Uky4h/aJ0JOUKCP7VQn9/lKZlpWFRVFG5KvgNPtSIfEVNQaEBzc
	iAOSWOTbf3mIY3Nl10M+j8WUc824HsmrCS60U6nB79+ta2rlgppcOMxkxjWD9UniyE5qv0xOVWy
	eBK44C3qyLVEBj4tbp2kr6HIpSyF5mK91jJRSJe0RQVdu7H1DVK4Zc6iWAzG2Q+OhZB33kavsvM
	A4wYD0uBdx9ADVAWI9KFkgT0GSbm+W3NnSKWmBKdhcaeVGGQJe17PErEpMO3uSyyNHf8HjqMU/y
	JqG/g1yivU19/u0gwwxvADG/ZL51/vo7WCkBhbUw9vuFfQ==
X-Received: by 2002:a05:7300:a202:b0:38a:c2d4:6025 with SMTP id 5a478bee46e88-38ad4a71408mr12355710eec.7.1798183579336;
        Thu, 24 Dec 2026 23:26:19 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm64490575c88.11.2026.12.24.23.26.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:26:19 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] tracing/kprobe: Remove stale TODO about module init functions
Date: Fri, 25 Dec 2026 14:26:10 +0700
Message-Id: <20261225072610.243810-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261225072610.243810-1-congnt264@gmail.com>
References: <20261225072610.243810-1-congnt264@gmail.com>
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

A kprobe event on a module __init function already works. The module
notifier registers the probe at MODULE_STATE_COMING, when
check_kprobe_address_safe() still accepts the init text. The previous
patch extends kprobe_module.tc to test it. Remove the TODO.

Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 kernel/trace/trace_kprobe.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/kernel/trace/trace_kprobe.c b/kernel/trace/trace_kprobe.c
index da80ccd0182a..708082050b15 100644
--- a/kernel/trace/trace_kprobe.c
+++ b/kernel/trace/trace_kprobe.c
@@ -972,7 +972,6 @@ static int trace_kprobe_create_internal(int argc, const char *argv[],
 			}
 		}
 
-		/* TODO: support .init module functions */
 		ret = traceprobe_split_symbol_offset(symbol, &offset);
 		if (ret || offset < 0 || offset > UINT_MAX) {
 			trace_probe_log_err(0, BAD_PROBE_ADDR);
-- 
2.25.1

