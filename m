Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316602;
	b=iktkn69713b7NjfKZ2UTpwF9X6oqkd+85EOAb4E2Tn8OEOMYygV3F1bhTxEGmE70UzyN
	 nAnC2i0NO/xh74RDN9FuVZnaQ5n6A9uL8Avb1E7z2Kjs5PTbh3SdJD0ASWO/7QCUmJ9oL
	 0zgqR1sf0eud/0OI9D54HHEkFjfN6r8BECqCkH+Sii5KIprXW9LKRlI/YOhI32r2Okg6E
	 3blzcgHQT3t0XtW9fvjgsmHXzu8sKZv8TYHsfT2qsu6TmE5fxhUpx5PJPeYyER8Np1+v8
	 9HU6eefjooCp1WprpG3rPTrCOU+ulqcohDT6LIruJGotxQdkZvYCrCHr9BvYaQQbYZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316602;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pehzOC+s0qvMFYwnl/P6D7WHXY4ruP+iu02o6/YamJY=;
	b=Mu+GuPgTSoQ9JQ+MvmwbLTYWRODjnWxInvbVD9VCv8Vtew7BkPbei4nhOKXjp7cFrKkX
	 Xfekl9JbBz9c23MoThnMztGrxu3SPrVFTQuNWlOgPDrjKbbBeigVVZunOlrpzsSQufjcK
	 iEhlDBou787X+WaaNNNKUKKpU8nQdrAQd44YJlYvTaONMl3s6f7ooix8jrz9fITcgHBdO
	 I0NzPkIt/b6CZQ/7Z6Dyemgv/v+XydPft3uSdPhaYD4ji+ffccgr42bRXEZR+Yz0c+2cX
	 YTCeZthRK7mmh6wcyMDqUuY7MtRiuebtCTLn0Atw+KMT/G3muTLR6rj+ZM4BZ9hWeoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Zcyildt3;
	arc=none smtp.remote-ip=79.135.106.98
Received: from mail-10698.protonmail.ch (mail-10698.protonmail.ch [79.135.106.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF901606A327
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 20:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF901606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Zcyildt3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1798316598; x=1798575798;
	bh=pehzOC+s0qvMFYwnl/P6D7WHXY4ruP+iu02o6/YamJY=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Zcyildt37buzvRMRwWwqL01OLtBcMye3CWAkSaI1MCBRW4mJsMHOM7PuAZFCbvc23
	 GwjCKnHPnqY+ZmXKMIJZalpQdG4BA7aZZ89DEuJO2EjkT0+gIsZRC+2brDWRc2LfBH
	 m9Mp/o4ZUgYuLSbT3C3etNJZ0ravSi04lKqP5Dl/lvak80sesaVgM6S6lxRl+mb2N3
	 Mv6C61PacIRUzW03YgnCEJeQZWrZMRmsDxpt7M/T7e8D80lMfAo+vorkxnhTxQl0l4
	 dESvXoA/wNmaBQ+vKAb7VJXknp5gLd8tx5N1wkjIMXCwPEttyLPjGtbT8hIWfj3E0P
	 diL2JHFLZy6SA==
Date: Sat, 26 Dec 2026 20:23:13 +0000
To: "leitao@debian.org" <leitao@debian.org>
From: severin <severinludwig@proton.me>
Cc: "a.hindborg@kernel.org" <a.hindborg@kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH] configfs: restore zero-length writes to text attributes
Message-ID: <gRwheS4eIadQOlqLyF-mGFw5qIoKvf-22PNhrpeO5TgcGKa5ub8_IeL2nX8_ZxgZEjQayMDlb2b6pJhGA7s3p3ygO1r_g-7ecLyd1xH8V70=@proton.me>
Feedback-ID: 237399685:user:proton
X-Pm-Message-ID: 7c95bdb319860490e3215025bf2bf092097fe58b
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

After upgrading from Linux 5.4 to 6.6, I noticed that zero-length
writes to configfs text attributes started failing with EFAULT.

This breaks applications that rely on empty writes to refresh cached
attribute values without reopening the file. In my benchmarks on two
x86 systems and an NXP i.MX6 (ARM Cortex-A9), this approach was 5.7x
to 9.9x faster than closing and reopening the file for each read.

Since the switch to write_iter, fill_write_buffer() returns -EFAULT
whenever copy_from_iter() returns zero, even for an empty request.

Check the requested length before copying. Return 0 for an empty
write and keep -EFAULT if a nonempty write copies no bytes.

Fixes: 7fe1e79b59ba ("configfs: implement the .read_iter and .write_iter me=
thods")
Signed-off-by: Severin Ludwig <severinludwig@proton.me>
---
Median time per read cycle on each patched kernel:

CPU                 Kernel   reopen + pread [us]  0-byte pwrite + pread [us=
]
Ryzen 5 3600        6.18.39               9.7959                      1.273=
7
Ryzen 7 PRO 7840U   6.18.68               4.5991                      0.723=
7
i.MX6, attribute A  6.6                   26.667                       4.66=
7
i.MX6, attribute B  6.6                   46.333                       4.66=
7

The x86 tests used storeme, with five rounds of 100,000 reads per
method, alternating the order. The i.MX6 tests used two application
attributes, with three rounds of 22,460 reads per method. Each row
compares the two read paths on the same kernel.

I tested this with the configfs storeme sample. After a second
descriptor wrote 2, the first still read 1. With the fix, a zero-length
pwrite returned 0 and the next pread returned 2. A one-byte write
from a PROT_NONE page still failed with EFAULT.

 fs/configfs/file.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/configfs/file.c b/fs/configfs/file.c
index a4b5861..cd7f5b7 100644
--- a/fs/configfs/file.c
+++ b/fs/configfs/file.c
@@ -181,6 +181,7 @@ out:
 static int fill_write_buffer(struct configfs_buffer *buffer,
 =09=09=09     struct iov_iter *from)
 {
+=09size_t requested =3D iov_iter_count(from);
 =09int copied;
=20
 =09if (!buffer->page)
@@ -193,7 +194,7 @@ static int fill_write_buffer(struct configfs_buffer *bu=
ffer,
 =09/* if buf is assumed to contain a string, terminate it by \0,
 =09 * so e.g. sscanf() can scan the string easily */
 =09buffer->page[copied] =3D 0;
-=09return copied ? : -EFAULT;
+=09return copied || !requested ? copied : -EFAULT;
 }
=20
 static int

