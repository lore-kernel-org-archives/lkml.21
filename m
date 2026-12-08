Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708379;
	b=fqNQmNUyxW4wxvgF516jyD9o9P7IQmVd5lmNJHENKMffXyorOuNVbTxS0ae+3e4mQ70L
	 WMPYojyZJkQYmQWY2Q3lg7NUAhTzjZ9ICXlbDIPJPnIdccQnOWN5wXzKIG7TKLZQipcRk
	 kjpNQHO74foe52cHWLFkSlqtkAUvjOqNwbyi8GGUU8ZLNIPiMXNhkoAVjmbQcmvJ453jm
	 2Fji2tZwvoQ8XekcYAegUXVGJsSli6m8ObMY2d4WPdDNsJ0ctCuBUhrsdb36Y3WCoGMSW
	 cRuj8sg1Am+yVueN15fLiQRQ6g+ki+4zjbha9VbwKh3uVwGtYm0MXOfCcE1Cuw0E1jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708379;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=LsIpE1LBiqJv+fts/EMhjT7t4unQwrJDM4ffI52VM4w=;
	b=PV47l4nr33dos/zlZxV92TN5oWKksz5RMBp7PbvCyd74e6gGTXOO2CFfTuMBByaS8YEw
	 lGxBCJvcDRLzEfi3+Prwz2kKrpiTnIcb026GcpS3KiN/7q9Vk8ZRMvHUsqS3a7LZRurhN
	 M79ftnXfCW85crDmlKfDVo0BGuc8mg2e46I7dBzS/3AxzcvTd5zMwmLmHh7URhOPkBHrl
	 S8ta0FsC8PzTkxaJq4UXyozwUC29rsDeOn4jOo0UvKSMTCIgl0Tup0h6TVf8m13E7AX1r
	 XCdIDSdnDzk7K3ofndcBnNO5hV0CB0rj3YxMJb5VRfLajjw2/PQdhyl7CUg554e8XIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=ISYOaQ0F;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A0BC0606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0BC0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=ISYOaQ0F
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id 114F220B717A; Mon,  7 Dec 2026 21:39:36 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 114F220B717A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796708376;
	bh=LsIpE1LBiqJv+fts/EMhjT7t4unQwrJDM4ffI52VM4w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ISYOaQ0Fl9G8KTBlpJcyV8XengXTSixn3bpM9I8ljB0ZZ/nzSRe0QjbhacbmKkdQV
	 aI6ZBT+XmPR2ZvI5BNehjjOCQo0JyRlKxpdioYip+snO7GkD8D4GW2HB1ls1at/o5J
	 jz9o9eJruAt8GKJLIy/te6Yfz7A8A2CdmNyVNelk=
Date: Mon, 7 Dec 2026 21:39:36 -0800
From: Saurabh Singh Sengar <ssengar@linux.microsoft.com>
To: Tejun Heo <tj@kernel.org>
Cc: jiangshanlai@gmail.com, linux-kernel@vger.kernel.org,
	ssengar@microsoft.com
Subject: Re: [PATCH] workqueue: Skip unrelated pools in workqueue_online_cpu()
Message-ID: <axeYGGjQieg/iG2M@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261206174405.427455-1-ssengar@linux.microsoft.com>
 <54345130f4dde1222e277e5c0818afef@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="58txrM2ou/j080JK"
Content-Disposition: inline
In-Reply-To: <54345130f4dde1222e277e5c0818afef@kernel.org>


--58txrM2ou/j080JK
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 04:01:28PM -1000, Tejun Heo wrote:
> Hello, Saurabh.
>=20
> On Sun, Dec 06, 2026 at 09:44:05AM -0800, Saurabh Sengar wrote:
> > +	for_each_cpu_worker_pool(pool, cpu) {
> > +		mutex_lock(&wq_pool_attach_mutex);
> > +		rebind_workers(pool);
> > +		mutex_unlock(&wq_pool_attach_mutex);
> > +	}
> >
> > +	hash_for_each(unbound_pool_hash, bkt, pool, hash_node) {
> >  		mutex_lock(&wq_pool_attach_mutex);
> > -		if (pool->cpu =3D=3D cpu)
> > -			rebind_workers(pool);
> > -		else if (pool->cpu < 0)
> > -			restore_unbound_workers_cpumask(pool, cpu);
> > +		restore_unbound_workers_cpumask(pool, cpu);
> >  		mutex_unlock(&wq_pool_attach_mutex);
> >  	}
>=20
> With only a handful of pools left to walk, there isn't much point in
> dropping and retaking wq_pool_attach_mutex for each pool. Can you grab it
> once across both loops with scoped_guard()?

Hi Tejun,
Make sense, sent v2 for it.

- Saurabh

--58txrM2ou/j080JK
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQSOqWrMiH3/c1LKmklbHLbp+maJpgUCaxeYCQAKCRBbHLbp+maJ
phU6AQCT5IG18i1Jm0OkpOIXaBW22PBDVyxpMO5wZE0d7hL+kAD/U45ZzoD/uz7T
kpwSYyRCZAWFRycmEl5vso0+N5qlyww=
=QE80
-----END PGP SIGNATURE-----

--58txrM2ou/j080JK--
