Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317555;
	b=G0cp/BlR/xxIkdqmsrHXQSZEPjRkRI3s4HhMVYCI2yAlDq/4jBciF2bHlTWQD8rcQP3R
	 WcUkWJ5c8KPd0F9FJdCSBzFBcQ+5/qB3waDVlNJ6Uk6R4YsZnjNagYLWIl2IW1mjJmtle
	 KSdDU/6QcT8Q88/MneR1XtaGZYAp+ZXzHGHKa1DgoEHxfF1f16ZUCMNVAmgX0vw374JFh
	 0e4Zuyf8EDpjeqiaMbmLxE3BzEjEdtMVaDfH4Fjiboc+goVVsYxhkZ1HjgjWeK43Q1v8D
	 7sj3vAXbe6dvc8ySmuo62U8cm3AyuHBpCzorNleFuNJJqWvuCUPEGSYBFPhJtlQn9RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317555;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:MIME-Version:Content-Type:Content-Disposition;
	bh=djXa9j6xUdoj3bl3vSdbFazKMRGld5v0YVJkRfGPmp8=;
	b=42M4DpXfVXCU3YPx+sl8zEDr3j+E1SyUf2jV5KT2y3Jtx8m0wfajeou/rgsFYj6GU780
	 R9BYhAPC7v40l0ZkYrxInqTu+NPY+0XOlErwPtJIZUG2GqDhtSXHMQZKpXeYi4Ssnz1NX
	 58FI0rD5k2OIKcLs9xIxsIYlUEi4VQrzvoO6daVrp11Dh7YjDxOXmxyH3lHlDPIcR20Ws
	 GiA109yVUeID4FcWGzviTG9bhdvU0jiuKBG240eahur+gWCAHlZ+Ud6thvgB6QJXay5MV
	 8Wb3lRfhnX9/M0SnXLAkiw8rfDqZNUCUWV+Al8gziJuRdTUMWdIpSNglBd6FCpXCCKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1yfz0Ee;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C1C5606A322;
	Thu,  3 Dec 2026 17:05:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1yfz0Ee
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A72F11F00919;
	Thu,  3 Dec 2026 17:05:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796317554;
	bh=djXa9j6xUdoj3bl3vSdbFazKMRGld5v0YVJkRfGPmp8=;
	h=Date:From:To:Cc:Subject;
	b=K1yfz0EeSXH8F+5h9anPyoR8W5R+f0+XFdksPdUK9LzV9nJZJvRhcXxk39jP/Ydw0
	 NYVBRxkDleuuwrPMMP4sQhJdPuh8eiaRWx5ngdR+Y2VVL5g+t33day7eRGoID9RYEn
	 m6beU52Ec9z3RS9IwCUWdrkbr/9zjia/AYkrFcx5LQAtfUuacTBLApb0Hkzpnip6Al
	 CufPAewppmCN+g5qUCAqZdtkUqFHX/RNIgb+bxLps3Uhde9Eg5nPyzFGBOiK96cxmt
	 LpD6cowMpYOJOE+F6evUbECSaKm+dv/67YQRj3FxNkwXf+mG6+MHd0Xfd6c5CVfHIC
	 V1+AyG7MLD7Pg==
Date: Thu, 3 Dec 2026 17:05:51 +0000
From: Mark Brown <broonie@kernel.org>
To: Miriam Rachel Korenblit <miriam.rachel.korenblit@intel.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: build failure after merge of the iwlwifi-next tree
Message-ID: <axGhb9oiaKhU9kui@sirena.org.uk>
Mail-Followup-To: Miriam Rachel Korenblit <miriam.rachel.korenblit@intel.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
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
	protocol="application/pgp-signature"; boundary="rTCYGUEoV9ARXP77"
Content-Disposition: inline


--rTCYGUEoV9ARXP77
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

After merging the iwlwifi-next tree, today's linux-next build (x86_64
allmodconfig) failed like this:

/tmp/next/build/drivers/net/wireless/intel/iwlwifi/mld/sta.c:918:24: error: unused variable 'vif' [-Werror,-Wunused-variable]
  918 |         struct ieee80211_vif *vif = mld_sta->vif;
      |                               ^~~

Caused by commit

   6ed3bee0066bb (wifi: mac80211: use sta->active_links in for_each_sta_active_link())

I have used the tree from next-20261202 instead.

--rTCYGUEoV9ARXP77
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsRoW4ACgkQJNaLcl1U
h9BjaAf/eeQYr2QdJav5gMxcszUHQ5lMS0hkrtVXgqizqcH7jyC3Y7J7Utlxe81b
okDVEN+cd3REWZmugq0T7K6WJ6YvzsCX5MGrdAHu6obNNy6KLNfIyxbXupF4nUHl
bADyQJHhnxqnsmfHFzAk29lMC5igx9xaJsWexYaH6Ko3yZuMtXmqV6GdJOKqmqy7
V4XB+obWXS1s6ncmYvLmonRDezl34h8URkUKbTeClfOWmLI1xkc1LGZ/RA8h+fAw
di1BzQ+ndZGz//XWIvuawBcp+6J9owNf68U1/YEiN3t7jfyjVprSrj09OVUCLz/b
2eK9Ur32Sys7F7RHxKysX8+bhHKvYw==
=u4DB
-----END PGP SIGNATURE-----

--rTCYGUEoV9ARXP77--
