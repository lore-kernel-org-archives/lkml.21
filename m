Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202194;
	b=bMvzk+YoQNcuESozZMt9HYvFge6k+8En+nDP5+nDyveeUs2qzBYMCf2cFJqtfPCeIbam
	 qwG/r8PBuaI5pdnjrrJY1OXaCLSEeUqT0GjISm4ImKEklQPuV1DBmdZ8iWjZmzXcu7vdI
	 imbTD0xfi4KzK+hrjXc4t5D96imYVjVO7BwigQihOO1wF+0XAJWJjoKVyqDMrgUhTBWST
	 693B7GQI5Bfl6dglbRvop5Ednwpyj9xJbQhtfhhwvLt+RT91k0SWpIiYNQq1aPX+qOBQL
	 +73qXaYhZVev3Qy3YaLvvX4pPNz6JwXlqN8RU5dyZ6Ab0RXBFCN4LVpuC3J5bqHwbEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202194;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ubFP/AhR+vWCtPM+b01/569xFBgeiNopbJXfyFmuTAg=;
	b=FXJLe2Lx9coxRdmwoxz1SWlXU5gq+H/CnOOJWpGrEYk5NtSFVP22RcFNiKDEHX8ZO5rT
	 MiJRYXC3ogNE/r3in5vEjV5M7jX9Pi5TvndxdePXeVQiU2KdVGuNO/9q+3EDhGQrN+Nam
	 4tlGZfHg3+59eqytL1HctPxeYzn0yqh9h+W/TgGoC83jZZbl53BnDNNGAdMeWLOVjepY9
	 19barSJF1IcOnrW7tZx354pzq+hKvTdhyFDdl6piy5NbO8F9VIycAPIOXVg/j+Mb+8wMx
	 qAgAgieNkywvR58Y1TfJ5ZsPi0CDSUhnNvJ+8rJjlL5EUnGRzDG6dc4jh+p9RQ3qsGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=BboVaRoL;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9566B606A33A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:03:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9566B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=BboVaRoL
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com [209.85.128.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id A517C3F1B2
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:03:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796202190;
	bh=ubFP/AhR+vWCtPM+b01/569xFBgeiNopbJXfyFmuTAg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version;
	b=BboVaRoLR0nWkyRM00ME+koNBPi/se8QvmL+MMVLYNW0r0fiyBA2yLSlCgK3hmByY
	 RZ/WwOkBIlpI+zN6wenR0F155xNcnw3XBpHw6X4a/uTNB/COEfP40WXgeyI0qpANSO
	 cpfUhg7jPs15VE3TdlkFM8lunlub9VopaoMWokkKtPgg1xos66GEyW1bj8JCKfmJdg
	 Gj5GqCUzBK2GLwGTuYu3QQiqWmM3MXpqsA3bAPAL//AfvBeBynWQIMGRAdxRP+XwVw
	 etepv0b1du3NU27NhybwsxgSJ1bi3QwVCjg8b5WDIDA0gh0ev3rjImpKeCHwJqIj5J
	 DvxFe51p70tQd3DT8Yi3/UK3nzUDVAjid6Ab2BEk8OzFjuKLlqtkTfzubNb8S/MJpa
	 R7SklaxyCwLyIggYxoPgy5UNyQHlqRX7/qXdB8YhpkKJ4X/TVS73jrlM7v2m88uuO5
	 SvBJwSoluwWbL2TbOpzZxU5Vj+GBQlRi44nF2EKkmQJtnQg+MfOHQobGXjgHBkC3bC
	 Kyy5U65OZtkSWkRrVhLb9LzsXArSdlNziFZZQf6daSepOQn2YQberGhWn27QhvfujO
	 IC2quAqQpj+AejOFn1IikufE/rXRSO2WAUiiy1KYYCYwyeeIxMwqkUrTVBB+uTsyXl
	 COOza/Zvl/Q69NbYtA5uhk5U=
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4ba078abd78so88908735e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 01:03:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202190; x=1796806990;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ubFP/AhR+vWCtPM+b01/569xFBgeiNopbJXfyFmuTAg=;
        b=RUK5ed/jum5T1Dmmoqzfq8xVCPootvHpCrI/LHQjybtT+rxnMwoXCM9BO9wJ1giclt
         KuYzpqA+X9r5lpEkcNQoUr47crrhMn9PklCv7QRgTesS4HTpmG7P3itoHhlzH2WAqOUt
         WyZsDHQavdm/iWD+HiVaZmHpRYOmMPHYdti1Ky5FsOxgFHig/wlNEtq3W53Ab3pGkll9
         gT0+AQXFtyTJwPrR+07IAckA2awBmNgPdT2hyDX+xJXCMpjOCunaGN9TCI6+n5Ao7bhx
         1kxyvp96vkdDJHU+o0Kzk10sLe+WfpL3xbgfFSJReVkG2e68Ybfxz+/KFZaGm9E6s6uz
         uxgg==
X-Forwarded-Encrypted: i=1; AL+hErFhj3UGAdQZGOiXv+Q/ut8lE8ikVLJje4LfXd9BIkO5MuksNwUBqFaDbL/+hEmP6OpSsAFNWex2Ipt/Zhk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8p02Go00jFotBXzxmgD6aOXxb+qD1g75HTHQUgqEyHObIHbAfs
	QA4/UfZ810dh3VCFjLwJYNOhVc/fwZJKzS1p88++TwPROe9NM0/1W2+KG+6HqcrZjx39ptVwzxI
	c//VzvadFHr6udm5l+s1KBtjfyKEJJtuI9x4jeY1m50VPW1VdVpZpdKdHU/1hXfEyYQKB2ex/bd
	X7fRzVCw==
X-Gm-Gg: AZFdTZdldBHGPfFZ78MrqXyaW6G2Ou3sHEQx9GOS/F1ZCn0pS72tck0SSSJlW4okRqy
	ake5F0WB4q4MjGsaQVaxNU6burNXePCr98KH6LEFIou9Cy1RXOmptHBLVBi2JCx/N/WMP06dZpd
	A79TyJ6p4JF6VWDJguEWqYlUYFhD10R0QCDnnz5t/g2cOLE6inJicIjEhoyWtWMPE0gvGuySF2m
	6F6LEy/rs1nG4oy/Mw0RMlqGEFo3SgICadBARJG11GfIahunVmDqJyDVrYG5gPG5zgOhlIkttLw
	QJNhCR4RM814n8KbPNbblc7gN6X8pqbs8p7drl9xLfOeodVacN87yR1EVKg4dRm9T4QsUQa0UrC
	Vbgx3k7gZ3zMm/I4Jbia88QTH10BgeLhAr4v+uKuG8xTuBvQh0kXl/EY08bAF1uaqGRu4U3+LEe
	fc9Sf58vwpFhNlbTPy81osOfMglfJn8zx3u3Zq9Y5ThJJ4giFRFu9wlNDEpQiOD7xQW7e/T0PI
X-Received: by 2002:a05:6000:1861:b0:48d:f99d:a0d3 with SMTP id ffacd0b85a97d-4abb8f8bfaamr82901886f8f.46.1796202190071;
        Wed, 02 Dec 2026 01:03:10 -0800 (PST)
X-Received: by 2002:a05:6000:1861:b0:48d:f99d:a0d3 with SMTP id ffacd0b85a97d-4abb8f8bfaamr82901834f8f.46.1796202189588;
        Wed, 02 Dec 2026 01:03:09 -0800 (PST)
Received: from t-14 (2a01cb000883230047e89f5bb6ff8494.ipv6.abo.wanadoo.fr. [2a01:cb00:883:2300:47e8:9f5b:b6ff:8494])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm51820139f8f.54.2026.12.02.01.03.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:03:09 -0800 (PST)
From: Fabrice Derepas <fabrice.derepas@canonical.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Fabrice Derepas <fabrice.derepas@canonical.com>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: dvb-core: bound section filter compare to the section buffer
Date: Wed,  2 Dec 2026 10:03:03 +0100
Message-ID: <20261202090305.3523178-1-fabrice.derepas@canonical.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

dvb_dmx_swfilter_sectionfilter() always compares a fixed
DVB_DEMUX_MASK_MAX (18) bytes of the current section against the filter:

	for (i = 0; i < DVB_DEMUX_MASK_MAX; i++)
		... feed->feed.sec.secbuf[i] ...

secbuf points at secbuf_base + secbufp, so the loop reads
secbuf_base[secbufp .. secbufp + 17]. The section-dump loop in
dvb_dmx_swfilter_section_copy_dump() only guards the section body
(secbufp + 2 < limit, seclen + secbufp <= limit, limit <=
DMX_MAX_SECFEED_SIZE), and a section can be as short as 3 bytes. It
therefore admits secbufp up to DMX_MAX_SECFEED_SIZE - 3 (4281) with a
valid 3-byte section, while nothing bounds the fixed-width compare
against the end of secbuf_base[DMX_MAX_SECFEED_SIZE].

With a 3-byte section placed at secbufp = 4281, the compare reads
secbuf_base[4284 .. 4298] -- 15 bytes past the buffer and into the
members that follow secbuf_base[] in struct dmx_section_feed. On x86_64
those 15 bytes are secbufp/seclen/tsfeedp (6 bytes), 6 bytes of padding,
and the low 3 bytes of the set() function pointer. The read stays inside
the vmalloc'd feed array, so it does not fault.

The bytes read are compared against section-match positions 3..17,
which dvb_dmxdev_filter_start() fills from bytes 1..15 of the userspace
filter. A local process that both feeds the stream and sets the filter
can therefore tell from section delivery whether those bytes match a
value of its choosing, including the low 24 bits of a dvb-core function
pointer (of which the low 12 are a fixed page offset).

Clamp the number of compared bytes to what is left in the buffer. For
every section with at least DVB_DEMUX_MASK_MAX bytes before the buffer
end the behaviour is unchanged. For a short section starting in the last
17 bytes of the buffer the filter positions past the clamp are no longer
compared (they previously ran against the adjacent bytes), so such a
section that was dropped on a spurious mismatch may now be delivered.

Found with AWP (https://github.com/canonical/awp).

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Fabrice Derepas <fabrice.derepas@canonical.com>
---
This was first sent to security@kernel.org, where it was judged not to
be a security issue and I was asked to handle it as a regular bug.

Compile-tested: drivers/media/dvb-core/dvb_demux.o builds clean against
base b6a9fa34ce41 (Linux 7.4-rc4) with CONFIG_DVB_CORE=y.

The out-of-bounds read was reproduced under clang AddressSanitizer on a
standalone user-space replica (the struct layout, the section-dump cursor
loop and the matcher), where secbuf_base[] is a separate allocation so the
index escape is caught: a 3-byte section at secbufp = 4281 faults one byte
past secbuf_base[] before the fix and is clean after, with the compare site
still covered. In the kernel the read runs past secbuf_base[] but stays
inside the vmalloc'd feed array, so KASAN would not flag it.

 drivers/media/dvb-core/dvb_demux.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/media/dvb-core/dvb_demux.c b/drivers/media/dvb-core/dvb_demux.c
index 290fc7961..498d88836 100644
--- a/drivers/media/dvb-core/dvb_demux.c
+++ b/drivers/media/dvb-core/dvb_demux.c
@@ -135,9 +135,16 @@ static int dvb_dmx_swfilter_sectionfilter(struct dvb_demux_feed *feed,
 					  struct dvb_demux_filter *f)
 {
 	u8 neq = 0;
-	int i;
+	int i, n;
+
+	/*
+	 * A short section can start near the end of secbuf_base[]; clamp the
+	 * fixed-width compare so it never reads past the buffer.
+	 */
+	n = min_t(int, DVB_DEMUX_MASK_MAX,
+		  DMX_MAX_SECFEED_SIZE - feed->feed.sec.secbufp);

-	for (i = 0; i < DVB_DEMUX_MASK_MAX; i++) {
+	for (i = 0; i < n; i++) {
 		u8 xor = f->filter.filter_value[i] ^ feed->feed.sec.secbuf[i];

 		if (f->maskandmode[i] & xor)

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
--
2.53.0
