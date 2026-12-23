Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038208;
	b=YoLQVpYeqYVAi3fIis8XifybSjsiIZZ5onffTDoyoUCVqOxJzE3kFJ/Uoq7TrJKLdvJT
	 PT11g1sNo8ObuKy7lNaVNtUvZyYsgq/y48vVrgRBCItJJ7KklCMFvAW+LBhz2zU1xZr7R
	 +Wcdh/3i8281m/+P7lgomiFhBSNhU3ZIcgfNtLcLIW5tD7fVCw9Ens+zdJ4NkWLlv9ldc
	 Kw4mnYZmhSCtNOv9h+E01V7rhr8Q8T6VP24g/F8vvE+C+jCgwP7vnv1Min5H9JJXYSFr+
	 VgmebStdgxew18EFOSKiGjx6800R/ILl2LNsh3Fx+nzZe52k+RMt9JL6OU9G4NLIUpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038208;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JdfQa0hn9G5sgftnhxIusY81fnSplslEpYZvwjP6iJc=;
	b=dSV80E+kHLcEhszjAuJ51arWGe86GRHIqSiBSAOLYNrbEx+5IxdJlC+o3xuV9TfM1jpe
	 2Sd8/mWOzIUWBAR2qhOvZEJoiluslo+M59QML0OBUz/crj67Pl1JnswViLFGwya0gpwpo
	 whOFtZz0XF3ZoAR/4gg/+ORrm27PAmzJh7TQQVD/BdHB4pgtuHlkXHtdW68Zh2MkMVj8f
	 +DKmHN39HCGq+ZNFc5wWPvlC2useORuRO9QUwfxzG0Z6GShfdslw+uaZ+C0UnB4kpzHOK
	 WaqDqlmR3XuEWMK3dvUSoTYho8wIbBqizCHFtxh9R5oHm+E7vSBAw1sZzqFt5D0sHJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=AMMJcyTK;
	arc=none smtp.remote-ip=109.224.244.17
Received: from mail-24417.protonmail.ch (mail-24417.protonmail.ch [109.224.244.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A9E9606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A9E9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=AMMJcyTK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798038195; x=1798297395;
	bh=JdfQa0hn9G5sgftnhxIusY81fnSplslEpYZvwjP6iJc=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=AMMJcyTK/8IjPdg/BAgM6WsEOj9FVcJ6Tp8pigiAQARXZOe4EmBm5bkmYPTqbZJLv
	 NkxC/+TdWqBznxG4HFoR15+QP5CdHz4XS6yXlgRCruBIB4mmjuMUhZnNt4pxOarlik
	 Ieqo4XoCEoSSiO9ZHms3LwZB+2u7BGRKoGscBpCrNmhBcRIP69glN0uP12/cok47RE
	 pVy6LwMGFxEs3qGQTuBlsbhFGwML+jFULLNKu1vX59NO3HX4tzq4T58o2s/5Qs7XqY
	 2hdxayeOTCE0onMxUcjIm83BSkjJ5UIw2C8AV1KBoSYxJW0xqqBsYQb9LnEIBEtdWr
	 at/DPm4IiuXzw==
Date: Wed, 23 Dec 2026 15:03:08 +0000
To: Mimi Zohar <zohar@linux.ibm.com>, Roberto Sassu <roberto.sassu@huawei.com>, Dmitry Kasatkin <dmitry.kasatkin@gmail.com>
From: Ryan Prinz <rc4d5a@protonmail.com>
Cc: Ryan Prinz <rc4d5a@protonmail.com>, Eric Snowberg <eric.snowberg@oracle.com>, linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] ima: fix OOB read of restored digest fields in ima_show_template_data_ascii
Message-ID: <20261223150247.2803424-1-rc4d5a@protonmail.com>
Feedback-ID: 190731814:user:proton
X-Pm-Message-ID: 0bbb3483618104fe5a6669c22084de8e89b2a02c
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

Restored measurement entries (the CONFIG_IMA_KEXEC handover from the
previous kernel) copy template field data verbatim from the handover
buffer without content validation.  Rendering an entry through
ima_show_template_data_ascii() assumes algorithm-prefixed digest
fields contain an "<algo>:" prefix.  With no colon, strrchr()
returns NULL and the pointer is advanced to 0x2, faulting the
task; with a trailing colon, the pointer lands one byte past the
allocation and buflen wraps, reading heap memory beyond the field.

Normal runtime entries always carry the prefix and a NUL, so only
restored data can hit this.

Return without rendering when the colon is missing or the prefix
does not fit in the field data.  Well-formed fields render exactly
as before.

Fixes: 4d7aeee73f53 ("ima: define new template ima-ng and template fields d=
-ng and n-ng")
Signed-off-by: Ryan Prinz <rc4d5a@protonmail.com>
---
The fault occurs while the reader holds ima_measure_mutex, taken at
open in _ima_measurements_open().  The faulting task dies without
releasing held mutexes: with panic_on_oops=3D1 the kernel panics; with
panic_on_oops=3D0 the system keeps running, but subsequent opens of
the measurement files block on the mutex until reboot.  Measurement
stores are unaffected; they take ima_extend_list_mutex.

Reproduced on a KASAN kernel by rendering both malformed shapes
through ima_show_template_digest_ng(): unpatched, the trailing-colon
field produces a KASAN global-out-of-bounds read of size 1 in
ima_print_digest() and the no-colon field a null-pointer dereference
fault that kills the reading task; patched, both fields render
without incident.

AI Disclosure: An AI assistant was used to assist with the
analysis and testing. I have verified the issue, the fix, and the
test results myself and take responsibility for this contribution,
per Documentation/process/coding-assistants.rst.

 security/integrity/ima/ima_template_lib.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/security/integrity/ima/ima_template_lib.c b/security/integrity=
/ima/ima_template_lib.c
index 9bd80ca1159a..75d177a89de5 100644
--- a/security/integrity/ima/ima_template_lib.c
+++ b/security/integrity/ima/ima_template_lib.c
@@ -88,6 +88,10 @@ static void ima_show_template_data_ascii(struct seq_file=
 *m,
 =09case DATA_FMT_DIGEST_WITH_TYPE_AND_ALGO:
 =09case DATA_FMT_DIGEST_WITH_ALGO:
 =09=09buf_ptr =3D strrchr(field_data->data, ':');
+=09=09if (!buf_ptr || buf_ptr + 2 > field_data->data +
+=09=09    field_data->len)
+=09=09=09return;
+
 =09=09if (buf_ptr !=3D field_data->data)
 =09=09=09seq_printf(m, "%s", field_data->data);
=20
--
2.51.2

