Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807294;
	b=f77ESMw2RNEa11/QZul/LzefHad9gh5FORSAI4U8K3YF1Sk++8x1lGjtE2l4IaOwuWlx
	 irWBtLXJY1zVAO5GyEJg7Uu9/7euaZBs4Oexex9qmJqsGGdCQcIROswaQZ7Q240Tz6Ka4
	 I9Bs5nvFEVmVBb2USYa2XCdhjISYePScI9TaXLdQel4H2DIpqBKwDkwlwGH3381zCcC2Y
	 eydmxDnO0+YQoKl6gUCUJH3b2cLPbRez/mQf5fPfbUCYv4Nk3mPvDrFB3Upv94ZXcaWly
	 owfKDnio2XHkrH01Yp4mznLylgoQw4AYlVYHeGy5FvxqgcXZJGCs0Q4dhy/nKTQPddg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vqovc+Qkrjy5cmkxHnUojxgByTVpQ8KyaccJMpJ0D7s=;
	b=UMOknQDYCDAjeFTWDNjMe2flm8JZ5igJMKiNRpTRM/I2Eqq1I9Rl7W0xYS/bi2j8eR2k
	 fBfmxKSYf4iKbuNA1AEH8hm+l1JEKFhfqJ+ZucUhsX1GXvMR5/fBku4TLv3vmC3JKk0LQ
	 mIh2i6LOmuj5Wi13rKIjY8gMqwAt5wz2PHlZEjTyngRQNcSr/gLJJObc7qQB9XxmfUpWI
	 Rceuwq8XwYt3UFvSM7JVaiSdXxStUYsWWO+TVw2/QmC7O0OB7XQm4sLfv/zNDdDBNVYr0
	 OE3LPFL+EypQqbmFnuJGTNydlV/sj9FGmlnB+U6O21ezbTaHnbTgib7NvLUEXVJyp1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JewaoShp;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D263606A33E
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D263606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JewaoShp
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38747f42472so969867eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 01:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796807293; x=1797412093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vqovc+Qkrjy5cmkxHnUojxgByTVpQ8KyaccJMpJ0D7s=;
        b=JewaoShpKZO+WYQWKNnKj6vMj40J+10yROSEVgyzWI7zAGtmihPl+AxhgIwoN3tcoy
         +SwOqoXnHB+phe3VCqksDPYLh343x8MYtE+l9QfJCuuBKUNI2++CUbGMZj+D0S6USaHq
         0ax307UkvgT4w4eD8u+pBkZg9LQnhplbGLcx7c3gODAikp0KiIpOwnIiR1UeiZeWFIZ2
         r8vBXMG34i9neptXbol90SpeWMalIMojxbE7UWRbYWygls6Z5JEqRyjMHleGpmr8g9zw
         bBQAIIUUVO6jn/M9nXiHV7kt8eUXbCTQeHHQWMxzaSVIR6k7MUTaxunmBirlT7u0bGqn
         7YJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807293; x=1797412093;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vqovc+Qkrjy5cmkxHnUojxgByTVpQ8KyaccJMpJ0D7s=;
        b=ZjTNoegWE9hfkt7XMQ+DMfAwojPbX52Ypwx5xhj3aTzjxlrMyucrAU06l4vyBjkRsH
         oA6xfccGlznPiV+8/g5ygEArPpQZzxQAeQd5N5ISx1PSOEFgP9pPtuDOpyEb9NkrUaTe
         c1MOViI3L8GlpzvTzTB/nX2PIIqFfL6dNfzNppmJ119m9mUKJ2yAGyMZVq6WPwykE3rD
         3zaSFmebV/PnxX4B+pA/FdRjVH5CHdQnPoTqfzstELsVjxJGKxv0U765mtpPmql6sZA4
         8iKeG8E6A1zLU7t0Gqkflvvb7OnkHyPtATowbUafCxff79xAvxy/rY1D496/N2RssSCu
         5NBA==
X-Forwarded-Encrypted: i=1; AL+hErEyoZaynX8wepyEZ5MuefQ5QUlsw3N1gUN7JhNidqwObG7HIkAqWalZ9Ds+nHCeM7TU7t9mj/CmcZlqKnw=@vger.kernel.org
X-Gm-Message-State: AB4q+uECk2lmnxgSWysURzTZXA3ZvnmyjfwIxmK76n7lv5EuVGlAgrEm
	X3N1zkVnfKlauat/xqn7QDMFhLFUEVY8So2Hogr5d1LTRvI9o1wNp4SC
X-Gm-Gg: AZFdTZfOTo9Zxc6j8Nm30cgLgOxKN50HnIbiEwb7KJ3qbIDr4u9BW8cW2Nqldgw0k4w
	XayKhqOxiN8v9NOlMsRGUk26Uwr5Cu3n96gfnK0pOp/BXvcQMUzXYm5jeP3jb0d0Ijo0vyraoJX
	NJK7c38wr6dk3CNz+7r+Dw904HPOsEsU9oZ6e+K1HlSWqufIXVJSKHmA8fGV6K78JxQ25T6CsRm
	q+m4Y+VRVLETfnj+egq2qXMEEeAljG5x7Jq3+dBldobhbCG6Z5wJ5XBcXI6AOKYwv/fnrTKw2yq
	s2MvGMpkxiIGK0qqYxVvkTys5SMUWIRjrIJtBkbHNfvfgI7+ainxLQoObs6xHSXvBKHU8RGUCWE
	VAraJNRoGs6+ybjbTmyHCuEr8u1AEazGdR3riIy5TGzXm0EjkLl1wdpDACuyn4pby+7WKysr2CH
	6a4nTSafF/tX2r1m0T1tvBDkC1Ghgi+XecfPfY+vBIAxiQ8yyxDuKqsM8duDeLsua5fW4bilNvO
	CklKpgFIGJNC69cLc4T6NfUrdWgSEAmzhs2fMXyXB+XRWvhsxBUd7h52YqNgPrhrkw+lGtZieii
	Qkn+hM9mWqJ0Zw7urhD2Zx2j9bAIBxtoju4zg1PQ8OWfVP0+WwXoPT1LwuTK6uFqcxSaDzzBXJ7
	Bsnd3lyLMk7euEynV2BPxR4LvFPPfs3r4DAy03js62w==
X-Received: by 2002:a05:7300:ea90:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-389bc32a593mr1914026eec.13.1796807293185;
        Wed, 09 Dec 2026 01:08:13 -0800 (PST)
Received: from localhost.localdomain (67.230.180.120.16clouds.com. [67.230.180.120])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6af15sm6357507eec.11.2026.12.09.01.08.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 01:08:12 -0800 (PST)
From: Reat <reat.xyz@gmail.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wei Liu <liuwei_sj@live.com>
Subject: [PATCH iwl-net] i40e: hold RTNL lock and detach netdev in i40e_shutdown()
Date: Wed,  9 Dec 2026 17:08:03 +0800
Message-ID: <20261209090803.13115-1-reat.xyz@gmail.com>
X-Mailer: git-send-email 2.54.0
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

From: Wei Liu <liuwei_sj@live.com>

Commit dfc4ff644674 ("i40e: don't hold RTNL lock for the entire reset")
removed rtnl_lock() around i40e_prep_for_reset() in i40e_shutdown().
Although commit 5cba17b14182 ("i40e: hold the rtnl lock on clearing
interrupt scheme") later added rtnl_lock() around
i40e_clear_interrupt_scheme(), i40e_prep_for_reset() remained unprotected.

During a forced reboot (e.g. "reboot -f"), userspace daemons such as
netplugd or concurrent "ip link set down" commands can still invoke
ndo_stop (i40e_close()) while i40e_shutdown() calls i40e_prep_for_reset()
-> i40e_pf_quiesce_all_vsi() -> i40e_quiesce_vsi() -> i40e_close().

Because i40e_vsi_close() only guards i40e_down() with
test_and_set_bit(__I40E_VSI_DOWN, vsi->state) and then unconditionally
proceeds to i40e_vsi_free_rx_resources(), both threads can concurrently
clean and free the same rx_ring->rx_bi:

  BUG: kernel NULL pointer dereference, address: 0000000000000020
  RIP: 0010:i40e_clean_rx_ring+0x6e/0x160 [i40e]
  Call Trace:
   i40e_free_rx_resources+0x12/0x80 [i40e]
   i40e_vsi_free_rx_resources+0x35/0x60 [i40e]
   i40e_vsi_close+0x4f/0x90 [i40e]
   i40e_close+0x15/0x20 [i40e]
   __dev_close_many+0xa2/0x120
   dev_change_flags+0x26/0x70

Or in the reverse race order, the reboot thread itself hits a double DMA
unmap warning in iommu_dma_unmap_page() followed by a NULL pointer
dereference in __page_frag_cache_drain() from i40e_clean_rx_ring(),
leaving the system hung during shutdown:

  RIP: 0010:__page_frag_cache_drain+0x5/0x50
  Call Trace:
   i40e_clean_rx_ring+0xc8/0x160 [i40e]
   i40e_down+0x1be/0x1f0 [i40e]
   i40e_vsi_close+0x88/0x90 [i40e]
   i40e_close+0x15/0x20 [i40e]
   i40e_quiesce_vsi+0x34/0x50 [i40e]
   i40e_pf_quiesce_all_vsi+0x39/0x60 [i40e]
   i40e_prep_for_reset+0x57/0x150 [i40e]
   i40e_shutdown+0x9c/0x180 [i40e]

Fix this by acquiring rtnl_lock() before detaching and closing all
associated netdevs and calling i40e_prep_for_reset(), holding it through
i40e_clear_interrupt_scheme(). Calling netif_device_detach() and
dev_close() under rtnl_lock() also ensures IFF_UP is cleared and
netif_device_present() is false so subsequent userspace up/down requests
cannot re-enter i40e_open()/i40e_close() after rtnl_unlock().

Fixes: dfc4ff644674 ("i40e: don't hold RTNL lock for the entire reset")
Signed-off-by: Wei Liu <liuwei_sj@live.com>
---
 drivers/net/ethernet/intel/i40e/i40e_main.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/ethernet/intel/i40e/i40e_main.c
index abbc71e..56aa069 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -16581,6 +16581,8 @@ static void i40e_shutdown(struct pci_dev *pdev)
 {
 	struct i40e_pf *pf = pci_get_drvdata(pdev);
 	struct i40e_hw *hw = &pf->hw;
+	struct i40e_vsi *vsi;
+	int v;
 
 	set_bit(__I40E_SUSPENDED, pf->state);
 	set_bit(__I40E_DOWN, pf->state);
@@ -16599,6 +16601,18 @@ static void i40e_shutdown(struct pci_dev *pdev)
 	    pf->wol_en)
 		i40e_enable_mc_magic_wake(pf);
 
+	/* Hold RTNL lock across netdev detach/close, reset preparation, and
+	 * interrupt scheme teardown to prevent racing with concurrent
+	 * ndo_stop/ndo_open calls (e.g. during reboot -f).
+	 */
+	rtnl_lock();
+	i40e_pf_for_each_vsi(pf, v, vsi) {
+		if (vsi->netdev) {
+			netif_device_detach(vsi->netdev);
+			dev_close(vsi->netdev);
+		}
+	}
+
 	i40e_prep_for_reset(pf);
 
 	wr32(hw, I40E_PFPM_APM,
@@ -16611,11 +16625,6 @@ static void i40e_shutdown(struct pci_dev *pdev)
 	    !test_bit(I40E_FLAG_MSIX_ENA, pf->flags))
 		free_irq(pf->pdev->irq, pf);
 
-	/* Since we're going to destroy queues during the
-	 * i40e_clear_interrupt_scheme() we should hold the RTNL lock for this
-	 * whole section
-	 */
-	rtnl_lock();
 	i40e_clear_interrupt_scheme(pf);
 	rtnl_unlock();
 
-- 
2.54.0 (Apple Git-157)

