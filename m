Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182280;
	b=ws6y9XEo2ySfA3Z41D6T82pWmi5h92Qs1pBaC9sH7JSKBFYrrZ0nTtcHuyR7ClIiR358
	 JIwWZ96YkKmfwwI5KFY5/FTFL8v05nk8NnvFkhxIlI40GgvEnZZqDCXegJ1CN3dqTsNzv
	 ic6olDG2Tm5rjhVwM3yNaLzKUxRtWmG1VpwzDUciissBkWN8crtdZetxKi4Gvl7SUDtim
	 6174ArLQ+8ptTARVsMLQxEW5I3pWr6ssKnaDuIHippWG80MoLsGO+aRjOhjj801rmCxGE
	 Y0BzBqd4n6xQkA0bbeUTc3Do5jYpJnWlNZBIAW+K2H3f5wA8wtJlxfwGJRpXXi+9kWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182280;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=8wKBgGJasDkTJPJonPZDE42Ljkg5ykVEnw7euNglfKA=;
	b=JOPBZrIAJrqswp1LytvjY0T/99eu6+7PCKQ3yeO8Q+RZpl6dsQYbuospRaJm1+bQo3RX
	 tDuG8ieSWpKPAdnltvdzu1t1w2QeUTbJcIExTQKsC5pxabHoo1zDiXFaeXmstLsimJx61
	 SNZrgmxqdBadB5teYVtl5SRrHGksuYcn7H9nfmY16yuwlI8X7Ye9UOQXnmHPnh0aW0vWr
	 ZdZLBY+IE2qMM7bPmgFUWLYn0c944RZL5WV1kNQrJMqiMTB/eZ2W6eHj5Iy4HekciG9oA
	 TA7I5k+mbuY6pHAxI89slX0TEuu4MyNtpznebBcPlPS6DGEtNeqZo53BSRSxN+EcnrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD7BE606A31A;
	Wed,  2 Dec 2026 03:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD7BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: esmtpgz11t1796182222t35990932
X-QQ-Originating-IP: DXZ7ljnkc+eQs8bWC0chdWHEAdwsavm95GiBSXHmO34=
Received: from kylinsec-189.localdomain ( [175.0.188.152])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 11:30:20 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 16363786644464373667
EX-QQ-RecipientCnt: 11
From: Hu Xinyao <huxinyao@kylinsec.com.cn>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hu Xinyao <huxinyao@kylinsec.com.cn>
Subject: [PATCH net] net: dsa: clean up conduit state on setup failure
Date: Wed, 02 Dec 2026 12:30:19 +0900
Message-ID: <6323744BEA8D6888+1796182219.53640-1-huxinyao@kylinsec.com.cn>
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
X-Mailer: git-send-email-compatible/1.0
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpgz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: NuQRJUP0KJGkpTT466Ucl5Q/nNdfoZKV2IyC5hr45on6I/nplPZUR4/0
	ZCGrCuTESpXq9D4afSYs1zbXtnwKfW+ATlmbZcC2Ggik7TjjcKkSzrDrbZKz1ezLO9iBy0J
	5bXJR+7nc/B9Eq38mTtO+XdJkHjT3qtG5ouOJD4CWUYxdYTT9k6CiPr9/5i1ke5kWk9kHb/
	sDYsKWvSQ9/atNwLA/MOEicaqgQXu3RfeaqQug/1kNwhkCL+y45oETb0lM6IiwTEnVaqb01
	KFlCB0TerjM67KhJIyuKbGlmKDdnWOC+9lxaSGzxbIbDvtV6KkhxIqN/UMvykI6a0hS0EmA
	7blcbo6UdPM3YQTVyD5hzLmzhttQw+4U1QqMHW7larR47eJ3JlnfFJyMT4n9BukssJyiUZD
	g2Rp1walVrxQ2cZ1WhdE6PA+sfH2gRuAnUf23IB5rypSp70lV9w6vD20LHvoxRxO9UPE/M+
	yZKzkMj2+yurHh/Hn3UvZDZpQhageDm1GBy3eZfM5GBqJ/MpCXXGLbFBC8lxKuz1AuiRVZf
	5LhjFITBpb8WkmQiynW4eTnQvggaC+fWzYIHZuGWONAKlLmyEdv6q2SeAIgBZ7h1Tit54Qd
	fVq3kUbe0FcpGcMKm/fJw3qNcTGzAGnSg3A+lmwn+jAdkfetN/9EYb0ArgfJ6q+wcH5cxp/
	OdOFHLGuulpQKktp9+yRjAdPlisFFQ6rEN7IUFjyigSIJFVdUKJn1+znr0u8sItB/fDVqqq
	9OvTlfMZ/zcxlnZUXP/jcDZrhlBmdYVmC46YZUZ9fg0wSbhcylJu1aiO90tB/GErzl1FkBg
	cF105jpaEjmVFi+W3THvCvxb3dIudRKPPuqW8Qd6N5E06aU1IBiYZ/Foe+D5o2mSj9Zgf4R
	YkIYCFSZfJ6RLs9R0kR5gxfdiTQi5LVAp6W7g7oA1kpaACecHD8HJwoW+70EdR7PjtCCgr1
	+FR+FzP8C14XM+uyNRIRO5H3NNMJkcrDrO7zl8LyjvC+2yqCB2l7Y4y5Gkmos1q6VIlGQ9i
	s+c0J92vxkYyA+QY25+W900nGGmHeE5dmTOlxiE+I2xTsX53JRHc8Vzkqbtq5lMO1Buz8BB
	w==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

In dsa_conduit_setup(), dev->dsa_ptr is assigned to cpu_dp after
raising the conduit MTU and before dsa_conduit_ethtool_setup() and
sysfs_create_group(). However, the error path only tears down ethtool
ops and decrements promiscuity, leaving dev->dsa_ptr dangling at cpu_dp
and leaving the conduit MTU raised.

When dsa_tree_setup_conduit() propagates that error to
dsa_tree_setup(), it skips teardown_conduit and calls
dsa_switch_release_ports(), which frees cpu_dp while the conduit netdev
remains registered and active on RX (netdev_uses_dsa() /
cpu_dp->rcv()), causing a use-after-free on incoming packets.

Additionally, on multi-CPU port trees, if setting up a subsequent CPU
port fails inside dsa_tree_setup_conduit(), earlier CPU ports remain
attached without calling dsa_conduit_teardown().

Clear dev->dsa_ptr (followed by wmb() matching dsa_conduit_teardown())
and reset the conduit MTU on dsa_conduit_setup() failure, and tear down
previously configured CPU conduits on dsa_tree_setup_conduit() failure.

Found during a GLM-5.4-assisted code audit and verified manually against
mainline; compile-tested only (KCFLAGS="-Werror" on net/dsa/conduit.o
and net/dsa/dsa.o).

Fixes: 17a22fcfc84a ("net: dsa: setup and teardown master device")
Fixes: 0cfec588ec21 ("net: dsa: use ports list to setup multiple master devices")
Cc: stable@vger.kernel.org
Signed-off-by: Hu Xinyao <huxinyao@kylinsec.com.cn>
---
 net/dsa/conduit.c |  6 ++++++
 net/dsa/dsa.c     | 19 +++++++++++++++++--
 2 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/net/dsa/conduit.c b/net/dsa/conduit.c
index 1470885..4a56585 100644
--- a/net/dsa/conduit.c
+++ b/net/dsa/conduit.c
@@ -467,7 +467,13 @@ int dsa_conduit_setup(struct net_device *dev, struct dsa_port *cpu_dp)
 out_err_ethtool_teardown:
 	dsa_conduit_ethtool_teardown(dev);
 out_err_reset_promisc:
+	dsa_conduit_reset_mtu(dev);
 	dsa_conduit_set_promiscuity(dev, -1);
+	dev->dsa_ptr = NULL;
+	/* Pair with wmb() above so packets stop entering the DSA
+	 * receive path before cpu_dp is freed by the caller.
+	 */
+	wmb();
 	return ret;
 }
 
diff --git a/net/dsa/dsa.c b/net/dsa/dsa.c
index 2771c34..3622030 100644
--- a/net/dsa/dsa.c
+++ b/net/dsa/dsa.c
@@ -786,7 +786,7 @@ static int dsa_tree_setup_switches(struct dsa_switch_tree *dst)
 
 static int dsa_tree_setup_conduit(struct dsa_switch_tree *dst)
 {
-	struct dsa_port *cpu_dp;
+	struct dsa_port *cpu_dp, *prev_dp;
 	int err = 0;
 
 	rtnl_lock();
@@ -798,7 +798,7 @@ static int dsa_tree_setup_conduit(struct dsa_switch_tree *dst)
 
 		err = dsa_conduit_setup(conduit, cpu_dp);
 		if (err)
-			break;
+			goto teardown;
 
 		/* Replay conduit state event */
 		dsa_tree_conduit_admin_state_change(dst, conduit, admin_up);
@@ -808,6 +808,21 @@ static int dsa_tree_setup_conduit(struct dsa_switch_tree *dst)
 
 	rtnl_unlock();
 
+	return 0;
+
+teardown:
+	dsa_tree_for_each_cpu_port(prev_dp, dst) {
+		struct net_device *conduit = prev_dp->conduit;
+
+		if (prev_dp == cpu_dp)
+			break;
+
+		dsa_tree_conduit_admin_state_change(dst, conduit, false);
+		dsa_conduit_teardown(conduit);
+	}
+
+	rtnl_unlock();
+
 	return err;
 }
 
-- 
2.43.0

