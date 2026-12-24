Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075981;
	b=x80AkWIGZhGTolBEY5iRMscLUU+sJv8VS8VJcQPRysSfEmD5ZOyMVETCAsNiVl0YuBVK
	 gmFfINyqKZbNiBayztNCbS/msEIA6Ys9xdTyw704OrkpPE0rX1rfFWOrpxNOPx+dBdeC7
	 QXFe7pdYbM1GeMf14+MDhmmbCL3cnF0F8+hl4JwgEAopzuFbjNTWnrefhqvg1ZQilnl5T
	 pXpgbLLEX7Em5uBKZaZkBm6nSo/x0puDzs3RtaeNpYrZOx5M1SYYeLlughS6FAPoyEX8k
	 s3mraUnUVNawNgjYe6hNozXCfaVkPWrGY+FlarkTrR4bmPQI8NRCmNkOWS+2/skF69A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RF+n/NUe2RLFBxde9J5MrQGmdi+Ng8tEkHdivS3jAlk=;
	b=iq3MQboJb+VIhKeWOhe1oRDZwkAqHH+/hfAcc90cxRhddLnWwr7OmfBQxfd1ud0yVeeT
	 BI6IhNJB7BPlf9Ik20Nh3F2t3pT2vIWclCJSelmY6NeDjAwJHPcU0W1STuQYwMx/7z9dx
	 G4A7ERyDstWayXae9pAwbnfxkzRibK2sF7G96/Tdp40MDcsiMe6cfjF8Z9j7/Dzn1UTT6
	 +onagbMm/VHtVzLm+iV/APfL3efB21O5PAMC0sUgwKgxszvq7B9p9EYeutNfgLadOGmrn
	 KZWQuODVADBbC4zNrOO2YvrgW2RmwbBFZy/teCK2mW7wEYSrlvwk9YwHFfbOJF5f9mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q901bJ8f;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E6A606A333
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E6A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q901bJ8f
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso1568917b3a.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:33:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075980; x=1798680780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RF+n/NUe2RLFBxde9J5MrQGmdi+Ng8tEkHdivS3jAlk=;
        b=Q901bJ8fbNyw6MShPwyKSFqpZaR5aNgurgLFCTZ8R3gJkUFDd167Dgawlftnsk6GHb
         J/uW6tW2FKKRJOwgVcKTlGxgPntgJQCJapg7ytjo8zzIS9BWE8nb3b8nPYNMG4RHjgEc
         erefau9i62E4LFK+IoZ2ws5Gry7TRyVzSdDV/ec7CDThyx4Jw0L6e7gSCoG6ukSrLF3k
         oNc0UVwo7hB3/SOw7aS/wCFWs675oSLC0I9zGsxv1bUllt3EkkSz2+6Mxc1hH/XEVtyo
         Zo1YPVSbWLw3rlE36jjC/7OucW4jaaPJYefCkZMb6qbsOfyiNM1V/nyfJwBOCWQAE8nu
         DCTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075980; x=1798680780;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RF+n/NUe2RLFBxde9J5MrQGmdi+Ng8tEkHdivS3jAlk=;
        b=Iz15PB1ZPig/J0rUuzQtP9HAjrCl+aZ3k/b43xZy6v3moMjejsswvQMeSWujqN6CDz
         MN3T8Vzzw+m2NJCvMt7vYvRz4I5WPhsOojPnX9ubK6qcj0KK/StfPi5qunZzOa2czJfk
         FJoKeoS6o/n7DhOcbxRXDli5pPU9o9UCevDuyN07JL8tisA+dnDpt3AslpF65LOcSIy6
         blTRjl1xF7kUk2X/VGDhjfxTxTWB6SAZyh/5bTrENoD8fk3Vc3PDBeDSJ8L8CljREfc+
         sInJ59mLW644szhpZraNldVaB66GNF3/ZJx/iY6PjGtbypai+sBMJPOZm3XdRXT1KULX
         x2og==
X-Forwarded-Encrypted: i=1; AL+hErFakru/zKItYGFL1/bQ+9eg1tkGabgKZ2CX7Hy4gA2GiNMbSVrJ15V6aWOpkX6eIBUeoYlsI+cHNKMV8Pw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7XMmnrdvOq8SQOG4wBUQTAg/d7dYPprX+A6hPEzf0oChAbrzj
	MhQmFooJWzUc8rfYPuUDZqy5tGjLOp0d0gIohRqFBUbkTLKOUt7xY63M
X-Gm-Gg: AZFdTZdszlMC6Uljm25BMtc6VF68aF7wha/9oxq8kRYpJYhdxet7TwpHxSL/XxFKLmg
	KTRfFXWN3zP23KhdCtWaWoLH81ZYLGjfEyCkbJk+3JNVG2gQfiR1E9YP722bNPWbUQm1YXRoDuh
	x+5ssjc1DIXq4OfVUoThDOCh6iJnD8PYjqaoUmCANWwYUQuMXog1JRU9kkV4+BB8fpWk+LXaZQK
	hKjCxUXsvnjv52mlOAncCl+s9lW7HXFt1TOPXomN30QGQrbVJYWBiNBzu+G/v0nPMMYbdRBvScO
	gt629OIdGmpD2i62Bj9nCeXjeQY49EeSpl2KM9PEIumX1OmHwKpmNzyMh6/rzxYj4SmaV2eexvb
	7I2WEK/9lBk9BoMoHcxymNrwFij200mqzu8zDuvvjXHRNyuPI6eap/ixJB+tVKfXyFzY9v3pVWJ
	KLO+FkZds32oJjOCuQAT/8gHGWQeeuShmQMJgQoVhROcBucKMf0vE43fz7x1pLfijhTrxpmwD6j
	jJJaIIvAQt1gbMarGjH8g3B2G1Qgx6OqpqtaELBtF16RZh4KJcp07S62OI7RvORoFnOxHNdhR/3
	XVwCSaCXiNMrTSbfSxyFF8gwMUxjNJy1TSXILbmatiy0sH98iokdvm2mVYsGPSDL7BkJjBloCT0
	2wleoftyoRUCpSNaxL7lHq8WjmcLOhyt6+e7Vw1UYmnBSSPjnwTkt9MsWuXP55rKVWC8CCYNHBt
	Nnn70Xc7A7mvbHcwMIkNm0IKqyIiq2XYpvggewSbz4CjPyRMKQ2FaxzMAyyYiBG314sk8k4uGAu
	iJLoPEyvSZE2a2Su8VKEP9M/IE5FHluEn3Uywy2dFsQTxL2AzOlWbXxq37qKE4iIDof5FIbrzlD
X-Received: by 2002:a17:90b:2244:b0:3bb:6705:2651 with SMTP id 98e67ed59e1d1-3bbbb482bdamr4138129a91.16.1798075980046;
        Wed, 23 Dec 2026 17:33:00 -0800 (PST)
Received: from localhost.localdomain (14-201-175-51.tpgi.com.au. [14.201.175.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm22905370a91.10.2026.12.23.17.32.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:32:59 -0800 (PST)
From: Daniel Wade <danjwade95@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Maurizio Lombardi <mlombard@redhat.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Sujal Tuladhar <sujaltuladhar1231@gmail.com>,
	Rongen Wang <security@nitrohex.com>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/3] scsi: target: iscsi: fix session use-after-free on non-leading login
Date: Thu, 24 Dec 2026 12:02:38 +1030
Message-Id: <cover.1798073391.git.danjwade95@gmail.com>
X-Mailer: git-send-email 2.39.0.windows.2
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

A non-leading login can attach a connection to a session that
iscsit_close_connection() is already freeing. Patch 3 checks for that
before attaching.

Patch 2 is new and fixes the leak Sashiko found in v2. It leaks without
the series too.

Rongen Wang also posted fixes for these two after v2:
https://lore.kernel.org/all/20261127-b4-lio-iscsi-session-closing-v2-0-a3ac8e88cbad@nitrohex.com/
Patch 2 does the same as 2/2 there, plus the locking for the race
Sashiko found in it.

Tested over TCP with KASAN and lockdep. iSER and cxgbit are not tested.
An AI coding assistant helped with finding the bugs and with the
patches. A reproducer is available on request.

v3:
- new patch 2
- patch 3 (was 2/3): drop the ISCSI_TF_EXPIRED check, patch 2 covers it
- patch 3: clean up with iscsi_target_login_sess_out(), don't count a
  refused login as a success
- drop the old 3/3, b30d7199af28 ("scsi: target: iscsi: Run the
  Time2Retain handler in process context") fixed that
- rebase on mainline

v2: https://lore.kernel.org/all/cover.1794739041.git.danjwade95@gmail.com/
v1: https://lore.kernel.org/linux-scsi/cover.1794732723.git.danjwade95@gmail.com/

Daniel Wade (3):
  scsi: target: iscsi: factor out iscsit_stop_kthreads()
  scsi: target: iscsi: don't expire a session that a login is joining
  scsi: target: iscsi: don't attach a connection to a closing session

 drivers/target/iscsi/iscsi_target_erl0.c  |  13 +++
 drivers/target/iscsi/iscsi_target_login.c | 105 ++++++++++++++++------
 drivers/target/iscsi/iscsi_target_login.h |   1 +
 drivers/target/iscsi/iscsi_target_nego.c  |  17 +---
 4 files changed, 92 insertions(+), 44 deletions(-)

-- 
2.39.0.windows.2

