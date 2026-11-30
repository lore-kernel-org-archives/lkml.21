Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053458;
	b=iJMPgSSxFKiSRWUNVoHa/GZh4h1NP/mlKXEgBDvhk8oe/DnwuncsGfbilIEJjEH2Amk5
	 nohSzS47Nkuci7RgJtbYuEinj6uNsQGmJlc3wCVSTsTS/8bU/S+4hp4BqnnWeHqr3yJWe
	 uWcDGHgv8ExM3oVkl3qwb3QgnnD3exf4URzX+B3zOtVjE/+SqRMJ6atVj73rnomsIrwpi
	 CG1scaEdT1kn5rMj8G39mJ/ov0AJQghWQV/S1aLriuDyLqCL/Hhp6HGwsd0gneKBROQk3
	 T2HJOpNVzn38re5vzf6OrknbDp9Rx+anQczcBnwW6Ywwfwsx7hzQktk7pONNxuYdE7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053458;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=Dv3be/4NgED4naxTyyTH3RypPVGRPLP2t+LPY3kaGp8=;
	b=akmPWMytQjuEW8Uj/X06tSj03CoiNtBSdYZ7qCK2T0EMt6+MRrI+vGeWK7rMyKWezljn
	 GeyZwyaVtrJHcEmj47t2sb0sR3O58mDLcKEkJNyrJN/G/BCl0ZuXLdlnh+0F+Erw1KF0v
	 TW3KuocsVrLU11rvoov3C+qdUiBQjYmqa+StwdWvPdoEzsKYMZgmcYqW5bAcG4LFsE7W9
	 C7AsRIMVELZ7zaroUf+c1b3eRlz/5lNt4bw0qOSWp/7nib1kuuT+rCARoLQqWfXAJd9EL
	 3kOTCA48fymk681Pq/yN/VHBgJdyMAJyzFdJOLEsxWaxycRt/lSY4renyhrKEOOf32w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYhbc0Sf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C6C606A31C;
	Mon, 30 Nov 2026 15:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LYhbc0Sf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E7131F000C1;
	Mon, 30 Nov 2026 15:44:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796053457;
	bh=Dv3be/4NgED4naxTyyTH3RypPVGRPLP2t+LPY3kaGp8=;
	h=Date:From:To:Cc:Subject;
	b=LYhbc0SfBgg6O0E1uTXAc+TF9af0+N7tCjcED7dQgP908l1Jq7P3BKHfS4l6YYOLk
	 QJM4EPci/hR97fAdnw1Y1GzRWK31L9rlQwfOfsWVX6JSCo2V93i171lI5Xz14BJs0J
	 pziA16D2XEehfOQLwO/ItSy7xb4p1jLK9Oqj+svNZyOlEw9ThfF3r61+F+nxdKVdQ8
	 obDl/vk368AqxmCzItd3bP3RY3UjZ3mEkkhKFczPZI9hqrwSg8AYneINDFk4oOd9ng
	 xMb1Ec4Ibd9e5QDBq4MbQ9xiPRUC70O9+7VUEPzut/9Jdog43nA8MZMtV5CRrlKxr/
	 f1e0x4Lk6icoA==
Date: Mon, 30 Nov 2026 15:44:12 +0000
From: Mark Brown <broonie@kernel.org>
To: David Miller <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Networking <netdev@vger.kernel.org>
Cc: Arun Kumar Prakash <ArunKumar.Prakash@amd.com>,
	Jason Gunthorpe <jgg@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
	Leon Romanovsky <leonro@nvidia.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	"Nikhil P. Rao" <nikhil.rao@amd.com>,
	Willem de Bruijn <willemb@google.com>
Subject: linux-next: manual merge of the net-next tree with the rdma tree
Message-ID: <aw2ZzMlBrkJvRd-G@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="8FRdsjQjDIwAlcTT"
Content-Disposition: inline


--8FRdsjQjDIwAlcTT
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the net-next tree got a conflict in:

  drivers/infiniband/hw/ionic/ionic_admin.c

between commit:

  f3085f053e5e6 ("RDMA/ionic: Wait the device command timeout for admin que=
ue commands")

=66rom the rdma tree and commit:

  54b7ae13fea95 ("RDMA/ionic: Use the ionic command timeout for the admin q=
ueue")

=66rom the net-next tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined drivers/infiniband/hw/ionic/ionic_admin.c
index 859893568538b,b463ad8b4e804..0000000000000
--- a/drivers/infiniband/hw/ionic/ionic_admin.c
+++ b/drivers/infiniband/hw/ionic/ionic_admin.c
@@@ -18,8 -18,6 +18,6 @@@
  #define IONIC_ADMIN_BUSY_RETRY_COUNT	2000
  #define IONIC_ADMIN_BUSY_RETRY_MS	1
 =20
- /* admin queue will be considered failed if a command takes longer */
- #define IONIC_ADMIN_TIMEOUT	(HZ * 5)
  #define IONIC_ADMIN_WARN	(HZ / 8)
 =20
  /* will poll for admin cq to tolerate and report from missed event */
@@@ -28,6 -26,11 +26,11 @@@
  /* work queue for polling the event queue and admin cq */
  struct workqueue_struct *ionic_evt_workq;
 =20
+ static unsigned long ionic_admin_timeout(struct ionic_ibdev *dev)
+ {
+ 	return HZ * ionic_cmd_timeout(dev->lif_cfg.lif);
+ }
+=20
  static void ionic_admin_timedout(struct ionic_aq *aq)
  {
  	struct ionic_ibdev *dev =3D aq->dev;
@@@ -294,7 -297,7 +297,7 @@@ static void ionic_admin_dwork(struct wo
  		}
 =20
  		if (time_is_after_eq_jiffies(aq->stamp +
- 					     IONIC_ADMIN_TIMEOUT)) {
+ 					     ionic_admin_timeout(dev))) {
  			/* Timeout threshold not met */
  			ibdev_dbg(&dev->ibdev, "no progress after %ums\n",
  				  (u32)jiffies_to_msecs(jiffies - aq->stamp));

--8FRdsjQjDIwAlcTT
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsNmcwACgkQJNaLcl1U
h9CMggf+Iicg4EfqQV3ldgEKLox99L9zdCAPbkXvX0gAvoAP+7J0SP8iJvhSq0k1
1SqM49nVdrD0JQLOFSFeC+vXFQfFksyUZAsM2RnYVWJ1oEuJhG43z45beJZwuL79
aqiaC+ZPdBWa56/5fDSKQE0HY5ONeIx7U4McefSUljbUG+8+jL9pK/bbHpRjiWfv
VY6i30eXQ33tLI9Vz1M+8iu4AbMMLL5plBAJvlFk1HCYdCxwmC4btTnLfC7s2KFg
dw5yM0ITrgiWrB7cy4mO9nTD/YLwaRM4nN4r93+9omjSlOFrZ4LTux0KMjaFMZ78
AliXj8iKNdJ8VHw045oDGtlJjpQFMA==
=J24z
-----END PGP SIGNATURE-----

--8FRdsjQjDIwAlcTT--
