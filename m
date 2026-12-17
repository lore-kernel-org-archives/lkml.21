Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498363;
	b=Nd+Xr7mUo1A6VeD/qBqaKE3u+zpqt9/pkzlBtOO/MwDsuw6usNB5ci7fTHtLGBPFFTWI
	 zjRwfnkr078FtSRmk6H1DiPfokl6VKwPLtLRL65EipXBM380+ML46qJVX9DNl3ARpIT70
	 XlNGMTkrSRjzydaXOG/Tqq0mRbpnOx4SWdEV9nZBmbYKDqunTxTU9/bNkOIL3j4rvmKi+
	 RWPGXlwix8AnbswY7LoH4ZsthAQl/UvNiKfmeKpRoqiBIwVW0ZbadT5qYmLylFteHxW7s
	 2t/7NmHl+D0jVVnovA2PUijOCeNdPe355yUJrRt7LFhYainKPQoTDqN83m96Po2RNwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kitt4xDHGpSt0ZMCz+DBLVLvQGswxVBQttSOjbwrqso=;
	b=H514g4Xeqss9HqsZcDCdg2IwjloFIJRdFf1LmXCmBFUp3iKBW5g0mZZ8M/3T3T5jsuyL
	 yBSc1KFwjTlHS5y7kyLxJ/YfgjgnY9MAqwDI0taTQ0f38Prkg3m+XA/BEqhEP0X7balEl
	 h8M6DcwXqXwbhUUlGgiyZwejjcUeYylYnEYRS3XiOm4MkijkeE8tOpaWXAzJd4kOEdNHz
	 MMulWMi80mFHLyfRihKoqH/FNV3st5YdiPUvtHg9GP4d7ZA5IIyjmwHfUrN6vCR0dNn1O
	 hqQQGQEFZPRoFR+4YdEGqqRFiXyRoJNQ7gDq6U9RtUqcy9X3QVJgWUOmMxCkEYIHcjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zfChMY6/";
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F230A606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F230A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfChMY6/
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-38753d0732aso120427eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498362; x=1798103162; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kitt4xDHGpSt0ZMCz+DBLVLvQGswxVBQttSOjbwrqso=;
        b=zfChMY6/cvaab7kIr/auYmtEvddQSzeReExHgUIGP5FiG47QwR005H/oCJSofDKW6e
         vU+Nki646PqLq3nlGoz9rB3m753fhx5VO0uZz3ge33gYcEE9thXa8jQEiMbcHnmmViwi
         eKviH0FQRh2kpE2TjdKXm+vkbOJ+T7Wbq2XUE+Y0j5FVmlQANGbXcnRUyi3G4HGxVkMm
         47aL36UtOjhll3sIK8iT3VFv6U7oF4JrXo3I55i7yOa/FqOkDVgDLvDFtBB8BKKFFf/f
         ZXbGt/RdtoJDdh+RTH9nYVtO//xh3TGpJmXSAPTZIVfO8Re5Dd3jS+P2qOZRboqDurIz
         RyBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498362; x=1798103162;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kitt4xDHGpSt0ZMCz+DBLVLvQGswxVBQttSOjbwrqso=;
        b=0iPNy0xFiLX2bndY1Fo675nU+w0DOEyGdN0fCiYNZMZd9IcUQdEdRfcknEkPmiCvi1
         P4CG4PX7KC3PbFEbB8PU/PQLpU7lW1WFdqvvKsSP2Xn3kpQxhWEm+e35rOpqm6UAo3PE
         ZDGa2CoF7RyWjVuUJOTBd6P1LXuQefLpGC5yYpgfddXRIA8ST1sg38kqe63i0J1SzjI6
         ghEXkpD+xzHeNfIazWC/t7nkJdJlg8zGSfFDnOxZan2g8OKd3LZCE55+QN8TlGL252DJ
         03R9wfj6RpgwlUeBZsW716d6X4doJTJKG6mQgJ58R1MeMHI20WmYPbmjJd+4HSEwrWh1
         cjMw==
X-Forwarded-Encrypted: i=1; AL+hErFl4gFzvWI91FX6pf/nfoOKomvMGef1hYwPjWLscF2Zk9MQyVL0C4J0UIzrvb3mBCD93mp0+xUp81ObmDQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJyP1YR7yPnZk7jV+wZU395uj4xsnUuUZJuLKUZv30tEB53auH
	23t1cKMOiOP0QiwCGWXL568sTMeAUPs83+GhOk/t2isrp2bkflzT6553
X-Gm-Gg: AZFdTZdRHAN9ntLqw4lztJ3zm6zchQq0Pco3kWc+6UXQdt1GH5CG7cf3IPSfPE0Irp/
	H8tRSFXQEBTdvlP/WGUSitLyAzshBxYkVwTNAwlYopFvGCxBw2Pv9eRy4D0ntwO/MQSWH0pNj0x
	MeSvZF7a/CDR4xyJlhuAlQN0im9HGkn7jRe5lAhR2z7piH+C5WZdPJ/85rUJLlKim8RlCKcLWU4
	7S2IMFF7og+JE4SlLwz3usCCHtsvB1XhjpJa9NkJHkxmrRhyJ7mB/p1OCu8EwXm4wfnrk675SNg
	EjkiQLYjUh+vKm3ay3aBQgwBjtsSfkK4crYe9yKQIxPH8/kdhwhMZwdnqiKTkYocz9F3WjaEE06
	MrE5lJtH6Z1deaOkPGAL0rFEZCR5T6Oqy20RHXNhVN4kvEgtM1TPx8wTKJEq/2/yQwqZmDh3pyg
	y8xZ5fzCtqSR0WAZ5WnVp6nsis7iWzIM0GOQBErvPaKgpSYAz1I9umH1MpJ6twWLTV83s8v/quH
	WYGGaR1XkVoSkzCitxfq/8c6ETBVDNX1uh9Yf7xF4XfxjSt5kaOVUvqBllTKaRGNSAPA1+IJxg2
	eie3qXpYpL4gvBwqXQObca4uYygSNg6CzCCd/mmgq7fU2pGVi78p2i1E7iLFcWPPbwj7nDYqLnR
	FYQ==
X-Received: by 2002:a05:7300:80d0:b0:386:964d:45d2 with SMTP id 5a478bee46e88-38a725a4b6amr1564564eec.11.1797498361773;
        Thu, 17 Dec 2026 01:06:01 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm6399718eec.23.2026.12.17.01.05.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:06:01 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Norbert Szetei <norbert@doyensec.com>,
	Qingfang Deng <qingfang.deng@linux.dev>,
	linux-ppp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 2/2] ppp: free the old VJ state after an RCU grace period
Date: Thu, 17 Dec 2026 09:05:29 +0000
Message-ID: <20261217090528.3993062-4-zhangjiayi1014@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217090528.3993062-1-zhangjiayi1014@gmail.com>
References: <20261217090528.3993062-1-zhangjiayi1014@gmail.com>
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

SIOCGPPPSTATS reads the VJ compression counters from ppp->vj with only
RTNL held. PPPIOCSMAXCID does not take RTNL. It can replace ppp->vj and
free the old state at the same time, so the stats ioctl reads freed
memory:

  BUG: KASAN: slab-use-after-free in ppp_net_siocdevprivate+0x785/0x870
  Read of size 4 at addr ff110000479c5f24 by task racetest/4999
  Call Trace:
   ppp_get_stats drivers/net/ppp/ppp_generic.c:3429 [inline]
   ppp_net_siocdevprivate+0x785/0x870 drivers/net/ppp/ppp_generic.c:1504
   dev_siocdevprivate net/core/dev_ioctl.c:505 [inline]
   dev_ifsioc+0xb6b/0x1330 net/core/dev_ioctl.c:619
   dev_ioctl+0x84c/0x1150 net/core/dev_ioctl.c:837
   sock_ioctl+0x75f/0x7f0 net/socket.c:1374
  Allocated by task 4998:
   slhc_init+0x76/0x700 drivers/net/slip/slhc.c:101
   ppp_ioctl+0x1552/0x1c00 drivers/net/ppp/ppp_generic.c:895
  Freed by task 4998:
   kfree+0x1c7/0x650 mm/slub.c:6930
   ppp_ioctl+0x1857/0x1c00 drivers/net/ppp/ppp_generic.c:902

The receive error path has the same problem. ppp_input() calls
ppp_receive_error() under rcu_read_lock_bh() only, and slhc_toss()
then writes to the state that PPPIOCSMAXCID may be freeing.

Norbert Szetei reported this race in June, together with the one fixed
in the previous patch [1]. Paolo Abeni suggested RCU instead of taking
the transmit and receive locks in the stats path [2].

Use RCU. PPPIOCSMAXCID still swaps the pointer under ppp_lock(), so
the transmit and receive paths see no change. The old state is freed
after an RCU grace period, once ppp_mutex has been released. The grace
period also covers the receive error path. The stats ioctl reads the
pointer under rcu_read_lock().

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: Norbert Szetei <norbert@doyensec.com>
Link: https://lore.kernel.org/all/CF6F0CC7-C448-406B-8E24-2025AD585D18@doyensec.com/ [1]
Link: https://lore.kernel.org/all/f81d25c6-4b14-4e48-a230-2d41a036a065@redhat.com/ [2]
Suggested-by: Paolo Abeni <pabeni@redhat.com>
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
Tested in the same way as patch 1, with PPPIOCSMAXCID in one thread
and SIOCGPPPSTATS in another.
  without this patch: KASAN report within seconds
  with this patch:    no KASAN or lockdep report in 300 s
                      (1.4 million VJ state changes, 5.7 million
                      stats reads)

ppp->vj is not converted to an __rcu pointer, and its other users are
left as they are. The transmit and receive paths use it under the
locks that PPPIOCSMAXCID holds for the swap. ppp_receive_error() runs
under rcu_read_lock_bh(), which the grace period covers.
ppp_release_interface() frees it when the unit has no users left. A
full __rcu conversion would touch all of these users, so it is left
out of this fix.

AI tools assisted with the analysis, the code and the changelog.

 drivers/net/ppp/ppp_generic.c | 41 ++++++++++++++++++++++-------------
 1 file changed, 26 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ppp/ppp_generic.c b/drivers/net/ppp/ppp_generic.c
index 85115d9d3968..2b0ea26f1b04 100644
--- a/drivers/net/ppp/ppp_generic.c
+++ b/drivers/net/ppp/ppp_generic.c
@@ -721,7 +721,7 @@ static long ppp_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 	struct ppp_idle64 idle64;
 	struct npioctl npi;
 	int unit, cflags;
-	struct slcompress *vj;
+	struct slcompress *vj, *old_vj = NULL;
 	void __user *argp = (void __user *)arg;
 	int __user *p = argp;
 
@@ -900,9 +900,12 @@ static long ppp_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 			break;
 		}
 		ppp_lock(ppp);
-		if (ppp->vj)
-			slhc_free(ppp->vj);
-		ppp->vj = vj;
+		old_vj = ppp->vj;
+		/* Ensure slhc_init() stores are visible before
+		 * publishing ppp->vj to RCU readers.
+		 */
+		smp_wmb();
+		WRITE_ONCE(ppp->vj, vj);
 		ppp_unlock(ppp);
 		err = 0;
 		break;
@@ -970,6 +973,10 @@ static long ppp_ioctl(struct file *file, unsigned int cmd, unsigned long arg)
 
 out:
 	mutex_unlock(&ppp_mutex);
+	if (old_vj) {
+		synchronize_rcu();
+		slhc_free(old_vj);
+	}
 
 	return err;
 }
@@ -3414,7 +3421,7 @@ static void
 ppp_get_stats(struct ppp *ppp, struct ppp_stats *st)
 {
 	struct net_device *dev = netdev_from_priv(ppp);
-	struct slcompress *vj = ppp->vj;
+	struct slcompress *vj;
 	int cpu;
 
 	memset(st, 0, sizeof(*st));
@@ -3434,16 +3441,20 @@ ppp_get_stats(struct ppp *ppp, struct ppp_stats *st)
 	}
 	st->p.ppp_ierrors = DEV_STATS_READ(dev, rx_errors);
 	st->p.ppp_oerrors = DEV_STATS_READ(dev, tx_errors);
-	if (!vj)
-		return;
-	st->vj.vjs_packets = vj->sls_o_compressed + vj->sls_o_uncompressed;
-	st->vj.vjs_compressed = vj->sls_o_compressed;
-	st->vj.vjs_searches = vj->sls_o_searches;
-	st->vj.vjs_misses = vj->sls_o_misses;
-	st->vj.vjs_errorin = vj->sls_i_error;
-	st->vj.vjs_tossed = vj->sls_i_tossed;
-	st->vj.vjs_uncompressedin = vj->sls_i_uncompressed;
-	st->vj.vjs_compressedin = vj->sls_i_compressed;
+	rcu_read_lock();
+	vj = READ_ONCE(ppp->vj);
+	if (vj) {
+		st->vj.vjs_packets = vj->sls_o_compressed +
+				     vj->sls_o_uncompressed;
+		st->vj.vjs_compressed = vj->sls_o_compressed;
+		st->vj.vjs_searches = vj->sls_o_searches;
+		st->vj.vjs_misses = vj->sls_o_misses;
+		st->vj.vjs_errorin = vj->sls_i_error;
+		st->vj.vjs_tossed = vj->sls_i_tossed;
+		st->vj.vjs_uncompressedin = vj->sls_i_uncompressed;
+		st->vj.vjs_compressedin = vj->sls_i_compressed;
+	}
+	rcu_read_unlock();
 }
 
 /*
-- 
2.53.0

