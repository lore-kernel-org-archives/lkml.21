Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600408;
	b=DTjEx0HGVQXBdV+gwkoeY3R8Bz1WIASOrz+8GVKGnOE18NNzYIzSHliB/mGRqRdZxis2
	 RUZSuYzW0hOvxanGRb9vMSwi+PdPW/qjlOmmfKq3KyDbHUJnKVhbscSZo1KF79oQUDPBU
	 0IUR0R/1SaEDmGr+wgPMJS7xPbon5ENXE4CqookFbl5KMF9jprS0VkyiFCL+8BFZIN/Il
	 6i2xhiAbbnaLZ/g3yp6CYispWQdC9swGZMFrHhlJUMpe/9nALuqr127VRzmy8SFuppeih
	 koP/GywyrfDzNtBWS+KNRII6cGzz3Cxj4dkXkESpaYYQL5qPHrB2w0mlINBVsuCIxbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RaW8x3wy2dy9KRWxzMBJFya20NKzKWRFujyB0bIcDJk=;
	b=KJQEdTxDPg2Yub//Xxl8hNV3KbgoVTdv5JU3zHaCJQuRQwFAIHXA592FNdRRPtU5wqs3
	 Z7sxvHp9OqEtCdmvU7mZXKyj3Hin3ZNr+7f0VoAANn80wkb/MRay48Cu1HuMmNTetNeAw
	 JdgfBQ3wCXeq9WmIz4/T7QBqhDQ0NxCkCpCd6RTYfxZu08+eDXdagBIyFCT99WvARv0Pn
	 bYNWrz/XjiqXITXgC6FHY2oL8JcFf3rHc+2kd0kbqiv7sCr2Z6rSmnMPlD/SRjzvJcTAN
	 6CnEwRG5rjlH9eugl6qF5b0LY9G6WGaADYsusiL4jJjYgzqgb6aptRn4zbe8AvgSFMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=wwlwERDU;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D73E9606A326
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D73E9606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=wwlwERDU
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-49412eb1474so1439835f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796600406; x=1797205206; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RaW8x3wy2dy9KRWxzMBJFya20NKzKWRFujyB0bIcDJk=;
        b=wwlwERDURSY7gPlyiQW5kV6qbt02bgNJiJtGa7cempADE6J8fEx8D9nGmkWyVdY5y5
         cfgnSGegIWUdcQ4o+PSpHEBh+CURf00jlXoRwO7QYptLnOiIVlEhZHEh0+wYYyYZSE4w
         gl8xW+Sa7ddEJgYxSkhcA8WGrcN3UOHMhDAKw2shdZJO8brsIAZygpgl6aGJ76RsxwLC
         u35sk5FQu4QG/4YRGKchclhvRomLw0QB4FqC23ZnzysXcZTyUC50ITJn/yCUJH90imRu
         N/S0ZCWhl8qkvd1wajkjIZRzsnoVEuE5XRV0j5G48AGMvOcmvvWXL/7uDYutpA5Pw9WF
         +Sxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796600406; x=1797205206;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RaW8x3wy2dy9KRWxzMBJFya20NKzKWRFujyB0bIcDJk=;
        b=iCpZ2zj09iLJIbYJgzj6bJ/1+RFM2nFkdXO+PxNDQSaVB7/X1VcOHOY2DT8IsGDLCD
         BrpVkVxdsQx/MRpcvhHRyL6TJ2G5SBvAulP6kujchTPizq2+yyL+oiuCpCqFq6F3zYdg
         hlU2rgQhsCfL/UjLEhXx6yDrclBQDYeks2AkcEagJgaA+/zLWodSpyTVrcJig0AlQ+IH
         qOCVwVrRKCItjDz/XWo+Pq3E4gQtIQGlIScFHlPvRG2k+cZ5t8DDc2I+LEUltsSAdTgV
         NFP9sXf+jU3323hk28rCRglLlIIMVxc0yWZKc2WCUXqPZv0OPbWyibu2dulPnOLp/ypB
         emCg==
X-Forwarded-Encrypted: i=1; AL+hErFGM/QkISvUjckO9Go+jttxGCXps7i0WXugZrYHCGaZMvWcIoo3Wg3iFMTTmZgyzMLnMGOIvVuAQYGTPj0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4vmu1PxMg+7Kz1N4KhGFFakWav+jfCURHurhSZfZjhzUGPFj/
	GrqROFUnXUXi5aMixSutj/dm+pdxLd5cN2LrrWJTXbT0JrYDUAbPQ0RSEzTUazO0nAs=
X-Gm-Gg: AZFdTZcm0ilzqGkL3lJNr6RgbU2wKM4KKoWk/qFRBeId7RnsnmFeBt2Wps4Nbv9BJNW
	A0jfwuxo7oFe64zfZxWJHkJRZbvG2Qhr1SWEsIpiMtkNtupwBXv7+DhbuzKynIIemZ1RNhtpgZR
	jXWp9eNT02Zr+QdTC95JE7C1J7OKLf4ASrlk+sdqlci7svxZ1LyOcoll+j0mEsvkKtkCmpuFF6E
	zNwr2+B9cvZFzi+kQAkmm4ajfldrcEyY9nKyaluv+clW1bSB4BpmioagCcY9p26kdsT0FDBsOh0
	HIfGZ9EKF/sCW/A/70lWwBlZPXOV0LHCAEdAW78WJFrkggSCaRhVMlLyfoiDYNGxQTxEgM2deqC
	xN4k81hiAyCKU9HcH3zO23nxc7EdYITEU53/TRIDisaIOzgWEVaz/aPVAzQM7V22ZCpt6MYSdpV
	SrPh2KLNB7IlNenorgnoyEoST6jRGPvsbYWzpDBdDAnNwNPdMzRneRtmzk6V+BT6HkVzEUg/cPD
	gLQDkz+TTlA4WvpqcVR8PeTmcqFSAaUUkxyTIpXuew9uw4aASjJhO1VCEvZ1Bg/CsSCCIYVBI6g
	u8Ut3PpMUVeVohkCzhpNDwh2Akf7pd0rukJbKuFQzgSAyIc4qoE6sIckMUUCZW12fCe9fqbLaA=
	=
X-Received: by 2002:a5d:5888:0:b0:4cf:4a06:5d26 with SMTP id ffacd0b85a97d-4d1ec91ac6fmr17331908f8f.51.1796600406407;
        Sun, 06 Dec 2026 15:40:06 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08a6fsm20390804f8f.56.2026.12.06.15.40.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:40:04 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
	Chuck Lever <cel@kernel.org>,
	kernel-tls-handshake@lists.linux.dev,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org
Subject: [PATCH v5 06/21] net/handshake: allow the DRBD TCP transport to enable NET_HANDSHAKE
Date: Mon,  7 Dec 2026 00:39:26 +0100
Message-ID: <20261206233942.344522-7-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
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

NET_HANDSHAKE is available only to the subsystems it lists: the SUNRPC
client and the NVMe/TCP host and target. The DRBD TCP transport uses
the handshake API for TLS-encrypted replication in the same way as
NVMe/TCP: its BLK_DEV_DRBD_TCP_TLS option selects NET_HANDSHAKE.

Add BLK_DEV_DRBD_TCP to the list, as NVME_TCP is there for
NVME_TCP_TLS. Otherwise that select would enable NET_HANDSHAKE with
an unmet dependency.

Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 net/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/Kconfig b/net/Kconfig
index 76ab44aa439a..db53f7474b7f 100644
--- a/net/Kconfig
+++ b/net/Kconfig
@@ -92,7 +92,7 @@ source "net/xdp/Kconfig"
 
 config NET_HANDSHAKE
 	bool
-	depends on SUNRPC || NVME_TARGET_TCP || NVME_TCP
+	depends on SUNRPC || NVME_TARGET_TCP || NVME_TCP || BLK_DEV_DRBD_TCP
 	default y
 
 config NET_HANDSHAKE_KUNIT_TEST
-- 
2.56.0

