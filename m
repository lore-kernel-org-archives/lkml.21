Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817010;
	b=gAiUn5DIEmYm5SbMBTak8c7rnqrTz4cFVBDSIgcuF+i2OTra0oVd5q7iJNH/iEsT+kEJ
	 SIY+b2eprzKI66id5NCMMIfEI1KdLltG7J9r9W32eXXrOgmA98o6Ead9z4KlJMwct8akp
	 0xNxb4LJ9bP2y+eCUvEg70hEpwDKDhyhR36qZVoOVupx7rPEl50BRNLGW9PkzVSOU0Bt1
	 EeyziaPioipmvzVjyv7b4kXE3SRR+eyzwSeHLV5gIGOmNyvuYFM5UR1aQyUGLVIxd2kD6
	 7zJFvjY8c+GxLmIF6e29mbg2fnX0YTKnD7fyNGKJwG35OTxUwOG76ZJ2mr/ybQxYJeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817010;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=S1p4UEOCEARk3YcP0ynqQWThvX8tYa4RR6VD8YAfl2E=;
	b=HyUDUTjzVZ64u+Fme6ltTnqTsC/cYb8KMkZcA+BzACdJ2BdtmiRLr2QGlZG1cZ5I1rhe
	 gWUK9gfezzNC08UIMh2iKPhryIP5hkt6+sNHYoIkDpBhHcPQiktpYoNWDxHWAZouH+d2l
	 FUutA+XE/VaIW9O/oH7dPKh72wYGzadTKFV6FdrEECNCYjpFaQzeRD4SyxCKfQpYmYkf6
	 85tGd3g1/X1eO4Y4wS5+joz4rXHqHErGKZAFVd3jLaynOaTHywSDyb0bhu9Ub5OgOQI2j
	 Y6TgTmlAV+5WB2B2FvdaVy1qH1pvC6Rhg51ulPc+Ie5/q9EQSG/wOPb34rqqG4ZJIaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=PZWwPQ7U;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=G3jARLFW;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E45BC606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E45BC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=PZWwPQ7U;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=G3jARLFW
DKIM2-Signature: i=1; m=1; t=1796817009; d=talkjune.com; mf=PGIxYXVqNHpi
	Mjd3dWVndWsydTVocWx3Z2hhaHphdG40ZzU2b2t4ZnFpaXU3NDVuaG0yeXFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:Mp2jK9Pfm8KcaTM/YiepzcW/37bjF8XUBQjcIvHBA6g5cY02ET9D
	nYhnd1mWB+qd+tGX4CVIUZhohOuHjgbUIEzt6Jt/SOfh3TkIFC9CjgYnVlfkb7ofkzLLIN9b
	OIuGwIhkKtj/lIlW1l3Febp2RunxS8x6mO+R/NpC16Fx1ZYa6MbAeLwDyOZBShQZ7zGjelWX
	heESSCZqzDxwSxuC7C6ecBeX0xowb4O7KnOovjZGDD/Z29PH3pfzzc+SjW9Z3IOweJa85+jx
	cZ/fnt1HbHus0zIKRW6etPuOIhiGZVKVApMmOZlMe2w2zaVua3GfpYl3KEnhFII7qgmMZ3H+
	tg==;
Message-Instance: m=1; h=sha256:mR04F5bDjr2Ju1pwLkrTi5/63IQL8kVrvhLjF1VI
	2Yg=:hnFvGromADLOQC6lMAlHzpL0Tnwm0Tyjv2MIDw1ZHPA=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796817009; x=1797421809; bh=
	S1p4UEOCEARk3YcP0ynqQWThvX8tYa4RR6VD8YAfl2E=; b=PZWwPQ7U3L9VQSwFsd5vI3dhfRr
	AtfPvBBKTu29vGF5FwYKeqFG9PApQlHQ37wdalEUga+RtIVDhnIgBpS6sug+inwx1kHpZkvD33m
	zl3JmT9NyYWUMYbOTRH4ss8xHsn8e9N3H7ifg4oC6oB7kMXKOxUE35TND49i7Ak8vgIRHjVKDB5
	C0HdY4hRSIm9eovralMl6yneCXJRoHWzAJGytJLujBc5kGuSyKfyxJXnrwlcXL3AlcVWYfPV6iG
	HBgVyJu5GmZjl7Xrpx4fv4W6I2MG/haJ2qZFf4dS5Z0wzdyBFdpi5z4nEsLYwLDnMs1AWmUja7T
	fhcBsHFCDXolYqw==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796817009; x=1797421809; bh=
	S1p4UEOCEARk3YcP0ynqQWThvX8tYa4RR6VD8YAfl2E=; b=G3jARLFWi/uwmLX2y9DOQm4y0sA
	4/ueFFX3UL/ZjOpsnw4nITLSBrZdkgqa48nJSJeuzZPJmkU2hSwJj+qOOLPW/JrlC550oIimwoH
	veNlkMcni8zQxiymx19lacyvQrEd00fMEhMN2PLPch7OY/IVNDJwPYZjmmRMA/jWRJW+DwGYnAr
	16VAglrZ2Q6rPcHz8Fl2SlOVhzpTpNIHDRZRMfPSLPNEZITvXzNmhQ7TU0X7bj9DJJprGABpiwT
	h20/kNoumfMMyzLSw+W+YFugIRTh/HLzUIITXJqfbMNfHUD9PpoUIwWrk7W+poLpnrP0NzAxKaz
	W7V9pWGa384beDw==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <M1b2AVfimC8OSBbYpkNVSsTW3sntu2Gu3Umd@talkjune.com>
Date: Wed, 09 Dec 2026 11:49:59 +0000
Subject: [PATCH v2 1/2] dlm: check the slot count of a status reply against
 its length
To: "Alexander Aring" <aahringo@redhat.com>, "David Teigland" <teigland@redhat.com>, gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
References: <DxEeQKDWrzNCkaCZiHwuriIndO4KvFQlKqnb@talkjune.com>
In-Reply-To: <DxEeQKDWrzNCkaCZiHwuriIndO4KvFQlKqnb@talkjune.com>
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

dlm_slots_copy_in() takes rf_num_slots from the low nodeid's status
reply, which receive_sync_reply() copied into ls_recover_buf, and walks
that many struct rcom_slot entries after the rcom_config without
checking them against the reply's h_length.  rf_num_slots is a 16-bit
value from the wire, while ls_recover_buf is DLM_MAX_SOCKET_BUFSIZE
(4096) bytes, room for 251 slots.  When no listed slot matches a member,
the search for that member reads every entry: a reply that claims more
slots than it carries reads past the message, and one that claims more
than 251 reads past the end of ls_recover_buf, up to about 1 MiB with
65535.  If an entry there holds a member's nodeid, the 16 bits after it
become that member's slot.

In addition, dlm_slots_copy_in() previously read rf_generation and
updated ls->ls_generation before checking that h_length covers struct
rcom_config or validating num_slots and the slot array length.  Because
dlm_recover_members_wait() ignores the -1 return value of
dlm_slots_copy_in(), a truncated or malformed reply could overwrite or
zero ls->ls_generation even when rejected.

receive_rcom_status() sends a struct rcom_config and as many slots as it
counts in rf_num_slots, so a reply from a correct node always carries
them.  Check that h_length covers struct dlm_rcom + struct rcom_config
before reading rf fields, and validate num_slots and the full slot-array
length before updating ls->ls_generation.  h_length itself was checked
against DLM_MAX_SOCKET_BUFSIZE when the message was received.

Found and written with an LLM coding assistant.  Tested with KUnit
tests on UML with KASAN that pass crafted status replies to
dlm_receive_rcom() and then call dlm_slots_copy_in() as
dlm_recover_members_wait() does.  On the unpatched tree a reply that
claims 252 slots triggers:

  BUG: KASAN: slab-out-of-bounds in dlm_slots_copy_in+0x39f/0x680
  Read of size 4 at addr 0000000080417000 by task kunit_try_catch/28
  ...
  The buggy address belongs to the object at 0000000080416000
   which belongs to the cache kmalloc-4k of size 4096
  The buggy address is located 0 bytes to the right of
   allocated 4096-byte region [0000000080416000, 0000000080417000)

With this patch that reply is rejected, as are replies truncated before
struct rcom_config, replies with zero slots, and replies that claim a
slot more than they carry, leaving ls->ls_generation unchanged; replies
that carry their slots, up to the 251 that fill ls_recover_buf, give
each member its slot as before.  Not tested on a running cluster.

Fixes: 757a42719635 ("dlm: add node slots and generation")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
Changes in v2:
- Check that h_length covers struct dlm_rcom + struct rcom_config before
  reading rf fields, and validate num_slots and the slot-array length
  before updating ls->ls_generation, so rejected or truncated replies do
  not mutate lockspace state (pointed out by Sashiko AI review).

Link to v1: https://lore.kernel.org/gfs2/8Wou33pbXLpsi12pXeaaT4Qu4pJC63XbLc=
IW@talkjune.com
 fs/dlm/member.c | 27 +++++++++++++++++++++++----
 1 file changed, 23 insertions(+), 4 deletions(-)

diff --git a/fs/dlm/member.c b/fs/dlm/member.c
index 3a1c558ce..d7600260e 100644
--- a/fs/dlm/member.c
+++ b/fs/dlm/member.c
@@ -102,11 +102,34 @@ int dlm_slots_copy_in(struct dlm_ls *ls)
 	struct rcom_slot *ro0, *ro;
 	int our_nodeid =3D dlm_our_nodeid();
 	int i, num_slots;
+	unsigned int len;
 	uint32_t gen;
=20
 	if (!dlm_slots_version(&rc->rc_header))
 		return -1;
=20
+	/*
+	 * ls_recover_buf holds the reply as received, h_length bytes of it.
+	 * The config header and every slot the reply claims must be inside
+	 * the message before updating lockspace state.
+	 */
+	len =3D le16_to_cpu(rc->rc_header.h_length);
+	if (len < sizeof(struct dlm_rcom) + sizeof(struct rcom_config)) {
+		log_error(ls, "%s message too short %u", __func__, len);
+		return -1;
+	}
+
+	num_slots =3D le16_to_cpu(rf->rf_num_slots);
+	if (!num_slots)
+		return -1;
+
+	if (len < sizeof(struct dlm_rcom) + sizeof(struct rcom_config) +
+		  num_slots * sizeof(struct rcom_slot)) {
+		log_error(ls, "%s num_slots %d too large for length %u",
+			  __func__, num_slots, len);
+		return -1;
+	}
+
 	gen =3D le32_to_cpu(rf->rf_generation);
 	if (gen <=3D ls->ls_generation) {
 		log_error(ls, "dlm_slots_copy_in gen %u old %u",
@@ -114,10 +137,6 @@ int dlm_slots_copy_in(struct dlm_ls *ls)
 	}
 	ls->ls_generation =3D gen;
=20
-	num_slots =3D le16_to_cpu(rf->rf_num_slots);
-	if (!num_slots)
-		return -1;
-
 	ro0 =3D (struct rcom_slot *)(rc->rc_buf + sizeof(struct rcom_config));
=20
 	log_slots(ls, gen, num_slots, ro0, NULL, 0);
--=20
2.53.0


