Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278526;
	b=m5j7nZd5F65Ddk9awIVyJEelMWkX6Usz68jQew8kxriAnjBeuy1SwVvltn9+EaDgst+p
	 Tvgv9jWCHYiIYYoXVHoKznNszfMd1NvNmJwACZweJ6WlqH7jfEVrNRNCbwjKbxrTKl7wu
	 HN6m/1tLLKtIEtwLgJoOeAIxciCG2d2pNYoU3kuJjMDpL+I7gb9/fB88fxZdyqS/X0SfK
	 qNhN6K3KwGnDMaz4eLQ2bJTR2zjPeCXw/rrfsP/4BQGG58F9bia5lZU1gFW6rT3gRYJPG
	 VQL7QKkJW7Pm5nIF7UFEB+UVDMv0F3ECPO8xW5qDYn95TuzTBWSopr/vQOt281Ly3xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lFhdZ9MemrLhZtBETOqJU0jgo0N4O+SxyS69uewm+go=;
	b=46vJdThzpIHvFP+02WjlxLoudp1c9HU5znlqUrhqaqllYxFJT4q38yY7VDq63bBh4krV
	 kUTuAhSj83AwmJuO2Ep7w/xTHNyuy10XU1QdE+AkfHD4ei1j1Bg6Pz1tjuZobx34nr/AU
	 aTXNx1KUekITNbHQ3+jwk+HvzU+MHsVjwPHChK978OXYT1IPDc4+1KfGZUR67dddrpLNH
	 snRejVFUPwZq4PtRee7KoG+hyjxl3As/nJTH5WFV4pzSwIibMr43tZ1HfhcjIZvK+Nft4
	 pRDLZvNc9EoOyJ3QDHHLvcJNKhZebp4k0N27ZCtPAKdU8bTyYVB1x9vJu6B8VXFeDAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lV2nUAYV;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35628606A324
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 09:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35628606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lV2nUAYV
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so16240065ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 01:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278525; x=1798883325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lFhdZ9MemrLhZtBETOqJU0jgo0N4O+SxyS69uewm+go=;
        b=lV2nUAYVHVgGl8yq1k+KdgXJFX8I12wmojAVESMv9ccRmZOWrclEYVjsMCOZw3R1Vx
         mh05qXj8MXAEyLfO7RwaE23kF7ShvxJk71UiexK27dlQWp1Kk96pbte5VhtyMysCvfRM
         l1ZMQGHN+t/1V8UVtRC6EaxxCPPlNGagkN/Q5TmU/XLdlzc7uYsMRNOx0pomabn6yoju
         OOCbUConKWdHD3Hl2Dz6XxlwF55gJoyB7S27ef+z1XrlhhK23YFy3fCVONVCnUrn109v
         +dW7EduVGu7K073yiHrBF6hOcHqocNoukXUlnnbrJKWYSlfKkzGG3RE5EmHlJ1XRidun
         wrfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278525; x=1798883325;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lFhdZ9MemrLhZtBETOqJU0jgo0N4O+SxyS69uewm+go=;
        b=AlGI03+1iwX3/RfGTkYuvQaxweTQR9EdhX+a7RrzBJP5AzF50Z8/GM+ri/cCbdf7b+
         TQ19ZMb7EfbeLc1pZfLDAV6osqui5W+7IYpnjrfuY5PrCeAcsjcJGDzr607FghRv9SFw
         pOzRXctGQvOswmU3DZATuDazfIuof1ZZu3uhczgVPy+1fTlKtzbJrsO48lxnOEYpQXDo
         WglObzHNRpc31LadzsasHFBQZgo41zMkFSsLeLnS2HaUJMLaXt7Xb6CrMh20WeGT5nU8
         X3I++XmzsztgNCO9yc8DFk9UhkA5b0MH+HKgl1ww5hjGCodJdJrp7LOKACwPKRtgXjU/
         RsLg==
X-Forwarded-Encrypted: i=1; AL+hErFyzqdD8oIO69cvmyRhoBmK8R8e+uXZuJeM/br1ub3mClvt8bayGf0tmphJScNndCJ1bu/TkxC0STdzklw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFlkNMGaCJ39p3k/sELsNO0mHhCLp7N/cXcIahT4/MTtm3YE6M
	a6rxXGKNwpg+MvIiidLLkJloqL05kkzeA7lpVDIQmsrlFFFSAW0S0xfk
X-Gm-Gg: AZFdTZeBKXwJnM1gRRovPPP+M2ZUQswWPCcOBaFRvQvRCdoCaYgcfyJ++K3XaysDkda
	rweISTx0r8kxEbQSSXHMFQ66tEQ+cwZwEN4UTF+I8b44Qj5Wnl3zpS1+7DhQQPusu5FE4Iw1JrF
	Je6gLRRY5vh56YOlA/wkxH0YNCNHG6SQeNyjSDjbEn8W9iyimZRQlOf6GDUQp3m2WTzOT+xz0Go
	V0cef80IPQfPXSBAoj9FmETgzaNh/dOkjQ3q1vkquN/HtDjWU1MlfiFxn4hHNBPKdSh1ibY8M6U
	HCoIFt66F7/5Cngl3AET6HwfC/vruhMelAbPgr9bmtSQ3LmxdfaJnv8NSI4N/FxkPJCdK+JT+nT
	ktZsbA3uZwRnVFHyxsGa3GfmsIMU/L6Lx4h41R195+3+nidKd612mBWit6WUeufkjG15eXHvDbu
	EZY/p29FUBjYRm78kjw1SjvyidzJ8QO/qcTWxp9UrA/Z+yxu8T1lttCF3MmJfhH116gZMh9aqiY
	2w/iE8ivvvupZVi/yBzuMup2MHlPUoSBtNLV/EZMAtvgyOgUf7Jtf/jLmIZGyrJKczxQNwx5TtJ
	aTSKvs/UrxcXFpH2Z1RhR0dNAtH44QHVI7LcM0H2oM2YS7JxpP+vRuhwyo7GV1Qs+VChS8zDBFl
	ZZXrBIJQluyNrcM+b1uHXrAKNOlo9DGChHW4bo1hz/8j3gSJxMQ0Anh6C8ag6hOG3XA==
X-Received: by 2002:a17:902:ec8e:b0:2e9:57bb:72df with SMTP id d9443c01a7336-2f7659c80fbmr96443185ad.28.1798278525553;
        Sat, 26 Dec 2026 01:48:45 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:48:44 -0800 (PST)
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
Subject: [PATCH v3 06/17] rcutorture: Compare console version counters exactly
Date: Sat, 26 Dec 2026 17:47:54 +0800
Message-ID: <20261226094805.1081268-4-kunwu.chan@gmail.com>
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

Compare unsigned decimal counters as strings so awk can distinguish
adjacent 64-bit version numbers. Test progress and regression at the
double-precision boundary, digit-count growth and a decreasing
counter. Reject a missing final version before comparing it with
zero, so a truncated line cannot look like a stall.

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v3
  - Report BAD SEQ instead of GP HANG when a zero version is followed
    by a truncated version field. Add a regression test.

 .../bin/parse-console-progress-test.sh        | 16 ++++++++++++++
 .../selftests/rcutorture/bin/parse-console.sh | 22 ++++++++++++++++---
 2 files changed, 35 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
index d230410764525..0b500b2ae4bfc 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
@@ -81,5 +81,21 @@ check legacy-regression fail 'BAD SEQ' < <(stats 107 ''; stats 106 '')
 check legacy-nonnumeric fail 'BAD SEQ' < <(stats 106 ''; stats broken '')
 check legacy-initial-zero fail 'BAD SEQ|GP HANG' < <(stats 0 ''; stats 1 '')
 
+# Adjacent integers across awk's double-precision boundary.
+check double-adjacent-progress pass < <(stats 9007199254740992 ''; stats 9007199254740993 '')
+check double-adjacent-regression fail 'BAD SEQ' < <(
+	stats 9007199254740993 ''
+	stats 9007199254740992 ''
+)
+check legacy-truncated-version fail 'BAD SEQ' < <(
+	stats 0 ''
+	printf 'srcud-torture: rtc: ffff888012345678 ver: \n'
+)
+check digit-growth-progress pass < <(stats 9 ''; stats 10 '')
+check large-version-regression fail 'BAD SEQ' < <(
+	stats 18446744073709551615 'wgps: 1'
+	stats 18446744073709551614 'wgps: 2'
+)
+
 echo "1..$nchecks"
 test "$nfailed" -eq 0
diff --git a/tools/testing/selftests/rcutorture/bin/parse-console.sh b/tools/testing/selftests/rcutorture/bin/parse-console.sh
index be1e943ca4d51..22e9a3cdef5cc 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console.sh
@@ -69,24 +69,40 @@ then
 	sed -e 's/^(initramfs)[^]]*] //' -e 's/^\[[^]]*] //' |
 	sed -e 's/^.*ver: //' |
 	awk '
+	# Compare decimal counters exactly.
+	function countcmp(a, b) {
+		sub(/^0+/, "", a);
+		sub(/^0+/, "", b);
+		if (length(a) != length(b))
+			return length(a) > length(b) ? 1 : -1;
+		if ("x" a == "x" b)
+			return 0;
+		return "x" a > "x" b ? 1 : -1;
+	}
+
 	BEGIN	{
 		ver = 0;
 		badseq = 0;
 		}
 
 		{
-		if (!badseq && ($1 + 0 != $1 || $1 <= ver)) {
+		sub(/\r$/, "");
+		vcmp = countcmp($1, ver);
+		if (!badseq && ($1 !~ /^[0-9]+$/ || vcmp <= 0)) {
 			badseqno1 = ver;
 			badseqno2 = $1;
 			badseqnr = NR;
+			badseq_invalid = $1 !~ /^[0-9]+$/;
 			badseq = 1;
 		}
-		ver = $1
+		ver = $1;
 		}
 
 	END	{
 		if (badseq) {
-			if (badseqno1 == badseqno2 && badseqno2 == ver)
+			if (!badseq_invalid && ver ~ /^[0-9]+$/ &&
+			    countcmp(badseqno1, badseqno2) == 0 &&
+			    countcmp(badseqno2, ver) == 0)
 				print "GP HANG at " ver " torture stat " badseqnr;
 			else
 				print "BAD SEQ " badseqno1 ":" badseqno2 " last:" ver " version " badseqnr;
-- 
2.43.0
