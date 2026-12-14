Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255105;
	b=OfFfE0hdmpcAsHKhOzbec8WaXnh6NkpXqB/yAx3pz24o/3VKM5cK/Ow25b1ZkdbhQJUN
	 dGrPQWNKrZY4Ncy2+kQRXejErHRXyEIfWFQ7pLgSvRDAasnzv/r58SVfB+0vLiRm9sGm6
	 beCa17dzDJaltHxppjpJD+hZZg+8YZ7z3QNS1JjjMj5vcUAzWxckxS6SQ2240GIAN37Oq
	 gedc2Bds8XIkhpqd7VLjKuqdBorBig7Ry5R/AJzEt3Auub1S4AfDHG5+Q3fRc6FVy1pov
	 avyGY0PR7oh/u1jyPYpoU6IrX3AisNNrnCXrD0OTGOCcKBbcM5voZ6aFRq1c9m7M6Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255105;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6RFV+afbwbmicka7z/pMEBQegZw2mwwI+MlCaAoVq0o=;
	b=upU8MWTCtfPYsh3I2B3CtsvNJm12EfLYgGY77nLLV4RSaCEDiuvsdUD2twklrTul8WIe
	 UeFZQJQJmLIt5ANsQTjE3Yov1PWi0M1c4uv39Bu0THkt8hpkPNslLuZ3+qTM+o+aIhp1Z
	 Qa//ubFMY4sQ7eMyib+rp68uZ0Z+tJ8o5F7sMexltR6XCvn4epwAxF0xKb/IZorBNsamE
	 PVC2C2/zT99v+AJg9dvhbhE+BQuRZjP0mG7Kf/xKC/T/LE5ej+18AklEQPpLjiEmqPt3Z
	 74NwGzEjwutklPxU/rp+z4rehGEVLlmIH7JDIgjUmfyCUq/7n/3hZFDiOG5h2ydji2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=oozx3md5rvhb5oelnxqvrscluy.protonmail2 header.b=fuyR4Irk;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 427BF606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 427BF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=oozx3md5rvhb5oelnxqvrscluy.protonmail2 header.b=fuyR4Irk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=oozx3md5rvhb5oelnxqvrscluy.protonmail2; t=1797255100;
	x=1797514300; bh=6RFV+afbwbmicka7z/pMEBQegZw2mwwI+MlCaAoVq0o=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=fuyR4Irk30sM+doLVFXYUHKFXZHoqYdMWiVipj8sW7Hmfuj8Vs80prswizLmQGZ2K
	 WvNd7TqRe6eEqTyzluwcgA5tn7b05OB2gUBJlb4xLCTSZrGW54IkONXIU8RicyQjSD
	 8lIC0DSaJb8HhvWAg12LC4SeGfNiXlZKFIV5OoTjwNg0yXpW0r/DlBl0sCKOOPvolx
	 WA8SlglF7/NDdQd4KFuxuE4PRzSBMKHi4n1YoqFifHyurF1dJLNGumapEQO/fINBL2
	 WMNqhKscuzjzC53nttJ8PWDpYDTZIldY632j3zro1a7Qiw495BOv2wllNouJyecgPn
	 1sGFs0ZjeAv+g==
Date: Mon, 14 Dec 2026 13:31:37 +0000
To: "paul@paul-moore.com" <paul@paul-moore.com>
From: contectforbusiness@proton.me
Cc: "stephen.smalley.work@gmail.com" <stephen.smalley.work@gmail.com>, "omosnacek@gmail.com" <omosnacek@gmail.com>, "selinux@vger.kernel.org" <selinux@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] selinux: fix memory leak on policydb_read() size_check failure
Message-ID: <xNs8NpObr1ypcNaYPpxh6nN48YLbkqoPMwsBTEfkd8I0GTDXHmNfZvWqLn-31juVxTNz1J-p7YjAN3O08czPQFR_aYo1OFT0bWO4D6be4G4=@proton.me>
Feedback-ID: 147676893:user:proton
X-Pm-Message-ID: 42dbc10e2f0d125e5826bcd2e4dd829e8369b0ee
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Three error paths in the symbol-table loop of policydb_read()
jump to "out" instead of "bad" on failure: the size_check()
on nel, symtab_init() and roles_init(). Every other failure
in the function goes to "bad", including the analogous
role-transition size_check() just below and every read_f[]()
failure inside the loop body.

Jumping to "out" returns without calling policydb_destroy(),
so everything allocated so far -- the symbol tables (htables,
entries, keys and datums, including nested structures) built
in earlier iterations, the current table when roles_init()
fails, and any pre-loop ebitmaps -- is leaked. The caller,
security_load_policy(), frees only the sidtab and the
policydb container on this path, and the policydb is
embedded in that container, so all of those allocations are
orphaned. Repeated malformed policy loads therefore leak
kernel memory without bound, roughly 66 bytes per attempt
for a single valid commons entry.

Route all three failures to "bad" instead. This is safe at
each site:

* size_check(): symtab[i] has not been initialised yet for
  this iteration; earlier tables are complete and
  destroyable.
* symtab_init(): hashtab_init() zeroes nel/size/htable
  before allocating and leaves htable =3D=3D NULL and size =3D=3D 0
  on -ENOMEM, which hashtab_destroy() handles.
* roles_init(): it frees its own key and role datum on
  failure and inserts nothing on failure; symtab_init() has
  already allocated the roles htable, which
  policydb_destroy() then frees.

In all three cases rtk and rtd are still NULL (initialised
so at function entry and first allocated only after the
loop), so the kfree(rtk)/kfree(rtd) in "bad:" are no-ops.
"bad:" is already the error label used at the top of this
function with a fully zeroed policydb, so destroying the
partially built one here follows the existing design. This
is the same class of load-error-path leak accepted for MLS
range category bitmaps in range_read() in Dec 2026, except
that here cleanup is already centralised in
policydb_destroy(), so only the jump targets change.

Testing: reproduced in QEMU (GitHub Actions run
https://github.com/thisisforlearn/kproof/actions/runs/48776777043):
100 single-write loads of a crafted 65-byte policy (valid
commons entry, then classes nel=3D0x10000000 failing
size_check) each return -EINVAL; on the unpatched kernel
kmemleak reports the leaked policydb allocations
(common_read/str_read/hashtab_init + policydb_read stacks),
with the fix there are no predicted-site hits and the
-EINVAL result is preserved. checkpatch --strict: 0 errors.
Harness: https://github.com/thisisforlearn/kproof

Fixes: 9f515660c829 ("selinux: check length fields in policies")
Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>
---
 security/selinux/ss/policydb.c | 6 ++++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/security/selinux/ss/policydb.c b/security/selinux/ss/policydb.=
c
index fe0c079..7f90960 100644
--- a/security/selinux/ss/policydb.c
+++ b/security/selinux/ss/policydb.c
@@ -3021,16 +3021,16 @@ int policydb_read(struct policydb *p, struct policy=
_file *fp)
 =09=09 */
 =09=09rc =3D size_check(4 * sizeof(u32), nel, fp);
 =09=09if (rc)
-=09=09=09goto out;
+=09=09=09goto bad;
=20
 =09=09rc =3D symtab_init(&p->symtab[i], nel);
 =09=09if (rc)
-=09=09=09goto out;
+=09=09=09goto bad;
=20
 =09=09if (i =3D=3D SYM_ROLES) {
 =09=09=09rc =3D roles_init(p);
 =09=09=09if (rc)
-=09=09=09=09goto out;
+=09=09=09=09goto bad;
 =09=09}
=20
 =09=09for (j =3D 0; j < nel; j++) {

