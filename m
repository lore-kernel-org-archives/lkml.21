Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797669034;
	b=aVghNbHSj6UuhkLwaGhqcWYH9DHUApREZe6Sk/p4Uzcnzup3Co0HZMDSaNHwegft0Fsa
	 A3oNfGNVphoVYjp9bzRzBYw/pOZbSFZwkW+uYQQufTg3f1bqMhfUF4WFACQM6EqDs5Ukk
	 hQdjzHr5Cf5evVzckVBs/qJ4xPEnv5pDZMU25Xa6R79joRp1SM/Kl57lpt52zcQsS9XUK
	 l7s+wgial9bf04bA6llhjgwfHRQSacHLcyfjyVdz4v2VznZ3ow6HEz4e9T9mKEkQnu88z
	 oRWePQ7evDIumvE/09GxBOJEntNRVuBAxxdvxfpibFOS1hmWZan9UByR939XPADXKFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797669034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iV9rTnvoqHWB0FnBISgDZuWw03W1f9kUNK6NP0i4QFI=;
	b=ZkrAOPWSzoRrZfYfp47tGEADGVVSiR/tRpbvIDi6YJOBj0lWaBCesdjURzmPrpqhYRBy
	 akWh5pTnONlk0BOjr3VsQ4+bPU5hD5EKOsMWAxQaC0H+pYxlCFkJ3pj7gFjwwfwLOnZoB
	 UH8jXwrF/ZoiJHkT6EIRz/WTcPn19LUwSwpYX/CKFO1fEBnGEjDVFAUPc5BY3rmycfer8
	 eM5NYdQ16JFmk/zyNPoQgW6Qsio0ulHKEHpRrLN17H4oAD6PXAD3cVH0ltR8x6HY2t0cn
	 Bv3/4Oe3hdotRtbguJtpmAs/FIAFU3iuJrS7G0CrnjBcO9AipBQROtNQ5C3x/iODBhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PFtTX/be";
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FFA606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:30:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3FFA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PFtTX/be
Received: by mail-pj2-f11.google.com with SMTP id 98e67ed59e1d1-3b509dc9d79so676171a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:30:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797669033; x=1798273833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iV9rTnvoqHWB0FnBISgDZuWw03W1f9kUNK6NP0i4QFI=;
        b=PFtTX/beKd05f9+7QJHyqWoPm1LWf5CF1AU8exaRIMvXusESrRG3xUh3/pf0Sj1SOm
         +7sPA+JDcuXmlp9LRpc01Q5Y5Jt4WfdYJsdrMNy/dyvkem8OwNrvmnDw2zuldW0mNbvA
         fu0Px5uB8MdS0CKQEpasymudqjJnxKtPXP0EtS1yTzpnF5pcxlw4ArnB83nOfMz01+9x
         djwI4WJaaBGjAmsdfrjNhI48lHnJ1VEd/PEXwALcIsEg4kb1nHoe8kE1+3hQ69SfTrFs
         qnv1+6hm8HIeCYDt1bEDtPyDoHR/zITejtizlvtiZ8QPxfYv+la509uoe1weZE5htVQI
         ljaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797669033; x=1798273833;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iV9rTnvoqHWB0FnBISgDZuWw03W1f9kUNK6NP0i4QFI=;
        b=1OJQX+jD6qz0sYN6bm4vbxB8Apd5z1WtYBOgBpiD4XmZWG3g9ZFaryrRz+n2K7H3k6
         PElu8BxNIAjNUXWcZsVVte8rDUfqxX3tAZmgWFHJP8z0V4OvTHr0bPZoz1lUFAvni6/s
         mB+P7Eaw28iuqSm2Ydbhtwqo+3eOPYC9dKeWFXpZvLJOLQVlGQWJLoLY+DoNOMGiVEy5
         Q3k0+zE3fZK6Xu4Bceb29DTW5/kj5a6vMkS/3xhfbR+q1VVX1wCqSuwHnWu59Kn3nQ4q
         kOwrPb2Kni0h3rzX5GF1NAANzbzpSXiiUvKNm0AxJHUssmjDsGh3fCnIk+A4OtU9yLje
         nm0A==
X-Forwarded-Encrypted: i=1; AL+hErHXtCdFpDn5YIkyegAJWm/BvWLEOvlYE5erpWBy6oWRL4+v/onoxq7NKV+lx3jaGhGK5govRmhLKW8rG8Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2m1alMmYl+duoR1PH5b+A/qcdOC4l4iWuI2i49zmtitXeKdXl
	3ueLPObfcra/prQYDiJ/i8EM5OmI0m7dsQ8XEplauR2aPwi5SQWWmraH
X-Gm-Gg: AZFdTZfdRBDXDhIZUkZ9Acwd9mxhI8zijlLxl7MZp2s+Msq+r0AOlwDaLEu4mFYl6qr
	U8FBMyfaV1jxpv8EZcR/IQLTvQ3pbFSQX7yx6cdEzFf2rDuRlha9kkxjAMGhiQH0YcFfqRUk4Ik
	t0Cydr44R5R/BGNzi92IomPtklUSS/svVUfMHshpLVP04AieFvqeN4hsnx+ZsQBSRiYYKEI0Y0A
	dQkwBe32dx8Mz9nqOm0inkKzBvLPBHTYYgormTb6o+B1MROTXQ+5URoRldGixQYE40q299vdffQ
	TnnnctZyZ2IK8NYxJQlAnQJWkkcr3K80WdQBpR0fyT/hSAFx3GVZRXRNHPuXJGBn1Ny4QHHSeUI
	w466R71Nubtq65i1EExFdStWdUP2YhDl6vthcH3PZ0LVzd6LvjSrGeRcE56bBRF4+BtCLQm6wzf
	1rOSK2C+mu2XMgloIRF2GAkmWeXjSHOFyrslu06RJYjdaF2k1KCwKdBxI9cnr544iBI5KXDgvmv
	B6yTOcdmgjsWVbBPfZ7/tTLA4DxeJ6zAoqFLT+9wJagDGfr7S1APGA2Ljeik+6AIBJLZm7MPzuZ
	bXiVvgY6y48fSqniixn3AYVIlcM899CR3d/QUQMh3aaR7fCU0M1rqkN+J29cNeT0FO9Jxc47fK5
	JMbVP
X-Received: by 2002:a17:90b:5407:b0:3b9:5ed3:f549 with SMTP id 98e67ed59e1d1-3b9b654d4c8mr820114a91.5.1797669033177;
        Sat, 19 Dec 2026 00:30:33 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b087404asm1870128a91.9.2026.12.19.00.30.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 00:30:32 -0800 (PST)
From: l1za0.sec@gmail.com
To: rostedt@goodmis.org
Cc: mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	sh_def@163.com,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] tracing: reject cross-instance named histograms with variables
Date: Sat, 19 Dec 2026 16:30:21 +0800
Message-Id: <20261219083021.772558-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

Named histogram data with variables holds a reference to its trace
array. Sharing it across instances can make instance removal release
the final histogram under trace_types_lock and recursively acquire that
lock in trace_array_put(). Reject cross-instance reuse when the shared
histogram has variables or variable references.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: a7318172aa33 ("tracing: Fix use-after-free with same-name named triggers")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 kernel/trace/trace_events_hist.c |    7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -6563,6 +6563,13 @@
 	if (hist_data->attrs->name) {
 		named_data = find_named_trigger(hist_data->attrs->name);
 		if (named_data) {
+			struct hist_trigger_data *named_hist = named_data->private_data;
+
+			if (named_hist->event_file->tr != tr &&
+			    (named_hist->n_vars || named_hist->n_var_refs)) {
+				ret = -EINVAL;
+				goto out;
+			}
 			if (!hist_trigger_match(data, named_data, named_data,
 						true))
 				goto out;

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
