Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895641;
	b=QnS9nq57bPeuJP83gpMU9HfgDLSt9NyNLXbP4IysWwxASB/ecT0k6gEjphpCxN0RA9Im
	 jg9/FANQStnALgXAhnmpSxuEg9kcpjERDI7cFa89Yh3WQJMmR7Dr3IO7Y45vnohKLdiLO
	 IsWTtzeLBWGUV1tHLfkxFwhnE/0Pv8qb/hrokR9eu6IPsdpiOmsrO5iE5boZ1zCBiHQfY
	 5+bGdwOPditiuP1dftYtdPI+GgST1bBjydFCgSz1GKoH+KkrBCCEl+lnheCeTyKOIdDlu
	 3Eu0UXVVe2d074MSmMGMEQ7K0nuPoAYTFjYjdFMhx/pMSBfJMDniv5R8I+mjdKR3/6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=w3FqKTpdsGqzA1wTDTBgxZCtFDcjTDhzNBZulgDLWaw=;
	b=LWUkr/d7/C3WT06RA+3gcF66E5ku3O8Nv0ZsLVco2T2dMlOpAMXOCGCog3+/O/oNfJ+h
	 omOtZmBqSBYyBlOHjZI1dBlOup0Tj5PbX/MHSf6CSpVMocfeEEEsC7zP+DRG4zcjt4fbZ
	 LWlXDb44fhJaQLQjuOO9QWdYLBPk7nwp0UQ9o9Iy1pt5+KMCarxGZA7wOHenJOxXYCAeR
	 +Eyr8UfgtgvaIpuwDyDKMweDgEJizlc8DB5nhfBc/MiYjuMADDHk0n9RP+p49IZZ9hq29
	 c6kMu3faBRdhG9YJ3NYFOicT0S7n1DzG61qCQs8ofO+GFzMTX9JmWp6K2rDwdILm9pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=elmrvn9f;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42548606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 13:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42548606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=elmrvn9f
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso6874217f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 05:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798895640; x=1799500440; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w3FqKTpdsGqzA1wTDTBgxZCtFDcjTDhzNBZulgDLWaw=;
        b=elmrvn9fmN9/md6QMTrcH9VT9cbS9k6loPjxTXiNtVJNxpf9xPSGbrGkNbp70s6M67
         I5CJ0YiCceEA8IPCdrXN6u+tKqmjywnmS2rklF2+zPmM+/UkB+iDq/SVQ9fF+PLFWWPs
         1Ir1fMS1Gbs6Yx+jnWYCk9RmD5mN30cCeXEhIPVlN2JbGCdRcNbWbwtVZRhF9hPJ1wfK
         sdayiSPrCHeqy9100817zd7NWRxcwjjqqra9pdpteSrHsjUg9ze4tszzpxXndot0M2vn
         BHPojd3DrIG7S1MM+32a0iuLazs4BjudeD3CF4COUJu2ieHjDkR18JKu0zvGzY8DszYY
         AwAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798895640; x=1799500440;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w3FqKTpdsGqzA1wTDTBgxZCtFDcjTDhzNBZulgDLWaw=;
        b=UOPDNFUzdBIZg4Bu+AWYqqn1l7dMKFw1GEh8LT5wK6aswnYt3uTLyhG1FK1w1Fu1c5
         eoTyNR0lDUYlpaoWAcQNmfz4pgVbk3uIn+aFFgLsREF19pwwUCMHDVCTCZxW8QUNDWXs
         +1QihlBRjsuMrB8/B8Yydg6WnTQb9EBp6C59oogAMYkUYTzl//7jIu9fLamAQkf4HXQ8
         9b72MhCH4WKBlVQIComYEOkps8PdcBOKYwpn7EI2YlIm1GlNDjawkKNM+JiQU6gLgCPb
         DKThbQ+eC0JQBG9t3RPzGuujHtx4TI7fpVDjHpNfkijmKiFMx8mQANeeIK/W4iYHu0jG
         JZ+g==
X-Forwarded-Encrypted: i=1; AL+hErHuHZc640qsrd0kR2F4V3s6IHelHXQkHstOhy8H0bN1rRycmEES2Zzzs+vOS+I1mVJ18pWzrZPmgNbaX7I=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2jVy1ruJ6bEaVgtuBpmBQi8AdJtvhKbqeKz7LGb1CiYdWMuSv
	Wk9GC62qQAOdS30yx9eucC8QUF7xPkz5OAzqbdL5Elpmehrh4sraGiDT
X-Gm-Gg: AZFdTZcUwO+ZucVJadVWGOdqDisGyxWnEGBAdhsBMgvh/1g+XQ6TodMzbnPhFCcWc5v
	K/ln5+u/sPCZXGlkm8jgHi//GRz053qX5Th15tSVxix/+z+DhQC+0z46FlWc3GAqLyd0J2eptKG
	TigepjLijHTzAF/QVi3NVtM6OeE5qFc+CXH1A8WGqPIObDKCFeyk+JjbAus9rlteySzvILaH51s
	SAHSaKZibSLplowO8E1GDSZIZWRTnYPxXo9gfNpWOot6SuaVkFlTUCIJRFrsoeitKo7YmwwelBk
	83DoNNA6a+BMtM49ECbkS2z5/YtCUPYAapFZbvuIeu8e8VnhVOCx2bWhFAcfyoszYxeRJRCL3lX
	D00boNaKAXG6dS4fA4S4HmpN6XS7L0yRoI4AidEN7cBOpYRHKR9Cs5U180eyWrhqFfsOcGNhNGU
	9zNi8v/6VeZFw3zmbUGY8MKvvBwH49Lp/LB+8ETY0oJxbREeumAc7szg3t3R3VBTe4SfNtTHVkk
	qE2qh4oe5DE8UC0eTBB+EbjIijW3Anay3w/M59SbHDtfsSiAWgptA1me7zskX4XA6jt6IgGYkJ4
	erYeCFX/A/URa5C5ZypbY2YKa44RH36Dym08csxggGvnooyVEmmVB+9Fa+z8UlNxVL8PqmwoCDB
	y6J6OHCwXWI/ynveVC5yYVqb0T0vDi++3G4IOH26XSZUHw1vxg/Ne
X-Received: by 2002:a05:6000:4912:b0:4f0:1654:4cbb with SMTP id ffacd0b85a97d-4f016544d5fmr57639010f8f.50.1798895639620;
        Sat, 02 Jan 2027 05:13:59 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm85685798f8f.30.2027.01.02.05.13.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:13:59 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: marcel@holtmann.org,
	luiz.dentz@gmail.com
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Darren Horrocks <killallthehumans@gmail.com>
Subject: [PATCH v2] Bluetooth: hci_core: Fix false LE tx timeout with shared buffers
Date: Sat,  2 Jan 2027 13:13:51 +0000
Message-ID: <20270102131351.2256506-1-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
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

If a controller has no dedicated LE buffers (le_pkts is 0), LE and ACL
links share acl_cnt, but __check_timeout() still goes by the last tx of
each link type. Once ACL traffic has used up acl_cnt, an LE link that
hasn't sent anything for 45 seconds looks stalled, even though the
controller is returning buffers all the time. Every run of the tx work
can then log:

  Bluetooth: hci0: link tx timeout

I get this up to 160 times per second on a CSR 4.0 dongle (0a12:0001)
when streaming A2DP with a game controller connected over LE. The link
isn't dropped, because hci_link_tx_to() only disconnects links with
outstanding packets, but the log fills up. It also happens the other way
round, with LE traffic using the buffers and an idle ACL link.

Log the timeout only when there is a stalled connection to disconnect.
This doesn't change which connections are disconnected, or when.

Tested with an emulated controller on /dev/vhci. The false timeouts are
gone with either link type busy and the other one idle. A link that
really stalls is still disconnected, even if the other link type keeps
using the shared buffers.

Also tested with the CSR dongle passed through to a QEMU guest, with
heavy ACL traffic and an idle LE link: about 29000 false timeouts in 75
seconds before this change, none after.

Fixes: 116523c8fac0 ("Bluetooth: hci_core: Fix not handling link timeouts propertly")
Signed-off-by: Darren Horrocks <killallthehumans@gmail.com>
---

Notes:
    v2: Keep the separate timestamps and only log links that have outstanding
        packets. v1 used one timestamp for the shared buffers, so a stalled
        link was never disconnected while the other link type was busy
        (found by Sashiko).
    v1: https://lore.kernel.org/linux-bluetooth/20261228182954.1452647-1-killallthehumans@gmail.com/

 net/bluetooth/hci_core.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/net/bluetooth/hci_core.c b/net/bluetooth/hci_core.c
index 024960e9af66..82265f047c4e 100644
--- a/net/bluetooth/hci_core.c
+++ b/net/bluetooth/hci_core.c
@@ -3696,14 +3696,15 @@ static void hci_link_tx_to(struct hci_dev *hdev, __u8 type)
 	struct hci_conn_hash *h = &hdev->conn_hash;
 	struct hci_conn *c;
 
-	bt_dev_err(hdev, "link tx timeout");
-
 	hci_dev_lock(hdev);
 
-	/* Kill stalled connections */
+	/* Kill stalled connections. There may be none, as the buffers can also
+	 * be in use by another link type sharing them.
+	 */
 	list_for_each_entry(c, &h->list, list) {
 		if (c->type == type && c->sent) {
-			bt_dev_err(hdev, "killing stalled connection %pMR",
+			bt_dev_err(hdev,
+				   "link tx timeout, killing stalled connection %pMR",
 				   &c->dst);
 			hci_disconnect(c, HCI_ERROR_REMOTE_USER_TERM);
 		}

base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
-- 
2.53.0

