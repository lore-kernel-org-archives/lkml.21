Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618010;
	b=lNFKoW+1xOo6jBin1+OdixL7fuJh47twsyrUk0yln4p67C9IgpKR8W9G5a+HiV5r0rTe
	 g8f41qSwfnBDMQCDNG+hg2PnhHVGvEce8h3v2/ONkPZhSpd5eBlD0MxDf49PW4CfzP55W
	 AOg5dczW/12/UH1RuWCYZ/lRgIcf9YWz2JtCZfP7+1UjtCvgUdDU3tCQuK43E1QtT6bXV
	 1kewbNuJMMCbw0m6JqiYRuy/r2eHbivu9l/TG5rJdjpBdDF9B0qX+4Sw33EDtbg9GVx8p
	 m0A7X8PS3EghC9lvFlDXn5STjJK3VIFiiJMZAloCIJAdjA27x99v7l5ymr2x62yKHLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=wV85z2RuXnYNsVAHZoym8wekscHsqpsjxCzxRfkB1N4=;
	b=1S8dZABQcmKlRzR/8/Oq+is7QBHm86nbvdR9Dfu7eGshuKgxh9dWBC8WQ3TO8fjS2xZ/
	 IXBRPZAkBCh/XGlyvLi/CqgvUah0y4oTCwWWWjlxTVstcbtCG0bp9Gse9CMO7L3bCwhwS
	 LE3YVROcQY/zz6AG+h3psTdvjuUaRLvKxBw+5Je5JzVDK9cVVWxcVUukmqL02RiSobRVf
	 /GTEWQyVvtmnsskBbtDkv+LtMkxBs17NQlgZ8N/hnu2FnnKoFzNK9xjIjX6E9gdA23UDN
	 9F0XqxA/iHmI1SIuUd3xk1AgJZMWR//4YZaGOhv+q2KlprDqJi/G/cYJzPJ4Sga6bsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EKrVuzqN;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747B3606A33C
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 747B3606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EKrVuzqN
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso4324725eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796618009; x=1797222809; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wV85z2RuXnYNsVAHZoym8wekscHsqpsjxCzxRfkB1N4=;
        b=EKrVuzqNR7nHIK3ZEbcpGM0mBMF7TDzQ+gPu2NGzXQkdvZXjX6951BW4OjUk6Ugen8
         TH71B8aRhXtnfPKgsmFTPsIWOrseiQsIvyZMUfHQdznIdzNtq6kZUGOQVJIJIt3enjWX
         jwMBrPHtFZ99+YbVTf/Q5e4kpCTUNCZSBGG075b/BEV3FGNc/ZwDiMGEfjvpsM236soR
         +wCZBMgeAAFe3zkRayzX2ddvUXDkq0VALf6EIvUtO7jigX0Dsy9qnrXeSGoHm2SpcFbI
         exg+4vZ5UnPKtRw9erw5gn4MyDP6yU5bdmlMC0xT+2/4CByFL1GoPRp3zRmaRC+sM4Ng
         hdUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618009; x=1797222809;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wV85z2RuXnYNsVAHZoym8wekscHsqpsjxCzxRfkB1N4=;
        b=o6UAkEGZQaBLOTeIelJK8x68rziqrlGuVsoyqN/py9vsjSNseO+Zjph7yDWNN1GsQt
         RRaqSkJoFDfZBJ9tTywceTo9XoUYt1GOe6tZaa6JT1uQAOMta3QzMP31ES5mKDxUcHG/
         hdHjpqid3MpHsVjxULelLZoxiobgEf2KVMdsKCw7t/QtgIbqDP8BbtJ8uuTORcmPMixi
         iSzgwvjLB1y8rsOluNJTRIdnRvhwzJfp42Ak44PoxJwve+3O8did8OmZK4sJM3TWpQNs
         t5C4b5MximiU9YPBa2EcEYa0+XWYRmciBlVLa8949ZiDZ30oBfpQYn/tk6rn30co1fxp
         FmDw==
X-Forwarded-Encrypted: i=1; AL+hErECzHOxV1tWf5oeESPHrmAxb70eNnEmc4zcf9oy0bfZ12y1RiMtBhsYXlf529sIyiL4bdQdmf4ce5BJreU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgjBsL04BlFKPC85htBrYWs23hDZpUbnJsErtdS72Grcjg0FDX
	9hnFF+SDzZvst3rKedYHel2hVs7pZGqSGYJJmTtoC+mfClxKB1J0rNzgcL46x9dcwMhyQ4FSudm
	AorzmliEitQ==
X-Received: from dyvt7.prod.google.com ([2002:a05:7301:d807:b0:386:c50a:cdf0])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:802:b0:386:b745:ac60
 with SMTP id 5a478bee46e88-3875218d975mr10979518eec.18.1796618009296; Sun, 06
 Dec 2026 20:33:29 -0800 (PST)
Date: Sun,  6 Dec 2026 20:32:47 -0800
In-Reply-To: <20261207043316.1158103-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207043316.1158103-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207043316.1158103-5-irogers@google.com>
Subject: [PATCH v4 04/32] perf metricgroup: Don't prefer tool events for
 displaying a metric
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>, 
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

pick_display_evsel() selects the event of a metric that perf stat shows
the metric alongside, preferring an event that isn't a tool event, such
as duration_time, and that is used by the fewest metrics. A tool event
used by fewer metrics replaced a non-tool event, so whether the metric
was displayed with a tool event depended on the order of the metric's
events. For example, CPUs_utilized could be shown alongside the
duration_time tool event rather than cpu-clock, and cpu-clock not shown.

Only compare the number of uses of events that are both, or both not,
tool events.

Fixes: c8035a496141 ("perf metricgroup: Add care to picking the evsel for displaying a metric")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/util/metricgroup.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/tools/perf/util/metricgroup.c b/tools/perf/util/metricgroup.c
index 489f13b34361..c41cbc20b2e4 100644
--- a/tools/perf/util/metricgroup.c
+++ b/tools/perf/util/metricgroup.c
@@ -1395,8 +1395,10 @@ static struct evsel *pick_display_evsel(struct list_head *metric_list,
 		struct evsel *candidate = metric_events[i];
 		size_t candidate_uses = count_uses(metric_list, candidate);
 
-		if ((selected_is_tool && !evsel__is_tool(candidate)) ||
-		    (candidate_uses < selected_uses)) {
+		bool candidate_is_tool = evsel__is_tool(candidate);
+
+		if ((selected_is_tool && !candidate_is_tool) ||
+		    (selected_is_tool == candidate_is_tool && candidate_uses < selected_uses)) {
 			selected = candidate;
 			selected_uses = candidate_uses;
 			selected_is_tool = evsel__is_tool(selected);
-- 
2.56.1.915.g69d5ec7298-goog

