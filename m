Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000021;
	b=vuLElGfsDYI56UmBwWIe/NM3rvrvvjTPmWdoCYd4tHdKTGNbzO5HBNmZGnt7x9mxqD16
	 KRMUT11Mxq3aOLoBoUAkwO+OFtTUP34dQLmGhpIFuzhjF2EVKPPa3u//TqRY/HuN2wBf9
	 TkkaC7TjV7olZHOl15Sso1OUhnPY6Z4+6m40E6c5d+Xj3WfEQj/UseOxmdBtaxDBtshYC
	 2J/1APSUp7YGS4vmh8eh4V2hwCPLyoW9fl8cSvrYJtB5wkie+frsizwe2Yqlzq+guQIak
	 AefRMM0LeShq5eYyGBJ0I3V153MYBSXkPGjaP767LGTolC6HunysJ+vtrMMDB+owgXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3AlRFsL0hw7bnRjRySOVdz+r8VSTsrjMjJ5VhhJw9Qo=;
	b=zYs2wLAj0uxY/Do7LX3Zb26uMG5Pwtpt72pIJp0JQbcJcpiZzbJV5lw6J6CcbgfVvrQ1
	 1UJW+E0FPDkUXXODMZUdyB4UDMOM/BvWDo6xfOGezXOdYS036YpgAI8n1a7qgWbVywsTu
	 mblrl5dQQUimNUhyJB5clkoC3hrKk6nJRxt6P/wQeVFPuHi73J8XD2XbV1sPby/neygIc
	 G1xGRI647oM1f4RFhY1dIA6BwV8mHbpkvQxYSkXGuYmmwaZNGyKSHi++TPjLHHniojLhh
	 oS4WEYGlN8njxT0BBd5bQTR6ioBlOX+2b67VHNMuNuJlOFzAXbXDOT0m1Ooct8S/Ymw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4dhxcw5;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF9A3606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF9A3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4dhxcw5
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so125599435e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 16:53:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796000019; x=1796604819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3AlRFsL0hw7bnRjRySOVdz+r8VSTsrjMjJ5VhhJw9Qo=;
        b=v4dhxcw56EsUi0SfcfdtDfFp2yL5l3QWtCSvOnFJrLsh5OM8hzLqMfYv/CgaTgnM6e
         gB+zPFZjDDySCxVahPrIxTjC2JoKL0CArU7PgXUnNvF39eIIZ0/mlJlgTuoXDf4GnSX3
         EPFDom0e8lyZcJ0anu9hzUdU5LaZEZKox/SJ7Be2Jn4+2ByVn3OJ/dYXGm5j9LE8mr+q
         //oz3EnyxqNCu+FirmBkcKRPPN4DSc/wBUPgPhwDMDohi1LBrncsaoPq3HBdLxvyhqRD
         1jqXUJZAsYXk/0RRf3ZXQafGq2V0Gk6flw4+bf45KRlgchf4q8ws3EV+uWWS9bkL3G4s
         SCNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796000019; x=1796604819;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3AlRFsL0hw7bnRjRySOVdz+r8VSTsrjMjJ5VhhJw9Qo=;
        b=2n5Vv3eeZZBttdA2yWA+9ZabRG0KFfmEBIs9gRJTxZu+q/SpfwJmY3XrK8PNTGJCxP
         4FwqyXGeGZZRC0G5x4NhH8y5yukWRbszprFH7dg7915f6G0HtmzBzu3oD6607jFjG3Jl
         3F2mACvtyGuFmOzgeC/3kpWARFvkJJwcBjwutIvjvsb7jz9911AagGF47ZZYimTvlZdo
         oEcm+VFOCp6aDUaJbzlJKikabHGFjm+UNQb27OcMzxNfhbB4lK286SfSmfEZb9cN0qSc
         NjbWlcQb8v4HIHHWkhFhDPPvNbJ8GFUpW+tU+QoZ6aZBGMGDyr7TUhCaVniIe21kccZX
         fL/w==
X-Forwarded-Encrypted: i=1; AL+hErGbouGCgEA/ZlAUzDAtBOMrT8YADw/wE9D48uqoP+nNSkEzXtoD2C9PQ2TjdWu7GzhCboIMZ5OENnDU3s8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9y5pOcUbnZw1yG7bOvS1Do0uxNrVpEExXgi7bRnhoYnWetOLWW
	NqfpQRJWgoWlm6pZHAkQbWalGhlgiT1VLCcXqkR4kG8l/eV82zb+UHwVjuk6wQ==
X-Gm-Gg: AZFdTZeTlUdVK8VkYJ+QOLcd5URhkhsLNRVa8opRBeNn5YWHHx1sFtxHlzeXXQE2OHy
	U7p39LnIYmSJsYq+VzJ2J6MkeydzFFfCR3MQ/wZ1lX+HF1tG+p01pYGoXa55CLjnwWDLWBSePoT
	IVMkAdKwgwqPwq0YhjC4HMNmcxJbFZluzrr6Z+2Sp+3Dq/UVgYU9BHTD+8cbR8C3QYWzHKDz7gT
	uOYr4gNTZDLQ7LClGMNxtaP1cq8xEr/MTIQH4P54nhEstX4sGUgWgSIceb0GDf6+/w9Ruk6BSaP
	oQas13+9RRLoYgg64zkoZcvrEEA3P0pQL3TS0v8VG4UzLTyF8ktmAOkQnFnkF+93FpwLseihREj
	MOYny48rqfoLfwpqqMJ91cRcRhyD9320xEuU1bZ1yiPEP2WbwZK983CxzL9QqQBW9E9SJxwTtjY
	19HHy6bdpN51nqL8hcRdWP8PMgJMUv1u3wIK/mKJ78xIRwVjFqQ1RAJY1TETvq0myWhWNwAV6bm
	H/CQNO1paB8RvtGzecc4lkOaf853WSP1TrptPmF7muVkUuWmRgRYIcLTfl5FhAeixaNZGobyoib
	CY52hfuwJh1OHRjczgK+k1kcKw6rZvexI55xJuKZP1ilMwXa+ud/5b2SC2WHlICaaWobOa/1pHQ
	w0jKLdID6ofF1nv7dCQ1xyLjSqaR98wm89GYZfrixh+IA4raa8s9LhmLrpfuL4TEbt0snEM+n4s
	5j/inOF2uOs2hSGNVZBcJ1eUPl754lw9MG8d2r
X-Received: by 2002:a05:600c:4585:b0:4a1:c6f5:2450 with SMTP id 5b1f17b1804b1-4bb8881b8e4mr659869205e9.17.1796000018994;
        Sun, 29 Nov 2026 16:53:38 -0800 (PST)
Received: from MBP-von-Karl.localdomain (dynamic-2a02-3100-a047-bb01-dd84-dbfa-d4d0-2a8d.310.pool.telefonica.de. [2a02:3100:a047:bb01:dd84:dbfa:d4d0:2a8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb39dd4e7sm222668595e9.0.2026.11.29.16.53.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 16:53:38 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Gabriele Monaco <gmonaco@redhat.com>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Nam Cao <namcao@linutronix.de>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] rv: Select RV_LTL_MONITOR for all LTL monitors
Date: Mon, 30 Nov 2026 01:53:28 +0100
Message-Id: <20261130005328.11709-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

Enabling the wakeup monitor without the sleep and pagefault monitors
breaks the build:

  kernel/trace/rv/monitors/wakeup/wakeup.h:23:31: error: 'RV_MAX_LTL_ATOM' undeclared here (not in a function)

RV_MAX_LTL_ATOM and the members of struct ltl_monitor are only defined
with RV_LTL_MONITOR. The sleep and pagefault monitors select it, but the
wakeup monitor only selects LTL_MON_EVENTS_ID. So do the Kconfig files
rvgen generates for LTL monitors.

Select RV_LTL_MONITOR from LTL_MON_EVENTS_ID, like HA_MON_EVENTS_ID
selects RV_HA_MONITOR.

Fixes: 6fdaab4e1636 ("rv/rtapp: Add wakeup monitor")
Cc: stable@vger.kernel.org
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
---
Assisted by an LLM.

Build-tested on x86_64 with GCC 14.2, CONFIG_RV_MON_WAKEUP=y,
CONFIG_RV_MON_SLEEP=n and CONFIG_RV_MON_PAGEFAULT=n. Without this patch,
kernel/trace/rv/ fails to build. With it, the whole kernel builds
without warnings.

 kernel/trace/rv/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/trace/rv/Kconfig b/kernel/trace/rv/Kconfig
index 9bfd429ff..24a400b83 100644
--- a/kernel/trace/rv/Kconfig
+++ b/kernel/trace/rv/Kconfig
@@ -18,6 +18,7 @@ config DA_MON_EVENTS_ID
 
 config LTL_MON_EVENTS_ID
 	select RV_MON_EVENTS
+	select RV_LTL_MONITOR
 	bool
 
 config RV_LTL_MONITOR

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.47.3

