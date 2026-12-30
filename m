Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798643973;
	b=K9n22NvoqI5nlDT6k/ep4U1DR8AE4e74bb5okBP6zQq5T4g/mDCHEehtNB78T8m2feDa
	 Nds+4++lj2EAXP8+L/KVzc1pjT6JcQ9Jib9lEEd1yj2ozuFp/sGuGeirCPMi3PHeyvkMO
	 x91qRY35jzfWvdGbMOCRBap+cxzCo1Hf/e2Jr3m+Q4DaVXeXFb8+gMG+yL0C5FqG5oTrs
	 xWnmEG3YIgJZNYa2P1fttju6R+od7WcRztuqTZbLJNzVRLiRaYD3H1BhIxFKzDXheWtDO
	 vyIVmwAy08U2Qk+Ht4Kl+RSL8wySn1JIzZPB/BEIBfdY8QFU2SjwrlXukjrf0ACrvjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798643973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SJ3SN/NaF9WRyxGQmcF8TLcfaqaf3oIb31TfetEBvGs=;
	b=mdKqG5TeFhjtPZnxfbsT135rBVwxj3i/Bj1IhQJciCmMhK9PzJLezYVT07/45LUG/pJE
	 SAXqZ7ARqqgU293qTaiA/ICP8qBXO+qZ1jgj4JYGUFDkfPNM3Ljp6i8u8Km/iMbj94Shx
	 eAI7ttg0usDzAUTpzrZUkTe+vhScK2E3wZmXp9du2QQRV3X/HaK4b8+san1nTe9PBPr+I
	 T3iOU1lXwLmx9h1g12t89B97A4uGRP/823tBk79sjjJtBpUMPbVyJ9AtyyQelbGRSoHXD
	 gaDE7ZbZzlMlhelLsaYxKm8EB85T2930gwzu0FfKKFazPQ2IIqUvnzRlGZA0TqjFlvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TrMaOJII;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8719606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 15:19:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8719606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TrMaOJII
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so66116675e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:19:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643971; x=1799248771; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SJ3SN/NaF9WRyxGQmcF8TLcfaqaf3oIb31TfetEBvGs=;
        b=TrMaOJIIrsYO1qlC9DBfiX8K1n4fnt/RyVHwluxFspOyiMidR+Mx6dTAY8V03oYuzU
         MZ77v6ykiAdG1GW8kuGr216gjHybyYkymWvB/ZYyQu6qdKdsYL10Zpe2yRYx8XtNUY9t
         tAdDtmVfi4jf/TrjfllFqBCFg92GEYjkX04Gwg893vYc9SIxSK0HZC8Jduiu4ALTWV9v
         tvi9J8QWRURh6AKC4ejvaC1e9bF2LxxCRE++lNPN4duwiHnj6/90SFv0QE+SVyhpFr4A
         +RZ7deQEh/0GLxYoQdIObpYlPkN2epnGVK60EXe9WdfEoSVaO4x6zzjFOzSEaUAU5E7r
         Zujg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643971; x=1799248771;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SJ3SN/NaF9WRyxGQmcF8TLcfaqaf3oIb31TfetEBvGs=;
        b=qhcF11d3ONkqLh8l66K1ullohuP7SMEWXjhNJpmaV33yZ6kdtjp6CuG2vEL5dFZJfq
         RwRJsgFhp843Olc4EYv1kPUkUkbUqBSQ98+AzEZTTXFFLvFWP57k/PQP28gM9XK97mJV
         G6rmpzXbdx1vKQEW6TZaYh8zsXidGQc/J32eSIF05jY83x/kPHbcS+1ZKuPIxtjSLwsb
         vHO0lN6b6bzFQEe4LlfXA7hcL8yWzMO1742/3VAk8MxZ9L8vJA6wXxf8p6xNFTExAAvU
         qaq0uoX/CCTzJlV7K7bV+HvqAasSS8Ed3ilogkDUPZAexyOtFRDyJtjxAgk4UZ8PPzmh
         9lPA==
X-Gm-Message-State: AB4q+uEaLNe2V96g/XP4os0DLdxg8pWaA4zMn+7bF4dz60jsAYdo6zXI
	DfnyB6SAPCuR+s9mzOZCpSqhcMszxjRo+Ad6tybFiFzphylj1McXJhqr
X-Gm-Gg: AZFdTZcle9UImcTqCzANJ/5k55zst9Ey9QjUSG251qnS46MKAzMYgiXB0dh5EBr+qBp
	OVyt/f8OINbiX5wM/Qa6vLtl9L1SYUEXqgJh9wFZq6uPE0tE9wbHBEVN6dQF4WbgmMqv02/kduL
	Exj+LhTiWYKdOVnZWi+IsGTE1wZK1axc1IGZ+HWGn7DqXiBwGihqGJwtLCIiBLBmph6XCCNSBvK
	QsL0k37YNWL0OhQKkIMZh5vCUy/BBOQJKotL61sZYTJ1lxryzrNFqy+rcLld/6p+VI0vjmOXjWA
	prdRiZThLYyquFyP88aFTv9ugNIEdeYzFskwHhY2L8suLnC8Dqx89sKFWfADknFhkbAGKKHTkzB
	ohWjhjYXS1VoEIK4c7rE+/whI7QnJFq0+AaabQiDTsWP8axhQV+mNVSnwgkjGCRqGl5va7o/cBp
	zm9v3mPorS4ARBq3Mhi6/3IyFwKojwKj1cSM3mx16uEuk5FKQLhDVT+c6bjTFH2fdLr9wgDVDHs
	9paRfXjSi++dJactOQxslIkVg0IZMfHSW8r5x9HG4uAWRjpm0LNY8P8BjWc887Ht5UuhYZ17mlw
	HgoXayDrm/WEw4mXVB0DJmastbsqrLqGPAmARGNsEv0QBKKn5tGM1Ox/TQzbLx5m15laytJIZ8k
	ZixkVfk0z3JVTi8DVbfxlwJJDl9dowOmZacFEtHY3Q/cYTqNjp+lK/QZJ+w==
X-Received: by 2002:a05:600c:37c7:b0:4bd:9fe0:fa2f with SMTP id 5b1f17b1804b1-4bdcf8dc9b0mr439828665e9.30.1798643971143;
        Wed, 30 Dec 2026 07:19:31 -0800 (PST)
Received: from JakeStone ([72.251.215.6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm727553375e9.1.2026.12.30.07.19.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:19:30 -0800 (PST)
From: Amit Bashan <bsnmyt594@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Philipp Weber <kernel@phwe.de>,
	Amit Bashan <bsnmyt594@gmail.com>
Subject: [PATCH 1/2] samples: qmi: Fix the decoded size of the ping response
Date: Wed, 30 Dec 2026 17:19:02 +0200
Message-ID: <20261230151903.464729-2-bsnmyt594@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230151903.464729-1-bsnmyt594@gmail.com>
References: <20261230151903.464729-1-bsnmyt594@gmail.com>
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

The handler entry for the ping response decodes with
test_ping_resp_msg_v01_ei, the element table of struct
test_ping_resp_msg_v01, but gives sizeof(struct test_ping_req_msg_v01)
as its decoded size. With a u32 aligned to four bytes the request
structure takes 268 bytes and the response structure 272.

ping_write() starts its transaction without a destination buffer, so
the response goes to qmi_invoke_handler(), which allocates
.decoded_size bytes and has qmi_decode_message() fill them in as the
response structure. There the bytes of the service name are at offsets
16 to 270. If the test service answers the ping with a service name of
more than 252 bytes, the decoder therefore stores up to three bytes
past the 268-byte allocation.

An ordinary slab allocation rounds the 268 bytes up to a larger object
(kmalloc-512 on x86_64), so those bytes fall into unused space of the
same object and no other object is touched. The access is out of
bounds all the same. Generic KASAN reports it:

  BUG: KASAN: slab-out-of-bounds in qmi_decode_basic_elem+0xfa/0x290
  Write of size 1 at addr ... by task kunit_try_catch/...
  ...
  The buggy address is located 0 bytes to the right of
   allocated 268-byte region [..., ...)

The tag-based KASAN modes work in 16-byte granules; by the code they
would not report these bytes.

KFENCE does not round the size up. When it happens to guard this
allocation, it reports "BUG: KFENCE: memory corruption" on kfree(), with
the bytes written behind the 268-byte object (three for a 255-byte
name) marked as corrupted.

Use the size of the response structure.

Tested with a KUnit test that compiles the sample unchanged with its
module_init() turned off, encodes a ping response with a 255-byte
service name from the sample's element table and decodes it into
.decoded_size bytes of the sample's handler entry, as
qmi_invoke_handler() does. Without this change it gives the KASAN
report above on UML and, on x86_64 in QEMU with KFENCE instead of
KASAN, the KFENCE report once KFENCE guards the test's allocation; with
it, neither. The sample depends on ARCH_QCOM; its object was compiled
for a module build with W=1 on arm64 (defconfig) and arm
(qcom_defconfig) with the sample enabled, and on x86_64 and i386 with
that dependency widened to COMPILE_TEST for the check only. The module
was not linked in any of them. The sample itself was not run: no
hardware with a QMI test service was available.

The problem was found in a source review with the help of AI assistants
(Anthropic's Claude models). This patch, its description and the test
were written by Claude Mythos 5.2 and checked by a second Claude model.

Fixes: 842891be96bd ("samples: Introduce Qualcomm QMI sample client")
Signed-off-by: Amit Bashan <bsnmyt594@gmail.com>
---
This applies to v7.4 and to mainline as of 2026-12-29 (f69035c81d74);
the file is the same in both.

The test is not posted, because the problem was found with AI
assistance (Documentation/process/security-bugs.rst); the maintainers
can have it. The test ran on x86_64 only (UML and QEMU); for arm64 and
arm the sample was compiled, not run. sparse was not run.

 samples/qmi/qmi_sample_client.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/samples/qmi/qmi_sample_client.c b/samples/qmi/qmi_sample_client.c
index 247ec5e54c4f1..94173b82ae31b 100644
--- a/samples/qmi/qmi_sample_client.c
+++ b/samples/qmi/qmi_sample_client.c
@@ -434,7 +434,7 @@ static const struct qmi_msg_handler qmi_sample_handlers[] = {
 		.type = QMI_RESPONSE,
 		.msg_id = TEST_PING_REQ_MSG_ID_V01,
 		.ei = test_ping_resp_msg_v01_ei,
-		.decoded_size = sizeof(struct test_ping_req_msg_v01),
+		.decoded_size = sizeof(struct test_ping_resp_msg_v01),
 		.fn = ping_pong_cb
 	},
 	{}
-- 
2.53.0

