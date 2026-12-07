Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625002;
	b=j15sczGmxEAVLGkINcGw2kQL6Wr3lYc7ZY+zjqF2IGgT1PiELK3RXi8nC5mwVximxNJK
	 47woLrSqriCOciPwEFA4N1LAlXcUAUWG4O3oNdREXx4NZUNIC8KaT+qS97liiYt+HEgXK
	 3Rkqhz8EtoJ/ExNo/ktfVb7SKlEA9uJ65WK9mjbhkGpjogVzxxthTXuMb51s6+3VYdqP4
	 J3EmoLrkwj60LAK7OcA4K2ic0TdobdEQH2tSwdvxkBhuRuECO+9WAL3yCTQ4x1KiwWhLd
	 qsVlV6LHppdSSzuD6BbQKWW3ByQKQ8Tox5TAjo7hVC9qCZXS2tQyBOOKmEgx8YtRtMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625002;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FINh2OomA6jDl5Gcdpz1ltLhbe2i2XKizhXXdv/xxjI=;
	b=hpqkYigk0GEtyuAnb6tQ9B8Lrwi9lt0k8DFCWkExD93S2HlGlCx1K0g+jn2cisRNzWD3
	 Pq8+bP6jFFAo9qTOZ/CMx4XchDZfgy9aYOEHx9ReLKgn9TqgSibdoPy/pDtqDHvQkDlJp
	 mLFxWWJE3LjuvmyPII/s4PWgIoW3le/pOdhPXg1vWJudytRUBMnrtVK5/2mYu9tRIBew8
	 roAFpCqxAQxZM5gUDMTUaGMQv4HTq4SXz2gQGKWvCBcmuoVnISIRTuXXDZQr5a/CKfBye
	 X6GRwTWvLZfxSd9d3ObvXqJdj1V3V6IFiWFBHtiw0SvUl4pU82kcGswZ18sYMQZ60pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=KapHWimb;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b="bFBRR/WH";
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1EEB606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 06:30:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1EEB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=KapHWimb;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=bFBRR/WH
DKIM2-Signature: i=1; m=1; t=1796625001; d=talkjune.com; mf=PGIxYXVqMjI0
	c2x2b253eWU3cXhma3hwYXd6eXNmejdxbmg1NzZ6d3U1ZjJpMmp4ZjZvb3FAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:GJs+zlKdfYvmxbWlo7R1sT6HOoJEWykBgX14NASTPuWlkD5Qayuc
	r0vXjobOK/HFmOLgRtBXphh+Fu8PPmf9XrG/1tS2I7CnhMo+KHJ/Yhc/seb9qQSM7y3+ZbF8
	JOG/kCZ/KWef9v0O8gk1Z3eKYVPveEDw5PAIjzrj+vPMwn8KP67tbfrdWCNdxLa3yLi14aur
	spmmHmhEgeWfVu/QVhcXBDFcC1AKIFyNkN7iCqxKcGTIDyFEcWkNfv3ba7kJYMWu4Q44o7Xk
	3gqanV+FNTX4mGEkbSt3CKdLCdOkyIlPitx8++3adMA3MEj0P4iZBCwedcWFXLN94ynTjiQn
	9A==;
Message-Instance: m=1; h=sha256:rZcHObGdpWwDWIKfA43DCCh5Q16JzWrOrDB5saed
	7fc=:Bfv+9h8Ij6A7J6pPhmmiONn/As+/arDDgrNoUFLnCOc=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796625001; x=1797229801; bh=
	FINh2OomA6jDl5Gcdpz1ltLhbe2i2XKizhXXdv/xxjI=; b=KapHWimbUkXP6AL/1fMQQtmUoGt
	QR30NWmSYJYiBUPqd7AjXdEtYCNuGfRuxys61JZiwPlkvAzUgkp+ThqgTsOvqG7Zbsf3NG8m1Ik
	j1xwEATDpGg9I7+UNvJTiJ6Mznaw0vo3Ly+T2oU8pChiPu5UOsJGn4A4WvX7kpHM6S/qVdiootB
	Kcc+o3pKj6IuF7Y+8o3k7/zcxPTAVeIVTQjzKkVnVDSqi07eZ5W466STOOR2BSzRgPelV/zB28n
	UXhjBFA2WBmUjKs0rIbhojmmveh+LUu1c5soYXSa/qRRz3wI/ctQI1dnInxQyop1INW4LqLmQms
	8PuPAdY8lSgW6mQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796625001; x=1797229801; bh=
	FINh2OomA6jDl5Gcdpz1ltLhbe2i2XKizhXXdv/xxjI=; b=bFBRR/WHhZBA1V8GiTRSYt8f7Gt
	qGaAKkh19caDumx1YJFG8KY9kh7pFy03vNsKDmL6ZH9x0AVpSKy/bR5/3FV81okkGxSFmOUwoAB
	dX5L5Ln+owtWK7VVB1eQZweOj3KHqhopZgBE9hi8733aA85wd6MG8/lCfheTbE1J98XW5/lW4FD
	wFX5i0ICAXI+jpBgayJ2EMdlv2+3sJaEybkA56FXEUgaiTfWFBvbs1KHTG5uxTlDKmgiTveNaJX
	JPUDGKoEe7vqtDhKWb6O89abOBr1duIAmTftInICZm9go0bBdWsE0KfXsz/L5lYSBR+GODQ7OFS
	ufmCwgzs1Dl5Scw==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <uAPqNHSkRPp2oPkctZywgqO0ciCzxaZxUShu@talkjune.com>
Date: Mon, 07 Dec 2026 06:29:59 +0000
Subject: [PATCH 3/3] fs/ntfs3: read DeleteIndexEntryAllocation entry size
 after validation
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

DeleteIndexEntryAllocation reads e->size at ib + attr_off before
check_index_buffer() and check_if_alloc_index() have validated
attr_off.  attr_off comes from the log record, so the read can land up
to 64 KiB past the index buffer that was read for the operation:

  BUG: KASAN: slab-out-of-bounds in do_action.isra.0+0x7633/0x9a60
  Read of size 2 at addr ffff888003dfb010 by task init/1
  Call Trace:
   do_action.isra.0+0x7633/0x9a60
   log_replay+0xcf97/0xd9a0
   ntfs_loadlog_and_replay+0x3f3/0x510
   ntfs_fill_super+0x122f/0x45d0
  The buggy address is located 16 bytes to the right of
   allocated 4096-byte region [ffff888003dfa000, ffff888003dfb000)

Read the size only after the entry has been validated, as
DeleteIndexEntryRoot does.

Found and written with an LLM coding assistant.

Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 fs/ntfs3/fslog.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ntfs3/fslog.c b/fs/ntfs3/fslog.c
index f2859d0872..10ac25f840 100644
--- a/fs/ntfs3/fslog.c
+++ b/fs/ntfs3/fslog.c
@@ -3773,7 +3773,6 @@ static int do_action(struct ntfs_log *log, struct OPE=
N_ATTR_ENRTY *oe,
 		ib =3D Add2Ptr(buffer_le, roff);
 		hdr =3D &ib->ihdr;
 		e =3D Add2Ptr(ib, aoff);
-		esize =3D le16_to_cpu(e->size);
=20
 		if (is_baad(&ib->rhdr))
 			goto dirty_vol;
@@ -3785,6 +3784,7 @@ static int do_action(struct ntfs_log *log, struct OPE=
N_ATTR_ENRTY *oe,
 			goto dirty_vol;
 		}
=20
+		esize =3D le16_to_cpu(e->size);
 		e1 =3D Add2Ptr(e, esize);
 		used =3D le32_to_cpu(hdr->used);
=20
--=20
2.53.0


