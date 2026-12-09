Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802625;
	b=N6B15cSJFe1fn5grj+TZNnnSwDSWaHVZ/ioZ2oS6MpzNr/1d1TxZVP5EtxFv7bwsiEDC
	 Er8Zlq7WSmirvyt8BpZ2Kx3Fn/Wyir5Tv05xKBy1gloMu08qGXrtsglJtNskiBsamjRlC
	 fCpx/GLGtccZsN80QBETO2I5iF7rkd3oHdX/eHGqLQADno48YQ8sEnx0d70Pspv+5jTk4
	 a9veyHXJ7/epBAxh6Eb027+KS31S7cajAsZD41uFmbKghkCN3mRP8IgAISQCbsOywfr6X
	 3xtks02+xa4Z02vhnSVA4Guna+e64v+Y43wUumIBegZydMaFdeOehxPnCJogphkXgzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wO/IzdtdUbs/5p3Rq4WBssUdfwVXulvEFy2RCDejKSM=;
	b=rGIlUN7W9yrjVYbXNAi0pOsRg7OSgn1m51SBJf0Vm3+GX77+CUs/vqa/VxEkEOYRxY/Z
	 lVsi02VSbHLmq2vfoEof1LkX2/JA8yJM3BeY9p32dRhLXb/63JQUFJrvQJUopmRx5R5yw
	 xOPnPEqiGxOOegd57Uayoouf1Cgxcy45zmmTLbMCo72hkQrYOrFy8WopJCwc+z5hHMwOu
	 Z3qSRSUtXL5yyr9J1Sp1HwIeSVOkqtv5FfpZ3W8qJmzXddYm4XEKCe8dc7NcmE+De2IH7
	 FgNdwsdasSxGNO+HLN0dyxMX6EOAOlylfAo/+jrJGhwMkdQsIEciz8NMdhmOB11hM0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Nw5xegBV;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C698606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C698606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Nw5xegBV
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3866a784546so927744eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796802623; x=1797407423; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wO/IzdtdUbs/5p3Rq4WBssUdfwVXulvEFy2RCDejKSM=;
        b=Nw5xegBVhtIGqNVIKX8bOg9YG3z/XRscBEl08HVFOnLARnGBPTD9hLKLrq0W1+hzB3
         pSDmq3TH1A4nTIz/6SE4J1LFy3HsBZCTVVGuK4wyR51HDq3MfU90tLLCFwgNr65GW5cS
         b/yRq7PlEQOgdIXdJqMdXoaTkE2s9Bnf2gk6k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802623; x=1797407423;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wO/IzdtdUbs/5p3Rq4WBssUdfwVXulvEFy2RCDejKSM=;
        b=PmQjbUMR7YCicFRNOlHkykVBF5tATNeef7Urj7qslLCe4iHf1aVNkg487KyHEEqL2/
         4MK9Qpq7iPXbX1/6UtxIuRufbzPyR7CVsk1++gHVKHG1X1PMxxn2OleeUaMGfQ+b2QTT
         d7RmWI35RH81QVFqdkL01NsZ632hmlt/FAHCCeE85kJXXoht8WZH6KdjHrQs4j1EFcfp
         MP7d8QYmAOc8DvHSeiqnMLFVCvwz/CfSbz640oxphYZ6Ilbgy7zIMSwjM7PgNGNvVPwX
         cwHbP8WkggI1tSEJYaXOtaiCBmKgfCEE4dtpo1l+abYLAJoS0MOOSWAjV8fM1QdFgmmn
         hnww==
X-Gm-Message-State: AB4q+uH6fK+Uuu7cQZsBij2KFYRCf20Fr6XdJr9eGLFMcbxs7mPQmqQ5
	+eEToh3tG7b6OdnZU01qMoh+ivoJlykk0lM3F2DeDEB8p23DOWMyTMk9mptyg6gDw5Q=
X-Gm-Gg: AZFdTZdoqiLfx60UXZRowhx7NYiSVyrSiKwBPu5JC/fded/hzBnPqeVKEbO/6k+H5T1
	Psvkwq3cCd8gAHFaCxWCOj4nwQmxctxVQQPEKtk0tEmt3ijKpqaXbqTgI6A7YxpeZ73qjiP0QCT
	E7kjTBlt3Sp/0zCYXIZoeRfSpGrnZ4TvBy9JWW19/AhFjYeCXWvpq4O8BbeklfsukzniMa3OVhn
	eW9WeRstGXMifVHn56hJ5FAevq2cPTZjC1Bliqkw6/FiHUXLsuQOl/Rs2GzDk1ri0Qwayx+GTqn
	NtAlwAivIpwwMvVkJY2SjmAflHci0e9t0JzGyQvF9woEOYzxeGMPxK6Disg3q5NmwphooTF0rOl
	szzriO8rfDGMywfOqr0iDiu54RuiS5G5tHLj1tdxXXV8/mpE8ClMImzHdVeOl1nnOKl+k2HvUEf
	o2VGyungv80SuqUReioujYSyfrW3mC3pWBg8JJt55CkldQLydtmD0ZB7p86WsLej5+XEkbNmhid
	LNCrj2iq5RNpslNAailcfzwH5ol2RHqFXlNYa5+Edp2s6op6w0XmCEyrHjP4WmgwbfW339Oo/mC
	HOx0fmfVUdJTJXywNM/sDk439i5dSqFGaCw0SHZ35tPAfInRTYKlYSTTuqlZLWQ037wiTDoRbRT
	7bVCB5m2gzGeB2pxTOO+fyuTxiutc0cBaR39eQ649kukrHFX5QE+LTWxh0fPM5y19
X-Received: by 2002:a05:7300:214a:b0:389:c077:ce9 with SMTP id 5a478bee46e88-389c0770e6bmr1554638eec.10.1796802623283;
        Tue, 08 Dec 2026 23:50:23 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm6818721eec.22.2026.12.08.23.50.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:50:22 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Jim Baxter <jim_baxter@mentor.com>
Subject: [PATCH] usb: gadget: f_ncm: keep each NTB within the skb it was allocated in
Date: Wed,  9 Dec 2026 13:20:17 +0530
Message-Id: <20261209075017.932393-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

ncm_wrap_ntb() allocates an NTB with alloc_skb(fixed_in_len), the size
the host sets with SET_NTB_INPUT_SIZE (2048 to 16384).  Whether the
next datagram fits is checked only while an NTB is open, and against
the current fixed_in_len, so after the host raises the size the open
NTB takes datagrams until its skb overflows.  The first datagram of an
NTB is not checked at all and overflows when the gadget's MTU has been
raised past the skb's size, 3776 bytes for an input size of 2048.
skb_put() catches it:

  skbuff: skb_over_panic: ... len:4558 put:1514 ... end:0xec0 dev:usb0
  kernel BUG at net/core/skbuff.c:215!
   skb_put (net/core/skbuff.c:2661)
   ncm_wrap_ntb (drivers/usb/gadget/function/f_ncm.c:1110)
   eth_start_xmit (drivers/usb/gadget/function/u_ether.c:546)
   dev_hard_start_xmit (net/core/dev.c:4086)
   sch_direct_xmit (net/sched/sch_generic.c:411)

A USB host can panic the gadget this way on its own with the default
MTU; the cdc_ncm host driver does it when rx_max is switched between
2048 and 16384 while the gadget is sending full-size frames.

Drop a datagram that does not fit in an empty NTB, as the driver did
before an NTB could hold several datagrams, and send the open NTB when
the next datagram would not fit in its skb.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 6d3865f9d41f ("usb: gadget: NCM: Add transmit multi-frame.")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN on d70570cf8003, gadget and host in one VM over
dummy_hcd.  Before, skb_over_panic in 2 of 2 runs with the cdc_ncm host
switching rx_max, 3 of 4 with a usbfs host raising the size (the TX
timer can send the open NTB first), 5 of 5 with a first datagram larger
than the skb.  After, 0 of 2, 0 of 20 and 0 of 20: the NTB opened at
2048 goes out with two datagrams, the big frame is counted in
tx_dropped.  Ping, UDP and NTBs of up to 10 datagrams work as before.
Reproducer available on request.

 drivers/usb/gadget/function/f_ncm.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/function/f_ncm.c b/drivers/usb/gadget/function/f_ncm.c
index 5b28b871b0f3..edcfd99fbaa9 100644
--- a/drivers/usb/gadget/function/f_ncm.c
+++ b/drivers/usb/gadget/function/f_ncm.c
@@ -1030,17 +1030,27 @@ static struct sk_buff *ncm_wrap_ntb(struct gether *port,
 			put_unaligned_le32(crc, crc_pos);
 		}
 
+		/* A datagram that does not fit in an empty NTB is dropped. */
+		if (opts->nth_size + div + rem + skb->len + opts->ndp_size +
+		    ndp_align + (2 * dgram_idx_len) > max_size) {
+			ncm->netdev->stats.tx_dropped++;
+			dev_kfree_skb_any(skb);
+			return NULL;
+		}
+
 		/* If the new skb is too big for the current NCM NTB then
 		 * set the current stored skb to be sent now and clear it
 		 * ready for new data.
 		 * NOTE: Assume maximum align for speed of calculation.
+		 * The host may have raised fixed_in_len since the current
+		 * NTB was allocated, so check its buffer size as well.
 		 */
 		if (ncm->skb_tx_data
 		    && (ncm->ndp_dgram_count >= TX_MAX_NUM_DPE
 		    || (ncm->skb_tx_data->len +
 		    div + rem + skb->len +
 		    ncm->skb_tx_ndp->len + ndp_align + (2 * dgram_idx_len))
-		    > max_size)) {
+		    > min(max_size, skb_end_offset(ncm->skb_tx_data)))) {
 			skb2 = package_for_tx(ncm);
 			if (!skb2)
 				goto err;
-- 
2.34.1

