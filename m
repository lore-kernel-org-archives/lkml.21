Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923246;
	b=EYnrTHQbXJ8Woh1QnMl3LqEEhYS2oljXkBLl15+mg2f8H9zTom6MaDFdYHMJRKBbN/ju
	 pZJTq5OscNFIun41/QKO6bXbR/xv8VZj2oo8cCQaxsSoj5lS9+lVIkV+qKHh9yDvqZpsa
	 +nJg2iIafEQ1TcOzeprfcOo9oy5CbdZa7rPAsTmDogylySfF7HH1iPe0wErl041Xts1qI
	 Ex3Scg3kotdp7OMscLLDhXE3S9/gEkx83mWpoYXRsbJW1ao80vq95AkcigHF+JdhRLwS4
	 AALmN0qOxpKkaw9nTdg0cv0zgq91KqBNVP64LtHBLy/dFfqeVEnXcLXiwBvob9VXILw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PrpJ0gH3K2ffGCTwv73z6P3DzXoqyCKILcof0/RBAUY=;
	b=Ylz/VbEEIVqwX+ZKHgXZS8C4iFvBu+2xb3/SVL8LgD5M6Zqn9aE9WmEo79Im5NRCWT/B
	 a9t0TOJrDjLv5Vg2F8Wqx7qTD7+hANKhpVI8bXrvaoBQBOKro7vZ5crlzyv2TklC4i9DZ
	 sx8Thsnx0+1xoQJwOIHhHEN3D4lTB/FQPvY1IC95I+RS1/vhkEi6xTbJ41ySCupp2J8Bh
	 rv3XGeIV3YuykmhFnPb5MUek9upzPmn6SAB62bTuBZkGZafzuQfL318tYgOogzVdZWgh3
	 UWOPO/RA/hhevpkVOXsNg6cl/jJ0S5xTtABUfh4HV3fm02TcQUdhUJzQcUz9lf5QiiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJRc4XZ5;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4861C606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4861C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJRc4XZ5
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so204892a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797923246; x=1798528046; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PrpJ0gH3K2ffGCTwv73z6P3DzXoqyCKILcof0/RBAUY=;
        b=TJRc4XZ5VT+6l5E09JCYlaLv2gJGZrTdujE39G16qjFBt4PO1ePxgJsLmvXr2d1kk0
         zlhtqOOgxA9FAzfpPxYhozlqbLtBtDjKiKbtVOiKQZXvxN2VTy5ZX43YqpcrgH46AfrR
         MkQdHoeztrMjsw20N4Zk9NbBWx6hSyPH+vSfL9/jyIfRp7Zhm++GVeGZKs0OTAO2zCnY
         iY28DDA3Bqfr1tN9K9VBTgFzcXQLTKchYejp89QmsPW7f1y8TrU3OHfGmKrfrtk0ArPK
         9wIVYOsLNRB4wqhN3tY6cDaS3sa3z8LuUp+9qEWgtcBbFzsFTJK8kz1nykOxqX/Ax+Wj
         k9Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797923246; x=1798528046;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PrpJ0gH3K2ffGCTwv73z6P3DzXoqyCKILcof0/RBAUY=;
        b=H9p4D60Q8lEmnf9/Xi8x64t/dFcGrZghnMzfcqApUs1TTRjyrkmJDK8oq4v2QvC30c
         lnN32wTgwTyc5mrM39H6/Ppgyy+VuDEiA3YlHfa/DPhBmk7XN9BLV8ihnb64xgVEfdIt
         R9K+VuNpuT+wQDPXZJcwxjr93Rjr67YRudvDk2IoPqCKTqHoD9J07QWvBRZAz91VfC3o
         UifXC1ZqhCXlVsggy2UjwsURAFedqGQb8Ho1iIGD3gQs4fBKPwjjAusePbjDUwahQzWU
         TC0brwl5o5l1cgD0yCeHVxXCqVv3gUOTIJ1BuFOjcvMBiPRME9TAFBC48rEnl/OfOzB3
         4kEQ==
X-Forwarded-Encrypted: i=1; AL+hErHX7/gYRjzwvX8v757jjgmCKCbrrXXcS2xBgffvYkHGhefjFstiJz1YgsZrcD8nV2VWdrUOc6r2GzcL6+0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHaxUZqR2yYpfUusQfAaKM+0RuJDdQyJY9+/AYHiW/fNw299hQN
	XQly4iQAeKqK/hEVqMnGzQLs7ztuysEDXGd1STTFjZFCfgwTYoBm1oAZczzWrA==
X-Gm-Gg: AZFdTZcV+b/odbwVOic+i0tiFVZGaSc56ESGhQLjfUrhj+zj10gWbviVeXh8FEjM6dQ
	4siUoCqLVl+RG4UWVEpkl3nlQEZLi9SbBc7WE9XVjdf62Kbm4SBHtcjQBG+sFwmaNvXnPSHKKPC
	FwQzKyo1PduEUkHM959tXHhEuDH1lthJBhEWkBWXk8J0/liF2CFfucHE1PZSLe0St0oTYw5ccMm
	YWjwbJeDvOhczzvIsQ+gUG/eYyLZ1OrIsq47AsBJXcqewv6vQly8DX4qR1QADT4PmUH0iR0kXJd
	vis17ekfkfnZ6b+uHzN4Gabo0u6pdnpqtOPbWnscxBO1yvgpKQGSysnXqJG1H6CkEDjYOnqA7n9
	FlOwAcF7RgKmSnijztEMBYjzKi+7m7E4QuDn4aLO+Uu7dnjsnJiz8ljfZgdOVv9U7TJ7vAPzuDc
	/XQFz0noIgjKkjVCr/Jt9/RoMycNRT8UhcqTtssDAe+5MqM/mnhpB1nf7aj+/Ty4KdceQDpV4T3
	59OUTxixc//gdoC9tf+AocIRqEkw1EwN80bhPJWkM64Qz/etRSwsP67ii3XL7HOIBiOg//JuCwe
	p+RfF/K+fiuvqXzD4gt8vcuopY9evJXPidyOi/PK2BfFf1ryPIn1ZEGnSPVEkIkRyuxxM0bL4B6
	xFVY9VhwWSPbwIADh8w==
X-Received: by 2002:a17:90b:4b89:b0:3bb:aac9:f8ad with SMTP id 98e67ed59e1d1-3bbbaf8e6admr1038046a91.7.1797923245571;
        Mon, 21 Dec 2026 23:07:25 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm15569305a91.0.2026.12.21.23.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:07:25 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] scsi: target: core: Two persistent reservation fixes
Date: Tue, 22 Dec 2026 04:06:40 -0300
Message-ID: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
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

Two independent fixes found while testing the I_T nexus series [1] on an
iSCSI ramdisk LUN with two initiators.

Patch 1: under a Write Exclusive reservation, a registered non-holder
gets RESERVATION CONFLICT for no-data commands (VERIFY, START STOP UNIT,
SYNCHRONIZE CACHE, SEEK) that an unregistered non-holder may issue.
Tagged for stable.

Patch 2: a format 01b iSCSI TransportID is accepted with an empty ISID or
one that is not twelve hex digits. SPEC_I_PT and REGISTER AND MOVE then
create registrations that no session can match; REGISTER AND MOVE even
moves the reservation to such an I_T nexus.

Both were reproduced on v6.12.113 and tested there with the fixes ported,
with the different- and same-initiator PR suites from [1] unchanged.
drivers/target compiles with W=1 and no new warnings after each patch.

The same testing found a reference count underflow in REGISTER AND MOVE
to a destination that is not yet registered; a fix for it will follow
separately.

[1] https://lore.kernel.org/all/362d9b46-7a57-41e6-baf8-d281479beced@gmail.com/

Ciro Iriarte (2):
  scsi: target: core: Fix no-data commands from Write Exclusive
    registrants
  scsi: target: core: Reject malformed ISIDs in iSCSI TransportIDs

 drivers/target/target_core_fabric_lib.c | 17 +++++++++++------
 drivers/target/target_core_pr.c         | 24 ++++++++++++------------
 2 files changed, 23 insertions(+), 18 deletions(-)

-- 
2.55.0

