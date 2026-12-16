Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429949;
	b=v5zaI/u/nH7+wn/AdqVcANk1sOSj2wf8r9kl8a+NT0ebx/0z3hM1qKstm5cy0vNlDmbX
	 O+ZyN+egTl2MElYi5asOQOj3Rw6K2Lvza3BIBZGAx5GF5y0UYcdFCpxwxXag6UyoyqdUa
	 nKtgegTPhAGByYsb8p2f5C5d+CbvzfbKrcapK9gg3SdL/JcR6Wcaz9JU6LxBM/xdjoezd
	 3vd2qdhfXx0LNWz0yb+elKznpSXZGD4ZdV8CwqbZKSBoV3Mtf8gkFjhrxfJVs/HBRDwvV
	 QR+cWoX7c9D/jsdE2Zri8pqen0j/S3GukNvbIEEiG8x2jCsqE1Vn1ZmRMPK1CzmMCgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q2AffK9NOIcKDeSRGrZAhEBLMp2aOI6TALpQ40yYFy0=;
	b=dI2RmmYcUcP75mk+CtiSEah3qjnQW8cUMzdEO+Qo88+TGp+sSGEcXT3g6DUnkK2O9vS5
	 1/Lh7kz4DF6iL9CQ5TnHPjko9A9GG7oBoRArK8CHFaloVKLz7wru2bUj+KgQMAAxcIHvm
	 0LD0Qoxmn7FZuKy0Y64FBoRya7gkpout91Tfu17ZZxo3u0tpvakd4eGh6TWKuI266jBvu
	 7m6AxPb4IL4j2WQvJyP+Y3RqP0sTppF/QMySWLbn/72ZKJ7pBA+stLs9h3FC2eI8Y29Lm
	 W3GNQ6tKhwMcd/sOtkXGpFegRlKE0BJFClRSTBMC43FzeZvnZskZvDBRkloHPkjH5iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHUKwOgD;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E95860A5BC4
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E95860A5BC4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bHUKwOgD
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-865d82bfaecso1265321a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:05:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429948; x=1798034748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q2AffK9NOIcKDeSRGrZAhEBLMp2aOI6TALpQ40yYFy0=;
        b=bHUKwOgD10du4SwI0APbBK26SfH2d29AKVNxXIGLPjVUO5O5AwfWdEhS54+LD+pA6H
         E9DFJaAAYsezudkw3z4V2+PaFRdOljcm0vbY2CSGxcYOJ874K9xbNIKi7715f8gWZyte
         nx+35gCtqAWV2QZQ1W7Qs0/UdI8oYjDqiMNocjNBjfjZm7NMGBd9VbRLc+3rdwbGSv2D
         v5i0Ya8g2ZTYN0K9M4C99+XGab9b2ixN0v3p9A5b1L1RxgX0hYJr/7kh7yqlv4uIT4Uq
         zKe/rP/OzWfj3bbRn1bv+aalI+ftxyBTHqDvWvrIJIyhb27khDYBsb6V8X5kN/C1qRGl
         GWQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429948; x=1798034748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q2AffK9NOIcKDeSRGrZAhEBLMp2aOI6TALpQ40yYFy0=;
        b=uJ2BmjqEUr0RjMy3fNL0lgOlE9nVfNtZdp+5GUWhtlTiHDxtnkuoaH6ybLm7JCjSsq
         aR1kGkST5SzOxedYzWNXEA7fPSvKu7ShYZBLLsb2CmkKJQK2QsIcYx7DdTWkERkzi6K9
         vqsSBAk/0JQlIjIb6UwTWN+i43RFZqin/RxJ+3b8+uUw4uEL+7EMvofHTJhBPfoeOEFi
         vSJjcsswCupBuzzWbQsHpNSHVvCHyjo44pn0nY/MB+Vr1yfayfAvw0UB2tUvHcEEJ1Kj
         K3Qq3FCscym9uEq2Qaog4op5lOVSRGfreJB/woKhftWwQ49LhINwBNhwwkXcwGFtn/cZ
         V/xg==
X-Forwarded-Encrypted: i=1; AL+hErH89LuHTba68kACuBZd1MhT6L0ukC8qMBJID1pJ9KNn8gtVXn9RJdXFWbK97bYNZNG1K9RTwMUN+9bgcTI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEH1uTEyZBsf62xbS1JZATObKF8dm3Rs8W/UEO5Fy9c9plpq07S
	V7aSp1kA8Dmij+p5OFzTD8ZhS6uhMOOefsqn3raN76+JFi2wqZMrGx0v
X-Gm-Gg: AZFdTZeQkww6JYI3EhMECQLmqOaG6MBcbviOn7cHojBD8ka63xaIkh6Km3Mtv70v/AT
	TCDhDUgY42j/WRARzgiRNzVhk1ggnZNni0dvZSjngYv44oxYsVDIGIpvlE+WHmNJzGRq7pR40lV
	rBOTpCtvB+20vUEHiEVI7buCPnO0lO7LpjrAn15kOl1P4zDOjJcsjzfkySG5AffCs5rGu1wA3KB
	FzBArUW04WvGKu+I4cl/W7tKmbXS1kTgt2efgWWt8PXqI3AmDa0yDLa/+Az1lIsibafwX71RqjD
	u6ouekpwXM+Lm3a+iOOmY+bj/NGwDKSMU+616dlJqUIm38IBJtiA5zGjC2SnquEjuUrqfqkmdgv
	5/Ur8gpKCweTVMDeoFzrvdSwl8XCo/zbao3CsGvdBbZyBVEdtZ9bGK++sFLXpvLqhLahc/f7uhN
	fhWBfrS8HHDe5S8f5hqYL3wVJBAKv0uyE0OOvLAkHdDpqkpIHEX+rqrxzNfNgfEPaGubbcXpsJf
	a50quz5vRDqVi1hunjA3Ph5IafRI5ekZ57YRdUtZ51EKd6l7yMEEX8y56zYRw81Bl2lRx9YF/a6
	gMkCrrfsfBWzfXOvozqzAiWEEzVIXtg2Y6EVHX8TZXwQ2HR0TAs4SXMcYjyRoCGZxx0=
X-Received: by 2002:a05:6830:34a6:b0:863:acd7:a749 with SMTP id 46e09a7af769-8661cdefa0emr1907288a34.7.1797429947613;
        Wed, 16 Dec 2026 06:05:47 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86596142c8csm5593319a34.7.2026.12.16.06.05.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:05:47 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: [PATCH v5 18/22] ALSA: usb-audio: Give the Audient iD14 MkI its own mixer map
Date: Wed, 16 Dec 2026 08:05:05 -0600
Message-ID: <20261216140510.908450-19-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216140510.908450-1-mrwillporter@gmail.com>
References: <20261216140510.908450-1-mrwillporter@gmail.com>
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

The iD14 MkI (2708:0002) and MkII (2708:0008) share audient_id14_map.
Later commits add MkI vendor controls that replace some of the generic
MkI controls. The MkII keeps the generic controls. Give the MkI its own
copy of the map.

No functional change.

Tested-by: Christian Ruppert <arc@gmx.li>
Acked-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_maps.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/sound/usb/mixer_maps.c b/sound/usb/mixer_maps.c
index a34ed97d0f15d..fb659d7601e70 100644
--- a/sound/usb/mixer_maps.c
+++ b/sound/usb/mixer_maps.c
@@ -540,6 +540,12 @@ static const struct usbmix_name_map audient_id14_map[] = {
 	{}
 };
 
+/* Audient iD14 MkI: model-specific control map. */
+static const struct usbmix_name_map audient_id14_mk1_map[] = {
+	{ 12, "Monitor Mix Playback" },	/* FU, partial coverage */
+	{}
+};
+
 /*
  * Audient iD24: feature unit 12 ("Speaker Playback Volume") sits in the
  * monitor-mixer branch and does not apply volume to all of its channels;
@@ -674,7 +680,7 @@ static const struct usbmix_ctl_map usbmix_ctl_maps[] = {
 	{
 		/* Audient iD14 MkI */
 		.id = USB_ID(0x2708, 0x0002),
-		.map = audient_id14_map,
+		.map = audient_id14_mk1_map,
 	},
 	{
 		/* Audient EVO4 MkI */
-- 
2.47.3

