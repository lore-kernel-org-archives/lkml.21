Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160299;
	b=W+KaKbeZRewWJqZeAr+Js4+x32LPKs/pThaNaHpLnuSBc9zm0M3PSIExf7Gg/W1TsrZJ
	 nBwLi4pswcRBRKjRYXelDkmqq3n6R8YS6YIhBgrrrVIy7kIub1/MR9kheebhDGnWjuuXb
	 5vdis24V3K3R2MLp329l4VnBZVKclQviMRphW35/L3A3rGpmftx6zR2dGgMDilSL421aP
	 eiPtN4VColDPQh41hq2ZVtpHR7Z2WekHa0K7yxVtU4+ZVO38hx51fH6q5a5krn/9GqRTA
	 sdW3dNBtdiuwtt2cXxH7DVo17pHvr4yD/mDREntcBjEE1gIh1+wdYpiUgm/xaynhqsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NRyifO5iSotKaq/o36WJTSBl7ODoWawNsSti8c6gFE8=;
	b=ozjLCO5kOAK8VzqtGr0lNr3EILcmPZKUOAXjJcgDwlXcvSMwcmmIqqzkeyJF/FHUtztw
	 bhzkI5wkf4qaxG55xUfnWKuDkwi4LGDiaIxzNcXl8t/Vyz3wA9rps3BgtUC6g/5fiaqEC
	 Hdt8rEWmSQGVtg26wv/+FEaeJqxbCDrl7WHJEqse3tlFY+Rs3LrzIjmPI1L7ofJIMrEqL
	 aqju1MbLuahmRl4Sb0zLMu3GV4XBFYQFzsvQHwnCl6yIvWH2h4oCC0vmARIcNCan677CG
	 L50ia3HtXrib7XOwpip/HnD7MTE9YllSAkKPSpjVG/ds/cYLMfs/OQ8uShrJZNWSMtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Os+fOKeT;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1BA4606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1BA4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Os+fOKeT
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-862df509ccbso6179595a34.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 13:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160298; x=1796765098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NRyifO5iSotKaq/o36WJTSBl7ODoWawNsSti8c6gFE8=;
        b=Os+fOKeTBM8ddADNAqb60znnYgJ+24kghWz3JbtkmgAEcxBvlUEvYvx+sCilKoYep3
         +91LQZ6113vcHPL66iCksydLkKQyH5lBiSDYY8nNRu2/WcLopfJqs92BQS1c9vBc4NwV
         IH5J4P0uiKJKVwoD9d0lotzAhMWT94PQbV//k929bi+vaFjt+qXzdXI6PWEBK9tv8Kq1
         A+IXIoTCZZMyQWkBpLQ+1FNmVfdYaBoV2lstiEdZ3zhVgOCDuvryYFS/NJbKgHhigLdE
         uEi+RS7oXOFf4qtX4ituYhhve+K8N+R68Y4fFKsHWRTBC6WjHP1TCyBVguTtnUoDorlO
         mOrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160298; x=1796765098;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NRyifO5iSotKaq/o36WJTSBl7ODoWawNsSti8c6gFE8=;
        b=cJsc2sud7fFs+8QV4aP7uf1xJmLsEqH1EJ4CsBVUfwOyRWUTJ3DeLf1g1vTZdlK6u4
         C3/wBGwXMjFzFeRhZxJ9L9avRf72YJr/hVD56odUOuQyWfo4pnAKZ4cNVgy/V1Gb87ZM
         WnzLHM2je5AUIacS0gmZY3KOYPiWnrAKQvYfH4AWRaA+x0+M95o4rlyl0Tr7QAiRmAhH
         eZS1gbrnuvER5y4SAlBuf4eMJvFTDJaQVufjHyUs5JVyYKuifFKyDIki16UoUM1f7o9g
         stpd0yKoUCSELQTV1HN2Q0QmwlqCwnsODrKOrLRnCh4wqnSfSyYAX+nFiJ9e5ZgtA13a
         R2uw==
X-Forwarded-Encrypted: i=1; AL+hErEpRcCmxg2x88gSQC3chEu7qg00lDEX+AAGIQ6tf2rzr4/4vJ0brt7kQYZhUMbu9jPMuDfSqpGLWgIn4QA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+k0uUN1L9F2s+X7Uo2H6XSTDtq/EpU6Ebf/du/o9VnsoFAwYq
	WZwE2BGYyd8m4OM+Y90D+Kc7SgmRJjaNEkRhFby+xwJLCQLSO8YTGXVRkslIzA==
X-Gm-Gg: AZFdTZfo1mT96RrTYZLCedJsmrFukONemfA9t1VuzUep+YKIq2s68v2l3+iC03kftcp
	1u0VVr74yeqs81bfNq31qADkTnHYfqcISnrMWtwsXGsUqRHcO7UEyLstJbMjglU8PtdyMez+1sC
	tU1ym1E+uI50kxvSWtG/lY23V+ZlHTCeHhfoVjsmQbJYIiJet/czDgxrBdnYMipOj5a29R24dJg
	oZUDQ58DAewLIIuRi7jvVqt/0qaKawHz8VNDpFIVfdsSsQTi9HbLwOTZB/zSI8hSKIJu2aWIXh5
	cguFkmNNjcB8qx68oB1g1jEinYrnE4l2WJOEcoqkfespsdy3xMS1kh5yw/EGxY16EMddc6vr9DH
	hXm/b0sw4XAgepvrqFa7Cr+fHwz2Kh4HFpAMAalMMRd0yN3zdly7puXpNkBFDwDMgrtO5VuN9n9
	cA42AlM22Vl9LvUhx8A2O0oH+oq/wSHpODqCN7lvCnQLuy1drt+6dwNH7HxjehrNbtbAbgn5EWU
	23jK4CZOGIXojgZPhDQHOSnAKcY/vIrr+aoCgiykErW97jVrbqZ4V2rCHHqfXHBNF4mJj6E1Z5D
	U23MbSkBSC8CNyZ562SOul6K3PE=
X-Received: by 2002:a05:6830:438e:b0:862:cfd7:747 with SMTP id 46e09a7af769-863152cdcf1mr43081687a34.2.1796160297713;
        Tue, 01 Dec 2026 13:24:57 -0800 (PST)
Received: from localhost ([2a03:2880:31ff:4e::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168f6da9sm27517918a34.15.2026.12.01.13.24.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:24:57 -0800 (PST)
From: Mohsin Bashir <mohsin.bashr@gmail.com>
To: netdev@vger.kernel.org
Cc: saeedm@nvidia.com,
	leon@kernel.org,
	tariqt@nvidia.com,
	mbloch@nvidia.com,
	cjubran@nvidia.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	mohsin.bashr@gmail.com,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net-next v4] net: mlx5: Allow police as the last action of a TC rule
Date: Tue,  1 Dec 2026 13:24:55 -0800
Message-ID: <20261201212455.2836814-1-mohsin.bashr@gmail.com>
X-Mailer: git-send-email 2.53.1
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

From: Mohsin Bashir <hmohsin@meta.com>

In switchdev mode, mlx5 does not offload a rule where police is the last
action, although TC needs no other action for such a rule. The upcoming
selftest series relies on these rules. With nothing after police, the
police result alone decides where the packet goes, so each result must
be offloaded as TC executes it. The driver does not do that today. An ok
result is handled as pipe and runs the actions after police, a pipe
result always returns to the post action table, and a jump is counted
from police while TC counts it from the start of the action list. A rate
police is also rejected by verify_attr_actions(), as its forward to the
post meter table is added only after the check.

Make the offloaded rule behave as it does in TC. An ok result ends
processing in TC. A pipe result does the same when police is the last
action. Send both to the end of the TC chains as the driver already does
for gact ok. For jump, offload only the case where police is the first
action, no pedit or police is skipped, and no action follows itself. The
driver counts a jump in flow action entries and merges only consecutive
entries of the same action, so a pedit with both set and add keys counts
more than once, and an action repeated in a row counts once. A skipped
police takes over the jump. Reject the rest. Existing rules where police
is followed by other actions also change. An ok result now accepts the
packet instead of running those actions. Finally set the forward to the
post meter table while parsing police. This is already done for police
with mtu and lets a police-only rule pass verify_attr_actions().

Tested on a ConnectX-7 in switchdev mode with the commands below. The
hardware drop counter showed that the rules are offloaded and limit the
traffic to the configured rate, that the second police only sees the
packets conforming to the first, and that the jump lands on its target.

  tc filter add dev eth0 ingress pref 100 protocol ipv6 flower skip_sw \
    ip_proto udp dst_port 5201 \
    action police rate 100mbit burst 1m conform-exceed drop/ok

  tc filter add dev eth0 ingress pref 100 protocol ipv6 flower skip_sw \
    ip_proto udp dst_port 5201 \
    action police rate 200mbit burst 1m conform-exceed drop/pipe \
    action police rate 100mbit burst 1m conform-exceed drop/pipe

  tc filter add dev eth0 ingress pref 100 protocol ipv6 flower skip_sw \
    ip_proto udp dst_port 5201 \
    action police rate 100mbit burst 1m conform-exceed drop / jump 2 \
    action drop action ok

Cc: Carolina Jubran <cjubran@nvidia.com>
Signed-off-by: Mohsin Bashir <hmohsin@meta.com>
---
Changelog:
v4:
  - Reject only a skipped pedit or police, instead of allowing only
    skipped actions that are all drop or all ok, as suggested by Mark:
    https://lore.kernel.org/netdev/c5ad051b-5ae8-47d7-ab90-c3853a379335@nvidia.com
v3: https://lore.kernel.org/netdev/20261124220251.776944-1-mohsin.bashr@gmail.com
v2: https://lore.kernel.org/netdev/20261119040010.1405900-1-mohsin.bashr@gmail.com
v1: https://lore.kernel.org/netdev/20261117031337.4126403-1-mohsin.bashr@gmail.com
---
 .../mellanox/mlx5/core/en/tc/act/police.c     | 59 ++++++++++++++++++-
 .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 26 +++++---
 2 files changed, 75 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/police.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/police.c
index 1bd1c94fb977..1e6babff8b2b 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/police.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc/act/police.c
@@ -37,6 +37,52 @@ static int police_act_validate(const struct flow_action_entry *act,
 	return 0;
 }
 
+static bool
+police_act_can_offload_jump(struct mlx5e_tc_act_parse_state *parse_state,
+			    const struct flow_action_entry *act,
+			    int act_index, u32 target)
+{
+	const struct flow_action *flow_action = parse_state->flow_action;
+	struct netlink_ext_ack *extack = parse_state->extack;
+	const struct flow_action_entry *prev, *entry;
+	u32 i;
+
+	if (act_index) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "Jump is only supported when police is the first action");
+		return false;
+	}
+
+	if (!target || target >= flow_action->num_entries) {
+		NL_SET_ERR_MSG_MOD(extack, "Jump target must be a later action");
+		return false;
+	}
+
+	prev = act;
+	for (i = 1; i <= target; i++) {
+		entry = &flow_action->entries[i];
+
+		if (i < target &&
+		    (entry->id == FLOW_ACTION_MANGLE ||
+		     entry->id == FLOW_ACTION_ADD ||
+		     entry->id == FLOW_ACTION_POLICE)) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "Jump over a pedit or police action is not supported");
+			return false;
+		}
+
+		if (entry->id == prev->id && entry->hw_index == prev->hw_index) {
+			NL_SET_ERR_MSG_MOD(extack,
+					   "Jump over the same action twice in a row is not supported");
+			return false;
+		}
+
+		prev = entry;
+	}
+
+	return true;
+}
+
 static bool
 tc_act_can_offload_police(struct mlx5e_tc_act_parse_state *parse_state,
 			  const struct flow_action_entry *act,
@@ -49,6 +95,16 @@ tc_act_can_offload_police(struct mlx5e_tc_act_parse_state *parse_state,
 	if (err)
 		return false;
 
+	if (act->police.exceed.act_id == FLOW_ACTION_JUMP &&
+	    !police_act_can_offload_jump(parse_state, act, act_index,
+					 act->police.exceed.extval))
+		return false;
+
+	if (act->police.notexceed.act_id == FLOW_ACTION_JUMP &&
+	    !police_act_can_offload_jump(parse_state, act, act_index,
+					 act->police.notexceed.extval))
+		return false;
+
 	return !!mlx5e_get_flow_meters(parse_state->flow->priv->mdev);
 }
 
@@ -94,13 +150,14 @@ tc_act_parse_police(struct mlx5e_tc_act_parse_state *parse_state,
 		      MLX5_FLOW_STEERING_CAP_MATCH_RANGES))
 			return -EOPNOTSUPP;
 
-		attr->action |= MLX5_FLOW_CONTEXT_ACTION_FWD_DEST;
 		attr->flags |= MLX5_ATTR_FLAG_MTU;
 	} else {
 		attr->action |= MLX5_FLOW_CONTEXT_ACTION_EXECUTE_ASO;
 		attr->exe_aso_type = MLX5_EXE_ASO_FLOW_METER;
 	}
 
+	attr->action |= MLX5_FLOW_CONTEXT_ACTION_FWD_DEST;
+
 	return 0;
 }
 
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
index 615af3acdb9e..ddf488e7cb68 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
@@ -3877,7 +3877,7 @@ static int
 alloc_branch_attr(struct mlx5e_tc_flow *flow,
 		  struct mlx5e_tc_act_branch_ctrl *cond,
 		  struct mlx5_flow_attr **cond_attr,
-		  u32 *jump_count,
+		  u32 *jump_count, bool last,
 		  struct netlink_ext_ack *extack)
 {
 	struct mlx5_flow_attr *attr;
@@ -3894,11 +3894,17 @@ alloc_branch_attr(struct mlx5e_tc_flow *flow,
 	case FLOW_ACTION_DROP:
 		attr->action |= MLX5_FLOW_CONTEXT_ACTION_DROP;
 		break;
-	case FLOW_ACTION_ACCEPT:
 	case FLOW_ACTION_PIPE:
-		err = set_branch_dest_ft(flow->priv, attr);
-		if (err)
-			goto out_err;
+		if (!last) {
+			err = set_branch_dest_ft(flow->priv, attr);
+			if (err)
+				goto out_err;
+			break;
+		}
+		fallthrough;
+	case FLOW_ACTION_ACCEPT:
+		attr->action |= MLX5_FLOW_CONTEXT_ACTION_FWD_DEST;
+		attr->flags |= MLX5_ATTR_FLAG_ACCEPT;
 		break;
 	case FLOW_ACTION_JUMP:
 		if (*jump_count) {
@@ -3970,7 +3976,7 @@ dec_jump_count(struct flow_action_entry *act, struct mlx5e_tc_act *tc_act,
 static int
 parse_branch_ctrl(struct flow_action_entry *act, struct mlx5e_tc_act *tc_act,
 		  struct mlx5e_tc_flow *flow, struct mlx5_flow_attr *attr,
-		  struct mlx5e_tc_jump_state *jump_state,
+		  struct mlx5e_tc_jump_state *jump_state, bool last,
 		  struct netlink_ext_ack *extack)
 {
 	struct mlx5e_tc_act_branch_ctrl cond_true, cond_false;
@@ -3983,7 +3989,7 @@ parse_branch_ctrl(struct flow_action_entry *act, struct mlx5e_tc_act *tc_act,
 	tc_act->get_branch_ctrl(act, &cond_true, &cond_false);
 
 	err = alloc_branch_attr(flow, &cond_true,
-				&attr->branch_true, &jump_count, extack);
+				&attr->branch_true, &jump_count, last, extack);
 	if (err)
 		goto out_err;
 
@@ -3991,7 +3997,7 @@ parse_branch_ctrl(struct flow_action_entry *act, struct mlx5e_tc_act *tc_act,
 		jump_state->jumping_attr = attr->branch_true;
 
 	err = alloc_branch_attr(flow, &cond_false,
-				&attr->branch_false, &jump_count, extack);
+				&attr->branch_false, &jump_count, last, extack);
 	if (err)
 		goto err_branch_false;
 
@@ -4055,7 +4061,9 @@ parse_tc_actions(struct mlx5e_tc_act_parse_state *parse_state,
 
 		dec_jump_count(act, tc_act, attr, priv, &jump_state);
 
-		err = parse_branch_ctrl(act, tc_act, flow, attr, &jump_state, extack);
+		err = parse_branch_ctrl(act, tc_act, flow, attr, &jump_state,
+					flow_action_is_last_entry(flow_action, act),
+					extack);
 		if (err)
 			goto out_free_post_acts;
 
-- 
2.53.1-Meta

