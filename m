Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624735;
	b=ruHIg9RBFzJiJxElhIQyOGxcqaGr9uCzLQXewTcdiQbSItJt8rqfF6CXlU5e+Xdkcaey
	 4Y3uiXfQgHp/LlwAbVSGwhCg2Ung25SVadBum9Z6pxYBF3/KR2QaJfnFMdlNSYJMLERL+
	 EpAxYeiC3HbQlAgJn+wJvdNxEVBsMXHYPtg6+PeeY3bU7hOlIOQt1VfzzcD6rzkHGXf1M
	 waqjL8DnwWJequxzqc8xuSSujHaTcWk/A05LMJdLb0QhDn8fKmlNAWaFFKuayQ68lCJE8
	 zWTsDiDai0jVgOh9SnHY4DGQlOoteGV+YEL7fVdaJJo1zakPPa/LOCN8225E68XWPVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624735;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IEkoSi+xQV3Pe81KEBoMVHZwMgPnxFNHySz/ao3ZIh8=;
	b=HXoHVKGP5SAoqKOuGTa6A4lNQuI+VLsjsPyTR4rnovOWiJhyJLiA+rgtUnHNfrnrmgHC
	 sMKTyvzDzjFrqs3WJTM0B2xQBbx2aS2iqFBonvWtPQFuknSZ5V2MS0WO1XCrsoQJi83O8
	 HLZ7OfFjizhsoCJv61nwpdP3eaglUeyBsnARKeZg+a0AWQY/x5blWI/K6RwP6OSDHTAfF
	 aYDi7HV2b/nrJ+4uWErm+NxKti73JWmR9G1bg7Ac0FNDaJOFKd8W6TmXKwrqRgUWAJabF
	 /kSPRRRUQkKd0kFancXVRLniimGL2syyje2vkd5lpwzC1XOcfnrTJ1Ekfw9ngmoHfYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=QMzFaI0C;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=ZQkDYASl;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1582F606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:25:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1582F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=QMzFaI0C;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=ZQkDYASl
DKIM2-Signature: i=1; m=1; t=1796624734; d=talkjune.com; mf=PGIxYXVqMmhz
	b2c1ZWJxNzd2ajJkaHNjYWtmNzMydzNtdDdpbjVtYnprZzViazNrdndyZGFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:Cw43SWmG5rXS7kjk1E6I1snxTSRAzznjTshpvcCDIGlDnsEal7Mr
	lDUmbSfNJik17aZRIAVfejyuN/wMZbSe5058Z+48X54x3OUNOx48oCxIiUsstnw525RN3Ok+
	gbp0SHFVsF8ceBs4OCjMlINmrbf4fsyu7QqfZUOy2J0V6ZQonOhR9fnhVIz+8eEzB5SZwx5x
	WlwfY0CywdewXVpxbaAsZNBmJt65mn/dsavE1WJ3nGahus5uJXaY5IfhHZiQic1Zg/NpclnS
	c9Y37m2PyTziCD+US2bQA+tSfGLCgGlWw8u7+lBOcpWicc/RMGz5QhG+J+QYdmrs8KYa6Ezi
	hQ==;
Message-Instance: m=1; h=sha256:tXt546dnfK98wLLitPZlULkxdNzksmDDIMjjoizh
	Ac4=:Ipw0ojeh6IN67mKOA5axOEFv48NAOj4iGmxtVNNYXTk=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796624734; x=1797229534; bh=
	IEkoSi+xQV3Pe81KEBoMVHZwMgPnxFNHySz/ao3ZIh8=; b=QMzFaI0C0IUf7UKGP5ZTv5s5VEI
	37zQvLh9gq3HLd2VumFBF7SorKrztGhup/Yz1IkNl/1xDEQeL4kKHYZ059uAvYBgUqpZBU2VFff
	SmlNi7gA7ix+lKaqbtE5AD7Bl68griW9Ks0x3SoEWhcB9MNjhNWPBqXQtCSiMO0Q8tR0fzxpuAL
	BBf2UZkwcxnUpgzrGJPDpysYcrTdHvm0l8/t89SFY1KXJr+HAP8YzC+PpZFHutahJ4JjlfwV73b
	t9oPwD12ATZVuope+KqIsL7l/9Gi1R3sTPChjUVbxgzypjSzD/KNYObnjGKaHbuGx662AusLAiX
	Eg29yZf/TE25X0g==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796624734; x=1797229534; bh=
	IEkoSi+xQV3Pe81KEBoMVHZwMgPnxFNHySz/ao3ZIh8=; b=ZQkDYASl61anljIaraYqjbfYQ7U
	FHhpplAYinHoFErSeptdaKdlMKNchfPD2k+m9+YbJEjhgY8unIqfm9W1rO4LK7FwbU9NkAkuhW+
	myQmFxOIoXIFdSTJaKCeR4F7uw5RZgtZ+sE4yFjmeKh1y0+5ISfcPMbXIzurNyq57JT7CLkdKvu
	SjfSoTNOu+nSbj0Q/+Io2w9Y5AngmrC/vaveozv44r6IJCBUDhI+Kv5duXM4d8yB6XtMzSsbyJR
	YwOIsNDyZpB+g2c4C7fk9MiqVAeEcsNf2ADM+lENMPjdOIniXgK4iWdDz7IumQQSwoAJEa+0hkC
	mXlljkJ9svycF1A==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <h6ruXDc7EPx5bqGbX8XHMYhzdtb8cCoN3L5e@talkjune.com>
Date: Mon, 07 Dec 2026 06:25:29 +0000
Subject: [PATCH 1/3] fs/ntfs3: don't replay attribute updates onto the
 ATTR_END marker
To: "Konstantin Komarov" <almaz.alexandrovich@paragon-software.com>, ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org
References: <9ROauMEaWamI9pkChU3rnKhgV10ghDdQwDvE@talkjune.com>
In-Reply-To: <9ROauMEaWamI9pkChU3rnKhgV10ghDdQwDvE@talkjune.com>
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

check_if_attr() accepts a log record whose record_off points at the
ATTR_END marker of the MFT record, because CreateAttribute inserts new
attributes there.  The marker is only four bytes long and nothing after
it was validated by check_file_record(), yet UpdateResidentValue,
UpdateMappingPairs and SetNewAttributeSizes call check_if_attr() and
then use the marker as an attribute header.  With a crafted $LogFile
this writes past the end of the MFT record buffer during mount:

- UpdateResidentValue with equal redo and undo lengths only checks
  attr_off + dlen against attr->size, which is read from the four bytes
  after the marker, and then copies the redo data to attr + attr_off,
  up to 64 KiB past the record.
- SetNewAttributeSizes stores the new sizes at offsets 0x28-0x47 from
  the marker, past the record when the marker is near its end.
- UpdateMappingPairs reads attr->size from after the marker before the
  check, so used - record_off - asize can wrap in the memmove() that
  follows.

KASAN on mount of a crafted image (UpdateResidentValue):

  BUG: KASAN: slab-out-of-bounds in do_action.isra.0+0x12e6/0x9a60
  Write of size 8 at addr ffff888003cf1c10 by task init/1
  Call Trace:
   __asan_memmove+0x3c/0x60
   do_action.isra.0+0x12e6/0x9a60
   log_replay+0xcf97/0xd9a0
   ntfs_loadlog_and_replay+0x3f3/0x510
   ntfs_fill_super+0x122f/0x45d0
  Allocated by task 1:
   __kmalloc_noprof+0x193/0x450
   mi_init+0x81/0x110
   mi_get+0x6a/0x220
   do_action.isra.0+0x2214/0x9a60
  The buggy address is located 16 bytes to the right of
   allocated 1024-byte region [ffff888003cf1800, ffff888003cf1c00)

DeleteAttribute already refuses this case locally.  Add
check_if_attr_hdr(), which also requires a real attribute at
record_off, use it for the three operations that read the attribute
header, and validate record_off before UpdateMappingPairs reads
attr->size.

Found and written with an LLM coding assistant.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 fs/ntfs3/fslog.c | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index dc8c698621..6d40dc26df 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -2926,6 +2926,22 @@ static inline bool check_if_attr(const struct MFT_RE=
C *rec,
 	return o =3D=3D ro;
 }
=20
+/*
+ * check_if_attr_hdr - check_if_attr() for operations that use the attribu=
te
+ * header at @lrh->record_off.
+ *
+ * check_if_attr() also accepts a record_off that points at the ATTR_END
+ * marker, which is where CreateAttribute inserts.  The marker is not an
+ * attribute header and check_file_record() never validated what follows i=
t.
+ */
+static inline bool check_if_attr_hdr(const struct MFT_REC *rec,
+				     const struct LOG_REC_HDR *lrh)
+{
+	const struct ATTRIB *attr =3D Add2Ptr(rec, le16_to_cpu(lrh->record_off));
+
+	return check_if_attr(rec, lrh) && attr->type !=3D ATTR_END;
+}
+
 static inline bool check_if_index_root(const struct MFT_REC *rec,
 				       const struct LOG_REC_HDR *lrh)
 {
@@ -3445,7 +3461,7 @@ static int do_action(struct ntfs_log *log, struct OPE=
N_ATTR_ENRTY *oe,
 	case UpdateResidentValue:
 		nsize =3D aoff + dlen;
=20
-		if (!check_if_attr(rec, lrh))
+		if (!check_if_attr_hdr(rec, lrh))
 			goto dirty_vol;
=20
 		asize =3D le32_to_cpu(attr->size);
@@ -3499,10 +3515,13 @@ static int do_action(struct ntfs_log *log, struct O=
PEN_ATTR_ENRTY *oe,
=20
 	case UpdateMappingPairs:
 		nsize =3D aoff + dlen;
+		if (!check_if_attr_hdr(rec, lrh))
+			goto dirty_vol;
+
 		asize =3D le32_to_cpu(attr->size);
 		used =3D le32_to_cpu(rec->used);
=20
-		if (!check_if_attr(rec, lrh) || !attr->non_res ||
+		if (!attr->non_res ||
 		    aoff < le16_to_cpu(attr->nres.run_off) || aoff > asize ||
 		    (nsize > asize &&
 		     ALIGN(nsize, 8) - asize > record_size - used)) {
@@ -3535,7 +3554,7 @@ static int do_action(struct ntfs_log *log, struct OPE=
N_ATTR_ENRTY *oe,
=20
 	case SetNewAttributeSizes:
 		new_sz =3D data;
-		if (!check_if_attr(rec, lrh) || !attr->non_res)
+		if (!check_if_attr_hdr(rec, lrh) || !attr->non_res)
 			goto dirty_vol;
=20
 		attr->nres.alloc_size =3D new_sz->alloc_size;
--=20
2.53.0


