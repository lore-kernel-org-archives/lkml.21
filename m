Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014979;
	b=MMuVIEgF+JKrdAxz5d9jfteo9JhXxETdCmOPEnEURZKIv4L7NfMYD3X1S2dpuXEJQpNp
	 BjzVS+2sez2HTCHF/BEf5uc3XQqxydUt42Q8Vyf9PUKFYJi4il3uRutYZEA4SOQdbo/lF
	 gT7Jzg+fci8ojmpEND50rEa0bJ03O9/JU6kEvYay3IcIKwxyy1l0vToZBPct7AB4ckFnv
	 GjHiKFceImO2C1e2ibbbjGGxpv+3FOhQCvcN7gt2bv6sakOOyA2GmpfsUw7qDCSEScBCu
	 0Zdy7zOXRYQ7Sh7aoxOg4/2Ec4u8THvaULPzRoPAtAXmsfo2CyvLR9w2yeJhXlUq3CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Ab3yMvTd+Qq4SItjPTOd5I+zoqWouuyvcR55XPiF0es=;
	b=aMPF3VzuQSV17auUZHoKJHysQhBCAwfzq039+XShjHJ5eb2zZaX7xGUpFwnMU6eHRN5F
	 +b9a72UNoQWu0SBMfnKuQ8TCpawyDu6Z4UC6H02cmQtLFuwdkg4xndUhWDStkRbggh5LH
	 loeDF7QxAI+Rs3x+eBljOsBOPKR/bODtRq+JVL85+RxkEBVAeApSRD95s5QaJ+ek9sEDi
	 TaN4exo5oV/IUzKOPpeOkqqvWndeboVzZqEOcl23lVyXknJiFsDB+YcjnP6eWvgiphCvJ
	 Fl8pPYvysqiIghY78eZYMGTX4C114XX92/ycJVKyxlIxOnK3GUbVrxyY88zY5DKEYdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Va8ZUQ1S;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E564606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E564606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Va8ZUQ1S
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-385d8a00598so17205283eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796014978; x=1796619778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ab3yMvTd+Qq4SItjPTOd5I+zoqWouuyvcR55XPiF0es=;
        b=Va8ZUQ1SXzf+JIUx2HHozgWYZSnvYbkf8vLKqWog38O2qJg+TuVvUexrJU6YtfKYwe
         +Q5YXMqtKrAZdhKv7MhkFXg0BPqZsZ60uCccbvTrkM7sOEYqvPMM1zIW71OEagARVwLU
         g5sgmxnuult4X+44Pt99xo4vO2S68PdgiMwloUwl4RnoOXf5CP8uqeW44myGu9ME+YFu
         vqiZ0NwhmUUrsVTjg5f2RaaRoB2WUVmS5T4xQYxEy38+XgL6cJCkVtQRCSDnnNp2BHCI
         lzUXFgH7jMb7FKE3RzXsWiT6Wa4AN9TKiT/YtghvREySRiK0umMVR9/TxQMpde/MVJmK
         OzRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014978; x=1796619778;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ab3yMvTd+Qq4SItjPTOd5I+zoqWouuyvcR55XPiF0es=;
        b=egZs7RifQIWvNj5JCXr5xMd2Z7XM6kFghFd6VcE5d/9RYSjyvKwEg1Q37wRX8moMc+
         x5bIWZACBsnZKFsr8Q2Gt2MVrm85PaN1KdjEc0pC7lyzXGk69uWfbto0nkxsBDnYxe8h
         rLx8jx5nIgU35DPPTXuAibghhbSIPimOqZ2tKomVSakt8j7xMaIi0nY/hQ8QyYIB0i+M
         wylfVak5yoKud88KgCsIpZtYHwRGcPC8uNIESlRvcmaQ5BDG2XJR+hQe/A+3CV5VBLGZ
         GRHoJDk6Pd3lLlaePeJFzqooWJID1krcgBALk4ceswDLBKmDmsiTpfhvx9u2kpvGqZh0
         ZeKg==
X-Gm-Message-State: APuU4Z9lkEI3qxxPuH/+cbWaKSi3vm+HdOkNC57crBNtv7hCVBNfn0fm
	ZBxSGw2tO/6uA78efCK/CdrAZNNVfLjZXZlx5GAKTNItStEXNhFZMQg5
X-Gm-Gg: AZFdTZc0412RJ28iU2yGrk++ID9HY5a+L6IkLjSe2KhRxgB2OES2bRoWOntDB3ZrM1I
	WFgb+iYu8XHGlB+OfCiWAh9ZYgfylia5R9AdgkWshpVSVCzH8OCf79vxLAf2HedPrR5oFYoxMb6
	bxslWZo4OIrWJyS6FxEWwrzvP3lOc6rgAhHVNzhx/yyg5Ca6t85UC2RZNWvrBO5ECwylGCxlBp/
	Rf/vo2HSXkYi3ekwemfLEgAKmIed50X3FTVv6Dda9gDBswGrnbvO0yfRI0ZOHfrg71h0+cqke/q
	KOAURbNNIxhHS0AozJmwVc5Y2uriFfARvHQqo9UP7xifkGMgOA+OzSzgm8IsKYT4W/pH8C8P7F4
	zHBumYn2+J9kUlduyrctu+pxJrTCPbH/5XzI03mwcgj5kPHFHLl9iRSDcV+Yqu1Pj/cqWg9oIK7
	nfU1H+8W1EK/UhftTv2YoJ7ir0YE+6PYFiil6h/1JosKQ781pTYlLtkThMdOSfsRr05DVRbeKBW
	AU/738m0XPWnRP51gcIOsAGnPgeS4eq/2WIJN9WU4YFsF3nMk91HePStuFGY7KGEN7GixQ+k0Eo
	tni0+jJiVIIJPYsh33FJ9MqwWx+vnDj1Q6sNiFylMApqpoQVpRKgsYtLcp/EBUXhsMhdJw2t1v1
	0/P42eU3Dgjx/9p3lA7M=
X-Received: by 2002:a05:693c:88d4:20b0:386:a8de:2bfc with SMTP id 5a478bee46e88-386a8de2f67mr23917237eec.6.1796014978018;
        Sun, 29 Nov 2026 21:02:58 -0800 (PST)
Received: from localhost ([211.249.71.105])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm95082531eec.23.2026.11.29.21.02.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:02:57 -0800 (PST)
From: Jaewon Jung <jaewon8868@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] tracing: Use test_bit() in event_enable_count_probe()
Date: Mon, 30 Nov 2026 14:02:02 +0900
Message-ID: <20261130050252.1182166-1-jaewon8868@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The ftrace callback reads SOFT_DISABLED without event_mutex while
update_event_probe() updates it with set_bit()/clear_bit().  Use test_bit()
for the lockless read.

Fixes: 3cd715de2611 ("tracing: Add function probe triggers to enable/disable events")
Signed-off-by: Jaewon Jung <jaewon8868@gmail.com>
---
 kernel/trace/trace_events.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 394d7cde1a70..ab4950c497f2 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -4353,7 +4353,8 @@ event_enable_count_probe(unsigned long ip, unsigned long parent_ip,
 		return;
 
 	/* Skip if the event is in a state we want to switch to */
-	if (edata->enable == !(edata->file->flags & EVENT_FILE_FL_SOFT_DISABLED))
+	if (edata->enable == !test_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT,
+				       &edata->file->flags))
 		return;
 
 	if (edata->count != -1)
-- 
2.43.0

