Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662395;
	b=1P+lUg198KS6bt+16UdzW2LN6XMPWFMTx1GkBwxoQbinS4fiWJ5Shk2qFNGHezVkHTps
	 36Nq1Zpwp9pIexkrTsqumjid5DznUVyg9lKtGZ5sWyJWYwLE2fnKSzDb+OB9eGRkuxdYG
	 reM3Ec+vcSiAcxC2Nw34zRKlEO3IpfxtboKBQWmFZW2GR8w4UfydBvIPHE0GCBquktTae
	 QqKY+Ko0S4hQ1Z6mA9lQdRsq3dw2/uW/FE9pwVRuVAvMEK4lROgGAcrUr2WoKIM8HWYqG
	 iTmP08q/9HU3n8+gaCiIGOWVMXtSJEVrl4sLb2DmBtcrWyslq1H5yhN5Wvmv9oyhnyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662395;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=uRkLKofi8d9tPdgiej4uaznxCRheM7uKaQRp0gyFLVE=;
	b=GwPdSgkp9bgDviOGAgPraIN9i9FPQf1ghT5T7tmNm+N5e7hi9/NkIg9GzJuCXGgylcFv
	 iOFFfD2pOw2fMH/nu0GislUdd8vMDGS1Ce5Bm4C/mdeJ4kH45HtcG1yb4e2RECRVZCRou
	 cXrbQtuDAJU7WQqlOWRJNlg4ENVat9AFIBqtxcxWnvu4ZowJDsgWPrfI9VaRdFpnaZzLv
	 1+CoFc3Gab4t8ErEpeKKp9tS/H/Jn2+6OofsLQkoTuwDqQ61AOf4KqxfaZNnWnIvuzx61
	 PxEq8o9y7banMJeYn9cOrcJ9Q4zSPF7q4JmWfchNq2j/zyk8bZEzkZphTrUf4hC6lKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csJYZaPL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E5B60A2607;
	Mon,  7 Dec 2026 16:53:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csJYZaPL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 825821F00A14;
	Mon,  7 Dec 2026 16:53:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662395;
	bh=uRkLKofi8d9tPdgiej4uaznxCRheM7uKaQRp0gyFLVE=;
	h=Date:From:To:Cc:Subject;
	b=csJYZaPLoLT+1QeTjloJGnrGddUuSV67c++CfhNas7OHcbd1XddDGnfGRAV4AjUNb
	 ELLHQY/PnlbQCEILlmU35bDfeXv1gY/gi7jD3yyHXXKEjNCI/VivsyMXN+zQZAdfY4
	 pioyGX2ktV/0sbxbPzcqqahy7ONjJZkilZEAKlQdzIygKOVnKEi6YTttS+wEWOOhCF
	 6nWK4nh+59HgEg1GEncl/dQJtDLTINeDhtCyIwFL8HJUqyva6VA4frBJW+95dLuHwe
	 +zCUPeiMN5MZXxuRXF6+MmCyh/8RrhVU2oVFvS7ZtEhRdzOuU9nqm2qfFdRSiMFAI9
	 kzcVLlaEkFtTg==
Date: Mon, 7 Dec 2026 16:53:10 +0000
From: Mark Brown <broonie@kernel.org>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>
Cc: David Miller <davem@davemloft.net>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Networking <netdev@vger.kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: linux-next: manual merge of the landlock tree with the net-next tree
Message-ID: <axbkdiViBS-9B7YH@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="V/me4ugUX/PMNAX8"
Content-Disposition: inline


--V/me4ugUX/PMNAX8
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the landlock tree got a conflict in:

  tools/testing/selftests/landlock/scoped_signal_test.c

between commit:

  e0fa647fd313a ("selftests: landlock: Replace MSG_OOB with O_ASYNC+F_SETSI=
G.")

=66rom the net-next tree and commit:

  ed3071d6890e7 ("selftests/landlock: Propagate EXPECT failures from forked=
 children")

=66rom the landlock tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc tools/testing/selftests/landlock/scoped_signal_test.c
index c4c365007370a,66fec3822812a..0000000000000
--- a/tools/testing/selftests/landlock/scoped_signal_test.c
+++ b/tools/testing/selftests/landlock/scoped_signal_test.c
@@@ -1070,12 -1090,7 +1070,12 @@@ TEST_F(trace_fown, deny_scope_fown
  		ASSERT_EQ(1, write(pipe_child[1], ".", 1));
  		EXPECT_EQ(0, close(pipe_child[1]));
 =20
 +		/* Waits for the message to be received. */
 +		ASSERT_EQ(1, read(pipe_parent[0], &buffer_child, 1));
 +		EXPECT_EQ(0, close(pipe_parent[0]));
 +		EXPECT_EQ(0, close(client_socket));
 +
- 		_exit(0);
+ 		_exit(_metadata->exit_code);
  		return;
  	}
  	EXPECT_EQ(0, close(pipe_parent[0]));
@@@ -1103,19 -1118,16 +1103,20 @@@
  	 * valid attack scenario which also simplifies this test.
  	 */
  	ASSERT_EQ(0, fcntl(recv_socket, F_SETOWN, child));
 +	ASSERT_EQ(0, fcntl(recv_socket, F_SETSIG, SIGURG));
 +	ASSERT_EQ(0, fcntl(recv_socket, F_SETFL, O_ASYNC));
 =20
  	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
+ 	EXPECT_EQ(0, close(pipe_parent[1]));
 =20
 -	/* Waits for the child to send MSG_OOB. */
 +	/* Waits for the child to send data. */
  	ASSERT_EQ(1, read(pipe_child[0], &buffer_parent, 1));
  	EXPECT_EQ(0, close(pipe_child[0]));
 -	ASSERT_EQ(1, recv(recv_socket, &buffer_parent, 1, MSG_OOB));
 +	ASSERT_EQ(1, recv(recv_socket, &buffer_parent, 1, 0));
  	EXPECT_EQ(0, close(recv_socket));
  	EXPECT_EQ(0, close(server_socket));
 +	ASSERT_EQ(1, write(pipe_parent[1], ".", 1));
 +	EXPECT_EQ(0, close(pipe_parent[1]));
 =20
  	ASSERT_EQ(child, waitpid(child, &status, 0));
  	ASSERT_TRUE(WIFEXITED(status));

--V/me4ugUX/PMNAX8
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsW5HYACgkQJNaLcl1U
h9BpxQf7BI/cWSeeUvvpfopSW3VZNFRVM2O/mogfWccx7t7twZL4srIl9Iw7Rker
iakv6U7RDeU+LUHYak/REoKQmJiMUlaCXwyB+exvLw9v077mQYKw/r8tL4xA/5Hq
4D58dUHrOMgdnDbP2jmPOqDZfhsUIJbOzZCjj1M1O5hG1Rz9vgKEYM+6xHG/INqa
VX72ul7MythnX1jVNjgEoRw14KwMF6C53yoRBgWgS6+Gg1Yn8QoAHm7LglP6hJQT
arQpNsWQEDtBDzHS4KX6p9kSw9wsrIRUTmEzQDMNAzDOyUFc/86Ytf188MrL/NzC
t0kKHqjeSYQPC4FW6+/bX6GXz4Po4Q==
=rmxG
-----END PGP SIGNATURE-----

--V/me4ugUX/PMNAX8--
