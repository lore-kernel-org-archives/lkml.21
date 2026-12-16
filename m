Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402087;
	b=1+2pJ+200wbdOXcc13vogd+ZPPlUfBpcbGGY0DbMRPJyC7JnXIIqetqj4UZ/CvzhKVXk
	 tkdyBGC6qiiwCJgg8XDRIEGCzOtLTeY4znchuLyhXKB787RpLWxpPcgl8HHpynUo++dnj
	 DCbmkDCGrxDH00OBOTGgHIdT2qEmstVEYXjImGXj8JJUhdJnZDK+JpFMKcTL0ChJ1frZa
	 IinVIrLoHLUUo0HQAyM+KVdWa9g+9GJQrsIghSS1EJPm76GfV5CumsQjQH2ojS5SAfz6x
	 tBfLIKf3V8FDSzBU11xF5uMZ+IFKyBQfEsWTMDD8Qz3aiqb3RcI3v27Z6tyIaqEynTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tLkdXDeNkgeVTHWHAoThjfDF9y6ix/zQFJ3eU9cUXGY=;
	b=ZDQ3f0youEJDTYMh3latst83x1D36+VcDS1O2bwKXUDI25QiD/x6DVJc4e8VTCPlw/Xa
	 a194HaB9X+cN5NWhP4o8QlmhvjC+oi+Vz3grtxtPfMb3eDk1y12v9vYOz7W2z6M4XprXM
	 OPl4KbIWmlUDsJusqBIgNYyiLNjTqZTgIqUFDLaDGpkYrp0XxiInf3DwJRO5VoY/cHORc
	 pmSLQT7A8CbmdwcRdZOi9m01VW4F3MMVgWVzNPhHcupVWtN8CMmnmdPAU24whqDeI1cco
	 dxBNx32DJPtWSRJFMjolLkoDFP3ycJ+yTt0t/0WGuR1n+hX7adnjr0iw1Z2HiwqB5dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=coY86PZ6;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E51EE606A332
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E51EE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=coY86PZ6
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so670988b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:21:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797402086; x=1798006886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tLkdXDeNkgeVTHWHAoThjfDF9y6ix/zQFJ3eU9cUXGY=;
        b=coY86PZ6eFXhrIclbTxIeLiBamBkej8/JszhEtgNekA51p9L8Urhy+MHTX1EbwruGG
         vQB9UQOOCLdZ/ah85vkpuk9BzN+KFdbYwN7XuL3LQuM82c7ShDVnZZyNbFAWUKsxv2th
         xhQrGVnNWvOAOuRwH9xcGaabhpiKW5W/lJrg2sJt3ItLUDvCJ8HIcp0FGIR1dDU2YXOH
         +8Hh7+P+KaU53S4ZGwct80jUdJMW4Bv33HcQt58eHYB6dNQlcFJzYH6KWDtqgnCUH+KR
         BY1qppyYnfuMPBsQSZiPIpz8FrV4YTgEfa4zQVIGUAiRtVmGcSIBVSy1fXcETwSYO+06
         wySA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797402086; x=1798006886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tLkdXDeNkgeVTHWHAoThjfDF9y6ix/zQFJ3eU9cUXGY=;
        b=hHuz5z8sRLPW8zXIjx2fKCN14FVD7PmusFNYobxC3V8Vhrl06C5QjeIri10kVx5BVQ
         6HLl39PSYeW7ye3HfGpcqmpAxgNvY2xRkuCIisojm3cD5cEi38ReonEioVfpQKREEAA3
         OwcFRTnDaUpwI02+eczXSnSFzyF+UGENHgXlhlz8gquCBz0jo/oP2Osbmzzgy+jXZtQC
         GzvdRtKw2SDy5QuMhWZu/zFqwqiX7JL6aX5gxNNkWnROgsAegWwtGs67PDfVeM3/kLtl
         8OrEqmFjsplbLNVdop3HbFG/TXv6FsXOpZ3EuePRjmqi26o2hbtWGJTpovoyGyqLx8DM
         XyJg==
X-Forwarded-Encrypted: i=1; AL+hErG87zGYh32SI4Y8It2Tj8Iqd1weSshpOnrbNSjJnTG6p4Nf966V7wyLH5A0Kpun1jY2g3qKdcjiRhwrnrQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uENbEaEp9OqbLLBzL4CmL6cQzX3mIEuk5YZ3/ccnQF+At8uf0gk
	hR0zcmT0A4dhmmEELxN+0ViOR8lG2qVhMv4nDo9Vv5GOJXS77G25DSx3
X-Gm-Gg: AZFdTZf/c9K4ByRYUSHJR08ylPBUNJAyD9FFZRVnUejy8GI7yulzT06Gupv/uAmgO+W
	FjkqKUEj0VBgj4WePXioZTudBwExAANqQVsb/Lk82vHYnVCY7uaAznXEfrzLSnMwb0KQZnWd+LR
	R4D9fwDIjl1Ig3/RaK2sSR1NZlN1zAIl+FeKIx39m632P3PUlS5CujDuY477W2gVxJFHq5lrEWs
	mkPAHpsQMAmjpS+Uy4NCa99fdLI4aU/P/k7TU6tcYztPkcYvQp+rJUH5GRzB9ki0eOAjjqSj0hn
	lMpxc0G35+LHQ+Wo6YknTxyMLYhxspjAR2+SU2zN2hqOAXVxWLekaaZzItI+sce94rMNYlW0hRr
	T7vz9wD+/dv54gTe5Mk8ae19oyFuChzyRikBp/Z/IyGo8NGfrh/TdeAxwjeihtAwB9pNriFfnAi
	2mMAzhVziX+hN0Z3XMj+A+d+QSnFTyY5A5IHXmgxEfytQCNY1MD6+ej9/SA5+MPVNSLxtFxCQBS
	Oe0MTb96XmTtybtXVKevoXFajk3Rqrer9RayGcZcdzUQh7DS8mHm65AVgjoeNK6iTR/agNYSqeY
	BfOTWyn/HbSP/tV7jqFVTUUCo4+hXJ+kua0RRqTBR70C6CZ+TcCA/PrW2hmw1eY7Rkx+dl2+5P1
	h9zbPhRBb
X-Received: by 2002:a05:6a00:4b4f:b0:8e0:e493:ca26 with SMTP id d2e1a72fcca58-8f08a4355a6mr1093365b3a.4.1797402086183;
        Tue, 15 Dec 2026 22:21:26 -0800 (PST)
Received: from localhost.localdomain ([2001:e68:82c4:9c00:d8:9b5:ffe9:bbe0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm3903719b3a.34.2026.12.15.22.21.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 22:21:25 -0800 (PST)
From: Daniel Syauqi <syauqicode@gmail.com>
To: Jonathan Corbet <corbet@lwn.net>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] unittests: test_cmatch: drop incomplete duplicate test_struct_kcov
Date: Wed, 16 Dec 2026 14:21:11 +0800
Message-ID: <20261216062112.72213-4-syauqicode@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216062112.72213-1-syauqicode@gmail.com>
References: <20261216062112.72213-1-syauqicode@gmail.com>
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

TestSubWithLocalXforms defines test_struct_kcov() twice. The first
definition has an empty docstring and an empty expected result, and
the second definition replaces it when the class is created, so it
never runs.

Remove the incomplete copy. The remaining test covers the same struct
with the expected output.

Fixes: c22aa12c766f ("unittests: test_cmatch: add tests for sub()")
Signed-off-by: Daniel Syauqi <syauqicode@gmail.com>
---
 tools/unittests/test_cmatch.py | 23 -----------------------
 1 file changed, 23 deletions(-)

diff --git a/tools/unittests/test_cmatch.py b/tools/unittests/test_cmatch.py
index 02d63a51c05..2589a1890c4 100755
--- a/tools/unittests/test_cmatch.py
+++ b/tools/unittests/test_cmatch.py
@@ -681,29 +681,6 @@ class TestSubWithLocalXforms(TestCaseDiff):
         result = self.apply_transforms("struct", line)
         self.assertLogicallyEqual(result, expected)
 
-    def test_struct_kcov(self):
-        """
-        """
-        line = """
-            struct kcov {
-                refcount_t              refcount;
-                spinlock_t              lock;
-                enum kcov_mode          mode __guarded_by(&lock);
-                unsigned int            size __guarded_by(&lock);
-                void                    *area __guarded_by(&lock);
-                struct task_struct      *t __guarded_by(&lock);
-                bool                    remote;
-                unsigned int            remote_size;
-                int                     sequence;
-            };
-        """
-        expected = """
-        """
-
-        result = self.apply_transforms("struct", line)
-        self.assertLogicallyEqual(result, expected)
-
-
     def test_struct_kcov(self):
         """
         Test a struct from kernel/kcov.c.
-- 
2.47.3

