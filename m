Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.253
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798786044;
	b=B2BUdtdSQ11EkzFMq0lOo9FmxbC1yx3d5A5vw6y7NvC4/V4KEzR0jRn9ofILt1SCJSuY
	 ViYzOZWM9l+J1jYNvfXvzZOw8r4zjfE0lSxJ9dqqzq3sSL8AP6wTZ3P9DURwlEdw2oxdR
	 5IIeXP6g6eqEiIgIpGFD8rvLNuwAMp44VnoTeWflsM89jigDmADmGQU8xkTak30iCVgS1
	 PbJC8G0QDdjrF4Xg03gUz1dbMQqYKgqKDeY1eh71XUhMUeNOCv3z3FIpoZjSub2JGSjZx
	 HXwCftiCE1owMlf0lDNND2FJzr/iGDKfGcOH0/fwBcMJM+a9JyYyhtFxy2bMlGDQf9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798786044;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tYCb2CYPiyUFeTsNMPPuN/ArmzqL7Ixzw7J03EVBOHU=;
	b=qMvyO1ZHesVIpkidkMVYs3uy+9bXMMfFjRw0CmEjAyAO2raT4QdF+1K4oLBoFFnmDsa0
	 v3lIvpyNMzGdIze8sLopoL1l13WYiOh8mjze12QwCm/SWiD6C9jk/jXcZr8xxYFUxZ1Ju
	 Qxq8AJaOg4oO/acO8BFxERT+8nSlSk0COBzxX0z7CeaMGTflqopOifUEFO2CNJHjD+BU1
	 fhXJPBhDb8869kDyUPpwYu/lE7pziFKPPwJ+aqxmeIU7Nq9bGrMUZ2hY+jStxE4y64LSW
	 gI88kuUYCwy8Fw8z4Mgg/m6PZmbPuZbrDQwgjbkSpogBWILAu4HySlLzg5yycS6eKWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BItVzxii;
	arc=none smtp.remote-ip=95.215.58.253
Received: from out-253.mta1.migadu.com (out-253.mta1.migadu.com [95.215.58.253])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4601606A686
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 06:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4601606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BItVzxii
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gMIoZ2lLmAhKgcFC+zBnp6WJPG8DhfNd7wK3ZrqqZo8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798786041; v=1; x=1799390841;
 b=BItVzxiii3T/WZ01+E0ihUpLFFQx+GVh3pl9rEjSI63ssIEc9hfs3EaqfAT5kh3JZPezU3uV
 vMoQ9hOXEuWUcB9ZyCF6PH1MnNRZVEfOt8WDH5lxLScGM/HVSrrMokH8T2+06SAAIFYVY9nCU1m
 fvzeh7FQ4ueGHBwTWylsgs88=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f0619739c5dbf0c5;
	Fri, 01 Jan 2027 06:47:21 +0000
X-Mizu-Trace-ID: f0619739c5dbf0c5
X-Migadu-Flow: FLOW_OUT
From: Muhammad Bilal <muhammad.bilal@linux.dev>
To: prasanth.ksr@dell.com,
	hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com
Cc: mario.limonciello@amd.com,
	divya.bharathi@dell.com,
	Dell.Client.Kernel@dell.com,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Muhammad Bilal <muhammad.bilal@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] platform/x86: dell-wmi-sysman: fix heap overflow in populate_security_buffer()
Date: Fri,  1 Jan 2027 11:46:58 +0500
Message-ID: <20270101064658.62772-3-muhammad.bilal@linux.dev>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101064658.62772-1-muhammad.bilal@linux.dev>
References: <20270101064658.62772-1-muhammad.bilal@linux.dev>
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

current_password_store() updates the password without wmi_priv.mutex, so
it can grow between calculate_security_buffer() and
populate_security_buffer():

  BUG: KASAN: slab-out-of-bounds in populate_security_buffer+0x8b/0xe0
  Write of size 511 at addr ffff888006618ac8 by task init/57

Take the mutex in current_password_store().

Tested in QEMU with KASAN, with an SSDT providing the WMI methods.
Not tested on real hardware.

Fixes: e8a60aa7404b ("platform/x86: Introduce support for Systems Management Driver over WMI for Dell Systems")
Cc: stable@vger.kernel.org
Signed-off-by: Muhammad Bilal <muhammad.bilal@linux.dev>
---
 .../platform/x86/dell/dell-wmi-sysman/passobj-attributes.c    | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/platform/x86/dell/dell-wmi-sysman/passobj-attributes.c b/drivers/platform/x86/dell/dell-wmi-sysman/passobj-attributes.c
index 79b8f1e34e16..954728554ae2 100644
--- a/drivers/platform/x86/dell/dell-wmi-sysman/passobj-attributes.c
+++ b/drivers/platform/x86/dell/dell-wmi-sysman/passobj-attributes.c
@@ -6,6 +6,8 @@
  *  Copyright (c) 2020 Dell Inc.
  */
 
+#include <linux/cleanup.h>
+#include <linux/mutex.h>
 #include "dell-wmi-sysman.h"
 
 enum po_properties {IS_PASS_SET = 1, MIN_PASS_LEN, MAX_PASS_LEN};
@@ -61,6 +63,8 @@ static ssize_t current_password_store(struct kobject *kobj,
 		target = wmi_priv.current_system_password;
 	if (!target)
 		return -EIO;
+
+	guard(mutex)(&wmi_priv.mutex);
 	memcpy(target, buf, length);
 	target[length] = '\0';
 
-- 
2.98.0

