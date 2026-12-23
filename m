Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025133;
	b=gb1EAaZPqWvnXWqeKcogP8YHMRj6X05XCoXu8/JySwgk2S1YscAxVgzxeyCAigxYyZ4k
	 1zPgIODGtDmjX3NrUsAuc69w63AWggq7c8bC+W463o7McRDcm7tgjjT37BEXiK3oMjNq+
	 OwQ5N303t/Je4vM9V6c5YdKyltJgAiQBiQeRNo07GzlW74JOIDzYRvpTUMbPoqjcV514e
	 SrUEDmvxw+G0bmrj6nYSWYQxVVygwjLBzVY3zfE+fjTvXDt51kIMah763qdoZ/B3glEaq
	 La2gvZgJwG0Jg8RZfqHU5U8p2N+sWPfrGRa234Ro1AXP06igjVBIFQnNDPEzjhqVRqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=740pi/4iVfoRn0DRv3pfGqHaedpumSja38YscliCX6E=;
	b=06mvdG6Rp6xXUmu4Fvv4Odih2s+c4KTjnH7crPZTENGvQ1QvbyQLQm9aNYZZLvETP4uO
	 4shJP/csH5jfR1ei58bt77aHaV9GdMkgAX9IgpaDRbhMYEvD7130HCLkar3oMyszBmILg
	 CsLkd910Z05b4Ip7BDB9xZZbKyy6bcZu2MbhD5qIe3vDmweb8uhlq219G08YYP4XhD7Kr
	 lsklmeYUzIXhVFlaws92/CSRNPrULmzSNUokFSPOKqz2AZZvZYjcwHaJxedAjoGhIwhdN
	 u1jHedJQcpUuBhoieh1Rtaz+Qn98HqC7mw9lJc1P1u+77y8y/+O6LBDZjAgC75B9I8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6w9hNi2;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9465606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9465606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G6w9hNi2
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-560a9616537so1222821cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:25:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798025132; x=1798629932; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=740pi/4iVfoRn0DRv3pfGqHaedpumSja38YscliCX6E=;
        b=G6w9hNi2SfHR4+qd4J1FKgbTRBaZtUItvA6p2tN6q3sKpt2sBKksovmKVWx1p+Oj3v
         O4AtiwNvvqAr6IKbVR1z34zd/Dl5YOMYpeJ1eXh1IBw42NmMoRzRWz3DXh3t+B8PX6VI
         mbn0mvpmi4Pgh2FbJyhCumP8mpjVQuRDEC1gMJLL8mByHWizjDnICoGj9oKC86CITWqn
         kjPCIxnv0GDx03Ech2dNJVmvy4NN1Ocwy4qR5NUfo+twWhNxdGo3inDZ7Ob+hhIVZP9V
         NgoRv+1nCL7doau4JhSAYRtph6cFJQvDyegj3UXM0tqFZwujIS2iRAs6cTJedAu8NJq7
         mz4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798025132; x=1798629932;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=740pi/4iVfoRn0DRv3pfGqHaedpumSja38YscliCX6E=;
        b=VOoKWtyb65+EiL1jClcQbExSjb/D0u6ejtqkFt/eNtJBCi7z+lYF06O0tCgZgdn9vB
         I+IKkGwUXdy7+YpPj1a5y1D6ZE1XSl+ABh+cjWeum5b8+o6x28O1+/4uEwV2r9aB2+4x
         ggdL0fJ021v4jOkbfl3XNKJ3PbU/1WCzv/TE+rK0RGFUODiKoOlePzljNbGEYfo7UdG0
         q/gH73FqEL/We3vWJY3aN2UVJ4fLUpFzuvrPSp0aGDrTJZfBqq0aDkmb7vrNE+5H5iGY
         R4SnwMNgDlgsmGB7BkImBUvNZlYl6+qZiOWLyFaNTfDAv8Uqo2kLoiX6tmAOOVamMaGs
         61HQ==
X-Forwarded-Encrypted: i=1; AL+hErEH6CU+oIkMc11TDbDaamMIvI2oJXhEXAm430+ajstgP8h00Vv6voZL7oNTf0czIoU4dfaVxcMMhZVERaA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+sfYdglskm0tC2p/Yyt03JByz05qpm2vFoKiNNJeEH+xg1kdJ
	GnGDlocxmmORZbjqOee4fTT+Db0CcVQVbAmuXqe3PPeWS+3ljc9Km2+uC9CuE/GAvO0=
X-Gm-Gg: AZFdTZd0x/pMn0P5lW4XQ9NWShCGw5vsJb0/cIRfk+lE53Eu2vKJ8xgqGzKN65CKhTF
	w9C1dI8mRgoZbUqJ0akoUTXGiqoKoagRayP4oQF2nL7hA7oaU6qUMxdvPoOq7hilGVpWZdhZarP
	U53UhZ3GxIQKb7eou9kZcZAEu0NVWIs0gVO283/8t3cdUI8WZ5R75PJx2rnIkMT2iPE2NvxA8mI
	VjQzCOi+kWRrkkYXtscYmmxUzg5L3aOmxqr4B6VkhIJiYiCD25AfVroeifOC+lUwdiYBfr1wXK9
	3JujDJR3wNDyI7yb5G7JeBCP/rf1cdlMITF0C6cvk8k+IsimtZchD7kouvzd0nbaZju5sH8QGCt
	ev/UIBNYN7aHhJdyix5qyDOmTCYMiyLDn7/dF2mDVtKtzo4uRBQKixvuNXVS60ORyaeNFcecMRr
	mpyjm14BfhmcULyfRXRCn2zIelHry9Jl9wIl6x0j/d8mhONtdh+QElls+VX3Uruigzexk6rbJhn
	WTzatlyOZoWSTVvZFYm1A5xOIiX55caws80JSA9dxp1hWQhUmJgiOUZ118rn+eHfxYXVSFZ1xXs
	0si6OMGtTsxv6bm6IBfywBn8z9VwT9pqZaPdoUEToswHQO4j3gLyggo=
X-Received: by 2002:a05:622a:1a9f:b0:560:71d3:da8f with SMTP id d75a77b69052e-5608f485cf6mr83636301cf.50.1798025131646;
        Wed, 23 Dec 2026 03:25:31 -0800 (PST)
Received: from AX370 ([2a01:e0a:966:e260:c02f:2645:a5c8:ab56])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68193fsm113688401cf.24.2026.12.23.03.25.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:25:31 -0800 (PST)
From: Guillaume Mucwicki <guillaume.mucwicki@gmail.com>
To: pkshih@realtek.com
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	Guillaume Mucwicki <guillaume.mucwicki@gmail.com>
Subject: [PATCH rtw-next] wifi: rtw88: 88xxa: take the RX channel from IEs during scan
Date: Wed, 23 Dec 2026 12:24:56 +0100
Message-ID: <20261223112456.174315-1-guillaume.mucwicki@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The Jaguar PHY status does not report the channel, so
rtw_rx_fill_rx_status() uses the current hw channel. On USB, RX is
processed from a work queue, so during a software scan a frame can be
processed after the channel has already changed. A 2.4 GHz AP is then
also reported on a 5 GHz channel, and connecting to it is slow or fails
with "ssid-not-found".

Set pkt_stat->channel_invalid during a scan, so that
rtw_update_rx_freq_for_invalid() takes the channel from the beacon or
probe response IEs. Don't set it outside of a scan, because the frequency
would then come from hal.current_channel, which is the center channel and
not the primary one. That is why it was removed from 8723b in
commit 1cca8775c2e5 ("wifi: rtw88: 8723b: don't set channel_invalid in
query_phy_status()").

Tested on RTL8812AU (0bda:8812).

The scan-only condition and this changelog were written with the help of
Claude Code.

Fixes: b870b9d31c9e ("wifi: rtw88: Add rtw88xxa.{c,h}")
Link: https://github.com/lwfinger/rtw88/issues/474
Signed-off-by: Guillaume Mucwicki <guillaume.mucwicki@gmail.com>
---
 drivers/net/wireless/realtek/rtw88/rtw88xxa.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/rtw88xxa.c b/drivers/net/wireless/realtek/rtw88/rtw88xxa.c
index 69582929f886..638e0c0edc35 100644
--- a/drivers/net/wireless/realtek/rtw88/rtw88xxa.c
+++ b/drivers/net/wireless/realtek/rtw88/rtw88xxa.c
@@ -1607,6 +1607,14 @@ void rtw88xxa_query_phy_status(struct rtw_dev *rtwdev, u8 *phy_status,
 
 	rpt = (struct rtw_jaguar_phy_status_rpt *)phy_status;
 
+	/* The Jaguar PHY status has no channel. During a scan the hw channel may
+	 * already have changed, so take it from the beacon/probe response IEs.
+	 * Not outside of a scan: the fallback is the center channel, which is
+	 * wrong for beacons on 40/80 MHz.
+	 */
+	if (test_bit(RTW_FLAG_SCANNING, rtwdev->flags))
+		pkt_stat->channel_invalid = true;
+
 	if (pkt_stat->rate <= DESC_RATE11M) {
 		lna_idx = le32_get_bits(rpt->w1, RTW_JGRPHY_W1_AGC_RPT_LNA_IDX);
 		vga_idx = le32_get_bits(rpt->w1, RTW_JGRPHY_W1_AGC_RPT_VGA_IDX);
-- 
2.55.0
