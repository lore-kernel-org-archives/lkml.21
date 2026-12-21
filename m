Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882387;
	b=hlORCU6ouoRS4ouXyxRFIQE8uvp+iRGSOeplR+InyRFk7RvBvEBe0nluu9E5O3sewoar
	 UMND5yfMI50lJXOdlYvKCyH1xMUJpd+G3JgPbol1hpAWbirKy7d5ucsmOdujJ6xrdkZ5G
	 AV2CyTBQDwbdsO/gG1egtg427epFt5KaGX1VRQ+1QYqP1foxcPf6i5R0DZYBVCgXy3gfK
	 o4PD61so5kEx4SqRKrtqtKpLJtCo5xP/PooncUSmO22alNr+fPGgO/d/qqmW+Jy7HU1To
	 eXjfWlGgKIdzj6HI/eFjSZUjJkG7QQbHpXaUjUm8ZjbKt22k1Hyj/OmRW3n0HI9nzOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=mwugsF4vdthqN/vA2Yb9JZjT050yyL/2F5BvDNxzuOE=;
	b=uurWRyD1oeECC0jp+WicUTVfBfYItzJpOCZPTboxK9C+5oqm+3otVzicstNI4KjtVb3U
	 +0Scn5ZtvrMmwUCFXVWiQOXozL+SkJQpIX72GSVY4Pa33d5UUsVUa9JDZfcUwyPvVjI5A
	 OpJKCwk1B2CeqU/91gHwMPiK6AGfO8u9gABpdnSwWkqLMZcy4oCQ3VuLkI9x7JBTHBiUO
	 k2ZVjeiMBtDJddM7MikAusrYWnbD3WCD+z3o4HzQ8gBbGShyUzMK+RUcgQgBuQ5s4XzVs
	 P3BY00QTOj8XizXxcwFX7HlV/j9axqLrvJkHpcVLfse/ZL69C+/kxRSsDB6BEMuBwmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--brianvv.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fhvJwECX;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED41D606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED41D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--brianvv.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fhvJwECX
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-5804260511fso18511b6e.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797882386; x=1798487186; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mwugsF4vdthqN/vA2Yb9JZjT050yyL/2F5BvDNxzuOE=;
        b=fhvJwECXumCTYraJlQ6bdS2Ks7zgbgVPmQz3NNUaHvGDbR+M6WBVivHsdPyrsXrZ66
         MwcffCpzaSy7qECuKWqAguFFFpdFJ2DPm54IlCa5Js8CWyhb12XCrFAH7juB3keLIuIa
         D348EmWb1WylDJMSPBhab1ayoXyiDduCcxtKkoiO630ffPR7AkYYqwMH8FVq0A5sPn0/
         3XhLUU22AHOPLbS02KbU2XJgODPFLfRHJWkf+u4XxX6m1RRU713Nqk7967K5Z+Mt4lwg
         1cbd2aK3AKmog7DgxWzldz2Y/nEcHtGJQiWQRM1vzYVkn8TujPaY/zIQQ/d+S25Qoeir
         1rtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882386; x=1798487186;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mwugsF4vdthqN/vA2Yb9JZjT050yyL/2F5BvDNxzuOE=;
        b=ks0tKBELag/AyX4w91wzDU0xDjqIH3Oq4cfmFf0MiH6AV8CendXCpVa5uCU2A0Kx9L
         Y/qtaKq/HeqB4PwoZNRcQliuFgj6DdOsmXtVbjAOnMDojsLi9SkN9UIfZWCvJ/H1qJ8a
         5AhLrP0gdLwZKOnNPHKDUZHAFaofM011S5ajZRa6Qu/kKuYUdrBKIsrusRp/nLGMG1m1
         6kJrI/CWYy1tG3CfeJcMTMVv6w/hxTfLaEOoGyB92G1TwP7xEkLNKWZj0kEANHZXqq9A
         AVY2uzlnCiKBnRk8zmaey+PKDDDQdtwtTBaw8C+hVi6Utvh7uPfUoy6+gnwTm4Vg//b4
         ip5A==
X-Forwarded-Encrypted: i=1; AL+hErEZ1p3XDHo3iRmcSwD1slJKrKLugkfT0EpwTjnmi7GdHTg2BVofbU4g/kgTULg6H95QT5XfJhhuYdEzlx8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZsA+Ksoj8BiyAri8OnbQxT2CzBD03PCfRaEaCdz0dm2T2Ta6+
	R/ox6MACtcEV8QdKcLn82pnilT8cNsmugD5ALiJHlqxQFsNreFrnjz5OgU09EpIDf85SOVkbaS8
	U6SLYthiosQ==
X-Received: from ilben3-n1.prod.google.com ([2002:a05:6e02:5103:10b0:555:6530:e88b])
 (user=brianvv job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:538d:b0:587:322c:e3e5
 with SMTP id 5614622812f47-587322ce7damr4286029b6e.4.1797882385734; Mon, 21
 Dec 2026 11:46:25 -0800 (PST)
Date: Mon, 21 Dec 2026 19:46:22 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221194622.948378-1-brianvv@google.com>
Subject: [PATCH net v3] idpf: wait for the reset completed state in idpf_check_reset_complete()
From: Brian Vazquez <brianvv@google.com>
To: Brian Vazquez <brianvv.kernel@gmail.com>, Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org
Cc: Madhu Chittim <madhu.chittim@intel.com>, Joshua Hay <joshua.a.hay@intel.com>, 
	linux-kernel@vger.kernel.org, David Decotigny <decot@google.com>, Li Li <boolli@google.com>, 
	Emil Tantilov <emil.s.tantilov@intel.com>, Brian Vazquez <brianvv@google.com>, 
	Paul Menzel <pmenzel@molgen.mpg.de>, Aleksandr Loktionov <aleksandr.loktionov@intel.com>, 
	Samuel Salin <Samuel.salin@intel.com>
Content-Type: text/plain; charset="UTF-8"

PFGEN_RSTAT[1:0] / VFGEN_RSTAT[1:0] (PFR_STATE / VFR_STATE) encode the
function reset progress as a 2-bit state, not a flag. From the IDPF
specification [1], "PF Reset Status - PFGEN_RSTAT":

  00b - reset in progress
  01b - reset completed, written by the control plane
  10b - function active, written by the control plane once the function
        has completed VIRTCHNL2_OP_VERSION
  11b - reserved

The "Function Level Reset" chapter of the same document has the driver
poll the register until it reads 01b before re-initializing.

idpf_check_reset_complete() tests (reg_val & rstat_m) as a boolean, with
rstat_m = GENMASK(1, 0), so any non-zero state is taken as "completed",
although only 01b carries that meaning.

That only works if hardware moves the field to 00b as soon as the reset
is triggered. On the Intel IPU E2100 (8086:1452) it does not: PFSWR
transitions PFR_STATE to 00b only when the field currently reads 01b.
When the function is active (10b) the field keeps its value until the
control plane finishes the reset and writes 01b, which takes a few
hundred milliseconds.

Consequently, on a hard reset of an active function
(IDPF_HR_FUNC_RESET) the first poll sees 10b, returns immediately, the
driver re-creates the mailbox and sends VIRTCHNL2_OP_VERSION while the
reset is still being processed. The control plane tears the mailbox
down underneath it, VERSION is never answered, and the driver sits in a
60 second virtchnl timeout (-ETIME) before going through a second hard
reset which then succeeds.

An FLR on an active PF is enough to reproduce it:

  # echo 1 > /sys/bus/pci/devices/0000:01:00.0/reset

  [  299.685030] idpf 0000:01:00.0: HW reset detected
  [  299.715710] idpf 0000:01:00.0: Device HW Reset initiated
  [  362.916087] idpf 0000:01:00.0: Device HW Reset initiated
  [  364.318246] eth0: (slave eth1): link status definitely up, ...

Nothing is logged during the 63 seconds; the timeout is silent on this
path.

Make idpf_check_reset_complete() wait for the state to be exactly 01b.
This is the stricter reading of the register definition and it does not
depend on how the field got to its current value: functions that are
still in progress (00b) or active (10b) keep polling until the control
plane reports completion.

With the change the same FLR results in a single reset and the link is
back after 1.5 seconds:

  [  206.856635] idpf 0000:01:00.0: HW reset detected
  [  206.887106] idpf 0000:01:00.0: Device HW Reset initiated
  [  208.368721] eth0: (slave eth1): link status definitely up, ...

[1]
https://github.com/oasis-tcs/idpf-specification/blob/main/idpf_specification.md

Fixes: 8077c727561a ("idpf: add controlq init and reset checks")
Reviewed-by: Emil Tantilov <emil.s.tantilov@intel.com>
Reviewed-by: Paul Menzel <pmenzel@molgen.mpg.de>
Reviewed-by: Li Li <boolli@google.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Tested-by: Samuel Salin <Samuel.salin@intel.com>
Signed-off-by: Brian Vazquez <brianvv@google.com>
---
v3: retarget to net (was iwl-net); collect Reviewed-by/Tested-by. No code
    change.
v2: https://lore.kernel.org/intel-wired-lan/20261009181553.582029-1-brianvv@google.com/
    reference the IDPF spec, name the device and add an FLR reproducer
    with before/after (Paul); collect Reviewed-by tags. No code change.

 drivers/net/ethernet/intel/idpf/idpf.h     | 2 ++
 drivers/net/ethernet/intel/idpf/idpf_lib.c | 3 ++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf.h b/drivers/net/ethernet/intel/idpf/idpf.h
index c2631ac35a8b..98adaed4d3a2 100644
--- a/drivers/net/ethernet/intel/idpf/idpf.h
+++ b/drivers/net/ethernet/intel/idpf/idpf.h
@@ -166,6 +166,8 @@ struct idpf_netdev_priv {
 	spinlock_t stats_lock;
 };
 
+#define IDPF_RSTAT_COMPLETE		0x01
+
 /**
  * struct idpf_reset_reg - Reset register offsets/masks
  * @rstat: Reset status register
diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/ethernet/intel/idpf/idpf_lib.c
index bf59d63bb7ec..a07b2a771d58 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
@@ -1898,7 +1898,8 @@ static int idpf_check_reset_complete(struct idpf_adapter *adapter,
 		 * register for us yet and 0xFFFFFFFF is not a valid value for
 		 * the register, so treat that as invalid.
 		 */
-		if (reg_val != 0xFFFFFFFF && (reg_val & reset_reg->rstat_m))
+		if (reg_val != 0xFFFFFFFF &&
+		    (reg_val & reset_reg->rstat_m) == IDPF_RSTAT_COMPLETE)
 			return 0;
 
 		usleep_range(5000, 10000);
-- 
2.98.0.rc2.307.g244b56dba8-goog

