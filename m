Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057105;
	b=EmRgqPKLcui0C5XHzz8fI1mJ6imZcz8nWiPid1uHzPL0JjpCHbhbG7fnjbwRbR42YCZ5
	 E5tjWaF8FS+PcBt+B6NBpawUqywAdbDMXQnCcp9x36ovjax4nMj/9x8+lNrP0JORYjZgG
	 ZuLOKjLdWW54xrknG6nwDs9OrEnvyr7VZstYoDnJdfjOeEYcu68d6AcCVQGOhIYKleKH+
	 fXWMWtLr90nZQpN3c02ADCfQ/pqGDs0eH7kifOWp57KR31YfVOnK2EG2gmkjUApcSqUDM
	 1Zr4Tbmf4Qi6cFztj0Z6OmPG7xhEfPaTlg+2KSezq8rugETx06C80fYar0s8g0Ql7mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ByQ4CBFQ4iq6dpznov3AOFkjrUSAJPng9DvDTJHYrKo=;
	b=jhe9iOrcTxgnhXeBy7GKoDwgclXp3Gn5Hu9Cn5LEmhlswOhqOX4E+XA2XPNgUXxunPtu
	 KDmVMswKt6cRTdF8/iFmVNJnueITgteuaq+fmU7WNDF2rYiz2HUh3ZpRce/yqp7gAJw+g
	 IMc9li3bQpcCAxqhG308jOQwiSuqXYPDqMGZaclj0nOujrve+CsqMDJsBcjynPfZNpIkA
	 VHxgi9e6KzCfYPsNj0ZYNJ6Jod9G3Bkeyz+xpwVe60Jr60BgvWZq/jwupH68VY3KWVSU9
	 CRWCyQGR69mdwxN/Mgb6lHvE6XK/5MHrbBbLW+eSeK/M1HOyoS8KFZgw3TCIgOCmTmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xs+8Blzm;
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F04E606A337
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:45:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F04E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xs+8Blzm
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-4911df1e196so5728158fac.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:45:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057104; x=1796661904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ByQ4CBFQ4iq6dpznov3AOFkjrUSAJPng9DvDTJHYrKo=;
        b=xs+8Blzm5WsMWJPl9miJoN7EC8HG5MRAh/cNWksk1aR0qeeG3gB81TlNya76lLvlaX
         w56mdMxyzRlG3+w2MGPRIJhGcmisB1ljkyr06NP9WN/IhU/Q9DDUqQlkYRmXqRXq/2Xn
         Jl1xtwFcaRjt+UGVOBP8sce0UA/v++PmpWoPzadtTJgGafFyJrqEpRDDj3mXjMi3P2cO
         po9ZaZnsRNQ99kf1FSFoyJB2QhqdOBMku9p7XXcmFe+DwKMXfOP/bMbDR3UXDWXmj2bK
         s2UHOTpOd4m9a5PV5y+Tpmd5I4669ATw7vVH65o507HDhPosQ+AhJtbl8kGrfoP/5Ocr
         Pniw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057104; x=1796661904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ByQ4CBFQ4iq6dpznov3AOFkjrUSAJPng9DvDTJHYrKo=;
        b=BzpyxUqEhNHPTLs92/atzSHVvxiaq+fUpu2XwU0vXdXJmunU3KVF29k7hrjtlsWNki
         kqL3P5KxTSuzKtEQBOsMJ+L0S9KuOqylDo42Q8NqvpnmXOeEORODtaAc6TKyzc8jgwRE
         6nSJTwXL9dxxwb4+1OK93KGhNNXoAcLvewyYG34Q/Zh1yT5VSqQHPTajW8enGlGRy2Sr
         7H1kSIbeHSWR4thiUHXkbQ6GDRhax0ZeEeV/HSnU8Ts4oSJXXt9dHzUIUth3FAMWykNR
         lXYtNNiA/6MEZF5Nhq7dMTcSxzDmU52NfT9TSlsOQ9Zmzqs6BWTqv6wXb0aDiT+65C+8
         H6UQ==
X-Forwarded-Encrypted: i=1; AL+hErFfrSiNFMpP91I3qSqdQ20Wnf+dmHFRfU9UUQkSs49medIFNw/VduhCjz7sO/ONPB6KMCKhSAj/FxJ6VvM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/K6XwgMkj3tFRDxpxUqhTVNSW7UP2dOdCXy7mVVBfaMNpeCwQy
	0FT+ef4FMwmZAN7vg6kidyICO4fusy01ufvAYktEIoOBInWWn+q/gWeu
X-Gm-Gg: AZFdTZf1xMAk4kG3ZkPfGsE6dCTcaDbYfvvV6ubgjjHUm9+XNCuKPJtnEtoNsfRuYnu
	do5vW+xgfE8EnaJRv6oxzyJOf7WM0rIOQKlII5GuB6sJx2XvZ6EQ34nILvKPEsLWlmzNVmhVf90
	CYv4PilWd/cowt2TgjosFp/BrhkoMSepR1py5o4caRjGvTKm6mMvimgADkU7TI9ef8/X1OP1uXi
	P/TFcvp63GI7jsdlDYfBk1OX7nIG7cEKRwCpt6OsnswArpoFX1dWRb0U17t7IxHuF0m1Mrllye5
	x4URU57EgFw3lxdfTnoNQayPhQlFhbTmSCK1NEUnezIzTjCeAfIavo1IZ/o0H/8c9AIWOEtHPWd
	v+w/tF/JHgo37FsDPR3nKiZNn4V9rGwk1jrJuFLv9UEPH9oT7zQoQ/As+9QLXKfO7Usb2O3R7Dc
	VYDrpPautBhyKqt3oNARw/KWmI7+i1POrAfe+hmL8pInqJe5Zy7/0A1A4Dk5KaTwAPe8PsvjHJM
	lmAW27/QSEBeXOeProBk8cXgGcORWALkN/FRkq6C7wNz6ShgZDO1cC7SLLJDWj3jadqSLsKmOFw
	KVxlvsDAppXcKuTm2CcRXXyvVXujwPmUu3pbuXd1TVZfbMR8ucIME7KbQ2NCvqA35c0=
X-Received: by 2002:a05:6870:241f:b0:49d:c40c:4994 with SMTP id 586e51a60fabf-4bc8259cc93mr29979375fac.9.1796057103940;
        Mon, 30 Nov 2026 08:45:03 -0800 (PST)
Received: from localhost.localdomain ([2600:1702:4ff0:baa0:5054:ff:fe3d:4ddb])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5f7ae7dcsm28002053fac.8.2026.11.30.08.45.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:45:03 -0800 (PST)
From: Will Porter <mrwillporter@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: Christian Ruppert <arc@gmx.li>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>
Subject: [PATCH v2 02/21] ALSA: mixer_evo: Fix endianness of boolean inversion
Date: Mon, 30 Nov 2026 10:44:09 -0600
Message-ID: <20261130164428.2930348-3-mrwillporter@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130164428.2930348-1-mrwillporter@gmail.com>
References: <20261130164428.2930348-1-mrwillporter@gmail.com>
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

From: Christian Ruppert <arc@gmx.li>

Bugfix: The optional inversion in snd_ctl_evo_boolean_get was in the
wrong endianness domain (CPU).
Move it to LE domain to make it work on all machines.

Signed-off-by: Christian Ruppert <arc@gmx.li>
Signed-off-by: Will Porter <mrwillporter@gmail.com>
---
 sound/usb/mixer_evo.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/usb/mixer_evo.c b/sound/usb/mixer_evo.c
index 26846108a3e1a..dc1bec71779ca 100644
--- a/sound/usb/mixer_evo.c
+++ b/sound/usb/mixer_evo.c
@@ -318,7 +318,7 @@ static int snd_ctl_evo_boolean_set(struct snd_kcontrol *kctl,
 		int ret;
 
 		if (ctype->invert)
-			buf ^= 0x1;
+			buf ^= cpu_to_le32(0x1);
 
 		ret = snd_evo_get_cur(mixer, value + i, index,
 				      &rbuf, sizeof(rbuf));
-- 
2.47.3

