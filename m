Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177167;
	b=y7TzJoXvPglvk0yuy4+IR2/buGuH2DZrUlx21C7R+oGfP2B6glM3DVhseU9WIADrvRR1
	 629gqdZ4YO7urxkh0H/fvqj0klvCgCgUgFAFWS8ON+PU5ovztwGSGBh1bsWGupCWi8tdg
	 kmIphown3kvvJsN4dNVDBJqJth2AUfeWPEoTFAZWpNvaj/kTZzP1MKm6B5evpIjHWPIj0
	 +ph92PN37+3DklOxIRL+LIz1I0yeGJM+MG3hB1E5jBwt1grWa2b5A8jAoaiCkV2/gHM5R
	 vJ7DCUbCr620b6GQCotplhj0E/ReqFtqKGe7C7bkRJHq+w+ooZfKGZUm3+lLaVXNhvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YTiWaarl/+9u1iMZUfjy0RU9E14LeFV9URczsChoIeI=;
	b=HHJmOntJws6AzNSq9N0C+tq6+l84ZZob/oFX14rYOJEXa6lquGzCUF1q9He3eVIfpccL
	 /bmaAqHWgMDanYUPchAi22Rj5p4Hh+cNVm3sM4qWWf8olA8Vxhq9zMxTsXyM4LDMZrqnZ
	 oTnvA86nHBQuOEoWnuBQ8oWHI2yQUA62bgFm1KVlmFcPNv7pV5IO/YosMibJEHRca4bS4
	 UynW5FJvPRzjx/eLqyqNkaHSrtULlKLJGBrTpAmYKhZ2BxeQecGYBCbi9gXXAwuliOL1B
	 LzVKw9RngQheuFcn31T+6J9oTRsMPYPYxFdE/1zHPL4ChwdDD/4IIZYifLTvhKlP+yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QixypDa+;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9268A606A68A
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9268A606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QixypDa+
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-923f3cc84f5so10271346d6.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 07:52:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797177165; x=1797781965; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YTiWaarl/+9u1iMZUfjy0RU9E14LeFV9URczsChoIeI=;
        b=QixypDa+UFVk2Wk91HuqZqF5b3YNS5Yh2n2FLbnE2HTWNeN2b/huX19/zIv8e1SrEE
         5I2dSOz++jFmBTHZwyx9Ybo6uSucPyNxnnAIC1qZS450Q2hT9iex8KcU4/Yn5jkbIJxV
         eMszpHuroXJlSLnL0Z/rLON05myfFft++RWszDygyJ7e22WUaOeO677fUdjn+fEaFrth
         RwSNlVk/SSvLus4QCKxn7YDHEN7nNXNSr0bxyjK8OXZQOuOBZRAVLM6OufwNFUan/55b
         WltGYvcR/TAbSjub5naEVOvOSTJlh+yNUtBP5yAnjigocOaGf3DlLWIAVoR8i7zRL5qV
         Tzhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797177165; x=1797781965;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YTiWaarl/+9u1iMZUfjy0RU9E14LeFV9URczsChoIeI=;
        b=rUoIZ2J5plYev8MZon4417wmIFQufVhrpl3Lh6wnHQrcWKyHPmFb8lwyQbDpGnluBK
         6YvcN0ezT2QWhLFWVVEYYdPgNdR8DHiCf3dgtia8Jw/FxA4IdyIpKnc8T1fChANqrwoI
         K+sYuJCjsi99VJsGsI/CnBmeShqMU25mRqQaYxUCf1Bm/RPWZkhaJaKCn9aDXQ/Wtdiw
         IACFLFBF8oNo30LmmGAsB/U0YpmTcN6Jk13ZmLyQmmzAiSghrzRD26N736PN7ycBSOHV
         4Doax6U64dfRYeIbfd7Au0v/Sc+kFcbDALCoB6eTsmK1Q+e/s5llntkaPAWUN3HYc+OR
         JfWQ==
X-Forwarded-Encrypted: i=1; AL+hErFCFuMB+pdiCeycaWyRppli4d1ARuOpZ1IvhsLCgKxLy50Nx1pBOOP1/NQC5fC+/IXoL7zmc50TAlMeapM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2IlUGIG2qcrfANkH8mWwNsmWgoieEY6jFw33kCQrdDTCBl3bI
	98r7lgjWTS7LI0cWE075BeKDyhazRgskapYmikGoW3YtdLObv8zfG8Jt
X-Gm-Gg: AZFdTZfnLOgX/GNJHq10dY9cZr0cdENinwPAMumOn+fbiptyLC+CDAjFJSBUv1tbriI
	sxnmJZIIhEp0QRKUA/o5rbMNS0aQs2O1/C1O8SX2UVCm+k3OFcN2AIg/61lTBM5mMW9J7FsBpRb
	4EyYP1gxIwTs7hXY7xB0a/mDjguajH3Bv+1a0/mmwwK5Fdby6YGfzWzqUExNm09CRWEl6hWxM+G
	N+TQ3UeNMWVeTqmt07TXqcZd/ujT3n6EYtl6kTAMZZSjS16TiDQoFL8BNm+7jnIlaViyRVPSw9q
	jQAdcVhLvkmfIY//A8LpLmBV+Q+niP1xHaTCc79DlC8879agVJZCc2q71AzgsQKwQvPwfIVhx/j
	GyhcFGY/llFfoKUfKom1qnJDhV2gwn7CqylLaA25hUKQXQsBYJTjepqOpikbZurKEoUh5oLhxJN
	59YRmKeinxCsrbe3/AGADvi5UNRUX2qcqYFE/6ce744liV/T3XGhUCJDbMwtcplVnPMXpQ4/ReE
	qQwlzFcGKd2smGEe4mwGFfygD6qXp+krdoNny3HW82Mc74L02wrA8GsebiWR+LK0/KHAwPRxUFY
	cyoVJJklkv9+/GF5+jASObLiO2bipBXAogE=
X-Received: by 2002:a05:6214:5f12:b0:923:d255:49b8 with SMTP id 6a1803df08f44-923fbffebd5mr69080136d6.19.1797177165576;
        Sun, 13 Dec 2026 07:52:45 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id 6a1803df08f44-92407c6a40bsm15782076d6.35.2026.12.13.07.52.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 07:52:45 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Ming Lei" <tom.leiming@gmail.com>, "Jens Axboe" <axboe@kernel.dk>
Cc: "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <shuah@kernel.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, <linux-block@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH v3 1/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
Date: Sun, 13 Dec 2026 10:40:52 -0500
Message-ID: <20261213154052.08361014ae20f8bf@gmail.com>
In-Reply-To: <20261213154052.eebd759fb7418dfc@gmail.com>
References: <20261213154052.eebd759fb7418dfc@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, a write whose
pages match a registered shmem buffer still returns
UBLK_IO_RES_NEED_GET_DATA. ublk_get_data() then overwrites the encoded
buffer index and offset in iod->addr with the server's buffer address,
while UBLK_IO_F_SHMEM_ZC stays set and ublk_start_io() skips the copy.
The server decodes a bogus buffer index: kublk fails the write with
-EINVAL when the index is invalid, or if the bogus index hits a
registered buffer, the server silently writes wrong data from that
buffer.

Clear UBLK_F_NEED_GET_DATA when UBLK_F_SHMEM_ZC is set in
ublk_ctrl_add_dev(), matching the other zero copy modes. Fallback
writes then copy into the buffer passed by UBLK_U_IO_FETCH_REQ or
UBLK_U_IO_COMMIT_AND_FETCH_REQ. Document this in
Documentation/block/ublk.rst.

Fixes: 08677040a911 ("ublk: enable UBLK_F_SHMEM_ZC feature flag")
Cc: stable@vger.kernel.org
Suggested-by: Ming Lei <tom.leiming@gmail.com>
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
Reviewed-by: Ming Lei <tom.leiming@gmail.com>
---
v2: per Ming's review, clear UBLK_F_NEED_GET_DATA in ublk_ctrl_add_dev()
instead of skipping it in ublk_dispatch_req(), note silent wrong-data
corruption when a bogus index hits a registered buffer, and document in
Documentation/block/ublk.rst.

 Documentation/block/ublk.rst | 4 ++++
 drivers/block/ublk_drv.c     | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/block/ublk.rst b/Documentation/block/ublk.rst
index f07611b0d4..b182835fc9 100644
--- a/Documentation/block/ublk.rst
+++ b/Documentation/block/ublk.rst
@@ -599,6 +599,10 @@ Limitations
 - **Contiguous data only**: each I/O request's data must be contiguous
   within a single registered buffer. Scatter/gather I/O that spans
   multiple non-adjacent registered buffers cannot use the zero-copy path.
+- **No NEED_GET_DATA**: ``UBLK_F_NEED_GET_DATA`` is not supported with
+  ``UBLK_F_SHMEM_ZC`` and is cleared by ``UBLK_U_CMD_ADD_DEV``. Fallback
+  writes use the buffer passed by ``UBLK_U_IO_FETCH_REQ`` or
+  ``UBLK_U_IO_COMMIT_AND_FETCH_REQ``.
 
 Control Commands
 ~~~~~~~~~~~~~~~~
diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 3ab4a5e91b..5e0ed5afb5 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -5030,7 +5030,7 @@ static int ublk_ctrl_add_dev(const struct ublksrv_ctrl_cmd *header)
 
 	/* GET_DATA isn't needed any more with USER_COPY or ZERO COPY */
 	if (ub->dev_info.flags & (UBLK_F_USER_COPY | UBLK_F_SUPPORT_ZERO_COPY |
-				UBLK_F_AUTO_BUF_REG))
+				UBLK_F_AUTO_BUF_REG | UBLK_F_SHMEM_ZC))
 		ub->dev_info.flags &= ~UBLK_F_NEED_GET_DATA;
 
 	/* UBLK_F_BATCH_IO doesn't support GET_DATA */
-- 
2.53.0
