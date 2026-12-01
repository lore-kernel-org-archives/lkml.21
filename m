Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796147064;
	b=Zb39mrk6dFTlbPkeK71IPjaIwalqn8Jpen1zo0k6oDJaSdF03JwfFcXytz0LdApfUdXg
	 O2KLq9plyv9xXOdzN71Q9GRkNmadL62ppPzUGANSOkKhAjSkqclwk0CP4BTux2FtaJksN
	 3U9HDmnUoLTVFU77vJQCzIkD8wd/rPY8XLbBH91pv8cyXGBTa4MnS3djF7Ja+rlHghTwK
	 f+5vrbdvZsoj+hPxplIk17/AKYPe9pBUgwY2JfmOdHcgMGqSYsy248vszEt4xT0s8Uhvy
	 heLwvxIKX1C9YqQw039f7TfHTfAhZqgCFIcoedsT4U1e+au+eiB3cgGVYPSOtR60Edg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796147064;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=NhjSNVKbD5dktwTyRpn/qk0mjBa+Cwbh5qlsqTgRxNk=;
	b=v539L02O1NRk6XMMbglLw0ijAkEFe8pHWCrrKVLZxs1g28lUfJdxmXJJYHDYrzl2YX6L
	 3ViN3Rgn+qJRp0o3aOF1uqCyXnmkD2GhVWwMN2WcyL78ueYDyn7KleMQfWxjJOZV7ZaSE
	 jJUhnCq4GXh68lsMIPHgABFS1MHw6MwoUKUg3icF7p6ymkqci92QRAZcHhcIEJoXEcUod
	 jnrc9ZWlPj2Z6OkF0QtEDuMh+eVGXKHHirrk6rnHZ77k2RmINMk/xg4rXZBS3wwx2JIoP
	 LZr7jyhUGhT9Qrxko5LHdfsdA+zejmamwFN9ASXS4WaAJPLp3kBUvp8EsNMtBmhLGzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J92cG4ay;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62DC4606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:44:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62DC4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=J92cG4ay
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-139b62317d0so16562559c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:44:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796147062; x=1796751862; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NhjSNVKbD5dktwTyRpn/qk0mjBa+Cwbh5qlsqTgRxNk=;
        b=J92cG4ayg1FvfOqLot+WqEjTfGS/SFzQMz3h0mEZNqb/oCD2APwJ5XWPPFrL2GsJ95
         GHEywO9hOuw8hRamCAGsTMMsKwUpH0tIN4YBuBGB+xuG3UG0OjVIzIAbdSzbxYGIQKnl
         lwqLab+sqnmqf0MIHiC0mvg9oO5oB/vvCirAldVBFKLQOVWGXmmDo37WrlBxr+Sx6a4h
         gdi/6pcms/SNzUy2H33tGlc5hH0a8USxVOvMmC9y3UpNctiyYAtu3VKnmi08qCFup8LL
         c6uutcjtQVDOrVgbU7zZ3mbTVCqeBAsR3kJ/IZdF4QK8FmzdEBjXThRiRW+yhTXdnDJQ
         93tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147062; x=1796751862;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NhjSNVKbD5dktwTyRpn/qk0mjBa+Cwbh5qlsqTgRxNk=;
        b=wDF6HQyZ3mu3vU+/mvhOc/tFmNwrNcta707EJQShmyKYdVNF72t7pWko5zzOoScsEV
         UXvFbXTACw9FO1/rwvjI7ZQYZsSFq9/QLYLqakStFlHxMZ0hJbAlDyiBBWOzHYInSkRP
         nyUTtuxeMxK92m6fkWNs5fpIBVVSSLBUTzFhScntCkdlCB0ZBqKPWKLp7MCoyGCazKAF
         siprkcE/6snO3Ql2GVktUP1lloY8cfTE+47UcubdAnpJ3XuKSK1mZg4iTPU5A+/bwGBm
         zB8CQyUqQYoI4IjuBTAew1MP0upoi496wHWMLPR1H/AEvBH5hMcwKUNYlU7nzcqKTeIr
         mMLg==
X-Forwarded-Encrypted: i=1; AL+hErEDumD3LRwWcSWX+Q/cb580oRVV5GyLoVHClZktGypcp/yfI9+JGXQrRUEX9VtazqFypE6HlzoquLWcx+E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/PeBUZ57TehGyZ05j32YQW/uXgbGfaOz7LxC92YaFz13kiAh0U
	G3Q9n5hhXcvDAVFqy6A54EyFXMs6HMlcVFfL9SQmYAKcA0HliLWIgL0B9IUECti9nYmOeYv70/8
	uCx5a6jnhUg==
X-Received: from dlgw6-n2.prod.google.com ([2002:a05:701a:cc86:20b0:1b2:5589:f43a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:1103:b0:1b3:b3de:9232
 with SMTP id a92af1059eb24-1b5568a15aamr32026577c88.9.1796147061944; Tue, 01
 Dec 2026 09:44:21 -0800 (PST)
Date: Tue,  1 Dec 2026 09:43:25 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261201174325.1434854-1-irogers@google.com>
Subject: [PATCH net v2] net: lan966x: Free skb when PTP TX timestamp request
 fails in xmit
From: Ian Rogers <irogers@google.com>
To: Horatiu Vultur <horatiu.vultur@microchip.com>, 
	Daniel Machon <daniel.machon@microchip.com>, UNGLinuxDriver@microchip.com, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

When all LAN966X_MAX_PTP_ID timestamp slots are in flight,
lan966x_ptp_txtstamp_request() returns -EBUSY without queuing or freeing
skb, and lan966x_port_xmit() returns that negative errno directly from
.ndo_start_xmit. Because dev_xmit_complete() treats negative return
values (< NET_XMIT_MASK) as packets already consumed by the driver, skb
is never freed or requeued, leaking the sk_buff and its socket
sk_wmem_alloc accounting (which can eventually stall the sending PTP
socket once its send buffer fills).

Free skb with dev_kfree_skb_any(), account the drop with
dev_core_stats_tx_dropped_inc(dev), and return NETDEV_TX_OK on failure.
Using dev_core_stats_tx_dropped_inc() ensures the software drop is
included by dev_get_stats() alongside lan966x_stats_get(), which reads
hardware counters only and ignores dev->stats.

Discovered by compiling an x86_64 allyesconfig kernel with Clang's
-Wimplicit-int-enum-cast and verified by code inspection of
lan966x_ptp_txtstamp_request(), lan966x_port_xmit(), and
dev_xmit_complete(); Gemini assisted with auditing the warning and
drafting the patch and commit message. The issue was not triggered at
runtime and the fix is compile-tested only (LLVM=1 W=1 -Werror) because
Microchip LAN966x hardware is not available.

Fixes: 77eecf25bd9d ("net: lan966x: Update extraction/injection for timestamping")
Signed-off-by: Ian Rogers <irogers@google.com>
---

Notes:
    v2:
      - Use dev_core_stats_tx_dropped_inc(dev) instead of
        dev->stats.tx_dropped++ so software drops are visible alongside
        lan966x_stats_get() (Sashiko AI review, Daniel Machon).
      - Drop the netdev_tx_t ret cleanup for fdma_xmit/lan966x_port_ifh_xmit
        so Daniel can carry it in his upcoming PTP TX series (Daniel Machon).
    
    v1: https://lore.kernel.org/r/20261119170729.1524516-1-irogers@google.com

 drivers/net/ethernet/microchip/lan966x/lan966x_main.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/microchip/lan966x/lan966x_main.c b/drivers/net/ethernet/microchip/lan966x/lan966x_main.c
index b8696fc7e9b9..d0cc10cc0507 100644
--- a/drivers/net/ethernet/microchip/lan966x/lan966x_main.c
+++ b/drivers/net/ethernet/microchip/lan966x/lan966x_main.c
@@ -404,8 +404,11 @@ static netdev_tx_t lan966x_port_xmit(struct sk_buff *skb,
 
 	if (port->lan966x->ptp && skb_shinfo(skb)->tx_flags & SKBTX_HW_TSTAMP) {
 		err = lan966x_ptp_txtstamp_request(port, skb);
-		if (err)
-			return err;
+		if (err) {
+			dev_kfree_skb_any(skb);
+			dev_core_stats_tx_dropped_inc(dev);
+			return NETDEV_TX_OK;
+		}
 
 		lan966x_ifh_set_rew_op(ifh, LAN966X_SKB_CB(skb)->rew_op);
 		lan966x_ifh_set_oam_type(ifh, LAN966X_SKB_CB(skb)->pdu_type);
-- 
2.56.1.839.g22a8290db9-goog

