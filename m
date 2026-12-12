Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067588;
	b=vRwzULDfSdmR+ANdWiEOQu3dppDSLuzBsgi1oeaUaw7qO8CY2ezD+7JU4NTUGpK1RR/6
	 3/JHqJFzGvdBEzAVlqnqBo11PapkgWTcfW/WjHkcYXUQPwj4TYc+go2z5sfzsG4mgpzYF
	 KatOVlnl8aFJBl+nlJEYl733CzF6R8b5EW/wmFny2rQE9Ttdj9BckGq9QmPaTCoIlPMf2
	 nixGOjRbbvJ7TOOjIGksZfhBZQUtICHap4kBrGpiq5gGQa243BkFHQh2+Q9duFlknSzi0
	 3HpiupLr/NIwdGEpssz5N0oMrh2jwovsJzhcgLCCucmrOW3zynB4wCB40CgSnHySOAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067588;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+8/HrzT5wteMLSmF08j3lIYTa3pYU7Rk66n0+e4UPNE=;
	b=rW75Z8Z/LtUuqMRXMHE8gAA7j44WKfJi2NP6KhGRdifTynWAKJiCW7qCNgso25Cj++7k
	 EjlIwOpJk+Hh74+VTBkJmovNOIfFq9UNLvAK2W0gtpAkOBuZ3610/P1Uhc1YOB4TeG2ZI
	 gyV92+vY94BrpZToZo1pBxstpoAxdtxaCydFzqZQgSIiHPEg2dau/gaYLDLXtEVzqaIy9
	 cpufRgFoWLCXGHiaB8T3LW/JJKrtTm8DrWhP2XC08fk7Lj8FJio6ix+9VrRQRbVqVQetQ
	 d1pQzi4brOVxdq0YJE0SVhKRz8UfP8lRN34qNNZwYK+v2DcXWYBx0eIohiq7CU+RBIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=sXHjESGV;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=mW2TVK4Z;
	arc=none smtp.remote-ip=125.209.209.74
Received: from cvsmtppost106.wmail.worksmobile.com (cvsmtppost106.wmail.worksmobile.com [125.209.209.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727B6606A690
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 727B6606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=sXHjESGV;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=mW2TVK4Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797067585;
	bh=Cph+9WoczesOtuSmxU+uPY9vwcIKn5AOqI4JgcDWZgo=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=sXHjESGVvNnQr1suAZxuOx7PppumgqtKKLZLKPHzUVNCQYAgxl8kodjv8mYyerB60
	 K0GsQyyc/X6iyDc93KTUR1kOMe5ksdV2YsH/T8pf331w999fJepfQ6g5naJGP3kziB
	 OKYkmOeRGlt7af/ZN8rbYRE3LftKz+koWm4q5WMWO+tdfi6/jCOcX8Mh+XSsmm+doB
	 aEEwVIF28s871Y4mkDcgOMBpapARnk9tmy1kUrbgHnHDCPu/mrHgMQ4eawR1X4hhsT
	 enLG/K1/E/NpwDncjcDLQNgvyp9WuuAdYbU3riHIFyEK2f8k1frryGjN5q3hs7wWh2
	 FGsGjlHFvJfFg==
Received: from kr1-hmac-real-1 ([10.174.201.129])
  by cvsmtppost106.wmail.worksmobile.com with ESMTP id HPy8Drs-S36IM31KPKNF4A
  for <linux-kernel@vger.kernel.org>;
  Sat, 12 Dec 2026 09:26:25 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797067585; bh=Cph+9WoczesOtuSmxU+uPY9vwcIKn5AOqI4JgcDWZgo=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=mW2TVK4ZhGqd1CKdAbJERrf5eFsk/mtIWhRulKpeP4CL9toODikUhhOhJqR2sKA1J
	 lLPeIjmdOecANnIYBBLN0wDenO0qCJpKzv2PbmFLzcq+uaM+QH5zxAfKq1chVFDUVM
	 c08RuJJdMRmUDzTaqpMjbJ4VcIkxwQP1Ep6ijMszhl9LiLQXiMYFYgqa9QJ9n8YHYO
	 6WRyxmlXRJtd8ZMGAd706Y+irh+kQ9gD20Jix7b8GuDseCah60I5yLz1+eQV2/PBFR
	 3cKmYay0XsLj4wgNENW2+b7v2Aqkj9YMZ72mqc6RMovNxEp0bG0ujFcaFS/eekmtc6
	 NBqrZtFhB51BA==
X-Session-ID: QqEqbiKYRo2KwJfjjitJCw
X-Works-Send-Opt: wqnXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAumjAuraAvqKAU/FokYjHmm
X-Works-Smtp-Source: sqYqKAblFqJZ+Hm9aAu9+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id QqEqbiKYRo2KwJfjjitJCw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 12 Dec 2026 09:26:25 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Tom Zanussi <zanussi@kernel.org>,
	Tom Zanussi <tom.zanussi@linux.intel.com>,
	Li Zefan <lizf@cn.fujitsu.com>,
	Joel Fernandes <joelaf@google.com>,
	"Tzvetomir Stoyanov (VMware)" <tz.stoyanov@gmail.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v4 5/5] tracing/eprobe: Return the error when the target event cannot be enabled
Date: Sat, 12 Dec 2026 18:26:21 +0900
Message-ID: <6eb8d06f786ea9f1b09debba9f4bf024d316a149.1797036808.git.kyuwon.cho@skku.edu>
In-Reply-To: <cover.1797036808.git.kyuwon.cho@skku.edu>
References: <cover.1797036808.git.kyuwon.cho@skku.edu>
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

enable_eprobe() ignores the result of
trace_event_trigger_enable_disable(). When the event that the eprobe
attaches to cannot be enabled, the eprobe is reported as enabled
although it can never fire, and the trigger mode and soft mode
references taken by the failed call stay on the target event until the
eprobe is disabled. Meanwhile, a later trigger or soft enable of the
target event returns success without registering its tracepoint.

Undo the failed enable with disable_eprobe() and return the error, so
that enable_trace_eprobe() rolls back the eprobe.

Fixes: 7491e2c44278 ("tracing: Add a probe that attaches to trace events")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 kernel/trace/trace_eprobe.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace_eprobe.c b/kernel/trace/trace_eprobe.c
index d1477ff5b128..28774a0c5daf 100644
--- a/kernel/trace/trace_eprobe.c
+++ b/kernel/trace/trace_eprobe.c
@@ -575,12 +575,15 @@ new_eprobe_trigger(struct trace_eprobe *ep, struct trace_event_file *file)
 	return ERR_PTR(ret);
 }
 
+static int disable_eprobe(struct trace_eprobe *ep, struct trace_array *tr);
+
 static int enable_eprobe(struct trace_eprobe *ep,
 			 struct trace_event_file *eprobe_file)
 {
 	struct event_trigger_data *trigger;
 	struct trace_event_file *file;
 	struct trace_array *tr = eprobe_file->tr;
+	int ret;
 
 	file = find_event_file(tr, ep->event_system, ep->event_name);
 	if (!file)
@@ -591,7 +594,11 @@ static int enable_eprobe(struct trace_eprobe *ep,
 
 	list_add_tail_rcu(&trigger->list, &file->triggers);
 
-	trace_event_trigger_enable_disable(file, 1);
+	ret = trace_event_trigger_enable_disable(file, 1);
+	if (ret) {
+		disable_eprobe(ep, tr);
+		return ret;
+	}
 	update_cond_flag(file);
 
 	return 0;
-- 
2.43.0

