Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798220361;
	b=YNJT80np6L9bygyd86chjT69ecAeflyH8eXmv5xfLtakRw3t2fiwirq8EkXsg8Y43ChI
	 Oo5w+1RrRor6OxOG8qGxNN9AsAmZ1U7DwbPSJ+y5PCjlZ4D86H2c5u08jmkuOxTXxjNoi
	 ZpSmXuKXXabUBEF5GJTnEjvNzVFunVEvMv2egXCyyCkgFZjCoM9KlX5SkAoqdJjCJgvwO
	 m3epCoRprDebZPo9zjEt/A1aE3TbB4LIUHvl6xpz329QesJYIUFT2A2Bh0tG7VSUoFceg
	 T6PQG8GiEy19CvjsuxRLZabM8YHdR+WlZX04VSyWr/Lm3pe0MCgb+lFdOboqyuz3XnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220361;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=39DeoyUtKF6348rCPwACclktOVqHjr9OlZhdeC41B+Q=;
	b=38cQ2vxERD8nTk8r9Q7hStS5vF1jzeL5V8eZwzSrevOHfU/QocajW7amgfeOmC8O2ept
	 5vL8WjbpQUb7uh/jbQu6/5yRr4jYTf82rvjGbHu6Y4bdT/U5yQVJXyM34DkenlqRvnaxl
	 0iVCdr1SlcgZivlqsKXK/XpTki1HicAu4Noub6R6SKkHfyxhKgrccfzq0BWeqF7ZlB06t
	 9kd+ohIX/GB9IrtR+4z3O9oamCyMnPd/pTkcsnU9v5sPfm8reGqYOjAlu6NZq0R9soMaz
	 SqOv7G5jDMA6vsBZc9PhzCe384oiNHcStJhO810jSKM49Kfv9BWEiQj5iC2GXRrM2BA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IykyNJik;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C16F2606A31A;
	Fri, 25 Dec 2026 17:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IykyNJik
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798220361;
	b=2YC0vnDc35BMQYignkqV+St3MVegLOPL+M8BIAsld/8PHnrfx6bwJA2WbTdyXiHsXmdu
	 Frk8dZB5gGnWyVCKPUnkVL5wSuJnoFlWbSd01SlRE++HA71g2Mc3xxqwxKjL4fiq4g37y
	 6KBeYWb54bUci9zSSf3Qg9PknJI5syVUipoAj5uzleECn2zxuY3wfmmLgQw7cx31OqaJq
	 T0N4wKHZ2cE4oslKh6GzCehzlLeCClD27oS+xh3RDtubBSzOX6XNZoQ7xQUKPDOHH5nxg
	 py7cfRL6bJ6c+crbitxBcypZPV1jy99U4vyf8HTTZanHq66OkK5r3sdVqUe+lcSIgYA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798220361;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=39DeoyUtKF6348rCPwACclktOVqHjr9OlZhdeC41B+Q=;
	b=aOWMvJ+lcDHJkHP4khgi8TSOOagyJPRrpCQhKMnVdKx36HUwWkn8Tr5gvX3lilWDQdz6
	 jU+iCnzTgL0BXFTbZ/6vw96eB6DCWa34fM1YCIUrV6uxDbqFxFcoSi7/4ffybRMcKKV0j
	 WWqdLuKao+JHCeYLEJn4tkvBDeExc6nEKxE3JLKs4b4v/bceSLPABUijG5cNpQuBjkn1k
	 z+e/toEAwPZSORe4/vr31FIGg4NovFboAVfZagFaIBy8A1CU+moxNQltj3YVDi8qayAUF
	 vNLUN5zbfyoa+9r1ozngVyT4uuRAd1uNptGnaFvdraU75IdIZbbLEsryQTKG21q1kpg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0CAFF1F000DA;
	Fri, 25 Dec 2026 17:39:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798220361;
	bh=39DeoyUtKF6348rCPwACclktOVqHjr9OlZhdeC41B+Q=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=IykyNJik9hIPUfld4gasSN8WJARPJdI9axguhd7vVoXqFxL6/Ntry7F4P0EK7INTN
	 kAjmQWSumdmt34KbP4rRmatcq8QiMz1skxa760mcqUzQjreIdellINeDe0nNJA1XOp
	 gRF4hW3lTnLjlBshpUwPD40H5MzKV6nFSm0zYzxcdi/YiMgCYB+VirRtH2h2cRD+yI
	 6cqe2H/eN+2Hp4rgNtT0Oy15113Sjs3BN9w4fHxgDaqDKNt2Mu2ch8TETixUwmuqcb
	 Z8FnXJ2btgBDSgaChOJFB9Ngl2qHkfwGjiX2RuXzFSobJYygTHCqSEyRYgMr8f2HYE
	 HbQr9qavJ9NTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9381D579D8;
	Fri, 25 Dec 2026 17:39:20 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Fri, 25 Dec 2026 17:39:19 +0000
Subject: [PATCH net] net: ethernet: mtk_eth_soc: look up offloaded flows
 under RCU
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261225-mt7620-rcu-net-1225-v1-1-a97796ac6030@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSw7CMAxEr1J5jUUa0Q9cpWLhpC4NEgHZKUKqe
 vcmZTfzNPNWUJbACrdqBeFv0PCOudSnCvxM8cEYxtzBGtvW1jb4Sl1rDYpfMHLCg9H1Mva+MzT
 1DPn5EZ7C77AOkFdw/0Nd3JN9Kr4yc6SMTij6uSDHOZw1kaSih23bAeAQlJmeAAAA
X-Change-ID: 20261225-mt7620-rcu-net-1225-a94d8c70af8e
To: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Pablo Neira Ayuso <pablo@netfilter.org>, 
 Ilya Lipnitskiy <ilya.lipnitskiy@gmail.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798220360; l=4811;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=8DbfZOzGt3Y6UXJkR3mp7knjSISs8u6FMSuBWZ/5BfQ=;
 b=LkC9Sj/KhluPOFhn9SznDjTU4wMcxkskYSFcEYxT0yLDVkrulNZ6l0KMCsxiBxS6sUmDfMWUQ
 4EewNHCMoK0D7OL8+VmFOdiBEFiDLOHtfn6RmMTeUN+JTNiJQv3sF2Q
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

mtk_flow_offload_replace(), mtk_flow_offload_destroy() and
mtk_flow_offload_stats() call rhashtable_lookup() without holding the
RCU read lock. With PROVE_RCU the first offloaded flow reports:

  WARNING: suspicious RCU usage
  include/linux/rhashtable.h:638 suspicious rcu_dereference_check() usage!
   lockdep_rcu_suspicious
   mtk_flow_offload_replace
   mtk_flow_offload_cmd

mtk_flow_offload_mutex serializes the driver's own users of the table,
but not its resizing. The rhashtable worker can replace the bucket table
and free the old one after an RCU grace period. The callers run in
preemptible context, so with preemptible RCU a lookup may still be
walking the old table when it is freed.

Use rhashtable_lookup_fast(), which takes the RCU read lock around the
lookup. The returned entry stays valid after that, since entries are only
removed and freed under mtk_flow_offload_mutex.

I saw the warning on a WE826-T2 (MT7620A) while testing PPE cleanup
fixes with lock debugging. Claude analysed it and helped write
and test this change.

On the board I forwarded TCP between two DSA user ports bound to an
nftables flowtable with hardware offload, using iperf3 with four
parallel bidirectional streams. Without this patch each of two boots
logged four warnings, at rhashtable.h lines 638, 390, 661 and 646, all
from mtk_flow_offload_replace() and starting with the first offloaded
flow. With it, one boot with 82 successful FLOW_CLS_REPLACE calls logged
none. Offload, five driver unbind/rebind cycles and kmemleak showed no
change in behaviour. The kernel used PROVE_RCU, TINY_RCU and
PREEMPT_VOLUNTARY.

The board kernel was a local net-next based stack with MT7620 frame
engine, DSA and PPE support and other pending fixes. None of them change
these three lookups.

No warning was seen for the destroy and stats lookups. The checks in
rhashtable.h warn only once and replace runs first. A local KUnit test
under QEMU (x86_64, PREEMPT, PROVE_LOCKING) on the net tree calls all
three paths. It logged three warnings without this patch and none with
it.

The use after free itself was found by inspection and was not
reproduced. It cannot happen with the board's TINY_RCU. I did not test
other SoCs. On the net tree this patch was only built and run under
KUnit.

Fixes: 502e84e2382d ("net: ethernet: mtk_eth_soc: add flow offloading support")
Fixes: e68daf61ed13 ("net: ethernet: mtk_eth_soc: avoid creating duplicate offload entries")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
Steps used on the WE826-T2 (addresses are examples):

  echo 1 > /proc/sys/net/ipv4/ip_forward
  nft -f - <<EOF
  table inet t {
   flowtable f { hook ingress priority 0; devices = { lan1, wan }; flags offload; }
   chain transit { type filter hook forward priority 0; policy accept; meta l4proto tcp flow add @f; }
  }
  EOF
  # behind wan:  iperf3 -s -1 -B 192.0.2.2 -p 5301
  # behind lan1: iperf3 -B 198.51.100.2 -c 192.0.2.2 -p 5301 -P 4 --bidir -b 10M
  cat /sys/kernel/debug/ppe0/bind            # 16 BND entries
  dmesg | grep "suspicious RCU"

The warning appears during the iperf3 step.
---
 drivers/net/ethernet/mediatek/mtk_ppe_offload.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_ppe_offload.c b/drivers/net/ethernet/mediatek/mtk_ppe_offload.c
index 8ca694bb5e1b..816fd1cfdc1e 100644
--- a/drivers/net/ethernet/mediatek/mtk_ppe_offload.c
+++ b/drivers/net/ethernet/mediatek/mtk_ppe_offload.c
@@ -289,7 +289,7 @@ mtk_flow_offload_replace(struct mtk_eth *eth, struct flow_cls_offload *f,
 	int err = 0;
 	int i;
 
-	if (rhashtable_lookup(&eth->flow_table, &f->cookie, mtk_flow_ht_params))
+	if (rhashtable_lookup_fast(&eth->flow_table, &f->cookie, mtk_flow_ht_params))
 		return -EEXIST;
 
 	if (flow_rule_match_key(rule, FLOW_DISSECTOR_KEY_META)) {
@@ -549,8 +549,8 @@ mtk_flow_offload_destroy(struct mtk_eth *eth, struct flow_cls_offload *f)
 {
 	struct mtk_flow_entry *entry;
 
-	entry = rhashtable_lookup(&eth->flow_table, &f->cookie,
-				  mtk_flow_ht_params);
+	entry = rhashtable_lookup_fast(&eth->flow_table, &f->cookie,
+				       mtk_flow_ht_params);
 	if (!entry)
 		return -ENOENT;
 
@@ -571,8 +571,8 @@ mtk_flow_offload_stats(struct mtk_eth *eth, struct flow_cls_offload *f)
 {
 	struct mtk_flow_entry *entry;
 
-	entry = rhashtable_lookup(&eth->flow_table, &f->cookie,
-				  mtk_flow_ht_params);
+	entry = rhashtable_lookup_fast(&eth->flow_table, &f->cookie,
+				       mtk_flow_ht_params);
 	if (!entry)
 		return -ENOENT;
 

---
base-commit: 1652daa01848c9abdb134ff73fcaa2b8dff9e647
change-id: 20261225-mt7620-rcu-net-1225-a94d8c70af8e

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>


