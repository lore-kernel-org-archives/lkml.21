Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864834;
	b=WWVvLOXldKjExwl5CiLP6Dn4Ds5qnLmbNEQlv/523QK3ams8L0Iv/QZowmVHX84D2HS5
	 cWapeOAD0vQCxBoQFTLbd+DpwLzLhW8BTfgY9DeL1jkiOE1PDnxpKrY9+s9CLBvWuqpr+
	 WjnC3vURbRk+fktJ2zH17e8OOdDqnPNXMS9FetetEiaBW9CeOIRKRn34CPtTz2cLg8Lx0
	 PeyeA/ovhSQpkErbwAbVDXrG25qaidvPqJll/3HL0qoUmykKweHnBIvHS5NeIczzxwGRK
	 1R7In3wRxS4wy7vpYXZV8gaPBOKSVOZjMXzbfaDOY0uOqb9JYHlxVOMx04DqmO0yiFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864834;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=WZ3CW5Q7uA/9QDjmbRI0wfAL0qdHa3nVdaQz7IJx+DA=;
	b=uWgoDjodBPFh5sr3qv0S4eqASsUcumXhKtJxcrQx7SFw/8d6D2bAOzFN6rI6nHirCXG3
	 bYRUt15fL9XHxHM2Y9BX7BKXTLnioazFmGiOF4c42xpHGlBz39WHsKdDAe51EPGzALVAQ
	 sH+Wu3fRw6Sa+DSWlUCsrSUZpIyj5UyBco5z2XF7tPO9MlwKSmtu7PO1YIfF7u/k5TgiD
	 bi4PiizOETvt77jEnX+Rx1XzM4pEiVz6BrMvh2jf8rxrz0eYepwNnWCNIlzZb9Vgn6xbE
	 S8UujsDllDL0sNhlo3I/IDF08oLFh2CN3uZV05+YW3Xb635rME1i8sUzvI0BPnSWSVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfhHj48+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F7D8606A31A;
	Mon, 21 Dec 2026 14:53:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VfhHj48+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 577BC1F000DA;
	Mon, 21 Dec 2026 14:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864833;
	bh=WZ3CW5Q7uA/9QDjmbRI0wfAL0qdHa3nVdaQz7IJx+DA=;
	h=Date:From:To:Cc:Subject;
	b=VfhHj48+rsZoxeuADMiClVaaT3n/akFPcWTEZWx8VvzqDMi3r1FQ1iI/a7NH/OYqs
	 MxnQtMRsGcZk0G5qFjO5e/CxqeTzU+mPEvHSx9jnMg97EmgCU9iCZsvo8ENaa2tz1y
	 wvTwb5uwwdW5v0UYKmoIBAD4ayM9g9xzlM7H4YWleAQSiv9X1oImmzCXYxnbt0ZPrf
	 QD7NMzgJkU1VtrpFTagCF49NZGpGkNzgpk9JLT4la/PODhxwEsy9WK61ZzaYJfiCgl
	 dfwU1ZymL/r7Rs4siuBO5bOgTZ3piY+VzEKR2B+a/B5gYY859k91DxsmwnAZKxpROM
	 EcOiEJDncBn4w==
Date: Mon, 21 Dec 2026 14:53:49 +0000
From: Mark Brown <broonie@kernel.org>
To: Matthew Auld <matthew.auld@intel.com>,
	Logatharshan Thothiralingam <Logatharshan.Thothiralingam@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Dave Airlie <airlied@redhat.com>,
	DRI <dri-devel@lists.freedesktop.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: build failure after merge of the drm-tip tree
Message-ID: <ayk9fVtuh6G5pFE-@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="dNh0yPcNrILTxlyx"
Content-Disposition: inline


--dNh0yPcNrILTxlyx
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi all,

After merging the drm-tip tree, today's linux-next build (x86_64
allmodconfig) failed like this:

/tmp/next/build/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c:4664:13: error: redefinition of 'amdgpu_vm_flush_entities'
 4664 | static void amdgpu_vm_flush_entities(struct amdgpu_device *adev)
      |             ^
/tmp/next/build/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c:4637:13: note: previous definition is here
 4637 | static void amdgpu_vm_flush_entities(struct amdgpu_device *adev)
      |             ^

Caused by commit

   573316d8720c7 (Merge remote-tracking branch 'drm/drm-next' into drm-tip)

duplicating code from

   1d54c8ddb6669 (drm/amdgpu: wait for queued user submissions at suspend)

which is itself a cherry pick of

   cf687ae9c658a (drm/amdgpu: wait for queued user submissions at suspend)

both of which appear in history.  I have used the tree from
next-20261218 instead.

--dNh0yPcNrILTxlyx
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmspPXwACgkQJNaLcl1U
h9AT2wf+OJ05/38izEUwTtrvwejaIM8XokUqg6wb+6/AYjoudFhMDhK986Bc4pmT
D0SZBqEpHlRx/j7Px0MfjBoV+JCOvNwlTaIaaCvPon2EcFwOKB/zsOo+BZ+u/G0i
t6hB6w3ddmQXdMEUF1rT49bdGxdmQFWVgYIZsCIviCVbHxO6NFgn1B0XilkAH3F/
jsJ2ibPCGnnEtIqVxmn4zOP0dJzn52ZRRtsNq6NRvq4NcEOFIbWj40N+ZA6OrzpE
lXVuQgWwDH517h/8XWuJt5ceSVyCgSlJGaKYPe1HZqJbEunXFuhp224ifyCOBbMH
DOhT1J5UAo+cIdP1NDzLw35uTu78bA==
=rdec
-----END PGP SIGNATURE-----

--dNh0yPcNrILTxlyx--
