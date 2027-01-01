Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798805875;
	b=vzQELYQceb6gYIjUMyeLbE33PqBIv8deUJlue+OI+Q5qv47X4XSGTGDPgjLyrr5ZlgS8
	 V57fs2UYcyUpIXAtSv0DXQBI5GzE78vg5JlZvaJYnwvuCCuX4XXW2E9Izg9Ba3sTuhRPr
	 reW6cudWA++VYmcCWzzNkmW9AEFhwPy7zDZ6LLx865gmRIH5ncno62IKNIytl5nMCwSXm
	 yZaPlDrUlGHpvHvCmkhAJ1zFjkDkAr046ekvkb4xfdNH9m9sifB0H5L0on6siJ1z5HmhJ
	 LyAa7vLdebuBhPejzchKCmnHaocj2JDKJpqSnJG8Q0TxXZ1hxykiskzAMiaFSmSSEgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798805875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1sTq0rZNvFKOHDRCMSYKNaONrm9D4JYJbnsayPWKtKU=;
	b=32aAKLMD8gdaIjsVXvWuTRI7tkSf+ewLGDqyEFORzcmUvItOh/V2UJ1cX+us2GbdfJwq
	 348NUzvz3kFGSjtlDRqxjcecti1jPPIss4aHimOjAJwsm+rXzMJeLFFYHulXqoLjOxgGY
	 lFcQD7DWwoKqE/lU+aZ7IPw8ZnAmzGLJP0PatGDNX5S97Xdals1TDTeGuC7K7cs7eia5L
	 HdU+ht8DXYH7OUfCnEHNgWgN1gJb2/JVz/fov/GppTMpNA2DcZstsz78EjKEDnsDIIuxA
	 ubMVCh+aUiXJIJvZvi+GTcSDnnxeOFRu9DjfESRVtVyHXDWET/wNEqwtHo5g82DyRBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNxWwu1P;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA506606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 12:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA506606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNxWwu1P
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so3966190a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 04:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798805874; x=1799410674; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1sTq0rZNvFKOHDRCMSYKNaONrm9D4JYJbnsayPWKtKU=;
        b=TNxWwu1PSfTd1m1YMs3W7EiSi636LJKbycnI297O8WgerVynW6b6jpIwvuz6ji5XgY
         eAa1ipmo3Wt+v6BINnW7IfO7jX4ELCn7jhmh4znpxstNthcP0z9uHnLB8DVB5ezlACGu
         b6blyoDzveCo7LMrNsCChIw61r9KIs4GEY79O2exjWpKDkdw7Kdfu+JI+BRK+cGfAyVe
         ZYCYEUEVs4sn+ITtw+3XWGS2eUZ64rCVl/1Ba2BYtrfNomlBe2osr34RaBqI/+KyOmKE
         PvjZYGM9qKYfEjis9sQzFyQJrRIo057LMAaDS9pYKZldU1V3+VJQ4xsL2C4VFYRnmfd9
         9xqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798805874; x=1799410674;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1sTq0rZNvFKOHDRCMSYKNaONrm9D4JYJbnsayPWKtKU=;
        b=f1FHXTAREPW1mTzULc+xSn/oaAxhjpf5vIPkLECzLYoc7GoZrXgJZ9iQSlics9desO
         18RWd9vlbR9Tpyv3+Fhp/6XsxCr1lHz5LeC8pMnBIB3nsZUSEslHNKStu9FBaNH7Ank+
         myTZKUyPTVAkWky/s/0bcx9wGje3OHggHEKW44e9f1X/k2lM/GBCJjymB+xjCCcuoVWZ
         Ro8mhrKrPXlY8Ac0prupvOQ5a8ByIt8xw6yQsUGVRGU36WFOi3bJhiq/HrV+FIZ9Xw4H
         q1FR2F0L4gqmjVrHseVMFGYBvsDovDoyMmr54eckEv3aCWb3x8E6dmIedGEp4IMxUpD7
         oxTQ==
X-Forwarded-Encrypted: i=1; AL+hErFpdIL0mBdmLwGhVd1tvM6LZ0ld0Wy8FVlwi4z/lyyp107VL1jcKM6jPAOPFdN6aTRJTiEFY7XqkNiMYc4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKK8RxI80iADWVDuonajlLmVYsWwwBUUFbiNx3bzU2QdN+8kGq
	MwgnNFAY27z8iBv+uGHmcld8SCrdAPVDWfKdzZZJv9ju2zAo8zVRgwRaTQdbJ3bR
X-Gm-Gg: AZFdTZd0f4r6L98UifUd8bZk0KRv3+8eI9NVyrvTWKJkjrAcSOuAzT1x/RnzCitoYvR
	Nsk8z2ZPtBW+B5KT8DkIUl0kTG9tdOTckwCiR8L1J87is5ABzzd8RVoXWshnJxyWYUDwp87KdPy
	sjB+olenbLgauKk8ULDhGWF9/XrYCPySjqr+v4M177rIg2PPOc3z0CzHR1Ow1U57utesuiWBEaE
	SM+DjuBgnIdeZkCAYNJujWZFVMMnFM72dR6NtCPfDn9TwsjICtXAe/LiDKFRAoJTG/rLmb5bu/A
	rNaf/0Q/eiNfrZ9QcnRF+MwtRQzCXcOTu1OJ2bzQyFi8eL+dka4alaSePYskm3MHzeCAosiF/PD
	NuuLqo95mtZfH0L2A6RINCzDyYaK9IEW8kD8rQ8YI3tfBOyCrMsSyve1tWqxZVhF/6vUWds0nhz
	fenTbLPblHXuYetyGLE6ocmHDjLnAY2eZz95eKA7VlPBaTFXJa14ft2MKO06yW87A8BdK7j8WC0
	XKysqC+3qlRIcWYcaDCQYUp/x77VwTtvD3jUVFn6iC7+zOaYQ/MeuN/xMb34riWkCpZp2LXIqIm
	LI6oELEpeZUVj6+9AxZe3zLSaOBWErz6fnzzG1pr71l1+4NXcgu2
X-Received: by 2002:a17:90b:1c09:b0:3b9:744d:1f5a with SMTP id 98e67ed59e1d1-3bbbb8dde74mr23956188a91.50.1798805873904;
        Fri, 01 Jan 2027 04:17:53 -0800 (PST)
Received: from [172.25.0.2] ([112.10.199.210])
        by smtp.googlemail.com with ESMTPSA id 98e67ed59e1d1-3bc6a3879ecsm31893113a91.4.2027.01.01.04.17.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:17:53 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tracing/boot: Leave tracing unchanged on invalid tracing_on input
Date: Fri, 01 Jan 2027 12:17:52 +0000
Message-ID: <179880587203.954938.9208053365269342550@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

A malformed tracing_on value can turn off boot-time tracing. For
example, the following bootconfig enables the event but records no
initcalls:

  ftrace.tracing_on = 1x
  ftrace.event.initcall.initcall_start.enable

kstrtoul() leaves its output untouched on error. After reporting the
error, trace_boot_set_instance_options() still tests the initial value
of zero and calls tracer_tracing_off().

Only change the tracing state if the conversion succeeds. This also
makes the initializer unnecessary, as the buffer_size option assigns
its own value before using it.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 8490db06f914 ("tracing/boot: Add per-instance tracing_on option support")
Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Tested on x86-64 QEMU with lockdep. With initcall_start enabled, the
example above recorded 226 events instead of none. Separate instances
with a non-numeric value and an overflowing value behaved like the
control instance after the fix. All three diagnostics were preserved.
Also checked 0, 1 and 2 and ran the 06-instance boot-time selftest.

 kernel/trace/trace_boot.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/trace/trace_boot.c b/kernel/trace/trace_boot.c
index 2517759e79..a1a97c2b35 100644
--- a/kernel/trace/trace_boot.c
+++ b/kernel/trace/trace_boot.c
@@ -28,7 +28,7 @@ trace_boot_set_instance_options(struct trace_array *tr, struct xbc_node *node)
 	struct xbc_node *anode;
 	const char *p;
 	char buf[MAX_BUF_LEN];
-	unsigned long v = 0;
+	unsigned long v;
 
 	/* Common ftrace options */
 	xbc_node_for_each_array_value(node, "options", anode, p) {
@@ -45,7 +45,7 @@ trace_boot_set_instance_options(struct trace_array *tr, struct xbc_node *node)
 	if (p && *p != '\0') {
 		if (kstrtoul(p, 10, &v))
 			pr_err("Failed to set tracing on: %s\n", p);
-		if (v)
+		else if (v)
 			tracer_tracing_on(tr);
 		else
 			tracer_tracing_off(tr);
