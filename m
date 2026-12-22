Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935102;
	b=3NWn0xMOroyHXg3grmrpnWiMTltIAQpD3eJ2eEe3ytY9sofQSRzt6WYhvIrfMyzrz9ss
	 9WgwGg2JtBq9H2CnHiK7mVy3W4brAFOFL4g1KUly/FR8wV8U65P/RwhHcs7XwboiEFllq
	 pLHDEDqc5laVO/ppvZa30WcnM8lZcNNx5s7wlB6lmQVrAGhOERsO0Yqj6zD6b23rP/0HE
	 YbU6V3FTcILIvxa/4X7poe6sld4QjGmsiCBMUfRi7cSFcyClY0cQF49RPX59yTX/Js4u2
	 6iMspK3a4OR97R6ORlH6sJp4r4xoyBpcw2PV6dvruvh31Y69f9k+inyRQaKWxCtSczw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AWGnhN2aJcq5EU1BWNDIynxlyBNCiFyfQa/m9LulSok=;
	b=ozlLioiHxPa0W3PQYOPbDgkvAWOxMIEr4ShdpAZ9yZ2A+VRBT7VEb0QpcUIE1GYY7QOh
	 wbsTt0tTTNDuCwFlRNOo9mnPsdmZMyr2JMewXHj7pckGwBvW92UNHVcTWKYc/6botsU41
	 ZbCfKjzfBV/amwW5nfRsAxIqCNrJ5njYheVsjGGKQwWlZYKuniMhDt9OrBuq6zcQ7HDyl
	 iWFwJvpPAe9IgA5fBsscXPl3jTxrqPReJ4jXaup319ev0hebLYj1uTStMDaHysJcTKXlK
	 mSDBbn2nwGxKMJ2wklP7togXXJyjZTOcyBwf6qz2TBsx2IV8yf5pZwz5+fo+fDS7Cqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHIGNLM8;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A270C606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:25:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A270C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHIGNLM8
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bb812cb6deso270962a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935101; x=1798539901; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AWGnhN2aJcq5EU1BWNDIynxlyBNCiFyfQa/m9LulSok=;
        b=bHIGNLM8oaebT13lA8HPbCgAwquA2AN0BWK1YpcjxblbQ+tfmjI+hw0xj9iWaKcC+P
         dihUD2sneUtfu3XZKCdi5Fu+teINOHPRZ+pCN/U5jM/wWrIezh52elLPGNLWPNWeZ5b2
         lIIwqK+sqGx/hUZ+9kjN/oe+iY5be9Oc6//hECgqFre4zB5XLZOoLg9FcUTog9skQuKD
         8fhfGRVjqoAtPVS9Oh34oJtRTwPsDrhOSbAujfnfyX8oiZq5ZTOJL1zzM02CXvLK2zth
         dAahdAxn1mXbGGf33J8NkOeSHfT7kkZySJqC7gft+MwUF36JUgdTMdebxtzBDk9jEeK7
         ndkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935101; x=1798539901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AWGnhN2aJcq5EU1BWNDIynxlyBNCiFyfQa/m9LulSok=;
        b=ZVbaHoSUj0CNAdhbJriLYRBBA1IESFjmnHKmDFM/TtbaIZv/Bsa/07eNlMiAI0YIzd
         9PZbqZxr2CQM4VPQ3fLJIJdbnXjM/7jrmoTcMOfLdKjFDSqOvtdgdzvMVmHixXvHAbLJ
         UpXBhT8U01Fno2G1eFsrZfywE7z123/ZqZIfv5wxbhIlRxMbTufMff0HHG66dJtTLNUG
         MKL+hLVkKnp2i7X7zq9Z85VUdHJnnGJyzSz0zS8Je1s0EmUHdyZao2xSy5PKoCghWR9C
         aOJNkeS096Rdq4HOl5EpT05JVls22JkDe15eYmVDbD6Ip64qPkIWCRX7wXljNyEQWmIQ
         gVmw==
X-Forwarded-Encrypted: i=1; AL+hErEVSUg/TeLGibGzGyEIGBPnVGr2WQVx3mXoWp+hR8lGDV3RKkJ7vOpmWC4E5sHUdxAOckAiwnsdlkrfBkU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2grskSviCShhLT2aAFGV5fucqFnBr1PYbFW/W3Ee8/SBsbrVF
	mAhCwD4sd2L5ZHml/QflAgmCa5ZqYAKLMwZUiS5nr4RoVXIwpVGLvxq6
X-Gm-Gg: AZFdTZcxm/8CpZ3biFL8RCZVBr/LXIaNIlj1xO9F8JpfY5d873w0GFtEtgGrZoLtRa/
	mmuRY+TyNP9E5edtYojok1LTg7xaa8DMDCAMfj77auBzn5FfaSeY0UblZdrlc9VYmQP4mv91i+0
	5OcTSHgjRAeyAHyTF6aqJ1OnIVFFj1NJay+xLzFuPO5+U1s0FiaA/GPLNXQhO5xPc0P3H0859tB
	xHFV9Cbs61mwoEIt5kTvOwqrBEYN382ZdGt9tH5JD980pMeDsaeKm87xqGs+Zl7tw7ll/8OQcKz
	g5kuSDm9f56GS3k4FzxamIhuf/K+G04KkMCPR84QQTRfVDoEtMtpGbCHdnxo8mWKvKES8rWKsUU
	z0HCN9OF0bNZhbzI7zU0nMxA63JoEtSDEQk/QhxxkhvGAsT5vauvC6T9Bs1S7i4AQhcd1dHYFbm
	kWY1gpa2Z1My1PHlYj/bwPeuPnnBRG0xfIZ+F/+FF/xFfJ3ph0Cxu38FHvYEmEgo9nN3kWeruNp
	i+vFoqH+hcN29Fo1nTUag86foeFT/Ew9LwXUFSEo97vNnBXEOx5XSFQm8fCAFgz29T5Am92X/P7
	qUFsMoTa+ALU92O3xguseEsCkw9yj/V4qhG6vdV1IB70f/8hl3CLLLI=
X-Received: by 2002:a17:90b:3d89:b0:3b4:1926:9eb5 with SMTP id 98e67ed59e1d1-3bbbb486d10mr1372821a91.10.1797935100920;
        Tue, 22 Dec 2026 02:25:00 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.24.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:25:00 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Marco Elver <elver@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [RFC v2 05/15] pseries/papr-hvpipe: Check for NULL return from get_pseries_errorlog()
Date: Tue, 22 Dec 2026 15:53:52 +0530
Message-Id: <6fa3a7ba127cd175d80ce29fcdf29122552ea2c1.1797933993.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797933993.git.ritesh.list@gmail.com>
References: <cover.1797933993.git.ritesh.list@gmail.com>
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

hvpipe_event_interrupt() gets the event log with the check-exception
RTAS call and then looks for the hvpipe event section in it:

	pseries_log = get_pseries_errorlog(elog,
				PSERIES_ELOG_SECT_ID_HVPIPE_EVENT);
	hvpipe_event = (struct hvpipe_event_buf *)pseries_log->data;

get_pseries_errorlog() can return NULL here which is then
dereferenced in the next line. Fix it by checking for NULL and
returning from the handler in that case.

Fixes: b48b6cc8c655 ("powerpc/pseries: Enable HVPIPE event message interrupt")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/pseries/papr-hvpipe.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/powerpc/platforms/pseries/papr-hvpipe.c b/arch/powerpc/platforms/pseries/papr-hvpipe.c
index 0c40bdde45e2..08bc6ef655fc 100644
--- a/arch/powerpc/platforms/pseries/papr-hvpipe.c
+++ b/arch/powerpc/platforms/pseries/papr-hvpipe.c
@@ -616,6 +616,10 @@ static irqreturn_t hvpipe_event_interrupt(int irq, void *dev_id)
 
 	pseries_log = get_pseries_errorlog(elog,
 				PSERIES_ELOG_SECT_ID_HVPIPE_EVENT);
+	if (unlikely(!pseries_log)) {
+		pr_warn_ratelimited("No hvpipe event section in the event log\n");
+		return IRQ_HANDLED;
+	}
 	hvpipe_event = (struct hvpipe_event_buf *)pseries_log->data;
 
 	/*
-- 
2.39.5

