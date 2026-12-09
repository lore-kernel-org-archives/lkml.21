Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.204.81.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796860317;
	b=U9HdKybd9nT53Az9PnHHFcnZ7ErzKFDNDSgOKyoYNwNMfiIwFoPll8YsOqyradP05nwa
	 0DMpJo4amtZpYr0URWZyNJO3QrpZ6p0CnvmQHhFOlCmNYPtEY7Jh1Z7MzJoI5PqCaE8qN
	 LCxxpMtHUVXif+x/2ZnVhQ8YMz6USSbHvO1sS77np1c1vjITIwnTIse4NRWuogYxZnt7T
	 ah2Of4+GguXhN25/FENnvSyj9i6bP4dD2IkYCCkFj1pKupnSM+VPWS9WZGEcOarZ5j5/N
	 8YCB5qCd99daFtx725PbkvSgeUSs65X5rYyPOsHHX2aSzEoZNo51Q+Itot1TsXxrcng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796860317;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:X-CMAE-Analysis:
	 Feedback-ID:X-SECURESERVER-ACCT:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=G9GwjP1n+5aW/+jCvP1h7w7bFauWyEWxkPada416+40=;
	b=sByTh3m3asMqD4T6j/RNFQ0FcwZ+VYL8THrQ3uVIS4qrvV+qhvij62vijpAc2y4fYWjP
	 B/OB88jg4hdOvToQB/cIafLg4pGphTxBhtSXsM8iDL4rVucpgvV26DKYgTqksUUy6aXCt
	 dY3Vbl5pZ8AV7yQOHPF4wTDZSGKyNszrhQOYK0psvmSzEbWzSl0DmHOEzK1VwURXrNmk3
	 +kh30ohEkFBMO7dph1JT9hPmJN0UKTuh0T6kXgQ2/WuEZcwwa9ZSTybaVdL/dm74aq/yV
	 vqJrajA3bsTVgaBa4th+a7OSEb3+aOjxi7eTxrBnhAjeSmTOGHFgGHbM5aSIoGK1B2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=squashfs.org.uk;
	spf=pass smtp.mailfrom=squashfs.org.uk;
	dkim=pass header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b=g8KYvAfa;
	dkim=pass header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b="dY0RCF/T";
	arc=none smtp.remote-ip=92.204.81.216
Received: from sxplsmtpa04-08.prod.sxb1.secureserver.net (sxplsmtpa04-08.prod.sxb1.secureserver.net [92.204.81.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79B4606A682
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 23:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E79B4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=squashfs.org.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=secureserver.net header.i=@secureserver.net header.a=rsa-sha256 header.s=secureserver2 header.b=g8KYvAfa;
	dkim=pass (2048-bit key, unprotected) header.d=squashfs.org.uk header.i=@squashfs.org.uk header.a=rsa-sha256 header.s=secureserver1 header.b=dY0RCF/T
Received: from avalon.fritz.box ([82.69.79.175])
	by :SMTPAUTH: with ESMTPA
	id bRQyxPP7vdr08bRRsxFYQi; Wed, 09 Dec 2026 23:51:49 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=secureserver.net;
	s=secureserver2; t=1796860310;
	bh=G9GwjP1n+5aW/+jCvP1h7w7bFauWyEWxkPada416+40=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g8KYvAfa5ANV6ff5LM0a4nA/RGZoTWNNc+TPCwEqo2j6pDA8ruyXAUNEqDjAOSbSh
	 fGZdRTnvttCtvDqfNTSpmv2gAZp3ChkhbwwG3EbAcVAM+aBGwLIVkKYnToWcy25pvd
	 Lil+tsd5ZdV/08fUNPVkWIGqg6S0L/z1l8Kpn8URvh4LJ6Leo7mOA1GbBaWbfhVeom
	 hQ2CBX/zzLthWgvoTqudtKcrXQPCbWG+4A4JslgBp3VwUDfWR8V/AblbwVHTOm7jGc
	 M937mGL7KQ/SsWBebtKwlKImafJs7uAHQ1zMAV95KvWRRtdwFVkRgLfkeZsEobsBDX
	 8OGuP0g/lrxKQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=squashfs.org.uk;
	s=secureserver1; t=1796860310;
	bh=G9GwjP1n+5aW/+jCvP1h7w7bFauWyEWxkPada416+40=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dY0RCF/TOWDLTRhdG4KUOQjODIEl1bqhukt1LeoTdB80Prb7JYu35V1pnBwDZZXxQ
	 XkRggHwNj9WxQ2fNOvCfFxQ+qttdos6WGOgWm4XvguLeUfWRQAiNYhVoxtHBCcZANy
	 y/+0e1gfkzYWW/gzghGr9mhle5H7amyH5iXn9ESm0COn0U0kkY74HkT7xYn41Z7Wm0
	 86ja737MgPmHNPgq06XvZ4cZ0GEhCAeit1KoMQ6I4RZFZ2fy1I16rqSt8i2yu0J3CP
	 ezmWXk4KqT2ZMKcI5MeIU8gd72i9g6OiRBy3SKHgHA57S9O/Uv1sfx1MZonQsgBvlF
	 gYUJP7iCJSuKw==
X-CMAE-Analysis: v=2.4 cv=OJiyTiaB c=1 sm=1 tr=0 ts=6b19e996
 a=84ok6UeoqCVsigPHarzEiQ==:117 a=84ok6UeoqCVsigPHarzEiQ==:17 a=FXvPX3liAAAA:8
 a=novXQP1oP690d8Wgf2EA:9 a=UObqyxdv-6Yh2QiB9mM_:22
Feedback-ID: 6b426de5f3a8c4c8f47ac25f87943f1b:squashfs.org.uk:ssnet
X-SECURESERVER-ACCT: phillip@squashfs.org.uk
From: Phillip Lougher <phillip@squashfs.org.uk>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org
Cc: Phillip Lougher <phillip@squashfs.org.uk>
Subject: [PATCH v5 23/23] Squashfs: check index isn't greater than S64_MAX in squashfs_read_data()
Date: Wed,  9 Dec 2026 23:50:49 +0000
Message-ID: <20261209235049.821595-24-phillip@squashfs.org.uk>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209235049.821595-1-phillip@squashfs.org.uk>
References: <20261209235049.821595-1-phillip@squashfs.org.uk>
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
X-CMAE-Envelope: MS4xfCKkwHl69oGvUtJrpPgpa0opSDIksYtLLmioc7aIeGjM4a/imjCURNmTtmCZv2P0WFUx45iSXspf3XuS10G0XGxVVzWjlyetqpsn6RX73BdQQxFMSddw
 NVaAxQ2yh6nfZWzJM67H3N9l+TjlsJjS4DeTgZ+rBipc9qrFi9LJctmQGw30L8RQyFRETdMZ9SmYMwCMrhEoyg822LuPrP+fbvwdNv9eltcPXz3T0P/Y15j/
 Uon7LtDGIiAfHdJ8fADEzbRJp742nWJJCdNfLjItH2Cs0idAm6JHjuL4LbufO1zJ

The previous commits in this patch-set now sanity check index before
squashfs_read_data() is called.  However, it is always wise to take
a belts and braces approach and sanity check at the lowest level to
trap any values that could slip through.

Signed-off-by: Phillip Lougher <phillip@squashfs.org.uk>
---
 fs/squashfs/block.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/squashfs/block.c b/fs/squashfs/block.c
index 20c3030b4f96..f2f03d815167 100644
--- a/fs/squashfs/block.c
+++ b/fs/squashfs/block.c
@@ -297,6 +297,15 @@ int squashfs_read_data(struct super_block *sb, u64 index, int length,
 	int res;
 	int offset;
 
+	/*
+	 * Reject index values greater than possible filesystem size (S64_MAX).
+	 * This also ensures the index variable doesn't overflow in the function.
+	 */
+	if (index > S64_MAX) {
+		res = -EIO;
+		goto out;
+	}
+
 	if (length) {
 		/*
 		 * Datablock.
-- 
2.47.3

