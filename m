Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997486;
	b=yQL/D9As0xX45gIOJ27nwyPmWx0YsKA4rCGkRoeTH+wUk2wopGBuWhQot97dUvqoMkPK
	 Z9Y+GIEnVjELRslLAVGxAOvmGT/e86Mz7aGpIajUOw3xHjxlJCo7Iae7E4rNxUCwag5yz
	 MHJs8Ql1CqzjbWFArbYp5gULkVMxfoIQ04iQultrCsPGvZzIu2Nj46uFKabCwrmaHxGAz
	 aKFKdruK6j0s+SyR5fSCXF6KZCivxAV9+zLehe2r1BYAdMoRwUZk6yE93uZ1O81JNN8ls
	 v17a3IaT7r8ualIDnLaAgemt1H+f9mz3pbAVtFZZbfKoXQzzfcdeFIYQEA4Em5+7rbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2/KpsIH6g+XonjXhaOt2F1CVNl6BUvCjmErq5/p7s8k=;
	b=gaFIPihoHSh+baHavWmxoMuPb8SGu8LuBVN16vwNbpDacYyR93X23StQGth2Or77DuNu
	 dNiD/JcP5q+OkyxPd4259/j8R+jMqqvVb/Lsl/MNSy2pUxqlkjM6/UQN242OpwVAjuwWt
	 ckGlCo1onXKQASLO1wgHPdnh40k36pE4VN/1V89eJ/UZFT6Icz3MAIHEyf2nli54rxIYA
	 AsGJPCtgdIWXxyR/HwOugrygmH70IfG26n4gHVykEbkyjo5R536m2P78EUPiJHQT0zU4j
	 lwp4nAmHDUCQASvglo4eoo4nOVqPrk3+TSQMHk+spJrsReihiKcZY4AsduTaFRIxeNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=np9cGTXg;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D97B4606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D97B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=np9cGTXg
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38699cf08dfso1198922eec.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:58:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997485; x=1797602285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2/KpsIH6g+XonjXhaOt2F1CVNl6BUvCjmErq5/p7s8k=;
        b=np9cGTXgf5GpKkbYnrEcLRSFzPszxqyiK7q05jXyZLpCytOwtZzd8PjgyuRMuCbrI7
         bjnO1a458hYF3INEovaEjlDUQohxabEhwYEkURTNf2NPIkADjfluPPo5lCEO4mbyjNWc
         oB8Kz7wTG4R819yMgDesWDeC9DJAtTbw/PMgTK63zPqEo1IJKnqGeo7agVTu9N3V7T2C
         k/ON3k2zcAKRYrVNYwmdhgdTnOeTm9tbKkbJ8/vtouRXLHXEYikPb/cPHm5SfEY8J+Gq
         pot7Ot1R3N0GIIcos6aHb5mxwQ7b/vjfR0vF69z1oVxpWdiztKRxNJCU5Aasg9h/XofC
         eUbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997485; x=1797602285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2/KpsIH6g+XonjXhaOt2F1CVNl6BUvCjmErq5/p7s8k=;
        b=Ig4fB8+rSRFC6vxPj7xDGSutzAspS017IYBU4ggFI3X/CYhFcdSmmvHYDfZXohZKRZ
         yo5qkor01Fg60PhCFJ6r29PqgY2QoKk+n1ye809RxUP6b/vf2y6c2/QawuziRk3giHpm
         GPPe/qy0CP/9+9bS3/wDjsr/2kX3oLC3fVmTImeJD1A+nawA0f35eXh0+zL07FB6gobr
         fGCi22avbXTswRomSlsKfNg9939VRMJOt7FS942O8GmBex9ecsGCpJCDjmQ/WSEVhMc/
         6Z5MLDdcMUSHkHGkGUUrCZooKTx4ikJ63s7Z+NxMMiccjWhlqzWqq5lsGxkXFnrzus7n
         uCTw==
X-Forwarded-Encrypted: i=1; AL+hErGCto3Fzmgry2JZIvpCPeOzSqYD8Z57yGjz2zkHKtnvOKMXxEGiQXZ7dDZBNDSTyGagNmZ7fvElFdy3vy4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+jObGKOMxyUFColxJIue4+ZNNGEvFCG5lby4E8YYd3H1bxALj
	fDz/8NwXRosTgirql/fzgPgcNuXfnnnhcF0EWpcfH0O3g2q4rHhym4BM
X-Gm-Gg: AZFdTZdQ3DD83L1BiTxtoj/vVIEDPK6kQrVSTUfbi21X4PmRPSKwRYhb/5QJ9j2mV61
	BOthwP+Clh41KYMJXftPUww7aHF4ZZP09oFl3/XBpPctmJNOJiA2RaDbPANDKO3LR2P98pv/e/5
	4uGXN4ibpnOy1DSF1paU/WKIDKp81Oiq2AJ/N3gZXi8ZecMXbWrOS2H/191eOwtca3Zax+XHMwD
	zA653ZXeo9ZNcwZml1EbMRWxsKwXFF6IFO0Zad90JfotcW48im/2O5N+p4J9OVPTjVEc6EjPDo9
	l9Qedt1Sx1YP8ElfEDV4NcqKczGYi7gps6e4gNc/X3DurWOsNd1+dtGzLF+pEesFcBt8uhbfI85
	GfZg39l8dh21+IbSgRQ8XfG16wZQRyxpnLohK601fs/ZbYY1IQK3CtKHPwXz2uWrP27dJQJhS8V
	IljnDEismg9E5Doyi1vRlk62nB4vkqY26c0AOPv1ZjrR2lOuIb9Zp9welTpwHsNMUPpLNeaCcKo
	9hWTUZV8TF6VkasuP3HpdsWJ/J4ccPImnGwJhueIGvYo+Gh6AF+8IiDqdYKGAvIwouTTwnMAdh7
	YXm2FJR2ijKc9LG5paVts7DLPgk8HlJFiQ7QuA3NX/QPYMRSNwwr1qAAN2NezYCbe+K7gQYLr2A
	T7hiq5fZwDZBlZ1O+YnuJElkHErjFuLavsF6OFbZjyRM=
X-Received: by 2002:a05:7300:d508:b0:384:3123:a0cb with SMTP id 5a478bee46e88-389e3653029mr2868219eec.27.1796997484945;
        Fri, 11 Dec 2026 05:58:04 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.57.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:04 -0800 (PST)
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
Subject: [PATCH v2 14/17] rcutorture: Test NMI summary field validation
Date: Fri, 11 Dec 2026 21:56:27 +0800
Message-ID: <20261211135630.1294602-15-kunwu.chan@gmail.com>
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

A malformed summary must fail the check rather than pass.  Check
summary field syntax, sample totals and callback counts, including
decimal values beyond awk's exact numeric range.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
index aff3765ab25c7..c07d24824e703 100755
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

