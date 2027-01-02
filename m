Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798875714;
	b=Af1/ZMoqwTUPrcGV3H+swVIgS+hvPiv00V64KYr10DvFtWsY6bOp6rb4GsqC42IGX4oR
	 UTd0zWzLPPd8k3FGj0sWwTh42EK+2mDDIayjOJf2gLd2GEIKzjIQ79pAHVwIWw719MLvp
	 4Lh/XD0+FoWZBJ4Nkd1R6ataBc4XVxuu9rAX7dvl627tsqxIN1Khl/Z+PESa/0JPV87TM
	 IlEn5C8KzQ59dTxiGxPzsE/lh3wnGs80iUmijCIb51+iH1HOl0kLTQo1pVHkJlyBsZvqa
	 Yt/wXnLJBTh7iKt8kG8h9wGguw2jziARiWe4SIM8AhG10IbI5Jd9Xe9zM8EDjXFbpfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798875714;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=fYPsyEK0RyBsLXjeTIPJVTtF/v9+GWVVxGNYdAmp2IQ=;
	b=LpLLBcGqDeGrNy0pipVD0cjcwMkEWxWvMnYrqqB8/ySE5TH7js49IS97tcla4+dCJsOy
	 q/KzGXWUs+WpByb2OuTSGh2B2wQ/9KZdJf+iO3U/ll+F7DBwcJAhr+zYt8jtnrsc0MOAn
	 5wM6PI0EPUVoz7AtYq6deP5vK+UGc4v4TEuj6gwAT2gyZ24SmzhahhaYooa3XrgYDoXY7
	 9/3Ps+cvFdPEOD+1IdvTQnjAFu/xRKvTDzfNnVnu1EKp7kYjlM4HZS6PT/Bb4F/+/kFRo
	 rdpVbhvEcRkOmMD/BAI3BcgbMNSIiDq4D56NfNe4QAVhceNbdtUXXnTdXsBGz10MfUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=H+Dsg62G;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B7F606A31F;
	Sat,  2 Jan 2027 07:41:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B7F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=H+Dsg62G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=fY
	PsyEK0RyBsLXjeTIPJVTtF/v9+GWVVxGNYdAmp2IQ=; b=H+Dsg62GZq7Dm63GFM
	dL2mCgxEItCQTFZJTB2IEih/rAUmgj225GLAykdxb3z4MdwT0nqE1r89O/Zbm89Z
	zcDUY6BzM4nlJksF3+StdOpZO5E9EpkjTXefWNK7nKGDGvYkxJ41i/nTlhCTRwmH
	Bu18XGuIVpNmJiwJomVtWb0YA=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgC3hmwNqjhrqhiMPQ--.53029S2;
	Sat, 02 Jan 2027 15:41:01 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org
Cc: pabeni@redhat.com,
	richardcochran@gmail.com,
	jacob.e.keller@intel.com,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] ice: order cached PHC time and jiffies updates
Date: Sat,  2 Jan 2027 15:41:00 +0800
Message-ID: <20270102074100.3216609-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:PygvCgC3hmwNqjhrqhiMPQ--.53029S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXryrtr1xGF4rWFWUZw1UWrg_yoW5Ww17pF
	WqvrW2gr1vqw409w18Z3WkZF95Wr92yFyaga97Cw4fA3WUGr10vr1Dtr4ftrW8G3s3WrWS
	vw4DCr17CFZ7Zr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jGPfdUUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC+A6WKms4qg6YhgAA3j

ice_ptp_update_cached_phctime() writes pf->ptp.cached_phc_time and
pf->ptp.cached_phc_jiffies using plain WRITE_ONCE() calls, while
ice_ptp_extend_40b_ts() reads pf->ptp.cached_phc_jiffies directly
(without even READ_ONCE()) before reading pf->ptp.cached_phc_time.

Without release/acquire ordering, the compiler or a weakly ordered
CPU can let ice_ptp_extend_40b_ts() observe an updated
cached_phc_jiffies alongside a stale or zero cached_phc_time.
Because ice_ptp_reset_cached_phctime() already marks outstanding Tx
timestamps stale via ice_ptp_mark_tx_tracker_stale(), this ordering
issue mainly affects fresh timestamps right after init or >2s update
gaps on weakly ordered CPUs.  The freshness check then fails to discard
the timestamp, and ice_ptp_extend_32b_ts() extends the 32-bit hardware
timestamp against the wrong upper bits, delivering a corrupted PTP Tx
timestamp to userspace.

Publish cached_phc_jiffies with smp_store_release() and read it
with smp_load_acquire() in ice_ptp_extend_40b_ts().

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: cd25507a31e1 ("ice: track and warn when PHC update is late")
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/net/ethernet/intel/ice/ice_ptp.c |   10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
index 8908b4f3db35..f4bcf1209f96 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -345,8 +345,11 @@ static u64 ice_ptp_extend_40b_ts(struct ice_pf *pf, u64 in_tstamp)
 	const u64 mask = GENMASK_ULL(31, 0);
 	unsigned long discard_time;
 
-	/* Discard the hardware timestamp if the cached PHC time is too old */
-	discard_time = pf->ptp.cached_phc_jiffies + msecs_to_jiffies(2000);
+	/* Discard the hardware timestamp if the cached PHC time is too old;
+	 * pairs with smp_store_release() in ice_ptp_update_cached_phctime().
+	 */
+	discard_time = smp_load_acquire(&pf->ptp.cached_phc_jiffies) +
+		       msecs_to_jiffies(2000);
 	if (time_is_before_jiffies(discard_time)) {
 		pf->ptp.tx_hwtstamp_discarded++;
 		return 0;
@@ -972,7 +975,8 @@ static int ice_ptp_update_cached_phctime(struct ice_pf *pf)
 
 	/* Update the cached PHC time stored in the PF structure */
 	WRITE_ONCE(pf->ptp.cached_phc_time, systime);
-	WRITE_ONCE(pf->ptp.cached_phc_jiffies, jiffies);
+	/* Pairs with smp_load_acquire() in ice_ptp_extend_40b_ts(). */
+	smp_store_release(&pf->ptp.cached_phc_jiffies, jiffies);
 
 	if (test_and_set_bit(ICE_CFG_BUSY, pf->state))
 		return -EAGAIN;
--
2.43.0

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3

