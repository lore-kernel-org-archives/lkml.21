Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155473;
	b=dbGwo90rRWcsPOfKKVS/OkudNU+HBcWks/JrOTtctW4wAG42Ty58NzbYkafQMmbsRPQc
	 WUnUXKiqvuL31PPDoPTVQdtL8B/SycnmfoEcg6oDTkTQNnlDvFScVvmMvJrpK9x+nA8eL
	 5l0TyeG6QakEJ+lnjJn0fE0qcNo/3HSj4jGtYvzrtrgRU0cOE1dzLCEdlcQZ7smM0a00k
	 jZE2pTU4K+Xkh22XGjdoiP1SU8C38q2AF43YsP6AsmCku5DuzNQMJ7qm6D+lRUoOl9rOR
	 dC518nXO/Wr4SrywRx0Z1w6FaMGgtob4fd6gm0AzH5V6FcFL9qi5Ljt40hmUAib7SIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T3mueD2hvemAXy9xo9FS5SINvdHbCEwDnSQOK2uKs+A=;
	b=DhjbiuWQGRFmPpmW3hKGY95AyH1uLJcVbRZa8QjcUZHMnN3Pkpid7gf9XvzzRBn1GJnw
	 L4C7mE9tasxXOnpq7Vdoij95xA36xcMmmpmB58xPvDu32TpBNVNOw0BYmvULpZIxUHeLv
	 AOkpeFnBIbMSSSLgvtZBtWAaQvkwZqgO6BzTLAHnnUmlcqz/42w5YtzNyuis9xPOCDwLq
	 MDESrdhNBn8d9gTNozRy+G5nytFh8q3ufJoYpcfEXYRgXJQyOFihY2F/jRlXJe5MD2LVc
	 hCoGYMR+8LHi+cC6C7rHdfd+02Npftd3P7vQa6BEohhwvltl2SzXZF/kBDZDdApcvLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X64oxzqQ;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4710B606A68C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 09:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4710B606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X64oxzqQ
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b426133d98so801698a91.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:51:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797155467; x=1797760267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T3mueD2hvemAXy9xo9FS5SINvdHbCEwDnSQOK2uKs+A=;
        b=X64oxzqQcOMN8uC6TzzcCGcl1y08qM18BXvxUyb2ytfCgeN6KkROmvPI8VR++UU4o4
         sAtN4GCFtYy4Uh1KQn0qA1uW3gHIpr11Pj+OmZ2EdXd52taoYPbKSDs3J4yHL7qMafeP
         cj11PuI/4rrGvMLeeOAVrdoeZt1g4Eimi9eInTPcOxdAj2mdzliGZsB7UrObNfbMAg3F
         H8LfpjjtnE4rfx7k+WJGg7F4Q04e1Lh7cGsqfJ1COa6zSQXbDKqZp0Fe74IndUWsjZBo
         XkR0OwBHdjexVIURCybVQwaeFx5rtU9LKl0cEw9vlza4nPGpn8G7LFnt39pT5Db6mSqd
         ESNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797155467; x=1797760267;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T3mueD2hvemAXy9xo9FS5SINvdHbCEwDnSQOK2uKs+A=;
        b=ply3mRKvLnBz9vWejzTNO6x81+YmmHwhG/CYWPnAFK2tMI16ry6zwInjUv+mnLSxUn
         QXwy1GOrXx5m1VpWD0mKwHFa8vlsZLgUTgjgHhkyuM7tRF2PUQ21PEPIFUTyGDlZyfhp
         bI73hJslXm2EwyNB7JCcZHHaIMKpoWx6vGrPUaUKWZq6NaBlHQXIvLKD44dzyY+BCwMV
         kIZuSX6aYjKYpnD8QP4UaaVNaIAiHoCmSmcifZ4k7Bi1DQ5LQgtVO1pD7CKFl+VIiSMP
         fk6a+ZKPnHVUU9VlUzSpeB0GbUG9/pmVWT0dwJinadyTYhXVI7/zPLVq3Yc8it+QVjBh
         w1Gg==
X-Forwarded-Encrypted: i=1; AL+hErGlsDjMW+nNfqka83yiZxNSoSGEr118noP4gwSe5tDhEniI5lZF6VWFP9OQFQUi5YQo68UBaDfhgli1QEI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGo9GaD1wzDq0qU0Zx51G1tJ+IBtmEUnibOeFi0GUJfysBKLVwX
	ZnOZp1w+LogSND0r0OWBqQBELvQQW/KRuopsk4U4zIA5YR6LUCMt9Crv
X-Gm-Gg: AZFdTZdOeXPFwOYphYfON74sEtVP2bKGfNw21j81zfXeOrOdwjnZz/74DOzI50OEduI
	R5fI3KkH0MHzpIlfSaywmHo3yvyqAqm9UtYzDcwX0TacP1N9YRtwwMKZFHfSGwBAgg5A0LdsHlU
	xGBqC8PEsMn7L1UACL/FObu1AfleLPSW0bvWvXT3tTMcUjv2HJaQIdB5jBT/Y7N/2dV24K814fP
	Bj4ingyV8HKyMUY57TzusLfVGKPa+FQHQ6F3y5eVH24cO1t5ULrl5Y7PhxvSPAXXBBE8QaFP6PP
	xpX9v2RMaHDUAj/OxuYSWEpK/9EClMCPoEI5OmAdLSPHScG+SHqyAZy/juERk5KkkaKc6qDw3F7
	dT7loq5ZaTWUWHk/aWfyg9WURTtatMJpjHCjWA4TtES3XzcfO8sygDLiX1r0xz0EMPQWmxMx7Zc
	xNABK1QfLG0ia0nWgkSM3vgu4otHQQEE+x6gqe0Qkk5WbCXB8QOftZqOIjHIPmQakU4T5DZyJr9
	7JWwiTOjgIsSFyAxPJzkCFzPE5mHSyQ4kczKZB9sybQiRa2Y5q7cEna8kJJFfxUvBtXSpO3F8e8
	Pr2Aex1NODICUdsbZcaFV1VdU7Qruw6hmUOwGzySHTuHQ+iNH8hdIYv9UhDljsvY2BD81HbTuNJ
	VcqyM
X-Received: by 2002:a17:90b:4a8a:b0:3b4:12a9:2dc with SMTP id 98e67ed59e1d1-3b8e9d2cc70mr2190568a91.8.1797155467493;
        Sun, 13 Dec 2026 01:51:07 -0800 (PST)
Received: from mac (ec2-43-199-73-243.ap-east-1.compute.amazonaws.com. [43.199.73.243])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc431b44sm6786149a91.4.2026.12.13.01.51.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 01:51:07 -0800 (PST)
From: mahuixin <enjoyyourlife615@gmail.com>
To: Tejun Heo <tj@kernel.org>
Cc: Lai Jiangshan <jiangshanlai@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tools/workqueue: emit valid JSON from wq_monitor.py
Date: Sun, 13 Dec 2026 17:50:53 +0800
Message-ID: <20261213095053.30104-1-enjoyyourlife615@gmail.com>
X-Mailer: git-send-email 2.50.1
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

The --json option prints the Python representation of each workqueue
record. Its single-quoted keys and Python boolean literals make the
output unusable with standard JSON parsers.

Serialize each record with json.dumps() and keep one object per line.

Tested with drgn 0.3.0 on an arm64 Linux 7.4.0-rc4 QEMU guest.
json.loads() rejected both records from the old script and accepted both
after the change. Also checked multiple filtered records and table mode.
A simulated drgn test checked record values, escaping, and byte-for-byte
table output.

AI assistance: OpenAI Codex identified the serialization bug, prepared
the change, and wrote and ran the comparison tests.

Fixes: 725e8ec59c56 ("workqueue: Add pwq->stats[] and a monitoring script")
Signed-off-by: mahuixin <enjoyyourlife615@gmail.com>
---
 tools/workqueue/wq_monitor.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/workqueue/wq_monitor.py b/tools/workqueue/wq_monitor.py
index 7f47fa398..fa273172e 100644
--- a/tools/workqueue/wq_monitor.py
+++ b/tools/workqueue/wq_monitor.py
@@ -158,7 +158,7 @@ def main():
             if table_fmt:
                 print(stats.table_row_str())
             else:
-                print(stats.dict(now))
+                print(json.dumps(stats.dict(now)))
 
         if interval == 0:
             break

base-commit: 59b3753f37f6b057704cf6edc5e306f1f4d445a6
-- 
2.50.1 (Apple Git-155)

