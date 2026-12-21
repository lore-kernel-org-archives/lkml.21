Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861107;
	b=3ezx5gNJwTZGGsXwzhtDk2zRsYtOvUSi9I9/6gUlQ0KZdzq4a54h5YBUrqEiZuo3mZ0x
	 OuByixnmQZFVQRUUfKSMhgfNtMv6kNOi6vXgYd7FEI3ZE+2EH+LY/bD/JNIdWd9ZzTX5u
	 bmhTn6jVUnnbTsntnz15Aqg6aNORm/6nFSw35uxzoMkniAGnKsPcU1Ns+ya4X/YNgJxzj
	 +x/1TdWfGh4yPu3AvTE+dEkjQc2PbqzAOqeeaphy6o9pN8xZx5Rmg4VT5+6QC1bdRU4XY
	 FPxao+X7/caySsGow4xUYhBEn0rcGSoPtSupnXuz6Ge/YiywN3tpXkfEwRe94FM6DTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861107;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=Qe93FqlXPd+dhV26bLwL1cIzj8AIK9vLWcSmSQzcNC0=;
	b=zgJOCB1WiEak/lzkzp7LjCoyStt4tT9A2AcpK1z0JQ7lLuhwco7U5vWUG+hnFyf2z+TY
	 cLb+I+a9PSEmt1E2T9r8fEOjklo0C3AWzso2nuHGydrSBaP+FGBsdRisODx9z9iHlSjfX
	 0xFXaqao37d2iyIboN7wHZxsRwozkmWA9yHOpfokRTpJhpyUj+mXHonX5IKvqy0FK8nVS
	 0HPB005e4DTrDN69IM2KoaAqziProyBp58G8HBlWu7qpp/Ub0rQRT1IPbm0ITVUABcZXc
	 Lh+CkmbTDaINfhX21PDTyugGFpSlM3MTOyGbbrtMcnI0zTgM5RpVPXBlSXa67sbSZcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aiYRI3BR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B31D2606A31A;
	Mon, 21 Dec 2026 13:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aiYRI3BR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E57A51F000D9;
	Mon, 21 Dec 2026 13:51:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797861107;
	bh=Qe93FqlXPd+dhV26bLwL1cIzj8AIK9vLWcSmSQzcNC0=;
	h=Date:From:To:Cc:Subject;
	b=aiYRI3BRe/S5hTY1MIAg1AGvStflCLr2YA2Rs5LnvGdpkf7LCj1uTA+7/znfnhg32
	 iZzXaB1aEljapoLKeBgqEuxcrg7OiIBFW6dFjaRizzSyqAR+TbW4BsPLSKwAXGQB4D
	 p6emG0rrwkIo3zskMSDdd0OzVn7fWAh1XLfD0LdyvNdF/mRNY9YLwRl4resODiRrSs
	 O0qcOw0/LX9FM+LYK2Y/Ie7taw8cNDeP8NapiAphbBqygqKXnF1pdfXmH4aAcN7EUh
	 d+Ec30FfIaAjDBKlJZ+BaJjcTKhBTN4f70KHNDi0te+xElKMI9KrF/AwM+yNVqMyrt
	 G73vQQ+uS5nOQ==
Date: Mon, 21 Dec 2026 13:51:43 +0000
From: Mark Brown <broonie@kernel.org>
To: Arnaldo Carvalho de Melo <arnaldo.melo@gmail.com>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>, Ian Rogers <irogers@google.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Samuel Wu <wusamuel@google.com>, torvalds@linux-foundation.org
Subject: linux-next: manual merge of the perf tree with the origin tree
Message-ID: <ayku7_sUEX0rUrjF@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="V20oANVXmPyNgDEy"
Content-Disposition: inline


--V20oANVXmPyNgDEy
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the perf tree got a conflict in:

  tools/include/uapi/linux/fs.h

between commit:

  3c543b996c1b5 ("tools: Copy KALLSYMS_QUERY_* definitions to linux/fs.h")

=66rom the origin tree and commit:

  273241f38d4e7 ("tools headers UAPI: Synchronize linux/fs.h with the kerne=
l sources")

=66rom the perf tree.  It looks like there's some confusion about how this
file is intended to be maintained...

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc tools/include/uapi/linux/fs.h
index 302e74ed4c399,a46c33692aa21..0000000000000
--- a/tools/include/uapi/linux/fs.h
+++ b/tools/include/uapi/linux/fs.h
@@@ -567,62 -674,16 +674,74 @@@ struct procmap_query=20
  	__u64 build_id_addr;		/* in */
  };
 =20
 +/* /proc/kallsyms ioctls. -EPERM if the opener cannot see kernel addresse=
s. */
 +#define KALLSYMS_QUERY_BY_NAME	_IOC(_IOC_READ | _IOC_WRITE, PROCFS_IOCTL_=
MAGIC, 48, 0)
 +#define KALLSYMS_QUERY_BY_ADDR	_IOC(_IOC_READ | _IOC_WRITE, PROCFS_IOCTL_=
MAGIC, 49, 0)
 +
 +enum kallsyms_query_flags {
 +	/* Match query_name as a prefix. */
 +	KALLSYMS_QUERY_NAME_PREFIX =3D 0x01,
 +};
 +
 +/*
 + * Symbol returned by a query. Each buffer pointer and its *_len must bot=
h be
 + * set or both be 0. When set, the kernel sets *_len to the string size
 + * including the NUL, even if the buffer is too small and the ioctl fails=
 with
 + * -ENAMETOOLONG. The module name of a vmlinux symbol is "".
 + */
 +struct kallsyms_query_sym {
 +	__u64 sym_addr;		/* out - start address */
 +	__u64 sym_size;		/* out - bytes to next symbol, 0 if unknown */
 +	__u64 sym_name;		/* in - user ptr to name buffer, or 0 */
 +	__u64 sym_name_len;	/* in/out - buffer size / string size */
 +	__u64 sym_module;	/* in - user ptr to module name buffer, or 0 */
 +	__u64 sym_module_len;	/* in/out - buffer size / string size */
 +};
 +
 +/*
 + * Find a symbol by exact name, or by prefix with KALLSYMS_QUERY_NAME_PRE=
FIX,
 + * in the entries of /proc/kallsyms, except undefined module symbols. vml=
inux
 + * matches come first. A query_module of "vmlinux" selects the core kerne=
l;
 + * any other name selects that module's symbol table, excluding freed init
 + * functions and pseudo-modules ("bpf", "__builtin__*").
 + *
 + * Each call returns one match and sets pos to its position, even on
 + * -ENAMETOOLONG. Start with pos 0 and use pos + 1 for the next match, un=
til
 + * -ENOENT. Use pos only with the same query. Matches can be skipped or
 + * repeated if symbols change between calls.
 + */
 +struct kallsyms_query_by_name {
 +	__u64 size;		/* in - sizeof(struct kallsyms_query_by_name) */
 +	__u64 query_flags;	/* in - enum kallsyms_query_flags */
 +	__u64 query_name;	/* in - user ptr to name or prefix */
 +	__u64 query_module;	/* in - user ptr to "vmlinux", module name, or 0 */
 +	__u64 pos;		/* in/out - start position / match position */
 +	__u64 sym;		/* in - user ptr to struct kallsyms_query_sym */
 +	__u64 sym_len;		/* in - sizeof(struct kallsyms_query_sym) */
 +};
 +
 +/*
 + * Find the /proc/kallsyms entry that covers query_addr, or return -ENOEN=
T.
 + * ftrace trampolines and kprobe pages are not resolved yet.
 + */
 +struct kallsyms_query_by_addr {
 +	__u64 size;		/* in - sizeof(struct kallsyms_query_by_addr) */
 +	__u64 query_flags;	/* in - must be 0 */
 +	__u64 query_addr;	/* in - kernel address */
 +	__u64 sym;		/* in - user ptr to struct kallsyms_query_sym */
 +	__u64 sym_len;		/* in - sizeof(struct kallsyms_query_sym) */
 +};
 +
+ /*
+  * Shutdown the filesystem.
+  */
+ #define FS_IOC_SHUTDOWN _IOR('X', 125, __u32)
+=20
+ /*
+  * Flags for FS_IOC_SHUTDOWN
+  */
+ #define FS_SHUTDOWN_FLAGS_DEFAULT	0x0
+ #define FS_SHUTDOWN_FLAGS_LOGFLUSH	0x1	/* flush log but not data*/
+ #define FS_SHUTDOWN_FLAGS_NOLOGFLUSH	0x2	/* don't flush log nor data */
+=20
  #endif /* _UAPI_LINUX_FS_H */

--V20oANVXmPyNgDEy
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmspLu4ACgkQJNaLcl1U
h9AyQQf+MUP3WgyLdHuCUz1mO4+uXvPuekqLwNSlKXw026KKL/+PfTtWAIFdWmTy
vACOzs3ziHZnaFMHo9/ZnRWUeM9Zwa2BKEulvK1Vs5t+vB7utpN1Vzus2FcHDktd
nITZ1MRNbGsVIL4cY97MYdogjGx6yXfwlOFVyjVskLCe1G9HKyfsgGtKn6l24WID
YIb2tulvz2yp/q2AKWNh4r20WsY7QFU4CC7LCA/yGgkadZ5WkZlHn3T8wls7+VqV
RRr9cVNkgaB9ZmjodqKduGn6s0TlLEJdm99xlDk7wIXOyBR2LhN51Tgi7ckl3mHM
JbAk3bG7IlmRHVzRGS+2Z9XMPsjGrw==
=N/am
-----END PGP SIGNATURE-----

--V20oANVXmPyNgDEy--
