Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696087;
	b=NFdW5SgYk0bXqRcuHvyPnobi/pctl+hrM3evGZRvwe5fBg7uyMpDcgQcGE5uwEPd29EO
	 IncQ3WV15cA6Xg+IclHRt1L+Qk/guq0jWf8DyyJHfYS5nFHO4aguoI9UdMTeBGfXEp7Qe
	 5WZzbiEyBk4BC3sKZTfQ5AJfC/kjGsRfFDCVQ6mxpTF95PNwy/J7ZCXvrJ31RXGaviXBy
	 CPQ/bljhgX8O/tl+jDIzOaR6LWNCn0lNwmdxsNAs4m7H3RbyorUAxuW3HbehXrEBccD5B
	 /+DMp2HbQq4HMvRsIVg+N2/fTguLfSosvkOyFnndcdLeLXWehTg+DIkseVsB7xrCyMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tv0QJ1Vd1JsqKRFvtBYk2e8H2/SUDBeOPAbcVp0nBDM=;
	b=JyFuL+EnAmU4qdkSMvhalHxlYklYYVTSKemD+At1MIzWpmelqPXnIuj5eHAeE1xI8H+t
	 HZMV12EHmj1ifESYk0Pvi5jVSJEcrSwjBO0XCd+gRhnQTbJzMwWqwGmTxRN2FZ1OnOBS9
	 76jBVGIbCrxINA5Jn94EQpDI31tKX8uWOwh8kJVWICdl2h0FQZtuXQc0bDZfWTmSWNc+N
	 mxcD4kCSEAYLdRrdYmsed1DFNz2vT3d4yzP3AAbalXl95pyif3BZif8DbdFFK9EOrF1Gz
	 ar27EIEcKMSR33fXL1ZYzdprMT8pKIPJbg3xCe8DBvveKEpobF6iY3QdhfRZ16v97Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Rs3qc2/S";
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE2E606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 02:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFE2E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rs3qc2/S
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67bee1f693bso2607415d50.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:14:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796696086; x=1797300886; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tv0QJ1Vd1JsqKRFvtBYk2e8H2/SUDBeOPAbcVp0nBDM=;
        b=Rs3qc2/SibcHHBEN5oVjLb8pdSt01ewMtA5tSnRzcpCMn1tLgslk0quXVe0cF5t63g
         3uFFetY/bhG+/0mopfhNWRLV9OXsD5Xwl9s9kc7BEL4gQIp0rPQgYa2amOK0e26FYawy
         jMDGjnL8p1ne7GAotDNYqVebK501yF/lvJbUOD6YKbIT5/LllhBRQUal6i5x+EyWMFq0
         sMCVmKMw4vXBzppIXkvLKQDKIYAFLIMYcj3KPn2+9dvUNlFwJ/GFVPOdTPHNiJPmwWj2
         8QtLT3DjvN1ZobJrRQa5iLgZNX+SpDARUnWBc7mGlLJN34WsyHRs8gCknHOz/zRjYfCC
         Dixw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796696086; x=1797300886;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tv0QJ1Vd1JsqKRFvtBYk2e8H2/SUDBeOPAbcVp0nBDM=;
        b=QIH0Kt70I8G/9r08i7G47ADgqXF+TNYib30gtLaPFtryg7BpdsAJYPWerfioAtVDq7
         ONY5cckBUCs96TQOY1By/T5D+ZCHUUNA6Qcx43nOiqhgSImuaUiYyIqpMJdB066tXyWM
         vznJnjBLQMdT7a8K/Ln6FB5vNZwYA3KfX+12hhZRUK36KlA3uwWiSV53rfcvR9xjgy9u
         R/ETx34LS5XQ3xjEiAKLDPT+Ubiz6F6gMch9YP19KKg/hQbD63LGp9p1yXAr+l+0movA
         4TI9VXwkii5oeGN0HMY7ag39OfmXwyh+5sjYGnbVySM4yCcCx53bVaeBP7SRLjYQE10m
         olbA==
X-Forwarded-Encrypted: i=1; AL+hErFbIJ4E+FxpK6tjXAktRZWx1X7CWj9lkI9DOyHHL54wC/ai9AfWHyugGPrdE+ggrNqV6KBuaAKxXAZfIsE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFG1KVNdkB9bAJsPDpuKlsaJQbhgcMDBwvPm7ypG0LoEQKFWrn
	IsGCXqv+xrDaSWAtDI04dcSaJIisNNFSbNR0uNpH2LVxeh4bjQJQxJtYVc27ZrHN
X-Gm-Gg: AZFdTZfZIVM/SFKxc+fTQodzx0Id/V+Oo1DzKIQLAqTJGi1eY+BApYwVNv0G/MadPOW
	hmPgOQ5zVXxce02HiGzl5+x/AmkH+KuASv99IbCzxac67XcSJgrF2FuiXLZqHCQ6k0irwqgabGO
	m/XOk2V+yELTkje5l2WyrwE7YOxUj07pG4Bnmct8IyhkYPsR8fillKr3Nixc9eOxHL3wZaANnII
	T/K+5YP0wUtk5whocYnQNms9fUTGgsJukqnK6301ijp/JR+fiOo+1R8kKT6X9ATTW88nP+6OSbp
	1F6p4EKOeUHUWNlNoZeay4j5/Fn9/7bevZOIOACrObWWyYRa5kf9ldck0dJ9e7V9dTayJ2rG561
	+PzjcBRWZleh3wAuqjU7IuZhApRR29FGFoqSXvVd/lLwVehNPqDOOuLOJou6JYcDQe4yD8vU6ZX
	Juxx4QZ8SFnTfEpf++ENuJCxUSwcYRoG4vv5eiqYcrGG8QY+JFZzIKHk45zf6FMq/TE555V0weg
	goQo96Uc+7M11dD8tjpISo7fRokxNrsP2qa8a6M/pQpoldUEz+5lslpmToWilO+m3ftbuFANGQU
	JO7o+TXjLxZTpvoSKkBvtEmd9nR3Rdeb3lOeIWFmPTqAjMa8env45hyFfhGu6qOvArDBXx2cpDw
	VWCHtENCbbmVwpMuQJoXlGlpqZxO9e0bFyLn0MzNdkQ==
X-Received: by 2002:a05:690e:191d:b0:679:9b73:bfaa with SMTP id 956f58d0204a3-67f6ec7710fmr6946703d50.35.1796696085787;
        Mon, 07 Dec 2026 18:14:45 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c08875bsm5285144d50.5.2026.12.07.18.14.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:14:44 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH v2 0/3] alpha: Use rpcc as the clocksource on SMP and
 without WTINT
Date: Mon, 07 Dec 2026 21:14:42 -0500
Message-Id: <20261207-alpha-rpcc-smp-v2-0-12c3c524cf34@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12Nyw6CMBBFf4XM2jFtKSqs/A/DorQjjOHRtEg0h
 H8XMG5cnuTcc2eIFJgiFMkMgSaOPPQrqEMCtjF9TchuZVBCnaQSGk3rG4PBW4ux85jlKndOS6f
 MGdaRD3Tn1x68lV+Oz+pBdtwqm9FwHIfw3h8nuXm/ePYfnyQKFBdt07wyRDq91p3h9miHDsplW
 T4vqTnuvgAAAA==
X-Change-ID: 20261204-alpha-rpcc-smp-5929dd41d2a7
To: Richard Henderson <richard.henderson@linaro.org>, 
 Magnus Lindholm <linmag7@gmail.com>, Matt Turner <mattst88@gmail.com>
Cc: linux-alpha@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3260; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=wckIpAi+UaOMA5v5DDskYBaqSoZfD6A1zF1kRDY//2c=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLFM4R937fWvZJ9GLfXcYm2Vv455ylcJU6N07J/rTvUe
 ObhkpXdHR9ZGMS4GGaKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChYxQPkdNj0MgsLi5NLdJNKyhyyMsvSSzJzM8r1ssvSM0rSC/QS8tMK8nIyC8qTgUaoZeXWmL
 q6uhmZGhgYuloYeZk4Whq4uzsZOjk5ujo7OpkZGluYuBs6WjiamnOwMUpAHONsAIjQ8/r8FW63F
 zassxnVlTNl5o2n+GR93SfRcpmv2oS+BUv32Jk2OC7QumNotnXSxW7PGdONJxk/i1QtiLTSSLW5
 +mxXjUbHgA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Alpha registers the rpcc clocksource only on uniprocessor machines and
only without CONFIG_ALPHA_WTINT, which most SMP configurations enable.
Every SMP machine other than QEMU therefore runs on the jiffies
clocksource.

Patch 1 fixes an oops in that emulation when a second CPU executes the
CALL_PAL after the first has replaced it with a no-op.

Patch 2 makes the WTINT restriction a runtime decision. Not all PALcode
implements WTINT; where it does not, handle_entIF() already turns the
call into a no-op, so the counter never stops and rpcc is safe to use.
The Marvel firmware's Tru64 PALcode is one of these.

Patch 3 lifts the uniprocessor restriction by measuring a per-CPU offset
between the CPUs' cycle counters, as proposed for parisc's cr16 [1].
Firmware zeroes each counter separately when the CPU starts and only
PALcode can write it, so the counters cannot be aligned directly.

Tested on an ES47 (Marvel) with two 1.3 GHz EV7s, CONFIG_ALPHA_WTINT=y:

  rpcc: CPU1 offset 584632779 cycles (reference CPU0, round trip 653 cycles)
  clocksource: Switched to clocksource rpcc

Two threads pinned to different CPUs, passing CLOCK_MONOTONIC readings
back and forth, saw no backward step in 30 million round trips, either
right after boot or after 21 minutes.

A draft that remeasured the offsets every minute saw them move by at
most 275 cycles over 20 minutes, with no trend, so the series measures
only once, at boot.

If the parisc patch lands too, the measurement could move into common
code; I'm happy to do that as a follow-up.

[1] https://patch.msgid.link/20261204-parisc-cr16-smp-v2-1-1e37fc62aae2@gmail.com

Changes in v2:
- Rebase onto Magnus's for-next, where the WTINT emulation has moved
  into handle_entIF() (Magnus).
- Where a CPU's HWRPB slot gives a cycle counter frequency of zero, use
  the one in the HWRPB header, as Table 26-4 of the Alpha Architecture
  Reference Manual specifies, so that such a CPU is still compared with
  CPUs that give their own (Magnus).
- Pass the flag just loaded as RPCC's operand, so that the counter
  read cannot run ahead of the load; a memory barrier does not order
  RPCC (ARM 4.11.8).
- Fall back to jiffies instead of using a zero offset when the cross
  call to a CPU fails.
- New patch 1: do not oops when a second CPU traps on a WTINT that
  another CPU has already emulated.
- Note in a comment that the per-CPU frequencies only check that CPUs
  agree; the clocksource is registered at the system frequency.
- Link to v1: https://patch.msgid.link/20261205-alpha-rpcc-smp-v1-0-084c39baee43@gmail.com

---
Matt Turner (3):
      alpha: Do not oops on WTINT that another CPU has emulated
      alpha: Use rpcc when WTINT is configured but not implemented
      alpha: Synchronize rpcc across CPUs on SMP

 arch/alpha/include/asm/hwrpb.h |   1 +
 arch/alpha/kernel/proto.h      |   1 +
 arch/alpha/kernel/time.c       | 267 ++++++++++++++++++++++++++++++++++++++---
 arch/alpha/kernel/traps.c      |  19 ++-
 4 files changed, 272 insertions(+), 16 deletions(-)
---
base-commit: 645efa59aedabfdf8304e805c09b96dd1b5da9bf
change-id: 20261204-alpha-rpcc-smp-5929dd41d2a7

Best regards,
--  
Matt Turner <mattst88@gmail.com>

