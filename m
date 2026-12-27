Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798352324;
	b=dOVeDp3uItlKXRrjnW36h+yzhNEHx+bGVn2BlV2eA6uKHua7j9EFsC7KDYWBm+3hUfJC
	 3/fSedYknMK8L4aCSUtARwQer3LgiZyotAso87krW+KTNh1lqRDsDDcOv/jR2+JIghb/h
	 farTOoRCsRIOaQb8Q9rTozyGNMk3VV4y2VdWtsucR6e3rgXq82ygfzACSnxzbFuK268e8
	 ePYG7H4DxiDu9iRgNb4Mh9Bp4kQSbVPtfVeY/g1KDSZxIsCAxEH1f323mBIy8e6t5DISu
	 1Tzps8W5ygndCVsW6KaOLrWmHy8PzXOdcsBODh+LKnhX5pHQJQYD8UJkq77tIDaIQfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798352324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=P5qvJquk115JlMN6xOKppA1U06mOqtDRhpa75unagWU=;
	b=sQLHziWVxzOGlO3Nx93DwtsvATx03dKXSROnJLowkz7tYjNWUrl+S/IdfOnTZfJlwloR
	 8zBZQZnWaHJdQ3UelZGt2AtYm7URMFDlKSy3nd2azdLSW++/WY/wvBvshupr4WziAW7Sr
	 SsMghu01RsZsEc4vVbOPRjv6Mb9tTI6zD0bh0W5uJIoDKamdhboFv8TetXTkiSBAueeaI
	 WIy1QsO2W86iGva85Bk+chsb/ejskaHKRHH5IW3CKpX+vuuTQedo2vO5U8Gi35V34XOQx
	 oBhdV2tATRfpgbgUZKij4y/4KdeVFvMGv7Nifdm/Hve1la0/k1aF+VK99jhOXxq2qyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQ3Bofbp;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91433606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91433606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vQ3Bofbp
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso30464515ad.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 22:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798352324; x=1798957124; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P5qvJquk115JlMN6xOKppA1U06mOqtDRhpa75unagWU=;
        b=vQ3Bofbp5q4DrPlP3qjXF1dPeb0q6fi4gNiuwDCZ/kt1GY7kkV/Hbk1Pzo770xcvt1
         DPtJ/g2tWhmiWSpTWamrz+KVurBUuUYl5rRsV4Cg9MRhwQhE8LyuCcmlZphoC1Yy/zfr
         1FIqpQMa6PA4pMxHDJsUPxQfHPKOHs5MCf4hymXeQX741T5ymTX/fGJHciS3YBzujTV4
         JvIemeBczMIc/HM/h9zTOc+N6rMgi0mVzqcceH5+ZlKhhsBhYWka5G9mR9Qh5bP/dhkb
         6Qdgno7JX/uoFqB+Ia1ABLlL37Mmt8AVe69GGdW/7+t+4jSxycLTezja/qsUP/4UOrs9
         xfUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798352324; x=1798957124;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P5qvJquk115JlMN6xOKppA1U06mOqtDRhpa75unagWU=;
        b=sl/OUYNUYSUyuICL7xdU08Kz3FXEE935aoH7R5rG/zxprFeK95wydjrTGwIxM+aGiY
         67kL+gOQq1qwuQXdO+8h+TIQecQpKTrUO/aSqB31rXi4M8Yqxyl2lX+RAmpFhuoHf8Dj
         6OAg3sTqYTeSgC5tF9IqRuhAUWmfbIwC4jcQehHpHqrq0b60mIZPnf3Dz628eKnNAZvA
         MXmY5PXwW/8xX6H6q+DZvCXxNBH77N42Jx9O9uiGq/WGXEm/IcMzpJl53FIypiibhf8x
         G93do4Oi6SkBJ4R1zaevpAK4/JP3XIWRu3piUOBLmvlDrYshm0nXHGwo9GZwZPLkZqPJ
         Fstg==
X-Forwarded-Encrypted: i=1; AL+hErF3YzSpq4+AHn4GULw5+QLCP1+Np3ZHXkw/0J1zb3o8PJMrkhgt7XO6qeSdCvFVCsqWdcMiT3xpA1Og/yg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGi/F8Y9o3aQts8B2r5BTpl0Jpw7dcS+5XJ19Zs8mlANgYRF4O0
	Vm9HIgVZa3p4KnDrUmHf0iNnSzPbm19o0rfdKAkqTc+b/DQDb/k/6qgL
X-Gm-Gg: AZFdTZd4GIAywrepGtfl7MjF0D23sPsTX6uDfj5kjPpKrvDG5ylLKWDplHiVVFHHViU
	KsLOae1OMoxcA+dfvuzarBDIvGIHfGYHA3nZY/mJ1MszzUiyTJNa8X/wRD5Z2T6iHFGDIJy0tIz
	7TekF5S3Z5ETBHqtl1nvOM85LGLGHmfENdxEFoUCSX1KmmS9pQNivHTO7JbQtV3eCnLfMu3f8QL
	rR15qVxoXoqRrKONeJ/uKaJ7tKMm9Ef0tTxsK3//dMTzg/62lP+O52pTj2RimfiJjhxaiEjBGn7
	0cgoDOQGRiPDtu6HIN4l+REWap/uulr/Hh/DPjah4sXNqUKFeqR0lFBEAoAzE1JwXfGz2h3yTTl
	Z5Rgl3+y8JN5bfodcbqrFaFlLCtIAfR3H53Tj5ZSXzKBw/2looKaaRnW2WYs6fL0tHbj9IMGfmJ
	TA4+jGJKauWCesIFGi0JR6p3q1VPjVT7SKP4KvoZCWqsgiOV98YyOA+KZKOfhVTPTuXVxm0psqY
	6xq/q8cPx5SAtxdAARIyDemsvkqaY+c831aG5wHF3EV4H93AYptC2FSVUjmzMpLS3kn7RPlRuWX
	58iE/3tCbrEBpyB2y/NCq4GZl61lURkTDDvWHUkKL7BeEfBYlLljqB54/tOFMog=
X-Received: by 2002:a17:902:fc85:b0:2f7:26e7:d303 with SMTP id d9443c01a7336-2f7722fe83emr154827565ad.30.1798352323795;
        Sat, 26 Dec 2026 22:18:43 -0800 (PST)
Received: from [127.0.1.1] ([180.154.13.193])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm158623775ad.60.2026.12.26.22.18.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:18:43 -0800 (PST)
From: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
To: linux-trace-kernel@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>, Tomas Glozar <tglozar@redhat.com>, linux-kernel@vger.kernel.org
Subject: [PATCH v7 3/3] rtla/tests: Test cleanup on SIGINT and SIGTERM
Date: Sun, 27 Dec 2026 14:18:00 +0800
Message-ID: <3cc5e70cc579e66211712c264dd51c154c1b1bfc.1798352280.git.chaosheng.qu.linux@gmail.com>
In-Reply-To: <cover.1798352280.git.chaosheng.qu.linux@gmail.com>
References: <cover.1798352280.git.chaosheng.qu.linux@gmail.com>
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
Content-Transfer-Encoding: 8bit

timeout sends SIGTERM by default, which rtla now handles through its
cleanup path.  Add tests to osnoise and timerlat that run the top tool
without a duration and let a 10 second timeout stop it.  Both the SIGTERM
and SIGINT cases use set_timeout_signal(), which passes the signal to
timeout.

Pass --preserve-status and expect exit code 0, and check for timeout's
"sending signal" line.  Without --preserve-status, timeout reports 124
for any exit after the signal, so an rtla that failed to shut down
cleanly would still pass.  In timerlat.t the tests are inside the
BPF/tracefs loop, so both modes are covered.

Signed-off-by: Chaosheng Qu <chaosheng.qu.linux@gmail.com>
---
 tools/tracing/rtla/tests/engine.sh  | 4 ++++
 tools/tracing/rtla/tests/osnoise.t  | 9 +++++++++
 tools/tracing/rtla/tests/timerlat.t | 9 +++++++++
 3 files changed, 22 insertions(+)

diff --git a/tools/tracing/rtla/tests/engine.sh b/tools/tracing/rtla/tests/engine.sh
index 1cbc7b9f0388..688dddbf810f 100644
--- a/tools/tracing/rtla/tests/engine.sh
+++ b/tools/tracing/rtla/tests/engine.sh
@@ -179,6 +179,10 @@ set_timeout() {
 	TIMEOUT="timeout -v -k 15s $1"
 }
 
+set_timeout_signal() {
+	TIMEOUT="timeout -v --preserve-status -k 15s -s $2 $1"
+}
+
 unset_timeout() {
 	unset TIMEOUT
 }
diff --git a/tools/tracing/rtla/tests/osnoise.t b/tools/tracing/rtla/tests/osnoise.t
index c7ac5b0a952f..56a576a672d7 100644
--- a/tools/tracing/rtla/tests/osnoise.t
+++ b/tools/tracing/rtla/tests/osnoise.t
@@ -112,4 +112,13 @@ check_top_hist "with trace output at end" \
 check_top_q_hist "action with no threshold" \
 	"osnoise TOOL -d 1s --on-threshold shell,command='echo BAD'" 0 "" "BAD"
 
+# Signal cleanup tests
+set_timeout_signal 10s TERM
+check "cleanup on SIGTERM" \
+	"osnoise top -q -c 0" 0 "sending signal TERM"
+set_timeout_signal 10s INT
+check "cleanup on SIGINT" \
+	"osnoise top -q -c 0" 0 "sending signal INT"
+set_timeout 2m
+
 test_end
diff --git a/tools/tracing/rtla/tests/timerlat.t b/tools/tracing/rtla/tests/timerlat.t
index fe53950ca58a..de352381d57d 100644
--- a/tools/tracing/rtla/tests/timerlat.t
+++ b/tools/tracing/rtla/tests/timerlat.t
@@ -166,6 +166,15 @@ else
 		"timerlat TOOL -T 2 --bpf-action $testdir/bpf/bpf_action_map.o" \
 		1 "BPF actions are not supported in tracefs-only mode"
 fi
+
+# Signal cleanup tests
+set_timeout_signal 10s TERM
+check "cleanup on SIGTERM" \
+	"timerlat top -q -c 0" 0 "sending signal TERM"
+set_timeout_signal 10s INT
+check "cleanup on SIGINT" \
+	"timerlat top -q -c 0" 0 "sending signal INT"
+set_timeout 2m
 done
 
 test_end
-- 
2.43.0


