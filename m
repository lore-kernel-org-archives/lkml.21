Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272009;
	b=uOyNR5fYrhj/GP9Xyr/P1YgX31rqtK6WQ34e7xvhWvYd+UGJvdXY7kWyfc6yB/whFsBu
	 YShYUS+i1b3ftKqGHY/El19o+Xj5H7Uoa5m7glcLaYm6ZeEZckwns2hEpsuUwV50HFv1F
	 LwfNAvx4ICILRKBrbX1NR4vIj0hNws/7smBdePXGRlZ2praXGoGJdtYDtDBizAcWttoew
	 uSoL8VQTZ5nsoJCSb8f/mx8C3Hbda2YjhYBwW1Zx2SeDKeeI/rxRNOeSrOXvXZ40bVPQH
	 2wtSDXugaxXU79U27TUKpNnza2WBJo1ckZ6ofh4/BwiwOIByHwePg8cUKqw/1XqWGfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=9u0TVA2iErksCWBiD71p3OViLAMoFDnx6s/wjOWOP6E=;
	b=d14g/RH06PMPEjGiZez4nsvjTJPwxYVFMnTClN/JhvyEg4eiS0dIG87YZKdlFhrdQwAA
	 3kYJpMtcOSePejwf/UhBLmjvEqdTnhFnbBiB15FUNEwORt3oFEcZBPzQrz7TQ3UaL/mfJ
	 QzncYSBgMyqGe0OknVmFdV9/1Hr770N3MzoaBoBPronzWjbom6783fhWdlATuhCBVMbI5
	 KrIM/tdJEfe0e3nyECoFoJiAEXkID/H8LAgH53TqKW0BQudkiGoo7CGJQSAIAZC6rQ2zN
	 CvQlocupvEQNGCTTDr1t/0FOsjS5sT5Je4sl2Kn4hFB3oQyzp7gHw9qhZr4XdOv6ySQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mf6uUrI9;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09572606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09572606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Mf6uUrI9
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71d1eef25easo159378eaf.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:13:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272008; x=1797876808; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9u0TVA2iErksCWBiD71p3OViLAMoFDnx6s/wjOWOP6E=;
        b=Mf6uUrI9kxW1p2DbExT1TlhFwGe64Y1RiB8EFnK72puV9qI2qH9+eYmPE1Im3edkjc
         uk8dMJg5hzXqfhJhMdaIUTp4JqluLcoacKDnf72jsZ+TdhiYkO2yx8ozEvuJyukzZm6A
         hotlFhyUdm1Ga7yh58TkAw2wWFkWf2W/+Kmqnx8UWYojrsxYlHOJoX469ERUMk1pUvWB
         0yuZ52eZHCTlk2f6d2zujGo96Puw0ZxDpl5X11yAqHLCZRCzy4Z6H1BAfDbqQQ7/0scL
         Ub1BsryFvbUWc2qisSS3HQ/M8tLZ58NbS5u3crorTd30Lq36V5u6D6rsiF98MPtV0OMc
         HZog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272008; x=1797876808;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9u0TVA2iErksCWBiD71p3OViLAMoFDnx6s/wjOWOP6E=;
        b=KR3jA5XqSjcz6BMfFCQJSFaKNoH2O2WE7mgKxu1sXaODJ7vCpxgluLX270LlldxHps
         7kE6W8UEPhGRJwdHYEp8wof3kyy4HjeMHewP98kiE74NS1vDJ83hAzWc58IWXlx0XfdR
         qi/9fawSh3mK+8RpNL1LJ13f6vA4Ki/rSt9/6YndZ44oDlflnV88KWEBobH5af2+5CmN
         qE+ROihHv1cToeFr68HJi0dg9d4/o3zw90BsZ9wCG5RzSExJkg2+lNfpouTDWp/e4kTj
         LO63kyQwXMqWEROTOAiqoKvdmkheKPBE+rnqBMBJHBxoEvcrcfkScyMOiVe5bjZFE+Na
         7G8w==
X-Forwarded-Encrypted: i=1; AL+hErFav5XjHoRo9yYLASBLsMhh3UfMpoW9ZELhFX+0h9hTqBwwjLdOGE5NnXEFyEcDUxCwkuJOn80QDWiGuww=@vger.kernel.org
X-Gm-Message-State: APuU4Z9cnRXboyse32aDWO9Mzyu3F2EUybqWuJbokxgnhMexL/Gr1h/m
	FxuqCL8tT53p+GudYtaibIRBiWJb/7dRJmnuktCHCe/Cy4QDdZKPQlJkt1e4+L1cFee/fAOM4bQ
	QQZehCeBwwA==
X-Received: from oobeq10.prod.google.com ([2002:a05:6820:1f8a:b0:6de:78f1:1713])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:1381:b0:71a:d76b:fb39
 with SMTP id 006d021491bc7-71c621ccebdmr6424361eaf.2.1797272007521; Mon, 14
 Dec 2026 10:13:27 -0800 (PST)
Date: Mon, 14 Dec 2026 10:13:21 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181323.531178-1-irogers@google.com>
Subject: [PATCH 0/2] scsi: libfc: Fix FDMI RHBA/RPA payload length calculations
From: Ian Rogers <irogers@google.com>
To: Hannes Reinecke <hare@suse.de>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>
Cc: "Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

This 2-patch series fixes two payload length calculation bugs in libfc's
FDMI RHBA and RPA request encoding:

1. Remove four stale `len -= sizeof(struct fc_fdmi_attr_entry);`
   subtractions left behind when `struct fs_fdmi_attrs::attr` was
   converted from a 1-element array to a flexible-array member in commit
   c5b483d5c1a2 ("scsi: libfc: Replace one-element arrays with
   flexible-array members"). Those subtractions under-allocate every
   FDMI RHBA and RPA frame by 4 bytes, causing a 4-byte out-of-bounds
   write in fc_ct_ms_fill().

2. In fc_encode.h's fc_ct_ms_fill(), move the
   `len += (numattrs * FC_FDMI_ATTR_ENTRY_HEADER_LEN);` calculation
   after the FDMI-2 `numattrs` increment (matching fc_lport.c) so
   fc_ct_hdr_fill() zeroes the entire FDMI-2 payload instead of leaving
   the last 28 (RHBA) or 40 (RPA) bytes unzeroed.

Found via GCC 15.2 (-Wstringop-overflow) on an x86_64 allyesconfig
build and code inspection; Gemini helped audit the warning and draft
these patches. Verified in QEMU (x86_64 + KASAN/UBSAN) via a temporary
KUnit harness driving fc_lport_enter_ms() + fc_ct_ms_fill() across
RHBA/RPA in FDMI v1 and v2 (Fibre Channel hardware is not available).

Ian Rogers (2):
  scsi: libfc: Stop subtracting sizeof(struct fc_fdmi_attr_entry) from
    FDMI length
  scsi: libfc: Include FDMI-2 attribute headers in fc_ct_ms_fill()
    length

 drivers/scsi/libfc/fc_encode.h | 10 ++++------
 drivers/scsi/libfc/fc_lport.c  |  2 --
 2 files changed, 4 insertions(+), 8 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

