Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798732279;
	b=Ig8C4aqFjrM5VFj5lyVTEbt7RILgPztvWcReq5ZvFOIfiymHjLpvXicob4pMxwwTc8EU
	 Oi/nuVXgMHSsd9CO5yYPEFoKtva5LIBt2SjEXueLUCwYdu1/qyUb3jIuCmTCS5A/LIz2J
	 Dqb+hR1kBRjqdT/cXPtOfdyR4gwsP2P+IzxK80Meb1a9tqMF3Gq6Hte5/GSCP0i6YYfC7
	 VePWuU3gr3vSJaVCa4SPk8FmtkKK8m26RvrRAqpg//p2uSiqX5pYSNmq8rN0g+M/0IqUq
	 Ua/uPdfs1HhLGOjNSjpCLfB2W3da20t2kczT52TO8aC0zDJ0/053rqpX1nST+KWY1JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798732279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=1EjXCPi5Fzr7E6vGIIv9uiayjOO3FLeHd7DykGFw32o=;
	b=QjtWU+eS410kyP87qLUh+4cQR17F4bwEDnK3g38jnzoZCW6EC8T8XGvLNx0EDllTRPGV
	 yrD4qQSaOArQoHtzLMjrbNj0Fkee729i6MSxrW8U9G8OqUs4g/uOAhYgVoEB2t2ns59s/
	 E6viahXi7IdcZjW8jaKDgsk4Hn+VP+1iaWK5O3S4tCJRAAORsoO60XDueTwllGd5wj5B5
	 4CzdCbNi+az6EC2HV+q0iWGjhZe0JKYg/f/q6Mz2bUIpvCsZsXMhV86Q8Mt6MO1mAUg+D
	 ikjvRzJyhm87xU/26Wr+IuNrucazTS9EAhDQM4M4YbKveNmY3nsc7hjvQXhWjHEgdMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rLqyw+f5;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC483606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 15:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC483606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rLqyw+f5
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f157907a7dso3149131f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798732277; x=1799337077; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1EjXCPi5Fzr7E6vGIIv9uiayjOO3FLeHd7DykGFw32o=;
        b=rLqyw+f5NYyGiX0CYX9DYt6DleOrifb0ZHuzN1REUa25PR7VHRGUDnKrBgeLcHU/Rq
         zuEyr8PhWnQPjjf17zqlO6vjv0UN+NdnfGdYw4FoLbZAABZSLIO+3qwlJ2I5EzJ1Cdi6
         N9OOea4Jrcksa1sK7ADskthoH5GCzp4VtMhB6KUBGof3gFVOiTiEujyRIh7CmDgD3EZY
         hWiFAoyrmlPa+FxleE/Dhj/9j5THiFnpbhiaML6Lh9MYBgDjKPfGXvOkPKia+v0k8ZLo
         wXATDbPcaOVkRxy6nuBiAyk29XTROYct0aX6enaKEe5VIwZlPkr3f8DFSsXkoZAPKvVd
         vgaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798732277; x=1799337077;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1EjXCPi5Fzr7E6vGIIv9uiayjOO3FLeHd7DykGFw32o=;
        b=LU6Kb2nyZACcB9mZF26f+D4e8o+nnPpRwyPN9Jn7RiPbROqzTgeNTv5QRAZNKEXXNI
         +ysFliCna4jtqTb8KBwh9Me/Z09S/HBReYaAr0H8fKn+ipq7ve6gOthiIcZyQzD57+Fv
         o36MRyyhMgEjr4FQxII0laRqFsI8E4oILLlmGuRRFIvlWuMIB/bKkJoJzLLZ3WZ5N2T6
         RjP8fbCf1FpsePiZtZXK8qFVOnjGbsT/n+XBvikm+TGk5kIKh15z1mefj4R+GrYZTQkg
         DXE91z8ZHkkTnwS6Ch7LisdW/4FdV9TQ/KjSlIPq/eaadq+A0F7q7cTvS1EtV0ySvcVl
         S4Zg==
X-Forwarded-Encrypted: i=1; AL+hErGDefMKVqee/OeVXABgwVNK5Zw8he6RKXRlMthM5FgzET9pP5XlgNfoPJGQp8v/9PhboYlvu3qCIt7cOsc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/zpwBRTDu3j4PKFkBSHiux2NxHp3sQ6jnyrqxMCyfQRmTwoO+
	HA8zOHXPXk6CEUpfI8P/z/XQqihcUYBkbmrP9SngXQU0Kt8BnCD940U=
X-Gm-Gg: AZFdTZeVvB0bprbRSqWbgkuxdlnaaevLe65MYOtRIGoGibvswg1LeKz2sBMwHRd7Dxk
	9Y8qIsphh2RkMbMcUWK4csOhVpYD8GPjGn3zTWfsoykIQCCygfoZPHIZmjvsv0ZTcyxIcaWDLGr
	mykYB37+VQzI1mxcJkLY7EcTfUyfBco7gab1fmOyJXXdgGScr7aPVh+ei8m0PcHfG/XuEaXW4yZ
	3hga9qrQ8J1VaihmzsPAsuLKHXY7Nv6844MOeCYAiGRObS4fS8Vokf471eR1XEdW2saqjQJVbXo
	jTkHgdtPJTkd7b4jvTj30hZoNXq0lp/THgkliY92/SwmMhWMDofcHrkhhoDs2TkB7SXW0M1wgG6
	eR7edDpsEFG+Q1XlIUmX+FZBjwixGt8TkwqSqDXQPA92eyt3e+qeLLozPaWVNtYJ9GcXRqluWUP
	FcDoOnuSTCdZgOiYGoehMgNzhsuiUjgRI6gYVB09SMDKHIpnDSVbiHStoXalSKqfCJ8i2TUeBSs
	2pyx1U3Ocv/b+mszGdqpAjqaL0ER+JcIRfhWLFxrlDTPqCII1vXzFiuOh1wHmERAmTcx4IRpchi
	I+UCWa8l/QAa7RUnFJ4Riy+OhCzyqZXmCYaZF899z/98zR0GvHZifEjlbb2vLa+r9jqJxwIC3IM
	fuvJAvbcp2Qqlbt0W5e1WLpoEh4lXtmzkAG9XqqHExG0=
X-Received: by 2002:a5d:5c81:0:b0:4f1:515f:9a24 with SMTP id ffacd0b85a97d-4f1515f9cb7mr30345004f8f.50.1798732277272;
        Thu, 31 Dec 2026 07:51:17 -0800 (PST)
Received: from osgroupL.lan ([148.252.145.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm77601534f8f.9.2026.12.31.07.51.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:51:16 -0800 (PST)
Date: Thu, 31 Dec 2026 15:51:13 +0000
From: Jules Irenge <jbi.octave@gmail.com>
To: peterz@infradead.org
Cc: mingo@redhat.com, acme@kernel.org, namhyung@kernel.org,
	mark.rutland@arm.com, alexander.shishkin@linux.intel.com,
	jolsa@kernel.org, irogers@google.com, adrian.hunter@intel.com,
	linux-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
	hpa@zytor.com, x86@kernel.org, dave.hansen@linux.intel.com,
	bp@alien8.de, tglx@kernel.org, james.clark@linaro.org
Subject: [PATCH] perf/x86/core: Replace snprintf() to sysfs_emit()
Message-ID: <azZ58R0BpO0bAAg4@osgroupL.lan>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Coccinelle reports a wartning

WARNING: please use sysfs_emit or sysfs_emit_at

Following the advice on kernel documentation
https://www.kernel.org/doc/html/latest/filesystems/sysfs.html
For show(device *...) functions, only use sysfs_emit() or sysfs_emit_at()
especially when formatting the value to be returned to user space.

Replace snprintf() with sysfs_emit()

Signed-off-by: Jules Irenge <jbi.octave@gmail.com>
---
 arch/x86/events/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/events/core.c b/arch/x86/events/core.c
index ab1638a09ce4..20fb2c8862b6 100644
--- a/arch/x86/events/core.c
+++ b/arch/x86/events/core.c
@@ -3185,7 +3185,7 @@ static ssize_t max_precise_show(struct device *cdev,
 {
 	struct pmu *pmu = dev_get_drvdata(cdev);
 
-	return snprintf(buf, PAGE_SIZE, "%d\n", x86_pmu_max_precise(pmu));
+	return sysfs_emit(buf, "%d\n", x86_pmu_max_precise(pmu));
 }
 
 static DEVICE_ATTR_RO(max_precise);
-- 
2.56.1

