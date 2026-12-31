Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706508;
	b=mHA7NXoc19rFMpNnHH7hXV+R5oPFiVLw1luy+jzW51YvPFCPTSqw8M4QrakSazYZLqLB
	 faj9MDbYWdRhJFNIMDvmVZ6PfPI1xTd19diMVx7qQyx02UkZmkUfh0s0UqFX+PguCEpQI
	 lRWPTTPtHBOCWse4S/55/exaBZhhcMe3JMBDz2I2p8/gahfcVTpmr4ciaiR0dOcM/D1i8
	 uaRKfMPCUz1cXbzE116sV7OZtVt9+llkX584XoQEYvFyb2xeVN2OsM7hpHNhOBsGgX6P+
	 M+bd/7wQuRPGBGAtB1oGTz806ExoU/fbsa4i/BN+IhNJZoLVhFYcLkn7s00GI6KYC/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dq0TXH6Vtsa8zgNeFrP0VKkDSMDx1GVM5wkNjt3pY+0=;
	b=29TCxd4qbPdWq45EPl4cYTWw48A8RrE9sJ/3FEw5yMOJMURUfDVfg0PTl9HUAVBu3B08
	 27dziVgW31zgU3tQVP3KAwwioDixoMwucskolXEU58vwaJ1Z/pJDxf6lDAGw4UNWYI4Ty
	 ZNvHiSWgHXfS+yJJiiOayDAafaHPdryzYaagcSE8jB4JPymFgCNhnHZZzM8GAbqBTKEGA
	 Jb0xVqrgNNw2AF64L9njkkqF815RHFVPakwT62Uc4wCnurM3wlg8YYslYlS+noaYcEOO0
	 hGvA7HLu+NTviSjpYEPEQLoxJ12EPnoV5lMXdTOdJRFFOkyr9LlLAwEdWtBIWrT9Kzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MgIzn3Pq;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CC0606A685
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65CC0606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MgIzn3Pq
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a456f1491so4662225eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798706506; x=1799311306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dq0TXH6Vtsa8zgNeFrP0VKkDSMDx1GVM5wkNjt3pY+0=;
        b=MgIzn3PqXTI1fQZVy+otRDikc18APt0C2JXkx7r4RuJnowLrxYSlKLg0r2EMwLm1FR
         mbFDZnRr+GeuJjYiY8WJM+A9dNfstVzvizOa3fgDzx0gJbt62u3ELzXFrMpAuHjPAQgk
         obA3M1VR6jGJsvuI3C/WTWoHKKPF7pyRYd6iLAWKggcCPuNWDjX0KLsX8XUDWDQUDV6G
         LmD1CVpA++DoddTUII9u7mXN55/3TVhLJ8RPVUqYEHe4Xw09sQBZKYINQh1UdXEfcykq
         Ctsm0wsltWDm/KZpC9MRriJklRWAq8JwmEzloKPL56kMsF8toYkbiw7nkezkqbSi1AAZ
         npAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706506; x=1799311306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dq0TXH6Vtsa8zgNeFrP0VKkDSMDx1GVM5wkNjt3pY+0=;
        b=HEzB9nB7dj6FMn5T5iUy3yNbREs9m/pJRhhEmBzUAU3l2DLw++mT4+Iq85i1U8k5pY
         qko05SWuh1GMfm/VPu8/dPskmKTmDSqFzwJzb5UzNTYK7h4+rR2MeKu2PlvSqW4vHNN/
         4kQsP9t8HSb50WmTPw8ehxg2L4jGDr2pvJY9KM/LsSsYXNyxTEs6CbZQ6A443fLvO9Ls
         YLXKrX7r5IDXN06/+s6f6Kh516bxhJLPRiwgK2ZuX7NTkLpIa8a6FLxSlGCOUdmXgkRy
         Ut9WpD61MZU51Efx2GMARXBO9PWJBcKRe1hmkoEvyb2gDTgXdShxIaJ1ghQWkhfTNmym
         l9iw==
X-Forwarded-Encrypted: i=1; AL+hErEHJa171zGmIwEtN+WKFuyd2bqIzfb36WF1ulQIf40UXgTf04Wnidhhxp7q8Kxp24dStfHTDjz1Di3/qqA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwxyIXYT7ZD9iaYqYhFnjzI4gEZWmswnDx3TyiUImscuPi/hQv
	+zd8ZDNwU4BJFykJ/VHHxLCMHGO2l3LMj+MsXl/c1SVoPJ/pNHhlpo80
X-Gm-Gg: AZFdTZfTKbs+jLtsfUfWhKnQIdzQ/zB7H1f8bb1OZy8vTmOWuk9wQ1MtGCuXTD0Mtp3
	KhUYq39wNIWSm9PxeTA6Y+gLc73Ma7Nr2SGqK5/6EowVCYZtzYqgDhJABprB/954TBRyp1Hb+gu
	iT+ivGLyAXBY9itDhzcVcv12levbBnJu5FONkCAmL2latwC/gX3C+Jqdzyd5MKunzPMA9kXh1+3
	y8YlDLrxySYmSmA3S41hjrxKQni4fiFLEs8PyZcpwyfaTIy9PPUeKiDqj/r7THJAglIxyayD91C
	0C9K2irHcgWZ5cJEEbZ6KTCC48X0VuqABu7r21pWRniwOSlUuSBmKFfO3c7FlgXNm7EmjP82rXp
	3sJ9P3JEiEL6OpJIIPYiO3XGcDiUkcd9uWqGTh7BAVlfiyKsyjmyv29+N1QrP6xaV9w4wPXiB0N
	dTktPVkv8qk7GXlyU/E0+ZVQlOZ+pAG8gbRz1cjSJHXWvPAsd8ccVP5mDSz0i22i4P8IXHOYllJ
	+d3j18Lm5YZvokRL6jUJmtP1D1EWF0enhVooqtrE059nCLlibp+0WOzxy5Goy+yPCeFcwjeqzv1
	KvcCdoQ4BFjbuhrbHPfh5koGlaJS7Jn0GpihNO4aL27V1g==
X-Received: by 2002:a05:7300:6d23:b0:38d:4988:dcc3 with SMTP id 5a478bee46e88-38d4988e50amr19739549eec.18.1798706506347;
        Thu, 31 Dec 2026 00:41:46 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm76270874eec.29.2026.12.31.00.41.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:41:46 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] scsi: mvumi: Clear DRBL_EVENT_NOTIFY before allocation to avoid IRQ loop
Date: Thu, 31 Dec 2026 15:41:37 +0700
Message-Id: <20261231084138.633091-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261231084138.633091-1-congnt264@gmail.com>
References: <20261231084138.633091-1-congnt264@gmail.com>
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

In mvumi_launch_events(), the loop condition checks
(isr_status & (DRBL_BUS_CHANGE | DRBL_EVENT_NOTIFY)), but
DRBL_EVENT_NOTIFY is only cleared inside the if (mu_ev) branch. If
kzalloc_obj(*mu_ev, GFP_ATOMIC) returns NULL under memory pressure,
DRBL_EVENT_NOTIFY remains set and the while loop spins indefinitely in
hard-IRQ context.

Clear DRBL_EVENT_NOTIFY unconditionally before allocating mu_ev.

Fixes: f0c568a478f0 ("[SCSI] mvumi: Add Marvell UMI driver")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/scsi/mvumi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/mvumi.c b/drivers/scsi/mvumi.c
index 91c2db697c69..13edd3dfed32 100644
--- a/drivers/scsi/mvumi.c
+++ b/drivers/scsi/mvumi.c
@@ -1748,12 +1748,12 @@ static void mvumi_launch_events(struct mvumi_hba *mhba, u32 isr_status)
 			continue;
 		}
 
+		isr_status &= ~(DRBL_EVENT_NOTIFY);
 		mu_ev = kzalloc_obj(*mu_ev, GFP_ATOMIC);
 		if (mu_ev) {
 			INIT_WORK(&mu_ev->work_q, mvumi_scan_events);
 			mu_ev->mhba = mhba;
 			mu_ev->event = APICDB1_EVENT_GETEVENT;
-			isr_status &= ~(DRBL_EVENT_NOTIFY);
 			mu_ev->param = NULL;
 			schedule_work(&mu_ev->work_q);
 		}
-- 
2.25.1

