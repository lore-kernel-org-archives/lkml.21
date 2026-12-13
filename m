Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797133077;
	b=PndRX8/3j2VQRDQ/ISFkKwrcnpA0FpOLOc0Di8dm0qYLkpuEIsDjxMCym8FtjgHEK2tv
	 dzQsTcwElw/FIoGOjuek56ckxgc/jd8r6LWM/MHKKJdqPacn8zb94CXevLUTlS35P8qD9
	 ieUBNKcZqADiqZSe3VP3jlMVcjOc/lYiiDMBrsvA+5XtWy1C+XkI9Q/zhxXLQSccTjxSb
	 NWtqY92mWqSwoNt73ivtWq3Iy920PuQA8Cw2WyZ0apWIo0E3LIUfioaDgdq+wEUhitEI/
	 mYUQguo70p8rKXpAjcGhlxXQ8afoWIDUe5Soaj3y+SsMIQ6AoezbcSA/a6suFx3u0bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797133077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rn0BJHmm6INE2rcw7KG8hd7V4gz10HP1A/q/2QmpPfg=;
	b=Quru67IKsCBux+nYB7m4OLVngaoQY5Scov4ReJmReUn5+lBFNpiXYb4h2TqFfbxr2Ct2
	 LE1UvB0Ld+L2Nsp78ZehBnx1Pv8LbSAgz02l03iLvS8THrhCh1IDaq6DQhT4k/yexucTI
	 AOuOsZ8hffjE7qA4sCMkaCqWycjsVJvgZj5imudm4tI4T02Br3cyq9yPTuQ4hkcjO2jcd
	 KfWx30qe16t8zzvOiIe10ViIJ8JhahdU94jc5K5F2zpnUzOLMQYQneTzssoVow3nyv97U
	 a+3Ii4ov66QHAPAHdCeS6eqGYXFYlMaKNABUvj/9ZdVTvbyP5bDUTUd19PGyltc80tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtQynIQo;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0D0E606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0D0E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JtQynIQo
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a32576da88so1276851f8f.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 19:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797133075; x=1797737875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rn0BJHmm6INE2rcw7KG8hd7V4gz10HP1A/q/2QmpPfg=;
        b=JtQynIQopC4vJ91bOD7xTY1W42ZJTlC90QDQNk0EnqpnoWTouNJLe3aNFKhnCMg747
         ETbY8UyY18U0yHSr3qD8qKcnLPLPJFKwUdgfsUhj1WWWqruDNV70XSfCCk3B0FbkD6OZ
         CRVOnWaBIYz4xMe5wH2YnDY1JqrKVv56Foz+9mKNGPFU4ebsH9lDjk2z8ip1ksgD22yI
         MbRaJ1xpc+bttVgsI44pEfFCMDjc4o7Mcgka8NNaa4Gt1vAsRo0ql/ovzOpDwSLcvSSr
         lh3VTzBZUfPi5IxZCKvbf507hz3edS0JuIfK8u8gZlNyWl8M8JZUEi096aXGUg4bvLFl
         Cb0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797133075; x=1797737875;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rn0BJHmm6INE2rcw7KG8hd7V4gz10HP1A/q/2QmpPfg=;
        b=1lNtcBwOX+LHBnEiTulN4O7D5lHl2edURLzU7ihHyJ49KsPpf5nW7KjotsCdv/EP16
         WryF8t+eIhxjNMmRdOZD4Tie925xGkf4AW8LIH9CTcORtrDcTfMfjoOjLO4B0yoa9Q86
         tjp9yPBG5kV2edgMxW6y/P4yEnXT6OVMNlrvO7JKXFiVSe0S3+LMVNFG9655nkHCOQrk
         5Lfx0ynlloTGTSVXIi2ikJXZJ/cqa9VxqXmYJnDKIxtQS517qT+RJUnDwfEIijp/jJuW
         BPNCtKwvA3mmfomD5EoD8vfJ33jM3toUuKgrc3cjmjr37IXapIfB8Jch7OFpRGqnovyb
         nFbQ==
X-Forwarded-Encrypted: i=1; AL+hErGb4IUnKh5UOYaEzfl9gsU0AhM3e3pDc9kdr1F7LzovEmvZleB/eGOeS7uExvL6JGvFCXz4P47T+NgQUnM=@vger.kernel.org
X-Gm-Message-State: AB4q+uES+LenXEKmwctpkuOyFF8R9LC7KcpF/emQ15smIxETwNBgaxIH
	vg2vimXBw4mApmkyFauwMWgqa+faIEaZv0hYeWHh8ejfO15pHVdRnVO7
X-Gm-Gg: AZFdTZeEzGWz/mvOu1r9XnZ612AhsGQU93MphSf+ljLk0zxjuJebM2Ual56q+siaYTE
	DrJrCMQ0lDncMaun9kb5WeenNeSNObHy+IaRADpjemTvHA7Dtgm6QNjYcg8tVpV/xOoaSPC9FcB
	o3yNxUbIH8GGOma+V0TbE2fQqPTauudACQ2ERkAg6esYehekOmxy6ZQAfHCP3D9x7YtFBXOpQaj
	Gude8AmgYKmS4oCqdEfL16YKV+NxB3RUoPOpLXKTHAKUYRMtgpTw/D9KRBVRndD874WkbumVRcb
	wiVWxBnQhzNIbzn/el6k6BTWhnc/2KyQFpvJMMjlnXZ9dJoGOrTtI6AKtkx/jYjJjvfxNORIDzm
	A/9hSEm/+DZVv8wb+W9KFyS9wvtZPaVvve2T1uooFzzz5wTGSEP9o2+FlqCQ6b5vm2sHMUEZCgr
	tZRb1Y9Zm7gaFhroXcuPhrX/t8SIDs2MR2sSFCiXJvU5g9ji3723Larm67/o+jN0ONAG0Ob6zt7
	8uKf0lgN0AkgFzi1je0KS1Ze6mdQbtOqfls0/Jy84X9fcncSEwzCEFIEwcaXFXXo7PbDWhYEuLW
	UZuLz19Vf+sC1Q5ntJsqoVenxiEtgeDHiePuuEoUGPlHWnouETyql7YRG8LG2ciwna/kmgXma82
	dAhV2XMeyaclbow==
X-Received: by 2002:a05:6000:1acb:b0:4b7:6dcb:e92f with SMTP id ffacd0b85a97d-4e55ad99808mr3758510f8f.21.1797133074814;
        Sat, 12 Dec 2026 19:37:54 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a15279csm1133816f8f.7.2026.12.12.19.37.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 19:37:54 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracing/syscalls: Fix the user string argument of kexec_file_load
Date: Sun, 13 Dec 2026 03:37:25 +0000
Message-ID: <20261213033725.29486-1-devnexen@gmail.com>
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

The cmdline pointer of kexec_file_load() is argument 3 and its length is
argument 2, but the event was set up to read argument 4 (flags) as the
pointer with argument 3 as the size. The read always faults, so the
command line is never recorded.

Fixes: 011ea0501daa ("tracing: Display some syscall arrays as strings")
Cc: stable@vger.kernel.org # 6.19+
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 kernel/trace/trace_syscalls.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace_syscalls.c b/kernel/trace/trace_syscalls.c
index d9190fdc030d..94ac05c8929f 100644
--- a/kernel/trace/trace_syscalls.c
+++ b/kernel/trace/trace_syscalls.c
@@ -1087,10 +1087,10 @@ static void check_faultable_syscall(struct trace_event_call *call, int nr)
 		sys_data->user_arg_is_str = 1;
 		break;
 #ifdef __NR_kexec_file_load
-	/* user arg 4 with size arg at 3 as string */
+	/* user arg 3 with size arg at 2 as string */
 	case __NR_kexec_file_load:
-		sys_data->user_mask = BIT(4);
-		sys_data->user_arg_size = 3;
+		sys_data->user_mask = BIT(3);
+		sys_data->user_arg_size = 2;
 		sys_data->user_arg_is_str = 1;
 		break;
 #endif
-- 
2.55.0

