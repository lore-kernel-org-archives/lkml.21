Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356962;
	b=t4shXY+rMgbugc+Hg+2RyB9orQ3/MtwEwCMyCXlGaoyWeIP6XJsb+bIQ/Gmjv/kz8IiR
	 VTL1MaKntXreoEvVkvt9J+46Aor+T3qc6b9k3SL8pfXtlKKp8itEouOHtrGOXpE9zHNgS
	 IVa7MDYI+NNfWlFe/64bHunCC1Q5Dzy3R/2Y0T5C3gU5c82Sh2NUX+IB4A06xTkRtIl3W
	 pweYQDWuhN7t6XelfEEdzs4mFfhPlhRdjtHHLDoa0Up2SoEupg5c186tdgQ70D4batIMa
	 CTi1FECTxTDvK/QfuSWVOhIXWDd2NDxEK1B92kJ2VR/dWmfh2x35Id+NLnwrB0D9vAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NRUe+DfY+Kpzz+7G2G/ew7M5W2xS1PkeLlx2MJzUAvk=;
	b=WYovvMDDB5SE+5HigtIdwVPgapVlMpNng7HNoTdvEGtKLHp6yrkfAYwbE5vrFKuNPdWs
	 HvuWh4IKsr9Y1PCLUKyYTGb2pzCKJ7AeshuFAJLQfxIROS1ZTM9Z68O5bMGSWDPqP2BsR
	 f0ammu7s0rvtOrQm+drInipud05WxNaB+ekXFYx2N+hmkRW31Pmf7llC5bh+DBhLUsTmn
	 vszkQylDgJ0qndXx9NbyVbK2ffd03FOGq5A8M7ezWPdMqDz6lmmsAx9M8qiVPsd3a+KHt
	 K9CEWEWPgvzXmuQHBecx51lPW8ni0QKILP/HRjQtnShFmP6Ln+IqinkHwUe8ncdmvhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zcnPiqGP;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8442C606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8442C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zcnPiqGP
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so278661f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 20:02:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356961; x=1796961761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NRUe+DfY+Kpzz+7G2G/ew7M5W2xS1PkeLlx2MJzUAvk=;
        b=zcnPiqGP0mjQhAO+/HJ7KwEAOmJpVaGJmrxNTZ+ztdMnloMT0zlR3XZ/QbvN3A7PKS
         6FyS2ytxjt6Wx6QSbRE3n4suyD5TM3VI94MY3rfRn0JFWSkSB+JERpbjSddBDtKARgT/
         APE2Oacjrn2Wq3VUHq5Kx9iHBhoqlHQQZ2QAfl3qb3x/t+0KMN8OSVjRiPFFJ2IM0VhY
         1/FIYDPz4y/CB+5JJOfLMjDsO99qHxAYHcseqvVbDyjw5k3WuLbEe8fkturOfKFGttOS
         A8jEW7uxymmzx1X2NMhxVkITfOnmW3MZaVsdRg6RpZI8gPy605wWHGWjjSMSS6Ief4QX
         2QFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356961; x=1796961761;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NRUe+DfY+Kpzz+7G2G/ew7M5W2xS1PkeLlx2MJzUAvk=;
        b=aY/Ojc1eBTXebnN7dcNfvXL2r+9jB57MoNpup0om/WrPiV+ZRe/44W1zo8ZNjT56fS
         4OtvpfUEOR8G5yLfIWdXuz7xLM89Ydau9UKLPamCe1iH8fciuNN0jWs/aCU9zctTdJcQ
         QYU7XOXMdMM0nkc2VwL85dmOFP8eLAJth/fSKv1xx84lctL89oFq7JLyHSlzG1TUkOu2
         h/2vXs82MoXbP+LekrjvX2tZk9yUM9+lrLFfF6ncQbInDmcGyTUW8kiqFnWPBbF/bp1o
         y3PA+EnjOWrG7/NSE2VguOvZuaPMr2UqdJale64vv5rVsJoj6DHByv6QdQYIv+ducbBC
         vFRw==
X-Forwarded-Encrypted: i=1; AL+hErF1fcrx6O9LhItE3N98PxG1w63/rD4RAy8o+OsoXZ33xnJ4ch2apEvGrc4zJr6jNOU9gcJwt+/c8SOSW8E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rQTZOK8Ngqt8bV4XHFoSq1GUAkARjjAuKrm4Ammm17bm61J1F
	Rz5dEVmL7XSIzD5GE7sNWIMNz6M1SYQ2fSkdh25dTFgFvgLe5jFHMiSB
X-Gm-Gg: AZFdTZcIq6g9hOFL+Uwh3bzXg6iHo1xJH4SZm+j2U2MIkclfqIntmHJw/wFh1eqi3om
	/xv87n4qvvAhc3HdLAHBvNHi4/DTr2ILDvZe7B1JQ4gx5KLvaG7nfAAIEvxVfmFj/lMpFc4DufB
	JLrt2tZ5RX3CRrYXvTmiEEHpmZqfYYH/2BPz1k1UTglFQMnGKdpbMW9TZD7bIQ99+Cy2fRPWBW9
	8k0Tfji4BW9xTnQkPJxW4oh1dMmM0Jw2UWVFkFSqpFCdYQsZ2YGDq+j2ndQCAXLP6W2oLANgENI
	X9WAl37eS9nqE9/DFzAUEolpC5ogY9iGjjyrZmgiiAfx5tIYTO4xUlJtmb4AFzxWhxDp4CdgBqV
	F92IWKcPxRvlP7qpFBVyiaUMUxIsLcNpX1gumY4mWVy2PWoYUwFVtft3oprAx/PPj1ItpgHHo3G
	Nrs4tvT6HBlWgSWVsuIQXLoteV+2pta5ZGVTlVjL6X7vQaMkGeT77ZiuAUD+/9i1wCEt7ogyOg+
	DEWfkxSaVHL9jr/Nrysc0HnVdCD3r3NVFvmLWATbCGdNseCv1jJVRIJevpll9JilX+45716OlCH
	/bZUvyR9d6wlVcU9gfDCdQGbenFhUdSaf7LFjjFqT6LYUAq+Re9we58yyc9C5l9t1FaHWDawtiB
	YFf96enylpiXDZg==
X-Received: by 2002:a05:6000:240f:b0:4a8:2fb7:e610 with SMTP id ffacd0b85a97d-4d1e2360259mr1436445f8f.2.1796356960727;
        Thu, 03 Dec 2026 20:02:40 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435dbccsm2943192f8f.47.2026.12.03.20.02.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 20:02:39 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] tracing/filters: Fix MATCH_END_ONLY on dynamic char arrays
Date: Fri,  4 Dec 2026 04:02:38 +0000
Message-ID: <20261204040238.5221-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

regex_match_end() assumes the length counts a trailing NUL, which is
wrong for a __dynamic_array() of char. On xfs_lookup,
'name ~ "*.txt"' misses "foo.txt" and matches "a.txtz".

Replace it with regex_match_end_str(), which uses strnlen(), for all
MATCH_END_ONLY filters and give that the regex_match_end() name.
Rename regex_match_end_dynstr() to regex_match_end_dyn() to match.
The char pointer path passes strlen() + 1, so it is unaffected.

Fixes: a3291c14ecf0 ("tracing/filters: Fix MATCH_END_ONLY filter matching")
Suggested-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: David Carlier <devnexen@gmail.com>
---
Changes in v3:
- Rename regex_match_end_str() to regex_match_end() and
  regex_match_end_dynstr() to regex_match_end_dyn() (Steven)
- v2: https://lore.kernel.org/linux-trace-kernel/20261203145822.591395-1-devnexen@gmail.com/

Changes in v2:
- Remove regex_match_end() and use regex_match_end_str() for all
  MATCH_END_ONLY filters (Steven)
- v1: https://lore.kernel.org/linux-trace-kernel/20261126215228.1205862-1-devnexen@gmail.com/

 kernel/trace/trace_events_filter.c | 24 ++++--------------------
 1 file changed, 4 insertions(+), 20 deletions(-)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 42a57cb57ff9..c38477a4bc51 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1083,16 +1083,6 @@ static int regex_match_middle(char *str, struct regex *r, int len)
 }
 
 static int regex_match_end(char *str, struct regex *r, int len)
-{
-	int strlen = len - 1;
-
-	if (strlen >= r->len &&
-	    memcmp(str + strlen - r->len, r->pattern, r->len) == 0)
-		return 1;
-	return 0;
-}
-
-static int regex_match_end_str(char *str, struct regex *r, int len)
 {
 	int slen;
 
@@ -1106,7 +1096,7 @@ static int regex_match_end_str(char *str, struct regex *r, int len)
 	return 0;
 }
 
-static int regex_match_end_dynstr(char *str, struct regex *r, int len)
+static int regex_match_end_dyn(char *str, struct regex *r, int len)
 {
 	int slen = strlen(str);
 
@@ -2061,18 +2051,12 @@ static int parse_pred(const char *str, void *data,
 
 		if (field->filter_type == FILTER_COMM) {
 			pred->fn_num = FILTER_PRED_FN_COMM;
-			if (pred->regex->match == regex_match_end)
-				pred->regex->match = regex_match_end_str;
-
 		} else if (field->filter_type == FILTER_STATIC_STRING) {
 			pred->fn_num = FILTER_PRED_FN_STRING;
 			pred->regex->field_len = field->size;
-			if (pred->regex->match == regex_match_end) {
-				if (!field->size)
-					pred->regex->match = regex_match_end_dynstr;
-				else
-					pred->regex->match = regex_match_end_str;
-			}
+			if (pred->regex->match == regex_match_end &&
+			    !field->size)
+				pred->regex->match = regex_match_end_dyn;
 
 		} else if (field->filter_type == FILTER_DYN_STRING) {
 			pred->fn_num = FILTER_PRED_FN_STRLOC;

base-commit: 52cb4f95588e12edff0420886fe32d5e2f7f2649
-- 
2.55.0

