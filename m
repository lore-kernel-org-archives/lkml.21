Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012566;
	b=ZcVksMlGabDfhRUs3YyzG6vQD+qemWYUYK/920HT3+8I/z63gqg9bN+pwSmur7/3QD2p
	 JsEMoFZ52ntQJrFx1ZYj+hbG8x7FY5gSdZU6NyzcjTIwmMPAVgFgAMr9s3LhlqKVb/Nk4
	 UJqOqhLwzhu4eQb4lerjHorTe6Qex547MTFmZ3tZyI2rZHb6akMRMVpgtUbSxmhNdt4tM
	 QNDS+AE1OTImjy3aybJQFrrVizGtMqCmEhaY3epWhHAjHF8kBGpvdOQHZI2CYgwje+cXD
	 /xadjEU3Yt0C1EEgJXZ9OV1i1Ws4iVn27YxYqB/v9YYrUmpAq/j0334YWLawU046o2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=Qb9luYypTJp5LM/yfPcB1y9mn2/dlPy81DtDDHnbEIk=;
	b=QfboTSkBAUVPTFMRGF1AErFstVt51zSpliaxrwfF2SH8h66jURbHXSP0PJi4nBcR5akK
	 /eben03khBTtQ4B4o1ELq4E3D+x6LZScX9yYglEBj5DHwAFsIg/REaVeSACQZg/d3nMTi
	 fEDerr11Bswizdg622MFMKZJceJ3AGN0JNcpN7IOdCNwQzzvKEKxuJz+Mr5Or1epjOjfq
	 cnXcsVSQtBovSmbPZvPGcEsBjd+kib3qVWUfNpcM3rqiMGwT9aTgUaRM9ZURPSBqFW48/
	 QNOcfUJMjVrF67mDJ4lQFH27J9VEcnonwBt1T2lAYz1R8fjtD/AYGGJl8T466LJ5DLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UlrUaP/M";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B3A606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4B3A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UlrUaP/M
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso498046eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798012565; x=1798617365; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qb9luYypTJp5LM/yfPcB1y9mn2/dlPy81DtDDHnbEIk=;
        b=UlrUaP/MtVHN8R1fnYvyQZORdVMhcX2cgDXi+bbDfysSZwd3oSP950IqtBALkWXSe5
         2CT22HXwEUOVdgBsr0iIK3+qmvCXhpOfm5H+Uy2i0VHECGaGgXGTWVvo3K2tZPZIHEEE
         Wn2RQ1b6FYCocWzIlUI6Y0xg03FVFzyjrrX2cS8SyKaIL3u46yvctAbUvrIU/AVi7xUp
         ssmGb//ML17ZfgNaeDOsK4rrhBXAM0RXs+kw0lVPw21btDuoUkIddnHTxoFqSP6r9FCU
         A1OWOConcsQ3w35dhfuDftdFNR2ykPbo6+quwu3yjYS3KKch7MUw5RisDXwntbTPjZVj
         CuEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012565; x=1798617365;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qb9luYypTJp5LM/yfPcB1y9mn2/dlPy81DtDDHnbEIk=;
        b=pfqbWyYUskGQMXPq1W31/E9WMXzxJZyON9/MmCGhEjZHPFeQHgeDHzyNryW0NtiED8
         1DRhuJQWY9/UikYMezV/1Ce/CuCCeoZ/fnBvdqBPCbFflWV0W6K4Gjj0UfHoaoxycGHI
         JCM/kFfmSVInU8Rb+Qrt45RiJw9kOM3MU7EJ223jiSqvK6NeSyI209/WaSeMJn9wGD68
         WgaHZkIklfWm2YeRT20pwugHGuQLLSHUOXZhRWh0luO907TNyjlRoV8qDn974diNtRq5
         MPFuHS/NXV+zhYYMoukUVnupbZrDgzaev685/VrWyrxcObUuvqI0wTx/UkF4bC6vnYBQ
         2sUg==
X-Forwarded-Encrypted: i=1; AL+hErGOj5yEWu8p5pTlM8uF53U2YmqUig5evPuToqnq4U0VHmgwb9PJEU1xTWKwIBEMuMJGYwzTsgq64r7lpSw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEx5dXRgIRpIK6F++caL2+sCBWWy1P0u6w+DSseIulMGVzXBOON
	1CwK8Zf6oqi6u4OnxQFlGJk5bGl9S78gH7Nc73XghDvJDx+snQEAZHtT
X-Gm-Gg: AZFdTZcMQ4haOyfczFDRjR6E4+AoBHaT9gQAWnbbczhbsh3E0acU9P4TDOAjQRILB0X
	/L4VGY4RbZhP8reZTyfCHmnvMByLhe/eqGOJ8fDyJo+rcgZC7ZHTSUtsDamZmkvDGyLDAYJcoWm
	OotWVYlWx8/VxcU1v4TIgmsLa19iTm1myHn4ZDE/zMB28ugU3PRZoUP2vSaotrwVGiZRpYmfIBC
	m9508ViB4YsLL9iXBgr9DkXWhjdpPFMiCrd58TBpEo3zFYf+MR+3lP5dy3jO94lPw4tNaSWfHBA
	pQm7gSvHj6wFQD8LC9ZuxjwiWsuCgVtVY7JVl27N6DBlWVPNJSvnOkIah7HtWSVN0zUOddfK3w+
	jl2oEXYzez7QXXAsRQryGmc+AJCmPC3FnR7YUqFhswpokNC7dD2qz9G+sS2ZN/05Slarh2rvQ6H
	1Bn3/7GTiYx2y9GGH/p32ezJHxPIXJglvnTbtWlaPXm2sV6Y6C2kpwGlp6/P7WYO1bE6qXxfEXp
	mMDrqkAW2ao1vGlS2adqNvWS2I11GabuZEBy8+nHmxG79e8ia92ZMcgU3f4Iil4kVHjO9NOFFm3
	27iSr+6G0sM8cJqIo7NA2K9o1QDLvWap5I50lAQ6X/8jIo4GX7HXoaxnoicpzw==
X-Received: by 2002:a05:7300:df02:b0:38a:b414:e20a with SMTP id 5a478bee46e88-38b278d04fbmr6334244eec.22.1798012564968;
        Tue, 22 Dec 2026 23:56:04 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm40203412c88.5.2026.12.22.23.56.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:56:04 -0800 (PST)
Subject: [PATCH iwl-net] ice: dpll: keep a valid lock status if the initial
 CGU read fails
From: Alex Guo <alexguo1023@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 07:55:48 +0000
Message-ID: <179801254853.3139202.17831772822205131968@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

ice_dpll_init_dpll() reads the initial lock status of the DPLL from
firmware with ice_dpll_update_state() before registering the dpll
device, so that the creation notification carries a valid value. The
return value is ignored. If the admin queue read fails,
ice_get_cgu_state() returns without writing the status, d->dpll_state
stays 0, which is not a value of enum dpll_lock_status, and the dpll
core reports it in the notification and in lock_status_get() until the
periodic worker succeeds in updating it.

Set the status to DPLL_LOCK_STATUS_UNLOCKED before the read, so that a
failed read leaves a valid value that the worker later replaces. The
failure is already logged by ice_dpll_update_state() and registration
is not made to fail, since the error can be transient (for example
during reset recovery).

Fixes: 7a1aba89ac54 ("ice: dpll: fix initial lock status of dpll")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
    ice_dpll_init_dpll() ice_dpll.c:4577-4578: ice_dpll_update_state(pf, d, true) result ignored; on AQ failure ice_get_cgu_state() (ice_ptp_hw.c:6117) returns before writing *dpll_state, so d->dpll_state stays 0 (enum dpll_lock_status starts at 1, include/uapi/linux/dpll.h:42). dpll_device_register() then notifies and ice_dpll_lock_status_get() (860-873) returns 0 until the periodic worker refreshes it. Needs a failing CGU admin queue command at probe (rare).
    
    Similar fixes:
    7a1aba89ac54: the same problem (state 0 reported at registration), fixed for the success path only.
    
    Not done: no reproducer; not run on hardware or with the affected device.
    
    Threat model: regular bug (a wrong status value reported for a short time after a rare firmware error).
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/net/ethernet/intel/ice/ice_dpll.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/net/ethernet/intel/ice/ice_dpll.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_dpll.c b/drivers/net/ethernet/intel/ice/ice_dpll.c
index 5148e419f49a..58f38f5f9ff4 100644
--- a/drivers/net/ethernet/intel/ice/ice_dpll.c
+++ b/drivers/net/ethernet/intel/ice/ice_dpll.c
@@ -4573,8 +4573,11 @@ ice_dpll_init_dpll(struct ice_pf *pf, struct ice_dpll *d, bool cgu,
 
 		if (type == DPLL_TYPE_PPS && ice_dpll_is_pps_phase_monitor(pf))
 			ops =  &ice_dpll_pom_ops;
-		if (cgu)
+		if (cgu) {
+			/* keep a valid status if the first read from FW fails */
+			d->dpll_state = DPLL_LOCK_STATUS_UNLOCKED;
 			ice_dpll_update_state(pf, d, true);
+		}
 		ret = dpll_device_register(d->dpll, type, ops, d);
 		if (ret) {
 			dpll_device_put(d->dpll, &d->tracker);
-- 
2.43.0

