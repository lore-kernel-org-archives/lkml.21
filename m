Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951456;
	b=DLQUp+gINrF3BNsob5YLvbkgQQ0GnU3BYjPXgAphi4ch88XdkQbTvvT/ktjXe7jLiN6q
	 ihn1qfjEBZYkNASva9hG1xjfCddfTMSmySYah2Gvp+/vQLaMzthstnYOmlha25ysy7vQC
	 uxb8qORfUEy+A6w0+hjqeChO5Dz0x99mNVt525xnKCvS54UU41Zr09eahGdU8FgnJxBX5
	 /f9I6p7u4se3/IL4BESmxgHgTePYCbfBWaSnxyr2frcVfBLjCQhgz58NmBFAUzHcCFm1Z
	 WVS9R0M921I7v1AfS3Y6tyKH+WL2YlZF+oX2vXs3gJ1mqEF7uevVtArwQS4OZrOmChQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1tRkECZUz3XzOsKvQ3yDHFquNj2l6g+I+KMvS/rP/vg=;
	b=Sz4pCKM54RTohZXrXfgVH0XOD//5dr2vDucGx0JtdfAFHJf52EPfeUxZyqWjSvW0uKa4
	 HjCsNRxrGduzM1R0jOo2EA7Ahj/OArvlap2ij9Ze+4sX0esLtoUhQDW1Ipo2aJWZ3m0aQ
	 1HGytsnHwB39iwz9ofAOa7ijibtgSkoIz3jKP0OAf8J/I4hSC0ZMmcGgxysl1GueKmvbq
	 Z0xK+o/Dzk/sKvYMGU+P7zn0Cmb9w3YZClFsGn0ee8Xm+PmgYc6tr35faIY6LHX4w5hVn
	 rCUqktLM/ZpUZSfTANI6pt2VzQhqSG7Jbx/tJc2jm8HeVbTBKzO52U67uCCZ1nUZSmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKjJri+D;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FE3606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74FE3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKjJri+D
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso760890f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797951455; x=1798556255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1tRkECZUz3XzOsKvQ3yDHFquNj2l6g+I+KMvS/rP/vg=;
        b=rKjJri+DMyxBZb5hrYFsBcppQwQRt8LWYeDB9/R9mH6mvob7YPhJmvcFO1J3xrQO1z
         4bPP7sHQMPxyQv05nhEBk2u9XJEjyQEuQ9ZprRrp/WOwS1fCbUqkCbyzC93pIcimAMtC
         oZjYR/APv7z7a5If38HGZSHXOs77G0pPsEenLme4E1qgP50zcg80L58UyrfQpQeFm8Aa
         8OtTCeJ18uqIRoHzOthssFO8C2bIf5Hp+T0bbrP7n4wcLeE8DzhGeI0D/VJmd4G8cVYq
         1mMW+U7RVSE3Vo12JpAGwfcmbPPDDv0pqFzBgitofPkwqXoh4AoeekYN8eNjadEwSJo/
         z3kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951455; x=1798556255;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1tRkECZUz3XzOsKvQ3yDHFquNj2l6g+I+KMvS/rP/vg=;
        b=wQBg/+MDW7OyKCyChAOYAgCGIMWUCxtzsCjOo0+/41/UYJcvQSTr+pCccLqtsf340R
         Frn4pCvN8KMZMy9z7pr0FXxrUtH38b6y4JOZj5PUXvlSp5zG31quVs291tQjlGKiZmL5
         I2uohh8NY6GS40HI1W1sH8G190ikvk5955/GP9d2ZSEfTYC+4n/J/kVhF2OS7EShu6Lk
         fLTcLX2DlrJ2T62lQUCJo+1DPUfQHBQY4m3jE2tvT8cQPj8SuuR36HW8LtCSdfR1o0+w
         QZk0Az6xUYhaFhBsHkqKfX/m+gTi4yV8WNkYsUZV8mnqk425r6/5m1zFesmgVOk9xDjm
         9RvA==
X-Forwarded-Encrypted: i=1; AL+hErFRkk/PunJxtcaHHbk7wEF10hMuZUWV9HXBI3/2b1h5XB7DlmX6j83nL5qRo3z7n+TQdJz/CBNpnd3ToHw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8s73HS16moUfp9B82yZz64ZU67T/vZOkyd0rvCahUI7GugRqS
	fBX8T3GQ3urCZEu3NO5D9lV7X5mfGjVo0rjUQo6ILVxuEK6dzsYrkHpq
X-Gm-Gg: AZFdTZeeJZ/lmDYzwO7nV6hzLgm1ybCpJGfjjRBsls175k62deV96+b7Ptnk0LGrVFK
	cjqcQV4K50fMdNFtJLS9ANNOBHeBPv0TiJHYYPSii1pJGIfa2kD+UH7NeyIOxPW8lJXtp8KSifH
	j/a92etAHHLwl/2u5CF7y3eCMimkPAqVYyC8UiUqAORN/a5MZU39MDIEUs/K0aZIisbONzSGgTw
	S3C3zcgzOGx+ouIESQsxokxmR70ryt41Hta3rnpb0aaNuR4jK/AIPVVS+Lp7CY7T270ozdbWQmw
	KH8Rw3Eb2/njJUu87BgAF8b2elWK31OIy27QY7G0AHYaXbXK/WNaSnb4ja97O4QbV/fu0O3NLCz
	zBfJMFidrjrPdRm7XkXlHiHznv/9M2f/OfK9pmMicvzCJSjwXvPLIdkX0J+SFPXQw1ToXjoOuhd
	PHu4ijKEee+GMZlxiCf+RY4ny2ky8Ej+UIS5GSzEUnkkI5HC7MXwIMC0d9y5N4zDcVxgx46C43+
	bc+7Uq397O0DqW7APM8oerMH7zvLTaGPzBsdRYFEVkE3Av8o7TPjCiJdW+rg7zKJfxPkIQu9kjv
	zENn+PL3NEt09WWNTgcuxBSghI9HZpNYyK/aoUqoPHyslssq+rfCf+DfYR/KWk+wrJHt3t/V31e
	/e00VxbzP2Vs6TUjnWPNAEfO3dqw2aEhj
X-Received: by 2002:adf:e00e:0:10b0:4ef:bba2:dac5 with SMTP id ffacd0b85a97d-4eff7a2edbbmr5017774f8f.14.1797951454662;
        Tue, 22 Dec 2026 06:57:34 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm20203624f8f.24.2026.12.22.06.57.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:57:34 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	John Stultz <jstultz@google.com>,
	Shuah Khan <shuah@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>,
	Miroslav Lichvar <mlichvar@redhat.com>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lorenz Barta <lorenz.b.barta@gmail.com>
Subject: [PATCH] selftests/timers: rtcpie: use %lu format specifier for unsigned long
Date: Tue, 22 Dec 2026 15:57:29 +0100
Message-ID: <20261222145729.64684-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Use %lu instead of %ld when printing
unsigned long values (old_pie_rate, tmp, and 1000000L / tmp)
in fprintf() calls to fix format specifier mismatches reported by cppcheck.

Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>
---
 tools/testing/selftests/timers/rtcpie.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/timers/rtcpie.c b/tools/testing/selftests/timers/rtcpie.c
index 4ba42d198..1b144baf9 100644
--- a/tools/testing/selftests/timers/rtcpie.c
+++ b/tools/testing/selftests/timers/rtcpie.c
@@ -69,7 +69,7 @@ int main(int argc, char **argv)
 		perror("RTC_IRQP_READ ioctl");
 		exit(errno);
 	}
-	fprintf(stderr, "\nPeriodic IRQ rate is %ldHz.\n", old_pie_rate);
+	fprintf(stderr, "\nPeriodic IRQ rate is %luHz.\n", old_pie_rate);
 
 	fprintf(stderr, "Counting 20 interrupts at:");
 	fflush(stderr);
@@ -89,7 +89,7 @@ int main(int argc, char **argv)
 			exit(errno);
 		}
 
-		fprintf(stderr, "\n%ldHz:\t", tmp);
+		fprintf(stderr, "\n%luHz:\t", tmp);
 		fflush(stderr);
 
 		/* Enable periodic interrupts */
@@ -111,7 +111,7 @@ int main(int argc, char **argv)
 			timersub(&end, &start, &diff);
 			if (diff.tv_sec > 0 ||
 			    diff.tv_usec > ((1000000L / tmp) * 1.10)) {
-				fprintf(stderr, "\nPIE delta error: %ld.%06ld should be close to 0.%06ld\n",
+				fprintf(stderr, "\nPIE delta error: %ld.%06ld should be close to 0.%06lu\n",
 				       diff.tv_sec, diff.tv_usec,
 				       (1000000L / tmp));
 				fflush(stdout);
-- 
2.53.0

