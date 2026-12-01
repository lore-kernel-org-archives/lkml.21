Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142017;
	b=13SLD69kT+PujGYhYTPgZita6DCGBkryO5RCjSUcIDLZAkwOel4kZ8GACS/bhLeD6PFK
	 pcrm8jEHCwvAQdXhZ1/bG/BtyVKHEsWrmKlztSKSDgrlKuiCyZ/7hdpZ2i0iw02RuID9d
	 N96j5IgXTFA39kg3pfVnvsHP9KGW5vJXznxk+fkjOl5NxAspAzgOQdnkIpacVt7nhN6R/
	 Ncvfw5XZZ68AxRZbPwswFvCYWYhatGDxEIo0T2D0SkhR9madkUKQDVFU/DNVbcyGBPoqe
	 B6CO/9OfpzKFC5lMKA3LP0qrwrT92iS+Dil/COBOIjGozEcP+hLb0AYd/4g+Utr3k4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h+u9nSUlVU52AVYkagtTlvjwvzBauOctKP6q6Xa4t68=;
	b=AMpMFRiiyeTBc3dD/Kkq4RuPniogHspj+ej4jupM/Wx+/nK1thlI4xJFOL+T2/xEYkHz
	 y0fLHcY0va4gcViclbGoSwsfgvCQg/XccovYc1LzMGFP/a4e1QhZBAZNYkTt7CiDBcH9Q
	 E5BafzIFDKYm886ONQ4/TerVRq+RF9LqC4Pehk6y24T7U6Y9V/aov0rDEvVR8GVu7lRhc
	 HT0l9c2rzR1mBRjdN0kTqhCySKkPLRmOT0QNG5Si7KnCuSZ9/nNt3RRyFANdXpBkMOrQT
	 AV77wTsfLSB5MGiOy0tbbFQDIYwQPMqF8dxlL8cZIl0qqsuvMGKCIK3Di7AFaYyUwBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4dt2v+y;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8098606A6B8
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 16:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8098606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4dt2v+y
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38699cf08dfso16583780eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 08:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142016; x=1796746816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h+u9nSUlVU52AVYkagtTlvjwvzBauOctKP6q6Xa4t68=;
        b=F4dt2v+yvzMdd4DEX/1tGPGulsAmQC3t2jYKZT6mD5w6kRNZnaIVzOUT/WAjTncMvW
         u9eu7UYagFe/6XN9fzEef3o5a1H/0WiNgp1xCrVeSJrtSswuYQywCD/6dgcziSKepWpG
         yGim6L5U65jLgvUSp4TO904yEc1gF5CbCruPPGwRV7z9P+Crszo2UAF5TiFqB91Isfuy
         LOteT3VSmh7shdoc1n47Auw+g51Fef5TIle96/3VU0eCyu5xXRJXrlJmc3iRkLFiJrKz
         tzZ5cvUUszzMQsQXR4K0WCS4HLj2wzc6MfZcFhfaelV7evSNYGSt82WPXlJBjxF5rYkI
         3mGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142016; x=1796746816;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h+u9nSUlVU52AVYkagtTlvjwvzBauOctKP6q6Xa4t68=;
        b=LnGLPvzV/ZWW+mixqaVqxE7ULJ2VqmB+OPTaSSNS+5cZcUflESNZqwKcQAdNteXGjh
         Q+vR7Kqe6R2DTHBx0qJME2YId5HnrJ1ngHuMHjI9bFS9MEsqj0tufeX1BSrYKk3JsP2O
         uZPwp+dspYECA4II7z9YGc7Na7e7iT8r48QUxu4Ir+/uF1HCNMhteEfTQL2SeMO2oi5/
         CrJz4Mn2HQDPWJVDL7Gl+MIuCtgPuzgl4gmagq1Xn9X9duG+jWW3jk+kV75LKUDvsEu5
         drQC5IuU9VH0KV0aSwzMZEM+xu0dsPfvAD6EZL4XMJaDDBPLLa2sGEp51AGe5v6EMk2g
         rDPA==
X-Forwarded-Encrypted: i=1; AL+hErH3ZWplI9Yl0xK8BLvscv98F1XJ+ku5vB4i5uaRy8h4BZd3ZH8BQIq2c5nooS6qHtuFfuuRquTxM01qkPA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+2YEAU9zPJtiOanw3Vhm+7usvszAzvM8bD8e3qwfyX8l/aQS7
	QMA94mqFThpngLEG9h9pPDpUUDTy/4Niju963F4J+RY3ERZHw8etwUsE
X-Gm-Gg: AZFdTZfhMXyAi65uuKvRTwwG3FCfD8htlH2MrCeBselx+CqQLzGmkaXg71fsqp9RuXW
	K+0l9ml9OV5IHWvlCBrEu30Llze1Ukt74Ot2WtZU9Fl5+Gfqy2dOYpgNz2UTKAbKpG0c8aNlXRO
	G2h4Lhn5QNGA2VzZB4TI1zQIeJ4R13DF+SragrH5btOfIvrJBSvoFsLehSZ2kMbgPwKeaBbrhAB
	ztauw3gF3C7WaIZKpRso1GhAyYtKAAUgOUg4vuTyaBWVSAtwg4ybbFizZAqYYL6bgM5k4RMeU3U
	7Xb43IT3qbRqp/VZEi7fld80Sgk+7wnAjEDGNS7W/Qra5PYYhONVER8WNkmwgEdJGzdvJq9PIti
	46n8aillSD2vDFR2p0gWI61Uh8bBnp1wAK1Dzt/7IuyAK7DT2U+YncTBE8nHMzCWiJAsr2gN15W
	+UHG/IEP38mzDBptPM5WF9Cq6Wjt7rdzgF3AreyL4qKRDjA1YKuvq+rBlP+ZemmjHFQSeVuvFzG
	igS58b2wkIH+ogzozzOohuPRaUXtk+sU4QXpxjGyqeLmQlMMu8h19kFdqFnOzgjcd7yCOtESHEy
	Ba1UYn5bAKvJunNWpNIyUy9UAA255efz4DCOU3P17hiDeXd7ijKxvNeoBksGoGr4212HHGE0L/t
	hJiD7q8I=
X-Received: by 2002:a05:693c:880e:20b0:386:b26b:d67a with SMTP id 5a478bee46e88-386b26be80fmr27040379eec.12.1796142015213;
        Tue, 01 Dec 2026 08:20:15 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.20.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:20:14 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	rcu@vger.kernel.org
Cc: dwmw2@infradead.org,
	jiangshanlai@gmail.com,
	josh@joshtriplett.org,
	work@onurozkan.dev,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	dave@stgolabs.net,
	jfern@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	boqun@kernel.org,
	urezki@gmail.com,
	qiang.zhang@linux.dev,
	puranjay@kernel.org,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH 14/17] rcutorture: Test NMI summary field validation
Date: Wed,  2 Dec 2026 00:18:12 +0800
Message-ID: <20261201161815.1637481-15-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201161815.1637481-1-kunwu.chan@gmail.com>
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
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

Check summary field syntax, sample totals and callback counts,
including decimal values beyond awk's exact numeric range.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
index 5a3acea8c60b..2a37d9a25747 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
@@ -73,6 +73,47 @@ srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=0 callbacks=1
 srcud-torture:--- End of test: SUCCESS
 EOF
 
+check missing-callback-count 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check duplicate-field 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2 calls=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check malformed-counter 1 calls <<'EOF'
+srcud-torture: NMI coverage: reads=broken samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check negative-counter 1 readers <<'EOF'
+srcud-torture: NMI coverage: reads=100 samples=-1 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check invalid-too-old-flag 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=2 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check excess-object-samples 1 readers <<'EOF'
+srcud-torture: NMI coverage: reads=1 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+
+# Adjacent integers across awk's double-precision boundary.
+exact_count=9007199254740992
+next_count=9007199254740993
+check large-callback-count-match 0 calls <<EOF
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=$next_count callbacks=$next_count
+srcud-torture:--- End of test: SUCCESS
+EOF
+check large-callback-count-mismatch 1 calls <<EOF
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=$exact_count callbacks=$next_count
+srcud-torture:--- End of test: SUCCESS
+EOF
+check large-sample-count-exceeds-reads 1 readers <<EOF
+srcud-torture: NMI coverage: reads=$exact_count samples=$next_count too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+
 if test "$nfailed" -ne 0
 then
 	exit 1
-- 
2.43.0

