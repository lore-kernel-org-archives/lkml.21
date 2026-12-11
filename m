Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997502;
	b=tsFtWZqZzc3VkhZBjEzeHZGsFBTp485WD1N5RtbmXNXJP5gSuRgbmA4QxcedWAMJUDMN
	 ZY8J7g1ns7U8YlHkrT470ZC7q4nQqRDIac/IVbxs3E/QYXlhF5nWR4d49hYlO3xqESQyp
	 ckLLFCLlRuX8z45BnT1oUtees2RsYNHO/K0AQk2yTOuK7WYMPrlAGreo53fR6AzmDSK5+
	 KulXK4QBg2MDJYOnAGd1/+dtXIyhxCWPKGrsKHMJSg2FlE1f9OdPS65sCxCjMKwsSYKyI
	 g6ss6tfHXn/syUPoiOfQuzcqXwK7zQ2YfqKX+DTY9mAtsQxbuBbHN6uMwN8k9dyPCTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dbCaL3Ec5zEirmLjzzGx7khvrSl7qZN0P28jNs3FM7c=;
	b=SUDg0QE763si/2+QbqVBh7IVO3cFopBkeB8t6UDT9ur2WJTIRN+D9AoC3xXckjKlrtvh
	 YClCrnMvc3ldDg6P6X9JTWQHJGQWLQaF6byv8LeA/FvVTzpTzsXIIBF8uI4Ii3qBI67Ru
	 o5VzW5Ld87YGotLVMthY8tHGZ4iBQYv7jALEHiIuwHF0R8qKCruwlcUA23mVpQ+Txme+j
	 hnujSyvNmOveWj5hD5uxamx29rBITUElImdA+peleEHGLRGJkt5bYcx4nczytFbqE4MVX
	 Emlqn1XI0rDj5x/K+ie8x0GdnbKO8ZlzfF6D5AcFUYuR961aWPadGuVQgCbiJqzxQnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AVCg1EcF;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E876B606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E876B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AVCg1EcF
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3282db206d3so1850589eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997501; x=1797602301; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dbCaL3Ec5zEirmLjzzGx7khvrSl7qZN0P28jNs3FM7c=;
        b=AVCg1EcFyzyZM7luI2uMfIcB/BmMZ2RL9+xF+5w/OlsFBwkIJpa+wCZ5uFAdKPfp7e
         uUWUAu8S/ucBVUOnOi/57ZQZ/8riG8N4jpU/1thoFQv8UM51eaE/b2hKXTrcVDpPGSiC
         EuJyoKSF8O46lFHR4Tm6y9rF/EXAPsUkbdE5Tlk9D8RpLxXDDyXY9I4H9Kx5Zye5jqe/
         AbXNJ4DBtoNggL6ZrV88gFgKaSeNZfUr6KYAyjwQCHCygyWyKHSZ8LnFqEmvwCVpEITE
         uhP2DUo3EQyOY1csiu9ZTn3eO0WF+uIjhPGrOdOi8ushKaCPTWMwDevfyGfAZm0jbrWf
         3jzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997501; x=1797602301;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dbCaL3Ec5zEirmLjzzGx7khvrSl7qZN0P28jNs3FM7c=;
        b=NBiuuq18kSO34ttqLTCr1DOSRd1asA6wKaE11qyOYi0Lj3kwb3JzeoIMI2kQ1/32tG
         EH/XWZr5WmwiCprNM7p4cQ3M4pecq9xueTtuXVVGfhGKFFAZZ6CpVByoApkCRJ7wzSDb
         UFUIxWl2LMtYDv/KJ1BSB9CINFT5hDXKyGqmm8PoOMfajX/gqWyfp9vIapF3wQDVLDjm
         8oIGPBmlLtM2YibYKe2VgLZO0kQdqqxBCg7oksOdTQqo0m/D3NzD8Ojxl0XOgmCBspwZ
         d2UbWMgDJeaS6tJDJ/kRkdYdwG4Su+g67oYLoDL7G5FgBN+DexzaLfr0Jc2OwXEaTJ1l
         6kBg==
X-Forwarded-Encrypted: i=1; AL+hErGRXBKNgKKlUP40ewXjfpnRvvt4qgNIOB/cAa1OsckFPBnSns/KPDFCT8CKNOrwJO0QAkGCbTviKCj8B4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwr0tzAfPGt+amWDEcIOOuN4B6e83BJFUOww23JGOsETGzbyWx
	bFLHGhzwMn8OhzyuR5kaiMt8+ivl76dls8gDrICjLMzJypWsL82FQsRY
X-Gm-Gg: AZFdTZeqGrJUa+tYB0novZ96mRzPOewZfg0RDiPpKw2fsu1VaMu18B5qxS3ICHc34WQ
	bcwqwOJ3PXX+UPZDN845Mf1jmq5F4nTd0J+z7cHY9Eu+8XdxD8+oIMiyl2UP4ueL/nAvZac6Tf9
	SYegPdR4IWy4mawPTPwnBi8lnp5k2JQsulYJmodRPAhSpjeIzXgjf/xiy5pr4uSv5XIxRsTMlUp
	sdUXUMWi7QW5ivNrfo+rbjXzisVyCHMmfX6QrhvDxBrIVapsZzkuGFC7kmO+PkMvSvlH8OBKPIo
	SkaxGnJXUUXUvHg9DPx4JovH3WB+xM6s08y2c7Vox/eM2ba+5v9ErlyWt2UD+cfWbOygxzagvUb
	8oaGqctRMnm/v7p36+D7WIF7HB8uLG48dUmyd78F1mLTpC0sHkByYw8Xh/Ua262x1Sc+WBWp8Hh
	8mZEEW/tCbpNJALUHUuIihTtZgethVTUJl1wAVtIA/f1n9GVXUn7jm1V9AkBthDvHFtTCrvtKxe
	8kt2myQwYskqrs3v1zroX96fk1ZwYt99ACfxbGI30weSCaRcb8KOI0D2LVfWHerEFQHk/d6KsUD
	Uwq0uuBH5paf391D30s5308dz1LDj2f5aw8vQT0GHGTpVYhND2aXoUUmhKjeQdCBi3sS9bSWOfM
	xKvHjHmeMyI9PQ5V1Per7pLzzg1Bovxp87BWWdam2m1w=
X-Received: by 2002:a05:7301:3c88:b0:386:e392:5031 with SMTP id 5a478bee46e88-389e35ee579mr2702708eec.14.1796997500849;
        Fri, 11 Dec 2026 05:58:20 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.58.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:20 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: dave@stgolabs.net,
	paulmck@kernel.org,
	josh@joshtriplett.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	joelagnelf@nvidia.com,
	boqun@kernel.org,
	urezki@gmail.com
Cc: rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	qiang.zhang@linux.dev,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	dwmw2@infradead.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v2 17/17] rcutorture: Document directed SRCU NMI tests
Date: Fri, 11 Dec 2026 21:56:30 +0800
Message-ID: <20261211135630.1294602-18-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211135630.1294602-1-kunwu.chan@gmail.com>
References: <20261211135630.1294602-1-kunwu.chan@gmail.com>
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

Describe the idle and loaded workloads and the reader-flavor matrix.
Explain how the writer chooses its burst length and how to interpret
ver and wgps. In the atomic tests, NMI readers use the plain atomic
API. Keep task readers enabled to exercise the irqsave variant.
Describe how to disable PROVE_RCU for the FAST runs.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v2
  - Document randomized bursts and what wgps counts.
  - Explain how to configure the FAST runs and exercise atomic irqsave
    with task readers.

 Documentation/RCU/torture.rst | 54 +++++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/Documentation/RCU/torture.rst b/Documentation/RCU/torture.rst
index f2e522be74395..e3b49e5527999 100644
--- a/Documentation/RCU/torture.rst
+++ b/Documentation/RCU/torture.rst
@@ -352,6 +352,60 @@ console log for close-call analysis.
 Observe fastpath hits separately.  To check autonomous callback
 progress, observe completion before the cleanup barrier.
 
+When the writer selects the synchronous expedited operation and
+``rcutorture.gp_exp_burst=N`` is positive, it randomly chooses from one
+to N wait operations for that iteration.  ``ver`` counts completed writer
+iterations.
+``wgps`` advances once per completed ``do_rtws_sync()`` operation, so it
+can advance while ``ver`` stays fixed during a burst.  Choose a statistics
+interval that accommodates stutter and slow readers.
+
+An idle-biased NMI reader run can add the following boot arguments to the
+ordinary expedited example::
+
+    rcutorture.gp_exp_burst=64 rcutorture.nreaders=0
+    rcutorture.nfakewriters=0 rcutorture.n_up_down=0
+    rcutorture.read_exit_burst=0 rcutorture.fwd_progress=0
+    rcutorture.irqreader=0 rcutorture.stutter=0 rcutorture.n_barrier_cbs=0
+
+Keep a loaded run with task readers and callbacks enabled.  Test reader
+flavors separately.  The atomic cases exercise a separate updater.
+
+.. list-table:: Directed SRCU NMI coverage
+   :header-rows: 1
+
+   * - Case
+     - Configuration and workload
+     - NMI checker mode
+   * - Ordinary expedited
+     - Flavor 0x2; SMALL and BIG; NEED_SRCU_NMI_SAFE disabled and enabled
+     - both
+   * - FAST fallback
+     - Flavor 0x4; PROVE_RCU disabled; synchronous expedited updates
+     - both
+   * - FAST_UPDOWN fallback
+     - Flavor 0x8; PROVE_RCU disabled; NMI readers unsupported
+     - calls
+   * - Atomic regression
+     - Flavor 0x10; atomic_irqsave=0 and 1; both counter implementations
+     - readers
+   * - Tiny atomic regression
+     - SRCU-T; flavor 0x10; atomic_irqsave=1; PREEMPTION enabled
+     - readers
+
+For the atomic cases, keep task readers enabled to exercise the irqsave
+variant.  NMI readers always use the plain atomic API, so a ``readers``
+PASS establishes coverage of that API only.
+
+For Tree SRCU on x86, toggle ``CONFIG_FORCE_NEED_SRCU_NMI_SAFE`` to
+exercise ``this_cpu_inc()`` and atomic increments.  Verify
+``CONFIG_NEED_SRCU_NMI_SAFE`` in the built configuration.
+
+For the FAST and FAST_UPDOWN runs, add ``CONFIG_PROVE_LOCKING=n`` to
+SRCU-P's ``--kconfig`` argument and check that ``CONFIG_PROVE_RCU`` is
+disabled in the built ``.config``.  These readers have a different
+ordering contract and fall back to the worker.
+
 For the PMU-off control, rerun kvm.sh with ``-cpu host,pmu=off`` and a
 fresh ``--datestamp``.  If torture reports SUCCESS, expect a zero-count
 summary and SKIP from the coverage checker.
-- 
2.43.0

