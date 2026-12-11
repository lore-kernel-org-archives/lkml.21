Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957523;
	b=tdjntWOMf8z36YzI2EZLz6PVWSxfF2l/KshZncusluiWY5KtRIhriKiSHJIWqRF+2CD/
	 1sbv0nwlrgn3lgDaULdhfmJcmM3DabKwXNDeskbCz9yTl1QeyP4UtBGc8UEwvZV3IuYeb
	 UzQMtjSrsIuwo8wmrBkss6uxHr5tWWFJF7I99Yx70gxX7b5/tpndctvOT6WADLbc2Ax/d
	 GfCKXBcnQ+64+yBDiVrBYOuiwqPmq6Lev1bQYgV87VIkThxNKtDQ22fuKVUptqu98oaXu
	 ZcgbdJjSb3X9BqAWJpTCvzdwXr7flUU+NriHF0hucofv7BA492AQDxsSHHwWONWNkeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957523;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=KMwzby3U6qHKrCCeMm+mAy6xUoY9A/wBvHClTSvVyvM=;
	b=L77bZ5ogIHq2qg/+luAD8HhWV6qHYMA6HORK5/U6dV34dYBfdrTOhzKTifgBSChgY6Cv
	 IewFI6y7s1UJCwgfYx5ZACGJ6zkIcvDlc0HY+kUBtDYFF/e4tzkTwEDlvnYpFRqOJO4EI
	 luQ7VRWwfg4NhcSdFQO9hOu+JjGGgC3ZVJjDxpoJefIinfSVOJJsF7hh4OsFpHsmxRjts
	 uRrcgrwYKkLkoJe7i9I6gvj13gJnZaqEvSDs74JibIc9ryXBP+spp2EgfWixfUku0WeEw
	 2B8hyGAB1mf0U3nmz8QlLrHEGdeYvUaeTtnOOE9S/2e44s9PKA/BMnxFVs/6eftRSDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AehrQ8rg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61DF3606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AehrQ8rg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A6741F00A07;
	Fri, 11 Dec 2026 02:52:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796957523;
	bh=KMwzby3U6qHKrCCeMm+mAy6xUoY9A/wBvHClTSvVyvM=;
	h=Date:From:To:Cc:Subject:References;
	b=AehrQ8rgNa9VEXiLi5r/R4XGOAHDLfbRMBDRfiy8ZPPvQic/1AA6KHKaD4Hhn6NyY
	 XDK6PtCkAcomVT03xmX3aTa37UOoFEiXaPgDZfx5Z4CaF/mznsXLbNeJ5HtAgDK5Za
	 Qi3iCkQD9sdI4QLmm8PeUalFP3uhIB3xd+DG1hkYgrakqFVsLdAgDG5NIlpoMt93M3
	 zbtL2xwcDFm/RyOkb0yo2+Fp/9DMDRsaf5MdyCbWbA2ar67UE3VZzvkaumKT+oOUxL
	 1nDrjetDlH3f/yMP4vWY9SVUnaaYYxWiFJXcp/ORSwinNyzf2B8WJSQ9cKB/TDIHXp
	 /xhcv0Upwmqsg==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xbqjq-000000051WF-2EY3;
	Thu, 10 Dec 2026 21:52:02 -0500
Message-ID: <20261211025202.344168031@kernel.org>
User-Agent: quilt/0.69
Date: Thu, 10 Dec 2026 21:51:16 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 kernel test robot <lkp@intel.com>,
 Vincent Donnefort <vdonnefort@google.com>
Subject: [for-linus][PATCH 2/2] tracing: Mark TRACE_SYSTEM_STRING as __maybe_unused
References: <20261211025114.762063602@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8

From: Vincent Donnefort <vdonnefort@google.com>

TRACE_MAKE_SYSTEM_STR() defines TRACE_SYSTEM_STRING[] whenever
<trace/define_trace.h> includes <trace/trace_events.h>, but only
DECLARE_EVENT_CLASS(), TRACE_DEFINE_ENUM(), and TRACE_DEFINE_SIZEOF()
reference it. Headers with only DECLARE_TRACE() leave it unreferenced
and trigger "defined but not used". Mark TRACE_SYSTEM_STRING[]
__maybe_unused.

Link: https://patch.msgid.link/20261210180542.276431-3-vdonnefort@google.com
Fixes: acd388fd3af3 ("tracing: Give system name a pointer")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261209140231.8CZpEHiw-lkp@intel.com/
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 include/trace/stages/init.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/trace/stages/init.h b/include/trace/stages/init.h
index 000bcfc8dd2e..13176d7c1954 100644
--- a/include/trace/stages/init.h
+++ b/include/trace/stages/init.h
@@ -4,8 +4,8 @@
 
 #define TRACE_SYSTEM_STRING __app(TRACE_SYSTEM_VAR,__trace_system_name)
 
-#define TRACE_MAKE_SYSTEM_STR()				\
-	static const char TRACE_SYSTEM_STRING[] =	\
+#define TRACE_MAKE_SYSTEM_STR()					\
+	static const char __maybe_unused TRACE_SYSTEM_STRING[] = \
 		__stringify(TRACE_SYSTEM)
 
 TRACE_MAKE_SYSTEM_STR();
-- 
2.53.0
