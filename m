Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797649376;
	b=Qmxy5rp3UK0y+DjlZxCgj2Qa3Yglwa0rdZAJKQijMakMXU7yjBbyc58EFQYsAn0CVa2d
	 gq3YUG/GOFQayM2XYeH5FxA+HTJ0yDOEtzgKZPOV0yxQQ+Yq1/WehiTr6iVwi1omhcDks
	 z39nNTVBhc6FueeLD7JwB841PNdB3+7/FRAbm/PBUA5ClkmQJp60E9NYhEat5S9e/pobh
	 57LjxmQW5MXbnMTpT04MSp9ACbwAdhRAsAwRg5cagZoHrYMQ1CrU0f9CZKD3x5z26stiN
	 Rt8jY4Pekhfdzli++h7CkPNy5LynvJnN/a1GRp0GwyYklfHINd78UaJwCr20PqfXBtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797649376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Eh4KCHXfrClStQKemp4sj0VtcbKkuS6OyMvNs2/joI8=;
	b=GzYC4oeZyKzRfDcIP2Xuwe0NPd9067R2XBtlL/ScXydibQpbKOk9DmBntCvyc2VtG4p2
	 WLq6jQ7+2jG/EqKpBNfdB618xKQahlps431gw/jTMvUfq1kM9JWr45mufy8iDJcmDiH2o
	 aPDUWqv4pxX2tsbcDzj8W9Go7gYEage7H7+zsgA83PlSyeR2czCGqq5m89Wh8t/bzoTTa
	 OwARVGIw9LwhdSZw3L3pDjyDAoaP3Jh+xyg8qiNJ1oKF3zQwJWKRYtlsxJJk+F67xBz3+
	 c+uF3TL3i8v75dEItfPGeYxAeRoXZzyjpH3AHmBInymS6WLizeH5vWBdG6bBHgdHqFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODmDTKl+;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3CA1606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 03:02:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3CA1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODmDTKl+
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b7bec38038so23647367b3.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797649375; x=1798254175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eh4KCHXfrClStQKemp4sj0VtcbKkuS6OyMvNs2/joI8=;
        b=ODmDTKl+/IwCoPpF2r6HPBCj1QcjMA3ElKVeCCK7IZ/z3TJPuxZwNmY5JQcxRuho8f
         HXPITWTQ3z5K3jsCDUM1/MGDddPZawqiHbIUTirZnoTmSmrNvGWIMr4qrbZNuQNAzZX9
         bB9kDNMywSlkIMx8ARwWHeDG0AxuA7pHKqeYp9a89tucxKfZxkSiZwZVZvnC601nr9Xc
         VLyubbQ/fOUUBLWzTZ1IOTBu4MdXesEPtvqWtiIsyKlYrts5VMUnMlDh/in8K+eJVA2a
         pE+FslOF3mUU0xOq+LTrI48U9r8dueUGdqNFXaeMIwpkJET66KBS8sKYvO11HwYZJzzB
         Xqdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797649375; x=1798254175;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eh4KCHXfrClStQKemp4sj0VtcbKkuS6OyMvNs2/joI8=;
        b=giPDqxff3jMahVRomoP7bc8EBiWX5bBTVAVpoM5V5hWU6dy7T9fH2hcbRc5hUMykhY
         SWQYwye4Of9dm38Y7W4xPiErKT0upLvnzNDlunnIKKdpZPeXbQQi0UrccjCfmrvPSAgV
         98PM+UQtUbIf8r24Y7pNPaMs0WrbfUmZnX05AQy7rn8F5q43hUlGDH7xgrISVxrA1IGs
         +sWL8cXjeEZdvo0CTDuZMk2QsT3x00V3Atg8lU/uSzZPRgHXho66EN3S4YpePv24Nx+s
         3dLiDLn4Xs7sujpzo4mTCroLlayuQdzCMuyYO32ZqaRyuMWmADI/T+jqKNnpUtAvl186
         uErw==
X-Forwarded-Encrypted: i=1; AL+hErFEPtcm7Vmg3ys+TowM/L76ny1uH63aWUGLzjT+1L95hiqeXj1f51S2z/LPpmNdaRBjvYG/67JicX23SGU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHqlYE41KJJ5XIS4PZ1MvEEkgs47uuBWRYXb+eJOti5FkAs8kL
	L7ZtcPdN7qr+6pG2c7F/SO99HPpMRP4OJP9/v9IwyPRjUfVQIkYCJoEc
X-Gm-Gg: AZFdTZcOEyDlV7K8xNZ3iPbMtn51T3PuPNtqGBaHvWsel6mHuJ9UMszKuVJoLSmNbSe
	0rljkqUGsnJohN0PqYsGpTqBmpWLxaoJhQ8CZV/GvVdstPPqARWB4RiRhyqsDd4/kjCHmESuV+u
	0GsugBGI3FNaeJvUXamaPBtMyaMlhzAvEPd8QIaALeYpWqPeajcwFK9MgI5lJUnQIR7QLYJiJc4
	ttkHr8M28gKU8ufrF0MFi/W03i6vCvemfY4EohdFALunxpwuEGa7xozfbbA/6tQkIckQ/K7YQqW
	N6wrlNVs7Eot1cXhrCSJKGQ2awzed6vf7weX3W8tMKFcycP+Hrpl4rPlSsmqDGcWOJhApPC9xfh
	STyex+mmtWlZQj4knqpLEaun1zFJmrQtle7dFSrbN2QEJE7AUmxPB7BRKyjRL8BuRLdwhtHS4zy
	97JfYxjWRhXBvrIJc8xN5F/QZmbniKtAb5hK8U705dRH0ZplEh6/lDQKbkW1EDcHMvW7fdieN2o
	DRR+bjKXLg9ZNBOY2fO0F+wy8VVuou6kGfhH0Kgws5fK3vFxARrog0gD2NYaS2m/nt7cvyMmQW2
	M2vb7KygRXH7PMKSStPEWB8m1IWTzPBdWrI00wp0yXo8f9/qtP4PnPG52Om8in5DzKODcvKR7/O
	evOsgG2HAzecePjnSSAzyJT+BJoJHml+CPPrh4m4QIllvs5Tarj1U6AZlR1Hpfhab
X-Received: by 2002:a05:690c:580c:b0:8b7:dfc8:d318 with SMTP id 00721157ae682-8b8e4e07396mr1027697b3.39.1797649374727;
        Fri, 18 Dec 2026 19:02:54 -0800 (PST)
Received: from codey.elf-ladon.ts.net ([2600:1700:22f5:3930::a])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ecb6f3sm3559587b3.29.2026.12.18.19.02.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:02:54 -0800 (PST)
From: Lalit Maganti <lalitmaganti@gmail.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Ian Rogers <irogers@google.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Samuel Wu <wusamuel@google.com>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lalit Maganti <lalitmaganti@gmail.com>
Subject: [PATCH v4 0/4] perf python: Add a script to open profiles in the Perfetto UI
Date: Sat, 19 Dec 2026 03:02:46 +0000
Message-ID: <20261219030250.741496-1-lalitmaganti@gmail.com>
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
 - --call-graph dwarf recordings, with and without pipe mode
v1 was tested on x86 and arm64, v2 to v4 again on x86.

Changes in v4, from sashiko's review of v3:
 - Type the output file as IO[bytes] and serve the trace with a read
   and write loop instead of shutil.copyfileobj(). v3 failed to type
   check with older mypy versions, which the build runs if installed:
   1.0 (Debian 12) and 1.9 (Ubuntu 24.04).
 - Close the compressor even if opening the perf.data file fails
 - Open the UI through a launch page in a private directory, as gecko.py
   does, so the random path is not on the browser's command line
 - Write the trace to a temporary file next to the output, only readable
   by its owner like perf.data, and rename it into place. This replaces
   the copy from /tmp, and the server sends the trace from that open
   file instead of opening the output again by name.
 - Time out stalled connections to the server after 10 seconds

Changes in v3, all from sashiko's review of v2:
 - Convert to a temporary file and only write the output once that has
   succeeded. A failed conversion no longer deletes an existing file, and
   a recording without samples leaves no empty file behind.
 - Serve the trace at a random path, as gecko.py does, and stream it
   instead of reading it into memory
 - Update the process and thread names on every sample, so a process
   that renames itself or a reused pid gets the latest name
 - Print an error instead of a traceback when port 9001 is in use or on
   Ctrl-C
 - Build the process tree in a bytearray
 - Test: check that the trace has the compression asked for, and
   decompress it to a file instead of piping it into grep -q, which can
   make Python fail with BrokenPipeError
 - Rebase on perf-tools-next, which now has the DWARF fix

Changes in v2:
 - Rename the new callchain_node attribute to is_kernel (Namhyung)
 - Treat a pid or tid of -1 as missing: the perf module reports them as
   signed, so the 0xffffffff check never matched (sashiko)
 - Drop the Assisted-by tags (Namhyung)
 - Rebase on perf-tools-next

v3: https://lore.kernel.org/linux-perf-users/20261216044632.519985-1-lalitmaganti@gmail.com/
v2: https://lore.kernel.org/linux-perf-users/20261207161601.1483420-1-lalitmaganti@gmail.com/
v1: https://lore.kernel.org/linux-perf-users/20261115003916.1873857-1-lalitmaganti@gmail.com/

[1] https://github.com/google/perfetto/blob/main/protos/perfetto/trace/profiling/stack_sample.proto

Lalit Maganti (4):
  perf python: Add is_kernel attribute to callchain_node
  perf python: Add clockid attribute to session
  perf python: Add perfetto script to open profiles in the Perfetto UI
  perf python: Compress the traces of the perfetto script

 tools/perf/python/perf.pyi                |   2 +
 tools/perf/python/perfetto.py             | 741 ++++++++++++++++++++++
 tools/perf/tests/shell/script_perfetto.sh | 116 ++++
 tools/perf/util/python.c                  |  17 +
 4 files changed, 876 insertions(+)
 create mode 100755 tools/perf/python/perfetto.py
 create mode 100755 tools/perf/tests/shell/script_perfetto.sh


base-commit: 8b2841121e9c8b4a69d4e2c2527a287c95ee7453
-- 
2.56.1

