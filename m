Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230177;
	b=NbfORxx154GmcqrLiB6Kd1lpcPVQ/3UQLqyNkb0HHy2ngVmGRKxJMd47MSt4irb3B8wb
	 WP5i3tqki/ZSlan1n4X3JS5ahcPbkxDmvjofLqb+yBer5Q0ohY7RlKbgpcxlZ1VKDOEG5
	 +Pcjtq1salTj/Ap+Ds9rYPqJX7wKH+ZohoXOszGaMx2K5wsMlxEJ4k50U0ar3kRXL8+zZ
	 Nxmh+VY+Y8zMgYnIaC/8JhcKFB8EAdABNYWW8PnbXAHy/SZjY8OdHUnQpdPMbjAb/Voth
	 u3g+Y7KshTYOXoGTgwbFHbLTxJ1eV6e3AZ4k4zNuPiJJy6Ltpa0otLNGZTc4jahxp+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230177;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YYXuIHTfRGq3qJ/+tXLsyunwqAGuzXRCwKkcgeNFHcs=;
	b=WrAxkhLkclVxvn5FfA4KdBFBdT7yA+wsQVtyGRJ1daKymNV1TZ7+0hGidINUHnhfGm72
	 oBCBWHNPT1AjwLgwwgXa7wMXLqMNRdSwqjZa8vZh7kF0SzArSgTYmRCD9sLuHXhwRenr0
	 FXbN+9sEDSM7UFeAcjkpGWnAkAVL2PbmBi0yVe+qYEcJmMtenUYPCgeL5GrHxQlTZajJT
	 p8kcc59CVDQKMvp/0phRd5X8SZ7bf3HzZ/YsyIKLMyjmuTanTvcmwnKPppoP7rvCeLEVu
	 EQ/ygtiUjiT5ALoVWlP8I6Xv0YgmGvBCLW1WjR5DyZVJlLX8ZdjcMX1e8ce1fcfUZBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="p9Qx2DG/";
	arc=none smtp.remote-ip=95.215.58.175
Received: from mta1.migadu.com (out-175.mta1.migadu.com [95.215.58.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AAFA606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 16:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AAFA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=p9Qx2DG/
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zmjaBwI5S7HviFW8QFMGsobkhh8RHbdxQJpO62tP5fI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796230174; v=1; x=1796834974;
 b=p9Qx2DG/CfAxWx7BAw4To2f+atdpb800e71CGRtPWBVjXcCYvQSNsxF2HiZNZZN1mo3Y7KaT
 rAdXs6QfPIsNcRhoIZkBkeFpBgqbswTyQCrYBoql/XSDLhatYWk76cNLDtttrB8IICVnp0kVE0L
 bW6D8J1ZSdJTG1ixzu4Rkz0Q=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 33a2ed5cedc627c0;
	Wed, 02 Dec 2026 16:49:34 +0000
X-Mizu-Trace-ID: 33a2ed5cedc627c0
X-Migadu-Flow: FLOW_OUT
From: Bradley Morgan <bradley.morgan@linux.dev>
To: "Paul E . McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>
Cc: Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bradley Morgan <bradley.morgan@linux.dev>
Subject: [PATCH] rcu: simplify rcu_sr_normal_gp_init()
Date: Wed,  2 Dec 2026 16:49:28 +0000
Message-ID: <20261202164928.327410-1-bradley.morgan@linux.dev>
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

rcu_sr_normal_gp_init() has a start_new_poll variable that is always
false on the first return, is set to true only when
rcu_sr_get_wait_head() fails, and is false again at the end. The
variable buys nothing, so return the constants directly.

Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
---
 kernel/rcu/tree.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/kernel/rcu/tree.c b/kernel/rcu/tree.c
index aea3aef7397ec..729fc93e58627 100644
--- a/kernel/rcu/tree.c
+++ b/kernel/rcu/tree.c
@@ -1774,17 +1774,15 @@ static bool rcu_sr_normal_gp_init(void)
 {
 	struct llist_node *first;
 	struct llist_node *wait_head;
-	bool start_new_poll = false;
 
 	first = READ_ONCE(rcu_state.srs_next.first);
 	if (!first || rcu_sr_is_wait_head(first))
-		return start_new_poll;
+		return false;
 
 	wait_head = rcu_sr_get_wait_head();
 	if (!wait_head) {
 		// Kick another GP to retry.
-		start_new_poll = true;
-		return start_new_poll;
+		return true;
 	}
 
 	/* Inject a wait-dummy-node. */
@@ -1799,7 +1797,7 @@ static bool rcu_sr_normal_gp_init(void)
 	rcu_state.srs_wait_tail = wait_head;
 	ASSERT_EXCLUSIVE_WRITER(rcu_state.srs_wait_tail);
 
-	return start_new_poll;
+	return false;
 }
 
 static void rcu_sr_normal_add_req(struct rcu_synchronize *rs)
-- 
2.53.0

