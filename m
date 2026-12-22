Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983179;
	b=nay8zXLXlqGywfxL/T/PJF6Y1RBM7nf2qBYy57Q2g6IrYc+0Wmj36X0IyFJG9FHJbH5Q
	 +8OK3rWY/jY9JOkSzi8EPqRqtCmXikBakBGjZXQ1OjXySAJpfF1cs0tv5g7Bdeb1Dan4b
	 GZ703hxDCmIDVNF4bm9yJnEL/QM+qjIltx9RQsDjzTXPTaV/EQFafOM/s2z+8peOALoIO
	 2zeAJgv6a5VqdJG0tJkRiFaIE7DJDv9IB0WuiRqcoMa2ysbQ1UkjN8/e2Rf5IRl5MxQS5
	 8UWZirnnRFSap6LOlEJKJ9qxeBTLuKGk3LT592Dw9kkRuOlkigPnf2ZYe/cKg7iZFfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2Lrt6JpjWwaRGSmyyS8LhD7hbySWOcEwgxWE4AWV3hU=;
	b=GzS1WUNoa6JfijddfyRF3s54pLnsRu6ERHwhTiih3OZsjt1wBznuAHUCogGl5MulYk2a
	 ffu6lJqx4Kj6OXDQNvV+19U7/8udF2qrl5PQ51LXHxTVOINYtjveZiiPyRwgQlZezm9c3
	 GfSzLpBRGYTo1ZZ9WBTIQhXisbnaBEA+Rse7ilaF0sWU9TQIq5qm8PYN9QzRDVHCZXO01
	 o0ilUuTkW+/nP5oXCfjbxQNQyr9VdFSXz+Ui/9TxECQpTYGkaL5srS6rt28yLoAf/EJ2R
	 UG9XL0Q2k1Uv4o4w9204nRcrD8xr+mrWxZVZEy6XCZUfW12oPvPVq1VwZddb0q/KcBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F92Cy5LD;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01B1606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E01B1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F92Cy5LD
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38abd922fc3so2080438eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:46:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983178; x=1798587978; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2Lrt6JpjWwaRGSmyyS8LhD7hbySWOcEwgxWE4AWV3hU=;
        b=F92Cy5LD8sEz39JRvL05ecXcCWJNDGsKgaMhkkp4WwytxJf5/PbsSw12Mwu1oJgcPE
         qOtKxb7+uuY2Fd4WRoHRqIX2utu9YXz4iGbBcLOldfK8xooPFkMrSNVebLoZvzZ9Ds9i
         5Wqjm+vLfUnvU7eEHItO8iDjbYu2PK5sGUAj3SbSsaSs2fdfRWofAn6tafw8VfQd0lfD
         8LUPHfjD2oUoUxuGuhZhVfjEdoENcz0rS6FkVY8zm19n8Nux5mYlQJ0x3cM6vzEvmDRI
         DVsPVpVDFUOipBAHzvoz4wdTnyTldYWMz7I/jFtbN1dRHzc1GSApERSyFcjyJ58SIhMp
         sOSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983178; x=1798587978;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Lrt6JpjWwaRGSmyyS8LhD7hbySWOcEwgxWE4AWV3hU=;
        b=X2MGnLSC84LOq9mlSJVV2u3aGYFlR/0VGint5sdKzelLmHUCKnnXruH2sF6wxpsTdW
         e5CPnHRFHKnUa8jLXHWyVvJfEEYAGRGS9dD6jRAkdTqPVcSSSrlFNeWewKtpCu3gLVYx
         4PK286EofxLg4536iVNkiAZwwqay/QSyPNG94o9k8ihTDomlCvxbS5AfE/eLLGR7JpxA
         XNzUYcJDLKGnKsQ8lJ0Pj0ftKESiIgj8IvYGVMXbiavQfeZ/sPpJM5gYXCfEjeWoZP/7
         4yS4xE83//Evaa5jo7ayJ9Pw8CTMOUazISyKPF37ZcsHGgKJn+bduiFuYOh/belXZgnu
         oCTw==
X-Forwarded-Encrypted: i=1; AL+hErGtDXr0TrLMHzasUwV+bJZimZnxMPEkEXQQMewJxzO8HUhWr0q3WjAIKLSF1TzWaKIvFc4bdmnNMPWJHzw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEo9umzdm5y01P4mR6AUQP0/DUSW0AyJzm7sfgukw2hs+JHNX+S
	xy5ZKrjKUWyzjh3q3m8Ln5wMMZ+zvo+2vRumNZx8HPd/CrRjgB7LoJFo
X-Gm-Gg: AZFdTZeBdCbPO0K3xiyEWmcedNPw3rdUMwr8bIUTKTl3QXdF3b2J4d+a4wcgRHvQggV
	rG8qKAH8Mlr5VEHTLDw8O1PcjfBUcRKtjeQeFAZwgY6us4FVl3w1xHO8R7i3VEIHAXt3be6AK+3
	n7pxXR+BKwHSFTLr5qEYT6WyDkOJNyVKIfX4WNC/+4zlvyzqhR//lqLRzGHBEo6UxxJbdYA0t6g
	ySLpqE/M50tZJxTCMLwKZVe/BE1y9SMZWMdR0IV4i6ulP5HeRqc+8zHE7uYqFSqbyfMOdl5A/fB
	Z0zm3OQ5/M5Ix47IM4eP3hwn0DLZV5OEiXRyiV3Nlz7gWwfaaQwZF+UKOG+WI5Dv8yVjM1FUUHR
	2ZT3JneFwVSX1k5kSeWtD5m/pWMKwHqaIucxDhUtSkFEfABG6iC/HyuOx+sATereRYrKscB2hFb
	aBh4UpCjU+jTLZBzfg3mPMy+AKykPKf0qPTzg74PEGVw9IhRB67B04HHUgOcLu0piByLXVREVOU
	xl/ngh7/Yz75hsoGZxcwoO+dTMx2pDm0NciIauDrqslLiQgNEnFJqnu4ZmbCwLPOvzeMD6DvKLI
	iwcWsKb9yk+dytQkv4hjfBk2hAn71fdpZU4mP41vPPNlCtkX05g7rSaV7sfz4QklMf1vsGP5WMQ
	5CA1f3XwQYOExlQbm+A==
X-Received: by 2002:a05:7300:8c2c:b0:383:f646:9feb with SMTP id 5a478bee46e88-38b181e6c60mr4644783eec.2.1797983177848;
        Tue, 22 Dec 2026 15:46:17 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337b35sm39632249eec.12.2026.12.22.15.46.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:17 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/4] scsi: target: core: Write Exclusive and TransportID fixes
Date: Tue, 22 Dec 2026 20:44:20 -0300
Message-ID: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
In-Reply-To: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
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

Under a Write Exclusive reservation, core_scsi3_pr_seq_non_holder()
lets a non-holder through for any command it does not list whose data
direction is not DMA_TO_DEVICE (unregistered) or is DMA_FROM_DEVICE
(registered). Review of v1 [1] pointed out that the direction comes from
the fabric. Tested on an iSCSI fileio LUN with emulate_tpws=1: from a
non-holder, WRITE SAME with UNMAP=1 and no data-out discards the holder's
blocks if the non-holder is not registered, and WRITE SAME sent with a
data-in buffer discards (UNMAP=1) or zeroes (UNMAP=0) them whether it is
registered or not. v1 patch 1 extended the first case to registrants.

Patch 1 lets only DMA_FROM_DEVICE commands that the switch leaves
undecided through, for both kinds of non-holder, and keeps the explicit
PR OUT conflicts. Patch 2 rejects WRITE SAME, and UNMAP with a
parameter list, without a data-out buffer. Patch 3 is the v1
compatibility fix, now an explicit list: VERIFY and START STOP UNIT
(START=1, POWER CONDITION 0h) for the SBC emulation. Patch 4 is v1
patch 2.

Changes since v1 [1]:
- New patches 1 and 2 (bypass reported by Sashiko on v1 1/2); patch 2
  also covers UNMAP, whose parameter list a data-in buffer could supply
  on fabrics that pass their own pages.
- Patch 3 replaces v1 1/2: no direction fallback for registrants, only
  VERIFY and START STOP UNIT, not for passthrough backends.
- Patch 4: ISID length from memchr(), no strlen(); the ISID is decoded
  once and returned as text in a buffer the caller provides, not as a
  pointer into the parameter list (Sashiko).

Tested on v6.12.113 with the series ported, iSCSI with two initiators
and tcm_loop with two targets: probes above, UNMAP with a data-in
buffer, the no-data matrix for types 1/3/5/6/7/8, the TransportID
cases from v1, and the PR suites from [2] unchanged. drivers/target
builds with W=1 and no new warnings after each patch.

Patch 1 conflicts with the nexus registration series [2] in
core_scsi3_pr_seq_non_holder(): with both applied, the lazy lookup of
registered_nexus stays before the "if (reg_only || all_reg)" check.

[1] https://lore.kernel.org/all/3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com/
[2] https://lore.kernel.org/all/362d9b46-7a57-41e6-baf8-d281479beced@gmail.com/

Ciro Iriarte (4):
  scsi: target: core: Only let reads pass a Write Exclusive reservation
  scsi: target: core: Reject WRITE SAME and UNMAP without a data-out
    buffer
  scsi: target: core: Allow VERIFY and START STOP UNIT from non-holders
  scsi: target: core: Reject malformed ISIDs in iSCSI TransportIDs

 drivers/target/target_core_fabric_lib.c | 56 ++++++---------
 drivers/target/target_core_internal.h   |  2 +-
 drivers/target/target_core_pr.c         | 93 +++++++++++--------------
 drivers/target/target_core_sbc.c        | 16 +++++
 4 files changed, 76 insertions(+), 91 deletions(-)

-- 
2.55.0

