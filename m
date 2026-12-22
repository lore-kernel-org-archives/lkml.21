Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980713;
	b=RrZGac+iVkj7OQX04pwSaUxodbwB+1OD1MxOmGgAM8sCgYPDZc0so9CpJrLFZBmtCp0b
	 WcRYx/91bRc7UwVn/vkpnM2/XyRCHo/oU4d1AkYykI1QTZxfOM9E/31TVwSGDVCKMTMJK
	 RGdf/3DzV9UVNt/3r396A8SWlR7WgpsEa6YMOrBfUveAtCdgXJNzmHZ2wbXiz2ExxtXf5
	 cl9sP6OajEhCtzdJBJsFulvvnV25QXFuotxsep1dJ1r9WnsVmAJShTjzZYlUGLgK9lkzg
	 k5ZO7sCtOlISvbT+jrmeWpxqsG7FERAOl1G9WfNzDwAvFor2gToy9wXRjJDlVe2ay/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KdV4NVQVvuJ7uOYO5jLhRfzjrkZKXIXsqCyS6ifhQ3I=;
	b=EhGsVdtIt87BIU0uLVZ0oJznrsE75jEQYDNS+67FQwcik90dTp4vgyb8K9Bw98mYs/VD
	 Jhq+W60435mJVp8LHXYBz+GSIrPJqLfeHl+AVHBCFR3KsxBz+LO+cumARxjo0jiMahJYc
	 wi6tlvc5dsuVmUcTL17iDjfw6NGAZ4/ut2hVjhsijossJuI9AGNwUSyl/AzSX6xozI5aB
	 TCwzt4TSOuB0PH5gijscms0Ip6ozLfFGT3OlO9y4y9lS7lj0avbOa+sUzy77bPf482yj4
	 o9tL/qPpAXCu4ZvBW241pLlhXrm0oP4DYHoGkRTZwUSyfrIlEiiCu1ceTj+4rgUdDcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=Bz7vBK9b;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F44F606A339
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F44F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=Bz7vBK9b
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f775b08c86so7187905ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:05:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797980712; x=1798585512; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KdV4NVQVvuJ7uOYO5jLhRfzjrkZKXIXsqCyS6ifhQ3I=;
        b=Bz7vBK9bzaDF5MNCprzx/cQH3StPbQFYksdbNxHDlwYUdflZZ/hjCd9OjRcvj3SpHs
         yaRl+QfW3uZyzgyEWBLopVwpx3S85gchG/Nn8Aa4tYRYF+YuVddQdjhwiUrj+i4GPKRH
         VNuwsOj/ejpvM3UQO/QXhxe4r2ixdcxUxzTRMSMR17+2L6w4XCSP4DE3c2MHDlHFXH0d
         jJihttf5Rj1TJ94DnpzHVfrkZQeRRU34TiY1+m6P540owy4CMquIGKgAmq0+7FR8GEM1
         jhZt6AJaDbO3GyuFoMEbcLdmA3jKeyPIpZjRBz21qUXcxWR+WVjzsAoQecsEmm1CHCal
         k9ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980712; x=1798585512;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KdV4NVQVvuJ7uOYO5jLhRfzjrkZKXIXsqCyS6ifhQ3I=;
        b=yCIwucLoY1mCo5hUc0DKdAyebardeAkj1KL7hD8asTuBsZSC1eifMOsVfbRDpx9UGW
         7ZwxB4gBkbCUyQnx51CMjHFtVMYRVu6uD5p5b/+sBnWuHt6VUrZVt3TB3ohlzK9VF9VW
         4Rx0Wnt1zCCIiIV7YkY65b89cp8V4TKX6bM3MpTq03nLL6bbfjr+RQlPQVm6QR/+ttEG
         cC132FkCkk3mp1F9SzPmHwa89z9Eq+MQuDJMNGggyYkpYaScy1KE1DcwzKIcS9TVgcAd
         PSeHSqRsIiD6bC0C0t8COGSVTkS3H3qx+zXjf24OzK/6TiQjcOTXfin17zFyAoMnqyrt
         I6KQ==
X-Forwarded-Encrypted: i=1; AL+hErHhQ+AWg1McgCjWPgxMMVA8zUEEZavIh4XIG5xbxn9tGeS7yoKHTthJpUZdxf+st8iiNGr9puLhU4bV6ZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuXlfb/wevwhMTeagAdIwVXEzhshAmPV2xAvj0COMOBWs260wI
	CdfC1UWrowNX/2TXBj/nSiVdFXlh2yfphqxgMq/cqqI2kHlBf1y+tczXLgKOsFmb6aw=
X-Gm-Gg: AZFdTZeO6hgvB9qJXeySOcEkMdLQLPe1OQ1ckQ5zMScH7jFoqzlmn6as3xeZAzLNvIk
	tl6YSuGSwWAe2jSzX6oeqLGhUPmUFZlhisZg0guVi7Ra2LIH+IxtEgmiMHqVu37iNLB5MmMZ0B7
	qtprMWO07gDdUFZbOho5IxZ9ZZrWfWtmCuLJ5xR0xoJb7Z66xmGTLnFWk8GIpxbQZ6ZVbiATiay
	W/2+aRJ50X53wVxddDboaFqQTb/xvl444bkDT8zSP02tZhERKbqH0kXamVj16+fV3koyfXI5seL
	OuoaZrs64KaCR7rv5phfiaReZDJJ10z33CGmh3Kvw/nQLcUN3TSR3UCWBxEY22SQt1+/0tv2Kas
	A1Xlp95Y+OZ65kV5syB1C5GFjhnm0u3bFKA6Z254u98L2NTdFKu9oMMz/b0UYm5EgbqBXMhR9HW
	MR2ttldE98qfkSxMMajYZDC9Vuo+KfXESORecM/31FeH+CN8JeJ7glqXIoL7Qt9r6YoZWqkPX6E
	riQ2F4WPfLA1dUfp9J06NKgk/LgwXbTnJvQn1PMpfUWzcJFiLmx7ReFYn/aCb6/yNJTr48uA0Kq
	ySomVrsj5EYzfwDdP35ObQ61PWqemtHLCPw2wDXVcI4NadCH0uM5hZWiUvZk7J9XzdX7M8o3U2k
	BxOQzIUWgy021obv59LGm8luH30VMuJWBBuzIrcUXidz4yYEY+5lYEbzcue8s6pHxdVUgQBLSu7
	ihoS5xmgMJMvIKCGeo
X-Received: by 2002:a17:903:9cc:b0:2f5:323b:cb50 with SMTP id d9443c01a7336-2f7723a4f45mr31890115ad.42.1797980712356;
        Tue, 22 Dec 2026 15:05:12 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-a4e5-8a22-4475-4a35.sta.dodo.net.au. [2403:4800:34cf:9200:a4e5:8a22:4475:4a35])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212454sm79063215ad.19.2026.12.22.15.05.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 15:05:12 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Laurent Dufour <ldufour@linux.ibm.com>,
	Nathan Lynch <nathanl@linux.ibm.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: [PATCH 3/6] powerpc/swsusp: Touch the hard lockup watchdog on resume
Date: Wed, 23 Dec 2026 10:04:42 +1100
Message-ID: <20261222230445.35663-4-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222230445.35663-1-8@tle.id.au>
References: <20261222230445.35663-1-8@tle.id.au>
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

The hard lockup watchdog measures in timebase ticks. A kernel resumed
from a hibernation image still has the heartbeat time of the moment
the image was taken, while the timebase now reads whatever it reads in
the machine that was booted to resume. When that is less than the
stored heartbeat, the unsigned difference is enormous and the first
check reports a lockup:

  watchdog: CPU 0 self-detected hard LOCKUP @ pick_eevdf+0xb0/0x310
  watchdog: CPU 0 TB:14694510923, last heartbeat TB:14785700139 (17582052945076ms ago)
  watchdog: CPU 0 became unstuck TB:15883470830

That is from a QEMU pseries guest under TCG, where it happened in 2
resumes of 3 with this patch left out of the series. Under KVM it did
not happen in 3.

do_after_copyback() already calls touch_softlockup_watchdog(). Call
touch_nmi_watchdog() instead, which does that and also restarts the
hard lockup heartbeat of this CPU and clears it from the SMP
detector's pending set. The other CPUs are offline at this point and
start their own clocks as they come up.

do_after_copyback() is shared by all 64-bit platforms, so this
changes what runs on resume on each of them.

Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/kernel/swsusp_64.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/powerpc/kernel/swsusp_64.c b/arch/powerpc/kernel/swsusp_64.c
index 160005f13718..c569e11b69f1 100644
--- a/arch/powerpc/kernel/swsusp_64.c
+++ b/arch/powerpc/kernel/swsusp_64.c
@@ -32,6 +32,6 @@ void do_after_copyback(void)
 	}
 #endif
 	iommu_restore();
-	touch_softlockup_watchdog();
+	touch_nmi_watchdog();
 	mb();
 }
-- 
2.56.1

