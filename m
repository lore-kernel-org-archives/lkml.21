Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798352319;
	b=byaHEGjaZSABZQ/ZWQFjUDykmQiMh61W0f5tTp75Kh2UEwQTfjFua9zMy1vlkyafvlJN
	 zr9Koq7QeL8UqO93X3hp0WXmrY9OO71RxNZI8k3KEgPJv2S/JWeRLxDouEZF7uPT5KSkZ
	 VOV4Lz4n+mckMisxX4pXPCcClDzQa923KIfBLUDloSuENs40AVLyM+QQiQ4SguTAZuC7M
	 p9eOSCIUIBam5FzT4R4vuOsMgEk7UIirouAP/qNaWf0teQnQ7ZbNJR6Qah2qYaC1YpnFU
	 Cb8rRXVnYI3GwrrGcdivXHVQSVhKH2lIKt3fmuXyCzSBu6RHrjHZGf2IwjNSpPIT94w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798352319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jZRwJx6oFWMX7NlZLBwucj52/Fw7lBoNELm4LdAfy/I=;
	b=POegDYBNWP3TQGIqGPSWjJ27dw7n8g11Mnj6dXo6h9UGCyBwG1lOCz/6ZoUMJ54P3Sh6
	 nidP7xp5IRvlhrYlBKQW8DNBwvQxYpASfypZxyEM0DoY8Pr/4nVIJB66m7DFfOEGKhI0u
	 U2tUh0hyaJO90Te7Eb2uWfKID1u+qIfrfe75aMhMsAdh0UnsfChZwDpkexHGIUpq8A083
	 YxPCACMUvhGMZIFZNIxlvfSLMhThofE9tl5YkDbGgX6Gm4vd8wRK9TxAF5YVx/PYmlVfE
	 sN6TeExn8VEaJ3+HF3PoW9eJKZIi4MJu6wFHbPMLmSYq28mf6QAmY49+erUh5OJmBxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6uhivT+;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4E5606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE4E5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y6uhivT+
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso1885928a91.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 22:18:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798352318; x=1798957118; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jZRwJx6oFWMX7NlZLBwucj52/Fw7lBoNELm4LdAfy/I=;
        b=Y6uhivT+ksqySrqAPseq+uvtqcERmpQ0EvavjKUfDwJjwdolx5++QLQPnhCWd3kgLS
         juRui02MJsO46GQ3HWtSafaIRY2cPCwFpdSG7CCfFK2nXKGbWTMinwsS45spVSiAiIsX
         lDMG4CiBAeZYO1stC+kWvdWIxtNR75ECo3vjnRErCy5WYoEYl+vk0CStp5nDUkcJX2rg
         vBoEGNe7o5lX7Q3hnYu7ALs/4J35K5fejx0QHgpPbNc7iMMAXXWaUfUEDVMooR9LQ2nB
         KNhKus9ewuWjimT3YsBFRwwf10M5X46T7MTh/U2SykCAzYbQkObrRFY7znhZ6kSfYMZ5
         6CBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798352318; x=1798957118;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jZRwJx6oFWMX7NlZLBwucj52/Fw7lBoNELm4LdAfy/I=;
        b=tO/i7+Ql70MMCHhq/XB6ng4jQ+zwv1MVCo4VO1oT3i3gSgwkH8srIcN5LzkIXv6tEL
         W1IHF/ixvWasSg0LIkfr3eSxC4g1MQRPX27vh6m8y7ixy+KqB/AFR0r8Z0onRCIjQfiC
         2DOv5/6MDPtClLjZ59vjI1FxG8wlEYijJC86ZlaGfSnVnk8lxfVXFrqaEgRrXSOuw363
         9XDclAjTJldUdyFICSla+EjFfQpwte7/0qOdvm2ddCw4kJ0n1HJs35pWv1MFXLkSKkr/
         5PBFCT3g9VVpbQ6hfeahOODkZrcN3QVeZf8PPtZQzosgpe9wtGUYeWDhYsyq4A9xylAG
         TaFw==
X-Forwarded-Encrypted: i=1; AL+hErEO3fp0XDLX9VYLirZY1HITILlRGRtLeYTxoXFvCctYHfrBIn1ZCIyi8UplkCaCvW/Xk0ZgQrPqYuGHgGo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/k22cxPCB6o4TKxbt4jEw6jhOvr6rGrU3W0DYbW69aOc1cgBl
	ls3IaJ7hbaSd54ck+1/KiQuMNbDplYpOPq+6lKCLSFD2P/QMkdRT1BWDfpLrSrP/
X-Gm-Gg: AZFdTZcanM94iK+W/X/2o2RIcTO93GEQzCVr8/uwdDP2o4ZWFqPXGSaxzqf3oF8+XBN
	AXwzwyeqbpCt5Zq23cx/HJBPJaFqQJNNXlwZVwZbaVqpk4gZNrxp6lCa0yIjEwo8hcdzaQFJr0Z
	Cjsys2tCnLeOVHaad2KLkPaKB+kyHiPKMyP3UdD434KAt1iuKUF5tjURT2DzkQMACtYd8Z6pivd
	BNJYG5MNLBgwg6XD1J82Z7/ePzmY1fk0+8xaGCnCDv9pnTSitybE/0krazuKbr2mZuT94sJdp1V
	XhEwPowfrnmR1YPlGj/a6V2H0lX12CbpwZiypqe0Qf82LQByHydIkpwr8LKOOLv/madx6kvbGRg
	39CZIg64w8rhSL+PXTh/erGjXDgWp/bLu9JPWVlaBWgP0rMZSZvZM/JzaR58CMMDLpyoecWS7f3
	w9RFRHHavYDslmrPH/79KoGmVnoEqdMIvAIqZYqqfMUPv3bWBjJXjXrDHQSSHE2RdiWzQgOrk4t
	Cci+aOoTq+wI2VA8AcdzMpjnpnO102tcs6dUaldphV+2CHRzwQ347guq6h2I7CKu34Q1eRpzLM7
	BIeh+TC6becN8e+kgvV98/lI2IBe7QGnqWC0wHiSSqj1e6rFB3/z4JfvsG28IuE=
X-Received: by 2002:a17:90b:3d8a:b0:3bc:2e3c:b7e3 with SMTP id 98e67ed59e1d1-3bc2e3cb8a3mr5333116a91.56.1798352317890;
        Sat, 26 Dec 2026 22:18:37 -0800 (PST)
Received: from [127.0.1.1] ([180.154.13.193])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba839b713sm17555572a91.4.2026.12.26.22.18.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:18:37 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Tomas Glozar <tglozar@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v7 2/3] rtla/tests: Test the -d/--duration option
Date: Sun, 27 Dec 2026 14:18:00 +0800
Message-ID: <e260b2a97dbb068a23c116734ed2fcfe6ab86d49.1798352280.git.chaosheng.qu.linux@gmail.com>
In-Reply-To: <cover.1798352280.git.chaosheng.qu.linux@gmail.com>
References: <cover.1798352280.git.chaosheng.qu.linux@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

Add an explicit runtime test for -d/--duration to osnoise, timerlat and
hwnoise.  The test timeout is 10s for a 2s run, so a run that fails to
stop on its own fails instead of waiting for the usual two minute test
timeout.  Combined with the cleanup check in check(), these tests also
verify that the duration exit path removes the tracefs instances.

Signed-off-by: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
---
 tools/tracing/rtla/tests/hwnoise.t  | 7 +++++++
 tools/tracing/rtla/tests/osnoise.t  | 7 +++++++
 tools/tracing/rtla/tests/timerlat.t | 7 +++++++
 3 files changed, 21 insertions(+)

diff --git a/tools/tracing/rtla/tests/hwnoise.t b/tools/tracing/rtla/tests/hwnoise.t
index b53d8d440fc5..21eae115e8fe 100644
--- a/tools/tracing/rtla/tests/hwnoise.t
+++ b/tools/tracing/rtla/tests/hwnoise.t
@@ -7,6 +7,13 @@ set_timeout 2m
 
 check "verify help page" \
 	"hwnoise --help" 129 "Usage: rtla hwnoise"
+
+# Duration tests
+set_timeout 10s
+check "verify the -d/--duration param" \
+	"hwnoise -q -c 0 -d 2s" 0
+set_timeout 2m
+
 check "detect noise higher than one microsecond" \
 	"hwnoise -c 0 -T 1 -d 5s -q" 0
 check "set the automatic trace mode" \
diff --git a/tools/tracing/rtla/tests/osnoise.t b/tools/tracing/rtla/tests/osnoise.t
index d196e72c9b24..c7ac5b0a952f 100644
--- a/tools/tracing/rtla/tests/osnoise.t
+++ b/tools/tracing/rtla/tests/osnoise.t
@@ -9,6 +9,13 @@ check "verify help page" \
 	"osnoise --help" 129 "osnoise version"
 check_top_hist "verify help page" \
 	"osnoise TOOL --help" 129 "rtla osnoise"
+
+# Duration tests
+set_timeout 10s
+check_top_q_hist "verify the -d/--duration param" \
+	"osnoise TOOL -c 0 -d 2s" 0
+set_timeout 2m
+
 check_top_q_hist "verify the --stop/-s param" \
 	"osnoise TOOL -s 30 -T 1" 2 "osnoise hit stop tracing"
 check_top_q_hist "verify the --trace param" \
diff --git a/tools/tracing/rtla/tests/timerlat.t b/tools/tracing/rtla/tests/timerlat.t
index 34f59dc1336a..fe53950ca58a 100644
--- a/tools/tracing/rtla/tests/timerlat.t
+++ b/tools/tracing/rtla/tests/timerlat.t
@@ -24,6 +24,13 @@ check "verify help page" \
 	"timerlat --help" 129 "timerlat version"
 check_top_hist "verify help page" \
 	"timerlat TOOL --help" 129 "rtla timerlat"
+
+# Duration tests
+set_timeout 10s
+check_top_q_hist "verify the -d/--duration param" \
+	"timerlat TOOL -c 0 -d 2s" 0
+set_timeout 2m
+
 check_top_hist "verify -s/--stack" \
 	"timerlat TOOL -s 3 -T 10 -t" 2 "Blocking thread stack trace"
 check_top_hist "test in nanoseconds" \
-- 
2.43.0


