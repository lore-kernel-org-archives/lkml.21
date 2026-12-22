Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962597;
	b=uI5fYKqRv6cVUW08CqDkG26xQjFsgOrOQBqIaeDm64GFvP+pQCaslYCHZQm9a65BcDN/
	 hYRnI/4b93I2907r1HSrAcn3iet08u5ePyiaMlwMLvtZLUAq7m7uv0zkQ9/IbeIV1AtLe
	 adfg1LO0rYTuJdIBSxpskqZRacaQHcFWTRh7IoqOfukrgdw9ZvrV++UcEwIc4aw8Lzimf
	 oRn9ED9fdKZA5WLf91LVAnWXRoqKQD2kJ8LmSbsuqNLz6SqWt1DMu4i7aGH9dsQGAjVus
	 VwRxXNz/RoaO3DVPQUgu92GUNDlfcrD8PgwxVWMN9ZjbX+k6wvV1iOwUu4CGD77nmHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Mailer:Content-Transfer-Encoding;
	bh=NfdtaF6su67my56wUK3AzHlyXbs8zSDFIeLs02+2eSw=;
	b=ruMMeXX9ItQs4ArmVP7KuLVmTSxWvMlCknv4lOfmmvqfogRVgwvjdi81Rc84EEi0+ECc
	 JDsScFtNebrH20a8v8skdXOMbuw4j4pCU0mvKC3r5/2GP7rzMCsMlApwTcnWhq8oJrCS7
	 UtU58VeXTqTZpBv1PjMDdPnnh0/S70GfYZX+5Jwo2DIcI/ejpRIKueTgyvsMUPB3vAgJ3
	 xh7KQS80U0z5ZL4ScG1UwcYFfhrqFpCz+TIw/+O0qSpJMNg8kMDKEJNe8DQ+JOX6P+7qw
	 25EIgKlN925yTjoWSrAhjxometfeVbKuq4jO57q7ACto0kcG5tjQkT79AXCJZ9L+1Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cEg8KzJm;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2857606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2857606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cEg8KzJm
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab58f2d41so2444317eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:03:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962596; x=1798567396; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NfdtaF6su67my56wUK3AzHlyXbs8zSDFIeLs02+2eSw=;
        b=cEg8KzJmK4rn0S/j89ySaNb5LaX9di1AiD00EQ0NJQ/qhOb+v/3SB+yC2iHeEOUZBJ
         VKLyg7VRemWKx4MeLfiM7QQqoFuxbrx/eO/dfoLvYpkicMlP/dadwTpFG/jxjDRclCIi
         K3D6kWrHPPjmiXoNLAMH6UltuKF+xPKR6qvspzY0MVMRPrfLi6zlQFSV+WRb38FsFMl8
         Sr70BbEhjFR2CTVIY70xnioQeoitZBr8M7NoUN21jVwSTasL/Txk6csf6eShgrIZQAby
         yd2ZJVunEomWTwiteHvXx7MbkgJA7fzzCjLS2w5vpclIiD+PJLPX3Cnuv/TLPrtyzO7F
         bt3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962596; x=1798567396;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NfdtaF6su67my56wUK3AzHlyXbs8zSDFIeLs02+2eSw=;
        b=L0H0EltlrauzFXf4f1LQLVuirhhfpR64wKG7tsOBV/W2ACxopHGdhGiQ9ft0N06fjq
         J0ZPB7zZAKO5I1tpG/iRavQAhi/Sd3eMh11H090Fp6tXu+mBuRjDJptxtPc9MQoE990H
         vlck+QXizp+zWkPRQKK4vh3XpWBU+6MCGt+tt5hh8JfyIWkBeY7+XYZxLfcOUg82qViE
         dexHKOpV7051uufji91PdMZqW4wrBwk64EoPTDueGkxQVds8OlEDb0TJciGRGGSdCRFS
         I/UNGeFv3YUA0fwcnzsczvla299cetYMXPaueQeZ6l32wqCnOmXBvTVguHgF75faEsOx
         /0Ow==
X-Forwarded-Encrypted: i=1; AL+hErEOLiucrzxYZ+KBUlAhcPdX2hRDYJWqxHQlHXXQQb1JBh/0OkvJmZgWsu/zRRqDUC7a5wrdYLvnyuFnTT4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxo3tGCy+BvHV1gw1HIaVQnKpKoZTcHdzmH3TXZK6W3CzNsHe3
	Lcd/znJ6r6HLwemaDzh1Tz7G2bul6TV5LvX0yIYB7Vs7gjdzLOdRx5xm
X-Gm-Gg: AZFdTZcFhpo4pIcd9nixqFe5/bO2j+2GbX4qsy4YRhN9EXG2zh/Y95DjT5Jh8WUEmvY
	Cpe64fwlgsjBEi+obICo2LdnK9dA2LlkEn9u7M8TO7IpVfSBtvfoJ1ET5mPket0Y53Mz0Rlu9tx
	OH3+5Jv8RoMCb5RF6YffIjTiJab20aHAT4jZomPb38JgOT/ubuj6rygz7+y6VoKONIkgRVaXtea
	UYwiwxcZ5aRKb0xaaxo06KNIWzC7CSBoLCfB5igxG4DZ+iY2haHApO00GDFs1E3KpOY+sNIcrQv
	JdaqakRzRQe0opye28M1/9IUKveTKgN/U5BZQpgIHtZhSPUXD6c0Pn7ddtUuFo66GfQGf+vhPXO
	+1A0pS2ZzPxClcc+lNoS4LRBR5UQI8h3Z9Kj4ShS4PFRzcZvihUOT+lR0yz9jovXthSLFSXSeFB
	bXpthbsyv3qD5KUvJVPvGz/8aQpsjNQ3SpQ4rTYbn51JmGzAJJCqcQWQLf2NGNwGcs+64T1PxBC
	aUSE91DClHKR0U4gZ0I0JKVYEZn0k7p0b12qaec8csmNOctAlBoyXrmJLz1gEMQuCfT6e1ofYEd
	cdS4j1BY5HWaY1aKnhh9J0txIcULBoZT/G32jvPFujiUMTbPjSJiBOXdczOttpbuic+2Bco7fX/
	zOJcaHU6X
X-Received: by 2002:a05:7300:a986:b0:38a:7bcb:a896 with SMTP id 5a478bee46e88-38b278d16famr3570394eec.16.1797962595627;
        Tue, 22 Dec 2026 10:03:15 -0800 (PST)
Received: from BeagleBone.. ([2405:201:26:d876:6e30:2aff:fe07:e443])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm37889315eec.6.2026.12.22.10.03.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:03:15 -0800 (PST)
From: "Dhruva Gole" <goledhruva@gmail.com>
To: peterz@infradead.org,
	mingo@redhat.com,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org
Cc: thepacketgeek@gmail.com,
	goledhruva@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org
Subject: [PATCH v4 0/6] perf unwind: Skip symbol lookup for map-only callers
Date: Tue, 22 Dec 2026 18:03:07 +0000
Message-ID: <0c816fbe-c29a-4874-a097-a1bb242e4836@gmail.com>
X-Mailer: git-send-email 2.47.3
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
X-Mailer: Plainpost/1.0
Content-Transfer-Encoding: 8bit

Abstract
********

Skip symbol lookup when perf only needs to know which binaries are
on the stack, without losing libdw's separate debug-file lookup.

Summary
*******

Since v6.17, build-id marking at the end of perf record walks sampled
callchains. On arm64, even frame-pointer callchains use a short DWARF
unwind to recover the leaf function's caller. Matthew Wood reported
that demangling a C++ symbol in this path left perf record unable to
finish writing perf.data after the workload exited.

V3 reused part of the symbol loader because skipping symbol lookup
also meant losing two things the loader found: separate debug files
and build-ids. Following Namhyung's review [0], v4 uses perf's existing
debug-info search for libdw instead.

That search was not yet a drop-in replacement. It missed perf's
build-id cache, and adding the cache paths did not help if the
one-time search ran before the build-id was known. Even when it found
a file, it could pick a stale one or overlook a usable file with
only .debug_frame. Patches 1–4 close those gaps without letting
unwind-only files hide full debug info from annotate or probe.

Patch 5 lets libdw find separate debug files without loading
symbols and prevents that lookup from hanging on a named pipe.
Patch 6 can then skip symbol lookup when only mappings are needed.

Limitations
***********

The opt-in libunwind backend keeps its .gnu_debuglink fallback. With
symbols disabled, it can miss callers when unwind tables are only in
a separate file found by build-id.

Changelog
*********

Changes since v3:
- Following Namhyung's review [0], replace dso__load_symsrc() with
  dso__find_dbginfo_type() for libdw.
- Patches 1-5 let libdw find separate unwind tables when patch 6
  skips symbols. Without those tables, unwinding can stop at a
  library and build-id marking can miss binaries higher up the stack.
- Keep Matthew's optional symbol lookup in patch 6.
- Link:
https://lore.kernel.org/r/20261030193237.1440673-1-thepacketgeek@gmail.com


Changes since v2:
- V3 reused the symbol loader's file search, kept the build-id reader
  in perf inject and added a comparison of unwinds with and without
  symbols.
- Link:
https://lore.kernel.org/r/20261017000158.1178269-1-thepacketgeek@gmail.com

Changes since v1:
- V2 reworked the approach based on review feedback.
- Link:
https://lore.kernel.org/r/20261014151326.4142140-1-thepacketgeek@gmail.com

[0] https://lore.kernel.org/r/au18AJ94dUsE5PaQ@google.com

Dhruva Gole (5):
  perf dso: Look for debug info in perf's build-id cache
  perf dso: Read a missing build-id before looking for debug info
  perf dso: Check the build-id of debug info candidates
  perf dso: Fall back to a debug file that only has .debug_frame
  perf unwind: Find separate debug info without loading symbols

Matthew Wood (1):
  perf unwind: Don't look up symbols when the caller doesn't want them

 tools/perf/builtin-inject.c                   |  31 +----
 tools/perf/tests/dwarf-unwind.c               |  51 +++++++-
 .../util/arm64-frame-pointer-unwind-support.c |   4 +-
 tools/perf/util/debuginfo.c                   |  13 +-
 tools/perf/util/dso.c                         | 120 ++++++++++++++++--
 tools/perf/util/dso.h                         |  24 ++++
 tools/perf/util/machine.c                     |   7 +-
 tools/perf/util/unwind-libdw.c                |  44 +++++--
 tools/perf/util/unwind-libdw.h                |   1 +
 tools/perf/util/unwind-libunwind.c            |  15 ++-
 tools/perf/util/unwind.c                      |   7 +-
 tools/perf/util/unwind.h                      |   8 +-
 12 files changed, 253 insertions(+), 72 deletions(-)


base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.53.1-Meta

