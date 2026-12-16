Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425536;
	b=tP8gZCuS2sfs0qw0JbuQhI2egSqul08SF0vOFkE35rzGxYPdv+Mk26E4RXGY8TQYqeuo
	 PK461G6SBzI6gGVHEc/pbQUzsNGiVQFfKcFn0cSzocblZDrUfEOesLJAiIXNwxFemrkf0
	 QC/dOR/kpuQ4qj570kRWztaunoL7t+te5sUhh2g+67UllBL+q6OSNjaRhOmdgGNRUsmua
	 eIJtuOmTJU3FezOP6MjZ5FoFqHPNr6APb50q5J7IB+gTV0TPexgFfuNcl5F9AOSZbuFHb
	 EG+lS8HIPKV4vc7QK4LfOZwsGoCpxeojCCij6zGYfJLFAGKNO2V4BVEqHcox/tPObrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425536;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=Nzp9WlhuKOGfZMF/CyyV9om8nQ8tKLaPLgxVgzH/iFo=;
	b=z6C2MBOeHlR/at9pZQYxmYdbxIULBibgSVxTaCX5lA7IWTYqTD60dRCoOVFtFPfREXb1
	 i65Lq0q1nIiz2ADPmHzrDB9IoR8Kf/SoSWx8wenvItPy9wQ25l+ui7JlAiwwq4SiHYe7Z
	 Q2PHOg4aNlD7rMAJV7VvrQqLoZrD+rGojBAETJNME4WtCilIZWhbll9H04nOJVy374JIo
	 whTJFSr9asyx0EtzMRZoJQvWvUTN9kTG9DnKb1yXVKaL4DHQ5Ak2IPEm7OSs4Ll7WgTk4
	 7nLIL7GiOKnmQsEsGhGgO5LojCBmJzFxs0oapHw0UIQdMs9B6bjVcrP51vf+/oWkHqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PeKaZJXJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E91B606A320;
	Wed, 16 Dec 2026 12:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PeKaZJXJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 927DB1F01562;
	Wed, 16 Dec 2026 12:52:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425536;
	bh=Nzp9WlhuKOGfZMF/CyyV9om8nQ8tKLaPLgxVgzH/iFo=;
	h=Date:From:To:Cc:Subject;
	b=PeKaZJXJ53tXCSWlf5tlcF0bzHV8tytB+/io5hG78LiflKEvivPyMIYOdVZQbauOp
	 Oga6tAJPxlW6xBX+jKc1sq/JfRssz5ODZ5UPwt/J9BuIIqi4TuVG205pHUezct/jcQ
	 pClsDe/Bdy8Z1spCxn1CVMjDi1FuRwOeQb+4h+6TfognX6UQyhTehZj0uh6Esz/3sV
	 rDGOxiPvDiM4LJN4jfaceYeFasVF+DzvuKQgxKGqq4kD39duyY4Z2IhlaZDWvw1bll
	 v1rYzv3Jk1LauBO0Lxxx/2vea6HB46YYBIJp4P5pTauuLUg25rS0QoR44Dgc731ehE
	 4y4g2bBlGmvqA==
Date: Wed, 16 Dec 2026 12:52:12 +0000
From: Mark Brown <broonie@kernel.org>
To: David Miller <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Networking <netdev@vger.kernel.org>
Cc: Florent Carli <fcarli@gmail.com>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Willem de Bruijn <willemb@google.com>
Subject: linux-next: manual merge of the net-next tree with the net tree
Message-ID: <ayKJfLSI5LHUIodS@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="6aJP+SGatJOUm0Jh"
Content-Disposition: inline


--6aJP+SGatJOUm0Jh
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the net-next tree got a conflict in:

  drivers/net/veth.c

between commit:

  d8dc2869c0cbd ("veth: order rx_notify_masked store in the veth_poll() re-=
arm path")

=66rom the net tree and commit:

  ff60ff141a3cb ("veth: disable preemption between the NAPI mark and its wa=
ke-up")

=66rom the net-next tree.  This one is a bit tricky, it'd be good to
double check and needs highlighting to Linus if it's not resolved before
sending to him.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc drivers/net/veth.c
index add764c9127dd,601019ea1e824..0000000000000
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@@ -299,33 -304,37 +304,46 @@@ static void veth_ptr_free(void *ptr
  		kfree_skb(ptr);
  }
 =20
 -static void __veth_xdp_flush(struct veth_rq *rq)
 +static void veth_napi_schedule(struct veth_rq *rq)
  {
- 	if (!napi_schedule_prep(&rq->xdp_napi))
- 		return;
-=20
- 	WRITE_ONCE(rq->rx_notify_masked, true);
- 	/* Order rx_notify_masked before NAPI_STATE_SCHED_THREADED.
- 	 * Pairs with try_cmpxchg() in napi_complete_done().
 -	/* Write ptr_ring before reading rx_notify_masked */
 -	smp_mb();
+ 	/* Once napi_schedule_prep() has marked the NAPI, the other producers
+ 	 * leave the wake-up to this caller. On PREEMPT_RT the callers are
+ 	 * preemptible: with threaded NAPI, a preemption here would hold the
+ 	 * wake-up back for all of them.
  	 */
- 	smp_wmb();
- 	__napi_schedule(&rq->xdp_napi);
+ 	preempt_disable_nested();
 -	if (!READ_ONCE(rq->rx_notify_masked) &&
 -	    napi_schedule_prep(&rq->xdp_napi)) {
++	if (napi_schedule_prep(&rq->xdp_napi)) {
+ 		WRITE_ONCE(rq->rx_notify_masked, true);
++		/* Order rx_notify_masked before NAPI_STATE_SCHED_THREADED.
++		 * Pairs with try_cmpxchg() in napi_complete_done().
++		 */
++		smp_wmb();
+ 		__napi_schedule(&rq->xdp_napi);
+ 	}
+ 	preempt_enable_nested();
  }
 =20
 +static void __veth_xdp_flush(struct veth_rq *rq)
 +{
 +	/* Write ptr_ring before reading rx_notify_masked */
 +	smp_mb();
 +	if (!READ_ONCE(rq->rx_notify_masked))
 +		veth_napi_schedule(rq);
 +}
 +
  static int veth_xdp_rx(struct veth_rq *rq, struct sk_buff *skb)
  {
- 	if (unlikely(ptr_ring_produce(&rq->xdp_ring, skb)))
- 		return NETDEV_TX_BUSY; /* signal qdisc layer */
+ 	struct ptr_ring *ring =3D &rq->xdp_ring;
+ 	int ret =3D NET_RX_SUCCESS; /* same as NETDEV_TX_OK */
 =20
- 	return NET_RX_SUCCESS; /* same as NETDEV_TX_OK */
+ 	spin_lock(&ring->producer_lock);
+ 	if (__ptr_ring_produce(ring, skb))
+ 		ret =3D NETDEV_TX_BUSY; /* signal qdisc layer */
+ 	else if (__ptr_ring_check_produce(ring) =3D=3D -ENOSPC)
+ 		ret =3D VETH_RING_FULL;
+ 	spin_unlock(&ring->producer_lock);
+=20
+ 	return ret;
  }
 =20
  static int veth_forward_skb(struct net_device *dev, struct sk_buff *skb,
@@@ -1009,13 -1038,21 +1047,17 @@@ static int veth_poll(struct napi_struc
  	if (done < budget && napi_complete_done(napi, done)) {
  		/* Write rx_notify_masked before reading ptr_ring */
  		smp_store_mb(rq->rx_notify_masked, false);
 -		if (unlikely(!__ptr_ring_empty(&rq->xdp_ring))) {
 -			if (napi_schedule_prep(&rq->xdp_napi)) {
 -				WRITE_ONCE(rq->rx_notify_masked, true);
 -				__napi_schedule(&rq->xdp_napi);
 -			}
 -		}
 +		if (unlikely(!__ptr_ring_empty(&rq->xdp_ring)))
 +			veth_napi_schedule(rq);
  	}
 =20
- 	/* Release backpressure per NAPI poll */
+ 	/* Release backpressure before NAPI may go idle, and after every poll
+ 	 * that veth_xdp_rcv() cannot wake in the middle of
+ 	 */
  	smp_rmb(); /* Paired with netif_tx_stop_queue set_bit */
- 	if (peer_txq && netif_tx_queue_stopped(peer_txq)) {
+ 	if (peer_txq && netif_tx_queue_stopped(peer_txq) &&
+ 	    (budget <=3D PTR_RING_BATCH || done < budget ||
+ 	     __ptr_ring_empty(&rq->xdp_ring))) {
  		txq_trans_cond_update(peer_txq);
  		netif_tx_wake_queue(peer_txq);
  	}

--6aJP+SGatJOUm0Jh
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsiiXsACgkQJNaLcl1U
h9CyBgf+JkNHYqIKg9fyS/iFpytUQ8zSP+hp0cJfo1J1L7T1S3PpALTC6wCtWBYY
8FeDNu+UKz4LDuazkmCR9SLqe2Us6sOGgP07Gveb9MYgfnpL40shRCzOBwj6Cij9
mYPkosdTfNb5UNq7Nerq1Nrd9jY78Ja6ZS7Ag1SQJxYRuXDx6BQMp8W5xYc5gjzt
BF0nF0RHXdogmd9SQCTXyn/HzFohK0uXVlHRxi49qojnmecjiwl8DO+ZOAfHCsu9
CRLHg+bKDsb4zJGCPpwpoZAlKE31ZZSh+r3N+Jb87NfyQP8Zh1esEzANqC0qJc5M
mGFt1BKmmasvJ7s/Zocx3DrRcGMMTQ==
=v19V
-----END PGP SIGNATURE-----

--6aJP+SGatJOUm0Jh--
