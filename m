Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764778;
	b=wdGcqBHDIFUcQYgqzlRlOy3dcV1su7hIeJYMf0Xp4YuW1e4rzvhkY+KDt/u2q3MNIMDJ
	 5edKQcVZ/ugiC9EbFYXsCvv/li2p0jYLY+YDMHEIuU9kpUY9EFPOr24z0vSlqqyJN8ah9
	 rLb6jf4zYBHJsGbJUrLf/kEwmPnlkBizbJVXoNF0tdgA+/Mk/QyLsOziA84i6u7APKx45
	 TnbuG/wK7uWCmkQ1PJqh1CaG6nBacCxkQOSITe3AWXQSLFT2nVJft6Fnm1sCzHwdCr1wD
	 8gy+CMU13MYp6mlTPFb7lHIOR4oxkHePCNSXce4UyRFkJRXF3/Gx5am1XMe90nFy+Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=ImR2i+Q8Avanbefk0mxE/fh9oCCwnUXQ6mY7AVOPxX8=;
	b=MN3WSKW2cnVPUNMJj/4DPxfGtEuOFgT7yMMO6diRo2nualOhFRqdfMwBZcgJ7B20O05r
	 KbkzZSWXyAmFI8MC0aCDZq6VP2OnO6FPkQgivWtyMp6RoidSHbKMX4KdzYQH0a2bVnRR8
	 9v9TY355GDZAGPPINS4cEyD3BY2EalTFnL0+Hhzd7iFsDAg5FTuWodK2vPO4POhD0C51n
	 EGX2P23d3jrA5UGRR7ukMSk67YUCHpRcUQwGtocLpUaD/s2VYW+6+czux44LVx1PLnzjy
	 h6Pp/9a/kuIew0avzPPNhsJnlSlR6IDB4j58WqtYGzV/5tVb2cFt61qh4Bb8xrgvkQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nKppLPZO;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 659D6606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 659D6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nKppLPZO
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso314078f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:19:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796764776; x=1797369576; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ImR2i+Q8Avanbefk0mxE/fh9oCCwnUXQ6mY7AVOPxX8=;
        b=nKppLPZO1cVlq5lyZs4qj0UHHJBk/BaoVFBfNCpDRwDB7PAERuYfghkCOgKq8sd/L+
         WB4hU0+OJWKrx/crB2mG+lWu9pB/7jMlZEZWEJy0KgQtTGegTjx+GWyqipnVJwF1L1u6
         fCVAlnekLscGHjXnOeXlsMAJ/JhYGvFpR763s5AmObtPrdazNS+p1gTfb7RpYSEl9rH0
         IOVPXJq+6iDLT5FOdxa0jzS3VgWI3zm/S1X4yl8Zr7DCObDGcXnk+pUbEediT33pCD6q
         IkYJ4YhgrLLZ20ROZglNxJepvO9kBySzKdFtGM3r2sz74uU6X31C3EfgNrib76FOwOnU
         z0GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764776; x=1797369576;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ImR2i+Q8Avanbefk0mxE/fh9oCCwnUXQ6mY7AVOPxX8=;
        b=xqNmOy0i7g0DY6rvTwwkfbApoTYxR+5+x3D5cQAaAVIfqbB34gs/48X+ZxIIe2hSq6
         oxepFMZ/vNluAFkDMIRKaIoh0H3NPT0LHwTuqXov9HR1trNS2Dwm0UbuIiSo1QBJoR8m
         K8YZ46ow0kOa7HvWS7PQTdYm9ikxgTXh2UvlMP52/t5myWmBzqwEm5j5OjlvLTQYAlQT
         jSBBIbZIdzyce3IfHGjWvJxgo1tB34O5/EaHLQAW/KDr/eiVE0+SzTGwHngMaUcO2YSX
         fEt2I2CcpCniiZ1ytLcenMupjFDbZYNkThlp3qDBm+EMuxehNq5KOJY/OExX0JwxrJXP
         EoAw==
X-Gm-Message-State: AB4q+uGraRIP0iUo60rEDuOPiJKpVKcTYFJTC4t/kkLfD9aHPX1zIgVI
	VZC3sAOWL2yaBTnBhBnFCNHIdbEe8MDeVIBljQDS3GoI+cChsp8ZBevjVbhm/SrE79Y=
X-Gm-Gg: AZFdTZefTiQkwbx6/9mqHSQrcBrE3rLmVGyP/PzpUFrjSahVhtS8peyaCQQ6fL+07sZ
	fDROSJlH1+LOk6Q+j8A/TpG8r6Th8rHFH0J+Bbf24lSnyTUUE28BEOPT6kQd1N9uDgNNcNS7ck/
	n99CdcRlwWZmacVKMfdgnLmwZywzu/pnO0rSCZqShP14Q9cc2vFX3sVKy69RNq4Mj6/SU01ctEo
	9Xz8jMz0PTRgXTNp3mBjCKymkneC/XI3pl0zmsnNPckOfEDZGbVosXVpkarQc8rqd+bjnKclSiw
	Bc0CZ+jxv9Haj0uS+ZxY5Ad+wGgywlo4bKJ0sgJ/Jqt3boUx9XFMxNSUJzptNN5wR3RosIZeuAr
	Cn0ZhnMKLsHQk64OxrHC6drykcA3XVEXAEOaZJJ9fVKzFN9GO+4lBIehEv1+TgelLVYgfbzrXGd
	3CTo7Pt4WwDR7nzp3ex/vHYm+XoEgpR4aOKVY7VKAD3k0cJ10WlYOBTM+cpdqQUdrrsCaxNS4Bv
	8lOQbirsbPud2rsJ4JOE7yYgLOlif2x6bRdlQGGe6qtcy/wY9IlI4FoVl6cDWjCaFNxxrlrnFFt
	63dfEitQds12CQSRzaSnmaaIqQiN3vF950DvEbSSXZpMkPOyPSms5Lw=
X-Received: by 2002:a05:6000:2997:10b0:48e:3bc4:a367 with SMTP id ffacd0b85a97d-4e04940bdbamr965143f8f.33.1796764775723;
        Tue, 08 Dec 2026 13:19:35 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e0291f1608sm1421263f8f.40.2026.12.08.13.19.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:19:35 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Hugo Villeneuve <hugo@hugovil.com>
Cc: linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: [PATCH v2 0/2] serial: sc16is7xx: Two simplifications
Date: Tue,  8 Dec 2026 22:19:20 +0100
Message-ID: <cover.1796764294.git.ukleinek@kernel.org>
X-Mailer: git-send-email 2.47.3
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=788; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=gjDrLNiWA1W1ojinr8FdnrlK6A4POowM81YFVJ5orOU=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrGHRYICXHrivT1PHeqFm8gd05DW3ebDEdeFN0w R1/sJEtfPCJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxh0WAAKCRCPgPtYfRL+ TlvdCACkFAeyLpGW6kAt784hSIgX2oI8FOgLVdWd/5Hd/BxAwmysK7QL/2irMpfMuvTRPKeA7ns SvmBrR0BuijHEIG8Bg5UCHZ8+68GYGGrMFdHOmPxkdnV761ZnhVG8bgfySFysjfmij8vUeygRhc lj0lgBUz9EaRXqJz6RP+EPMCsbNpFckA7v4Gz9/GWEQtF2GPW8ObiRKNpQHfouy2MwRj21MCas0 1t1naw4gy0zNLa7dAIcbYaypnpGtCYQlSvkjFBUN0Spe4Min5ydyJuyGeLykaAP1pF3JcuOCnkM DV71GOqM215MR1x6Ooh7L2SAkinZn69OCbjX/iAO4su82sM/
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

Hello,

Changes since v1
(https://lore.kernel.org/linux-serial/cover.1795601260.git.u.kleine-koenig@baylibre.com):

 - Fix a duplicate word in commit log (Hugo)
 - Added R-b for Hugo

Hugo also pointed out that a few other drivers could benefit from
dropping __maybe_unused, I created a separate patch for that, see
https://lore.kernel.org/linux-serial/20261208210550.4155398-2-u.kleine-koenig@baylibre.com/

Best regards
Uwe

Uwe Kleine-König (2):
  serial: sc16is7xx: Drop usage of <linux/mod_devicetable.h>
  serial: sc16is7xx: Drop unneeded __maybe_unused

 drivers/tty/serial/sc16is7xx.c | 2 +-
 drivers/tty/serial/sc16is7xx.h | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)


base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
-- 
2.56.0.rc1

