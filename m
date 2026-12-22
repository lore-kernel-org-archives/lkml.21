Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923257;
	b=IubFjFy5xEXn8jezALs9aaYB0u8ypjB0g+EWGmBN/vkI+yQMZNUy6av08EG189Urd+Lz
	 TXdkEjzjtk9Lnvua12xoPyvfKoOcn1N/mTwnAk5OghRnUppGhEcQNNxbsdY4Y2c//7EK9
	 pJMJBlHxR8HqrkzJrN0kXADsOS+NNTpDEEyTu+vyJS9/NZarX0ESMZf5IWcLV57pD+VwQ
	 XZ8WulX4Esy9RGzN+MeihH0xv61uDFTRPmMjWphtjhe2V0GaHvTHA6FGkPgr15Icme2dE
	 qIfiF2btaQs/GHANVC+Ln5tOFm1X3BZZmDL0ydnXdWGoKcoAjE0qPcaasbtz3Py0iTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6lb8ijaEUgbPRpkR5iv/nuj9djc5WvwAO4mWlCFozQw=;
	b=SKdAbVjYw3JcSrrEiXICcEhOPmsj1Hqlh7LlLwlFB2qZAQcnjiX8VHQPQoViVuKBpvUA
	 5vIHb2eRFKj0W1n1x8pFFv+XmSwSCITLd6QZsjp+2fGFGPNcJ2Bs6qd9X2oXu6f0nb3hw
	 NBMiwmuwqnT7rp82klb1MQncIZQCnadC+PXQC1RRg9cczmYYklfsMXpIzK+fd1j1J25QU
	 XCFwNyr6gDG7lo6tpSCyxkZj9S9eu1ez3g7HyRKI6C6ebVAgq8AV57UF2qNqBcyXVO1Dk
	 bG9P+QIOpEotO3GP3hko2T+ksdrH6TTJr42fb5sUcRAtj/M+FopDZ9lOkeXxvDIMb6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rl9Dot6/";
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29333606A33A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29333606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rl9Dot6/
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8f23caebb97so324373b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797923256; x=1798528056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6lb8ijaEUgbPRpkR5iv/nuj9djc5WvwAO4mWlCFozQw=;
        b=rl9Dot6/QYbkF4pyiPHQDCg2f3qUrCMn4YYtDwKBmXO22Gx2YFR/VsKdvA/lXt5ncg
         UdAMk/JgB/pgp3AWYsd8oslmlwNLFGyr/6V3xGEgycZA7LO/5nHPc0yDhpbGcp0yONGM
         /delG+a5T+X10BNuv/Vv8kIAbiJWf9VB46lCFYBPj4WiMKWjNVaX2JJ6957nXwKZWuXS
         bb9EqRRHoEAlFbcAJzcb/esxjlSLhtCTKDI6CWa2kcmQv/TXsEmlcTaRp1cBGJRGj0qS
         IlmzZLnnwutSBZJ1izhwfEFM04vjWv+riSITi1yFZ12pUDdaSTz2/jlRjOig/C2KB/Xx
         3hJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797923256; x=1798528056;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6lb8ijaEUgbPRpkR5iv/nuj9djc5WvwAO4mWlCFozQw=;
        b=Qwycnrbhes5rEfP6t/AikUt49dP6guKfQsDlsfQuVrlrs0b9TedpSDMH+ZQT3VDZFN
         Jlce9+XCZVBnURNFXgIoR40U+71LcY4Z6qw3gJJR3Dhv81ENQEbhUIBt5Rdnnd3MMYjw
         68aYWuEDr4tRZ8BITPX5KzNWoEAiWJxOyrIbhmSKQX6XgtZnOYt1Gzv2IacubMH3t468
         TQPPbLgP87LpCR60TBU0+DFY/jqEu+7+EeTBBb8sg2wGHHw6t9Tawpvevwq63O3/kDgy
         z1YivkQZxivmkHl4aO7e023eeHtJDkdz4olDRjFGkTcysABOXzziY5VLn9nsnfUBZMi6
         UEwA==
X-Forwarded-Encrypted: i=1; AL+hErHhU6NxNAsaMYlWXQeybOOH/aobIxnimagCY8JU37FgHlNa1yweCJx54PFMcU6x6aQ0Ic+rqyez+80sUsU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfUCgJn42YYC+1WDESIfWaEwnKhNDEFobamxoVi4nQK/xNUuyE
	lWPGK4sWAtKa3jjHDieNjFZuZb0jJAFyvtTBIoHifT4EsKvCjWVKLaPcz0h+Yo1Q9o0=
X-Gm-Gg: AZFdTZekFeltgyhnUHpf0iaysCjnPGefGBuQItzA26ZG2rIupbOvqTRz/Q93NRLqoVc
	X5oLUyb3WA38ZZFqKoWjKq0Gr1gdhUqbeNWDOMIkb21rdoLj6BFFeZ0l3X37s+aq4WcW8oP/hhj
	pLBsjp/AvuuqdMJBmcSEB867jWRjsUn289iSHF1CKTb2dNN5i1HknwuWgtUHeTTVr7jTcRGV1Hd
	CS353SZlZNBG1JiDNFM6zv4i7wX9o8ZFW1/D8wm/vxK8zQ6WwcuX+Uq7kCiYCkdzlkogjHgcz4j
	OtgfeHjiL2tfRq1jImgr4EThDbLShAAFWPhcxhekO69W8Oh8aoSynimbXlbRcv+53DIVUS1DHTT
	QYpUAJWO/tErZ2ktMJRTcm/lU2mz/aNAOilEKjllgoUn/sxVcRqGRwzs59wtQE4gC83BqSpik5O
	TpEKTPI3jZD5z27vcfP5HBjQIG4ycwUI4LAhcBUDapaK2VIvOvQNPKUh2AvaUK/8dbqfi72lV4G
	1mT5fUQ5WGXbIa6G9AFdy/lE04S8EFdbM/kUL3ygzckOnKrOxzxiNZu4K4ZcAYNpUxUZNQjh1lG
	BXSEL0xESqE6soRfbo3r8g9Lkp1g+doaF7J2L4WvNY//LI2BpycMd/z63enTL2GyAAjSUNaO6mz
	HemELQY7MTAHEUfIqO/Q=
X-Received: by 2002:a05:6a00:92a7:b0:8e9:cfd7:adb6 with SMTP id d2e1a72fcca58-8f274e39953mr1045675b3a.54.1797923256458;
        Mon, 21 Dec 2026 23:07:36 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462529bbsm7482483b3a.23.2026.12.21.23.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:07:36 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] scsi: target: core: Reject malformed ISIDs in iSCSI TransportIDs
Date: Tue, 22 Dec 2026 04:06:42 -0300
Message-ID: <709c8c0b-cb8e-4a42-8246-2d1f8a9681a1@gmail.com>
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

iscsi_parse_pr_out_transport_id() accepts a format 01b iSCSI TransportID
as long as at least eight bytes and a NUL follow the ",i,0x" separator.
It does not look at the ISID itself, so an empty ISID (a NUL right after
the separator) or one that is not twelve hex digits is accepted. The
registration that SPEC_I_PT or REGISTER AND MOVE then creates has
isid_present_at_reg set and a binary ISID that target_isid_to_bin() makes
up from the text: zero for an empty ISID, and for other malformed text a
value that no iSCSI session reports.

The field carries the hexadecimal digits converted from the binary iSCSI
initiator session identifier (T10 03-203r2, the TransportID update for
SPC-3), and the ISID is six bytes (RFC 7143, section 11.12.5). Twelve
digits is the form that preserves all six bytes, the one in which
lio_sess_get_initiator_sid() reports the ISID of a session and
iscsi_get_pr_transport_id() returns it in READ FULL STATUS, and since
commit fb8fd1da808f ("scsi: target: core: Compare all six ISID bytes
when identifying a nexus") the only form that can match a session.
Reject any other ISID, so that the command fails with INVALID FIELD IN
PARAMETER LIST as for the other malformed TransportIDs. Registrations
restored from APTPL metadata do not go through this parser and are not
affected.

Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_fabric_lib.c | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/drivers/target/target_core_fabric_lib.c b/drivers/target/target_core_fabric_lib.c
index ccfeba6451..150832cb7a 100644
--- a/drivers/target/target_core_fabric_lib.c
+++ b/drivers/target/target_core_fabric_lib.c
@@ -299,6 +299,7 @@ static bool iscsi_parse_pr_out_transport_id(
 	u32 tid_len;
 	int i;
 	u8 format_code;
+	u8 isid[6];
 
 	/*
 	 * The 4-byte iSCSI TransportID header (FORMAT CODE + 2-byte ADDITIONAL
@@ -373,13 +374,17 @@ static bool iscsi_parse_pr_out_transport_id(
 		}
 		/*
 		 * The registration code reads the ISID as a C string, so
-		 * require a NUL inside the rest of the descriptor.  Keep the
-		 * existing minimum of 8 bytes after the separator: a valid
-		 * ISID is twelve hex digits, and target_isid_to_bin() falls
-		 * back to the first eight characters of anything else.
+		 * require a NUL inside the rest of the descriptor.  The ISID
+		 * is six bytes (RFC 7143) carried as the twelve hex digits of
+		 * its value.  Reject anything else, an empty ISID included:
+		 * it would be registered with isid_present_at_reg set and a
+		 * binary ISID that target_isid_to_bin() makes up from the
+		 * text (zero for an empty one).
 		 */
-		if (buf + tid_len - p < 8 || !memchr(p, '\0', buf + tid_len - p)) {
-			pr_err("Incomplete or unterminated ISID in iSCSI Initiator port TransportID\n");
+		if (!memchr(p, '\0', buf + tid_len - p) ||
+		    strlen(p) != 2 * sizeof(isid) ||
+		    hex2bin(isid, p, sizeof(isid))) {
+			pr_err("Malformed ISID in iSCSI Initiator port TransportID\n");
 			return false;
 		}
 		*port_nexus_ptr = p;
-- 
2.55.0

