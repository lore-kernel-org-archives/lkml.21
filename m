Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265894;
	b=wN2v18OrwRIkvFG1B75ywikNu/jo1/iroHT8jcO1bMyjmulLmnuliZd37lGeN0bFqmtT
	 K2T6DrirQdhU5YOn0/fyjDsbM3dZxkYf40+jvo8J9Zu3mY0dvyVB3d5bqiflS+EL8Ods8
	 fDi6vQYMU7y8ZPNdyEVpQIrKr87qenPXEC35IYbVwOas5UV9V/IAE+09orhVrfYhl6aNR
	 RUhX6fKcGCt1/3Tu307bQeqKKsd3vS/VIC36GmPtrBN1a41LxXI9wD18oQUofAGrt8TEO
	 967JjpTVdJHYnbqzhJvMP+a8UAQMwIH+kWQSswzMxlAf1Bu4+haG5PrXmWNSldYRw9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265894;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jLiBE0LOSg9cWpi0p3UefqvoYrgQL9CHkRN6S6B/Sm0=;
	b=UE+InS8tArzu/ybbIDrTIIN8brQp6NeZ6Og5nEQM2TRypahSZ2nxmWRMmS2AW2DrvaEu
	 39IyzBFfBC9sxGeHy0VVrLYCRr+8vNfn/FoeKpS/xiFFeqegbMqfCP8zLR5+ktCOQbeIn
	 mLENq7kXE3LTjPbWKrCiP+OV9rR2YhjmDtGTnfaT1Cnw6zxLxXred2QX9ePwwwMhkZ5F0
	 98f1Qdg/hDyWpJpbnJy7Tqfswy96EABy/zVQ2Wf/89NBSSkfpKBxmaT7CbHXSHqVJu7vd
	 mb0WjLBNwsYP9AaTCCB1v0eZmFso3kZG8b9O43P8BmJjy4bVvewdptDGSCQHxwERsnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Jfm8up3G;
	arc=none smtp.remote-ip=95.215.58.59
Received: from mta1.migadu.com (out-59.mta1.migadu.com [95.215.58.59])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94303606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:31:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94303606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Jfm8up3G
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=iyr4OyJTBGYoTMkYJEzX4oYMmPGD+nsubHovxqcsph8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797265891; v=1; x=1797870691;
 b=Jfm8up3GF5VPjUxVy3FFDZ0Ok8w32Nxz9ou2BV6aNPi09sUrbQatjipVjFkRLqsKMDRIQ/4b
 x0SVy3Vt+hwpcuc/iK9AZbhoygUCaVHnCiV4ZunWFLeyGkSNwBlrxor66kVdl2n3O4DmR8AOCln
 bvMcXR+kIFzn/MIrFFbj36KQ=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 4187eec80da994b8;
	Mon, 14 Dec 2026 16:31:31 +0000
X-Mizu-Trace-ID: 4187eec80da994b8
X-Migadu-Flow: FLOW_OUT
From: wen.yang@linux.dev
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: Nam Cao <namcao@linutronix.de>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wen Yang <wen.yang@linux.dev>
Subject: [PATCH v9 07/15] rv: Make da_monitor_reset_hook, sync_hook and EVENT_NONE_LBL overridable
Date: Tue, 15 Dec 2026 00:30:03 +0800
Message-Id: <6d5691c86907c76f7c44cb1e91b11ffd08ede58b.1797263673.git.wen.yang@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1797263673.git.wen.yang@linux.dev>
References: <cover.1797263673.git.wen.yang@linux.dev>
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

From: Wen Yang <wen.yang@linux.dev>

Wrap da_monitor_reset_hook, da_monitor_sync_hook, and EVENT_NONE_LBL with
ifndef guards so HA-based monitors can substitute their own implementations
before including this header.

Overrides of da_monitor_reset_hook must still call ha_monitor_reset_env()
or cancel outstanding timers to avoid timer UAF.

No behaviour change for monitors that do not override these macros.

Reviewed-by: Gabriele Monaco <gmonaco@redhat.com>
Signed-off-by: Wen Yang <wen.yang@linux.dev>
---
 include/rv/ha_monitor.h | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/include/rv/ha_monitor.h b/include/rv/ha_monitor.h
index 655c5df91350..785cfcb84a2a 100644
--- a/include/rv/ha_monitor.h
+++ b/include/rv/ha_monitor.h
@@ -37,8 +37,14 @@ static bool ha_monitor_handle_constraint(struct da_monitor *da_mon,
 					 da_id_type id);
 #define da_monitor_event_hook ha_monitor_handle_constraint
 #define da_monitor_init_hook ha_monitor_init_env
+
+/* Overrides must still call ha_monitor_reset_env() or cancel the timer. */
+#ifndef da_monitor_reset_hook
 #define da_monitor_reset_hook ha_monitor_reset_env
+#endif
+#ifndef da_monitor_sync_hook
 #define da_monitor_sync_hook() synchronize_rcu()
+#endif
 #define da_monitor_free_hook ha_monitor_free_env
 
 #if !defined(HA_SKIP_AUTO_CLEANUP) && RV_MON_TYPE == RV_MON_PER_TASK
@@ -77,7 +83,9 @@ _Static_assert(offsetof(struct ha_monitor, da_mon) == 0,
 #define ENV_INVALID_VALUE U64_MAX
 /* Error with no event occurs only on timeouts */
 #define EVENT_NONE EVENT_MAX
+#ifndef EVENT_NONE_LBL
 #define EVENT_NONE_LBL "none"
+#endif
 #define ENV_BUFFER_SIZE 64
 
 #ifdef CONFIG_RV_REACTORS
-- 
2.25.1

