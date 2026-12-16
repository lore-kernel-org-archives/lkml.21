Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435581;
	b=AwOiNPydhOft/NE5PK9CqFbv6Xdpi+Jkt9JCV1GTggIWuME47Y0fhpSsaRX9KzQUJT4b
	 u+JfjenAprMMt5O3AOvLN1KtxLavUZ0ZTwTO2ag0p5on41VMnqe8TakX3GcavUfkjvS3X
	 sym2Xr4Ce9HqV8jqTli9MpLJv83TIyisM8u5fl5EJPedJrwxBUdpKBiL1dMrKczHnUp89
	 JXKpbZQy1UXydQVc9zipImxIj0rP2gxvR8n3qTrmlkPZvCA9HwtPhSddLGtzcF2azFBgI
	 tCfP5BbGv9YZv9L3aFCVFCaMI3IcQ9KNKMUaJU3kHSxvKALYmqnJkX/FA+PLhTmUzgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435581;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=EtV6djFPURZ62cKGXeuRvRSbWexzsJ4f2H9xUXUSLeA=;
	b=DwjP61hK8VwyDLhb8sKd6xfzefUly1MoH4oWeGPQPWSvwCsFaAOOiJW742V9NGQhi+A+
	 s1e9A4BtcZrRsKc6t3FpcnuVJdEmUFkMFSSgJcm5MM/zSW4TSNLMWS+6xmLUkrCOheMfd
	 NoJuXMItVymSJrWU+TOaWiAovOe4P/8MpryUx5fL1Ul74PZY9lbtEbJL6BxqSdZuit5C/
	 d42HJ8C/LUn3clG+o9GY4NWcKeWFfPtATWFJt5vnhFhQVzDmGGki5C6Xz3eczxhb2ECnU
	 M6eXU+eK7TDPZRm56rDIYckA6sY+7sOR6d0lp7/71MBb7gWEF9QpmC+Bgc/kQzutDng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=gbMjfBvN;
	arc=none smtp.remote-ip=109.224.244.16
Received: from mail-24416.protonmail.ch (mail-24416.protonmail.ch [109.224.244.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F3C606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:39:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F3C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=gbMjfBvN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1797435569; x=1797694769;
	bh=EtV6djFPURZ62cKGXeuRvRSbWexzsJ4f2H9xUXUSLeA=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=gbMjfBvNbtLCwqgvv/T4oG1WUxM8cXf1duHcghwL2YoO2k4LPh1jtBFCL6h1Jqdc9
	 OmV5gHf1ivKT2AkeMtS+RWDSU0XxC08kLxfqOKFUG5yO3VKBb9/u86nQUIy6RxLCz5
	 /9/0WNOB8y7XQ6dsd4nY1t5j5DLU7kzFqWG5Qru4dv69iA9U3EBCqKYyJELemzyyFK
	 72LOp7rrhSxIa50SPZs3lAa8NLBoJOXwWf8A1YtuhrYbOD7xi7oYkUq+v2qS8BskFi
	 mGMIVDV/t5ciBCbVyo8bmzNg++zcTroED0PItf4l7y8f7A/SwQcjgfmls2pOjnSwo6
	 jK+KF98DBAbTw==
Date: Wed, 16 Dec 2026 15:39:26 +0000
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, Rodrigo Siqueira <siqueira@igalia.com>, Alex Deucher <alexander.deucher@amd.com>, =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Zaeem Mohamed <zaeem.mohamed@amd.com>, Ovidiu Bunea <ovidiu.bunea@amd.com>, Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>, Duncan Ma <duncan.ma@amd.com>, Alex Hung <alex.hung@amd.com>, Charlene Liu <charlene.liu@amd.com>, Roman Li <Roman.Li@amd.com>
From: Ali Burak Sert <lckt0@protonmail.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Ali Burak Sert <lckt0@protonmail.com>
Subject: [PATCH v2 1/3] drm/amd/display: Don't treat a failed IPS exit as complete
Message-ID: <20261216-dmub-bound-waits-v2-1-2dbea3e09f00@protonmail.com>
In-Reply-To: <20261216-dmub-bound-waits-v2-0-2dbea3e09f00@protonmail.com>
References: <20261216-dmub-bound-waits-v2-0-2dbea3e09f00@protonmail.com>
Feedback-ID: 43716506:user:proton
X-Pm-Message-ID: cc4a2ee6329a7b91ef82c61c414589d4ac72800d
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

[Why]
dc_dmub_srv_exit_low_power_state() waits twice for DMCUB to report the
hardware as powered up, through dc_dmub_srv_is_hw_pwr_up(dc_dmub_srv,
true). If that fails it only hits ASSERT(0), and
dc_dmub_srv_apply_idle_power_optimizations() then clears idle_allowed as
if the exit had succeeded. Later hardware accesses skip the exit
sequence and touch DCN while it may still be powered down.

On ASICs that set debug.disable_timeout (DCN 3.5, 3.6, 4.2 and 4.2b)
the wait cannot fail today, because it retries until DMCUB answers. The
next patch bounds that wait, which makes this failure path reachable.

[How]
Return whether the hardware was reported as powered up. If it was not,
leave idle_allowed set so that the next hardware access runs the exit
sequence again. The existing comment already notes that the sequence is
safe to run more than once.

Nothing changes when DMCUB powers up normally.

Signed-off-by: Ali Burak Sert <lckt0@protonmail.com>
---
 drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c | 27 +++++++++++++++++++++---=
---
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c b/drivers/gpu/drm=
/amd/display/dc/dc_dmub_srv.c
index 220e3fc34..6ce01b1c6 100644
--- a/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c
+++ b/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c
@@ -1508,13 +1508,18 @@ static void dc_dmub_srv_notify_idle(const struct dc=
 *dc, bool allow_idle)
 =09=09dc_dmub_srv->needs_idle_wake =3D true;
 }
=20
-static void dc_dmub_srv_exit_low_power_state(const struct dc *dc)
+/*
+ * Returns false if DMCUB did not report the hardware as powered up, in wh=
ich
+ * case the caller must not consider idle exited.
+ */
+static bool dc_dmub_srv_exit_low_power_state(const struct dc *dc)
 {
 =09struct dc_dmub_srv *dc_dmub_srv;
 =09uint32_t rcg_exit_count =3D 0, ips1_exit_count =3D 0, ips2_exit_count =
=3D 0, ips1z8_exit_count =3D 0;
+=09bool powered_up =3D true;
=20
 =09if (!dc->ctx->dmub_srv || !dc->ctx->dmub_srv->dmub)
-=09=09return;
+=09=09return true;
=20
 =09dc_dmub_srv =3D dc->ctx->dmub_srv;
=20
@@ -1600,8 +1605,10 @@ static void dc_dmub_srv_exit_low_power_state(const s=
truct dc *dc)
 =09=09=09=09=09ips_fw->signals.bits.ips1_commit,
 =09=09=09=09=09ips_fw->signals.bits.ips2_commit);
=20
-=09=09=09=09if (!dc_dmub_srv_is_hw_pwr_up(dc->ctx->dmub_srv, true))
+=09=09=09=09if (!dc_dmub_srv_is_hw_pwr_up(dc->ctx->dmub_srv, true)) {
 =09=09=09=09=09ASSERT(0);
+=09=09=09=09=09powered_up =3D false;
+=09=09=09=09}
=20
 =09=09=09=09DC_LOG_IPS(
 =09=09=09=09=09"resync inbox1 (ips1_commit=3D%u ips2_commit=3D%u)",
@@ -1631,8 +1638,10 @@ static void dc_dmub_srv_exit_low_power_state(const s=
truct dc *dc)
 =09=09}
 =09}
=20
-=09if (!dc_dmub_srv_is_hw_pwr_up(dc->ctx->dmub_srv, true))
+=09if (!dc_dmub_srv_is_hw_pwr_up(dc->ctx->dmub_srv, true)) {
 =09=09ASSERT(0);
+=09=09powered_up =3D false;
+=09}
=20
 =09DC_LOG_IPS("%s exit (count rcg=3D%u ips1=3D%u ips2=3D%u ips1z8=3D%u)",
 =09=09__func__,
@@ -1640,6 +1649,8 @@ static void dc_dmub_srv_exit_low_power_state(const st=
ruct dc *dc)
 =09=09ips1_exit_count,
 =09=09ips2_exit_count,
 =09=09ips1z8_exit_count);
+
+=09return powered_up;
 }
=20
 void dc_dmub_srv_set_power_state(struct dc_dmub_srv *dc_dmub_srv, enum dc_=
acpi_cm_power_state power_state)
@@ -1737,17 +1748,21 @@ void dc_dmub_srv_apply_idle_power_optimizations(con=
st struct dc *dc, bool allow_
 =09if (!allow_idle) {
 =09=09dc_dmub_srv->idle_exit_counter +=3D 1;
=20
-=09=09dc_dmub_srv_exit_low_power_state(dc);
 =09=09/*
 =09=09 * Idle is considered fully exited only after the sequence above
 =09=09 * fully completes. If we have a race of two threads exiting
 =09=09 * at the same time then it's safe to perform the sequence
 =09=09 * twice as long as we're not re-entering.
 =09=09 *
+=09=09 * If DMCUB did not report the hardware as powered up, idle is
+=09=09 * left allowed so that the next hardware access runs the exit
+=09=09 * sequence again instead of assuming it succeeded.
+=09=09 *
 =09=09 * Infinite command submission is avoided by using the
 =09=09 * dm_execute_dmub_cmd submission instead of the "wake" helpers.
 =09=09 */
-=09=09dc_dmub_srv->idle_allowed =3D false;
+=09=09if (dc_dmub_srv_exit_low_power_state(dc))
+=09=09=09dc_dmub_srv->idle_allowed =3D false;
=20
 =09=09dc_dmub_srv->idle_exit_counter -=3D 1;
 =09=09if (dc_dmub_srv->idle_exit_counter < 0) {

--=20
2.56.1



