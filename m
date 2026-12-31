Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798721193;
	b=p16Hqaz5EKA+R15RjsIXYJh+gW9rM5VnjYTDEZCpxECEsQBXUpdxRah1n2v4+rrTYhjS
	 8Wz4+L4NpWLiyimWQeI5ronabsQK3j6SssJqhpAy2+aYEI8bbzaxS9ZZR7E+cABnMRZg3
	 UOo2imFc+z/UFsiqELojwiR+iHOkeP6/8WefPEH8a5toJZ+3I10jaFUzFrdaOKUsS8CIZ
	 m6gYXWmjLHfaYTnklUOq9Dr9H5AQaXMw5eez9R4YwRqfOeoxomvAA44TmIcnY7MQEvNTw
	 hOPLlDFu6Qm5SEQY6MwqdcLeN0wRTMNBf5XGEE8tc43WSF7VcHBCcyJRq8paxWVHVQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798721193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bV6qrPlA/Lm2HMM8bN868WXzNfFX06bIGnVZV43YVAQ=;
	b=yOKiCNBJHM6NW2LMmiiQ9zgj36T5ybUI224nEU0b8UmQnUeuRFPmFVaps6Ccd2v21u7m
	 DeW+udYokNY3gsGPLdvVcaV8BpA0//gfuKAMdi3hdqWGdMO3l5LrlUaFaqsVPZCdnO6n1
	 ak0Wuf0VQoVKmMJ8xbCPmnSVVr6wJ/hCB0PUHpn8qApD+KHEwMw+au0zqYSArHDUucLGr
	 8V2/i/Idz2vlXbeDMbO3mtCvBrj98xaeeVsk91RNJ0znhb8wRd2tT7iau4DmYOsQmQGqp
	 RayKRh9Wqt8IkXcTDWv5Lpx7ZnvZYF0IJ2YoDARQ/nlrR1TQEAhKj0TvR+wDiJj2zgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E8evtTS+;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3ECB60A260D
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3ECB60A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E8evtTS+
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c598afac7ebso1012017866b.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798721191; x=1799325991; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bV6qrPlA/Lm2HMM8bN868WXzNfFX06bIGnVZV43YVAQ=;
        b=E8evtTS+EYVl1EdcnCEcu3VDwctzzvPLX9GxEKX95YnjwahusAMX23wrNPvi31cAL3
         Y8iAmfor+ixfWMJ+R/RH+maVv6lVNhEvCCvrtx+PJHQoq3TgeEsGksLCXUrLbwwHaC4U
         jK94hFqnb8URTHPPNFdQv0o6TCjO4UVGpsKQinar37UtULZl2absY3sKHFbk2sRk43N+
         dHj8eMkv+CZ7k3+kGnEwal3fFCEbcaDmYgot5dP3n7qTZFxluChCSBBFsXbQIY0x5nQM
         pw5jac5fLnSKSeRxNu+spzSPtnelyfP+vWmigK8VUAihAzE+o+4MTPZ/GvfE3RD8xbLS
         Q4aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798721191; x=1799325991;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bV6qrPlA/Lm2HMM8bN868WXzNfFX06bIGnVZV43YVAQ=;
        b=OxW++5+vKtMdv4pN3SXDsS7W6lWSyEu4pDj3MY0zuAhGE9NctKAIydG+weQpV4nEMQ
         7k8h1jideZuXWxpiyAGupiW0ljlQmKjmPiQ9Al3DQhU2SUSm0WPQg4wJr9K/jyGQOK+l
         rgVSxeRRR5KuNwWMZ+uuyDnA6Bmxt+zIP8ZWngiJH5koEhcQWBIwRKjVYXB8efOO9j29
         uRTT6pE917CUNYEPfb/tb9obkFWIaM+ApAZbJ/VOM79VD2RJ2AGEWO8GMm1WhWj9GnbQ
         WZKxjAtLSd+HW8Wh9G9+faTaZ9PU6SZOoblECjmz/zY+ym4SCFTUylFUofOPIjKDFoP+
         JwEA==
X-Forwarded-Encrypted: i=1; AL+hErFl6HCcV1nkBOni1NagkA0rlqJTVwnoCnR9Qrs/RKf0b6dCpmYSYDaWvO4ccS2up+qQW7L0CiNCCZUN84s=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhSoYxB+18CKkc02cWu9USu9+pwSxVcdfSc/+Ir9jsdgPdIl5S
	f1W0hYbJEdnwRFjzXPCtr8yOWxZd5PYP1tl8EbTOce9YAYNa4QljtLS/
X-Gm-Gg: AZFdTZd6HZHHGJEFI/Bf+myPXzc3A+Ea9yK2quwk6KjjpNIFSlQNdWEBLDHOjW5hvjh
	/sCgmYXW38mEJltDe1jgRP89/V4RtyWmMOoIWq5IhbhViATvKxwsQbi9IX84N5mV+f3tH0a2dK/
	4655DRhenxvBPd2GmMUYpCpyRV+lZpdLAz4+0QhMeeHLbBDb22cdDQOwMNDBfcodjfNluUWbhsP
	ZDvo3jhavzHLLb/2f++8Q7hIXLMb2vg8hM//dy2QXYRdPHcGWZZxjTi4I9f1PQe+fQ/cIL4VU0U
	p2U3AdwKdx7B6fuuv8SFLDniHSsO4Sdv2Z2lvtjETbbnXtH8HL10bVKXDl3u0c2vcMqdMXFu1tl
	FwTQRXyP4ATQeyLH9VObCaIdxIni9fi3qfA2CAaOR6OWisjkS6XAGLLlwtVBnm2s7pA1jvAUBV6
	LGF3h3pLdJJJ+nhrZnr79D54GYyM1vNAjuM9c7beV4lNqxfrUYEox8LqGmwfvF+NWxwbX+quR6i
	Yt7yOArHWd7tg/ulNC1XgbaGR6A+liAuxTKubh/3a79nrUeQVx4PLi4tPuLjQmgLrGpnndxp6JX
	MXD7dYz0LprnsdGn9UNHoBkvA1E+tGM64hwTQAwFhkDqofnGTKNr5unwXCDhmvMsP1LZi+72r/i
	edv7cwhEdsFoI8WqB
X-Received: by 2002:a17:906:7307:b0:c56:cc8e:ea5a with SMTP id a640c23a62f3a-c59ea5fc8c6mr1677619366b.3.1798721190969;
        Thu, 31 Dec 2026 04:46:30 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm1076528966b.63.2026.12.31.04.46.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:46:30 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: richard.henderson@linaro.org,
	mattst88@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-alpha@vger.kernel.org,
	linux-hardening@vger.kernel.org
Cc: linmag7@gmail.com,
	kees@kernel.org
Subject: [PATCH 8/8] kunit/usercopy: check that clear_user() clears the exact range
Date: Thu, 31 Dec 2026 13:45:30 +0100
Message-ID: <20261231124614.1639465-9-linmag7@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231124614.1639465-1-linmag7@gmail.com>
References: <20261231124614.1639465-1-linmag7@gmail.com>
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

clear_user() must zero every byte it is asked to and leave the bytes
around them alone. No KUnit test checks this for unaligned ranges.
Both Alpha versions got the trailing bytes wrong, each in its own way.

Try every offset within 64 bytes with lengths from 0 to 320, and check
the cleared range and the bytes on both sides.

Without the __clear_user() fixes, the test fails on Alpha at offset 1,
length 8 with the EV6 version and at offset 0, length 1 with the other
one. With them it passes under QEMU on DP264 EV67, DP264 EV6 and
GENERIC. It also passes on UML, i386 and x86_64.

Claude wrote the test and ran it.

Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
 lib/tests/usercopy_kunit.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/lib/tests/usercopy_kunit.c b/lib/tests/usercopy_kunit.c
index 80f8abe10968..4615417fbcf4 100644
--- a/lib/tests/usercopy_kunit.c
+++ b/lib/tests/usercopy_kunit.c
@@ -171,6 +171,40 @@ static void usercopy_test_copy_struct_from_user(struct kunit *test)
 		    "copy_struct_from_user(usize > ksize) gives unexpected copy");
 }
 
+/* Test that clear_user() zeroes the requested bytes and nothing else. */
+static void usercopy_test_clear_user(struct kunit *test)
+{
+	struct usercopy_test_priv *priv = test->priv;
+	char __user *umem = priv->umem;
+	char *kmem = priv->kmem;
+	const size_t size = 512;
+	size_t start, len;
+
+	KUNIT_ASSERT_GE_MSG(test, priv->size, size, "buffer too small");
+
+	/* Cover every offset in a cache line and every number of tail bytes. */
+	for (start = 0; start < 64; start++) {
+		for (len = 0; len <= 320; len++) {
+			memset(kmem, 0x5a, size);
+			KUNIT_ASSERT_EQ_MSG(test, copy_to_user(umem, kmem, size), 0,
+					    "legitimate copy_to_user failed");
+			KUNIT_ASSERT_EQ_MSG(test, clear_user(umem + start, len), 0,
+					    "clear_user(start=%zu, len=%zu) failed",
+					    start, len);
+			KUNIT_ASSERT_EQ_MSG(test, copy_from_user(kmem, umem, size), 0,
+					    "legitimate copy_from_user failed");
+
+			KUNIT_ASSERT_TRUE_MSG(test, is_zeroed(kmem + start, len),
+					      "clear_user(start=%zu, len=%zu) left data",
+					      start, len);
+			memset(kmem + start, 0x5a, len);
+			KUNIT_ASSERT_NULL_MSG(test, memchr_inv(kmem, 0x5a, size),
+					      "clear_user(start=%zu, len=%zu) cleared too much",
+					      start, len);
+		}
+	}
+}
+
 /*
  * Legitimate usage: none of these copies should fail.
  */
@@ -321,6 +355,7 @@ static struct kunit_case usercopy_test_cases[] = {
 	KUNIT_CASE(usercopy_test_invalid),
 	KUNIT_CASE(usercopy_test_check_nonzero_user),
 	KUNIT_CASE(usercopy_test_copy_struct_from_user),
+	KUNIT_CASE(usercopy_test_clear_user),
 	{}
 };
 
