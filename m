Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067586;
	b=gPdLFzgOmT49imE/LYFmiYnhOoDbtqcg1O4LwChrrmOG6cqojrSjm1TJh3PS8Bkqh3pF
	 s03DfHo0klTKFzkKmADO2Ufq76TxbtsNay5wjzS7JMtpYXhQm2i2XxEP7+wD4/D2XU0LP
	 cr1KBT+RWlsW6DYyxSEaauJFMcpDBCXvbL0QMY76l3u0F933L62Obud03li2/D4YU8CZY
	 Rzc696R5deWDUmfuanre63jJ/daMBQZr3IsVB5fgjeVFGPWFVGZseA/4wZ0Eckr3i3pCE
	 hMiojlX+FBefp+v42xSbY6KoIIsk1pHXJKzZb3JFYa8dqTMdpHP0auCFvYJNEI++Fkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067586;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xs7vPYxIkvE8ETg5qmgZuVkAsVlzoKFT8T6g0IVvvy4=;
	b=nuPy//QyYrR7ZNYwsggfumJwnh0gp6TwWL9CzSBebkw6r2HU0bZ+7m296aEClbldDqCN
	 mx0PMnaU2rTG2Hfum9zggoLXpf4Ykb7b9GpsZcVg5fIfVSoAqAX8YbFKBxKlelkSvFGAq
	 a9ies9zeXoRa/j1KJEkjTgHC6IGQxGNDXA41MMrqGlzytZmoCIty8+jncuyZ+ZE3PlMkD
	 mquzzY8f+uy+SUL/AnnMN0V9Lo1QVxXqUSKj08H/BVMpiRJY9T5vTPofDSVeds2hWWv4c
	 1D4em0zbZKuUdJExcP6FgpJkyYJJ/D3qFnSiyb9fITF42hyhZZ+1Rs1ZeFUx2Pou6Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=DVzFuvHa;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=SppYMuH6;
	arc=none smtp.remote-ip=125.209.209.76
Received: from cvsmtppost105.wmail.worksmobile.com (cvsmtppost105.wmail.worksmobile.com [125.209.209.76])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4A2606A329
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:26:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4A2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=DVzFuvHa;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=SppYMuH6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1797067584;
	bh=5fkJfSL/WvljFM0qMxxzY6YfUbtxSQiE3olSZVag/zU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=DVzFuvHalRqApR08tN6r59HdPq6847QN/TVTLvRKnUxEiXJ1GsjdU8Zc5OCp22x6F
	 Uv+FT8Neqn5VK0dfSzo92CjH0nYenNBqFHTWgQCH/AYHeTST0EVVNsNalg9aUacFav
	 PvuL0sKmXo6j8ffSY4R55EiAToVcjqT3/enSKn9VFpKOvpWm4OIFItsB1H2Er8iujW
	 MO3gHjLp8o+r2S+NPRUWTHpBeXf16/xgAP8WyxyqwvhMNb1ZmaMrA4b6Ve9BnKt39J
	 +eNl6Les0utx5GlK7p+Lpyfj9xAdC26V7K50GMMgcHqg6SrZMkUGH4RhgZ+TUefsIN
	 MOtK6IhKHHUgw==
Received: from kr1-hmac-real-0 ([10.174.201.129])
  by cvsmtppost105.wmail.worksmobile.com with ESMTP id S5l2XwdfQ0GePTwVqJ3UXw
  for <linux-kernel@vger.kernel.org>;
  Sat, 12 Dec 2026 09:26:24 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1797067584; bh=5fkJfSL/WvljFM0qMxxzY6YfUbtxSQiE3olSZVag/zU=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=SppYMuH6ZeXybfegbMn9fu2eQCZYTQoo2Ys1jbP1pdi+PGgl2JY4ilvz1S6UbKoF9
	 NPDex8QRYUMesB0ziCLiDD+ZaRxlfbsG0Wt21MFcHA985M5CXcE2BPENYPZR574+Vm
	 5YH6Am5Bp53gpF7UviZNuLqERtGJrKlI9kbWXodh1oUt6k4HOtEVV/5iZloxFg1Ngt
	 HHeYvKMJoxthy4cC99IGrCpoU6ta63vdJevJ/4lHf+7uCqCAvm5G1500z3psrKsPdu
	 bJj6OTbPY50IYUn0FbJuLEpUyNtGRaVDJpdWv36pu+tAFZVaLG3SvYKPqzhT9/zRIp
	 CECpUFkbGM5/g==
X-Session-ID: MInA91dEQz+08LY4jlhqrw
X-Works-Send-Opt: wqnXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAumjAuraAvqKAU/FokYjHmm
X-Works-Smtp-Source: sqbqKAblFqJZ+HmqaAu9+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id MInA91dEQz+08LY4jlhqrw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Sat, 12 Dec 2026 09:26:23 -0000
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
Subject: [PATCH v4 2/5] tracing: Balance the soft enable when an enable_event trigger fails
Date: Sat, 12 Dec 2026 18:26:18 +0900
Message-ID: <08869ec8f373335180ef34cf3f825fb03c33ccee.1797036808.git.kyuwon.cho@skku.edu>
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

event_enable_trigger_parse() soft enables the event that an
enable_event or disable_event trigger controls before it registers the
trigger. When that soft enable fails, it returns without the matching
disable, although the failed call took a soft mode reference on the
event.

With that reference left set, a later soft enable of the event returns
success without registering its tracepoint, and disabling the event no
longer unregisters the tracepoint once it was enabled directly, which
leaves the callback registered after the event file is freed.

Undo the failed soft enable as the error path after a failed trigger
registration already does.

Fixes: 7862ad1846e9 ("tracing: Add 'enable_event' and 'disable_event' event trigger commands")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
 kernel/trace/trace_events_trigger.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/kernel/trace/trace_events_trigger.c b/kernel/trace/trace_events_trigger.c
index cc4266cd4249..c2d2f0b91303 100644
--- a/kernel/trace/trace_events_trigger.c
+++ b/kernel/trace/trace_events_trigger.c
@@ -1837,7 +1837,7 @@ int event_enable_trigger_parse(struct event_command *cmd_ops,
 
 	ret = trace_event_enable_disable(event_enable_file, 1, 1);
 	if (ret < 0)
-		goto out_put;
+		goto out_disable;
 
 	ret = event_trigger_register(cmd_ops, file, glob, trigger_data);
 	if (ret)
@@ -1852,7 +1852,6 @@ int event_enable_trigger_parse(struct event_command *cmd_ops,
 	return ret;
  out_disable:
 	trace_event_enable_disable(event_enable_file, 0, 1);
- out_put:
 	trace_event_put_ref(event_enable_file->event_call);
  out_free:
 	event_trigger_reset_filter(cmd_ops, trigger_data);
-- 
2.43.0

