Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199702;
	b=RJIxbFL3IlrKKz/V3aAdsVRri3i0VWCXTf7+GNqWqedpDcUGS8Uuz1fIMF5WB71j2Naz
	 p28X9iIBMYcjkGPq0n1P/ItTr82VrEjNCxaJ7U9t61znpT2qSRt4aOH+hstyf4FZigESQ
	 KfCGthRlDNvQtjlMYTbiEWedf+Di0xWOPaKvzjGPzcjhjgUVPF0vY93VXtFtXpYZ2wNbv
	 kuOZxkvss6CyIcFKcoTGlZEZjs1oSyNY26mB4DuRgEAmELIKi3FnGP7jJw8bj9ml79icT
	 lwAt0OA34ckLobt/pD2O5X5FI4YAoIEQ0dxFGCzInAPvcTWoIZatQP0wvpOWLBV6SDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199702;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=6o32+qQXNo06z2Ig0yIdaodSshZfhZJgT3DZph1fuq8=;
	b=cUD3Ezh6DQv7kj8S9KZsejfpYjuheO154aql8JDXnTKFR6lF02rVf8vLqQ1PPF7RdExn
	 7KlPHS7SBb1YaIDJ7uG76sApZamg/zrSNuJK+32AL/qDZxTTvcQHWpeDLXyEDuhhrLyjf
	 rShz/AEg2FxjUrGO6IoDnuVX4XPYUzfFTQUpJ4CHZuzjoPLAl1Johl2hN95KzhMySYPb/
	 3ZM9m1NibI+ZD+n2gk/vAPQofSpwaLUgATm13gFZ8b0wRMR/XwX2zUXLxvVGpmAg7hzw5
	 y7GsRaXXgxloOYWHmeLp4QuAlKo3x53RDsAmIYkOZNas1XriN1BdGRzOLdtlmfz+2cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qQcWiU4I;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58226606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58226606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qQcWiU4I
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1383723dfddso898396c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:21:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796199701; x=1796804501; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6o32+qQXNo06z2Ig0yIdaodSshZfhZJgT3DZph1fuq8=;
        b=qQcWiU4Icj0RyWgAHHJj510948Ef7+Js5crLSANJ+oGsiGGXjEA5RIjv/aKfO2u4Pt
         Z6bi6HUW9vOtEZ3eya1AmxMhishcImIiiQJQHwG2pq5rEfanCy16hzjCDMAtETnpJXdQ
         BTD8uWt6oMT+1aFoY6GeDjk17v9g9v9GGm5jjJrNxT9CRBV2QkpQ90UK6F5zC8yVXmje
         C2Bu17MVrTlCzLgJ1Hmyq2MYAuuRPb//7DgMvtAgIeK2WNzRAeCewNvXFO4DfeAkD3N5
         WzvnxMs5rqOITkeGwPVlhb3bxZCoCXy0e3jY41j1A4oS1tp+3okiaOteIAWlrN9hqTCm
         aEHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199701; x=1796804501;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6o32+qQXNo06z2Ig0yIdaodSshZfhZJgT3DZph1fuq8=;
        b=MEUrzvRFGm622pno7L+hiNDbKCd44K5LKf/6eHk0aPLKuJ2tCB8TwX0ooo3e0acBqF
         6tLfFj8c5fXRd0FkSj24umzpOGTS7eurDgdqbxkAxUzvx3RttmZyctFGFCAMRbjPA/zj
         XeEsTw9ZEXFCJKUrKftlkdvolDSrpg0MP3qTLnl2zIslkYP7Yro1TyQyztzPORawk+z1
         dQ+dhhydC7fiTPTe4eywDNIWIP7RpdZ/NuKCUIgnuGNvBeAaQ0uKbiwoAb++bKOMwd3J
         gJUyowZuzHRvUHxnHBp97G0JAkTtLpCknKL8/TZVuqtPeJyHTV3fX6VthbgRoeRa0r/Q
         rP+Q==
X-Forwarded-Encrypted: i=1; AL+hErGmdDxM4DdEqj7dW8GD1cV4yTsb4ugakBcmZUImkrxg02/ygjKLLaYLhWELu0e5sCo7QZbkLHid5/IlxM8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+CVDwR5mEn2knoGfPORhztodzqsiG7PpiFHC89HJ7DyJ436eQK
	zhjqVZ0WokkdKabDZPiSPg3rEZe77G2gOtVs0OF3M6yZwe00CLbaKYrQLxMY356XbxJTsnwcV93
	pbSvp1MfhFQ==
X-Received: from dlgw19-n1.prod.google.com ([2002:a05:701a:cc93:10b0:1b5:7477:ff02])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:2403:b0:1b5:9bdd:5036
 with SMTP id a92af1059eb24-1b59bdd5298mr14445864c88.13.1796199701014; Wed, 02
 Dec 2026 00:21:41 -0800 (PST)
Date: Wed,  2 Dec 2026 00:20:52 -0800
In-Reply-To: <cover.1796199085.git.irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796199085.git.irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <5befc9386d80158e2437ff506a50ac20389427af.1796199085.git.irogers@google.com>
Subject: [PATCH 01/36] perf jevents: Map cpu_lowpower unit and handle
 uppercase 0X hex values
From: Ian Rogers <irogers@google.com>
To: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	Mark Rutland <mark.rutland@arm.com>, 
	Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Dapeng Mi <dapeng1.mi@linux.intel.com>, Zide Chen <zide.chen@intel.com>, 
	Thomas Falcon <thomas.falcon@intel.com>, Chun-Tse Shao <ctshao@google.com>, 
	Lalit Maganti <lalitmaganti@gmail.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Sandipan Das <sandipan.das@amd.com>
Content-Type: text/plain; charset="UTF-8"

Arrow Lake event tables use "Unit": "cpu_lowpower", matching the
kernel PMU name registered in arch/x86/events/intel/core.c, but
unit_to_pmu() only listed cpu_core and cpu_atom, causing cpu_lowpower
events to be emitted with PMU name uncore_cpu_lowpower.

Add 'cpu_lowpower' to unit_to_pmu()'s table, and accept uppercase '0X'
hex prefixes alongside '0x' in is_zero() and canonicalize_value().

Fixes: ba56a910635a ("perf vendor events: Add Arrowlake events/metrics")
Fixes: b8db070f389c ("perf jevents: Drop or simplify small integer values")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 tools/perf/pmu-events/jevents.py | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jevents.py
index 34325e6d7e05..0a361b9bd8be 100755
--- a/tools/perf/pmu-events/jevents.py
+++ b/tools/perf/pmu-events/jevents.py
@@ -313,6 +313,7 @@ class JsonEvent:
           'UMCPMC': 'amd_umc',
           'cpu_core': 'cpu_core',
           'cpu_atom': 'cpu_atom',
+          'cpu_lowpower': 'cpu_lowpower',
           'ali_drw': 'ali_drw',
           'arm_cmn': 'arm_cmn',
           'software': 'software',
@@ -322,7 +323,7 @@ class JsonEvent:
 
     def is_zero(val: str) -> bool:
       try:
-        if val.startswith('0x'):
+        if val.startswith(('0x', '0X')):
           return int(val, 16) == 0
         else:
           return int(val) == 0
@@ -331,7 +332,7 @@ class JsonEvent:
 
     def canonicalize_value(val: str) -> str:
       try:
-        if val.startswith('0x'):
+        if val.startswith(('0x', '0X')):
           return llx(int(val, 16))
         return str(int(val))
       except ValueError:
-- 
2.56.1.915.g69d5ec7298-goog

