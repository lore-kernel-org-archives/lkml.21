Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796417052;
	b=zKWZpF6mhfMPt36xwmFJu+rdr4/5PqX0vA1xw289OEFBzUcZbbe21MTjWbdJgsGa84CI
	 GzpBBpI4Qw23D5F+7kyaejUAiDwuv8JEFDbcXY32i2+KMCtPjJSdA9qQsZbkQV88h3vlq
	 b/j4lEZQJ7qT813m4wPiaxcOUq85tG63pSENn9+UH0zVRehg3ggppVH7O397RkCdPuxsn
	 JnNCXoFNAU2HQOYOEAsn7YD5MADsvfg36EVOge48JaPbfwCYW9XdN8boIZwTiKVXLuC0U
	 ruHXSB9rSIlHUy7NGRf84MNGgdqMqQVNqJxrferdEwCoeyxI7cROpR4Al8Z5db58+4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1nHvncONeo3rHd30Yga2WFzz0P9+1lXsPxXCu+wHu3M=;
	b=zGPllBIbW1mI/WWVI8Yw4WjuIMN7vZg76W5M5nY6kuqlZLhXcBAamIRn3e0pJ+knwxxw
	 CjPK860UO4IXpMhzHCWx5nxHzWiNjiip7OPBUWkdmo1oAmQgIKqg720jExzqH9EYe41V0
	 xAXy51APkDowyAyK896C5wmhW29ZaeV9xCK9fup2bztPf/k3m7hrGYyX95Xv8Vxo2R98B
	 pZb1BttVg+5DuGFz9xE19EjBT80HTV20YQVjB2h4ljmpiaZ6JvzjMdGS35d22zh8Wws6B
	 f8e+cQxcBA4HfnutF0q5TbwvR80/Ew+b9CIn4eEIIMqC+A/tK/ezuAeTRmQXxaJfP4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ErH8c+nr;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F5F606A68C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:44:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69F5F606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ErH8c+nr
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492690dd5daso1028944f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 12:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796417051; x=1797021851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1nHvncONeo3rHd30Yga2WFzz0P9+1lXsPxXCu+wHu3M=;
        b=ErH8c+nrhUrXJyTDDqOOdxZcZhNeHZzyuW+UhE71PRsaGK53+1hlUZ6sMlMmeuYkos
         dmVEnWjlR0dzpwtjaEIzCCDy9p39VO8SbpK/03TmmjpwcwThT9SfFyMBNi7SZ4UykqiA
         q7a2Z3GyGXDKUOxRcmk0LNu1PJ5/qV+5PWfwlAUKa1UhDwtOXkn0Q/8H3qFP7i/4YgT5
         gAuNAU8dLxFv/HBOYvX04VyTQxCFSeNN6Zbx3yT+lqKirbijwUKvKjOVOSlKIPDGrwxV
         dajINZU/Sv4B4vN9EEo8I6JpeuDiKY0gdfms75hMBayvijHfGqa1VASlJEFAnZYZm9w1
         I+hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417051; x=1797021851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1nHvncONeo3rHd30Yga2WFzz0P9+1lXsPxXCu+wHu3M=;
        b=Q/RvoCqo3EsBdC6j0qSNYBY0kPNWVON+37yHQGRfMi1+6fhOYFZGhls3luFnczP/wj
         nrXvBt1pEk0TsK1QQaHX1egJlGlTBxLdTy8KW844D1Jz90aF+q9AbAj1CWts2D2y+Xi3
         oQFfXu1BdVcF8FLyXxSHCpQK2oqZP+V7m9/oRUeAKHOyhGAB4oFjZvoeRISghT9Ursus
         MIwlxoZWIv6fRPFsG/yEUVVbnBy3PzXOlXCLWEItrN7JSrCJWbp5Fhw4tqp/pNBKfBRK
         ZnWggPSmCczbmEcULhCiZkXUtJktNrjypRJ2MSnUzXg/INEzj8Gxbx0vJvxWFZ+Q6Uui
         uKVw==
X-Forwarded-Encrypted: i=1; AL+hErHxDJT6n1Ahe56jnRYgOd1duiQ9dqxPmUm5VckNuzIKZFAk8xEx6Usbg+afchKZP1pzpAxNzo5E6Aw4OaE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+fr1giNepcutCtnTqw5OBcB0bROoVR3OaYweB4lwS9bBllyyr
	x0fV7RI+DU7mXfmPKm5bK147WSkC1o9iBf5Px3atPAWkwCAxAPJpKNQl
X-Gm-Gg: AZFdTZc/WSsYLBvv9bFtaZRsKeAXsLR14Irt5OPfaHz+avl2xkrHwEolg2cgCccBCy/
	TdfFutVpRhXn9QIw4gCr5cLzR9L1hHGFwd2OIzDlS2bhsVP5ELIrRgAS6wdQzkmciWDLYLlG7AI
	P5uZH0tIGLWA9RC5VuxxSgtRZb95OY4cexaHpaIqcQxD1540bfTiw1Ow4vHberuMPPknV3j+wEo
	Uu2D8hdBsxAGlaQXDw0KSVVepjTDsu9VluzoEJy7fCIZMci9hMt2NOWAKTIRw3dFDyC/jO6vXTr
	+t9ZsLZd8BaRl/HTxaEDz/MJm3d7dzBxFTEp5KyuoT4Mh7haSn91c3CkRIgbkoMOYhaulyUSbwB
	edzBl9kbXdSdjZXLTC6x8dNGI+Zu5lVmL6U78LIMCO3tDYPh28PLSvLLA1VlNNs4g4GXT9ooE5V
	XbogGCtcaJf2O81R27G3I2bldZaXNVJNUOWSOZoTU8RTDQ46HyW+GBN0YQP1IO8bkl1z48LzdZi
	AFNOm2mnOOo45LeTo5vlCBArhF61Dgi+M/olwJJRIiOrRyKkI8A9ipljQwQd9iv+q2ki5lHyrCd
	/6XhGj/KctI5KG+86hOs1CM+qYrZ66Cgh7mUrnk80Ut+
X-Received: by 2002:a05:6000:4510:b0:48b:118e:7454 with SMTP id ffacd0b85a97d-4d1ea4b34e5mr4004167f8f.31.1796417050770;
        Fri, 04 Dec 2026 12:44:10 -0800 (PST)
Received: from turbo.teknoraver.net ([195.182.211.216])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm7851524f8f.41.2026.12.04.12.44.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 12:44:10 -0800 (PST)
From: Matteo Croce <technoboy85@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Mohsin Bashir <mohsin.bashr@gmail.com>,
	"Nemo D'ACREMONT" <nemo.dacremont@dacremont.xyz>
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v5 2/6] e1000e: disable NAPI when bringing the interface down
Date: Fri,  4 Dec 2026 21:43:56 +0100
Message-ID: <20261204204400.87468-3-technoboy85@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204204400.87468-1-technoboy85@gmail.com>
References: <20261204204400.87468-1-technoboy85@gmail.com>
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

e1000e_down() only synchronizes with a running NAPI poll, leaving NAPI
enabled, and NAPI is only disabled in e1000e_close().

A page_pool tied to a NAPI instance can only be destroyed when the NAPI
is disabled, as there must be no concurrent users of the pool's direct
recycling cache. This is needed to allocate the Rx buffers from a
page_pool which is created and destroyed when the interface is brought
up and down, e.g. on MTU changes.

Disable NAPI in e1000e_down() and enable it in e1000e_up(), as most
drivers do. e1000e_close() no longer needs to disable it, as when the
device is present it calls e1000e_down(), and when it is not present it
was already brought down when it was detached.

Signed-off-by: Matteo Croce <technoboy85@gmail.com>
---
 drivers/net/ethernet/intel/e1000e/netdev.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/intel/e1000e/netdev.c b/drivers/net/ethernet/intel/e1000e/netdev.c
index 996bd6f5fa83..4badd502f3ce 100644
--- a/drivers/net/ethernet/intel/e1000e/netdev.c
+++ b/drivers/net/ethernet/intel/e1000e/netdev.c
@@ -4257,6 +4257,8 @@ void e1000e_up(struct e1000_adapter *adapter)
 
 	clear_bit(__E1000_DOWN, &adapter->state);
 
+	napi_enable(&adapter->napi);
+
 	if (adapter->msix_entries)
 		e1000_configure_msix(adapter);
 	e1000_irq_enable(adapter);
@@ -4329,7 +4331,7 @@ void e1000e_down(struct e1000_adapter *adapter, bool reset)
 
 	e1000_irq_disable(adapter);
 
-	napi_synchronize(&adapter->napi);
+	napi_disable(&adapter->napi);
 
 	timer_delete_sync(&adapter->watchdog_timer);
 	timer_delete_sync(&adapter->phy_info_timer);
@@ -4774,6 +4776,9 @@ int e1000e_close(struct net_device *netdev)
 
 	pm_runtime_get_sync(&pdev->dev);
 
+	/* A device which is not present was already brought down, and its
+	 * NAPI disabled, when it was detached.
+	 */
 	if (netif_device_present(netdev)) {
 		e1000e_down(adapter, true);
 		e1000_free_irq(adapter);
@@ -4784,7 +4789,6 @@ int e1000e_close(struct net_device *netdev)
 
 	netif_queue_set_napi(netdev, 0, NETDEV_QUEUE_TYPE_RX, NULL);
 	netif_queue_set_napi(netdev, 0, NETDEV_QUEUE_TYPE_TX, NULL);
-	napi_disable(&adapter->napi);
 
 	e1000e_free_tx_resources(adapter->tx_ring);
 	e1000e_free_rx_resources(adapter->rx_ring);
-- 
2.56.1

