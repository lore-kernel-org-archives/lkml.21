Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285463;
	b=l7cNFWHAn1qHpJrecB3crhIr4/R1/PC5DpbmoiW7mhOE4TWsZMP8u9JZL9wqVyzt9gsz
	 Vb2GO9zA7wy67xLrPLpzFtQ3bAZoa/7JlGjUisqhORdQgccIp+5u0HEiupJEygu+9H/ag
	 UY8P7EEU17RmsSFfvBy1E4JvS5whOEYeM/hdz1geRtE0Nt5ef9oDagPqyQIYZVYHwCrpO
	 kz9buaf2R5DQxyK75dA24zvryUrDx380KoxxtWtxvnmkFaw2HvW8r7o3wl7akJOUh2tXS
	 uqHss6cX2mwY9FC1XIYwEEBw102wvkIeIFhMbB1t6jByofdA4iB1cA4ti4qGeb6n7Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285463;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=5v9RrJJuQUiiH0KedqRr0zD8vW/TxXvq0MSW5JuZW7o=;
	b=nDhuSxrs6Edh3QaYCc37E+hIk/w2jPN8OWy8N8S5WB5y2136nmoUBVPfBzivvTi1Ue90
	 A5GW/6WvoYLT8zd7e+C1lGpKLf0TgWkFygdnl85vs7SDeSjCzq0HmzOijl56XTBlhBnMf
	 Ko247qVZCiI04PL+/5Sot77O7aCyrgYxXs8iX8pxFJAgXxq+HIGzmwCjh46sxHp8iQD4U
	 1HJAJgb6WQMG6IZdZpW13baNP4fL0oRierovGzIokHxYyRojbwPH5y60i8BgqRf4L42qo
	 nFSCmNc+scuvCbrAgKjpS9QHAXST2NatupunTVabPM27F7nEVUaLGVVzX90f8KtoZAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=antcdOoP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7499E606A31A;
	Sat, 26 Dec 2026 11:44:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=antcdOoP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF0021F000D9;
	Sat, 26 Dec 2026 11:44:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285463;
	bh=5v9RrJJuQUiiH0KedqRr0zD8vW/TxXvq0MSW5JuZW7o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=antcdOoPS/rlJG8s6PbLO4SF5S4zob9+nDxiI/Wf8YrLLF9WakpOlJ/NUOH7QEhW/
	 IBKC4piZpc7+1C6AIh80+HSscK5IWayZPGW9eWbOq2BFJBeIYSkRxZSJuBLS/8JQ9k
	 xHgfY+BJcPaaLQZyoBh6KGZDXZuswY/76bhRTh+4D4P0yFRLVHL0dzc6jhXkQeLH+R
	 uAF9wempA+nS14C3d0XUs+CycPxia6GVbbIgHUyK4d0IBAVeRzw1uPoK2V5skuHPUg
	 qk7VzC6KkKlIlduJKhY70oSsxd3IX9A1cyYeMQssUQBY3jCszpUlibooBg4fuG+wdu
	 VpjLhah7aR/mQ==
Date: Sat, 26 Dec 2026 12:44:19 +0100
From: Lorenzo Bianconi <lorenzo@kernel.org>
To: Yanghan Ye <yyh94306@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: airoha: ppe: track PPE flow slot ownership
Message-ID: <ay-ok7JlSrJDt7o1@lore-qca>
References: <20261225025725.103374-1-yyh94306@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="wNPIlCSDV7EUy1LX"
Content-Disposition: inline
In-Reply-To: <20261225025725.103374-1-yyh94306@gmail.com>

--wNPIlCSDV7EUy1LX
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> When a hardware PPE entry ages out and transitions out of BIND, a new L3
> flow or L2 subflow can reuse the same hardware slot while the previous
> software flow entry still caches that slot index in e->hash.
>=20
> This causes three bugs:
> 1. When the stale software entry is torn down,
>    airoha_ppe_foe_remove_flow() unconditionally invalidates e->hash and
>    clobbers the active flow that reused the slot.
> 2. In airoha_ppe_foe_flow_l2_entry_update(), a stale FLOW_TYPE_L2_SUBFLOW
>    (whose software e->data is zeroed and cannot be verified with
>    airoha_ppe_foe_compare_entry()) reads the replacement flow's BIND
>    state and fresh timestamp, keeping the dead subflow alive.
> 3. In airoha_ppe_flow_update_stats() (called from both
>    airoha_ppe_flow_offload_stats() and airoha_ppe_flow_offload_destroy()),
>    e->hash is read without ppe_lock and without verifying ownership (or
>    FLOW_TYPE_L4), so concurrent slot reassignment can attribute a
>    replacement flow's counters or read an invalidated sentinel.

I do not think this is the right way to fix the above problems. Can you ple=
ase
check/test the last three patches available in [0]? Please note I have not
tested the above changes. Thanks in advance.

Regards,
Lorenzo

[0] https://github.com/LorenzoBianconi/net-next/tree/b4/airoha-ppe-flow-fix=
es

>=20
> In addition, airoha_ppe_foe_commit_entry() mutates hwe before checking
> whether eth->npu is still present, and its callers ignore commit errors.
>=20
> Track the active software owner of each hardware PPE slot in
> ppe->foe_owner[] under ppe_lock:
> - Check eth->npu before mutating hwe for non-INVALID commits in
>   airoha_ppe_foe_commit_entry() (while still allowing INVALID teardown
>   writes when eth->npu is absent), and report whether hardware flow
>   stats were reset.
> - In airoha_ppe_foe_insert_entry(), check slot ownership and the
>   subflow's own hardware slot state before retiring a stale subflow
>   (clearing ppe->foe_owner[] before resetting e->hash so removal never
>   leaves a dangling owner pointer), preserve upstream oldest-match L4
>   rule selection and commit the selected entry once. When moving an L4
>   entry to a new hash, invalidate any still-BIND old slot first and
>   abort on failure so the old slot remains tracked for teardown.
> - Claim ownership whenever a hardware commit was actually issued (i.e.
>   err !=3D -ENODEV, including an SRAM ACK timeout whose write may still
>   complete late), detaching any displaced prior owner, starting
>   e->stats at zero when hardware counters were reset (avoiding lost
>   early packets or post-reset underflow) or snapshotting the current
>   counter baseline when they were not reset, and freeing a subflow
>   entry on -ENODEV.
> - Invalidate hardware state in airoha_ppe_foe_remove_flow() only when
>   the entry still owns ppe->foe_owner[e->hash] (always clearing the
>   pointer before the caller frees e).
> - Verify ownership under ppe_lock in airoha_ppe_foe_flow_l2_entry_update()
>   and airoha_ppe_foe_flow_entry_update(), collecting the final L4
>   counter delta for a matching tuple before detaching aged-out non-BIND
>   entries without overwriting e->data.ib1 with UNBIND.
>=20
> The slot-reuse race was spotted by code inspection while auditing
> Airoha AN7581 PPE offload lifetimes; compile-tested against net with
> aarch64 GCC 15.3.0 -Werror and hardware-verified on an Airoha AN7581
> board (Gemtek XR1710G, Linux 6.18.68) with 61 bidirectional IPv4 NAT
> flowtable-offloaded flows (122 hardware BND PPE entries, 39k+ packets
> sustained plus 60-flow churn) binding, updating, and tearing down
> cleanly to 0 entries without kernel warnings.
>=20
> Fixes: 00a7678310fe ("net: airoha: Introduce flowtable offload support")
> Fixes: cd53f622611f ("net: airoha: Add L2 hw acceleration support")
> Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
> ---
>  drivers/net/ethernet/airoha/airoha_eth.h |   1 +
>  drivers/net/ethernet/airoha/airoha_ppe.c | 211 ++++++++++++++++++-----
>  2 files changed, 166 insertions(+), 46 deletions(-)
>=20
> diff --git a/drivers/net/ethernet/airoha/airoha_eth.h b/drivers/net/ether=
net/airoha/airoha_eth.h
> index d270729..5699b4d 100644
> --- a/drivers/net/ethernet/airoha/airoha_eth.h
> +++ b/drivers/net/ethernet/airoha/airoha_eth.h
> @@ -637,6 +637,7 @@ struct airoha_ppe {
> =20
>  	struct rhashtable l2_flows;
> =20
> +	struct airoha_flow_table_entry **foe_owner;
>  	struct hlist_head *foe_flow;
>  	u16 *foe_check_time;
> =20
> diff --git a/drivers/net/ethernet/airoha/airoha_ppe.c b/drivers/net/ether=
net/airoha/airoha_ppe.c
> index e1f7a90..ee1550a 100644
> --- a/drivers/net/ethernet/airoha/airoha_ppe.c
> +++ b/drivers/net/ethernet/airoha/airoha_ppe.c
> @@ -630,7 +630,7 @@ static void airoha_ppe_foe_flow_stats_reset(struct ai=
roha_ppe *ppe,
>  		airoha_ppe_foe_flow_stat_entry_reset(ppe, npu, i);
>  }
> =20
> -static void airoha_ppe_foe_flow_stats_update(struct airoha_ppe *ppe,
> +static bool airoha_ppe_foe_flow_stats_update(struct airoha_ppe *ppe,
>  					     struct airoha_npu *npu,
>  					     struct airoha_foe_entry *hwe,
>  					     u32 hash)
> @@ -642,13 +642,13 @@ static void airoha_ppe_foe_flow_stats_update(struct=
 airoha_ppe *ppe,
> =20
>  	ppe_num_stats_entries =3D airoha_ppe_get_total_num_stats_entries(ppe);
>  	if (ppe_num_stats_entries < 0)
> -		return;
> +		return false;
> =20
>  	if (airoha_ppe_foe_get_flow_stats_index(ppe, hash, &index))
> -		return;
> +		return false;
> =20
>  	if (index >=3D ppe_num_stats_entries)
> -		return;
> +		return false;
> =20
>  	if (type =3D=3D PPE_PKT_TYPE_BRIDGE) {
>  		data =3D &hwe->bridge.data;
> @@ -666,7 +666,7 @@ static void airoha_ppe_foe_flow_stats_update(struct a=
iroha_ppe *ppe,
> =20
>  	pse_port =3D FIELD_GET(AIROHA_FOE_IB2_PSE_PORT, *ib2);
>  	if (pse_port =3D=3D FE_PSE_PORT_CDM4)
> -		return;
> +		return false;
> =20
>  	airoha_ppe_foe_flow_stat_entry_reset(ppe, npu, index);
> =20
> @@ -683,6 +683,8 @@ static void airoha_ppe_foe_flow_stats_update(struct a=
iroha_ppe *ppe,
>  		  AIROHA_FOE_IB2_PSE_QOS);
>  	*ib2 |=3D FIELD_PREP(AIROHA_FOE_IB2_PSE_PORT, 6) |
>  		FIELD_PREP(AIROHA_FOE_IB2_NBQ, nbq);
> +
> +	return true;
>  }
> =20
>  static struct airoha_foe_entry *
> @@ -769,32 +771,39 @@ static int airoha_ppe_foe_commit_sram_entry(struct =
airoha_ppe *ppe, u32 hash)
> =20
>  static int airoha_ppe_foe_commit_entry(struct airoha_ppe *ppe,
>  				       struct airoha_foe_entry *e,
> -				       u32 hash, bool rx_wlan)
> +				       u32 hash, bool rx_wlan,
> +				       bool *stats_reset)
>  {
>  	u32 sram_num_entries =3D airoha_ppe_get_total_sram_num_entries(ppe);
>  	struct airoha_foe_entry *hwe =3D ppe->foe + hash * sizeof(*hwe);
>  	u32 ts =3D airoha_ppe_get_timestamp(ppe);
>  	struct airoha_eth *eth =3D ppe->eth;
>  	struct airoha_npu *npu;
> +	bool invalid =3D FIELD_GET(AIROHA_FOE_IB1_BIND_STATE, e->ib1) =3D=3D
> +		       AIROHA_FOE_STATE_INVALID;
> +	bool reset =3D false;
>  	int err =3D 0;
> =20
> -	memcpy(&hwe->d, &e->d, sizeof(*hwe) - sizeof(hwe->ib1));
> -	wmb();
> -
> -	e->ib1 &=3D ~AIROHA_FOE_IB1_BIND_TIMESTAMP;
> -	e->ib1 |=3D FIELD_PREP(AIROHA_FOE_IB1_BIND_TIMESTAMP, ts);
> -	hwe->ib1 =3D e->ib1;
> -
>  	rcu_read_lock();
> =20
>  	npu =3D rcu_dereference(eth->npu);
> -	if (!npu) {
> +	if (!npu && !invalid) {
>  		err =3D -ENODEV;
>  		goto unlock;
>  	}
> =20
> -	if (!rx_wlan)
> -		airoha_ppe_foe_flow_stats_update(ppe, npu, hwe, hash);
> +	memcpy(&hwe->d, &e->d, sizeof(*hwe) - sizeof(hwe->ib1));
> +	/* Ensure entry payload is visible before publishing ib1. */
> +	wmb();
> +
> +	e->ib1 &=3D ~AIROHA_FOE_IB1_BIND_TIMESTAMP;
> +	e->ib1 |=3D FIELD_PREP(AIROHA_FOE_IB1_BIND_TIMESTAMP, ts);
> +	hwe->ib1 =3D e->ib1;
> +
> +	if (npu && !rx_wlan)
> +		reset =3D airoha_ppe_foe_flow_stats_update(ppe, npu, hwe, hash);
> +	if (stats_reset)
> +		*stats_reset =3D reset;
> =20
>  	if (hash < sram_num_entries)
>  		err =3D airoha_ppe_foe_commit_sram_entry(ppe, hash);
> @@ -804,6 +813,61 @@ unlock:
>  	return err;
>  }
> =20
> +static int airoha_ppe_foe_invalidate_old_slot(struct airoha_ppe *ppe,
> +					      struct airoha_flow_table_entry *e,
> +					      u32 new_hash)
> +{
> +	struct airoha_foe_entry *old_hwe;
> +
> +	lockdep_assert_held(&ppe_lock);
> +
> +	if (e->hash =3D=3D 0xffff || e->hash =3D=3D new_hash ||
> +	    ppe->foe_owner[e->hash] !=3D e)
> +		return 0;
> +
> +	old_hwe =3D airoha_ppe_foe_get_entry_locked(ppe, e->hash);
> +	if (!old_hwe)
> +		return -EIO;
> +
> +	if (FIELD_GET(AIROHA_FOE_IB1_BIND_STATE, old_hwe->ib1) =3D=3D
> +	    AIROHA_FOE_STATE_BIND) {
> +		struct airoha_foe_entry invalid =3D *old_hwe;
> +		int err;
> +
> +		invalid.ib1 &=3D ~AIROHA_FOE_IB1_BIND_STATE;
> +		invalid.ib1 |=3D FIELD_PREP(AIROHA_FOE_IB1_BIND_STATE,
> +					  AIROHA_FOE_STATE_INVALID);
> +		err =3D airoha_ppe_foe_commit_entry(ppe, &invalid, e->hash,
> +						  true, NULL);
> +		if (err)
> +			return err;
> +	}
> +
> +	ppe->foe_owner[e->hash] =3D NULL;
> +	e->hash =3D 0xffff;
> +
> +	return 0;
> +}
> +
> +static void airoha_ppe_foe_set_owner(struct airoha_ppe *ppe,
> +				     struct airoha_flow_table_entry *e,
> +				     u32 hash, bool stats_reset)
> +{
> +	struct airoha_flow_table_entry *prev;
> +
> +	lockdep_assert_held(&ppe_lock);
> +
> +	prev =3D ppe->foe_owner[hash];
> +	if (prev && prev !=3D e)
> +		prev->hash =3D 0xffff;
> +
> +	ppe->foe_owner[hash] =3D e;
> +	e->hash =3D hash;
> +	memset(&e->stats, 0, sizeof(e->stats));
> +	if (e->type =3D=3D FLOW_TYPE_L4 && !stats_reset)
> +		airoha_ppe_foe_entry_get_stats(ppe, hash, &e->stats);
> +}
> +
>  static void airoha_ppe_foe_remove_flow(struct airoha_ppe *ppe,
>  				       struct airoha_flow_table_entry *e)
>  {
> @@ -811,10 +875,15 @@ static void airoha_ppe_foe_remove_flow(struct airoh=
a_ppe *ppe,
> =20
>  	hlist_del_init(&e->list);
>  	if (e->hash !=3D 0xffff) {
> -		e->data.ib1 &=3D ~AIROHA_FOE_IB1_BIND_STATE;
> -		e->data.ib1 |=3D FIELD_PREP(AIROHA_FOE_IB1_BIND_STATE,
> -					  AIROHA_FOE_STATE_INVALID);
> -		airoha_ppe_foe_commit_entry(ppe, &e->data, e->hash, false);
> +		if (ppe->foe_owner[e->hash] =3D=3D e) {
> +			e->data.ib1 &=3D ~AIROHA_FOE_IB1_BIND_STATE;
> +			e->data.ib1 |=3D FIELD_PREP(AIROHA_FOE_IB1_BIND_STATE,
> +						  AIROHA_FOE_STATE_INVALID);
> +			airoha_ppe_foe_commit_entry(ppe, &e->data, e->hash,
> +						    false, NULL);
> +			/* Always detach owner before the caller frees e. */
> +			ppe->foe_owner[e->hash] =3D NULL;
> +		}
>  		e->hash =3D 0xffff;
>  	}
>  	if (e->type =3D=3D FLOW_TYPE_L2_SUBFLOW) {
> @@ -858,7 +927,8 @@ airoha_ppe_foe_commit_subflow_entry(struct airoha_ppe=
 *ppe,
>  	u32 mask =3D AIROHA_FOE_IB1_BIND_PACKET_TYPE | AIROHA_FOE_IB1_BIND_UDP;
>  	struct airoha_foe_entry *hwe_p, hwe;
>  	struct airoha_flow_table_entry *f;
> -	int type;
> +	bool stats_reset;
> +	int type, err;
> =20
>  	hwe_p =3D airoha_ppe_foe_get_entry_locked(ppe, hash);
>  	if (!hwe_p)
> @@ -868,10 +938,6 @@ airoha_ppe_foe_commit_subflow_entry(struct airoha_pp=
e *ppe,
>  	if (!f)
>  		return -ENOMEM;
> =20
> -	hlist_add_head(&f->l2_subflow_node, &e->l2_flows);
> -	f->type =3D FLOW_TYPE_L2_SUBFLOW;
> -	f->hash =3D hash;
> -
>  	memcpy(&hwe, hwe_p, sizeof(*hwe_p));
>  	hwe.ib1 =3D (hwe.ib1 & mask) | (e->data.ib1 & ~mask);
> =20
> @@ -894,19 +960,28 @@ airoha_ppe_foe_commit_subflow_entry(struct airoha_p=
pe *ppe,
>  	}
> =20
>  	hwe.bridge.data =3D e->data.bridge.data;
> -	airoha_ppe_foe_commit_entry(ppe, &hwe, hash, rx_wlan);
> +	err =3D airoha_ppe_foe_commit_entry(ppe, &hwe, hash, rx_wlan,
> +					  &stats_reset);
> +	if (err =3D=3D -ENODEV) {
> +		kfree(f);
> +		return err;
> +	}
> =20
> -	return 0;
> +	hlist_add_head(&f->l2_subflow_node, &e->l2_flows);
> +	f->type =3D FLOW_TYPE_L2_SUBFLOW;
> +	f->hash =3D 0xffff;
> +	airoha_ppe_foe_set_owner(ppe, f, hash, stats_reset);
> +
> +	return err;
>  }
> =20
>  static void airoha_ppe_foe_insert_entry(struct airoha_ppe *ppe,
>  					struct sk_buff *skb,
>  					u32 hash, bool rx_wlan)
>  {
> -	struct airoha_flow_table_entry *e;
> +	struct airoha_flow_table_entry *e, *target =3D NULL;
>  	struct airoha_foe_bridge br =3D {};
>  	struct airoha_foe_entry *hwe;
> -	bool commit_done =3D false;
>  	struct hlist_node *n;
>  	u32 index, state;
> =20
> @@ -923,8 +998,21 @@ static void airoha_ppe_foe_insert_entry(struct airoh=
a_ppe *ppe,
>  	index =3D airoha_ppe_foe_get_entry_hash(ppe, hwe);
>  	hlist_for_each_entry_safe(e, n, &ppe->foe_flow[index], list) {
>  		if (e->type =3D=3D FLOW_TYPE_L2_SUBFLOW) {
> -			state =3D FIELD_GET(AIROHA_FOE_IB1_BIND_STATE, hwe->ib1);
> +			struct airoha_foe_entry *sub_hwe;
> +
> +			if (e->hash =3D=3D 0xffff ||
> +			    ppe->foe_owner[e->hash] !=3D e) {
> +				airoha_ppe_foe_remove_flow(ppe, e);
> +				continue;
> +			}
> +			sub_hwe =3D airoha_ppe_foe_get_entry_locked(ppe, e->hash);
> +			if (!sub_hwe)
> +				continue;
> +
> +			state =3D FIELD_GET(AIROHA_FOE_IB1_BIND_STATE,
> +					  READ_ONCE(sub_hwe->ib1));
>  			if (state !=3D AIROHA_FOE_STATE_BIND) {
> +				ppe->foe_owner[e->hash] =3D NULL;
>  				e->hash =3D 0xffff;
>  				airoha_ppe_foe_remove_flow(ppe, e);
>  			}
> @@ -934,13 +1022,19 @@ static void airoha_ppe_foe_insert_entry(struct air=
oha_ppe *ppe,
>  		if (!airoha_ppe_foe_compare_entry(e, hwe))
>  			continue;
> =20
> -		airoha_ppe_foe_commit_entry(ppe, &e->data, hash, rx_wlan);
> -		commit_done =3D true;
> -		e->hash =3D hash;
> +		target =3D e;
>  	}
> =20
> -	if (commit_done)
> +	if (target) {
> +		bool stats_reset;
> +
> +		if (!airoha_ppe_foe_invalidate_old_slot(ppe, target, hash) &&
> +		    airoha_ppe_foe_commit_entry(ppe, &target->data, hash,
> +						rx_wlan, &stats_reset) !=3D -ENODEV)
> +			airoha_ppe_foe_set_owner(ppe, target, hash,
> +						 stats_reset);
>  		goto unlock;
> +	}
> =20
>  	airoha_ppe_foe_set_bridge_addrs(&br, eth_hdr(skb));
>  	e =3D rhashtable_lookup_fast(&ppe->l2_flows, &br,
> @@ -1025,6 +1119,12 @@ airoha_ppe_foe_flow_l2_entry_update(struct airoha_=
ppe *ppe,
>  		u32 ib1, state;
>  		int idle;
> =20
> +		if (iter->hash =3D=3D 0xffff ||
> +		    ppe->foe_owner[iter->hash] !=3D iter) {
> +			airoha_ppe_foe_remove_flow(ppe, iter);
> +			continue;
> +		}
> +
>  		hwe =3D airoha_ppe_foe_get_entry_locked(ppe, iter->hash);
>  		if (!hwe)
>  			continue;
> @@ -1032,6 +1132,7 @@ airoha_ppe_foe_flow_l2_entry_update(struct airoha_p=
pe *ppe,
>  		ib1 =3D READ_ONCE(hwe->ib1);
>  		state =3D FIELD_GET(AIROHA_FOE_IB1_BIND_STATE, ib1);
>  		if (state !=3D AIROHA_FOE_STATE_BIND) {
> +			ppe->foe_owner[iter->hash] =3D NULL;
>  			iter->hash =3D 0xffff;
>  			airoha_ppe_foe_remove_flow(ppe, iter);
>  			continue;
> @@ -1048,9 +1149,11 @@ airoha_ppe_foe_flow_l2_entry_update(struct airoha_=
ppe *ppe,
>  }
> =20
>  static void airoha_ppe_foe_flow_entry_update(struct airoha_ppe *ppe,
> -					     struct airoha_flow_table_entry *e)
> +					     struct airoha_flow_table_entry *e,
> +					     struct flow_cls_offload *f)
>  {
>  	struct airoha_foe_entry *hwe_p, hwe =3D {};
> +	struct airoha_foe_stats64 stats =3D {};
> =20
>  	spin_lock_bh(&ppe_lock);
> =20
> @@ -1062,12 +1165,30 @@ static void airoha_ppe_foe_flow_entry_update(stru=
ct airoha_ppe *ppe,
>  	if (e->hash =3D=3D 0xffff)
>  		goto unlock;
> =20
> +	if (ppe->foe_owner[e->hash] !=3D e) {
> +		e->hash =3D 0xffff;
> +		goto unlock;
> +	}
> +
>  	hwe_p =3D airoha_ppe_foe_get_entry_locked(ppe, e->hash);
>  	if (!hwe_p)
>  		goto unlock;
> =20
>  	memcpy(&hwe, hwe_p, sizeof(*hwe_p));
>  	if (!airoha_ppe_foe_compare_entry(e, &hwe)) {
> +		ppe->foe_owner[e->hash] =3D NULL;
> +		e->hash =3D 0xffff;
> +		goto unlock;
> +	}
> +
> +	airoha_ppe_foe_entry_get_stats(ppe, e->hash, &stats);
> +	f->stats.pkts +=3D (stats.packets - e->stats.packets);
> +	f->stats.bytes +=3D (stats.bytes - e->stats.bytes);
> +	e->stats =3D stats;
> +
> +	if (FIELD_GET(AIROHA_FOE_IB1_BIND_STATE, hwe.ib1) !=3D
> +	    AIROHA_FOE_STATE_BIND) {
> +		ppe->foe_owner[e->hash] =3D NULL;
>  		e->hash =3D 0xffff;
>  		goto unlock;
>  	}
> @@ -1078,9 +1199,10 @@ unlock:
>  }
> =20
>  static int airoha_ppe_entry_idle_time(struct airoha_ppe *ppe,
> -				      struct airoha_flow_table_entry *e)
> +				      struct airoha_flow_table_entry *e,
> +				      struct flow_cls_offload *f)
>  {
> -	airoha_ppe_foe_flow_entry_update(ppe, e);
> +	airoha_ppe_foe_flow_entry_update(ppe, e, f);
> =20
>  	return airoha_ppe_get_entry_idle_time(ppe, e->data.ib1);
>  }
> @@ -1289,17 +1411,9 @@ static void airoha_ppe_flow_update_stats(struct ai=
roha_eth *eth,
>  					 struct flow_cls_offload *f,
>  					 struct airoha_flow_table_entry *e)
>  {
> -	u32 idle =3D airoha_ppe_entry_idle_time(eth->ppe, e);
> +	u32 idle =3D airoha_ppe_entry_idle_time(eth->ppe, e, f);
> =20
>  	f->stats.lastused =3D jiffies - idle * HZ;
> -	if (e->hash !=3D 0xffff) {
> -		struct airoha_foe_stats64 stats =3D {};
> -
> -		airoha_ppe_foe_entry_get_stats(eth->ppe, e->hash, &stats);
> -		f->stats.pkts +=3D (stats.packets - e->stats.packets);
> -		f->stats.bytes +=3D (stats.bytes - e->stats.bytes);
> -		e->stats =3D stats;
> -	}
>  }
> =20
>  static int airoha_ppe_flow_offload_destroy(struct airoha_eth *eth,
> @@ -1625,6 +1739,11 @@ int airoha_ppe_init(struct airoha_eth *eth)
>  	if (!ppe->foe)
>  		return -ENOMEM;
> =20
> +	ppe->foe_owner =3D devm_kcalloc(eth->dev, ppe_num_entries,
> +				      sizeof(*ppe->foe_owner), GFP_KERNEL);
> +	if (!ppe->foe_owner)
> +		return -ENOMEM;
> +
>  	ppe->foe_flow =3D devm_kzalloc(eth->dev,
>  				     ppe_num_entries * sizeof(*ppe->foe_flow),
>  				     GFP_KERNEL);
> --=20
> 2.43.0
>=20

--wNPIlCSDV7EUy1LX
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCay+okwAKCRA6cBh0uS2t
rMCLAQCE0rSGsjH7P8nmycOGQIdg02SVUj8ksnWae2B2UzJ87wD9E8UC5Xa9xh+z
BrsVoBinfNaW1yIi1XjueFzrIxtySwA=
=6kSK
-----END PGP SIGNATURE-----

--wNPIlCSDV7EUy1LX--
