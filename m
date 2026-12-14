Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264708;
	b=QcZ4f6qap2mfsXRdX1DiyL1Bf/FtauTebISza1MGjA7hKTXEijl2PbVPuxMMwt+xKA2u
	 CQXflfDGlB5J1ZxzOdpcFcbZ/L/OXy2oXVYGuBDckuwthKx1rD84mbTHa5Ejygc4mpPcX
	 vEUjni857d1VHiDBTAMm8sqLf5NrxK9KSbeqQ2D2OXbxTXsUX2HGTHJWWTy5YwDrTsUgT
	 PxNE1AROd3sfcSgRLIZD9y8mmglsspkmSvxoui/YosPpwpgMyVo5VS085EkVZWYfXaCQw
	 YxcuZUvB6ARHUzVjBEGrcdrvbkFNTBh7BtMG8CP/FDE6lwr9SyWUV6lSTZ+f5W99wJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2jfQo75z/Hdiihl3gwI5Tuvv2ubnUkEZ5djs7Oez+tU=;
	b=oNUdQ2aRERMtMEVwVXJjTpmkFApKn4XUyHSRdMAjyfno3UcQP1i1H8NqHr7aVn/nDyRU
	 G9mmuuNFfgt21Gz37ObxOMCRGqNim2i9xu/2bujGLEyeVj9ztgpnIMokc69ade49KRc28
	 tcQv778cqSOjSjh8MJEvuw/3jIAMjoJNjrymtV6xUGnMIhe05K1WxJ4a70sYIXFk0EzMA
	 AYh7r6R8zlvAoxtVWG8bhCPpFPDUxv4clT6zx9YDfSjkGgLUppwxT2Fp+m7bjgZeZ9UfC
	 3PYExkBX9s+GQFg4M6o8gPSnDLPaK+KphXVSX1OvKZ6gSDCACk9GdCsmCQT6OmxFNdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iGdyVxce;
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D471C606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D471C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iGdyVxce
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-99b49d6a5caso899952241.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264707; x=1797869507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2jfQo75z/Hdiihl3gwI5Tuvv2ubnUkEZ5djs7Oez+tU=;
        b=iGdyVxceL1s0Jk06bVrKG/NWd5lzaUI9iuU0o5Tolx20O9ZNv3g+GeptvdiKNSO798
         03NsI1n2wgaKrjbQjUtyqM/2S4oX+2GZI2+mb2+OST5Jmr7UzFaBYSHz6vDae08h9YIk
         ggF7SPUnd02HRFCOYnY2fOToQoM+DrmPWK4S/dsRH5ScGhoKWOl11pdIhpaZH4GMAbE5
         fR+N0daLRdSLOibioo8TprvAnHhBUDfiqK8YSnNdK3CCxkGV3OhaHhUhvEeuOuhzvVoB
         32x4ZcgFHMCq8W4FMGF2UZ4jsxq6L9j+R8WKSQFTwxmf0WXg4KmMCE6jrb1mOMOq3gqm
         2TKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264707; x=1797869507;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2jfQo75z/Hdiihl3gwI5Tuvv2ubnUkEZ5djs7Oez+tU=;
        b=qMUhXbJi1GCUKuPhHahzOgz2ZzUiCEhJqsfZwF+rnAY1m+k+6BCRJ96zZsGPq0rfc8
         6npePTHOjRLqfOdNABdiB7feDeSZjRGtuqshn9lQhkd0A9rQSLqSCIeqZaYT0Thls/0i
         r9nNi6Q48bpPJjZ1lS0JVwZewY8rBZmTVIjteicS2Xm8klVH+NVVnHm6udP1QRb/lHVN
         vscPYrdToP+VuTezvOyEcHOiVCKqrXbs9RE/upgHC63SkAnWsUXbvTLvf+cqma7y2bHL
         nh4o9/jgHLAIczIWfKLo3XkFUFZNC4nH6KQQU2UVoS988dQRGbF0Mo4+QM2whKfKXGRn
         +Hkg==
X-Forwarded-Encrypted: i=1; AL+hErFGGwuXv+beA54HOWrxSKj1aYOyRwnf+8JEstonxfiy8znx8wRR/d8bCz2yukOZEHVs5PKfoG5RYPqVmPw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMf8mbH30wWLTqZo02lPjDD49v6/ajknUWvsGgw05jNvpEul02
	NB284HLbm2npuasg/txXVDe9s58wZTExpTsG06D/q4VFHt1ZmvtMRAy/
X-Gm-Gg: AZFdTZfcsmFAyzW4+MSagPQIp/9Ri4uAzQkW2wpaY0tbCCwcuNCqj/yzhlDbo7Nl5G/
	vGoqc8AuM9rr5RFQ2BcB2acBy0bIL+GcPHj7N0ewspOBxT1RvazRG9dZMtURJAn5hQVQMdhuLyB
	ejxCeTTir6O9gOP8ndgwKPQdtFtIuWxqSTbPSYfgzHlTc9vpyVvOY8zg8jEotDQBIbQq/myQG0F
	s0JTp7B/7XMc2M9VwKdsPn9afw13YDXtYSXNe6L6Ru6H7JlnvKpDNQOiPXndmz0RLwY37qz4YSD
	NHmfNQ2hm1oyFVndOYpcnDCVRjaDg8P0Xar/eKH4HPM8ZzVr4PPn0iJkX0qACM6so4K9KS+vQVe
	lI0yLCgAEQgetsEgcyJslNtdhtotZxUI+ztluKYk8KAw3wduyP8EU0POM0BRj/BuadhDxskXlUj
	nvtMrRPOkefT4K9zq60p87FyhBDcwBCBF29AhuyaMDjVQ8p3Eb0opG7rMUSPPGcN9SsSjuBesAd
	z8PJzfXdQizaWwz+Y+D2rKkt/HVinjO/PBuifc8ogTKsEx1BA0zW/4TkbjIm/Fao/3HX40QZRbl
	ywTeataZTMa1XLYUQQdR95zpeEPDxY/jnNk=
X-Received: by 2002:a05:6122:4d0b:b0:5f0:35c:60ff with SMTP id 71dfb90a1353d-5f17eacd39cmr3299662e0c.22.1797264706613;
        Mon, 14 Dec 2026 08:11:46 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id 6a1803df08f44-92407c60e08sm38464796d6.31.2026.12.14.08.11.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 08:11:46 -0800 (PST)
From: <petegeeg@gmail.com>
To: "Steven Rostedt" <rostedt@goodmis.org>,
 "Masami Hiramatsu" <mhiramat@kernel.org>
Cc: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>,
 <linux-trace-kernel@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH] tracing: Compare field offset in compatible_field()
Date: Mon, 14 Dec 2026 10:48:11 -0500
Message-ID: <20261214154811.0b25605f2f163195@gmail.com>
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
Content-Transfer-Encoding: 8bit

Named histogram triggers shared across events whose identically named
fields sit at different record offsets silently record wrong values.
When a second event attaches to an existing named histogram,
hist_register_trigger() reuses named_data->private_data directly, so
the second event's records are read with the first event's
ftrace_event_field descriptors.  compatible_field() checks name, type,
size, and is_signed, but not field->offset, so sharing a named
histogram on pid across sched:sched_waking and sched:sched_stat_runtime
records comm bytes as pid.  Compare field->offset in compatible_field()
so mismatched cross-event named triggers are rejected with -EINVAL.

Fixes: 5463bfda327b ("tracing: Add support for named hist triggers")
Cc: stable@vger.kernel.org
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
Tested on v7.4-rc7 in arm64 QEMU with the ftracetest trigger suite and
offset checks. Applies before or after Kyuwon Cho's v6 series
<cover.1797148495.git.kyuwon.cho@skku.edu>, which extends these checks
to expression operands.
A minimal reproducer is available privately to maintainers on request.
 kernel/trace/trace_events_hist.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index 7f5ec9ff1..88d455a32 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -6473,6 +6473,8 @@ static bool compatible_field(struct ftrace_event_field *field,
 		return false;
 	if (field->is_signed != test_field->is_signed)
 		return false;
+	if (field->offset != test_field->offset)
+		return false;
 
 	return true;
 }
-- 
2.53.0

