Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611325;
	b=ms2XdAlP1Wr9xsuyOoargaU5mGtlwumYiWh+Ql7lPHp3jvwnG5GYc87Lt6b4YLLo0O7W
	 xKnyDAbZzLLlTUw9aRDlVhMOZ1lfGn2KCB3TGD2FVwuUqhJJn9aAagak659uTSxQk/0Cs
	 kUGC8w0PCTyMPYr/XARe3Pkp9cuX4cfr2YRpid0T7RJ2bVtjb+fVdrX+IRxUwo11dzRP8
	 l0vVtWETdA1ii9Rjvn7sJWNqXhQSJ/Wsp/v/GvALQgUhuw5CWZuGWW+49mCHi6T4AMsUp
	 P5DcK+01eRzY1Udu0dI1pjgyiXNwb+peJt6XvJPSfAesws2CCjfwEmkfdmBC239C4GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611325;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=f4hzNSzeloSnbteVq1Q6MVah9H7yjfuadz/ckZPO+0c=;
	b=p+FNeulsdwNgeB6gNTGcrLwp4r9QWf03+/OR0e2ceS5jOr0fSFS7nnuG2uW0rA7CesYu
	 cMYKfE9rwMwkLzjyuUBx6HhuoTjz0Bo2ervR2Tp4c98KJUfSAP6KFVCQtW31YYMkyfy7N
	 1wXTQ0YFvOd2R2AHkUV1CPk34eUYCJpSoaVNtyFn0aaM0g/TjSGBcy6N7aCzTXGYRWHeW
	 bM/JektRkzeceetbM2Sy80CsLTdmoBmB4IvA2AmoONlkhtfPGX99xVVf9C3A4e+cj66sH
	 zpefftJciMtsh2U/Cq+X0MXUA8oEQtawCad9hKbUO0Ro8eR7UbJapd32mOEL/tLsW8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jakejoyner.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7EA4606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7EA4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jakejoyner.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-35159e0092aso289141eec.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:42:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611324; x=1797216124;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f4hzNSzeloSnbteVq1Q6MVah9H7yjfuadz/ckZPO+0c=;
        b=P1PTnFDQvsoS041RzTwyJQp76bUhRMp1XVbrszObheKgIXaMPYFP0YyTeRTPrsiGHf
         Z731oMq0XKKP5C45yZsiUEJHVZXTKA8Xidfb+DwK7J/mIWfH3MP4Dq2HY4XAtd9di8uF
         rFUMwCF3k8JALPTRmAEPUTZVSSqv3CxpMBMljxYOh1yIcDNHmGBfTD8vJ3iR6bIPzPJP
         6eYtCu9s33LK39/L0umfc2JvASrLoQ7SoBMiUVj+MnC0ndNyaDzLHLuy40ANJwxohBtQ
         /goSL2kh0MNxGW+gfrfrmwb6P/rM1ePnOi9hTYrzCGFxTBwQQ3EocpFUG0BL0YNZXg/G
         wsYA==
X-Forwarded-Encrypted: i=1; AL+hErEFDte+zmfCMwol/V8ZMx082DeYDyqpi3ll+Zq1KPyzl86DOwcMWzXrAJ5tKQN6Tp3GvH623krYw1+wW2k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZnHGHjiSZY3nbI8iEynUGZ79fnd9QnmFuo//7GfGn7cmOnMs2
	2ax05gvdKPKhZ29grFC2jGiCBmgOj8IlYzlZWZ9aY0HLqRFBfnq9mWyi
X-Gm-Gg: AZFdTZfmOb37m0ASPwQMAp2SBRU7qqz+eK7Rs+t7c6Qq3vw8/Y8Cn/0o5e4s147+XpQ
	Fp08gZ/c0eBlS2k75bac6HjgM9zSTKgIyFmf8lCPAa4YwwrQnGAzyVnsnitN5dqgqrZz5QKrKzG
	3dnN+GarhAKsTXejOvDb9C/jDMj4Sy0pZ3mwqyI/fRaI8dzdivGhCRyAX9lQlxD/+M0rF1fGSYr
	/e+4FDaO6T0Oc4+qJjg89WOko/n8uUbhx286uh5JPEz2GzzQCKSNjAYxBR0aL8bzug/+Iny6mTo
	V/kcY2PtvRRIp7nUfYtUUbF97+XLnhl4kamQNV3d7CIK/VKOARpdGZtKZXo+Ji910k+NO8fLeU4
	kjGrmquIMvqXjI7IBu6zVIENxuV5HMV3h6VhXvMIiLQ8ZcYXJyYEZT0moZl6ajB2J7KYGXbIkAK
	0LFy3V5IMaR+FuKwWhKrnVo1XAi5Suu+q0UVsgGFKCNQptfCgcr3DfSmJYidOnLsSrMX6Vo2/2o
	m/AwXM6wHwhkYmqfyU4LAOpFMaUtlWKigr7PrU68BUrNftCBuenK0MP2YhYeIIa+BE3NNfOcIbE
	cIpilq2peVvbSORWV92n6gMpp2/4yAz2CtwJZT6+1L9VrnyVUR0ktGAtiw==
X-Received: by 2002:a05:7301:d80f:20b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-3876071a8dbmr10016286eec.2.1796611323943;
        Sun, 06 Dec 2026 18:42:03 -0800 (PST)
Received: from localhost ([47.156.153.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm40396369eec.3.2026.12.06.18.42.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:42:03 -0800 (PST)
From: Jake Joyner <jake@jakejoyner.com>
To: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: Eric Biggers <ebiggers@kernel.org>,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jake Joyner <jake@jakejoyner.com>
Subject: [PATCH] dm-verity: simplify hash level size computation
Date: Sun,  6 Dec 2026 18:41:57 -0800
Message-ID: <20261207024157.75198-1-jake@jakejoyner.com>
X-Mailer: git-send-email 2.56.0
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

Use verity_position_at_level() to compute the number of hash blocks at
each level. It shifts in two steps that each stay below 64, so the
special case for a shift of 64 or more is not needed.

No functional change.

Suggested-by: Eric Biggers <ebiggers@kernel.org>
Signed-off-by: Jake Joyner <jake@jakejoyner.com>
---
On top of linux-dm for-next, which has 2ec86312a1c0 ("dm-verity: fix
shift-out-of-bounds and overflow in hash level sizes"). Tested there in
QEMU: the syzbot reproducer is clean, tables with 2^64 - 1 and
2^64 - 616 data blocks are rejected, a small table loads.

An AI assistant (Claude) applied Eric's suggested line, tested it and
drafted this description; I reviewed all of it.

 drivers/md/dm-verity-target.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/md/dm-verity-target.c b/drivers/md/dm-verity-target.c
index 1906e487b20a..123711c03bb8 100644
--- a/drivers/md/dm-verity-target.c
+++ b/drivers/md/dm-verity-target.c
@@ -1588,13 +1588,10 @@ static int verity_ctr(struct dm_target *ti, unsigned int argc, char **argv)
 	hash_position = v->hash_start;
 	for (i = v->levels - 1; i >= 0; i--) {
 		sector_t s;
-		unsigned int shift = (i + 1) * v->hash_per_block_bits;
 
 		v->hash_level_block[i] = hash_position;
-		if (shift >= 64)
-			s = 1;
-		else
-			s = ((v->data_blocks - 1) >> shift) + 1;
+		s = (verity_position_at_level(v, v->data_blocks - 1, i) >>
+		     v->hash_per_block_bits) + 1;
 		if (hash_position + s < hash_position) {
 			ti->error = "Hash device offset overflow";
 			r = -E2BIG;
-- 
2.56.0

