Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798366161;
	b=uAOkmvQpJCnk+uUY1XXHvtj48+BBx3me7QOxpITEOEPIr5LrtOZb+xmTbpLAoLZtt1uU
	 1tgMWzxV+R2vdQLnKkBvPJGq4MczEU3VE4FdW7tFgocmDHobNziF2sGpKt7IEiNiHVxvJ
	 IUVPDd8u5k/eg0wLNZoYlfwSz4V5s0CDOLtn89LVVgYQuyxaPe+dDBdILwMdrb5NOpJJj
	 bJKPaRLUgegFnUIhx50loUpSeq6NkLQtkN1lecTH3XxNpRx4nlDHw3BKqb3ieON0Xa1H2
	 vhYFIehX3mf+CgSv6Wuz2ez9Tq08Oxoh2NSBlm0JF1PrfxqMGNUexYudq9FLAlkZhjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798366161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=C8AuEnoC4unHcpqxZqYjrHru5j3e4PtdBiapEENmyR0=;
	b=5U7PGdgzQQKCxeu0XY9YBmrLKTkDychsETyiU6zJG82muN8Pt7Eb8W8MmQqg6PPbUuZP
	 foTeiauMG4f4t31x7/Fi5iGna/BM7bmUgwsVm44S4QlYer1Jf/2g9QTZls92mSyEaS6mx
	 rTVExeU5bjTjG7xdkFiP9ag/0CZxxWQyjBl+Wiq0Z1MJWEH3meESuQ2Afp2UJ5rJ6rTs1
	 eTiixcM7pPtCIXv1rW9x7UE2DjLcSGcbFLg0V7dJvWPDrQyq6woDNe2DBnD/WKQT2aVy+
	 JnrOPGRJBLZ7IdwlA2FhnJLoOhAEDe3UEEx5tD2UIK47kMHSGxwV3tjB1riSAd++o0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l9cnYr4s;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C40F606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C40F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l9cnYr4s
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so32378955e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 02:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798366159; x=1798970959; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=C8AuEnoC4unHcpqxZqYjrHru5j3e4PtdBiapEENmyR0=;
        b=l9cnYr4sK7lUU7d616z4HFgCGeIEDowsYA/Mg+xyADSQ1NHCMCippOdS8brSOKc9VB
         8EEjtjjF7afAVjwmSPBFx5iehgtezX6EkBq2qLXhDWPFja3DawZde7AQo5oJR8M2nUi6
         QbQqJXk/QkoLxfj1lOS0Ek4WGBKMrFpHV4aJ6bZsqXlWKBRkTH5dTST7mqyDqBM3Ccv+
         jmLRahI6DW/AK6bhbgf0RmjlMWpSYRxqU/dndixA7O6NtUTZ3k79yJ2gu5j5s8XnXsGW
         u1SbEZ14BFp94omRVBcfX1fyAk2wAjO4qdLjEF/pcT/oefUDJYCpQZYfVV85Vq5KgKbJ
         N5vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798366159; x=1798970959;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=C8AuEnoC4unHcpqxZqYjrHru5j3e4PtdBiapEENmyR0=;
        b=qNypAII4wfrZTZEqROX6gS1q0nFeeCwnpb/BMiQz8hX1lQAHNOJJtU6n72WNSvoOuQ
         bqWe2jlBcC0m0Z0MLvJY7KIAtlInfgnSVp/z8nM4D0QQj+T9LxCMvQ6rkX2cljqNoRHA
         BjT9XM6z//icD4Wt+e0bgE+O9KEkRCmxRO9/ZYoPzyxVyvgQLGpf4+HI5rrukV6JBuMy
         t0KPXCO8L2bRrafmslqC686bglbQ1MOsu615IlBwYFfCDAogkv7uPEuNf/yOvTc/pAD5
         8UMv0ZRYyo0IsH9EbAbxg5911dQU5VWt3s8AWk+YHb7L0D1jzLd/y0A2N8v+hBoe5/k8
         Psiw==
X-Forwarded-Encrypted: i=1; AL+hErEvpmMqrtTpCu3LFZUB5/pZm467SnG3H5YHradO+64plKBV00P6TyHWdYOm5+6Q+T3DzLFPMLlQvxGec/8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2Bn+Vux47ua0d1CmyOdVvCwVLUQCbPhAT9+VPmDLQlwYsqk1R
	JRPdg+6LVxG5bfMJlbCNDoUuqITD2hsU1WeDID0a54u3NxMSJLuEfqHq
X-Gm-Gg: AZFdTZeAcNous87dw3QTYYA+yzZNYmHdALZWrmKLIZ3WfmhYIQrcXG4FGbuHJBKJeiC
	2mAr8Sv/4w1i9BiLaVVouOLRD6JH2fum8psIB3g9kyqHeU66LcdgdgoHHvwy/Bn5bgmjZDOsiDv
	AWCWWGJFvQNnt/f9hmFV/NncHRBJ/wRJVwhmyRsw9yS8KKiXUDu/FK7BxXW2cNU8RetqiKGvk2d
	uzQaJCLRFv7lE5ccKzZkG/cc05Fu4mbNskxW2JnF9yueZIxK8FUimh2/93a+OXCUYkmzBHkJJRA
	8ZGbSM4MmXPEBu5YNxrQGzZTMf3khJODznat8EiSSYVNLTLgME6TxjtpZLCt159cMDagKRpZ7u6
	cFsTWPQSzkB39w5eClKSdOMAv8PAPNKTpNY2+SeS1RNQjUa4HkzHX8CpU/cB7d/5+tMuA1VViGN
	tV1nMP6JmbH/S870+y3uPzcziQvQF+dmUYTAA/FEVHgTVS/9EJcBgyyZQjmeimu6aDlna7wPegK
	ftjUWN9f8fRPmTBN6We3MhnLPIPxmkpboaKEgDFTIqNEL4Lg05Xu4WRaOe3XyLBa2s9UFVEN/iZ
	VYica1yzfW5FUmf2jjr2QXYUWOfK26j8F4ym7+isQWM4IYMQHsxRZ4biPa1t3Nggb68xUhWX0LL
	QahrJ
X-Received: by 2002:a05:600c:46cd:b0:4bd:d4b0:c688 with SMTP id 5b1f17b1804b1-4bdd4b0c6e3mr294565535e9.8.1798366158755;
        Sun, 27 Dec 2026 02:09:18 -0800 (PST)
Received: from [192.168.0.253] (3EC96E3B.catv.pool.telekom.hu. [62.201.110.59])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm353818805e9.0.2026.12.27.02.09.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:09:17 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Sun, 27 Dec 2026 11:09:11 +0100
Subject: [PATCH] MIPS: rb532: drop unreachable 'break' statements from
 get_system_type()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261227-rb532-drop-breaks-v1-1-ba0443151824@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MMQqAMAxA0atIZgM2tRW8ijiojRoEKymIULy7x
 fEN/2dIrMIJ+iqD8i1J4llg6gqWfTo3RgnFQA15Q9Shzs4SBo0XzsrTkZCD863z62K5gdJdyqs
 8/3MY3/cDT/fOEWMAAAA=
X-Change-ID: 20261227-rb532-drop-breaks-ed56456fc3e0
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3

The break statements in the get_system_type() function are unreachable due
to the preceding return statements. Drop the dead code.

No functional changes.

Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
 arch/mips/rb532/setup.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/mips/rb532/setup.c b/arch/mips/rb532/setup.c
index 51af9d374d66..e42469b01f34 100644
--- a/arch/mips/rb532/setup.c
+++ b/arch/mips/rb532/setup.c
@@ -73,9 +73,7 @@ const char *get_system_type(void)
 	switch (mips_machtype) {
 	case MACH_MIKROTIK_RB532A:
 		return "Mikrotik RB532A";
-		break;
 	default:
 		return "Mikrotik RB532";
-		break;
 	}
 }

---
base-commit: 75a4086856ce8dfda60e09466f28820f7ac1070c
change-id: 20261227-rb532-drop-breaks-ed56456fc3e0

Best regards,
-- 
Gabor Juhos <j4g8y7@gmail.com>

