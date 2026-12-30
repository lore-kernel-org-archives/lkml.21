Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651451;
	b=PrO+7qDyu679hgSNLaRHG//hwoTapStNSSez6ujn6Abz2gr7+XsNB8KQH7cR3ixz8eL1
	 n/lo/wbBd5e2+CirLcgBYb9WwxYyUcb13JvYwvrSNWks8S4YKdiiT5s4gQ6BFKo77ymh+
	 itwPdRdMQTq8/k2/tiNhOgAwuPYe4yx50uIPK29rpNbVERS0fxURGdsfjrZdDbiYqD3/Z
	 vtAKgoe3kOSwj4vxP6KoLWWrWuEsVa1qGxyJPXbc1IuGgO7bjyD8qF5DpCZ8Xk1zxZdJO
	 5HCIpEk1KOJ1YDF8YwAvqN9mkxFtOzA52n1J68yI4RhVkrq6RxO3dWr/h5JXwuP5vUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=vN0ZrH5Nyt9fk/K9NQDka9ldfNoe5f1HOWEjUQ5lfB4=;
	b=JvZm6M+4q3/eP3reoXKz/59Xn9Tk2qmP/VmnzKJfYpznyb61hEqu+LschatUZex4hqex
	 pGehgq/i/otuPNWNS4JZM0T6hcig17WLG79LzpVZXv9LtL98rQKn9zI6AY+FXIMKD/UH1
	 VBBM2mDX+2adrXBRSgieiLa2fVxRpSZxdXSjoxxeOpzwyngGeAYrLxR4XkaWeMGWEylId
	 Lh0jPKcN8mPaWlQdZJJJ7tbjLt+lj/KUJM0+lyGgeqo5mt33xrtD2BvDZCYZ9piEbvJWg
	 oHskSLTYaKhWmQIzu/xAShxjL+W057IltbYU/JR/nyhSgUhC6aqwDpiWFbipOonCJxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x3siiydo;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA43F606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA43F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x3siiydo
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f157907a7dso2650476f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651449; x=1799256249; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vN0ZrH5Nyt9fk/K9NQDka9ldfNoe5f1HOWEjUQ5lfB4=;
        b=x3siiydoEimK8PzWczffuaH2j6b+0CqTN3MXqkqPUNom4N9SO++7/RCHvnnYJw3UcG
         dEh80tj/ghY0Wovq2MnMfAnJpA8WvR9DohmPoD2IozMqbQ2qOQaSwlNIAuTMZUuX7zxt
         O7iwTdXhnnpGTh9H3pey2z0XoyCkKtDQxVm7X63b4gc7J67LHUsicTJ6d+MQgkv3YEGh
         fn/9Xr7CoN4nOl3csbZwrFCOp+wDeh8YgKt5mBNX8ylND5TkfinkN5Mi5bATKAZLegNW
         bwCmlZK9MgdmZS6ZlEecE8YwuH1+2/ta+GnNjiG418ThQs+hfyiwdmB5nBFIlpkhdKwj
         CafQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651449; x=1799256249;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vN0ZrH5Nyt9fk/K9NQDka9ldfNoe5f1HOWEjUQ5lfB4=;
        b=N6S+OnVF7eqKYob3I+5oIMfbQft6X9djBXzceTAEkjMzH+Wxh0+Hi/bjjymjuHOiuP
         4q157MIH3cxLVlGrLU73xlaZocMPGM0nZXJno/30nFwt2W8iHAgwHU0sciXCWHdKaQ9Z
         e3Qzyx1mFhN8syDhmPPtV60WYc6k9j8WXrtfKl8jIEMd2juAw/tuONixt8rhVuX/uVfg
         qpoxU8/B5xk2NB0p6FOH0hTVjPeRUL1irEMVE2A3zVN2XInpPZz6w4pHnG7ZAtY+FxJ7
         nS9LxCSeAPyGFhpx1uqhwggoHP7YE8cTyFY3y4xrVPd3TDdZG8udqKHWtQDP11iMMBBR
         g4Dg==
X-Forwarded-Encrypted: i=1; AL+hErHAMFYZfXPc6wsNQImW0O0hmeQytn/6LUriESWvivKTOw+MXoJigfJCB1aceHdp3yHr/NJ4qevLnH2QyMo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVVsKnXyJQEd77i7xT6dWmKbBfFWpSD45bRPXwtpiNzALeiqzn
	/9SRsgqGiWiKiyXAiuhdSYh9fqTJ+zvQdzgevN7+NiKD9eGDFlFtBiZ+CtmfpGKLHLo=
X-Gm-Gg: AZFdTZdagIN5z9HGzKUP0M2x0gjtFe/G3lzrZqvvTVal2dAR+pq+QCErhjFzBAY+wZJ
	U3u7H19R0HmqgFCj2zLoASWK/FNe5DCLo8ste6SfDmovjZ54U7C/72zdbR465x4yZ7AHJpXKc9V
	LMX7Qfe0xUi0rOYj/tgv8TFJw83uvLicU9zNqM8i0Tu2kAzXRTdmTcjfrMNsrmbotoEJBH0azd9
	5JnavFnI25rY/W/eer88JyB3h+Ah1NQiisghkQsbMUw9SJrW06eh4Tde/YvTWK43yUNMV1U6Xs4
	XzFz0F5kk8hmHYP6m7c9VIAy7+c5h95N26vKUQa8JXz5P88lzg8chrnETym6vrY/AjcGZ65XWCu
	BjKxKoz2aU7hrlLW/j3fmdZiQLTURBhIEt1+ktNBgkO/h5CT9XagYwvsQ3NOZJ2Y40XZo35CWWL
	Nl+So/CANcSZokjmwhV4LiZAIbFCnhxzl66sS8/HU5xKWa/TrirkITIZUPNEDya0D2jtJQ1X78V
	B7EJD75S8IiWvTcuFcZ2BoIW+IJkMOo7CkM+uT3KwtKY99g2vGdOnQEiD55gr4l9E6T4NcFTQx3
	aplN52Z8aPs8KGlyTbKC8NXwfEgWgfniMqtx9lcz3DgIZcEMWd91URAp+YfBBaaPFpF61sy/p/w
	iymFcXrzMT8exuNiKU4giEy0ry+q4iKEf
X-Received: by 2002:a5d:5f83:0:b0:4eb:b329:ea72 with SMTP id ffacd0b85a97d-4f00ddf4d7fmr46448167f8f.21.1798651448838;
        Wed, 30 Dec 2026 09:24:08 -0800 (PST)
Received: from [127.0.1.1] (55.red-83-35-21.dynamicip.rima-tde.net. [83.35.21.55])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm47560000f8f.35.2026.12.30.09.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:24:08 -0800 (PST)
From: Antonio Arias <antonio.arias@gmail.com>
Date: Wed, 30 Dec 2026 18:22:41 +0100
Subject: [PATCH] riscv: selftests: Skip pointer masking test when
 unsupported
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-pointer-masking-test-skip-v1-1-aad4b1bcf993@gmail.com>
X-B4-Tracking: v=1; b=H4sIAOA9NWsC/x2MwQqDMBAFf0X23IUkDSr9ldKD6FMXMYZskELw3
 w3eZg4zhRRJoPRpCiWconKEKvbV0LgOYQHLVJ2cca11b8PxkJCReB90k7BwhmauGLlH5ydnjR9
 7UO1jwiz/5/39XdcNG/fV2msAAAA=
X-Change-ID: 20261230-pointer-masking-test-skip-8e74d2104c8e
To: Shuah Khan <shuah@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>, 
 Samuel Holland <samuel.holland@sifive.com>
Cc: Palmer Dabbelt <palmer@rivosinc.com>, linux-kselftest@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Antonio Arias <antonio.arias@gmail.com>
X-Mailer: b4 0.14.2

Pointer masking is an optional feature. When the kernel does not support
it, the test skips all the PMLEN checks, but then bails out with "Failed
to enable pointer masking" and is reported as a failure. This is also
seen on real hardware without Ssnpm, such as the SpacemiT K1 [1].

Query PR_GET_TAGGED_ADDR_CTRL before setting the test plan, and skip the
whole test if it fails with EINVAL. Failing to enable pointer masking
when it is supported is still reported as a failure.

Tested on QEMU: the test is skipped without Ssnpm, and all 61 checks
pass with it.

Link: https://lore.kernel.org/linux-riscv/20261201181104.1436476-1-frederic.mahe@cirad.fr/ [1]
Fixes: 7470b5afd150 ("riscv: selftests: Add a pointer masking test")

Signed-off-by: Antonio Arias <antonio.arias@gmail.com>
---
 tools/testing/selftests/riscv/abi/pointer_masking.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/tools/testing/selftests/riscv/abi/pointer_masking.c b/tools/testing/selftests/riscv/abi/pointer_masking.c
index 2d540af7b558f0d39aa5cf8399fb0b1ba9d98a85..06083c5f00699eb8b17739996aacce44bf2658b7 100644
--- a/tools/testing/selftests/riscv/abi/pointer_masking.c
+++ b/tools/testing/selftests/riscv/abi/pointer_masking.c
@@ -336,6 +336,10 @@ int main(int argc, char **argv)
 
 	ksft_print_header();
 
+	ret = prctl(PR_GET_TAGGED_ADDR_CTRL, 0, 0, 0, 0);
+	if (ret < 0 && errno == EINVAL)
+		ksft_exit_skip("Pointer masking not supported\n");
+
 	for (int i = 0; i < ARRAY_SIZE(tests); i++)
 		plan += tests[i].nr_tests;
 

---
base-commit: 5789f030ad976beaa78f5231fca6a6c0409853ea
change-id: 20261230-pointer-masking-test-skip-8e74d2104c8e

Best regards,
-- 
Antonio Arias <antonio.arias@gmail.com>

