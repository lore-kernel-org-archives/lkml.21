Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655090;
	b=waxGOWAjWsVjXJuM+7c+V7DV+14MsrP5tdOu7ZSYtc50qQFRaI1gQpW+phctnnUbJKzm
	 6IqUFEIIl7KPcFly8f7zIDtVcO8F8yJHw2x2gsTJ9ubBLmPV3HoToe5tc6uE+N8y6PMVr
	 SrAg0aYhGAPNswKumaHjV269SYsrKG645O3g9sf7oWr6e+N4R6pmL/s8ABuvMy0Ygakpx
	 NR6+SPA2Yfm5u/NEfRYkHvgiuuKfO+5gPwg9xfnYeds5vEsuGvWEQoqS6IuRj05w8dIP4
	 9NsqTCw2OKzgjpE4SqDSiDVzHoc70Eg+4X9IFFujOX+SmYAwzGiK9uUDUJJlbDTbrqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655090;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=bOZF8lTFl+xwBdok0qn/hCaewSxGFDcOFBtxKwQCXxA=;
	b=HnR+vyEkbxiCd2plx5if2zKyKBiLrg7eWDBlwi/EFNnWNxIxvXQwBsX7Qs9B+gj60mh/
	 CzyO/SlEx5uK5c+559XGXMpakPB7rjApqAgV1MN1eHaqz74UBzJTJ/MJ8k/zVQ6RNJB4g
	 ObQ3t6nTejh6qqiH+Xt4MdqqjQ1qboQ+vV4k+bgV1wrkonB4nNud9ZrM07zsqDuXT7zrU
	 ZgJ2qykS6sy6FxGtb0PNjpMIjBVkYVPPCNwPy3tIAYzAp9lSUHUwbsxOIqlFBWPJw7Dsu
	 /IfufEEFfdemdXuzaHqYeFo4p1xRgtZeJpT/Bqgm4WkfDcpScw2lB845k1rw4tBf3nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="osS/AH4M";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3556606A683;
	Mon,  7 Dec 2026 14:51:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=osS/AH4M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D755C1F00A1D;
	Mon,  7 Dec 2026 14:51:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655090;
	bh=bOZF8lTFl+xwBdok0qn/hCaewSxGFDcOFBtxKwQCXxA=;
	h=Date:From:To:Cc:Subject;
	b=osS/AH4MeeLED9Vs620skfJm74LJsmly7DLXFNSrW+qFwUAfXstpehDgc+VIu08Oz
	 NUraqIErZo45U9fyQzBq6ONAc41cVHj5rGkbcjfLN24tE2wB+HzemMSyB/EPusOgoB
	 BsweJSEGtSDPzi0EQZ2uP8zo5lTb/rAOpHsBr+F09wcTNSBUDTGp/MkxnlZ1urlPkS
	 F0zMbdLUMRLk1rEInsrysBa41ZbPKzyd5cCDqTj5b/6J4HPKAXWsXq//Y2SN+8Ju7k
	 Puu0/DYEEWVZdD0/zMIwA5rkFNYhJBYsI4PzzwuvSBvOLcjVlU8k0s2YZpa1/IRw09
	 5+9TXQOAKhsPQ==
Date: Mon, 7 Dec 2026 14:51:26 +0000
From: Mark Brown <broonie@kernel.org>
To: David Miller <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Networking <netdev@vger.kernel.org>
Cc: Bin Luo <luob87709@gmail.com>, Christian Brauner <brauner@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: manual merge of the net-next tree with the vfs-brauner
 tree
Message-ID: <axbH7iJwCtf2eaeX@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="GVGchyyFePjtlxUc"
Content-Disposition: inline


--GVGchyyFePjtlxUc
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the net-next tree got a conflict in:

  net/core/pktgen.c

between commit:

  e56830768743f ("net: pktgen: let go of a renamed device when it is unregi=
stered")

=66rom the vfs-brauner tree and commit:

  d5cf954cebe4f ("net: pktgen: hold if_lock across pktgen_find_dev() in __p=
ktgen_NN_threads()")

=66rom the net-next tree.  Again, this is a bit nasty and really needs
double checking.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc net/core/pktgen.c
index 8a732aa1e8b7a,39362cef91d56..0000000000000
--- a/net/core/pktgen.c
+++ b/net/core/pktgen.c
@@@ -1961,64 -2024,26 +1961,70 @@@ static const struct proc_ops pktgen_thr
  };
 =20
  /* Think find or remove for NN */
 -static bool __pktgen_NN_threads(const struct pktgen_net *pn,
 -				const char *ifname, int remove)
 +/* a device added under this name, on any thread */
 +static bool pktgen_name_in_use(const struct pktgen_net *pn, const char *i=
fname)
 +{
 +	struct pktgen_thread *t;
 +
- 	list_for_each_entry(t, &pn->pktgen_threads, th_list)
- 		if (pktgen_find_dev(t, ifname))
++	list_for_each_entry(t, &pn->pktgen_threads, th_list) {
++		bool found;
++
++		if_lock(t);
++		found =3D pktgen_find_dev(t, ifname);
++		if_unlock(t);
++		if (found)
 +			return true;
++	}
 +	return false;
 +}
 +
 +/* mark every use of @dev for removal, on any thread */
 +static bool pktgen_mark_dev(const struct pktgen_net *pn,
 +			    const struct net_device *dev)
  {
  	struct pktgen_thread *t;
  	struct pktgen_dev *pkt_dev;
 -	bool exact =3D (remove =3D=3D FIND);
 +	bool marked =3D false;
 =20
  	list_for_each_entry(t, &pn->pktgen_threads, th_list) {
- 		rcu_read_lock();
- 		list_for_each_entry_rcu(pkt_dev, &t->if_list, list) {
+ 		if_lock(t);
 -		pkt_dev =3D pktgen_find_dev(t, ifname, exact);
 -		if (pkt_dev) {
 -			if (remove) {
 -				pkt_dev->removal_mark =3D 1;
 -				t->control |=3D T_REMDEV;
 -			}
 -			if_unlock(t);
 -			return true;
++		list_for_each_entry(pkt_dev, &t->if_list, list) {
 +			if (pkt_dev->odev !=3D dev)
 +				continue;
 +			pkt_dev->removal_mark =3D 1;
 +			t->control |=3D T_REMDEV;
 +			marked =3D true;
  		}
- 		rcu_read_unlock();
+ 		if_unlock(t);
  	}
 +	return marked;
 +}
 +
 +/*
 + * A device can be named like pgctrl or a thread file. Threads are still
 + * being created while the first thread file is writable, so match thread
 + * names by prefix. Called with pktgen_thread_lock held.
 + */
 +static bool pktgen_proc_name_taken(const struct pktgen_net *pn,
 +				   const char *name)
 +{
 +	const struct pktgen_thread *t;
 +	const struct pktgen_dev *pkt_dev;
 +
 +	lockdep_assert_held(&pktgen_thread_lock);
 +
 +	if (!strcmp(name, PGCTRL) || str_has_prefix(name, PG_THREAD_PREFIX))
 +		return true;
 +	rcu_read_lock();
 +	list_for_each_entry(t, &pn->pktgen_threads, th_list) {
 +		list_for_each_entry_rcu(pkt_dev, &t->if_list, list) {
 +			if (pkt_dev->entry && !strcmp(name, pkt_dev->procname)) {
 +				rcu_read_unlock();
 +				return true;
 +			}
 +		}
 +	}
 +	rcu_read_unlock();
  	return false;
  }
 =20
@@@ -3757,13 -3772,19 +3763,14 @@@ static int pktgen_thread_worker(void *a
  }
 =20
  static struct pktgen_dev *pktgen_find_dev(struct pktgen_thread *t,
 -					  const char *ifname, bool exact)
 +					  const char *ifname)
  {
  	struct pktgen_dev *p, *pkt_dev =3D NULL;
 -	size_t len =3D strlen(ifname);
 =20
- 	rcu_read_lock();
- 	list_for_each_entry_rcu(p, &t->if_list, list)
+ 	lockdep_assert_held(&t->if_lock);
+=20
+ 	list_for_each_entry(p, &t->if_list, list)
 -		if (strncmp(p->odevname, ifname, len) =3D=3D 0) {
 -			if (p->odevname[len]) {
 -				if (exact || p->odevname[len] !=3D '@')
 -					continue;
 -			}
 +		if (!strcmp(p->odevname, ifname)) {
  			pkt_dev =3D p;
  			break;
  		}

--GVGchyyFePjtlxUc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsWx+0ACgkQJNaLcl1U
h9CBzAf/U4QfILzZM2bYOuUgllf0/9CoCPWPzG7iiIi7D7PwHV1cnmSvNo8TIhgk
XlOVZ1FCvFQxFkhadS60WF9nZDkNqzw7qhh4PodJsWhFf4rBIbcrTAROzFd8cAj1
n9/HLFT3W0tKLwrzFeJIyvfWYEPUi4DO1y6N4PIVgMIlLzngFb2UM6lpYRMhs2C8
UY+r7ZGG6rPz/3j/TcKcxgF/qjtD3LUO/77ty5gu5zbDSuZWKT3a5kJAmpSiRCad
i0+oe+7L1nTe7dNndwiaVcaXivkg1i1k73UH1jFprRcZXb9vk/FKQh77pyymuOXa
TgGxkSufzxmA96rIygajW9snFwOvTA==
=yGRP
-----END PGP SIGNATURE-----

--GVGchyyFePjtlxUc--
