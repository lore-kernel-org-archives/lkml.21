Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127683;
	b=cl0zpTg1dtC2Xzx8jn8sAtdGKetI9G1jZDrHxhIgBbawLUU1n5aUD4QQrmxEqpNlabh4
	 zdhBJB8hxT9yuOYcpSLKCt+knRmFlsC3T8eHEVxs+p3LOmytp2q1R406jHOUUyRhS0Y+G
	 QWiRrmYY/VmJLxhCe2iH3BH2QVMQHzXAab1WzesioUXQHP/ozHzhEfr/tkcPmjirJ8fzM
	 pCv8QHHi9Bi5Ss7q0qbJC5V2VFMlFrv1qqw6Yhxc3DWE1Ww2N2/rRM0aBmtP5hnJbwCFE
	 Fs6OhmVwCqmZeHEjtib/3FTTE1Ql+QaRjWJ8GR+EfAGrXN8oF1I8asfXlAlYNeSTpqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Y385tNTX4+gSJNjKBOCNyipBFdUBVkhcy0YVO6G58t4=;
	b=HyIHysBQ/RT3HcSAZXGl8c09z9ZdIG6zDoHL3yW/T4wYepTMzj5F1TYRvfK/L6MxqO15
	 An3ZXk4OSLdNNKXpEFn5c3Yx1VxRimvpNWhX/h6ThgvCorK24lxZE/6XFJtly6Zq1Lb/D
	 uMrA6uquYkUZzqk8yB+bxcGlKdOog8xOM34DTdFGiBt2xPKgeHRvK9r9bSyDbgCtdN8e3
	 q06zXCoIc+oxEXlGxempufRqYIOo52fKOpT7HSCrzvhq3fc1rYQ0+ZSwFtIilJz1DfmN6
	 ij4OoQLplXU4BfbaMnuB0zhHTFZTKNmFgRUhz5K3HdrqE4AKRu2prmnKc7lk4YL52mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JjLFw+7I;
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0308F606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:21:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0308F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JjLFw+7I
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c505ee610feso946392066b.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:21:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796127681; x=1796732481; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Y385tNTX4+gSJNjKBOCNyipBFdUBVkhcy0YVO6G58t4=;
        b=JjLFw+7INzkSB0qxN+wGLJQaR/q4+WQpw5AUZH54ltfm/42ApFTFZ3ifL5rWF48GwH
         R8mntkhJkGLmGSUTDJqsPPjNpcUSzBTiLTKYapt5hY+E6VaoiWTSpjX430YJ+liKJOue
         vx7FsI8BEnCgU7MFhhTGwZ48bUFQNpSnYHN4+CKuK4HXHXNbeK0OQd8rxZMk2wH0qoLN
         A9D7lCE3NsrUMSiSFyUTqkzipF668DHTlfF6JJsHbqv+3sXskkvzC8hEfJmf7Un+asum
         /WjuklxMs2W/jS2/EHf4V2IPbVBKfh5ew9H+yzV3l3UNOqGTX4eAy17pGSxnhHuVqDGT
         fCug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796127681; x=1796732481;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y385tNTX4+gSJNjKBOCNyipBFdUBVkhcy0YVO6G58t4=;
        b=j+C4KexcwG4cPNn9VXevTSTlMR46TJBvs3ZIlLiwgY30iOM1kIR5RAQ4EXmhQ/L29U
         OpkddxNPbBG9H0rORXrWXz2N9ILyKLWQzq222Ax/l2FpTG1QKqkBM4DJSJyNSCYoX7lQ
         XA1X+rpSNlXeIdz3GTcyH4FiOuCsHk1fpbHyrJfzl7r2ScIRPh6ehsoIuuj2vRakzz7Y
         l6zB0N6eHegd4Nuz9NoOlrlV9gr9D7owTwokTnD1fqt70UF1Mk2krcqjQLPCNE2sAyvt
         YxKkCOhFdIImi4yG/bYZEFM7ybTmnLVKicTwyP9b0PpOyxh5Ohprdcj9VFKoY0zapVlz
         8fxQ==
X-Forwarded-Encrypted: i=1; AL+hErG8rqsS2V30C69LeNrMBU9VJRwGUEWpWKsU2VwjuXVpqkwT1zI+QmVhhdHXXtYUuAlRhT7HfjfiV8hM+J0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/eGCVWHbBWQFdW2HWrNeqTt/FgaFyS2BwWpMm58a3wTzJlLx2
	Re7jeWMWnGKzFfM4JFPvuT7OikwDjBBpphXnq46Mv2WKyCBAeRYnz4ItgxoBoSwl6eUipDY0dpK
	evA==
X-Received: from ejcxk7.prod.google.com ([2002:a17:907:d807:b0:c50:acd2:1dde])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:940a:b0:c29:5d41:dfe8
 with SMTP id a640c23a62f3a-c513acbb4a8mr2968344466b.43.1796127681213; Tue, 01
 Dec 2026 04:21:21 -0800 (PST)
Date: Tue, 01 Dec 2026 13:20:54 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAKa7DmsC/13MTQ7CIBhF0a0QxpLwY6VlK6YDoB9K0hYE2mia7
 l20AxOH9yXvbDhD8pCxQhtOsPrsw1yDnRC2dz3fgPihNuaUXxinjERIjsQQl1EXIGEeX6ThhnM
 hWGPbAddjTOD884te+6MTPJZql2P80Qr9wSkUMlWYOmdcZyx3UquVfVijMxAbpskXhc5aUto6K TotcL/vbwr3JMPJAAAA
X-Change-Id: 20261201-perf-populate-only-52b223315c8d
X-Mailer: b4 0.14.3
Message-ID: <20261201-perf-populate-only-v1-1-5053b83e645c@google.com>
Subject: [PATCH] perf bench mem: Add a populate-only mmap function
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Ian Rogers <irogers@google.com>, James Clark <james.clark@linaro.org>
Cc: Ankur Arora <ankur.a.arora@oracle.com>, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Currently, 'populate' instructs the kernel to MAP_POPULATE the buffer.
However, it then executes the fault-in loop of 'demand'. With HugeTLB
(the initial motivation for introducing 'populate'), these accesses were
likely negligible but with 4KB pages over larger ranges (e.g. THP), they
stop being and add unnecessary noise to the timing.

Instead of changing 'populate', which would alter results of invocations
across perf upgrades, introduce a separate function behaving exactly
like 'populate' except that it skips the accesses.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
(Based on my previous refactors for PROT_MTE support [1])

[1]: https://lore.kernel.org/linux-perf-users/20261201-perf-prot-mte-v1-0-4=
dc4e1da7460@google.com
---
 tools/perf/Documentation/perf-bench.txt | 7 ++++---
 tools/perf/bench/mem-functions.c        | 9 +++++++--
 2 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/tools/perf/Documentation/perf-bench.txt b/tools/perf/Documenta=
tion/perf-bench.txt
index fd09f3fc206b..d4cb6f01acb3 100644
--- a/tools/perf/Documentation/perf-bench.txt
+++ b/tools/perf/Documentation/perf-bench.txt
@@ -273,9 +273,10 @@ Specify seed to randomize page access offset (default:=
 0, or not randomized).
 -f::
 --function::
 Specify function to set (default: all).
-Available functions are 'demand' and 'populate', with the first
-demand faulting pages in the region and the second using an eager
-mapping.
+Available functions are 'demand', 'populate' and 'populate-only', with
+the first demand faulting pages in the region, the second using an eager
+mapping, and the third using an eager mapping without accessing it, to
+only time mmap() and the population.
=20
 -l::
 --nr_loops::
diff --git a/tools/perf/bench/mem-functions.c b/tools/perf/bench/mem-functi=
ons.c
index 722aa4189737..c31fd786684b 100644
--- a/tools/perf/bench/mem-functions.c
+++ b/tools/perf/bench/mem-functions.c
@@ -601,7 +601,8 @@ static void *do_mmap_thread(void *arg)
 		if (!dst)
 			goto out;
=20
-		fn(dst, p);
+		if (fn)
+			fn(dst, p);
 		clock_get(&end);
 		diff =3D clock_diff(&start, &end);
 		clock_accum(&data->result, &diff);
@@ -628,7 +629,8 @@ static int do_mmap(const struct function *r, struct ben=
ch_params *p,
 		return -1;
 	}
=20
-	p->populate =3D !strcmp(r->name, "populate");
+	p->populate =3D !strcmp(r->name, "populate") ||
+		      !strcmp(r->name, "populate-only");
=20
 	for (unsigned int i =3D 0; i < nr_threads; i++) {
 		data[i].func =3D r;
@@ -674,6 +676,9 @@ static const struct function mmap_functions[] =3D {
 	  .desc		=3D "Eagerly populated mmap()",
 	  .fn.mmap_op	=3D mmap_page_touch },
=20
+	{ .name		=3D "populate-only",
+	  .desc		=3D "Eagerly populated mmap(), without accesses" },
+
 	{ .name =3D NULL, }
 };
=20

---
base-commit: 4a7008f739a30ee4c22d9f21af362a5128f2628d
change-id: 20261201-perf-populate-only-52b223315c8d
prerequisite-change-id: 20261201-perf-prot-mte-0ffbf9bc2f7a:v1
prerequisite-patch-id: 062745cca4f3a319ae8ebacfa8a641d5cf02c472
prerequisite-patch-id: 301a5edcf22df58fc4fa9466a288bd0710660fea
prerequisite-patch-id: b986231ed3b59095b20a6659d9d2bf844c292a61
prerequisite-patch-id: 4c3a06d6ad0e71f658452d31d38dd5df4bbf417e

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

