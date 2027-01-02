Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798862466;
	b=EZvWvb2CzX/J7QK1JgQr9EuG0Bl3WGAF2asvMgSjtv1e06LyN1GPdHIKS7pFFnCuTCmy
	 yHgDf8FQVf9Gve25X1pObHu+n+UcohbLyaw6DivFtKQVQhgD42Q0w/3EKP9Xkwo8/7re8
	 XU55K0a72pDBXO1fz3Vb2d71bE0EyUhCkA/Xdhka76rlBG2objNvoIn7YzaYOrgiezTXF
	 UGBughYhJSLPutDczDn+bnil/47TeZLDsmVcUXAvhESSCc1XE2dBS6kLBMGFpUJ96TMI8
	 PkD1qOXrtQJz7LeiZF4cMUlzi2iqTlAPPU7Sq3EruDaIUowHiWsgf6lnNy50/LkKL0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798862466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject;
	bh=oMArP5i6YujeWlWh1KEXT/s4D5OAhvbGVir1C37631A=;
	b=B/VzxNzDXjCu34oCfUzj4trV/Lq/a7qxffopSG4sarVp1H0AuZI061j+VGXDUJvnbYUl
	 OyqeD+T9WJuEXYWH2yOjdwuPECL9ZudPzjRlXRtn11dKiH/ovrrrWUx6ujE62fO79gq7M
	 0NNnGi/v6Jj8lfYHHXJOjg3zJSbIpF4pAoQZlvfcNU0vu8jDxCajSE/HWFzHirBcPxRFF
	 1ykEbHf5njGZXxx8p7CZ67GD5lzsfDa5RxYlO3QQUA9kRKYMmsssHKzD1KMxeFQNPHfPg
	 5mwgBqgTD8rGnukl11vax34Ir3RDFSIkMD9mmMKI13wl8mEzPr+0oTVP5IrNtJA4SNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ME9y0hWc;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B77606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 04:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7B77606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ME9y0hWc
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-93a40a9a01aso1232034785a.0
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 20:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798862465; x=1799467265; darn=vger.kernel.org;
        h=subject:content-transfer-encoding:content-type:mime-version
         :message-id:cc:to:from:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oMArP5i6YujeWlWh1KEXT/s4D5OAhvbGVir1C37631A=;
        b=ME9y0hWcUhszHcNMvHljQU97ErBVxFXiA8fmcXAbPOxjCGrjVb9Zn47kqeNKhskFsV
         QmCACgqqiW+S+QpEJY8jImMt6X8Y33qMRfh/N/kRoQFvmH9YdHuUbGOas/q1CrQSF3c5
         YiF9ux3eyrTw+OMLQsiPhZkJl8f1YiEYc9ArkMGCJjxUJjHEEyt6qXcfhJq8HguWpwEm
         K8UBeKD3JKALaZ0hvwxPuo3HCTuC7xZNz0fdfRCf6SIVDl55oeAxjlP4YNiCGtIOz2Bw
         WOjSaAOjnVt8zFqJcoi2AniiHfVZ/3updu21yMkzh9kprshPEo9aBX+fLIH1Zos7FQcW
         dHWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798862465; x=1799467265;
        h=subject:content-transfer-encoding:content-type:mime-version
         :message-id:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oMArP5i6YujeWlWh1KEXT/s4D5OAhvbGVir1C37631A=;
        b=lQp8adBiCjEnUJeZkVqYs9DNjwO4+39ac5+nucoCkQw6ohSJxp/OlrBftgDbMB7z84
         E4Yd/UL9m+OBxo6PfnjVnmk85vWFt6/s/IKKbBPYlO4EwSaSQ+XiYrky0m1+y5YLY5HY
         UuQrjNINMVb/YgiOGG6DhvqqBPUBQCbT2Ylodzn5nYpuLeq0QHPKD8PUfBOweTkhAMh/
         BrXaUHVbX7TqFJMy+PXEiTravOc4SypBCxlHLVPFicRPts3CCKvootxDjOQo9WH6pRRa
         VxK3EHiGEjc5u/TqTMkuhQe94UL8+AEwgeG7GRwYntP/lj6bGdkEokPz+G5xSD17ewqd
         YmZw==
X-Forwarded-Encrypted: i=1; AL+hErGmk3VCW8N3217eyjkRGtuyORJtgqKPHe/FNn7v8h2z3Jqti70FFk2iVtIC/LuUuDkz6O5x6ytMMBiT8+4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFd6IuP9yONuAo5kiPk8+sIWUTHkOwasjQS7vAxmnnDnmMlJgp1
	prIRb5WEuqZejJkM57F/HzqnaJJUj0H4ZreeekfWwKGS1OmgAqV43Sg1
X-Gm-Gg: AZFdTZfaSUTcePTImVhGQg4eHp8cP7wRzx0SrJHjFMaTqZbdrp92iclYw+QmO2i7LGT
	qkr9FK4eVCD9Zb4trr0ZUD1IGd4iZE688/p8iXTpzNt0n1bm/wuy3kjiKwOsvt8zfVPsrFWTeZH
	i0rBJBkesekPkkOYKJWilROIUZS2FOo4QQjDv+Gwc2a3FK9BnFmccVSjb+a068UjZek3TKkffmO
	ifPBEzzQXVR9NsFMhGwbmk/jvlfTTq6ZAqD8aTqkE3b8gjWNVikQ/LH6Z5XMaXadXtNHPqSRrWq
	ZIv3fuqPgKEryw19ZYbJh+FDMDEpdgHHvkpfHgSgVRo3IeGefCGxXB9c3KQm/13TnBFJpnwV9LL
	2tuOIkZxop8vrhHNIJ4vvnn86Ah/Gky04gfW9oFMEodIMcX90SQo7hoJpWfskVDYpDyNkQC7IDS
	GCEvdVfbJ7s33VTxPKUmCDBZfAOm9Xy0kk7tv+VsPNkR7UY6Gy7uyEwC4RETyvcgOZK2oQrukpM
	JYhpiZZVJrWyNcWMYPR7SUGhdE2xZkRrixIIFNKqeS/ce0DSit84tO0kPzG6izDr7dYZ3Dz2sgl
	v4fDG7h2bKF5hGyVv9wRql3ztfC/2kY7LxokskQvbFRRuqmh6p8wo46P7rQ0OF0=
X-Received: by 2002:a05:620a:2a16:b0:954:4681:7d24 with SMTP id af79cd13be357-9562c8c0c51mr5578453285a.40.1798862464633;
        Fri, 01 Jan 2027 20:01:04 -0800 (PST)
Received: from fedora ([74.72.148.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9525d587ff0sm3120294985a.21.2027.01.01.20.01.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 20:01:04 -0800 (PST)
Date: Fri, 01 Jan 2027 23:00:33 -0500
From: Chase Fiore <chasefiore@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, Przemek Kitszel <przemyslaw.kitszel@intel.com>, Jacob Keller <jacob.e.keller@intel.com>
Cc: Alexander Lobakin <aleksander.lobakin@intel.com>, Maciej Fijalkowski <maciej.fijalkowski@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Richard Cochran <richardcochran@gmail.com>, intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Message-ID: <20270101230030-igc-extts-00e5c5e0a963@mail.gmail.com>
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
Content-Transfer-Encoding: 8bit
Subject: [PATCH iwl-net] igc: fix external timestamps on 32-bit kernels

igc_tsync_interrupt() converts an external timestamp to nanoseconds with

  event.timestamp = sec * NSEC_PER_SEC + nsec;

sec is a u32 and NSEC_PER_SEC a long. Where long has 32 bits, the product
is cut to 32 bits before it is stored in the 64-bit timestamp, so user
space gets a time between 0 and 4.3 seconds.

Multiply in 64 bits.

Found by reading the code. Not tested on hardware. On i386 the expression
gives 2601504021 for 1800000000 s and 123456789 ns, and with this change
1800000000123456789. Built for i386 and x86_64 with W=1, without warnings;
on x86_64 the generated code does not change.

Fixes: 87938851b6ef ("igc: enable auxiliary PHC functions for the i225")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Chase Fiore <chasefiore@gmail.com>
---
 drivers/net/ethernet/intel/igc/igc_main.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index b0111a3c7..2a478c7ee 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -5648,7 +5648,7 @@ static void igc_tsync_interrupt(struct igc_adapter *adapter)
 		sec  = rd32(IGC_AUXSTMPH0);
 		event.type = PTP_CLOCK_EXTTS;
 		event.index = 0;
-		event.timestamp = sec * NSEC_PER_SEC + nsec;
+		event.timestamp = (u64)sec * NSEC_PER_SEC + nsec;
 		ptp_clock_event(adapter->ptp_clock, &event);
 	}
 
@@ -5657,7 +5657,7 @@ static void igc_tsync_interrupt(struct igc_adapter *adapter)
 		sec  = rd32(IGC_AUXSTMPH1);
 		event.type = PTP_CLOCK_EXTTS;
 		event.index = 1;
-		event.timestamp = sec * NSEC_PER_SEC + nsec;
+		event.timestamp = (u64)sec * NSEC_PER_SEC + nsec;
 		ptp_clock_event(adapter->ptp_clock, &event);
 	}
 }
-- 
2.98.0
