Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660168;
	b=dYyF/P9pDt2eCjAK0NW6KpIWgVST9thJPMCEl1RgiyP24+VuNULfaP/+C9QBWF+uiU4u
	 o60aL/EV09B2hibmKiNXigA7TtlQ7CLcCR7IZM9KLilH6PSIzyEVnt4azyRJP+uTMpdUN
	 E5vwmG2K+pB5lKpTjEIZ1UYsmXQ4jMPBd8rTxpdF9MMc/t6mafX3y2ssgH5frufBRQ0aq
	 tMtbKN9pPrCg5Hbqb1Rvy77UTqQrGy6+zWBU711ZraPwyF0mMFUbRokHxcn5ZH+UDPDTQ
	 2+quokmRN2EsZ0EC/60f3sy9gbV9vrmqLOCtTQlkOdgsQ3ntuXC5vN2ilGWd6zRVjhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LcqyNPAKcsy/SsYXM/8DqABOFbZTX1vSeVre/BrTJBw=;
	b=QlrHVgoDuOSrER780C84IT9PLhZ4pncl59eF9xghP43L0TwXvhC138AAyc/w1j6xTopK
	 PeZWdMbxBZPPSu5eTX3s/ounDlCwTe7M4XvL78SifrjiWTQdScldRFPswPxIxpsx9D9yJ
	 2XneZI4NdqSW1QROfbGJ6Ngk6YPJ4ezMkeBI8KgsfSCdq8uCfR+52fKjozOgptNlGWqlP
	 SSNKlNo0JQmqUj507kmGN+RQrJA9jGSc4Tkb81HU9WxxIIkKGhMIr4vc4GWYVCX/Ahe1S
	 AivmXO7dSm9lp56m8sBxRd5Nu6h/kJBGxeIg6gylUpjOzGNq2Wm/pDcGla2QnuzZ0mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YYXBZJEo;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AEE2606A324
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AEE2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YYXBZJEo
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b595601695so31018957b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796660167; x=1797264967; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LcqyNPAKcsy/SsYXM/8DqABOFbZTX1vSeVre/BrTJBw=;
        b=YYXBZJEolqBU7ZRB2N7tKXRmROupvI5PZQ3KVstOWbJVzOb2OnjXTSf6GOFO9VPaRq
         VB3/GZ2HGH+7sMNc3DMGl04im0ffPKjHN8LI0Rvu4SKYSMEdvr0Mpyy0YA0NNZHwZQrI
         BlFZkVsh70mI60wLER1HWqKgELX3c349Gq9c9XEQdIF02OM1fyio3hNFr6sUED34zEft
         w3/f4OXe0wzYPerwziyAMpyo4fltcAexlLkQlZKPxtjtdK5UUXKeDrGYWWqsk4jOYqFA
         FqAl9AjLTb3qTT6bZZlJGofk82uhIZ74/YEh1r3uVqXKnokY5jGDJ5PizRwrFRHGgzck
         rEUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660167; x=1797264967;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LcqyNPAKcsy/SsYXM/8DqABOFbZTX1vSeVre/BrTJBw=;
        b=rrNBfVo91QV066DeEtsG4Dakzg2hiy0g9O5RH5WH3s7wQ8v6vOVu3uAqECx4OJzUfd
         HrlEGFmA2JhDMPHr60VzwxMqR6Dw51HMF9fHmk66jmwsTbGT14mbHh6dfKlNkeyns/R5
         iwahxsP5dp8wb+xL/wT3Eya8K/Og1IPVK2N6bdHAxB3dFWMg+gJ/MAo7xhj700hIcvCl
         hkqTMdkuRLG24wl//quJHe2qawyD4VQdYhM/lN6EhGV+U1yY7hnWxEbPprSF0kgpSRZp
         gpVkogBuq90EPQtlL/VMhsd43APBSh/mtb2/UBFwjUiVjrjDGAhDlfFbxK2A54Ofht9z
         cdeA==
X-Forwarded-Encrypted: i=1; AL+hErHmPHT/KWhGBlWsLfSz0fvoPwVTWNfWeLyzBxUVCp54hxLdCIgI70T9hoE08uMVOQ9GtjB3xtCfLqzYJ08=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPt/iyhN1PkrCHi6FIYVlVOwyRXPn55Fwac4ro2SxN811UKeEf
	MkBPluvkDbX0eZsA611HotFSvJDntlhv30pS/Q/CVvnsgwRIqkkpmNFb
X-Gm-Gg: AZFdTZflNtb8Nw0Owf8P+0IV0kw4kd0UIS7lxiaicvUiNsWq7zU/2477FhunVZarbbJ
	TOwZ4yJ08ZHz/HHOxLr3Nji9X79Z2B9fbmcUD8RJtXj3th22juvjwgkw64KiFDlo9fPk+pPvSck
	DVHczNF5l+eDLyLdfr2Rq/yFXNlh8YVe+nuZU7jTe7AB/Uk26RY+RKEOg+VzXlnqJ7eRtIRea20
	+O6pqp6LAIU9nZSovaoNvRE971Q2p02aiZ3q3NN3e7Eaef+xwmLVTPxa6Fm+zi4lfNNGHgsADa+
	z0jsElNqATmf6EN1iM05/RsS/tv8zR3nQ9E1mGU7KPGAxPEMQDgrJoAfsI7O+8YAxYFYJF8YGAg
	bd9WL1X73hQ5J3P+K9KGCvuySZcTG/b0jH+LyPUbyoJfTe+Uo1N7nrL/BngpGl7MTRAz5ym4jVY
	K0wx1FlXxUJLIQUKOdo0VHRSkA+osii9l0FAuLUqMnNdsxcIcYgpgpOiDASHQeZSX9yNjWjb1A/
	C+gD3XPsVT/LeZd1H8DYLrakPs0L6sROMH+ZHBNFcTB/4sZ0J+Yii813EJqWo9OFiUPocMhD6Q+
	42r2ieSSgg7PMuAY9p7FlRClOVKb9WNyjln6mOxRmyEAmZVzNDiKd100qfFJseb8ovwCR8g0vSp
	bwp17lBAbZR3HGtuGm3lM0vBYeOo6oENM4pXCdkoRZBgb
X-Received: by 2002:a05:690c:9a0a:b0:8b4:dd8e:b49 with SMTP id 00721157ae682-8b659dad698mr42444927b3.7.1796660167130;
        Mon, 07 Dec 2026 08:16:07 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660dc3662sm48509567b3.34.2026.12.07.08.16.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:16:06 -0800 (PST)
From: Lalit Maganti <lalitmaganti@gmail.com>
To: acme@kernel.org,
	namhyung@kernel.org,
	irogers@google.com
Cc: adrian.hunter@intel.com,
	james.clark@linaro.org,
	jolsa@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	peterz@infradead.org,
	mingo@redhat.com,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lalit Maganti <lalitmaganti@gmail.com>
Subject: [PATCH v2 0/4] perf python: Add a script to open profiles in the Perfetto UI
Date: Mon,  7 Dec 2026 16:15:57 +0000
Message-ID: <20261207161601.1483420-1-lalitmaganti@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This series adds a perf script that converts the samples in a perf.data
file to a Perfetto trace and opens it in the Perfetto UI
(https://ui.perfetto.dev):

  $ perf record -g -- ./workload
  $ perf script perfetto

Unlike a flame graph, the trace keeps the time of every sample, so you
can see what each thread was running over time, get a flame graph for
any time range, thread or process, and query the samples with SQL.

The samples are written as Perfetto StackSample packets [1]. The few
protobuf messages needed are encoded by hand, so the script only needs
the Python standard library.

 - Patches 1 and 2 add what the script needs from the perf module:
   whether a frame is in the kernel, and the clock from perf record -k.
 - Patch 3 adds the script and a shell test.
 - Patch 4 compresses the trace (zstd, or gzip on Python < 3.14), which
   makes it 3-4x smaller.

I compared the output with perf report and perf script --no-inline
(the perf module doesn't expand inlined frames). The samples, their
periods and their callchains match for:
 - cpu-clock, cycles and {cycles,instructions} groups
 - recordings with and without callchains
 - perf record -k CLOCK_MONOTONIC and CLOCK_BOOTTIME
 - pipe mode (perf record -o - | perf script perfetto -i -)
 - system-wide recordings
v1 was tested on x86 and arm64, and v2 again on x86.

DWARF callchains need a separate fix to the perf module, "perf python:
Accept events larger than union perf_event" [2]. Without it, the script
exits with an error on --call-graph dwarf recordings.

Changes in v2:
 - Rename the new callchain_node attribute to is_kernel (Namhyung)
 - Treat a pid or tid of -1 as missing: the perf module reports them as
   signed, so the 0xffffffff check never matched (sashiko)
 - Drop the Assisted-by tags (Namhyung)
 - Rebase on perf-tools-next

v1: https://lore.kernel.org/linux-perf-users/20261115003916.1873857-1-lalitmaganti@gmail.com/

[1] https://github.com/google/perfetto/blob/main/protos/perfetto/trace/profiling/stack_sample.proto
[2] https://lore.kernel.org/linux-perf-users/20261018074528.974953-1-lalitmaganti@gmail.com/

Lalit Maganti (4):
  perf python: Add is_kernel attribute to callchain_node
  perf python: Add clockid attribute to session
  perf python: Add perfetto script to open profiles in the Perfetto UI
  perf python: Compress the traces of the perfetto script

 tools/perf/python/perf.pyi                |   2 +
 tools/perf/python/perfetto.py             | 676 ++++++++++++++++++++++
 tools/perf/tests/shell/script_perfetto.sh |  98 ++++
 tools/perf/util/python.c                  |  17 +
 4 files changed, 793 insertions(+)
 create mode 100755 tools/perf/python/perfetto.py
 create mode 100755 tools/perf/tests/shell/script_perfetto.sh


base-commit: 0c5b14dd4501568d92fe5b61402f2f4b7089f35c
-- 
2.56.1

