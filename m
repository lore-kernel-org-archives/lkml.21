Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997491;
	b=bAdiWjzP4i0S56l/+ctyI6YhHmOnmhjukkPv2VLl1j5N5zc/2pT89o8rWykiBB2HBWoh
	 9Ve+YCKr4dMGlSQFQbJXA5inXPqjaUhh5V1U10ULzfhYrbraywJ6DzE+VY4jR9acBQSXL
	 GYezxHDLnTjGprJ4ix9bTDIq0ORwVhDBHW4y0SfvCi1H4bgzwXqo8pPiJiy7i9/0Zm8vi
	 yPLTpVnuPTYwpxf751HX5DcZErXBGU5jVtR4Px6F0rj04g7f0caGSdadrDba6TmU7qELg
	 +KxSLsR1FioXzgXRGNhKOSq6nHeiOYKvLWFkExh7y7VU6WzoC2AF923JZbjnO0LEv7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SN0m8QXsF3rs8m0HSLpqDLRqM1iDw+9rASjWZLAMAEc=;
	b=WW1ftWKnw8sPP8SCwnHtq8Yh3xQSRcRwWyzIr37ssHiFvbV2FnQ8P9ya3jEx58XJ7d+k
	 78kclSJx7hF7Kq8X7mUXlc5TGzRu3IucsRePEjJNEe5lg7wdFjO8eIRsCHrLQewpwi5bU
	 Pcc0gp2gPrwPU2S9M5G1DaQV/RzIPLkgtfjGPK1whf3zDN4kZrikkk6lfmstgOFvI9oII
	 r4rv+9eFbxHyLdwE7icOFXQhLDep+NEVI3ciVnR70pqYt5zr2qtneUBgLO9qiY1fJNCkb
	 WN2qKUZKilvTWKaBB7/OGkNtZoSMFnrR1dkk8zX0C+YR5B0Xf0kQ4HFgdWGRR0duEWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UYSZbq9z;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B625606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B625606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UYSZbq9z
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38699cf08dfso1199054eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:58:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997490; x=1797602290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SN0m8QXsF3rs8m0HSLpqDLRqM1iDw+9rASjWZLAMAEc=;
        b=UYSZbq9za32gaoFQpv51uTE8UB5UCmBwU6PvGpi/RI3G+UoY9C7g9rWYvSd/ZKH9s7
         TriwGocE/0Knn9My0wYC+G6hZ/rwWXY3x1WF82MrDGk6SSjLwUbOFf0TAF8s/J7rlY2+
         UL3WrUR0BtxqStiByimYzHdNoS8l0Xq9BDXuOviTeNo9a+LVi6u38q/lCrryVLXTgmdN
         QpJxtHHSWW52g9psjwAW/F5cG1NnJ6GUH4Xl/UaTKRsSpp++xBI3vHjvqWfQvpuNPkBg
         mar97pIG2jP5/46Ny2v8hXyjrDuZaJ3A0I6k4bpmSYf37kDqYWDRoc0on8rC1oNWLOT5
         Kz3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997490; x=1797602290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SN0m8QXsF3rs8m0HSLpqDLRqM1iDw+9rASjWZLAMAEc=;
        b=nkjxBwe8E+cHCDe065FtIkil78Wf/JWfkap2/HU8VxQP7U/oL8P9FXjycv/8JR6hvl
         yavmVIfq4tndDRq/2/5d0lDixjh4WOrEOxxROy30z3A0kWgBRgkj4SVIVi7iImLI01jq
         9UXz5tmYTBT7qIAn3JEXj805W2znMLr3aOSUpL1qECRa1tggwRHU1HQ34Kmsx5uqBUuF
         /B2I4byIRMN0zW+++4rUHFnUcIilEvx2772y8SuqehLMLeJIcHGyIY2uHBmk/RdsQUFY
         pHBOxrqHrzv1QF03egqBfAy2TcdU4Nla115kvtyutrUPQTpdPtPZjT8PuSO0Srv05ccu
         iHrg==
X-Forwarded-Encrypted: i=1; AL+hErF/afvzlcWVXm9SqlDszvtsmb1EmRZiXrDl3iQF1wZkF7vvlGZ78nbF9HQplkV3SRmuCWOsnwO05J7YSmA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfdl3x3DAZr6HrCgzEbdF9J+AAMQaWgEj0m1NdwjK50LGaiOli
	kCZDRhNCEtzNqFFLY5VCySPobEH61CPmb7jdoIFNQGkHpJHH7QFPK562
X-Gm-Gg: AZFdTZfKV+r+MHIbp5UgT1LcII7O4Zq0tUR3F7KIXncRKDHuE+sG4XbG2rCN2IUAWzU
	QgCGzqhLQhtZ4pxn1v/p5uwU7XBjytU00lhHSm/UpEI/FVQYAl9bB309k3b1O/DKACpgr5YxMur
	PTuvto3zVTF3WX39uxp/dpNrSyt+14C6ohCNWetJbPD4yKjdzKmIyIf8SlBQDbnVAuIYEpMAiIl
	sKh8cxgiUpv0JxWPEvZ/LRXkcrbXBj88qxLZOEnT9WZZRi1gFwc5aQRh1ezvw9xGk5zexoUooOg
	AuAd707rIhRLnPbh67Mm9758WS62FlhtpZxLDk5SNh1t46Dy/y8siz0PR3CHIIo5BOeuy+7z60Y
	Nu9yX4YL2Kxjr06Q5o2409IiINdvRVtLL5KM2CHBxkYZeGeed2HZDcdwBPsimq60yLMyJeOOUnr
	l7/TEga7TXtEAixJKngiJJv+93wP+jOZhgYPdvGZcuHO0xlyGyqq4Mh9rI0QJID7d+BQv+/6sRz
	Ec1lgi2t2b1I9SSvcVVXxBWVoQH2QfVBnSQ78+WX0ycY3cH9TPZVT+/NyJmIDF6kJ3nVrXajSYZ
	GwcZjcLww8h5YmiM2jt+FKDerN2MJXfMogOyGXNdh6No7mO6NWW71ze6uAtZ+khBNBarcIT42dP
	mYD6dtssczHEdEXDzJiX/pwwJotFjSHYXvL3DMkK7zC0=
X-Received: by 2002:a05:7301:4902:b0:386:a193:7eeb with SMTP id 5a478bee46e88-389e3684239mr2405115eec.30.1796997490192;
        Fri, 11 Dec 2026 05:58:10 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.58.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:09 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: dave@stgolabs.net,
	paulmck@kernel.org,
	josh@joshtriplett.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	joelagnelf@nvidia.com,
	boqun@kernel.org,
	urezki@gmail.com
Cc: rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	qiang.zhang@linux.dev,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	dwmw2@infradead.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v2 15/17] rcutorture: Test NMI console-log boundaries
Date: Fri, 11 Dec 2026 21:56:28 +0800
Message-ID: <20261211135630.1294602-16-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211135630.1294602-1-kunwu.chan@gmail.com>
References: <20261211135630.1294602-1-kunwu.chan@gmail.com>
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

Console logs can drop records, duplicate results or split lines.
Verify that the checker requires one complete NMI coverage summary
before the matching successful test result.  Reject logs that report
dropped printk records or duplicate test results.  Accept a split
periodic histogram when the final summary and result are intact.
Check malformed summary markers, including one followed by a valid
record. Also check successful runs with syslog-prefixed records.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v2: 
  - Test syslog-prefixed records and malformed summary markers.

 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 68 +++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
index c07d24824e703..79a77f861a771 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
@@ -117,6 +117,74 @@ srcud-torture: NMI coverage: reads=$exact_count samples=$next_count too-old=0 ca
 srcud-torture:--- End of test: SUCCESS
 EOF
 
+check duplicate-test-result 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+srcud-torture:--- End of test: SUCCESS
+EOF
+check incomplete-run 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+EOF
+check failed-run 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: FAILURE
+EOF
+check missing-final-summary 1 both <<'EOF'
+srcud-torture: rtc: 1234 ver: 1 nmi-calls: 2 nmi-cbs: 2 nmi-reads: 3
+srcud-torture: NMI Reader Pipe: 2 1 0 0 0 0 0 0 0 0 0
+srcud-torture:--- End of test: SUCCESS
+EOF
+check duplicate-final-summary 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check missing-summary-separator-then-valid 1 both <<'EOF'
+<1>[   5.000000][    T1] srcud-torture: NMI coverage:reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check missing-summary-colon 1 both <<'EOF'
+srcud-torture: NMI coverage reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check bad-summary-marker 1 both <<'EOF'
+srcud-torture: NMI coverage:garbage reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check valid-summary-after-malformed-summary 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=broken samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check summary-after-success 1 both <<'EOF'
+srcud-torture:--- End of test: SUCCESS
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+EOF
+check different-flavor-success 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+rcu-torture:--- End of test: SUCCESS
+EOF
+check printk-records-dropped 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+** 3 printk messages dropped **
+srcud-torture:--- End of test: SUCCESS
+EOF
+check syslog-prefix 0 both <<'EOF'
+<1>[  6.000001][  T1] srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+<1>[  6.000002][  T1] srcud-torture:--- End of test: SUCCESS: nreaders=4
+EOF
+check split-periodic-pipe 0 both < <(printf '%s %s\r\n' \
+	'[    5.000000][    T1]' \
+	'srcud-torture: rtc: 1234 ver: 1 nmi-calls: 2 nmi-cbs: 1 nmi-reads: 3' \
+	'[    5.000001][    T1]' 'srcud-torture: NMI Reader Pipe: 2 1 0 0 0' \
+	'[    5.000002][    C1]' 'other kernel message' \
+	'[    5.000003][    T1]' '0 0 0 0 0 0' \
+	'[    6.000000][    T1]' 'rcu_torture_cleanup: Invoking srcu_barrier().' \
+	'[    6.000001][    T1]' \
+	'srcud-torture: NMI coverage: reads=6 samples=6 too-old=0 calls=2 callbacks=2' \
+	'[    6.000002][    T1]' 'srcud-torture:--- End of test: SUCCESS: nreaders=4')
+
 if test "$nfailed" -ne 0
 then
 	exit 1
-- 
2.43.0

