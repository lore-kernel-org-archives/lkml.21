Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866135;
	b=l8IegGZ/Zo+gbUttlFJsveIbXyhOQ8AvC3QKa71yL7YHe1LySCSG2YMd+o8YHOysJAAv
	 qdr9cTynr5ha3BkZnaGSgkXItM0zDVSziAiaXmnb/qWN3A9Tke8oPXsIf/q1YEZ56cEo+
	 BQBVp4faLsx6P2iGSMojswh7vsMP9F7uQZ396onCNbVH5kVSxarta4QKnhfu4ZYrCGMgg
	 5kozDJuB7a2MBsBOLkxSSeUX0lnDmQP6z0oxNAFYYZQJcAz2FmCIaAtOJRg955mIgcZWg
	 wqWyWPMThqh6G6dGG+dabMxrxb5O1tYSgxUuikpn1NtggFc0iiFl6Q0Ephy0B/7dc9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866135;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=Ejfdvzfk1jpXRGNRg8U8vQiD/LPpRTToO4g7i5AsejY=;
	b=mW4sAI+4ocQioG0ctvgg+DoOEcDVG6NByp5/z74ttFlFegGbSSks1fWNCXuhUvmw+SeH
	 y7B/gYXPj1LERJ+UwJ2HTe7///HPibJSYj+eH7fPFbtqBCQmHuub0eL0HMwlmsleKE0z3
	 9Rb/mdTvJpnHr7cTBa31yJC4X3an3Weu4gXe/AdK1/RTsHwvB7BcXdEwywSYDO439Rjh0
	 ERCzqxcJTasK1nscMk4XTCFl6DK8qhBUqrUthbeiAYse3qTASucD9p4n3F0sXdd3HiZCm
	 47R9ircBmaIHsIR7ULvfJR4xZkYQtpZFbHKm5x95VDTUA/TQV2hKdNTLFttSxk7DBPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pw1bLnzj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2076B606A337;
	Mon, 21 Dec 2026 15:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pw1bLnzj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D9F91F000DD;
	Mon, 21 Dec 2026 15:15:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797866135;
	bh=Ejfdvzfk1jpXRGNRg8U8vQiD/LPpRTToO4g7i5AsejY=;
	h=Date:From:To:Cc:Subject;
	b=Pw1bLnzjXWwaPoYzVyKwNrKSeTgVn3HbDVwa3MqrqQzW5gQCf6rl8hnXK7tXo1qFn
	 qc9l0AddY++3AVKHxk2ZCxMXqSdvRItsE0D3f38tj1UfbRG0CQNrgUXDOFw9wJ7aUo
	 dEbK9PjLbljbtm13GEVG0O15lFSfaDrNEPGfkQucQ5IG14neooSv36vr1/2jOVzP4r
	 DMI37zYuDTbxMHnoXnF4AWoKV0aiB0fOgFKUwXSad4lquj/kZWAKExMNX+vnelf5U4
	 QvTgUVlehmpP6uWT/TTRxuLXnKXdJUF4POXHEc+lx/1XibfANNzTQ7hzsK0QauvB+G
	 9oy2xKo1xXJHg==
Date: Mon, 21 Dec 2026 15:15:30 +0000
From: Mark Brown <broonie@kernel.org>
To: Ian Rogers <irogers@google.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@kernel.org>,
	"H. Peter Anvin" <hpa@zytor.com>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: build failure after merge of the tip tree
Message-ID: <aylCkn1X_T8YKDMU@sirena.org.uk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="PSMrcEssHVKT9d+H"
Content-Disposition: inline


--PSMrcEssHVKT9d+H
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

After merging the tip tree, today's linux-next build (arm64 perf)
failed like this:

tests/event-times.c: In function 'open_core_pmu_event_opts':
tests/event-times.c:331:13: error: too few arguments to function 'perf_pmus=
__num_core_pmus'
  331 |         if (perf_pmus__num_core_pmus() <=3D 1) {
      |             ^~~~~~~~~~~~~~~~~~~~~~~~
In file included from tests/event-times.c:24:
/tmp/next/build/tools/perf/util/pmus.h:219:5: note: declared here
  219 | int perf_pmus__num_core_pmus(struct perf_pmus *pmus);
      |     ^~~~~~~~~~~~~~~~~~~~~~~~
tests/event-times.c:335:20: error: too few arguments to function 'perf_pmus=
__supports_extended_type'
  335 |         } else if (perf_pmus__supports_extended_type()) {
      |                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/tmp/next/build/tools/perf/util/pmus.h:228:6: note: declared here
  228 | bool perf_pmus__supports_extended_type(struct perf_pmus *pmus);
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
tests/event-times.c: In function 'test__event_times_hybrid':
tests/event-times.c:513:24: error: too few arguments to function 'perf_pmus=
__num_core_pmus'
  513 |         int max_pmus =3D perf_pmus__num_core_pmus();
      |                        ^~~~~~~~~~~~~~~~~~~~~~~~
/tmp/next/build/tools/perf/util/pmus.h:219:5: note: declared here
  219 | int perf_pmus__num_core_pmus(struct perf_pmus *pmus);
      |     ^~~~~~~~~~~~~~~~~~~~~~~~
tests/event-times.c:533:44: error: passing argument 1 of 'perf_pmus__scan_c=
ore' from incompatible pointer type [-Wincompatible-pointer-types]
  533 |         while ((pmu =3D perf_pmus__scan_core(pmu)) !=3D NULL && nr_=
pmus < max_pmus) {
      |                                            ^~~
      |                                            |
      |                                            struct perf_pmu *
/tmp/next/build/tools/perf/util/pmus.h:137:57: note: expected 'struct perf_=
pmus *' but argument is of type 'struct perf_pmu *'
  137 | struct perf_pmu *perf_pmus__scan_core(struct perf_pmus *pmus, struc=
t perf_pmu *pmu);
      |                                       ~~~~~~~~~~~~~~~~~~^~~~
tests/event-times.c:533:23: error: too few arguments to function 'perf_pmus=
__scan_core'
  533 |         while ((pmu =3D perf_pmus__scan_core(pmu)) !=3D NULL && nr_=
pmus < max_pmus) {
      |                       ^~~~~~~~~~~~~~~~~~~~
/tmp/next/build/tools/perf/util/pmus.h:137:18: note: declared here
  137 | struct perf_pmu *perf_pmus__scan_core(struct perf_pmus *pmus, struc=
t perf_pmu *pmu);
      |                  ^~~~~~~~~~~~~~~~~~~~
tests/event-times.c: In function 'pick_pmu_and_other_cpu':
tests/event-times.c:639:13: error: too few arguments to function 'perf_pmus=
__num_core_pmus'
  639 |         if (perf_pmus__num_core_pmus() > 1 && pmu->cpus &&
      |             ^~~~~~~~~~~~~~~~~~~~~~~~
/tmp/next/build/tools/perf/util/pmus.h:219:5: note: declared here
  219 | int perf_pmus__num_core_pmus(struct perf_pmus *pmus);
      |     ^~~~~~~~~~~~~~~~~~~~~~~~
tests/event-times.c: In function 'test__event_times_mux_migration':
tests/event-times.c:776:44: error: passing argument 1 of 'perf_pmus__scan_c=
ore' from incompatible pointer type [-Wincompatible-pointer-types]
  776 |         while ((pmu =3D perf_pmus__scan_core(pmu)) !=3D NULL) {
      |                                            ^~~
      |                                            |
      |                                            struct perf_pmu *
/tmp/next/build/tools/perf/util/pmus.h:137:57: note: expected 'struct perf_=
pmus *' but argument is of type 'struct perf_pmu *'
  137 | struct perf_pmu *perf_pmus__scan_core(struct perf_pmus *pmus, struc=
t perf_pmu *pmu);
      |                                       ~~~~~~~~~~~~~~~~~~^~~~
tests/event-times.c:776:23: error: too few arguments to function 'perf_pmus=
__scan_core'
  776 |         while ((pmu =3D perf_pmus__scan_core(pmu)) !=3D NULL) {
      |                       ^~~~~~~~~~~~~~~~~~~~
/tmp/next/build/tools/perf/util/pmus.h:137:18: note: declared here
  137 | struct perf_pmu *perf_pmus__scan_core(struct perf_pmus *pmus, struc=
t perf_pmu *pmu);
      |                  ^~~~~~~~~~~~~~~~~~~~
tests/event-times.c: In function 'test__event_times_pinned_rollback':
tests/event-times.c:1056:44: error: passing argument 1 of 'perf_pmus__scan_=
core' from incompatible pointer type [-Wincompatible-pointer-types]
 1056 |         while ((pmu =3D perf_pmus__scan_core(pmu)) !=3D NULL) {
      |                                            ^~~
      |                                            |
      |                                            struct perf_pmu *
/tmp/next/build/tools/perf/util/pmus.h:137:57: note: expected 'struct perf_=
pmus *' but argument is of type 'struct perf_pmu *'
  137 | struct perf_pmu *perf_pmus__scan_core(struct perf_pmus *pmus, struc=
t perf_pmu *pmu);
      |                                       ~~~~~~~~~~~~~~~~~~^~~~
tests/event-times.c:1056:23: error: too few arguments to function 'perf_pmu=
s__scan_core'
 1056 |         while ((pmu =3D perf_pmus__scan_core(pmu)) !=3D NULL) {
      |                       ^~~~~~~~~~~~~~~~~~~~
/tmp/next/build/tools/perf/util/pmus.h:137:18: note: declared here
  137 | struct perf_pmu *perf_pmus__scan_core(struct perf_pmus *pmus, struc=
t perf_pmu *pmu);
      |                  ^~~~~~~~~~~~~~~~~~~~


Caused by commit

   9ab83cacdf4c ("perf test: Add filtered event enabled time tests to event=
-times")

=66rom the tip tree interacting with

   be5ea9aaebd2 ("perf pmus: Introduce struct perf_pmus and perf_env__pmus(=
)")
   467e655cf9a6 ("perf pmus: Pass struct perf_pmus to scan helpers")

=66rom the perf tree.  I have fixed this up as below and can carry as
needed.

=46rom 1a5d1d64f0805fdd8813520ced0cf64508e09f05 Mon Sep 17 00:00:00 2001
=46rom: Mark Brown <broonie@kernel.org>
Date: Mon, 21 Dec 2026 15:14:02 +0000
Subject: [PATCH] perf: Fix up interaction between perf and tip trees

tests/event-times.c: In function 'open_core_pmu_event_opts':
tests/event-times.c:331:13: error: too few arguments to function 'perf_pmus=
__num_core_pmus'
  331 |         if (perf_pmus__num_core_pmus() <=3D 1) {
      |             ^~~~~~~~~~~~~~~~~~~~~~~~
In file included from tests/event-times.c:24:
/tmp/next/build/tools/perf/util/pmus.h:219:5: note: declared here
  219 | int perf_pmus__num_core_pmus(struct perf_pmus *pmus);
      |     ^~~~~~~~~~~~~~~~~~~~~~~~
tests/event-times.c:335:20: error: too few arguments to function 'perf_pmus=
__supports_extended_type'
  335 |         } else if (perf_pmus__supports_extended_type()) {
      |                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/tmp/next/build/tools/perf/util/pmus.h:228:6: note: declared here
  228 | bool perf_pmus__supports_extended_type(struct perf_pmus *pmus);
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
tests/event-times.c: In function 'test__event_times_hybrid':
tests/event-times.c:513:24: error: too few arguments to function 'perf_pmus=
__num_core_pmus'
  513 |         int max_pmus =3D perf_pmus__num_core_pmus();
      |                        ^~~~~~~~~~~~~~~~~~~~~~~~
/tmp/next/build/tools/perf/util/pmus.h:219:5: note: declared here
  219 | int perf_pmus__num_core_pmus(struct perf_pmus *pmus);
      |     ^~~~~~~~~~~~~~~~~~~~~~~~
tests/event-times.c:533:44: error: passing argument 1 of 'perf_pmus__scan_c=
ore' from incompatible pointer type [-Wincompatible-pointer-types]
  533 |         while ((pmu =3D perf_pmus__scan_core(pmu)) !=3D NULL && nr_=
pmus < max_pmus) {
      |                                            ^~~
      |                                            |
      |                                            struct perf_pmu *
/tmp/next/build/tools/perf/util/pmus.h:137:57: note: expected 'struct perf_=
pmus *' but argument is of type 'struct perf_pmu *'
  137 | struct perf_pmu *perf_pmus__scan_core(struct perf_pmus *pmus, struc=
t perf_pmu *pmu);
      |                                       ~~~~~~~~~~~~~~~~~~^~~~
tests/event-times.c:533:23: error: too few arguments to function 'perf_pmus=
__scan_core'
  533 |         while ((pmu =3D perf_pmus__scan_core(pmu)) !=3D NULL && nr_=
pmus < max_pmus) {
      |                       ^~~~~~~~~~~~~~~~~~~~
/tmp/next/build/tools/perf/util/pmus.h:137:18: note: declared here
  137 | struct perf_pmu *perf_pmus__scan_core(struct perf_pmus *pmus, struc=
t perf_pmu *pmu);
      |                  ^~~~~~~~~~~~~~~~~~~~
tests/event-times.c: In function 'pick_pmu_and_other_cpu':
tests/event-times.c:639:13: error: too few arguments to function 'perf_pmus=
__num_core_pmus'
  639 |         if (perf_pmus__num_core_pmus() > 1 && pmu->cpus &&
      |             ^~~~~~~~~~~~~~~~~~~~~~~~
/tmp/next/build/tools/perf/util/pmus.h:219:5: note: declared here
  219 | int perf_pmus__num_core_pmus(struct perf_pmus *pmus);
      |     ^~~~~~~~~~~~~~~~~~~~~~~~
tests/event-times.c: In function 'test__event_times_mux_migration':
tests/event-times.c:776:44: error: passing argument 1 of 'perf_pmus__scan_c=
ore' from incompatible pointer type [-Wincompatible-pointer-types]
  776 |         while ((pmu =3D perf_pmus__scan_core(pmu)) !=3D NULL) {
      |                                            ^~~
      |                                            |
      |                                            struct perf_pmu *
/tmp/next/build/tools/perf/util/pmus.h:137:57: note: expected 'struct perf_=
pmus *' but argument is of type 'struct perf_pmu *'
  137 | struct perf_pmu *perf_pmus__scan_core(struct perf_pmus *pmus, struc=
t perf_pmu *pmu);
      |                                       ~~~~~~~~~~~~~~~~~~^~~~
tests/event-times.c:776:23: error: too few arguments to function 'perf_pmus=
__scan_core'
  776 |         while ((pmu =3D perf_pmus__scan_core(pmu)) !=3D NULL) {
      |                       ^~~~~~~~~~~~~~~~~~~~
/tmp/next/build/tools/perf/util/pmus.h:137:18: note: declared here
  137 | struct perf_pmu *perf_pmus__scan_core(struct perf_pmus *pmus, struc=
t perf_pmu *pmu);
      |                  ^~~~~~~~~~~~~~~~~~~~
tests/event-times.c: In function 'test__event_times_pinned_rollback':
tests/event-times.c:1056:44: error: passing argument 1 of 'perf_pmus__scan_=
core' from incompatible pointer type [-Wincompatible-pointer-types]
 1056 |         while ((pmu =3D perf_pmus__scan_core(pmu)) !=3D NULL) {
      |                                            ^~~
      |                                            |
      |                                            struct perf_pmu *
/tmp/next/build/tools/perf/util/pmus.h:137:57: note: expected 'struct perf_=
pmus *' but argument is of type 'struct perf_pmu *'
  137 | struct perf_pmu *perf_pmus__scan_core(struct perf_pmus *pmus, struc=
t perf_pmu *pmu);
      |                                       ~~~~~~~~~~~~~~~~~~^~~~
tests/event-times.c:1056:23: error: too few arguments to function 'perf_pmu=
s__scan_core'
 1056 |         while ((pmu =3D perf_pmus__scan_core(pmu)) !=3D NULL) {
      |                       ^~~~~~~~~~~~~~~~~~~~
/tmp/next/build/tools/perf/util/pmus.h:137:18: note: declared here
  137 | struct perf_pmu *perf_pmus__scan_core(struct perf_pmus *pmus, struc=
t perf_pmu *pmu);
      |                  ^~~~~~~~~~~~~~~~~~~~

Signed-off-by: Mark Brown <broonie@kernel.org>
---
 tools/perf/tests/event-times.c | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/tools/perf/tests/event-times.c b/tools/perf/tests/event-times.c
index bb61d3ca52b3d..3498833b5354d 100644
--- a/tools/perf/tests/event-times.c
+++ b/tools/perf/tests/event-times.c
@@ -325,14 +325,15 @@ static int open_core_pmu_event_opts(const struct perf=
_pmu *pmu, pid_t pid,
 		__u32 type;
 		__u64 config;
 	} candidates[3];
+	struct perf_pmus *pmus =3D host_pmus();
 	unsigned long flags =3D perf_event_open_cloexec_flag();
 	int nr_candidates =3D 0;
=20
-	if (perf_pmus__num_core_pmus() <=3D 1) {
+	if (perf_pmus__num_core_pmus(pmus) <=3D 1) {
 		candidates[nr_candidates].type =3D PERF_TYPE_HARDWARE;
 		candidates[nr_candidates].config =3D PERF_COUNT_HW_CPU_CYCLES;
 		nr_candidates++;
-	} else if (perf_pmus__supports_extended_type()) {
+	} else if (perf_pmus__supports_extended_type(pmus)) {
 		candidates[nr_candidates].type =3D PERF_TYPE_HARDWARE;
 		candidates[nr_candidates].config =3D
 			((__u64)pmu->type << PERF_PMU_TYPE_SHIFT) |
@@ -508,9 +509,10 @@ static int test__event_times_hybrid(struct test_suite =
*test __maybe_unused,
 		int fd;
 	} *entries =3D NULL;
 	struct read_times *before =3D NULL, *after =3D NULL;
+	struct perf_pmus *pmus =3D host_pmus();
 	struct perf_pmu *pmu =3D NULL;
 	struct affinity aff =3D {};
-	int max_pmus =3D perf_pmus__num_core_pmus();
+	int max_pmus =3D perf_pmus__num_core_pmus(pmus);
 	int nr_pmus =3D 0, checked_pairs =3D 0;
 	int ret =3D TEST_FAIL;
=20
@@ -530,7 +532,7 @@ static int test__event_times_hybrid(struct test_suite *=
test __maybe_unused,
 	if (!entries || !before || !after)
 		goto out;
=20
-	while ((pmu =3D perf_pmus__scan_core(pmu)) !=3D NULL && nr_pmus < max_pmu=
s) {
+	while ((pmu =3D perf_pmus__scan_core(pmus, pmu)) !=3D NULL && nr_pmus < m=
ax_pmus) {
 		int c;
=20
 		if (!pmu->cpus || perf_cpu_map__is_empty(pmu->cpus))
@@ -636,7 +638,7 @@ static int pick_pmu_and_other_cpu(const struct perf_pmu=
 *pmu,
 	if (*cpu0 < 0)
 		return -1;
=20
-	if (perf_pmus__num_core_pmus() > 1 && pmu->cpus &&
+	if (perf_pmus__num_core_pmus(host_pmus()) > 1 && pmu->cpus &&
 	    !perf_cpu_map__is_empty(pmu->cpus)) {
 		for_each_set_bit(c, aff->orig_cpus, aff->cpu_set_bits) {
 			struct perf_cpu pc =3D { .cpu =3D (int)c };
@@ -765,6 +767,7 @@ static int test_one_pmu_mux_migration(const struct perf=
_pmu *pmu,
 static int test__event_times_mux_migration(struct test_suite *test __maybe=
_unused,
 					   int subtest __maybe_unused)
 {
+	struct perf_pmus *pmus =3D host_pmus();
 	struct perf_pmu *pmu =3D NULL;
 	struct affinity aff =3D {};
 	int tested =3D 0;
@@ -773,7 +776,7 @@ static int test__event_times_mux_migration(struct test_=
suite *test __maybe_unuse
 	if (affinity__setup(&aff) < 0)
 		return TEST_SKIP;
=20
-	while ((pmu =3D perf_pmus__scan_core(pmu)) !=3D NULL) {
+	while ((pmu =3D perf_pmus__scan_core(pmus, pmu)) !=3D NULL) {
 		int err =3D test_one_pmu_mux_migration(pmu, &aff);
=20
 		if (err =3D=3D TEST_FAIL) {
@@ -1045,6 +1048,7 @@ static int test_one_pmu_pinned_blocked_and_rollback(c=
onst struct perf_pmu *pmu,
 static int test__event_times_pinned_rollback(struct test_suite *test __may=
be_unused,
 					     int subtest __maybe_unused)
 {
+	struct perf_pmus *pmus =3D host_pmus();
 	struct perf_pmu *pmu =3D NULL;
 	struct affinity aff =3D {};
 	int tested =3D 0;
@@ -1053,7 +1057,7 @@ static int test__event_times_pinned_rollback(struct t=
est_suite *test __maybe_unu
 	if (affinity__setup(&aff) < 0)
 		return TEST_SKIP;
=20
-	while ((pmu =3D perf_pmus__scan_core(pmu)) !=3D NULL) {
+	while ((pmu =3D perf_pmus__scan_core(pmus, pmu)) !=3D NULL) {
 		int err =3D test_one_pmu_pinned_blocked_and_rollback(pmu, &aff);
=20
 		if (err =3D=3D TEST_FAIL) {
--=20
2.47.3


--PSMrcEssHVKT9d+H
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmspQpEACgkQJNaLcl1U
h9A8dwgAg3qO1SSfh0uC2m5eiCHBtKnCYbrKh2lVSdv5u0qxLdq8PHukXFrF4kUs
mbKNS3xtUtBUwNL/6Z+r5ieJFIQHlZKroLwjekCQsncOmtvf6XfABJm8ST1iVMJT
Mp5L0uXtoI3wmiB4VhxmPbQIjgu47UGW1HcqSihO1a2s+4ucicE/gIp9Ky5b4VVP
GytwUqISZ7jmC3SKTge9G2x/JSMhk6tYsXVcLBF2pHuLfBHDd9W2uNhBmmw4OExS
Pc4rdMzaT4FE+u3srkl+rEIZmfrcRNR58TWFOuMFZwqeoltbSDp3r2z5fSncqmCW
Lzb+uHFU5x6tAj656fF48peZpX6iqA==
=FLsD
-----END PGP SIGNATURE-----

--PSMrcEssHVKT9d+H--
