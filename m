Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278579;
	b=H22ljfBV/YmadtBvvKuQXyatyAiXVF7lJVhFM/ofseTX32pnxS+VCnzM6ZmdNYvgaiyk
	 +EceTbmXlFt8C2qoi5Nrk3U2n9K1AlqgJucq62bkKVB9o4FvY6wG1iRysVNL8NjzDFqGD
	 utZGEgQ/o4m748pk0zmyF+ybcbJIqdO/DU1sAMhgS7O+UJZgDwtLJToCnAWz4bTPNZBCG
	 odVxAh+7H1SEiJCZEvSyPr/HPPuydFT52fckuPb5RBd2F70BBV6T1IOW8YUWpFv9PErls
	 eUsu0yE089c7Wmo1gTkdVUGDc4+/lzsFDbqxTOZBMctgWvrXWUZYEKBx/AlLaufQBfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/YFWnV8iZbo5O8U99osnA5U8EAbQBpZBJVy7+GS1r9U=;
	b=CZCOOCDoT5BjdbzB+d8+/tZ6VZG15PxqEFL+O6pvjcv3lRmsMvvdzXbotKUlbXpGiH0S
	 r4/VMMHliWsJz33eUIRFaJ3xt1vl3nW2NkPg1nirpTjeBUQQZj8Xq4TsE5sUw9k+RS9ek
	 4pecJgtRZEN6eEv4wOYkNqvkDXY9J+/EAcK3shyY9cO/0ca+WyvfTsR5sgKaJkcy96lrT
	 522mRVMgyOTe18HUj56R+MMLi4Fm9RPUAOQJ4VB/nwwkPh/R9nHS9DmhBZqNfOjyb8F57
	 o5z18dA3AzgA8zHUmgdQPsNREEd75S6g22W+VYy7Hsa9yHSAAelsrwFoEeF5TRUDxZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n1iZ5Fer;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DCBA606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:49:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DCBA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n1iZ5Fer
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so16241915ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 01:49:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278579; x=1798883379; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/YFWnV8iZbo5O8U99osnA5U8EAbQBpZBJVy7+GS1r9U=;
        b=n1iZ5Fer7OY6l3GnQXE1ji0QtqP1ai/DrNFGRdYzXeA4ZxFg8v5mXH98VFerYfzOqY
         JJa3/tugFtpZKRr4flc/KAZPgolbIDuqaQWGtqpzdM5vHZIBBu6eLlfLkOPwuX5c1xrH
         BxAu0zirS2gf3YakVMZ+xTWn45Q/08SGttsb4cQqrP5V33dzEoixNnUDNQPC4uXmiHbS
         bwhHqkjwZXw1Ufh6Rsu+SDfkao5n74X5if0k0a8nLUjKxnyKeJFuDTSeib1Bzh6yEpvL
         3U1kzYFKtNLZSWJ4RZqJGEtD8xjxyGunPtmfBIESeli6JmF0UoE09aPZk9oFODRKuxb1
         9GyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278579; x=1798883379;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/YFWnV8iZbo5O8U99osnA5U8EAbQBpZBJVy7+GS1r9U=;
        b=jAADhT0fyILt5yIL6dhXFcWfL5UKsoCofFQH2qakqOxQMfGkg6hJOwqLXHADGb8O8W
         ojq3XYxArCHjl6j7FhZFfpruW07mxkREKMiaCrY6RmXAiBN9waUqQuiJqgTcgUt+I3Aw
         Cq7HJs5HQgvZFmzwI1RIwYVlA0LXZ4LyvjvSo8HSm8aI24R1E1GLYckHbsfDVL1AY/3W
         er+xzPLSzvGV8KuTBjCORMM7liy7L3jW4tXuHwoIEq59G9ucXBs/UM9sIbPy4gvi3U9f
         Cehi6wqL86AcR95mpTIxAoFd04EIe0vV3JGyUwnDRX3gPuCr/GTcoBZzrVIhk+CLKbOa
         qTCg==
X-Forwarded-Encrypted: i=1; AL+hErFrl47Q13ZUJ6BRlLL4BhhmCm4NKwZFNnosIR7mQWrhcra7AkUh+b6DnlbKnDrqLB5OCAojRQxuWuov3Io=@vger.kernel.org
X-Gm-Message-State: AB4q+uETrdHFcMT7FJkVdXH/cLa85RM+aK+u9EKj+zTrdoAOeu7FueWJ
	fQPOSz5NrCyZxmaHNQ9igr3kaRfCX1cVc9Qs7JNA+/nw5KGVp3E6q04u
X-Gm-Gg: AZFdTZdM/iWbqAtASLrV9mjNcj4uUZGR9XqHlXdcUOadkpX7ZWBQreyQ/X7UuRGLYvY
	44nhWY3hK9xGxZqZzdEteZPHkf0ueptF5RdzzCFgw9VkaUUm6dtSkU7OpCajP1RKlJznpiCwBAk
	V6tJbBVjBZu0faIxkBSaxUIRSdw5EwhPtliWGa91ht0N87+okbont3RZLRIzMwaJ9KJQKolI7FY
	AcZfneBmp4v9c0S9O4d75ldeuTcR47F1mpttCVpdeGNpsHpyUZX6dXZcT1sNfcbCi0tNJZ7g6wM
	meWKEGLLK4q5IB7idA0j2tKl9GyEAQEXMg31VmtuQ/D3F+XKzRItWH/LxL49EEelfSq2WWwh25n
	9hgHUTCtpUfd78r3ZlHgW3msGBJrQNyZuzEt/e7aBxAq6B7CrflEv1RYT7FBeVjk3QHLT4QSEMe
	Rttawe4AJHKU7UOOuV3PAIlMWavSngxWNnVbT9NFYo8xJC3wtHxas8G0lOQoUAioGD4P2f4VWDa
	daY2md1JRYvQQQ5AdZ2V3d0h0GRF7m8NW5eoxgUZHtf8ZAlnVPY5IngNfUAIIRBWlL4yTtWEAic
	POn9vHWnCJ2jXq0DSJ3ev0e7HWw77qw8GmB76Lht3VzNAfaR6CG/k175yO2vtCz1iR6SH0s0w9n
	Jyo2XFCH0ifHckIqOZgWERrqKwIHsRANXaDzJ1hLm7FHRVbj3tVDz4GiaAYH7Ocxy
X-Received: by 2002:a17:902:d4c4:b0:2ef:da34:7573 with SMTP id d9443c01a7336-2f765888986mr105689245ad.13.1798278578792;
        Sat, 26 Dec 2026 01:49:38 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.49.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:49:38 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: "Paul E . McKenney" <paulmck@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>,
	Josh Triplett <josh@joshtriplett.org>,
	Joel Fernandes <jfern@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v3 14/17] rcutorture: Test NMI summary field validation
Date: Sat, 26 Dec 2026 17:48:02 +0800
Message-ID: <20261226094805.1081268-12-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226091355.1070781-1-kunwu.chan@gmail.com>
References: <20261226091355.1070781-1-kunwu.chan@gmail.com>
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

A malformed summary must fail the check rather than pass.  Check
summary field syntax, sample totals and callback counts, including
decimal values beyond awk's exact numeric range.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
index 6d170bd64e096..30cb68094e296 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
@@ -76,6 +76,47 @@ srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=0 callbacks=1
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
