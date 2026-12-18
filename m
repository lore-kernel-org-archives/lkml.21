Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556554;
	b=Nudf6Dy8N0FPzvkwmiAyZ20HAc0fGwXm2xy0iPD/ptQsAsditvs1evlwHW6RJdmIjafe
	 LweOnTSqu2mdDG3e0zvVEHi7Q5rGj/VKpqPoZ71o4ayIiQcVw1HlYuTFBINeBUUBJF82W
	 jzsNq/uiEUOCyY123BCBBR8D/hlVUwwUH3/12WP4OkoRoBVFEfbSNfWzyTAWMZCQ33Yjs
	 3KkN0sgwdvictxDJZQsXLRo9G210/cAQzMYzf/O/s1iEJHF0zn6j/fvAsOs410wmeXpYV
	 Wd1G36+gRbjtcGR63cl5Bj7cQytPrggI3TXouPllUklWlp2ZpwqTNg7SSAbkRRNdvaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=71eGnCJzi2QGzqYbuwmUrejwsbhBgKjVcEJ4N7xIUDI=;
	b=1Rsmi1rGGsoW1dVeELMH4RkkfVdy4gsfACZZVq0/9ynkBjtuAEGD+MD/9vYSFENPkyDZ
	 gJeHP8+Zz9lGpK8aMKcxkSrvBZv6TYl5+S1vf7vfI1b1zJUsmvh9i51k+Nw6NoEOf1g9v
	 7XuWhE5fHoQ3jNDd4HSZsuwNF6WAKWUXLywToX3hsc++OFWThG3vc8psBbRRtVUGnZpXv
	 1gpOUnjdmQZUH6h+IAb6YN5AOkWpa66ngc0irQqFB1q5xXidMk6Oz24Q6Gq9SNWFFmx6n
	 iknFH/6vOvrJYPdCGNkE9gKGEhLYiJXRe6na+LVVVl/zXDfkseItwE1uEuHudCedDpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpQE+kp7;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F2F606A337
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2F2F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpQE+kp7
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso3534352eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797556552; x=1798161352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=71eGnCJzi2QGzqYbuwmUrejwsbhBgKjVcEJ4N7xIUDI=;
        b=bpQE+kp7IfvHaSzevaRZqDrbzUYbeRQNS34Rg/9krndRYKu4geqkPqrIa44sef62Ig
         RX7Eu55Vm4DR8VOVZcYCVDTfdZkuAxfLYD3bVArkVtrlDLkfAETZ2gYUMw3iEB03dBS1
         475VKmbHreljWBDuKbpC+6TUVLXMeFMkQo7RYjPPIiQYqAaiJcALNXyjdNVF1IqxC9g/
         IBeWx5PqLI7jBbNS/pFR5GLFppVqBA80kb6dA9MZSOtLMX78rr0zsJFvX3DlQiYQdtwV
         yyhks8Hf9WSKvrg5ENP7QAjolH/6XKcN2v3BZVdHi6/iGmdi1jg8TCUG6NTuOtYI0hS0
         6/vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797556552; x=1798161352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=71eGnCJzi2QGzqYbuwmUrejwsbhBgKjVcEJ4N7xIUDI=;
        b=Yel2GaGzVJpm2fbqEyIg5GHcK+LU239VXISpkMZ4VBtRlha5huQUfsd1ZN6d/1ANzG
         aJA+GuVtQ57eyG78dAMEM0IMDRMbHNiHpwgwFw31LbtcoeexL4+087fqbYVmapB4hH2h
         ki9iDtLSfgeNd4Gk34nW3lhxS/wrFmwkftquh1bX9gi4p3orFmMluAss6OKJxGjT+vOi
         sO1XxFDHRq7nNFWVTfBvbk0hxG7B8IuscGHIE6TLiJWCS7I19KixQPdArRr3Txl720+U
         tDTnRXsZeCHRLqsvUxtxxsyBopkuZszG9nOioa77QRFsSsbD8BhH8L8Z6SS9qJ9exq4V
         +dnA==
X-Forwarded-Encrypted: i=1; AL+hErHbrYMSf2auTSB5S6Icf+q2g3xtXZze0x5YYVmm7A/rDKjL85GPTkk7ilT0azF5CUdd+OmpGRg2Y7usdQA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSBeFKcFGRquiZldBwCdsbsfFtg4nRYfefXdtrV86ADGALpNwC
	xNcCvsgZLO1KVscMOQQC9rtRfYmOiESG3c1klbRIMZhlez3FPZmPA5ZT
X-Gm-Gg: AZFdTZcCpMJKew1kAGx3/jQAq56vzZ+orOGQIa2xE+++GIap/x3WX+WB94J18XntiYE
	kAz8ZTM5K7uFv7gWgtd6ioHfnu33+T8zrUgbdfdLF7b37XL+zU3DQyyASDQ10q7wLA8DkJOEFiw
	mjdrY9rgnvSjDwXduTx8mMMSZxvkl2sBE5x8uiztALil4uwjVt8h2guxdzADPIKRwmSqMK76PYk
	spnSN8EtzUeeSvmjOo8OmkrzsR1zkKTa9lz4vy6Om2aRM8HxqW6n+WuZ4NW1Gc0oOx9CVX0s3K0
	cUmsFybtT4e/4vvMbkkye5e5cGhfRZdevxJ/3XYBsFOwm2USZVv18lBzuvs8bOaTBN5LfsGgv8P
	cLoN4m6S7E1Lgni9iBcvhH1DroyEi6SrAyYeWHjIW76OIV5i1Pvo+9nrymEOJzhkqEfBzCBrKse
	arfu+y0ZvOOTW1/vMMRdRYOapZB127SR1NqDsHqB3QC/2rS1RE9gD6dWpbQVnkY59iAhaU/+lbB
	K4WiRxSSWjBGtIQbJeNxvMXLbTsvBId58I0zgzpm/83gMZRK7NacEj3rf3CY8b4EFG5W57yMtOA
	I2MWVG0J66WGFlQgwaA5RWPwQEwa1munaW4VrxW2s9PGvCpEU3GB/HcQWbcd5EA5bypCm+psvSF
	pQVzFbVEWBlRvoSuNnYzNYgVVleDNajy8+MKcNo/s94ZWMvfyAlrc8Qz3rGTzbO4sxfjQtiSvqm
	nvnzs2xLo=
X-Received: by 2002:a05:7300:a583:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-38a72635569mr4295229eec.26.1797556551696;
        Thu, 17 Dec 2026 17:15:51 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm25979987eec.22.2026.12.17.17.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:15:51 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: tiwai@suse.com
Cc: ivan.orlov0322@gmail.com,
	perex@perex.cz,
	broonie@kernel.org,
	shuah@kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	vincent@cloutier.co,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH 2/2] selftests: ALSA: pcmtest: Test HW_REFINE on a mapped buffer
Date: Fri, 18 Dec 2026 10:15:15 +0900
Message-ID: <20261218011515.3088155-3-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218011515.3088155-1-sammiee5311@gmail.com>
References: <20261218011515.3088155-1-sammiee5311@gmail.com>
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

Commit ad28d2f607d1 ("ALSA: pcm: Serialize and check HW_REFINE ioctls")
made HW_REFINE fail with -EBADFD while the buffer is mapped. PulseAudio
queries the formats after it sets up an mmap stream, so it failed to
create its sinks and sources. Commit f14f5be3c9e1 ("ALSA: pcm: Allow
HW_REFINE queries with mapped buffers") fixed it.

Add a test that sets up a playback stream with mmap access and then
queries the parameters. Reverting the fix makes it fail with -EBADFD.
The test skips when the driver doesn't support mmap.

Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
 .../selftests/alsa/test-pcmtest-driver.c      | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/tools/testing/selftests/alsa/test-pcmtest-driver.c b/tools/testing/selftests/alsa/test-pcmtest-driver.c
index 3bd6f75ac6f62..fd0a1c3eb3603 100644
--- a/tools/testing/selftests/alsa/test-pcmtest-driver.c
+++ b/tools/testing/selftests/alsa/test-pcmtest-driver.c
@@ -501,4 +501,29 @@ TEST_F(pcmtest, trigger_err) {
 	snd_pcm_close(handle);
 }
 
+/*
+ * Here we query the parameters of a stream whose buffer is mapped, as PulseAudio does after it
+ * sets up an mmap stream. The query doesn't change the buffer, so it must not fail.
+ */
+TEST_F(pcmtest, mmap_hw_refine) {
+	snd_pcm_t *handle;
+	char pcm_name[32];
+
+	snd_pcm_hw_params_alloca(&self->hwparams);
+	sprintf(pcm_name, "hw:%d,0,0", self->card);
+	ASSERT_EQ(snd_pcm_open(&handle, pcm_name, SND_PCM_STREAM_PLAYBACK, 0), 0);
+	ASSERT_EQ(snd_pcm_hw_params_any(handle, self->hwparams), 0);
+	if (snd_pcm_hw_params_test_access(handle, self->hwparams,
+					  SND_PCM_ACCESS_MMAP_INTERLEAVED)) {
+		snd_pcm_close(handle);
+		SKIP(return, "The driver doesn't support mmap");
+	}
+	ASSERT_EQ(snd_pcm_set_params(handle, self->params.format, SND_PCM_ACCESS_MMAP_INTERLEAVED,
+				     self->params.channels, self->params.rate, 0, 500000), 0);
+	ASSERT_EQ(snd_pcm_state(handle), SND_PCM_STATE_PREPARED);
+
+	ASSERT_EQ(snd_pcm_hw_params_any(handle, self->hwparams), 0);
+	snd_pcm_close(handle);
+}
+
 TEST_HARNESS_MAIN
-- 
2.43.0

